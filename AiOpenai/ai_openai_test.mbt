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
