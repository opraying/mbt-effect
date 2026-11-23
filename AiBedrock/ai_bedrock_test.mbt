///|
struct BedrockDeps {
  http : @Effect.Provided[@Http.HttpClient]
  crypto : @Crypto.CryptoServices
}

///|
impl @Http.HasHttpClient for BedrockDeps with fn http_client_cap(self) {
  self.http
}

///|
impl @Crypto.HasDigest for BedrockDeps with fn digest_cap(self) {
  self.crypto.digest_cap()
}

///|
impl @Crypto.HasMac for BedrockDeps with fn mac_cap(self) {
  self.crypto.mac_cap()
}

///|
async test "AiBedrock: typed client_layer, language_model_layer, and model_layer discharge" {
  let mock_http = @Http.HttpClient::make(fn(req) {
    Ok(@Http.HttpClientResponse::mock(req, status=200, body="{}"))
  })
  let http_layer : @Effect.Layer[
    @Effect.Provided[@Http.HttpClient],
    @Crypto.CryptoError,
    @Effect.NoEnv,
  ] = @Http.layer(mock_http)
  let crypto_layer : @Effect.Layer[
    @Crypto.CryptoServices,
    @Crypto.CryptoError,
    @Effect.NoEnv,
  ] = @Crypto.web_crypto_layer_async()
  let deps_layer : @Effect.Layer[
    BedrockDeps,
    @Crypto.CryptoError,
    @Effect.NoEnv,
  ] = @Effect.Layer::merge2(http_layer, crypto_layer, fn(
    http,
    crypto,
  ) -> BedrockDeps {
    { http, crypto, }
  })

  let api_key = @Providers.Redacted::make("br-test-key")
  let lm_layer : @Effect.Layer[
    @Effect.Provided[@Ai.LanguageModel],
    @Crypto.CryptoError,
    @Effect.NoEnv,
  ] = @AiBedrock.model_layer(
    "anthropic.claude-3-5-sonnet",
    region="us-east-1",
    api_key~,
  ).provide(deps_layer)
  let client_only : @Effect.Layer[
    @Effect.Provided[@AiBedrock.AmazonBedrockClient],
    @Crypto.CryptoError,
    @Effect.NoEnv,
  ] = @AiBedrock.client_layer(region="us-west-2", api_key~).provide(deps_layer)

  let check_lm : @Effect.Effect[
    Bool,
    @Crypto.CryptoError,
    @Effect.Provided[@Ai.LanguageModel],
  ] = @Ai.language_model().map(fn(_lm) { true })
  let check_client : @Effect.Effect[
    Bool,
    @Crypto.CryptoError,
    @Effect.Provided[@AiBedrock.AmazonBedrockClient],
  ] = @AiBedrock.amazon_bedrock_client().map(fn(_c) { true })

  assert_eq(check_lm.provide_layer(lm_layer) |> @Async.wait, true)
  assert_eq(check_client.provide_layer(client_only) |> @Async.wait, true)
}
