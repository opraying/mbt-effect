// Curated MoonBit typed client and model layers for @effect/ai-anthropic.

///|
fn[T] opt_redacted_js(v : @Providers.Redacted[T]?) -> @ffi.Js {
  match v {
    Some(r) => @ffi.js(r)
    None => @ffi.ffi_undefined()
  }
}

///|
extern "js" fn ffi_curated_client_layer(
  api_key : @ffi.Js,
  api_url : String?,
  api_version : String?,
) -> () -> @ffi.Js =
  #| (apiKey, apiUrl, apiVersion) => () =>
  #|   import("@effect/ai-anthropic/AnthropicClient").then((m) => {
  #|     const opts = {};
  #|     if (apiKey !== undefined) opts.apiKey = apiKey;
  #|     if (apiUrl !== undefined) opts.apiUrl = apiUrl;
  #|     if (apiVersion !== undefined) opts.apiVersion = apiVersion;
  #|     return m.layer(opts);
  #|   })

///|
extern "js" fn ffi_curated_language_model_layer(
  model : String,
) -> () -> @ffi.Js =
  #| (model) => () =>
  #|   import("@effect/ai-anthropic/AnthropicLanguageModel").then((m) => m.layer({ model }))

///|
/// Typed `@effect/ai-anthropic/AnthropicClient.layer` requiring `@Http.HasHttpClient` in `RIn`
/// and providing `AnthropicClient`.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/AiAnthropic`.
pub fn[E, RIn : @Http.HasHttpClient] client_layer(
  api_key? : @Providers.Redacted[String],
  api_url? : String,
  api_version? : String,
) -> @Effect.Layer[@Effect.Provided[AnthropicClient], E, RIn] {
  let _cap_http : (RIn) -> @Effect.Provided[@Http.HttpClient] = @Http.HasHttpClient::http_client_cap
  ignore(_cap_http)
  @Effect.Layer::unsafe_from_promise(
    ffi_curated_client_layer(opt_redacted_js(api_key), api_url, api_version),
  )
}

///|
/// `@effect/ai-anthropic/AnthropicLanguageModel.layer` requiring `HasAnthropicClient` in `RIn`.
///
/// - **Upstream**: `@effect/ai-anthropic/AnthropicLanguageModel.layer`
/// - **API Docs**: https://effect.website/docs/v4/api/ai-anthropic/AnthropicLanguageModel#layer
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/ai/anthropic/src/AnthropicLanguageModel.ts#L842
pub fn[E, RIn : HasAnthropicClient] language_model_layer(
  model : String,
) -> @Effect.Layer[@Effect.Provided[@Ai.LanguageModel], E, RIn] {
  let _cap_client : (RIn) -> @Effect.Provided[AnthropicClient] = HasAnthropicClient::anthropic_client_cap
  ignore(_cap_client)
  @Effect.Layer::unsafe_from_promise(ffi_curated_language_model_layer(model))
}

///|
/// Combined `@Ai.LanguageModel` layer backed by `@Http.HasHttpClient` in `RIn`.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/AiAnthropic`.
pub fn[E, RIn : @Http.HasHttpClient] model_layer(
  model : String,
  api_key? : @Providers.Redacted[String],
  api_url? : String,
  api_version? : String,
) -> @Effect.Layer[@Effect.Provided[@Ai.LanguageModel], E, RIn] {
  language_model_layer(model).provide(
    client_layer(api_key?, api_url?, api_version?),
  )
}
