///|
async test "AiOpenaiCompat: typed client_layer, model_layer, and embedding_layer discharge" {
  let mock_http = @Http.HttpClient::make(fn(req) {
    Ok(@Http.HttpClientResponse::mock(req, status=200, body="{}"))
  })
  let http_layer : @Effect.Layer[
    @Effect.Provided[@Http.HttpClient],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @Http.layer(mock_http)

  let api_key = @Providers.Redacted::make("sk-test-compat")
  let lm_layer : @Effect.Layer[
    @Effect.Provided[@Ai.LanguageModel],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @AiOpenaiCompat.model_layer(
    "llama-3.3-70b",
    "https://compat.example.test/v1",
    api_key~,
  ).provide(http_layer)
  let emb_layer : @Effect.Layer[
    @Effect.Provided[@Ai.EmbeddingModel],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @AiOpenaiCompat.embedding_layer(
    "nomic-embed-text",
    "https://compat.example.test/v1",
    api_key~,
  ).provide(http_layer)
  let client_only : @Effect.Layer[
    @Effect.Provided[@AiOpenaiCompat.OpenAiClient],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @AiOpenaiCompat.client_layer("https://compat.example.test/v1", api_key~).provide(
    http_layer,
  )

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
    @Effect.Provided[@AiOpenaiCompat.OpenAiClient],
  ] = @AiOpenaiCompat.open_ai_client().map(fn(_c) { true })

  assert_eq(check_lm.provide_layer(lm_layer) |> @Async.wait, true)
  assert_eq(check_emb.provide_layer(emb_layer) |> @Async.wait, true)
  assert_eq(check_client.provide_layer(client_only) |> @Async.wait, true)
}

///|
async test "AiOpenaiCompat: typed generated layer overrides and create_response accessors" {
  let chat_body = "{\"id\":\"chatcmpl_1\",\"model\":\"gpt-4o-mini\",\"created\":1700000000,\"choices\":[{\"index\":0,\"finish_reason\":\"stop\",\"message\":{\"role\":\"assistant\",\"content\":\"ok compat\"}}]}"
  let mock_http = @Http.HttpClient::make(fn(req) {
    Ok(@Http.HttpClientResponse::mock(req, status=200, body=chat_body))
  })
  let http_layer : @Effect.Layer[
    @Effect.Provided[@Http.HttpClient],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @Http.layer(mock_http)
  let client_opts = @AiOpenaiCompat.OpenAiClientOptions::from_json({
    "apiUrl": "https://compat.example.test/v1",
  })
  let compat_client_layer : @Effect.Layer[
    @Effect.Provided[@AiOpenaiCompat.OpenAiClient],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @AiOpenaiCompat.open_ai_client_layer(client_opts).provide(http_layer)
  let compat_lm_layer : @Effect.Layer[
    @Effect.Provided[@Ai.LanguageModel],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @AiOpenaiCompat.open_ai_language_model_model(
    "gpt-4o-mini",
    temperature=0.1,
  ).provide(compat_client_layer)
  let compat_emb_layer : @Effect.Layer[
    @Effect.Provided[@Ai.EmbeddingModel],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @AiOpenaiCompat.open_ai_embedding_model_model("text-embedding-3-small").provide(
    compat_client_layer,
  )

  let check_lm : @Effect.Effect[
    Bool,
    @Effect.NoError,
    @Effect.Provided[@Ai.LanguageModel],
  ] = @Ai.language_model().map(fn(_m) { true })
  let check_emb : @Effect.Effect[
    Bool,
    @Effect.NoError,
    @Effect.Provided[@Ai.EmbeddingModel],
  ] = @Ai.embedding_model().map(fn(_m) { true })
  assert_eq(check_lm.provide_layer(compat_lm_layer) |> @Async.wait, true)
  assert_eq(check_emb.provide_layer(compat_emb_layer) |> @Async.wait, true)

  let _opts_handle = @AiOpenaiCompat.OpenAiClientOptionsHandle::from_json({
    "temperature": 0.5,
  })
  let req = @AiOpenaiCompat.ChatCompletionRequest::from_json({
    "model": "gpt-4o-mini",
    "messages": [{ "role": "user", "content": "hi" }],
  })
  let prog : @Effect.Effect[
    (Int32, String),
    @Ai.AiError,
    @Effect.Provided[@AiOpenaiCompat.OpenAiClient],
  ] = @AiOpenaiCompat.open_ai_client().flat_map(fn(cli) {
    cli
    .create_response(req)
    .map(fn(res) { (res.response().status(), res.body_json().stringify()) })
  })
  let compat_client_prog_layer : @Effect.Layer[
    @Effect.Provided[@AiOpenaiCompat.OpenAiClient],
    @Ai.AiError,
    @Effect.NoEnv,
  ] = @AiOpenaiCompat.open_ai_client_layer(client_opts).provide(
    @Http.layer(mock_http),
  )
  let (status, json_str) = prog.provide_layer(compat_client_prog_layer)
    |> @Async.wait
  assert_eq(status, 200)
  assert_true(json_str.contains("chatcmpl_1"))
  assert_true(json_str.contains("ok compat"))
}

///|
async test "AiOpenaiCompat: OpenAiLanguageModelConfig ServiceTag, layer, and override" {
  assert_eq(
    @AiOpenaiCompat.OpenAiLanguageModelConfig::service_id(),
    "@effect/ai-openai-compat/OpenAiLanguageModel/Config",
  )
  let cfg = @AiOpenaiCompat.OpenAiLanguageModelConfig::from_json({
    "temperature": 0.25,
    "max_completion_tokens": 128,
  })
  assert_true(cfg.to_json() is Object({ "temperature": Number(0.25, ..), .. }))
  let cfg_layer : @Effect.Layer[
    @Effect.Provided[@AiOpenaiCompat.OpenAiLanguageModelConfig],
    Error,
    @Effect.NoEnv,
  ] = @Effect.Layer::succeed(cfg)
  let read_prog : @Effect.Effect[
    Json,
    Error,
    @Effect.Provided[@AiOpenaiCompat.OpenAiLanguageModelConfig],
  ] = @AiOpenaiCompat.open_ai_language_model_config().map(fn(c) { c.to_json() })
  let read_back = read_prog.provide_layer(cfg_layer) |> @Async.wait
  assert_true(
    read_back
    is Object(
      {
        "temperature": Number(0.25, ..),
        "max_completion_tokens": Number(128.0, ..),
        ..
      },
    ),
  )
  let overridden = @AiOpenaiCompat.open_ai_language_model_with_config_override(
      @AiOpenaiCompat.open_ai_language_model_config().map(fn(c) { c.to_json() }),
      @AiOpenaiCompat.OpenAiLanguageModelOverrides::from_json({
        "temperature": 0.75,
      }),
    ).provide_layer(cfg_layer)
    |> @Async.wait
  assert_true(overridden is Object({ "temperature": Number(0.75, ..), .. }))
}
