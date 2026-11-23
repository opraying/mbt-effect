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
