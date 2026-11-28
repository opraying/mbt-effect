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

///|
/// Construct a `ChatCompletionRequest` from a MoonBit `Json` payload.
///
/// - **Extension**: Pure-MoonBit JSON request constructor in `opraying/effect/AiOpenaiCompat`.
pub fn ChatCompletionRequest::from_json(
  payload : Json,
) -> ChatCompletionRequest {
  @ffi.ffi_json_to_js(payload).cast()
}

///|
/// Construct an `OpenAiClientOptionsHandle` from a MoonBit `Json` payload.
///
/// - **Extension**: Pure-MoonBit JSON options constructor in `opraying/effect/AiOpenaiCompat`.
pub fn OpenAiClientOptionsHandle::from_json(
  payload : Json,
) -> OpenAiClientOptionsHandle {
  @ffi.ffi_json_to_js(payload).cast()
}

///|
/// Read the decoded JSON response body from `OpenAiClientCreateResponseResult`.
///
/// - **Extension**: Typed response body accessor in `opraying/effect/AiOpenaiCompat`.
pub fn OpenAiClientCreateResponseResult::body_json(
  self : OpenAiClientCreateResponseResult,
) -> Json {
  @ffi.ffi_js_to_json(@ffi.ffi_tuple_at(@ffi.js(self), 0))
}

///|
/// Read the underlying `HttpClientResponse` from `OpenAiClientCreateResponseResult`.
///
/// - **Extension**: Typed HTTP response accessor in `opraying/effect/AiOpenaiCompat`.
pub fn OpenAiClientCreateResponseResult::response(
  self : OpenAiClientCreateResponseResult,
) -> @Http.HttpClientResponse {
  @ffi.ffi_tuple_at(@ffi.js(self), 1).cast()
}

///|
/// Decode `CreateEmbeddingResponse` into MoonBit `Json`.
///
/// - **Extension**: Typed response JSON accessor in `opraying/effect/AiOpenaiCompat`.
pub fn CreateEmbeddingResponse::to_json(self : CreateEmbeddingResponse) -> Json {
  @ffi.ffi_js_to_json(@ffi.js(self))
}

///|
/// Decode `ChatCompletionStreamEvent` into MoonBit `Json`.
///
/// - **Extension**: Typed stream event JSON accessor in `opraying/effect/AiOpenaiCompat`.
pub fn ChatCompletionStreamEvent::to_json(
  self : ChatCompletionStreamEvent,
) -> Json {
  @ffi.ffi_js_to_json(@ffi.js(self))
}

///|
/// Options object for `@effect/ai-openai-compat/OpenAiClient`.
///
/// - **Upstream**: `@effect/ai-openai-compat/OpenAiClient.OpenAiClient`
#external
pub type OpenAiClientOptions

///|
/// Construct `OpenAiClientOptions` from a JSON object.
///
/// - **Extension**: JSON constructor for `OpenAiClientOptions`.
pub fn OpenAiClientOptions::from_json(json : Json) -> OpenAiClientOptions {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// Construct `OpenAiLanguageModelOverrides` from a JSON object.
///
/// - **Extension**: JSON constructor for `OpenAiLanguageModelOverrides`.
pub fn OpenAiLanguageModelOverrides::from_json(
  json : Json,
) -> OpenAiLanguageModelOverrides {
  @ffi.ffi_json_to_js(json).cast()
}

///|
#module("@effect/ai-openai-compat/OpenAiClient")
extern "js" fn ffi_curated_compat_client_make(
  options : OpenAiClientOptions,
) -> @ffi.Js = "make"

///|
#module("@effect/ai-openai-compat/OpenAiClient")
extern "js" fn ffi_curated_compat_client_layer(
  options : OpenAiClientOptions,
) -> @ffi.Js = "layer"

///|
#module("@effect/ai-openai-compat/OpenAiClient")
extern "js" fn ffi_curated_compat_client_layer_config(
  options : @ffi.Js,
) -> @ffi.Js = "layerConfig"

///|
extern "js" fn ffi_curated_compat_layer_config_opts(
  api_key : @ffi.Js,
  api_url : @ffi.Js,
  organization_id : @ffi.Js,
  project_id : @ffi.Js,
) -> @ffi.Js =
  #| (apiKey, apiUrl, organizationId, projectId) => {
  #|   const o = {};
  #|   if (apiKey !== undefined) o.apiKey = apiKey;
  #|   if (apiUrl !== undefined) o.apiUrl = apiUrl;
  #|   if (organizationId !== undefined) o.organizationId = organizationId;
  #|   if (projectId !== undefined) o.projectId = projectId;
  #|   return Object.keys(o).length ? o : undefined;
  #| }

///|
#module("@effect/ai-openai-compat/OpenAiLanguageModel")
extern "js" fn ffi_curated_compat_lm_make(args_0 : @ffi.Js) -> @ffi.Js = "make"

///|
#module("@effect/ai-openai-compat/OpenAiLanguageModel")
extern "js" fn ffi_curated_compat_lm_model(
  model : String,
  config : @ffi.Js,
) -> @ffi.Js = "model"

///|
extern "js" fn ffi_curated_compat_lm_opts(
  top_logprobs : @ffi.Js,
  temperature : @ffi.Js,
  top_p : @ffi.Js,
  user : @ffi.Js,
  safety_identifier : @ffi.Js,
  prompt_cache_key : @ffi.Js,
  service_tier : @ffi.Js,
  prompt_cache_retention : @ffi.Js,
  previous_response_id : @ffi.Js,
  reasoning : @ffi.Js,
  background : @ffi.Js,
  max_output_tokens : @ffi.Js,
  max_tool_calls : @ffi.Js,
  truncation : @ffi.Js,
  parallel_tool_calls : @ffi.Js,
  instructions : @ffi.Js,
  modalities : @ffi.Js,
  seed : @ffi.Js,
  file_id_prefixes : @ffi.Js,
  strict_json_schema : @ffi.Js,
) -> @ffi.Js =
  #| (top_logprobs, temperature, top_p, user, safety_identifier, prompt_cache_key, service_tier, prompt_cache_retention, previous_response_id, reasoning, background, max_output_tokens, max_tool_calls, truncation, parallel_tool_calls, instructions, modalities, seed, fileIdPrefixes, strictJsonSchema) => {
  #|   const o = {};
  #|   if (top_logprobs !== undefined) o.top_logprobs = top_logprobs;
  #|   if (temperature !== undefined) o.temperature = temperature;
  #|   if (top_p !== undefined) o.top_p = top_p;
  #|   if (user !== undefined) o.user = user;
  #|   if (safety_identifier !== undefined) o.safety_identifier = safety_identifier;
  #|   if (prompt_cache_key !== undefined) o.prompt_cache_key = prompt_cache_key;
  #|   if (service_tier !== undefined) o.service_tier = service_tier;
  #|   if (prompt_cache_retention !== undefined) o.prompt_cache_retention = prompt_cache_retention;
  #|   if (previous_response_id !== undefined) o.previous_response_id = previous_response_id;
  #|   if (reasoning !== undefined) o.reasoning = reasoning;
  #|   if (background !== undefined) o.background = background;
  #|   if (max_output_tokens !== undefined) o.max_output_tokens = max_output_tokens;
  #|   if (max_tool_calls !== undefined) o.max_tool_calls = max_tool_calls;
  #|   if (truncation !== undefined) o.truncation = truncation;
  #|   if (parallel_tool_calls !== undefined) o.parallel_tool_calls = parallel_tool_calls;
  #|   if (instructions !== undefined) o.instructions = instructions;
  #|   if (modalities !== undefined) o.modalities = modalities;
  #|   if (seed !== undefined) o.seed = seed;
  #|   if (fileIdPrefixes !== undefined) o.fileIdPrefixes = fileIdPrefixes;
  #|   if (strictJsonSchema !== undefined) o.strictJsonSchema = strictJsonSchema;
  #|   return Object.keys(o).length ? o : undefined;
  #| }

///|
#module("@effect/ai-openai-compat/OpenAiEmbeddingModel")
extern "js" fn ffi_curated_compat_emb_make(args_0 : @ffi.Js) -> @ffi.Js = "make"

///|
#module("@effect/ai-openai-compat/OpenAiEmbeddingModel")
extern "js" fn ffi_curated_compat_emb_model(
  model : String,
  options : @ffi.Js,
) -> @ffi.Js = "model"

///|
extern "js" fn ffi_curated_compat_empty_obj() -> @ffi.Js =
  #| () => ({})

///|
/// Creates an OpenAI-compatible client service (`OpenAiClient.make`).
///
/// - **Upstream**: `@effect/ai-openai-compat/OpenAiClient.make`
/// - **API Docs**: https://effect.website/docs/v4/api/ai-openai-compat/OpenAiClient#make
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/ai/openai-compat/src/OpenAiClient.ts#L142
pub fn[E, R : @Http.HasHttpClient] open_ai_client_make(
  options : OpenAiClientOptions,
) -> @Effect.Effect[OpenAiClient, E, R] {
  let _cap : (R) -> @Effect.Provided[@Http.HttpClient] = @Http.HasHttpClient::http_client_cap
  ignore(_cap)
  @Effect.unsafe_from_js(ffi_curated_compat_client_make(options))
}

///|
/// Creates a layer providing `OpenAiClient` (`OpenAiClient.layer`).
///
/// - **Upstream**: `@effect/ai-openai-compat/OpenAiClient.layer`
/// - **API Docs**: https://effect.website/docs/v4/api/ai-openai-compat/OpenAiClient#layer
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/ai/openai-compat/src/OpenAiClient.ts#L301
pub fn[E, RIn : @Http.HasHttpClient] open_ai_client_layer(
  options : OpenAiClientOptions,
) -> @Effect.Layer[@Effect.Provided[OpenAiClient], E, RIn] {
  let _cap : (RIn) -> @Effect.Provided[@Http.HttpClient] = @Http.HasHttpClient::http_client_cap
  ignore(_cap)
  @Effect.unsafe_layer_from_js(ffi_curated_compat_client_layer(options))
}

///|
/// Creates a layer providing `OpenAiClient` from `Config` (`OpenAiClient.layerConfig`).
///
/// - **Upstream**: `@effect/ai-openai-compat/OpenAiClient.layerConfig`
/// - **API Docs**: https://effect.website/docs/v4/api/ai-openai-compat/OpenAiClient#layerConfig
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/ai/openai-compat/src/OpenAiClient.ts#L326
pub fn[RIn : @Http.HasHttpClient] open_ai_client_layer_config(
  api_key? : AiOpenaiCompatConfig,
  api_url? : AiOpenaiCompatConfig,
  organization_id? : AiOpenaiCompatConfig,
  project_id? : AiOpenaiCompatConfig,
) -> @Effect.Layer[@Effect.Provided[OpenAiClient], @Config.ConfigError, RIn] {
  let _cap : (RIn) -> @Effect.Provided[@Http.HttpClient] = @Http.HasHttpClient::http_client_cap
  ignore(_cap)
  let opt = fn(x : AiOpenaiCompatConfig?) -> @ffi.Js {
    match x {
      Some(v) => @ffi.js(v)
      None => @ffi.ffi_undefined()
    }
  }
  @Effect.Layer::decode_error_raw(
    @Effect.unsafe_layer_from_js(
      ffi_curated_compat_client_layer_config(
        ffi_curated_compat_layer_config_opts(
          opt(api_key),
          opt(api_url),
          opt(organization_id),
          opt(project_id),
        ),
      ),
    ),
    @Config.ConfigError::from_raw,
  )
}

///|
/// Options object for `open_ai_language_model_make`.
#external
pub type OpenAiLanguageModelArgs0

///|
/// Creates an OpenAI-compatible `LanguageModel` service requiring `HasOpenAiClient` (`OpenAiLanguageModel.make`).
///
/// - **Upstream**: `@effect/ai-openai-compat/OpenAiLanguageModel.make`
/// - **API Docs**: https://effect.website/docs/v4/api/ai-openai-compat/OpenAiLanguageModel#make
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/ai/openai-compat/src/OpenAiLanguageModel.ts#L614
pub fn[E, R : HasOpenAiClient] open_ai_language_model_make(
  args_0? : OpenAiLanguageModelArgs0,
) -> @Effect.Effect[@Ai.LanguageModel, E, R] {
  let _cap : (R) -> @Effect.Provided[OpenAiClient] = HasOpenAiClient::open_ai_client_cap
  ignore(_cap)
  let raw_args = match args_0 {
    Some(v) => @ffi.js(v)
    None => ffi_curated_compat_empty_obj()
  }
  @Effect.unsafe_from_js(ffi_curated_compat_lm_make(raw_args))
}

///|
/// Creates an OpenAI-compatible model layer requiring `HasOpenAiClient` (`OpenAiLanguageModel.model`).
///
/// - **Upstream**: `@effect/ai-openai-compat/OpenAiLanguageModel.model`
/// - **API Docs**: https://effect.website/docs/v4/api/ai-openai-compat/OpenAiLanguageModel#model
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/ai/openai-compat/src/OpenAiLanguageModel.ts#L575
pub fn[E, RIn : HasOpenAiClient] open_ai_language_model_model(
  model : String,
  top_logprobs? : Double,
  temperature? : Double,
  top_p? : Double,
  user? : String,
  safety_identifier? : String,
  prompt_cache_key? : String,
  service_tier? : String,
  prompt_cache_retention? : String,
  previous_response_id? : String,
  reasoning? : @Schema.Unknown,
  background? : Bool,
  max_output_tokens? : Double,
  max_tool_calls? : Double,
  truncation? : String,
  parallel_tool_calls? : Bool,
  instructions? : String,
  modalities? : ArrayView[String],
  seed? : Double,
  file_id_prefixes? : ArrayView[String],
  strict_json_schema? : Bool,
) -> @Effect.Layer[@Effect.Provided[@Ai.LanguageModel], E, RIn] {
  let _cap : (RIn) -> @Effect.Provided[OpenAiClient] = HasOpenAiClient::open_ai_client_cap
  ignore(_cap)
  let opt_str = fn(x : String?) -> @ffi.Js {
    match x {
      Some(v) => @ffi.js(v)
      None => @ffi.ffi_undefined()
    }
  }
  let opt_dbl = fn(x : Double?) -> @ffi.Js {
    match x {
      Some(v) => @ffi.js(v)
      None => @ffi.ffi_undefined()
    }
  }
  let opt_bool = fn(x : Bool?) -> @ffi.Js {
    match x {
      Some(v) => @ffi.js(v)
      None => @ffi.ffi_undefined()
    }
  }
  let opt_unk = match reasoning {
    Some(v) => @ffi.js(v)
    None => @ffi.ffi_undefined()
  }
  let opt_strs = fn(x : ArrayView[String]?) -> @ffi.Js {
    match x {
      Some(xs) => @ffi.js(FixedArray::from_array(xs))
      None => @ffi.ffi_undefined()
    }
  }
  @Effect.unsafe_layer_from_js(
    ffi_curated_compat_lm_model(
      model,
      ffi_curated_compat_lm_opts(
        opt_dbl(top_logprobs),
        opt_dbl(temperature),
        opt_dbl(top_p),
        opt_str(user),
        opt_str(safety_identifier),
        opt_str(prompt_cache_key),
        opt_str(service_tier),
        opt_str(prompt_cache_retention),
        opt_str(previous_response_id),
        opt_unk,
        opt_bool(background),
        opt_dbl(max_output_tokens),
        opt_dbl(max_tool_calls),
        opt_str(truncation),
        opt_bool(parallel_tool_calls),
        opt_str(instructions),
        opt_strs(modalities),
        opt_dbl(seed),
        opt_strs(file_id_prefixes),
        opt_bool(strict_json_schema),
      ),
    ),
  )
}

///|
/// Options object for `open_ai_embedding_model_make`.
#external
pub type OpenAiEmbeddingModelArgs0

///|
/// Options handle for `open_ai_embedding_model_model`.
#external
pub type OpenAiEmbeddingModelOptionsHandle

///|
/// Creates an OpenAI-compatible `EmbeddingModel` service requiring `HasOpenAiClient` (`OpenAiEmbeddingModel.make`).
///
/// - **Upstream**: `@effect/ai-openai-compat/OpenAiEmbeddingModel.make`
/// - **API Docs**: https://effect.website/docs/v4/api/ai-openai-compat/OpenAiEmbeddingModel#make
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/ai/openai-compat/src/OpenAiEmbeddingModel.ts#L128
pub fn[E, R : HasOpenAiClient] open_ai_embedding_model_make(
  args_0? : OpenAiEmbeddingModelArgs0,
) -> @Effect.Effect[@Ai.EmbeddingModel, E, R] {
  let _cap : (R) -> @Effect.Provided[OpenAiClient] = HasOpenAiClient::open_ai_client_cap
  ignore(_cap)
  let raw_args = match args_0 {
    Some(v) => @ffi.js(v)
    None => ffi_curated_compat_empty_obj()
  }
  @Effect.unsafe_from_js(ffi_curated_compat_emb_make(raw_args))
}

///|
/// Creates an OpenAI-compatible embedding model layer requiring `HasOpenAiClient` (`OpenAiEmbeddingModel.model`).
///
/// - **Upstream**: `@effect/ai-openai-compat/OpenAiEmbeddingModel.model`
/// - **API Docs**: https://effect.website/docs/v4/api/ai-openai-compat/OpenAiEmbeddingModel#model
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/ai/openai-compat/src/OpenAiEmbeddingModel.ts#L76
pub fn[E, RIn : HasOpenAiClient] open_ai_embedding_model_model(
  model : String,
  options? : OpenAiEmbeddingModelOptionsHandle,
) -> @Effect.Layer[@Effect.Provided[@Ai.EmbeddingModel], E, RIn] {
  let _cap : (RIn) -> @Effect.Provided[OpenAiClient] = HasOpenAiClient::open_ai_client_cap
  ignore(_cap)
  let raw_opts = match options {
    Some(v) => @ffi.js(v)
    None => ffi_curated_compat_empty_obj()
  }
  @Effect.unsafe_layer_from_js(ffi_curated_compat_emb_model(model, raw_opts))
}

///|
/// Context service for OpenAI-compatible language model request configuration.
///
/// - **Upstream**: `@effect/ai-openai-compat/OpenAiLanguageModel.Config`
#external
pub type OpenAiLanguageModelConfig

///|
pub impl @Effect.ServiceTag for OpenAiLanguageModelConfig with fn service_id() {
  "@effect/ai-openai-compat/OpenAiLanguageModel/Config"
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
/// Construct an `OpenAiLanguageModelConfig` service value from a MoonBit `Json` object.
///
/// - **Extension**: Pure-MoonBit JSON constructor in `opraying/effect/AiOpenaiCompat`.
pub fn OpenAiLanguageModelConfig::from_json(
  payload : Json,
) -> OpenAiLanguageModelConfig {
  @ffi.ffi_json_to_js(payload).cast()
}

///|
/// Convert an `OpenAiLanguageModelConfig` service value into MoonBit `Json`.
///
/// - **Extension**: Pure-MoonBit JSON serializer in `opraying/effect/AiOpenaiCompat`.
pub fn OpenAiLanguageModelConfig::to_json(
  self : OpenAiLanguageModelConfig,
) -> Json {
  @ffi.ffi_js_to_json(@ffi.js(self))
}

///|
/// Retrieve `OpenAiLanguageModelConfig` from the Effect environment.
///
/// - **Upstream**: `@effect/ai-openai-compat/OpenAiLanguageModel.Config`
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
