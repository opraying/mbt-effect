// Curated MoonBit typed client and model layers for @effect/ai-openai-compat.

///|
fn[T] opt_redacted_js(v : @Providers.Redacted[T]?) -> @ffi.Js {
  match v {
    Some(r) => @ffi.js(r)
    None => @ffi.ffi_undefined()
  }
}

///|
extern "js" fn ffi_curated_client_layer(
  api_url : String,
  api_key : @ffi.Js,
  organization_id : @ffi.Js,
  project_id : @ffi.Js,
) -> () -> @ffi.Js =
  #| (apiUrl, apiKey, organizationId, projectId) => () =>
  #|   import("@effect/ai-openai-compat/OpenAiClient").then((m) => {
  #|     const opts = { apiUrl };
  #|     if (apiKey !== undefined) opts.apiKey = apiKey;
  #|     if (organizationId !== undefined) opts.organizationId = organizationId;
  #|     if (projectId !== undefined) opts.projectId = projectId;
  #|     return m.layer(opts);
  #|   })

///|
extern "js" fn ffi_curated_language_model_layer(
  model : String,
) -> () -> @ffi.Js =
  #| (model) => () =>
  #|   import("@effect/ai-openai-compat/OpenAiLanguageModel").then((m) => m.layer({ model }))

///|
extern "js" fn ffi_curated_embedding_model_layer(
  model : String,
) -> () -> @ffi.Js =
  #| (model) => () =>
  #|   import("@effect/ai-openai-compat/OpenAiEmbeddingModel").then((m) => m.layer({ model }))

///|
/// Typed `@effect/ai-openai-compat/OpenAiClient.layer` requiring `@Http.HasHttpClient` in `RIn`
/// and providing `OpenAiClient`.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/AiOpenaiCompat`.
pub fn[E, RIn : @Http.HasHttpClient] client_layer(
  api_url : String,
  api_key? : @Providers.Redacted[String],
  organization_id? : @Providers.Redacted[String],
  project_id? : @Providers.Redacted[String],
) -> @Effect.Layer[@Effect.Provided[OpenAiClient], E, RIn] {
  let _cap_http : (RIn) -> @Effect.Provided[@Http.HttpClient] = @Http.HasHttpClient::http_client_cap
  ignore(_cap_http)
  @Effect.Layer::unsafe_from_promise(
    ffi_curated_client_layer(
      api_url,
      opt_redacted_js(api_key),
      opt_redacted_js(organization_id),
      opt_redacted_js(project_id),
    ),
  )
}

///|
/// `@effect/ai-openai-compat/OpenAiLanguageModel.layer` requiring `HasOpenAiClient` in `RIn`.
///
/// - **Upstream**: `@effect/ai-openai-compat/OpenAiLanguageModel.layer`
/// - **API Docs**: https://effect.website/docs/v4/api/ai-openai-compat/OpenAiLanguageModel#layer
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/ai/openai-compat/src/OpenAiLanguageModel.ts#L725
pub fn[E, RIn : HasOpenAiClient] language_model_layer(
  model : String,
) -> @Effect.Layer[@Effect.Provided[@Ai.LanguageModel], E, RIn] {
  let _cap_client : (RIn) -> @Effect.Provided[OpenAiClient] = HasOpenAiClient::open_ai_client_cap
  ignore(_cap_client)
  @Effect.Layer::unsafe_from_promise(ffi_curated_language_model_layer(model))
}

///|
/// Combined `@Ai.LanguageModel` layer backed by `@Http.HasHttpClient` in `RIn`.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/AiOpenaiCompat`.
pub fn[E, RIn : @Http.HasHttpClient] model_layer(
  model : String,
  api_url : String,
  api_key? : @Providers.Redacted[String],
  organization_id? : @Providers.Redacted[String],
  project_id? : @Providers.Redacted[String],
) -> @Effect.Layer[@Effect.Provided[@Ai.LanguageModel], E, RIn] {
  language_model_layer(model).provide(
    client_layer(api_url, api_key?, organization_id?, project_id?),
  )
}

///|
/// `@effect/ai-openai-compat/OpenAiEmbeddingModel.layer` requiring `HasOpenAiClient` in `RIn`.
///
/// - **Upstream**: `@effect/ai-openai-compat/OpenAiEmbeddingModel.layer`
/// - **API Docs**: https://effect.website/docs/v4/api/ai-openai-compat/OpenAiEmbeddingModel#layer
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/ai/openai-compat/src/OpenAiEmbeddingModel.ts#L164
pub fn[E, RIn : HasOpenAiClient] embedding_model_layer(
  model : String,
) -> @Effect.Layer[@Effect.Provided[@Ai.EmbeddingModel], E, RIn] {
  let _cap_client : (RIn) -> @Effect.Provided[OpenAiClient] = HasOpenAiClient::open_ai_client_cap
  ignore(_cap_client)
  @Effect.Layer::unsafe_from_promise(ffi_curated_embedding_model_layer(model))
}

///|
/// Combined `@Ai.EmbeddingModel` layer backed by `@Http.HasHttpClient` in `RIn`.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/AiOpenaiCompat`.
pub fn[E, RIn : @Http.HasHttpClient] embedding_layer(
  model : String,
  api_url : String,
  api_key? : @Providers.Redacted[String],
  organization_id? : @Providers.Redacted[String],
  project_id? : @Providers.Redacted[String],
) -> @Effect.Layer[@Effect.Provided[@Ai.EmbeddingModel], E, RIn] {
  embedding_model_layer(model).provide(
    client_layer(api_url, api_key?, organization_id?, project_id?),
  )
}
