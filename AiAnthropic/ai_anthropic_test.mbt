///|
async test "AiAnthropic: typed client_layer, language_model_layer, and model_layer discharge" {
  let mock_http = @Http.HttpClient::make(fn(req) {
    Ok(@Http.HttpClientResponse::mock(req, status=200, body="{}"))
  })
  let http_layer : @Effect.Layer[
    @Effect.Provided[@Http.HttpClient],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @Http.layer(mock_http)

  let api_key = @Providers.Redacted::make("sk-ant-test")
  let lm_layer : @Effect.Layer[
    @Effect.Provided[@Ai.LanguageModel],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @AiAnthropic.model_layer(
    "claude-sonnet-4-5",
    api_key~,
    api_url="https://anthropic.example.test",
    api_version="2023-06-01",
  ).provide(http_layer)
  let client_only : @Effect.Layer[
    @Effect.Provided[@AiAnthropic.AnthropicClient],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @AiAnthropic.client_layer(api_key~).provide(http_layer)

  let check_lm : @Effect.Effect[
    Bool,
    @Effect.NoError,
    @Effect.Provided[@Ai.LanguageModel],
  ] = @Ai.language_model().map(fn(_lm) { true })
  let check_client : @Effect.Effect[
    Bool,
    @Effect.NoError,
    @Effect.Provided[@AiAnthropic.AnthropicClient],
  ] = @AiAnthropic.anthropic_client().map(fn(_c) { true })

  assert_eq(check_lm.provide_layer(lm_layer) |> @Async.wait, true)
  assert_eq(check_client.provide_layer(client_only) |> @Async.wait, true)
}

///|
async test "AiAnthropic: typed generated layer overrides and create_message accessors" {
  let msg_body = "{\"id\":\"msg_01\",\"type\":\"message\",\"role\":\"assistant\",\"content\":[{\"type\":\"text\",\"text\":\"hello anthropic\"}],\"model\":\"claude-sonnet-4-5\",\"stop_reason\":\"end_turn\",\"stop_sequence\":null,\"usage\":{\"input_tokens\":3,\"output_tokens\":5}}"
  let mock_http = @Http.HttpClient::make(fn(req) {
    Ok(@Http.HttpClientResponse::mock(req, status=200, body=msg_body))
  })
  let http_layer : @Effect.Layer[
    @Effect.Provided[@Http.HttpClient],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @Http.layer(mock_http)
  let client_opts = @AiAnthropic.AnthropicClientOptions::from_json({
    "apiUrl": "https://anthropic.example.test",
  })
  let ant_client_layer : @Effect.Layer[
    @Effect.Provided[@AiAnthropic.AnthropicClient],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @AiAnthropic.anthropic_client_layer(client_opts).provide(http_layer)
  let ant_lm_layer : @Effect.Layer[
    @Effect.Provided[@Ai.LanguageModel],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @AiAnthropic.anthropic_language_model_model(
    "claude-sonnet-4-5",
    max_tokens=64.0,
    temperature=0.2,
  ).provide(ant_client_layer)

  let check_lm : @Effect.Effect[
    Bool,
    @Effect.NoError,
    @Effect.Provided[@Ai.LanguageModel],
  ] = @Ai.language_model().map(fn(_m) { true })
  assert_eq(check_lm.provide_layer(ant_lm_layer) |> @Async.wait, true)

  let req_opts = @AiAnthropic.AnthropicClientOptions::from_json({
    "payload": {
      "model": "claude-sonnet-4-5",
      "max_tokens": 16,
      "messages": [{ "role": "user", "content": "hi" }],
    },
  })
  let prog : @Effect.Effect[
    (Int32, String),
    @Ai.AiError,
    @Effect.Provided[@AiAnthropic.AnthropicClient],
  ] = @AiAnthropic.anthropic_client().flat_map(fn(cli) {
    cli
    .create_message(options=req_opts)
    .map(fn(res) { (res.response().status(), res.body_json().stringify()) })
  })
  let ant_client_prog_layer : @Effect.Layer[
    @Effect.Provided[@AiAnthropic.AnthropicClient],
    @Ai.AiError,
    @Effect.NoEnv,
  ] = @AiAnthropic.anthropic_client_layer(client_opts).provide(
    @Http.layer(mock_http),
  )
  let (status, json_str) = prog.provide_layer(ant_client_prog_layer)
    |> @Async.wait
  assert_eq(status, 200)
  assert_true(json_str.contains("msg_01"))
  assert_true(json_str.contains("hello anthropic"))
}
