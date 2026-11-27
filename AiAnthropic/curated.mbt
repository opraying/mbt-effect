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

///|
/// Read the decoded JSON response body (`BetaMessage`) from `AnthropicClientCreateMessageResult`.
///
/// - **Extension**: Typed response body accessor in `opraying/effect/AiAnthropic`.
pub fn AnthropicClientCreateMessageResult::body_json(
  self : AnthropicClientCreateMessageResult,
) -> Json {
  @ffi.ffi_js_to_json(@ffi.ffi_tuple_at(@ffi.js(self), 0))
}

///|
/// Read the underlying `HttpClientResponse` from `AnthropicClientCreateMessageResult`.
///
/// - **Extension**: Typed HTTP response accessor in `opraying/effect/AiAnthropic`.
pub fn AnthropicClientCreateMessageResult::response(
  self : AnthropicClientCreateMessageResult,
) -> @Http.HttpClientResponse {
  @ffi.ffi_tuple_at(@ffi.js(self), 1).cast()
}

///|
/// Decode a streaming `MessageStreamEvent` payload into MoonBit `Json`.
///
/// - **Extension**: Typed stream event JSON accessor in `opraying/effect/AiAnthropic`.
pub fn MessageStreamEvent::to_json(self : MessageStreamEvent) -> Json {
  @ffi.ffi_js_to_json(@ffi.js(self))
}

///|
#module("@effect/ai-anthropic/AnthropicClient")
extern "js" fn ffi_curated_anthropic_client_make(
  options : AnthropicClientOptions,
) -> @ffi.Js = "make"

///|
#module("@effect/ai-anthropic/AnthropicClient")
extern "js" fn ffi_curated_anthropic_client_layer(
  options : AnthropicClientOptions,
) -> @ffi.Js = "layer"

///|
#module("@effect/ai-anthropic/AnthropicClient")
extern "js" fn ffi_curated_anthropic_client_layer_config(
  options : @ffi.Js,
) -> @ffi.Js = "layerConfig"

///|
extern "js" fn ffi_curated_anthropic_client_layer_config_opts(
  api_key : @ffi.Js,
  api_url : @ffi.Js,
  api_version : @ffi.Js,
) -> @ffi.Js =
  #| (apiKey, apiUrl, apiVersion) => {
  #|   const o = {};
  #|   if (apiKey !== undefined) o.apiKey = apiKey;
  #|   if (apiUrl !== undefined) o.apiUrl = apiUrl;
  #|   if (apiVersion !== undefined) o.apiVersion = apiVersion;
  #|   return Object.keys(o).length ? o : undefined;
  #| }

///|
#module("@effect/ai-anthropic/AnthropicLanguageModel")
extern "js" fn ffi_curated_anthropic_lm_make(args_0 : @ffi.Js) -> @ffi.Js = "make"

///|
#module("@effect/ai-anthropic/AnthropicLanguageModel")
extern "js" fn ffi_curated_anthropic_lm_model(
  model : String,
  config : @ffi.Js,
) -> @ffi.Js = "model"

///|
extern "js" fn ffi_curated_anthropic_lm_opts(
  inference_geo : @ffi.Js,
  max_tokens : @ffi.Js,
  service_tier : @ffi.Js,
  speed : @ffi.Js,
  stop_sequences : @ffi.Js,
  temperature : @ffi.Js,
  top_k : @ffi.Js,
  top_p : @ffi.Js,
  disable_parallel_tool_calls : @ffi.Js,
  structured_outputs : @ffi.Js,
  mid_conversation_system_messages : @ffi.Js,
  strict_json_schema : @ffi.Js,
) -> @ffi.Js =
  #| (inference_geo, max_tokens, service_tier, speed, stop_sequences, temperature, top_k, top_p, disableParallelToolCalls, structuredOutputs, midConversationSystemMessages, strictJsonSchema) => {
  #|   const o = {};
  #|   if (inference_geo !== undefined) o.inference_geo = inference_geo;
  #|   if (max_tokens !== undefined) o.max_tokens = max_tokens;
  #|   if (service_tier !== undefined) o.service_tier = service_tier;
  #|   if (speed !== undefined) o.speed = speed;
  #|   if (stop_sequences !== undefined) o.stop_sequences = stop_sequences;
  #|   if (temperature !== undefined) o.temperature = temperature;
  #|   if (top_k !== undefined) o.top_k = top_k;
  #|   if (top_p !== undefined) o.top_p = top_p;
  #|   if (disableParallelToolCalls !== undefined) o.disableParallelToolCalls = disableParallelToolCalls;
  #|   if (structuredOutputs !== undefined) o.structuredOutputs = structuredOutputs;
  #|   if (midConversationSystemMessages !== undefined) o.midConversationSystemMessages = midConversationSystemMessages;
  #|   if (strictJsonSchema !== undefined) o.strictJsonSchema = strictJsonSchema;
  #|   return Object.keys(o).length ? o : undefined;
  #| }

///|
extern "js" fn ffi_curated_anthropic_empty_obj() -> @ffi.Js =
  #| () => ({})

///|
/// Creates an Anthropic client service with the given options (`AnthropicClient.make`).
///
/// - **Upstream**: `@effect/ai-anthropic/AnthropicClient.make`
/// - **API Docs**: https://effect.website/docs/v4/api/ai-anthropic/AnthropicClient#make
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/ai/anthropic/src/AnthropicClient.ts#L228
pub fn[E, R : @Http.HasHttpClient] anthropic_client_make(
  options : AnthropicClientOptions,
) -> @Effect.Effect[AnthropicClient, E, R] {
  let _cap : (R) -> @Effect.Provided[@Http.HttpClient] = @Http.HasHttpClient::http_client_cap
  ignore(_cap)
  @Effect.unsafe_from_js(ffi_curated_anthropic_client_make(options))
}

///|
/// Creates a layer providing `AnthropicClient` from explicit options (`AnthropicClient.layer`).
///
/// - **Upstream**: `@effect/ai-anthropic/AnthropicClient.layer`
/// - **API Docs**: https://effect.website/docs/v4/api/ai-anthropic/AnthropicClient#layer
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/ai/anthropic/src/AnthropicClient.ts#L413
pub fn[E, RIn : @Http.HasHttpClient] anthropic_client_layer(
  options : AnthropicClientOptions,
) -> @Effect.Layer[@Effect.Provided[AnthropicClient], E, RIn] {
  let _cap : (RIn) -> @Effect.Provided[@Http.HttpClient] = @Http.HasHttpClient::http_client_cap
  ignore(_cap)
  @Effect.unsafe_layer_from_js(ffi_curated_anthropic_client_layer(options))
}

///|
/// Creates a layer providing `AnthropicClient` from Effect `Config` (`AnthropicClient.layerConfig`).
///
/// - **Upstream**: `@effect/ai-anthropic/AnthropicClient.layerConfig`
/// - **API Docs**: https://effect.website/docs/v4/api/ai-anthropic/AnthropicClient#layerConfig
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/ai/anthropic/src/AnthropicClient.ts#L433
pub fn[RIn : @Http.HasHttpClient] anthropic_client_layer_config(
  api_key? : AiAnthropicConfig,
  api_url? : AiAnthropicConfig,
  api_version? : AiAnthropicConfig,
) -> @Effect.Layer[@Effect.Provided[AnthropicClient], @Config.ConfigError, RIn] {
  let _cap : (RIn) -> @Effect.Provided[@Http.HttpClient] = @Http.HasHttpClient::http_client_cap
  ignore(_cap)
  let opt = fn(x : AiAnthropicConfig?) -> @ffi.Js {
    match x {
      Some(v) => @ffi.js(v)
      None => @ffi.ffi_undefined()
    }
  }
  @Effect.Layer::decode_error_raw(
    @Effect.unsafe_layer_from_js(
      ffi_curated_anthropic_client_layer_config(
        ffi_curated_anthropic_client_layer_config_opts(
          opt(api_key),
          opt(api_url),
          opt(api_version),
        ),
      ),
    ),
    @Config.ConfigError::from_raw,
  )
}

///|
/// Creates an Anthropic `LanguageModel` service requiring `HasAnthropicClient` (`AnthropicLanguageModel.make`).
///
/// - **Upstream**: `@effect/ai-anthropic/AnthropicLanguageModel.make`
/// - **API Docs**: https://effect.website/docs/v4/api/ai-anthropic/AnthropicLanguageModel#make
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/ai/anthropic/src/AnthropicLanguageModel.ts#L731
pub fn[E, R : HasAnthropicClient] anthropic_language_model_make(
  args_0? : AnthropicLanguageModelArgs0,
) -> @Effect.Effect[@Ai.LanguageModel, E, R] {
  let _cap : (R) -> @Effect.Provided[AnthropicClient] = HasAnthropicClient::anthropic_client_cap
  ignore(_cap)
  let raw_args = match args_0 {
    Some(v) => @ffi.js(v)
    None => ffi_curated_anthropic_empty_obj()
  }
  @Effect.unsafe_from_js(ffi_curated_anthropic_lm_make(raw_args))
}

///|
/// Creates an Anthropic model layer requiring `HasAnthropicClient` (`AnthropicLanguageModel.model`).
///
/// - **Upstream**: `@effect/ai-anthropic/AnthropicLanguageModel.model`
/// - **API Docs**: https://effect.website/docs/v4/api/ai-anthropic/AnthropicLanguageModel#model
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/ai/anthropic/src/AnthropicLanguageModel.ts#L704
pub fn[E, RIn : HasAnthropicClient] anthropic_language_model_model(
  model : String,
  inference_geo? : String,
  max_tokens? : Double,
  service_tier? : String,
  speed? : String,
  stop_sequences? : ArrayView[String],
  temperature? : Double,
  top_k? : Double,
  top_p? : Double,
  disable_parallel_tool_calls? : Bool,
  structured_outputs? : Bool,
  mid_conversation_system_messages? : Bool,
  strict_json_schema? : Bool,
) -> @Effect.Layer[@Effect.Provided[@Ai.LanguageModel], E, RIn] {
  let _cap : (RIn) -> @Effect.Provided[AnthropicClient] = HasAnthropicClient::anthropic_client_cap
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
  let opt_strs = match stop_sequences {
    Some(xs) => @ffi.js(FixedArray::from_array(xs))
    None => @ffi.ffi_undefined()
  }
  @Effect.unsafe_layer_from_js(
    ffi_curated_anthropic_lm_model(
      model,
      ffi_curated_anthropic_lm_opts(
        opt_str(inference_geo),
        opt_dbl(max_tokens),
        opt_str(service_tier),
        opt_str(speed),
        opt_strs,
        opt_dbl(temperature),
        opt_dbl(top_k),
        opt_dbl(top_p),
        opt_bool(disable_parallel_tool_calls),
        opt_bool(structured_outputs),
        opt_bool(mid_conversation_system_messages),
        opt_bool(strict_json_schema),
      ),
    ),
  )
}
