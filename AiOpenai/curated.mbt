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
fn decode_ai_client_error(e : @ffi.Js) -> @ffi.Js {
  let err : @Ai.AiError = @Ai.AiError::from_raw(e.cast())
  @ffi.js(err)
}

///|
extern "js" fn ffi_pair_0(p : @ffi.Js) -> @ffi.Js =
  #| (p) => p[0]

///|
extern "js" fn ffi_pair_1(p : @ffi.Js) -> @ffi.Js =
  #| (p) => p[1]

///|
extern "js" fn ffi_pair_make(a : @ffi.Js, b : @ffi.Js) -> @ffi.Js =
  #| (a, b) => [a, b]

///|
/// Construct `OpenAiClientCreateResponseOptions` from a `Json` request payload.
///
/// - **Extension**: Pure-MoonBit JSON options constructor in `opraying/effect/AiOpenai`.
pub fn OpenAiClientCreateResponseOptions::from_json(
  payload : Json,
) -> OpenAiClientCreateResponseOptions {
  @ffi.ffi_json_to_js(payload).cast()
}

///|
/// Construct `OpenAiClientCreateResponseStreamOptions` from a `Json` request payload.
///
/// - **Extension**: Pure-MoonBit JSON options constructor in `opraying/effect/AiOpenai`.
pub fn OpenAiClientCreateResponseStreamOptions::from_json(
  payload : Json,
) -> OpenAiClientCreateResponseStreamOptions {
  @ffi.ffi_json_to_js(payload).cast()
}

///|
/// Construct `OpenAiClientCreateEmbeddingOptions` from a `Json` request payload.
///
/// - **Extension**: Pure-MoonBit JSON options constructor in `opraying/effect/AiOpenai`.
pub fn OpenAiClientCreateEmbeddingOptions::from_json(
  payload : Json,
) -> OpenAiClientCreateEmbeddingOptions {
  @ffi.ffi_json_to_js(payload).cast()
}

///|
/// Construct `OpenAiClientCreateDecisionsOptions` from a `Json` request payload.
///
/// - **Extension**: Pure-MoonBit JSON options constructor in `opraying/effect/AiOpenai`.
pub fn OpenAiClientCreateDecisionsOptions::from_json(
  payload : Json,
) -> OpenAiClientCreateDecisionsOptions {
  @ffi.ffi_json_to_js(payload).cast()
}

///|
/// Read the decoded JSON response body from `OpenAiClientCreateResponseResult`.
///
/// - **Extension**: Typed response body accessor in `opraying/effect/AiOpenai`.
pub fn OpenAiClientCreateResponseResult::body_json(
  self : OpenAiClientCreateResponseResult,
) -> Json {
  @ffi.ffi_js_to_json(ffi_pair_0(@ffi.js(self)))
}

///|
/// Read the underlying `HttpClientResponse` from `OpenAiClientCreateResponseResult`.
///
/// - **Extension**: Typed HTTP response accessor in `opraying/effect/AiOpenai`.
pub fn OpenAiClientCreateResponseResult::response(
  self : OpenAiClientCreateResponseResult,
) -> @Http.HttpClientResponse {
  ffi_pair_1(@ffi.js(self)).cast()
}

///|
/// Read the underlying `HttpClientResponse` from `OpenAiClientCreateResponseStreamResult`.
///
/// - **Extension**: Typed HTTP response accessor in `opraying/effect/AiOpenai`.
pub fn OpenAiClientCreateResponseStreamResult::response(
  self : OpenAiClientCreateResponseStreamResult,
) -> @Http.HttpClientResponse {
  ffi_pair_0(@ffi.js(self)).cast()
}

///|
/// Read the decoded SSE event stream (`Stream[Json, @Ai.AiError, R]`) from
/// `OpenAiClientCreateResponseStreamResult` (inner stream errors are already
/// decoded into `@Ai.AiError`).
///
/// - **Extension**: Typed SSE event stream accessor in `opraying/effect/AiOpenai`.
pub fn[R] OpenAiClientCreateResponseStreamResult::stream(
  self : OpenAiClientCreateResponseStreamResult,
) -> @Stream.Stream[Json, @Ai.AiError, R] {
  @Stream.unsafe_from_js(
    @ffi.ffi_stream_map(ffi_pair_1(@ffi.js(self)), fn(chunk) {
      @ffi.js(@ffi.ffi_js_to_json(chunk))
    }),
  )
}

///|
/// Read the decoded JSON embedding payload from `OpenAiClientCreateEmbeddingResult`.
///
/// - **Extension**: Typed embedding result accessor in `opraying/effect/AiOpenai`.
pub fn OpenAiClientCreateEmbeddingResult::body_json(
  self : OpenAiClientCreateEmbeddingResult,
) -> Json {
  @ffi.ffi_js_to_json(@ffi.js(self))
}

///|
/// Read the decoded JSON decisions payload from `OpenAiClientCreateDecisionsResult`.
///
/// - **Extension**: Typed decisions result accessor in `opraying/effect/AiOpenai`.
pub fn OpenAiClientCreateDecisionsResult::body_json(
  self : OpenAiClientCreateDecisionsResult,
) -> Json {
  @ffi.ffi_js_to_json(@ffi.js(self))
}

///|
/// `OpenAiClient.createResponse`: Create a response using the OpenAI responses endpoint.
///
/// - **Upstream**: `@effect/ai-openai/OpenAiClient.OpenAiClient.createResponse`
/// - **API Docs**: https://effect.website/docs/v4/api/ai-openai/OpenAiClient#OpenAiClient
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/ai/openai/src/OpenAiClient.ts#L67
pub fn[R] OpenAiClient::create_response(
  self : OpenAiClient,
  options : OpenAiClientCreateResponseOptions,
) -> @Effect.Effect[OpenAiClientCreateResponseResult, @Ai.AiError, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map_error(
      ffi_curated_open_ai_client_create_response(
        @ffi.js(self),
        @ffi.js(options),
      ),
      decode_ai_client_error,
    ),
  )
}

///|
/// `OpenAiClient.createResponseStream`: Create a streaming response using the
/// OpenAI responses endpoint. Both outer HTTP errors and inner SSE stream
/// errors are decoded into `@Ai.AiError`.
///
/// - **Upstream**: `@effect/ai-openai/OpenAiClient.OpenAiClient.createResponseStream`
/// - **API Docs**: https://effect.website/docs/v4/api/ai-openai/OpenAiClient#OpenAiClient
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/ai/openai/src/OpenAiClient.ts#L77
pub fn[R] OpenAiClient::create_response_stream(
  self : OpenAiClient,
  options : OpenAiClientCreateResponseStreamOptions,
) -> @Effect.Effect[OpenAiClientCreateResponseStreamResult, @Ai.AiError, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(
      @ffi.ffi_map_error(
        ffi_curated_open_ai_client_create_response_stream(
          @ffi.js(self),
          @ffi.js(options),
        ),
        decode_ai_client_error,
      ),
      fn(pair) {
        let resp = ffi_pair_0(pair)
        let decoded_stream = @ffi.ffi_stream_map_error(
          ffi_pair_1(pair),
          decode_ai_client_error,
        )
        ffi_pair_make(resp, decoded_stream)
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
pub fn[R] OpenAiClient::create_embedding(
  self : OpenAiClient,
  options : OpenAiClientCreateEmbeddingOptions,
) -> @Effect.Effect[OpenAiClientCreateEmbeddingResult, @Ai.AiError, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map_error(
      ffi_curated_open_ai_client_create_embedding(
        @ffi.js(self),
        @ffi.js(options),
      ),
      decode_ai_client_error,
    ),
  )
}

///|
/// `OpenAiClient.createDecisions`: Answer decision questions using the OpenAI decisions endpoint.
///
/// - **Upstream**: `@effect/ai-openai/OpenAiLanguageModel.layer`
/// - **API Docs**: https://effect.website/docs/v4/api/ai-openai/OpenAiLanguageModel#layer
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/ai/openai/src/OpenAiLanguageModel.ts#L802
pub fn[R] OpenAiClient::create_decisions(
  self : OpenAiClient,
  options : OpenAiClientCreateDecisionsOptions,
) -> @Effect.Effect[OpenAiClientCreateDecisionsResult, @Ai.AiError, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map_error(
      ffi_curated_open_ai_client_create_decisions(
        @ffi.js(self),
        @ffi.js(options),
      ),
      decode_ai_client_error,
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
extern "js" fn ffi_curated_decision_model_layer(
  model : String,
) -> () -> @ffi.Js =
  #| (model) => () =>
  #|   import("@effect/ai-openai/OpenAiDecisionModel").then((m) => m.layer({ model }))

///|
/// `@effect/ai-openai/OpenAiDecisionModel.layer` requiring `HasOpenAiClient` in `RIn`
/// and providing `@Ai.DecisionModel`.
///
/// - **Extension**: Typed DecisionModel layer in `opraying/effect/AiOpenai`.
pub fn[E, RIn : HasOpenAiClient] decision_model_layer(
  model : String,
) -> @Effect.Layer[@Effect.Provided[@Ai.DecisionModel], E, RIn] {
  let _cap_client : (RIn) -> @Effect.Provided[OpenAiClient] = HasOpenAiClient::open_ai_client_cap
  ignore(_cap_client)
  @Effect.Layer::unsafe_from_promise(ffi_curated_decision_model_layer(model))
}

///|
/// Combined `@Ai.DecisionModel` layer backed by `@Http.HasHttpClient` in `RIn`.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/AiOpenai`.
pub fn[E, RIn : @Http.HasHttpClient] decision_layer(
  model : String,
  api_key? : @Providers.Redacted[String],
  api_url? : String,
  organization_id? : @Providers.Redacted[String],
  project_id? : @Providers.Redacted[String],
) -> @Effect.Layer[@Effect.Provided[@Ai.DecisionModel], E, RIn] {
  decision_model_layer(model).provide(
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

///|
/// Context service for OpenAI language model configuration (`@effect/ai-openai/OpenAiLanguageModel.Config`).
///
/// - **Upstream**: `@effect/ai-openai/OpenAiLanguageModel.Config`
#external
pub type OpenAiLanguageModelConfig

///|
pub impl @Effect.ServiceTag for OpenAiLanguageModelConfig with fn service_id() {
  "@effect/ai-openai/OpenAiLanguageModel/Config"
}

///|
pub extend OpenAiLanguageModelConfig with @Effect.ServiceTag::{service_id}

///|
pub(open) trait HasOpenAiLanguageModelConfig {
  fn open_ai_language_model_config_cap(Self) -> @Effect.Provided[
    OpenAiLanguageModelConfig,
  ]
}

///|
pub impl HasOpenAiLanguageModelConfig for @Effect.Provided[
  OpenAiLanguageModelConfig,
] with fn open_ai_language_model_config_cap(self) {
  self
}

///|
/// Retrieve `OpenAiLanguageModelConfig` from the Effect environment.
///
/// - **Upstream**: `@effect/ai-openai/OpenAiLanguageModel.Config`
pub fn[E, R : HasOpenAiLanguageModelConfig] open_ai_language_model_config() -> @Effect.Effect[
  OpenAiLanguageModelConfig,
  E,
  R,
] {
  let _cap : (R) -> @Effect.Provided[OpenAiLanguageModelConfig] = HasOpenAiLanguageModelConfig::open_ai_language_model_config_cap
  ignore(_cap)
  @Effect.service(
    HasOpenAiLanguageModelConfig::open_ai_language_model_config_cap,
  )
}

///|
/// Construct `OpenAiLanguageModelConfig` from a `Json` configuration object.
///
/// - **Extension**: Pure-MoonBit JSON constructor in `opraying/effect/AiOpenai`.
pub fn OpenAiLanguageModelConfig::from_json(
  payload : Json,
) -> OpenAiLanguageModelConfig {
  @ffi.ffi_json_to_js(payload).cast()
}

///|
/// Convert `OpenAiLanguageModelConfig` into MoonBit `Json`.
///
/// - **Extension**: Typed JSON accessor in `opraying/effect/AiOpenai`.
pub fn OpenAiLanguageModelConfig::to_json(
  self : OpenAiLanguageModelConfig,
) -> Json {
  @ffi.ffi_js_to_json(@ffi.js(self))
}

///|
fn open_ai_schema_export(
  name : String,
) -> @Schema.Schema[@Schema.Unknown, @Schema.Unknown] {
  @Schema.unsafe_from_js(
    ffi_openai_module_prop("@effect/ai-openai/OpenAiSchema", name),
  )
}

///|
/// Return the `IncludeEnum` schema (`@effect/ai-openai/OpenAiSchema.IncludeEnum`).
///
/// - **Upstream**: `@effect/ai-openai/OpenAiSchema.IncludeEnum`
pub fn open_ai_schema_include_enum() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  open_ai_schema_export("IncludeEnum")
}

///|
/// Return the `MessageStatus` schema (`@effect/ai-openai/OpenAiSchema.MessageStatus`).
///
/// - **Upstream**: `@effect/ai-openai/OpenAiSchema.MessageStatus`
pub fn open_ai_schema_message_status() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  open_ai_schema_export("MessageStatus")
}

///|
/// Return the `InputContent` schema (`@effect/ai-openai/OpenAiSchema.InputContent`).
///
/// - **Upstream**: `@effect/ai-openai/OpenAiSchema.InputContent`
pub fn open_ai_schema_input_content() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  open_ai_schema_export("InputContent")
}

///|
/// Return the `SummaryTextContent` schema (`@effect/ai-openai/OpenAiSchema.SummaryTextContent`).
///
/// - **Upstream**: `@effect/ai-openai/OpenAiSchema.SummaryTextContent`
pub fn open_ai_schema_summary_text_content() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  open_ai_schema_export("SummaryTextContent")
}

///|
/// Return the `Annotation` schema (`@effect/ai-openai/OpenAiSchema.Annotation`).
///
/// - **Upstream**: `@effect/ai-openai/OpenAiSchema.Annotation`
pub fn open_ai_schema_annotation() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  open_ai_schema_export("Annotation")
}

///|
/// Return the `ReasoningItem` schema (`@effect/ai-openai/OpenAiSchema.ReasoningItem`).
///
/// - **Upstream**: `@effect/ai-openai/OpenAiSchema.ReasoningItem`
pub fn open_ai_schema_reasoning_item() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  open_ai_schema_export("ReasoningItem")
}

///|
/// Return the `InputItem` schema (`@effect/ai-openai/OpenAiSchema.InputItem`).
///
/// - **Upstream**: `@effect/ai-openai/OpenAiSchema.InputItem`
pub fn open_ai_schema_input_item() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  open_ai_schema_export("InputItem")
}

///|
/// Return the `Tool` schema (`@effect/ai-openai/OpenAiSchema.Tool`).
///
/// - **Upstream**: `@effect/ai-openai/OpenAiSchema.Tool`
pub fn open_ai_schema_tool() -> @Schema.Schema[@Schema.Unknown, @Schema.Unknown] {
  open_ai_schema_export("Tool")
}

///|
/// Return the `ToolChoice` schema (`@effect/ai-openai/OpenAiSchema.ToolChoice`).
///
/// - **Upstream**: `@effect/ai-openai/OpenAiSchema.ToolChoice`
pub fn open_ai_schema_tool_choice() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  open_ai_schema_export("ToolChoice")
}

///|
/// Return the `TextResponseFormatConfiguration` schema (`@effect/ai-openai/OpenAiSchema.TextResponseFormatConfiguration`).
///
/// - **Upstream**: `@effect/ai-openai/OpenAiSchema.TextResponseFormatConfiguration`
pub fn open_ai_schema_text_response_format_configuration() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  open_ai_schema_export("TextResponseFormatConfiguration")
}

///|
/// Return the `CreateResponse` schema (`@effect/ai-openai/OpenAiSchema.CreateResponse`).
///
/// - **Upstream**: `@effect/ai-openai/OpenAiSchema.CreateResponse`
pub fn open_ai_schema_create_response() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  open_ai_schema_export("CreateResponse")
}

///|
/// Return the `ResponseUsage` schema (`@effect/ai-openai/OpenAiSchema.ResponseUsage`).
///
/// - **Upstream**: `@effect/ai-openai/OpenAiSchema.ResponseUsage`
pub fn open_ai_schema_response_usage() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  open_ai_schema_export("ResponseUsage")
}

///|
/// Return the `PromptCacheDiagnostics` schema (`@effect/ai-openai/OpenAiSchema.PromptCacheDiagnostics`).
///
/// - **Upstream**: `@effect/ai-openai/OpenAiSchema.PromptCacheDiagnostics`
pub fn open_ai_schema_prompt_cache_diagnostics() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  open_ai_schema_export("PromptCacheDiagnostics")
}

///|
/// Return the `Response` schema (`@effect/ai-openai/OpenAiSchema.Response`).
///
/// - **Upstream**: `@effect/ai-openai/OpenAiSchema.Response`
pub fn open_ai_schema_response() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  open_ai_schema_export("Response")
}

///|
/// Return the `ResponseStreamEvent` schema (`@effect/ai-openai/OpenAiSchema.ResponseStreamEvent`).
///
/// - **Upstream**: `@effect/ai-openai/OpenAiSchema.ResponseStreamEvent`
pub fn open_ai_schema_response_stream_event() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  open_ai_schema_export("ResponseStreamEvent")
}

///|
/// Return the `Embedding` schema (`@effect/ai-openai/OpenAiSchema.Embedding`).
///
/// - **Upstream**: `@effect/ai-openai/OpenAiSchema.Embedding`
pub fn open_ai_schema_embedding() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  open_ai_schema_export("Embedding")
}

///|
/// Return the `CreateEmbeddingRequest` schema (`@effect/ai-openai/OpenAiSchema.CreateEmbeddingRequest`).
///
/// - **Upstream**: `@effect/ai-openai/OpenAiSchema.CreateEmbeddingRequest`
pub fn open_ai_schema_create_embedding_request() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  open_ai_schema_export("CreateEmbeddingRequest")
}

///|
/// Return the `CreateEmbeddingResponse` schema (`@effect/ai-openai/OpenAiSchema.CreateEmbeddingResponse`).
///
/// - **Upstream**: `@effect/ai-openai/OpenAiSchema.CreateEmbeddingResponse`
pub fn open_ai_schema_create_embedding_response() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  open_ai_schema_export("CreateEmbeddingResponse")
}

///|
/// Return the `DecisionQuestion` schema (`@effect/ai-openai/OpenAiSchema.DecisionQuestion`).
///
/// - **Upstream**: `@effect/ai-openai/OpenAiSchema.DecisionQuestion`
pub fn open_ai_schema_decision_question() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  open_ai_schema_export("DecisionQuestion")
}

///|
/// Return the `DecisionInputContent` schema (`@effect/ai-openai/OpenAiSchema.DecisionInputContent`).
///
/// - **Upstream**: `@effect/ai-openai/OpenAiSchema.DecisionInputContent`
pub fn open_ai_schema_decision_input_content() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  open_ai_schema_export("DecisionInputContent")
}

///|
/// Return the `CreateDecisionsRequest` schema (`@effect/ai-openai/OpenAiSchema.CreateDecisionsRequest`).
///
/// - **Upstream**: `@effect/ai-openai/OpenAiSchema.CreateDecisionsRequest`
pub fn open_ai_schema_create_decisions_request() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  open_ai_schema_export("CreateDecisionsRequest")
}

///|
/// Return the `DecisionAnswer` schema (`@effect/ai-openai/OpenAiSchema.DecisionAnswer`).
///
/// - **Upstream**: `@effect/ai-openai/OpenAiSchema.DecisionAnswer`
pub fn open_ai_schema_decision_answer() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  open_ai_schema_export("DecisionAnswer")
}

///|
/// Return the `CreateDecisionsResponse` schema (`@effect/ai-openai/OpenAiSchema.CreateDecisionsResponse`).
///
/// - **Upstream**: `@effect/ai-openai/OpenAiSchema.CreateDecisionsResponse`
pub fn open_ai_schema_create_decisions_response() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  open_ai_schema_export("CreateDecisionsResponse")
}
