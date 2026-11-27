///|
async test "AiOpenai: typed client_layer, language_model_layer, model_layer, and embedding_layer discharge" {
  let mock_http = @Http.HttpClient::make(fn(req) {
    Ok(@Http.HttpClientResponse::mock(req, status=200, body="{}"))
  })
  let http_layer : @Effect.Layer[
    @Effect.Provided[@Http.HttpClient],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @Http.layer(mock_http)

  let api_key = @Providers.Redacted::make("sk-test-openai")
  let lm_layer : @Effect.Layer[
    @Effect.Provided[@Ai.LanguageModel],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @AiOpenai.model_layer(
    "gpt-4o-mini",
    api_key~,
    api_url="https://example.test/v1",
  ).provide(http_layer)
  let emb_layer : @Effect.Layer[
    @Effect.Provided[@Ai.EmbeddingModel],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @AiOpenai.embedding_layer("text-embedding-3-small", api_key~).provide(
    http_layer,
  )
  let client_only : @Effect.Layer[
    @Effect.Provided[@AiOpenai.OpenAiClient],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @AiOpenai.client_layer(api_key~).provide(http_layer)

  let check_lm : @Effect.Effect[
    Bool,
    @Effect.NoError,
    @Effect.Provided[@Ai.LanguageModel],
  ] = @Ai.language_model().map(fn(_lm) { true })
  let check_emb : @Effect.Effect[
    Bool,
    @Effect.NoError,
    @Effect.Provided[@Ai.EmbeddingModel],
  ] = @Ai.embedding_model().map(fn(_m) { true })
  let check_client : @Effect.Effect[
    Bool,
    @Effect.NoError,
    @Effect.Provided[@AiOpenai.OpenAiClient],
  ] = @AiOpenai.open_ai_client().map(fn(_c) { true })

  assert_eq(check_lm.provide_layer(lm_layer) |> @Async.wait, true)
  assert_eq(check_emb.provide_layer(emb_layer) |> @Async.wait, true)
  assert_eq(check_client.provide_layer(client_only) |> @Async.wait, true)
}

///|
async test "AiOpenai: create_embedding body_json and decision_layer work end-to-end" {
  let emb_body = "{\"object\":\"list\",\"model\":\"text-embedding-3-small\",\"data\":[{\"object\":\"embedding\",\"index\":0,\"embedding\":[0.25,0.75]}],\"usage\":{\"prompt_tokens\":2,\"total_tokens\":2}}"
  let mock_http = @Http.HttpClient::make(fn(req) {
    Ok(@Http.HttpClientResponse::mock(req, status=200, body=emb_body))
  })
  let http_layer : @Effect.Layer[
    @Effect.Provided[@Http.HttpClient],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @Http.layer(mock_http)
  let api_key = @Providers.Redacted::make("sk-test-openai")
  let client_layer : @Effect.Layer[
    @Effect.Provided[@AiOpenai.OpenAiClient],
    @Ai.AiError,
    @Effect.NoEnv,
  ] = @AiOpenai.client_layer(api_key~, api_url="https://example.test/v1").provide(
    @Http.layer(mock_http),
  )
  let prog : @Effect.Effect[
    String,
    @Ai.AiError,
    @Effect.Provided[@AiOpenai.OpenAiClient],
  ] = @Effect.gen(g => {
    let cli = @AiOpenai.open_ai_client().bind(g)
    let opts = @AiOpenai.OpenAiClientCreateEmbeddingOptions::from_json({
      "model": "text-embedding-3-small",
      "input": "hello",
    })
    let res = cli.create_embedding(opts).bind(g)
    res.body_json().stringify()
  })
  let json_out = prog.provide_layer(client_layer) |> @Async.wait
  assert_true(json_out.contains("\"text-embedding-3-small\""))
  assert_true(json_out.contains("0.25"))

  let dec_layer : @Effect.Layer[
    @Effect.Provided[@Ai.DecisionModel],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @AiOpenai.decision_layer("gpt-4o-mini", api_key~).provide(http_layer)
  let check_dec : @Effect.Effect[
    Bool,
    @Effect.NoError,
    @Effect.Provided[@Ai.DecisionModel],
  ] = @Ai.decision_model().map(fn(_d) { true })
  assert_eq(check_dec.provide_layer(dec_layer) |> @Async.wait, true)
}

///|
test "AiOpenai: OpenAiLanguageModel.Config service and all 23 OpenAiSchema exports" {
  // OpenAiLanguageModel.Config service round-trip
  let cfg = @AiOpenai.OpenAiLanguageModelConfig::from_json({
    "temperature": 0.4,
    "max_output_tokens": 256,
  })
  assert_true(cfg.to_json() is Object({ "temperature": Number(0.4, ..), .. }))
  let cfg_prog : @Effect.Effect[
    Json,
    @Effect.NoError,
    @Effect.Provided[@AiOpenai.OpenAiLanguageModelConfig],
  ] = @AiOpenai.open_ai_language_model_config().map(fn(c) { c.to_json() })
  let provided : @Effect.Effect[Json, @Effect.NoError, @Effect.NoEnv] = cfg_prog.provide_service(
    cfg,
    fn(s) { s },
  )
  assert_true(
    provided.run_sync()
    is Object({ "max_output_tokens": Number(256.0, ..), .. }),
  )

  // Sample OpenAiSchema decode/encode/JSON-Schema checks
  let inc_s = @AiOpenai.open_ai_schema_include_enum()
  assert_eq(
    @Schema.unknown_to_json(
      inc_s.decode_json_value_sync("reasoning.encrypted_content"),
    ),
    "reasoning.encrypted_content",
  )
  let status_s = @AiOpenai.open_ai_schema_message_status()
  assert_eq(
    @Schema.unknown_to_json(status_s.decode_json_value_sync("completed")),
    "completed",
  )
  let usage_s = @AiOpenai.open_ai_schema_response_usage()
  let decoded_usage = usage_s.decode_json_value_sync({
    "input_tokens": 10,
    "output_tokens": 5,
    "total_tokens": 15,
    "input_tokens_details": { "cached_tokens": 0 },
    "output_tokens_details": { "reasoning_tokens": 0 },
  })
  assert_true(usage_s.is_valid(decoded_usage))
  assert_true(usage_s.to_json_schema_document() is Object(_))

  let emb_s = @AiOpenai.open_ai_schema_embedding()
  assert_true(
    emb_s.is_valid(
      emb_s.decode_json_value_sync({
        "object": "embedding",
        "index": 0,
        "embedding": [0.1, 0.2],
      }),
    ),
  )

  let emb_req_s = @AiOpenai.open_ai_schema_create_embedding_request()
  assert_true(
    emb_req_s.is_valid(
      emb_req_s.decode_json_value_sync({
        "model": "text-embedding-3-small",
        "input": "hi",
      }),
    ),
  )

  // All 23 OpenAiSchema exports resolve cleanly and reject non-matching primitive input
  let all_schemas : Array[@Schema.Schema[@Schema.Unknown, @Schema.Unknown]] = [
    @AiOpenai.open_ai_schema_include_enum(),
    @AiOpenai.open_ai_schema_message_status(),
    @AiOpenai.open_ai_schema_input_content(),
    @AiOpenai.open_ai_schema_summary_text_content(),
    @AiOpenai.open_ai_schema_annotation(),
    @AiOpenai.open_ai_schema_reasoning_item(),
    @AiOpenai.open_ai_schema_input_item(),
    @AiOpenai.open_ai_schema_tool(),
    @AiOpenai.open_ai_schema_tool_choice(),
    @AiOpenai.open_ai_schema_text_response_format_configuration(),
    @AiOpenai.open_ai_schema_create_response(),
    @AiOpenai.open_ai_schema_response_usage(),
    @AiOpenai.open_ai_schema_prompt_cache_diagnostics(),
    @AiOpenai.open_ai_schema_response(),
    @AiOpenai.open_ai_schema_response_stream_event(),
    @AiOpenai.open_ai_schema_embedding(),
    @AiOpenai.open_ai_schema_create_embedding_request(),
    @AiOpenai.open_ai_schema_create_embedding_response(),
    @AiOpenai.open_ai_schema_decision_question(),
    @AiOpenai.open_ai_schema_decision_input_content(),
    @AiOpenai.open_ai_schema_create_decisions_request(),
    @AiOpenai.open_ai_schema_decision_answer(),
    @AiOpenai.open_ai_schema_create_decisions_response(),
  ]
  assert_eq(all_schemas.length(), 23)
  let invalid = @Schema.json_to_unknown(12345)
  for s in all_schemas {
    assert_false(s.is_valid(invalid))
  }
}
