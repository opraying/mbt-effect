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
fn decode_ai_client_error(e : @ffi.Js) -> @ffi.Js {
  let err : @Ai.AiError = @Ai.AiError::from_raw(e.cast())
  @ffi.js(err)
}

///|
extern "js" fn ffi_or_pair_0(p : @ffi.Js) -> @ffi.Js =
  #| (p) => p[0]

///|
extern "js" fn ffi_or_pair_1(p : @ffi.Js) -> @ffi.Js =
  #| (p) => p[1]

///|
extern "js" fn ffi_or_pair_make(a : @ffi.Js, b : @ffi.Js) -> @ffi.Js =
  #| (a, b) => [a, b]

///|
/// Construct `OpenRouterClientCreateDecisionsOptions` from a `Json` request payload.
///
/// - **Extension**: Pure-MoonBit JSON options constructor in `opraying/effect/AiOpenrouter`.
pub fn OpenRouterClientCreateDecisionsOptions::from_json(
  payload : Json,
) -> OpenRouterClientCreateDecisionsOptions {
  @ffi.ffi_json_to_js(payload).cast()
}

///|
/// Construct `OpenRouterClientCreateChatCompletionOptions` from a `Json` request payload.
///
/// - **Extension**: Pure-MoonBit JSON options constructor in `opraying/effect/AiOpenrouter`.
pub fn OpenRouterClientCreateChatCompletionOptions::from_json(
  payload : Json,
) -> OpenRouterClientCreateChatCompletionOptions {
  @ffi.ffi_json_to_js(payload).cast()
}

///|
/// Construct `OpenRouterClientCreateChatCompletionStreamOptions` from a `Json` request payload.
///
/// - **Extension**: Pure-MoonBit JSON options constructor in `opraying/effect/AiOpenrouter`.
pub fn OpenRouterClientCreateChatCompletionStreamOptions::from_json(
  payload : Json,
) -> OpenRouterClientCreateChatCompletionStreamOptions {
  @ffi.ffi_json_to_js(payload).cast()
}

///|
/// Read the decoded JSON decisions body from `OpenRouterClientCreateDecisionsResult`.
///
/// - **Extension**: Typed decisions response accessor in `opraying/effect/AiOpenrouter`.
pub fn OpenRouterClientCreateDecisionsResult::body_json(
  self : OpenRouterClientCreateDecisionsResult,
) -> Json {
  @ffi.ffi_js_to_json(ffi_or_pair_0(@ffi.js(self)))
}

///|
/// Read the underlying `HttpClientResponse` from `OpenRouterClientCreateDecisionsResult`.
///
/// - **Extension**: Typed HTTP response accessor in `opraying/effect/AiOpenrouter`.
pub fn OpenRouterClientCreateDecisionsResult::response(
  self : OpenRouterClientCreateDecisionsResult,
) -> @Http.HttpClientResponse {
  ffi_or_pair_1(@ffi.js(self)).cast()
}

///|
/// Read the decoded JSON chat completion body from `OpenRouterClientCreateChatCompletionResult`.
///
/// - **Extension**: Typed chat completion response accessor in `opraying/effect/AiOpenrouter`.
pub fn OpenRouterClientCreateChatCompletionResult::body_json(
  self : OpenRouterClientCreateChatCompletionResult,
) -> Json {
  @ffi.ffi_js_to_json(ffi_or_pair_0(@ffi.js(self)))
}

///|
/// Read the underlying `HttpClientResponse` from `OpenRouterClientCreateChatCompletionResult`.
///
/// - **Extension**: Typed HTTP response accessor in `opraying/effect/AiOpenrouter`.
pub fn OpenRouterClientCreateChatCompletionResult::response(
  self : OpenRouterClientCreateChatCompletionResult,
) -> @Http.HttpClientResponse {
  ffi_or_pair_1(@ffi.js(self)).cast()
}

///|
/// Read the underlying `HttpClientResponse` from `OpenRouterClientCreateChatCompletionStreamResult`.
///
/// - **Extension**: Typed HTTP response accessor in `opraying/effect/AiOpenrouter`.
pub fn OpenRouterClientCreateChatCompletionStreamResult::response(
  self : OpenRouterClientCreateChatCompletionStreamResult,
) -> @Http.HttpClientResponse {
  ffi_or_pair_0(@ffi.js(self)).cast()
}

///|
/// Read the decoded SSE chunk stream (`Stream[Json, @Ai.AiError, R]`) from
/// `OpenRouterClientCreateChatCompletionStreamResult` (inner stream errors are
/// already decoded into `@Ai.AiError`).
///
/// - **Extension**: Typed SSE chunk stream accessor in `opraying/effect/AiOpenrouter`.
pub fn[R] OpenRouterClientCreateChatCompletionStreamResult::stream(
  self : OpenRouterClientCreateChatCompletionStreamResult,
) -> @Stream.Stream[Json, @Ai.AiError, R] {
  @Stream.unsafe_from_js(
    @ffi.ffi_stream_map(ffi_or_pair_1(@ffi.js(self)), fn(chunk) {
      @ffi.js(@ffi.ffi_js_to_json(chunk))
    }),
  )
}

///|
/// `OpenRouterClient.createDecisions`.
///
/// - **Upstream**: `@effect/ai-openrouter/OpenRouterClient.OpenRouterClient.createDecisions`
/// - **API Docs**: https://effect.website/docs/v4/api/ai-openrouter/OpenRouterClient#OpenRouterClient
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/ai/openrouter/src/OpenRouterClient.ts#L47
pub fn[R] OpenRouterClient::create_decisions(
  self : OpenRouterClient,
  options : OpenRouterClientCreateDecisionsOptions,
) -> @Effect.Effect[OpenRouterClientCreateDecisionsResult, @Ai.AiError, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map_error(
      ffi_curated_open_router_client_create_decisions(
        @ffi.js(self),
        @ffi.js(options),
      ),
      decode_ai_client_error,
    ),
  )
}

///|
/// `OpenRouterClient.createChatCompletion`.
///
/// - **Upstream**: `@effect/ai-openrouter/OpenRouterClient.OpenRouterClient.createChatCompletion`
/// - **API Docs**: https://effect.website/docs/v4/api/ai-openrouter/OpenRouterClient#OpenRouterClient
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/ai/openrouter/src/OpenRouterClient.ts#L54
pub fn[R] OpenRouterClient::create_chat_completion(
  self : OpenRouterClient,
  options : OpenRouterClientCreateChatCompletionOptions,
) -> @Effect.Effect[OpenRouterClientCreateChatCompletionResult, @Ai.AiError, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map_error(
      ffi_curated_open_router_client_create_chat_completion(
        @ffi.js(self),
        @ffi.js(options),
      ),
      decode_ai_client_error,
    ),
  )
}

///|
/// `OpenRouterClient.createChatCompletionStream`. Both outer HTTP errors and
/// inner SSE stream errors are decoded into `@Ai.AiError`.
///
/// - **Upstream**: `@effect/ai-openrouter/OpenRouterLanguageModel.layer`
/// - **API Docs**: https://effect.website/docs/v4/api/ai-openrouter/OpenRouterLanguageModel#layer
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/ai/openrouter/src/OpenRouterLanguageModel.ts#L658
pub fn[R] OpenRouterClient::create_chat_completion_stream(
  self : OpenRouterClient,
  options : OpenRouterClientCreateChatCompletionStreamOptions,
) -> @Effect.Effect[
  OpenRouterClientCreateChatCompletionStreamResult,
  @Ai.AiError,
  R,
] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(
      @ffi.ffi_map_error(
        ffi_curated_open_router_client_create_chat_completion_stream(
          @ffi.js(self),
          @ffi.js(options),
        ),
        decode_ai_client_error,
      ),
      fn(pair) {
        let resp = ffi_or_pair_0(pair)
        let decoded_stream = @ffi.ffi_stream_map_error(
          ffi_or_pair_1(pair),
          decode_ai_client_error,
        )
        ffi_or_pair_make(resp, decoded_stream)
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
extern "js" fn ffi_curated_decision_model_layer(
  model : String,
) -> () -> @ffi.Js =
  #| (model) => () =>
  #|   import("@effect/ai-openrouter/OpenRouterDecisionModel").then((m) => m.layer({ model }))

///|
/// `@effect/ai-openrouter/OpenRouterDecisionModel.layer` requiring
/// `HasOpenRouterClient` in `RIn` and providing `@Ai.DecisionModel`.
///
/// - **Extension**: Typed DecisionModel layer in `opraying/effect/AiOpenrouter`.
pub fn[E, RIn : HasOpenRouterClient] decision_model_layer(
  model : String,
) -> @Effect.Layer[@Effect.Provided[@Ai.DecisionModel], E, RIn] {
  let _cap_client : (RIn) -> @Effect.Provided[OpenRouterClient] = HasOpenRouterClient::open_router_client_cap
  ignore(_cap_client)
  @Effect.Layer::unsafe_from_promise(ffi_curated_decision_model_layer(model))
}

///|
/// Combined `@Ai.DecisionModel` layer backed by `@Http.HasHttpClient` in `RIn`.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/AiOpenrouter`.
pub fn[E, RIn : @Http.HasHttpClient] decision_layer(
  model : String,
  api_key? : @Providers.Redacted[String],
  api_url? : String,
  site_referrer? : String,
  site_title? : String,
) -> @Effect.Layer[@Effect.Provided[@Ai.DecisionModel], E, RIn] {
  decision_model_layer(model).provide(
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

///|
pub impl @Effect.ServiceTag for OpenRouterLanguageModelConfig with fn service_id() {
  "@effect/ai-openrouter/OpenRouterLanguageModel/Config"
}

///|
pub extend OpenRouterLanguageModelConfig with @Effect.ServiceTag::{service_id}

///|
pub(open) trait HasOpenRouterLanguageModelConfig {
  fn open_router_language_model_config_cap(Self) -> @Effect.Provided[
    OpenRouterLanguageModelConfig,
  ]
}

///|
pub impl HasOpenRouterLanguageModelConfig for @Effect.Provided[
  OpenRouterLanguageModelConfig,
] with fn open_router_language_model_config_cap(self) {
  self
}

///|
/// Retrieve `OpenRouterLanguageModelConfig` from the Effect environment.
///
/// - **Upstream**: `@effect/ai-openrouter/OpenRouterLanguageModel.Config`
pub fn[E, R : HasOpenRouterLanguageModelConfig] open_router_language_model_config() -> @Effect.Effect[
  OpenRouterLanguageModelConfig,
  E,
  R,
] {
  let _cap : (R) -> @Effect.Provided[OpenRouterLanguageModelConfig] = HasOpenRouterLanguageModelConfig::open_router_language_model_config_cap
  ignore(_cap)
  @Effect.service(
    HasOpenRouterLanguageModelConfig::open_router_language_model_config_cap,
  )
}

///|
/// Convert `OpenRouterLanguageModelConfig` into MoonBit `Json`.
///
/// - **Extension**: Typed JSON accessor in `opraying/effect/AiOpenrouter`.
pub fn OpenRouterLanguageModelConfig::to_json(
  self : OpenRouterLanguageModelConfig,
) -> Json {
  @ffi.ffi_js_to_json(@ffi.js(self))
}

///|
fn open_router_schema_export(
  name : String,
) -> @Schema.Schema[@Schema.Unknown, @Schema.Unknown] {
  @Schema.unsafe_from_js(
    ffi_openrouter_module_prop("@effect/ai-openrouter/OpenRouterSchema", name),
  )
}

///|
/// Return the `ChoiceQuestion` schema (`@effect/ai-openrouter/OpenRouterSchema.ChoiceQuestion`).
///
/// - **Upstream**: `@effect/ai-openrouter/OpenRouterSchema.ChoiceQuestion`
pub fn open_router_schema_choice_question() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  open_router_schema_export("ChoiceQuestion")
}

///|
/// Return the `ScoreQuestion` schema (`@effect/ai-openrouter/OpenRouterSchema.ScoreQuestion`).
///
/// - **Upstream**: `@effect/ai-openrouter/OpenRouterSchema.ScoreQuestion`
pub fn open_router_schema_score_question() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  open_router_schema_export("ScoreQuestion")
}

///|
/// Return the `NoulQuestion` schema (`@effect/ai-openrouter/OpenRouterSchema.NoulQuestion`).
///
/// - **Upstream**: `@effect/ai-openrouter/OpenRouterSchema.NoulQuestion`
pub fn open_router_schema_noul_question() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  open_router_schema_export("NoulQuestion")
}

///|
/// Return the `DecisionsQuestion` schema (`@effect/ai-openrouter/OpenRouterSchema.DecisionsQuestion`).
///
/// - **Upstream**: `@effect/ai-openrouter/OpenRouterSchema.DecisionsQuestion`
pub fn open_router_schema_decisions_question() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  open_router_schema_export("DecisionsQuestion")
}

///|
/// Return the `Answer` schema (`@effect/ai-openrouter/OpenRouterSchema.Answer`).
///
/// - **Upstream**: `@effect/ai-openrouter/OpenRouterSchema.Answer`
pub fn open_router_schema_answer() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  open_router_schema_export("Answer")
}

///|
/// Return the `DecisionsRequest` schema (`@effect/ai-openrouter/OpenRouterSchema.DecisionsRequest`).
///
/// - **Upstream**: `@effect/ai-openrouter/OpenRouterSchema.DecisionsRequest`
pub fn open_router_schema_decisions_request() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  open_router_schema_export("DecisionsRequest")
}

///|
/// Return the `DecisionsResponse` schema (`@effect/ai-openrouter/OpenRouterSchema.DecisionsResponse`).
///
/// - **Upstream**: `@effect/ai-openrouter/OpenRouterSchema.DecisionsResponse`
pub fn open_router_schema_decisions_response() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  open_router_schema_export("DecisionsResponse")
}
