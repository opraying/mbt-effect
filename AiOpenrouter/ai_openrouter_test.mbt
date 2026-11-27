///|
async test "AiOpenrouter: typed client_layer, language_model_layer, and model_layer discharge" {
  let mock_http = @Http.HttpClient::make(fn(req) {
    Ok(@Http.HttpClientResponse::mock(req, status=200, body="{}"))
  })
  let http_layer : @Effect.Layer[
    @Effect.Provided[@Http.HttpClient],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @Http.layer(mock_http)

  let api_key = @Providers.Redacted::make("sk-or-test")
  let lm_layer : @Effect.Layer[
    @Effect.Provided[@Ai.LanguageModel],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @AiOpenrouter.model_layer(
    "openai/gpt-4o-mini",
    api_key~,
    api_url="https://openrouter.example.test/api/v1",
    site_referrer="https://example.test",
    site_title="mbt-effect",
  ).provide(http_layer)
  let client_only : @Effect.Layer[
    @Effect.Provided[@AiOpenrouter.OpenRouterClient],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @AiOpenrouter.client_layer(api_key~).provide(http_layer)

  let check_lm : @Effect.Effect[
    Bool,
    @Effect.NoError,
    @Effect.Provided[@Ai.LanguageModel],
  ] = @Ai.language_model().map(fn(_lm) { true })
  let check_client : @Effect.Effect[
    Bool,
    @Effect.NoError,
    @Effect.Provided[@AiOpenrouter.OpenRouterClient],
  ] = @AiOpenrouter.open_router_client().map(fn(_c) { true })

  assert_eq(check_lm.provide_layer(lm_layer) |> @Async.wait, true)
  assert_eq(check_client.provide_layer(client_only) |> @Async.wait, true)
}

///|
async test "AiOpenrouter: create_chat_completion, create_chat_completion_stream, create_decisions, decision layers, and AiError decoding" {
  let chat_body = "{\"id\":\"gen-1\",\"object\":\"chat.completion\",\"created\":1700000000,\"model\":\"openai/gpt-4o-mini\",\"system_fingerprint\":\"fp_123\",\"choices\":[{\"index\":0,\"finish_reason\":\"stop\",\"native_finish_reason\":\"stop\",\"message\":{\"role\":\"assistant\",\"content\":\"hi there\"}}],\"usage\":{\"prompt_tokens\":3,\"completion_tokens\":2,\"total_tokens\":5}}"
  let sse_ok_body = "data: {\"id\":\"gen-s1\",\"object\":\"chat.completion.chunk\",\"created\":1700000000,\"model\":\"openai/gpt-4o-mini\",\"system_fingerprint\":\"fp_123\",\"choices\":[{\"index\":0,\"delta\":{\"role\":\"assistant\",\"content\":\"hel\"},\"finish_reason\":null}]}\n\ndata: {\"id\":\"gen-s1\",\"object\":\"chat.completion.chunk\",\"created\":1700000000,\"model\":\"openai/gpt-4o-mini\",\"system_fingerprint\":\"fp_123\",\"choices\":[{\"index\":0,\"delta\":{\"content\":\"lo\"},\"finish_reason\":\"stop\"}]}\n\ndata: [DONE]\n"
  let sse_bad_body = "data: {not-valid-json\n\ndata: [DONE]\n"
  let dec_body = "{\"model\":\"openai/gpt-4o-mini\",\"id\":\"dec-1\",\"provider\":\"openai\",\"answers\":{\"route\":{\"type\":\"choice\",\"choice\":\"fast\",\"confidence\":0.95}},\"usage\":{\"input_tokens\":10,\"output_tokens\":4,\"cost\":0.001}}"
  let err_500_body = "{\"error\":{\"message\":\"upstream boom\",\"code\":500}}"

  let mock_http = @Http.HttpClient::make(fn(req) {
    let url = req.url()
    if url.contains("/alpha/decisions") {
      Ok(
        @Http.HttpClientResponse::mock(
          req,
          status=200,
          headers={ "content-type": "application/json" },
          body=dec_body,
        ),
      )
    } else if url.contains("or-500.test") {
      Ok(
        @Http.HttpClientResponse::mock(
          req,
          status=500,
          headers={ "content-type": "application/json" },
          body=err_500_body,
        ),
      )
    } else if url.contains("or-sse-err.test") {
      Ok(
        @Http.HttpClientResponse::mock(
          req,
          status=200,
          headers={ "content-type": "text/event-stream" },
          body=sse_bad_body,
        ),
      )
    } else if url.contains("or-sse.test") {
      Ok(
        @Http.HttpClientResponse::mock(
          req,
          status=200,
          headers={ "content-type": "text/event-stream" },
          body=sse_ok_body,
        ),
      )
    } else {
      Ok(
        @Http.HttpClientResponse::mock(
          req,
          status=200,
          headers={ "content-type": "application/json" },
          body=chat_body,
        ),
      )
    }
  })

  let http_layer : @Effect.Layer[
    @Effect.Provided[@Http.HttpClient],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @Http.layer(mock_http)
  let http_layer_ai : @Effect.Layer[
    @Effect.Provided[@Http.HttpClient],
    @Ai.AiError,
    @Effect.NoEnv,
  ] = @Http.layer(mock_http)
  let api_key = @Providers.Redacted::make("sk-or-test")

  // 1. create_chat_completion + create_decisions + body_json + response
  let ok_client_layer : @Effect.Layer[
    @Effect.Provided[@AiOpenrouter.OpenRouterClient],
    @Ai.AiError,
    @Effect.NoEnv,
  ] = @AiOpenrouter.client_layer(api_key~, api_url="https://or-ok.test/api/v1").provide(
    http_layer_ai,
  )

  let chat_and_dec : @Effect.Effect[
    (Int32, String, Int32, String),
    @Ai.AiError,
    @Effect.Provided[@AiOpenrouter.OpenRouterClient],
  ] = @Effect.gen(g => {
    let cli = @AiOpenrouter.open_router_client().bind(g)
    let chat_opts = @AiOpenrouter.OpenRouterClientCreateChatCompletionOptions::from_json({
        "model": "openai/gpt-4o-mini",
        "messages": [{ "role": "user", "content": "hi" }],
      },
    )
    let chat_res = cli.create_chat_completion(chat_opts).bind(g)
    let dec_opts = @AiOpenrouter.OpenRouterClientCreateDecisionsOptions::from_json({
        "model": "openai/gpt-4o-mini",
        "state": { "msg": "hi" },
        "questions": {
          "route": {
            "type": "choice",
            "instructions": "pick",
            "criteria": { "fast": "quick", "slow": "deep" },
          },
        },
      },
    )
    let dec_res = cli.create_decisions(dec_opts).bind(g)
    (
      chat_res.response().status(),
      chat_res.body_json().stringify(),
      dec_res.response().status(),
      dec_res.body_json().stringify(),
    )
  })
  let (chat_st, chat_json, dec_st, dec_json) = chat_and_dec.provide_layer(
      ok_client_layer,
    )
    |> @Async.wait
  assert_eq(chat_st, 200)
  assert_true(chat_json.contains("\"gen-1\""))
  assert_true(chat_json.contains("\"hi there\""))
  assert_eq(dec_st, 200)
  assert_true(dec_json.contains("\"fast\""))

  // 2. create_chat_completion_stream SSE chunks + response
  let sse_client_layer : @Effect.Layer[
    @Effect.Provided[@AiOpenrouter.OpenRouterClient],
    @Ai.AiError,
    @Effect.NoEnv,
  ] = @AiOpenrouter.client_layer(api_key~, api_url="https://or-sse.test/api/v1").provide(
    http_layer_ai,
  )
  let sse_prog : @Effect.Effect[
    (Int32, Int32, String),
    @Ai.AiError,
    @Effect.Provided[@AiOpenrouter.OpenRouterClient],
  ] = @Effect.gen(g => {
    let cli = @AiOpenrouter.open_router_client().bind(g)
    let opts = @AiOpenrouter.OpenRouterClientCreateChatCompletionStreamOptions::from_json({
        "model": "openai/gpt-4o-mini",
        "messages": [{ "role": "user", "content": "hi" }],
      },
    )
    let sres = cli.create_chat_completion_stream(opts).bind(g)
    let chunks = sres.stream().run_collect().bind(g)
    let joined = chunks.map(fn(c) { c.stringify() }).join("|")
    (sres.response().status(), chunks.length(), joined)
  })
  let (sse_st, sse_len, sse_joined) = sse_prog.provide_layer(sse_client_layer)
    |> @Async.wait
  assert_eq(sse_st, 200)
  assert_eq(sse_len, 2)
  assert_true(sse_joined.contains("\"hel\""))
  assert_true(sse_joined.contains("\"lo\""))

  // 3. Inner SSE stream error decoded into @Ai.AiError
  let sse_err_layer : @Effect.Layer[
    @Effect.Provided[@AiOpenrouter.OpenRouterClient],
    @Ai.AiError,
    @Effect.NoEnv,
  ] = @AiOpenrouter.client_layer(
    api_key~,
    api_url="https://or-sse-err.test/api/v1",
  ).provide(http_layer_ai)
  let sse_err_prog : @Effect.Effect[
    @Effect.Exit[Array[Json], @Ai.AiError],
    @Ai.AiError,
    @Effect.Provided[@AiOpenrouter.OpenRouterClient],
  ] = @Effect.gen(g => {
    let cli = @AiOpenrouter.open_router_client().bind(g)
    let opts = @AiOpenrouter.OpenRouterClientCreateChatCompletionStreamOptions::from_json({
        "model": "openai/gpt-4o-mini",
        "messages": [{ "role": "user", "content": "bad" }],
      },
    )
    let sres = cli.create_chat_completion_stream(opts).bind(g)
    sres.stream().run_collect().exit().bind(g)
  })
  let sse_err_exit = sse_err_prog.provide_layer(sse_err_layer) |> @Async.wait
  assert_true(sse_err_exit is Failure(Fail(@Ai.AiError(..))))

  // 4. HTTP 500 decoded into @Ai.AiError
  let err500_layer : @Effect.Layer[
    @Effect.Provided[@AiOpenrouter.OpenRouterClient],
    @Ai.AiError,
    @Effect.NoEnv,
  ] = @AiOpenrouter.client_layer(api_key~, api_url="https://or-500.test/api/v1").provide(
    http_layer_ai,
  )
  let err500_prog : @Effect.Effect[
    @Effect.Exit[
      @AiOpenrouter.OpenRouterClientCreateChatCompletionResult,
      @Ai.AiError,
    ],
    @Ai.AiError,
    @Effect.Provided[@AiOpenrouter.OpenRouterClient],
  ] = @Effect.gen(g => {
    let cli = @AiOpenrouter.open_router_client().bind(g)
    let opts = @AiOpenrouter.OpenRouterClientCreateChatCompletionOptions::from_json({
        "model": "openai/gpt-4o-mini",
        "messages": [{ "role": "user", "content": "boom" }],
      },
    )
    cli.create_chat_completion(opts).exit().bind(g)
  })
  let err500_exit = err500_prog.provide_layer(err500_layer) |> @Async.wait
  assert_true(err500_exit is Failure(Fail(@Ai.AiError(..))))

  // 5. decision_model_layer and decision_layer provide @Ai.DecisionModel
  let dec_model_from_client : @Effect.Layer[
    @Effect.Provided[@Ai.DecisionModel],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @AiOpenrouter.decision_model_layer("openai/gpt-4o-mini").provide(
    @AiOpenrouter.client_layer(api_key~).provide(http_layer),
  )
  let dec_combined : @Effect.Layer[
    @Effect.Provided[@Ai.DecisionModel],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @AiOpenrouter.decision_layer(
    "openai/gpt-4o-mini",
    api_key~,
    api_url="https://or-ok.test/api/v1",
  ).provide(http_layer)
  let check_dm : @Effect.Effect[
    Bool,
    @Effect.NoError,
    @Effect.Provided[@Ai.DecisionModel],
  ] = @Ai.decision_model().map(fn(_dm) { true })
  assert_eq(check_dm.provide_layer(dec_model_from_client) |> @Async.wait, true)
  assert_eq(check_dm.provide_layer(dec_combined) |> @Async.wait, true)
}

///|
test "AiOpenrouter: OpenRouterLanguageModel.Config service and all 7 OpenRouterSchema exports" {
  // OpenRouterLanguageModel.Config service round-trip
  let cfg = @AiOpenrouter.OpenRouterLanguageModelConfig::from_json({
    "temperature": 0.3,
    "user": "u-1",
  })
  assert_true(cfg.to_json() is Object({ "user": String("u-1"), .. }))
  let cfg_prog : @Effect.Effect[
    Json,
    @Effect.NoError,
    @Effect.Provided[@AiOpenrouter.OpenRouterLanguageModelConfig],
  ] = @AiOpenrouter.open_router_language_model_config().map(fn(c) {
    c.to_json()
  })
  let provided : @Effect.Effect[Json, @Effect.NoError, @Effect.NoEnv] = cfg_prog.provide_service(
    cfg,
    fn(s) { s },
  )
  assert_true(
    provided.run_sync() is Object({ "temperature": Number(0.3, ..), .. }),
  )

  // All 7 OpenRouterSchema exports decode, validate, and produce JSON schema
  let choice_s = @AiOpenrouter.open_router_schema_choice_question()
  assert_true(
    choice_s.is_valid(
      choice_s.decode_json_value_sync({
        "type": "choice",
        "instructions": "pick",
        "criteria": { "a": "opt a" },
      }),
    ),
  )

  let score_s = @AiOpenrouter.open_router_schema_score_question()
  assert_true(
    score_s.is_valid(
      score_s.decode_json_value_sync({
        "type": "score",
        "instructions": "rate",
        "criteria": ["low", "high"],
      }),
    ),
  )

  let noul_s = @AiOpenrouter.open_router_schema_noul_question()
  assert_true(
    noul_s.is_valid(
      noul_s.decode_json_value_sync({
        "type": "noul",
        "instructions": "likely?",
      }),
    ),
  )

  let dec_q_s = @AiOpenrouter.open_router_schema_decisions_question()
  assert_true(
    dec_q_s.is_valid(
      dec_q_s.decode_json_value_sync({
        "type": "noul",
        "instructions": "likely?",
      }),
    ),
  )

  let ans_s = @AiOpenrouter.open_router_schema_answer()
  assert_true(
    ans_s.is_valid(
      ans_s.decode_json_value_sync({
        "type": "choice",
        "choice": "a",
        "confidence": 0.9,
      }),
    ),
  )

  let req_s = @AiOpenrouter.open_router_schema_decisions_request()
  assert_true(
    req_s.is_valid(
      req_s.decode_json_value_sync({
        "model": "openai/gpt-4o-mini",
        "state": { "k": "v" },
        "questions": {
          "q1": {
            "type": "choice",
            "instructions": "pick",
            "criteria": { "a": "opt a" },
          },
        },
      }),
    ),
  )
  assert_true(req_s.to_json_schema_document() is Object(_))

  let resp_s = @AiOpenrouter.open_router_schema_decisions_response()
  assert_true(
    resp_s.is_valid(
      resp_s.decode_json_value_sync({
        "id": "d1",
        "model": "openai/gpt-4o-mini",
        "provider": "openai",
        "answers": { "q1": { "type": "choice", "choice": "a" } },
        "usage": { "input_tokens": 1, "output_tokens": 1, "cost": 0 },
      }),
    ),
  )

  let all_schemas : Array[@Schema.Schema[@Schema.Unknown, @Schema.Unknown]] = [
    choice_s, score_s, noul_s, dec_q_s, ans_s, req_s, resp_s,
  ]
  assert_eq(all_schemas.length(), 7)
  let invalid = @Schema.json_to_unknown(12345)
  for s in all_schemas {
    assert_false(s.is_valid(invalid))
  }
}
