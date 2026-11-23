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
