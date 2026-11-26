// Curated MoonBit bindings and typed client/model layers for @effect/ai-openai.

///|
#external
pub type OpenAiClientCreateDecisionsOptions

///|
#external
pub type OpenAiClientCreateDecisionsResult

///|
#external
pub type OpenAiClientCreateEmbeddingOptions

///|
#external
pub type OpenAiClientCreateEmbeddingResult

///|
#external
pub type OpenAiClientCreateResponseOptions

///|
#external
pub type OpenAiClientCreateResponseResult

///|
#external
pub type OpenAiClientCreateResponseStreamOptions

///|
#external
pub type OpenAiClientCreateResponseStreamResult

///|
/// `OpenAiClient` service from `@effect/ai-openai/OpenAiClient`.
#external
pub type OpenAiClient

///|
pub impl @Effect.ServiceTag for OpenAiClient with fn service_id() {
  "@effect/ai-openai/OpenAiClient"
}

///|
pub extend OpenAiClient with @Effect.ServiceTag::{service_id}

///|
pub(open) trait HasOpenAiClient {
  fn open_ai_client_cap(Self) -> @Effect.Provided[OpenAiClient]
}

///|
pub impl HasOpenAiClient for @Effect.Provided[OpenAiClient] with fn open_ai_client_cap(
  self,
) {
  self
}

///|
/// Retrieve `OpenAiClient` from the Effect environment.
///
/// - **Upstream**: `@effect/ai-openai/OpenAiClient.OpenAiClient`
/// - **API Docs**: https://effect.website/docs/v4/api/ai-openai/OpenAiClient#OpenAiClient
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/ai/openai/src/OpenAiClient.ts#L122
pub fn[E, R : HasOpenAiClient] open_ai_client() -> @Effect.Effect[
  OpenAiClient,
  E,
  R,
] {
  let _cap : (R) -> @Effect.Provided[OpenAiClient] = HasOpenAiClient::open_ai_client_cap
  ignore(_cap)
  @Effect.service(HasOpenAiClient::open_ai_client_cap)
}

///|
extern "js" fn ffi_curated_open_ai_client_create_response(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.createResponse(options)

///|
extern "js" fn ffi_curated_open_ai_client_create_response_stream(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.createResponseStream(options)

///|
extern "js" fn ffi_curated_open_ai_client_create_embedding(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.createEmbedding(options)

///|
extern "js" fn ffi_curated_open_ai_client_create_decisions(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.createDecisions(options)

///|
/// `OpenAiClient.createResponse`: Create a response using the OpenAI responses endpoint.
///
/// - **Upstream**: `@effect/ai-openai/OpenAiClient.OpenAiClient.createResponse`
/// - **API Docs**: https://effect.website/docs/v4/api/ai-openai/OpenAiClient#OpenAiClient
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/ai/openai/src/OpenAiClient.ts#L67
pub fn[E, R] OpenAiClient::create_response(
  self : OpenAiClient,
  options? : OpenAiClientCreateResponseOptions,
) -> @Effect.Effect[OpenAiClientCreateResponseResult, E, R] {
  @Effect.unsafe_from_js(
    ffi_curated_open_ai_client_create_response(
      @ffi.js(self),
      match options {
        Some(v) => @ffi.js(v)
        None => @ffi.ffi_undefined()
      },
    ),
  )
}

///|
/// `OpenAiClient.createResponseStream`: Create a streaming response using the OpenAI responses endpoint.
///
/// - **Upstream**: `@effect/ai-openai/OpenAiClient.OpenAiClient.createResponseStream`
/// - **API Docs**: https://effect.website/docs/v4/api/ai-openai/OpenAiClient#OpenAiClient
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/ai/openai/src/OpenAiClient.ts#L77
pub fn[E, R] OpenAiClient::create_response_stream(
  self : OpenAiClient,
  options? : OpenAiClientCreateResponseStreamOptions,
) -> @Effect.Effect[OpenAiClientCreateResponseStreamResult, E, R] {
  @Effect.unsafe_from_js(
    ffi_curated_open_ai_client_create_response_stream(
      @ffi.js(self),
      match options {
        Some(v) => @ffi.js(v)
        None => @ffi.ffi_undefined()
      },
    ),
  )
}

///|
/// `OpenAiClient.createEmbedding`: Create embeddings using the OpenAI embeddings endpoint.
///
/// - **Upstream**: `@effect/ai-openai/OpenAiClient.OpenAiClient.createEmbedding`
/// - **API Docs**: https://effect.website/docs/v4/api/ai-openai/OpenAiClient#OpenAiClient
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/ai/openai/src/OpenAiClient.ts#L90
pub fn[E, R] OpenAiClient::create_embedding(
  self : OpenAiClient,
  options? : OpenAiClientCreateEmbeddingOptions,
) -> @Effect.Effect[OpenAiClientCreateEmbeddingResult, E, R] {
  @Effect.unsafe_from_js(
    ffi_curated_open_ai_client_create_embedding(
      @ffi.js(self),
      match options {
        Some(v) => @ffi.js(v)
        None => @ffi.ffi_undefined()
      },
    ),
  )
}

///|
/// `OpenAiClient.createDecisions`: Answer decision questions using the OpenAI decisions endpoint.
///
/// - **Upstream**: `@effect/ai-openai/OpenAiLanguageModel.layer`
/// - **API Docs**: https://effect.website/docs/v4/api/ai-openai/OpenAiLanguageModel#layer
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/ai/openai/src/OpenAiLanguageModel.ts#L802
pub fn[E, R] OpenAiClient::create_decisions(
  self : OpenAiClient,
  options : OpenAiClientCreateDecisionsOptions,
) -> @Effect.Effect[OpenAiClientCreateDecisionsResult, E, R] {
  @Effect.unsafe_from_js(
    ffi_curated_open_ai_client_create_decisions(@ffi.js(self), @ffi.js(options)),
  )
}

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
  organization_id : @ffi.Js,
  project_id : @ffi.Js,
) -> () -> @ffi.Js =
  #| (apiKey, apiUrl, organizationId, projectId) => () =>
  #|   import("@effect/ai-openai/OpenAiClient").then((m) => {
  #|     const opts = {};
  #|     if (apiKey !== undefined) opts.apiKey = apiKey;
  #|     if (apiUrl !== undefined) opts.apiUrl = apiUrl;
  #|     if (organizationId !== undefined) opts.organizationId = organizationId;
  #|     if (projectId !== undefined) opts.projectId = projectId;
  #|     return m.layer(opts);
  #|   })

///|
extern "js" fn ffi_curated_language_model_layer(
  model : String,
) -> () -> @ffi.Js =
  #| (model) => () =>
  #|   import("@effect/ai-openai/OpenAiLanguageModel").then((m) => m.layer({ model }))

///|
extern "js" fn ffi_curated_embedding_model_layer(
  model : String,
) -> () -> @ffi.Js =
  #| (model) => () =>
  #|   import("@effect/ai-openai/OpenAiEmbeddingModel").then((m) => m.layer({ model }))

///|
/// Typed `@effect/ai-openai/OpenAiClient.layer` requiring `@Http.HasHttpClient` in `RIn`
/// and providing `OpenAiClient`.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/AiOpenai`.
pub fn[E, RIn : @Http.HasHttpClient] client_layer(
  api_key? : @Providers.Redacted[String],
  api_url? : String,
  organization_id? : @Providers.Redacted[String],
  project_id? : @Providers.Redacted[String],
) -> @Effect.Layer[@Effect.Provided[OpenAiClient], E, RIn] {
  let _cap_http : (RIn) -> @Effect.Provided[@Http.HttpClient] = @Http.HasHttpClient::http_client_cap
  ignore(_cap_http)
  @Effect.Layer::unsafe_from_promise(
    ffi_curated_client_layer(
      opt_redacted_js(api_key),
      api_url,
      opt_redacted_js(organization_id),
      opt_redacted_js(project_id),
    ),
  )
}

///|
/// `@effect/ai-openai/OpenAiLanguageModel.layer` requiring `HasOpenAiClient` in `RIn`.
///
/// - **Upstream**: `@effect/ai-openai/OpenAiLanguageModel.layer`
/// - **API Docs**: https://effect.website/docs/v4/api/ai-openai/OpenAiLanguageModel#layer
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/ai/openai/src/OpenAiLanguageModel.ts#L802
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
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/AiOpenai`.
pub fn[E, RIn : @Http.HasHttpClient] model_layer(
  model : String,
  api_key? : @Providers.Redacted[String],
  api_url? : String,
  organization_id? : @Providers.Redacted[String],
  project_id? : @Providers.Redacted[String],
) -> @Effect.Layer[@Effect.Provided[@Ai.LanguageModel], E, RIn] {
  language_model_layer(model).provide(
    client_layer(api_key?, api_url?, organization_id?, project_id?),
  )
}

///|
/// `@effect/ai-openai/OpenAiEmbeddingModel.layer` requiring `HasOpenAiClient` in `RIn`.
///
/// - **Upstream**: `@effect/ai-openai/OpenAiEmbeddingModel.layer`
/// - **API Docs**: https://effect.website/docs/v4/api/ai-openai/OpenAiEmbeddingModel#layer
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/ai/openai/src/OpenAiEmbeddingModel.ts#L179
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
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/AiOpenai`.
pub fn[E, RIn : @Http.HasHttpClient] embedding_layer(
  model : String,
  api_key? : @Providers.Redacted[String],
  api_url? : String,
  organization_id? : @Providers.Redacted[String],
  project_id? : @Providers.Redacted[String],
) -> @Effect.Layer[@Effect.Provided[@Ai.EmbeddingModel], E, RIn] {
  embedding_model_layer(model).provide(
    client_layer(api_key?, api_url?, organization_id?, project_id?),
  )
}

///|
/// Former package-local handle for the decision model; the service now lives in `@Ai`
/// (`@Ai.DecisionModel`, `@Ai.HasDecisionModel`). Kept as an alias so 0.3.10 code compiles.
///
/// - **Extension**: compatibility alias (no runtime cost).
#deprecated("use @Ai.DecisionModel")
pub type DecisionModel = @Ai.DecisionModel
