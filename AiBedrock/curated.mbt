// Curated MoonBit typed client and model layers for @effect/ai-amazon-bedrock.

///|
fn[T] opt_redacted_js(v : @Providers.Redacted[T]?) -> @ffi.Js {
  match v {
    Some(r) => @ffi.js(r)
    None => @ffi.ffi_undefined()
  }
}

///|
extern "js" fn ffi_curated_client_layer(
  region : String?,
  api_url : String?,
  access_key_id : String?,
  secret_access_key : @ffi.Js,
  session_token : @ffi.Js,
  api_key : @ffi.Js,
) -> () -> @ffi.Js =
  #| (region, apiUrl, accessKeyId, secretAccessKey, sessionToken, apiKey) => () =>
  #|   import("@effect/ai-amazon-bedrock/AmazonBedrockClient").then((m) => {
  #|     const opts = {};
  #|     if (region !== undefined) opts.region = region;
  #|     if (apiUrl !== undefined) opts.apiUrl = apiUrl;
  #|     if (accessKeyId !== undefined) opts.accessKeyId = accessKeyId;
  #|     if (secretAccessKey !== undefined) opts.secretAccessKey = secretAccessKey;
  #|     if (sessionToken !== undefined) opts.sessionToken = sessionToken;
  #|     if (apiKey !== undefined) opts.apiKey = apiKey;
  #|     return m.layer(opts);
  #|   })

///|
extern "js" fn ffi_curated_language_model_layer(
  model : String,
) -> () -> @ffi.Js =
  #| (model) => () =>
  #|   import("@effect/ai-amazon-bedrock/AmazonBedrockLanguageModel").then((m) => m.layer({ model }))

///|
/// Typed `@effect/ai-amazon-bedrock/AmazonBedrockClient.layer` requiring
/// `@Crypto.HasDigest + @Http.HasHttpClient + @Crypto.HasMac` in `RIn`
/// and providing `AmazonBedrockClient`.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/AiBedrock`.
pub fn[E, RIn : @Crypto.HasDigest + @Http.HasHttpClient + @Crypto.HasMac] client_layer(
  region? : String,
  api_url? : String,
  access_key_id? : String,
  secret_access_key? : @Providers.Redacted[String],
  session_token? : @Providers.Redacted[String],
  api_key? : @Providers.Redacted[String],
) -> @Effect.Layer[@Effect.Provided[AmazonBedrockClient], E, RIn] {
  let _cap_digest : (RIn) -> @Effect.Provided[@Crypto.Digest] = @Crypto.HasDigest::digest_cap
  ignore(_cap_digest)
  let _cap_http : (RIn) -> @Effect.Provided[@Http.HttpClient] = @Http.HasHttpClient::http_client_cap
  ignore(_cap_http)
  let _cap_mac : (RIn) -> @Effect.Provided[@Crypto.Mac] = @Crypto.HasMac::mac_cap
  ignore(_cap_mac)
  @Effect.Layer::unsafe_from_promise(
    ffi_curated_client_layer(
      region,
      api_url,
      access_key_id,
      opt_redacted_js(secret_access_key),
      opt_redacted_js(session_token),
      opt_redacted_js(api_key),
    ),
  )
}

///|
/// `@effect/ai-amazon-bedrock/AmazonBedrockLanguageModel.layer` requiring
/// `HasAmazonBedrockClient` in `RIn`.
///
/// - **Upstream**: `@effect/ai-amazon-bedrock/AmazonBedrockLanguageModel.layer`
/// - **API Docs**: https://effect.website/docs/v4/api/ai-amazon-bedrock/AmazonBedrockLanguageModel#layer
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/ai/amazon-bedrock/src/AmazonBedrockLanguageModel.ts#L498
pub fn[E, RIn : HasAmazonBedrockClient] language_model_layer(
  model : String,
) -> @Effect.Layer[@Effect.Provided[@Ai.LanguageModel], E, RIn] {
  let _cap_client : (RIn) -> @Effect.Provided[AmazonBedrockClient] = HasAmazonBedrockClient::amazon_bedrock_client_cap
  ignore(_cap_client)
  @Effect.Layer::unsafe_from_promise(ffi_curated_language_model_layer(model))
}

///|
/// Combined `@Ai.LanguageModel` layer backed by
/// `@Crypto.HasDigest + @Http.HasHttpClient + @Crypto.HasMac` in `RIn`.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/AiBedrock`.
pub fn[E, RIn : @Crypto.HasDigest + @Http.HasHttpClient + @Crypto.HasMac] model_layer(
  model : String,
  region? : String,
  api_url? : String,
  access_key_id? : String,
  secret_access_key? : @Providers.Redacted[String],
  session_token? : @Providers.Redacted[String],
  api_key? : @Providers.Redacted[String],
) -> @Effect.Layer[@Effect.Provided[@Ai.LanguageModel], E, RIn] {
  language_model_layer(model).provide(
    client_layer(
      region?,
      api_url?,
      access_key_id?,
      secret_access_key?,
      session_token?,
      api_key?,
    ),
  )
}
