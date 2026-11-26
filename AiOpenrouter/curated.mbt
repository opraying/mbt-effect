// Curated MoonBit bindings and typed client/model layers for @effect/ai-openrouter.

///|
#external
pub type OpenRouterClientCreateChatCompletionOptions

///|
#external
pub type OpenRouterClientCreateChatCompletionResult

///|
#external
pub type OpenRouterClientCreateChatCompletionStreamOptions

///|
#external
pub type OpenRouterClientCreateChatCompletionStreamResult

///|
#external
pub type OpenRouterClientCreateDecisionsOptions

///|
#external
pub type OpenRouterClientCreateDecisionsResult

///|
/// `OpenRouterClient` service from `@effect/ai-openrouter/OpenRouterClient`.
#external
pub type OpenRouterClient

///|
pub impl @Effect.ServiceTag for OpenRouterClient with fn service_id() {
  "@effect/ai-openrouter/OpenRouterClient"
}

///|
pub extend OpenRouterClient with @Effect.ServiceTag::{service_id}

///|
pub(open) trait HasOpenRouterClient {
  fn open_router_client_cap(Self) -> @Effect.Provided[OpenRouterClient]
}

///|
pub impl HasOpenRouterClient for @Effect.Provided[OpenRouterClient] with fn open_router_client_cap(
  self,
) {
  self
}

///|
/// Retrieve `OpenRouterClient` from the Effect environment.
///
/// - **Upstream**: `@effect/ai-openrouter/OpenRouterClient.OpenRouterClient`
/// - **API Docs**: https://effect.website/docs/v4/api/ai-openrouter/OpenRouterClient#OpenRouterClient
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/ai/openrouter/src/OpenRouterClient.ts#L106
pub fn[E, R : HasOpenRouterClient] open_router_client() -> @Effect.Effect[
  OpenRouterClient,
  E,
  R,
] {
  let _cap : (R) -> @Effect.Provided[OpenRouterClient] = HasOpenRouterClient::open_router_client_cap
  ignore(_cap)
  @Effect.service(HasOpenRouterClient::open_router_client_cap)
}

///|
extern "js" fn ffi_curated_open_router_client_create_decisions(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.createDecisions(options)

///|
extern "js" fn ffi_curated_open_router_client_create_chat_completion(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.createChatCompletion(options)

///|
extern "js" fn ffi_curated_open_router_client_create_chat_completion_stream(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.createChatCompletionStream(options)

///|
/// `OpenRouterClient.createDecisions`.
///
/// - **Upstream**: `@effect/ai-openrouter/OpenRouterClient.OpenRouterClient.createDecisions`
/// - **API Docs**: https://effect.website/docs/v4/api/ai-openrouter/OpenRouterClient#OpenRouterClient
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/ai/openrouter/src/OpenRouterClient.ts#L47
pub fn[E, R] OpenRouterClient::create_decisions(
  self : OpenRouterClient,
  options? : OpenRouterClientCreateDecisionsOptions,
) -> @Effect.Effect[OpenRouterClientCreateDecisionsResult, E, R] {
  @Effect.unsafe_from_js(
    ffi_curated_open_router_client_create_decisions(
      @ffi.js(self),
      match options {
        Some(v) => @ffi.js(v)
        None => @ffi.ffi_undefined()
      },
    ),
  )
}

///|
/// `OpenRouterClient.createChatCompletion`.
///
/// - **Upstream**: `@effect/ai-openrouter/OpenRouterClient.OpenRouterClient.createChatCompletion`
/// - **API Docs**: https://effect.website/docs/v4/api/ai-openrouter/OpenRouterClient#OpenRouterClient
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/ai/openrouter/src/OpenRouterClient.ts#L54
pub fn[E, R] OpenRouterClient::create_chat_completion(
  self : OpenRouterClient,
  options? : OpenRouterClientCreateChatCompletionOptions,
) -> @Effect.Effect[OpenRouterClientCreateChatCompletionResult, E, R] {
  @Effect.unsafe_from_js(
    ffi_curated_open_router_client_create_chat_completion(
      @ffi.js(self),
      match options {
        Some(v) => @ffi.js(v)
        None => @ffi.ffi_undefined()
      },
    ),
  )
}

///|
/// `OpenRouterClient.createChatCompletionStream`.
///
/// - **Upstream**: `@effect/ai-openrouter/OpenRouterLanguageModel.layer`
/// - **API Docs**: https://effect.website/docs/v4/api/ai-openrouter/OpenRouterLanguageModel#layer
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/ai/openrouter/src/OpenRouterLanguageModel.ts#L658
pub fn[E, R] OpenRouterClient::create_chat_completion_stream(
  self : OpenRouterClient,
  options? : OpenRouterClientCreateChatCompletionStreamOptions,
) -> @Effect.Effect[OpenRouterClientCreateChatCompletionStreamResult, E, R] {
  @Effect.unsafe_from_js(
    ffi_curated_open_router_client_create_chat_completion_stream(
      @ffi.js(self),
      match options {
        Some(v) => @ffi.js(v)
        None => @ffi.ffi_undefined()
      },
    ),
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
  site_referrer : String?,
  site_title : String?,
) -> () -> @ffi.Js =
  #| (apiKey, apiUrl, siteReferrer, siteTitle) => () =>
  #|   import("@effect/ai-openrouter/OpenRouterClient").then((m) => {
  #|     const opts = {};
  #|     if (apiKey !== undefined) opts.apiKey = apiKey;
  #|     if (apiUrl !== undefined) opts.apiUrl = apiUrl;
  #|     if (siteReferrer !== undefined) opts.siteReferrer = siteReferrer;
  #|     if (siteTitle !== undefined) opts.siteTitle = siteTitle;
  #|     return m.layer(opts);
  #|   })

///|
extern "js" fn ffi_curated_language_model_layer(
  model : String,
) -> () -> @ffi.Js =
  #| (model) => () =>
  #|   import("@effect/ai-openrouter/OpenRouterLanguageModel").then((m) => m.layer({ model }))

///|
/// Typed `@effect/ai-openrouter/OpenRouterClient.layer` requiring `@Http.HasHttpClient` in `RIn`
/// and providing `OpenRouterClient`.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/AiOpenrouter`.
pub fn[E, RIn : @Http.HasHttpClient] client_layer(
  api_key? : @Providers.Redacted[String],
  api_url? : String,
  site_referrer? : String,
  site_title? : String,
) -> @Effect.Layer[@Effect.Provided[OpenRouterClient], E, RIn] {
  let _cap_http : (RIn) -> @Effect.Provided[@Http.HttpClient] = @Http.HasHttpClient::http_client_cap
  ignore(_cap_http)
  @Effect.Layer::unsafe_from_promise(
    ffi_curated_client_layer(
      opt_redacted_js(api_key),
      api_url,
      site_referrer,
      site_title,
    ),
  )
}

///|
/// `@effect/ai-openrouter/OpenRouterLanguageModel.layer` requiring `HasOpenRouterClient` in `RIn`.
///
/// - **Upstream**: `@effect/ai-openrouter/OpenRouterLanguageModel.layer`
/// - **API Docs**: https://effect.website/docs/v4/api/ai-openrouter/OpenRouterLanguageModel#layer
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/ai/openrouter/src/OpenRouterLanguageModel.ts#L658
pub fn[E, RIn : HasOpenRouterClient] language_model_layer(
  model : String,
) -> @Effect.Layer[@Effect.Provided[@Ai.LanguageModel], E, RIn] {
  let _cap_client : (RIn) -> @Effect.Provided[OpenRouterClient] = HasOpenRouterClient::open_router_client_cap
  ignore(_cap_client)
  @Effect.Layer::unsafe_from_promise(ffi_curated_language_model_layer(model))
}

///|
/// Combined `@Ai.LanguageModel` layer backed by `@Http.HasHttpClient` in `RIn`.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/AiOpenrouter`.
pub fn[E, RIn : @Http.HasHttpClient] model_layer(
  model : String,
  api_key? : @Providers.Redacted[String],
  api_url? : String,
  site_referrer? : String,
  site_title? : String,
) -> @Effect.Layer[@Effect.Provided[@Ai.LanguageModel], E, RIn] {
  language_model_layer(model).provide(
    client_layer(api_key?, api_url?, site_referrer?, site_title?),
  )
}

///|
/// Former package-local handle for the decision model; the service now lives in `@Ai`
/// (`@Ai.DecisionModel`, `@Ai.HasDecisionModel`). Kept as an alias so 0.3.10 code compiles.
///
/// - **Extension**: compatibility alias (no runtime cost).
#deprecated("use @Ai.DecisionModel")
pub type DecisionModel = @Ai.DecisionModel
