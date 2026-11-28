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

///|
/// Construct an `AmazonBedrockClientRequest` from a JSON payload.
///
/// - **Extension**: Pure-MoonBit JSON request constructor in `opraying/effect/AiBedrock`.
pub fn AmazonBedrockClientRequest::from_json(
  payload : Json,
) -> AmazonBedrockClientRequest {
  @ffi.ffi_json_to_js(payload).cast()
}

///|
/// Decode `AmazonBedrockClientConverseResult` into MoonBit `Json`.
///
/// - **Extension**: Typed response JSON accessor in `opraying/effect/AiBedrock`.
pub fn AmazonBedrockClientConverseResult::to_json(
  self : AmazonBedrockClientConverseResult,
) -> Json {
  @ffi.ffi_js_to_json(@ffi.js(self))
}

///|
/// Decode `AmazonBedrockClientConverseStreamElem` into MoonBit `Json`.
///
/// - **Extension**: Typed stream element JSON accessor in `opraying/effect/AiBedrock`.
pub fn AmazonBedrockClientConverseStreamElem::to_json(
  self : AmazonBedrockClientConverseStreamElem,
) -> Json {
  @ffi.ffi_js_to_json(@ffi.js(self))
}

///|
/// Options object for `@effect/ai-amazon-bedrock/AmazonBedrockClient`.
///
/// - **Upstream**: `@effect/ai-amazon-bedrock/AmazonBedrockClient.AmazonBedrockClient`
#external
pub type AmazonBedrockClientOptions

///|
/// Construct `AmazonBedrockClientOptions` from a JSON object.
///
/// - **Extension**: JSON constructor for `AmazonBedrockClientOptions`.
pub fn AmazonBedrockClientOptions::from_json(
  json : Json,
) -> AmazonBedrockClientOptions {
  @ffi.ffi_json_to_js(json).cast()
}

///|
#module("@effect/ai-amazon-bedrock/AmazonBedrockClient")
extern "js" fn ffi_curated_bedrock_client_make(
  options : AmazonBedrockClientOptions,
) -> @ffi.Js = "make"

///|
#module("@effect/ai-amazon-bedrock/AmazonBedrockClient")
extern "js" fn ffi_curated_bedrock_client_layer(
  options : AmazonBedrockClientOptions,
) -> @ffi.Js = "layer"

///|
#module("@effect/ai-amazon-bedrock/AmazonBedrockClient")
extern "js" fn ffi_curated_bedrock_client_layer_config(
  options : @ffi.Js,
) -> @ffi.Js = "layerConfig"

///|
extern "js" fn ffi_curated_bedrock_layer_config_opts(
  region : @ffi.Js,
  api_url : @ffi.Js,
  access_key_id : @ffi.Js,
  secret_access_key : @ffi.Js,
  session_token : @ffi.Js,
  api_key : @ffi.Js,
) -> @ffi.Js =
  #| (region, apiUrl, accessKeyId, secretAccessKey, sessionToken, apiKey) => {
  #|   const o = {};
  #|   if (region !== undefined) o.region = region;
  #|   if (apiUrl !== undefined) o.apiUrl = apiUrl;
  #|   if (accessKeyId !== undefined) o.accessKeyId = accessKeyId;
  #|   if (secretAccessKey !== undefined) o.secretAccessKey = secretAccessKey;
  #|   if (sessionToken !== undefined) o.sessionToken = sessionToken;
  #|   if (apiKey !== undefined) o.apiKey = apiKey;
  #|   return Object.keys(o).length ? o : undefined;
  #| }

///|
#module("@effect/ai-amazon-bedrock/AmazonBedrockLanguageModel")
extern "js" fn ffi_curated_bedrock_lm_make(args_0 : @ffi.Js) -> @ffi.Js = "make"

///|
#module("@effect/ai-amazon-bedrock/AmazonBedrockLanguageModel")
extern "js" fn ffi_curated_bedrock_lm_model(
  model : String,
  config : @ffi.Js,
) -> @ffi.Js = "model"

///|
extern "js" fn ffi_curated_bedrock_lm_opts(
  structured_outputs : @ffi.Js,
) -> @ffi.Js =
  #| (structuredOutputs) => structuredOutputs === undefined ? undefined : ({ structuredOutputs })

///|
extern "js" fn ffi_curated_bedrock_empty_obj() -> @ffi.Js =
  #| () => ({})

///|
/// Creates an Amazon Bedrock client service (`AmazonBedrockClient.make`).
///
/// - **Upstream**: `@effect/ai-amazon-bedrock/AmazonBedrockClient.make`
/// - **API Docs**: https://effect.website/docs/v4/api/ai-amazon-bedrock/AmazonBedrockClient#make
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/ai/amazon-bedrock/src/AmazonBedrockClient.ts#L286
pub fn[E, R : @Crypto.HasDigest + @Http.HasHttpClient + @Crypto.HasMac] amazon_bedrock_client_make(
  options : AmazonBedrockClientOptions,
) -> @Effect.Effect[AmazonBedrockClient, E, R] {
  let _cap_digest : (R) -> @Effect.Provided[@Crypto.Digest] = @Crypto.HasDigest::digest_cap
  ignore(_cap_digest)
  let _cap_http : (R) -> @Effect.Provided[@Http.HttpClient] = @Http.HasHttpClient::http_client_cap
  ignore(_cap_http)
  let _cap_mac : (R) -> @Effect.Provided[@Crypto.Mac] = @Crypto.HasMac::mac_cap
  ignore(_cap_mac)
  @Effect.unsafe_from_js(ffi_curated_bedrock_client_make(options))
}

///|
/// Creates a layer providing `AmazonBedrockClient` (`AmazonBedrockClient.layer`).
///
/// - **Upstream**: `@effect/ai-amazon-bedrock/AmazonBedrockClient.layer`
/// - **API Docs**: https://effect.website/docs/v4/api/ai-amazon-bedrock/AmazonBedrockClient#layer
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/ai/amazon-bedrock/src/AmazonBedrockClient.ts#L450
pub fn[E, RIn : @Crypto.HasDigest + @Http.HasHttpClient + @Crypto.HasMac] amazon_bedrock_client_layer(
  options : AmazonBedrockClientOptions,
) -> @Effect.Layer[@Effect.Provided[AmazonBedrockClient], E, RIn] {
  let _cap_digest : (RIn) -> @Effect.Provided[@Crypto.Digest] = @Crypto.HasDigest::digest_cap
  ignore(_cap_digest)
  let _cap_http : (RIn) -> @Effect.Provided[@Http.HttpClient] = @Http.HasHttpClient::http_client_cap
  ignore(_cap_http)
  let _cap_mac : (RIn) -> @Effect.Provided[@Crypto.Mac] = @Crypto.HasMac::mac_cap
  ignore(_cap_mac)
  @Effect.unsafe_layer_from_js(ffi_curated_bedrock_client_layer(options))
}

///|
/// Creates a layer providing `AmazonBedrockClient` from `Config` (`AmazonBedrockClient.layerConfig`).
///
/// - **Upstream**: `@effect/ai-amazon-bedrock/AmazonBedrockClient.layerConfig`
/// - **API Docs**: https://effect.website/docs/v4/api/ai-amazon-bedrock/AmazonBedrockClient#layerConfig
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/ai/amazon-bedrock/src/AmazonBedrockClient.ts#L474
pub fn[RIn : @Crypto.HasDigest + @Http.HasHttpClient + @Crypto.HasMac] amazon_bedrock_client_layer_config(
  region? : AiBedrockConfig,
  api_url? : AiBedrockConfig,
  access_key_id? : AiBedrockConfig,
  secret_access_key? : AiBedrockConfig,
  session_token? : AiBedrockConfig,
  api_key? : AiBedrockConfig,
) -> @Effect.Layer[
  @Effect.Provided[AmazonBedrockClient],
  @Config.ConfigError,
  RIn,
] {
  let _cap_digest : (RIn) -> @Effect.Provided[@Crypto.Digest] = @Crypto.HasDigest::digest_cap
  ignore(_cap_digest)
  let _cap_http : (RIn) -> @Effect.Provided[@Http.HttpClient] = @Http.HasHttpClient::http_client_cap
  ignore(_cap_http)
  let _cap_mac : (RIn) -> @Effect.Provided[@Crypto.Mac] = @Crypto.HasMac::mac_cap
  ignore(_cap_mac)
  let opt = fn(x : AiBedrockConfig?) -> @ffi.Js {
    match x {
      Some(v) => @ffi.js(v)
      None => @ffi.ffi_undefined()
    }
  }
  @Effect.Layer::decode_error_raw(
    @Effect.unsafe_layer_from_js(
      ffi_curated_bedrock_client_layer_config(
        ffi_curated_bedrock_layer_config_opts(
          opt(region),
          opt(api_url),
          opt(access_key_id),
          opt(secret_access_key),
          opt(session_token),
          opt(api_key),
        ),
      ),
    ),
    @Config.ConfigError::from_raw,
  )
}

///|
/// Options object for `amazon_bedrock_language_model_make`.
#external
pub type AmazonBedrockLanguageModelArgs0

///|
/// Creates an Amazon Bedrock `LanguageModel` service requiring `HasAmazonBedrockClient` (`AmazonBedrockLanguageModel.make`).
///
/// - **Upstream**: `@effect/ai-amazon-bedrock/AmazonBedrockLanguageModel.make`
/// - **API Docs**: https://effect.website/docs/v4/api/ai-amazon-bedrock/AmazonBedrockLanguageModel#make
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/ai/amazon-bedrock/src/AmazonBedrockLanguageModel.ts#L378
pub fn[E, R : HasAmazonBedrockClient] amazon_bedrock_language_model_make(
  args_0? : AmazonBedrockLanguageModelArgs0,
) -> @Effect.Effect[@Ai.LanguageModel, E, R] {
  let _cap : (R) -> @Effect.Provided[AmazonBedrockClient] = HasAmazonBedrockClient::amazon_bedrock_client_cap
  ignore(_cap)
  let raw_args = match args_0 {
    Some(v) => @ffi.js(v)
    None => ffi_curated_bedrock_empty_obj()
  }
  @Effect.unsafe_from_js(ffi_curated_bedrock_lm_make(raw_args))
}

///|
/// Creates an Amazon Bedrock model layer requiring `HasAmazonBedrockClient` (`AmazonBedrockLanguageModel.model`).
///
/// - **Upstream**: `@effect/ai-amazon-bedrock/AmazonBedrockLanguageModel.model`
/// - **API Docs**: https://effect.website/docs/v4/api/ai-amazon-bedrock/AmazonBedrockLanguageModel#model
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/ai/amazon-bedrock/src/AmazonBedrockLanguageModel.ts#L364
pub fn[E, RIn : HasAmazonBedrockClient] amazon_bedrock_language_model_model(
  model : String,
  structured_outputs? : Bool,
) -> @Effect.Layer[@Effect.Provided[@Ai.LanguageModel], E, RIn] {
  let _cap : (RIn) -> @Effect.Provided[AmazonBedrockClient] = HasAmazonBedrockClient::amazon_bedrock_client_cap
  ignore(_cap)
  let opt_bool = match structured_outputs {
    Some(b) => @ffi.js(b)
    None => @ffi.ffi_undefined()
  }
  @Effect.unsafe_layer_from_js(
    ffi_curated_bedrock_lm_model(model, ffi_curated_bedrock_lm_opts(opt_bool)),
  )
}

///|
fn amazon_bedrock_schema_prop(name : String) -> @ffi.Js {
  ffi_bedrock_module_prop("@effect/ai-amazon-bedrock/AmazonBedrockSchema", name)
}

///|
fn amazon_bedrock_schema_export(
  name : String,
) -> @Schema.Schema[@Schema.Unknown, @Schema.Unknown] {
  @Schema.unsafe_from_js(amazon_bedrock_schema_prop(name))
}

///|
/// Return the `KnownStopReason` schema (`@effect/ai-amazon-bedrock/AmazonBedrockSchema.KnownStopReason`).
///
/// - **Upstream**: `@effect/ai-amazon-bedrock/AmazonBedrockSchema.KnownStopReason`
pub fn amazon_bedrock_schema_known_stop_reason() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  amazon_bedrock_schema_export("KnownStopReason")
}

///|
/// Return the `StopReason` schema (`@effect/ai-amazon-bedrock/AmazonBedrockSchema.StopReason`).
///
/// - **Upstream**: `@effect/ai-amazon-bedrock/AmazonBedrockSchema.StopReason`
pub fn amazon_bedrock_schema_stop_reason() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  amazon_bedrock_schema_export("StopReason")
}

///|
/// Return the `TokenUsage` schema (`@effect/ai-amazon-bedrock/AmazonBedrockSchema.TokenUsage`).
///
/// - **Upstream**: `@effect/ai-amazon-bedrock/AmazonBedrockSchema.TokenUsage`
pub fn amazon_bedrock_schema_token_usage() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  amazon_bedrock_schema_export("TokenUsage")
}

///|
/// Return the `ToolUseBlock` schema (`@effect/ai-amazon-bedrock/AmazonBedrockSchema.ToolUseBlock`).
///
/// - **Upstream**: `@effect/ai-amazon-bedrock/AmazonBedrockSchema.ToolUseBlock`
pub fn amazon_bedrock_schema_tool_use_block() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  amazon_bedrock_schema_export("ToolUseBlock")
}

///|
/// Return the `ToolResultContentBlock` schema (`@effect/ai-amazon-bedrock/AmazonBedrockSchema.ToolResultContentBlock`).
///
/// - **Upstream**: `@effect/ai-amazon-bedrock/AmazonBedrockSchema.ToolResultContentBlock`
pub fn amazon_bedrock_schema_tool_result_content_block() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  amazon_bedrock_schema_export("ToolResultContentBlock")
}

///|
/// Return the `ToolResultBlock` schema (`@effect/ai-amazon-bedrock/AmazonBedrockSchema.ToolResultBlock`).
///
/// - **Upstream**: `@effect/ai-amazon-bedrock/AmazonBedrockSchema.ToolResultBlock`
pub fn amazon_bedrock_schema_tool_result_block() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  amazon_bedrock_schema_export("ToolResultBlock")
}

///|
/// Return the `ReasoningTextBlock` schema (`@effect/ai-amazon-bedrock/AmazonBedrockSchema.ReasoningTextBlock`).
///
/// - **Upstream**: `@effect/ai-amazon-bedrock/AmazonBedrockSchema.ReasoningTextBlock`
pub fn amazon_bedrock_schema_reasoning_text_block() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  amazon_bedrock_schema_export("ReasoningTextBlock")
}

///|
/// Return the `ReasoningContentBlock` schema (`@effect/ai-amazon-bedrock/AmazonBedrockSchema.ReasoningContentBlock`).
///
/// - **Upstream**: `@effect/ai-amazon-bedrock/AmazonBedrockSchema.ReasoningContentBlock`
pub fn amazon_bedrock_schema_reasoning_content_block() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  amazon_bedrock_schema_export("ReasoningContentBlock")
}

///|
/// Return the `CachePointBlock` schema (`@effect/ai-amazon-bedrock/AmazonBedrockSchema.CachePointBlock`).
///
/// - **Upstream**: `@effect/ai-amazon-bedrock/AmazonBedrockSchema.CachePointBlock`
pub fn amazon_bedrock_schema_cache_point_block() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  amazon_bedrock_schema_export("CachePointBlock")
}

///|
/// Return the `ImageFormat` schema (`@effect/ai-amazon-bedrock/AmazonBedrockSchema.ImageFormat`).
///
/// - **Upstream**: `@effect/ai-amazon-bedrock/AmazonBedrockSchema.ImageFormat`
pub fn amazon_bedrock_schema_image_format() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  amazon_bedrock_schema_export("ImageFormat")
}

///|
/// Return the `ImageBlock` schema (`@effect/ai-amazon-bedrock/AmazonBedrockSchema.ImageBlock`).
///
/// - **Upstream**: `@effect/ai-amazon-bedrock/AmazonBedrockSchema.ImageBlock`
pub fn amazon_bedrock_schema_image_block() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  amazon_bedrock_schema_export("ImageBlock")
}

///|
/// Return the `DocumentFormat` schema (`@effect/ai-amazon-bedrock/AmazonBedrockSchema.DocumentFormat`).
///
/// - **Upstream**: `@effect/ai-amazon-bedrock/AmazonBedrockSchema.DocumentFormat`
pub fn amazon_bedrock_schema_document_format() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  amazon_bedrock_schema_export("DocumentFormat")
}

///|
/// Return the `DocumentBlock` schema (`@effect/ai-amazon-bedrock/AmazonBedrockSchema.DocumentBlock`).
///
/// - **Upstream**: `@effect/ai-amazon-bedrock/AmazonBedrockSchema.DocumentBlock`
pub fn amazon_bedrock_schema_document_block() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  amazon_bedrock_schema_export("DocumentBlock")
}

///|
/// Return the `ContentBlock` schema (`@effect/ai-amazon-bedrock/AmazonBedrockSchema.ContentBlock`).
///
/// - **Upstream**: `@effect/ai-amazon-bedrock/AmazonBedrockSchema.ContentBlock`
pub fn amazon_bedrock_schema_content_block() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  amazon_bedrock_schema_export("ContentBlock")
}

///|
/// Return the `Message` schema (`@effect/ai-amazon-bedrock/AmazonBedrockSchema.Message`).
///
/// - **Upstream**: `@effect/ai-amazon-bedrock/AmazonBedrockSchema.Message`
pub fn amazon_bedrock_schema_message() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  amazon_bedrock_schema_export("Message")
}

///|
/// Return the `SystemContentBlock` schema (`@effect/ai-amazon-bedrock/AmazonBedrockSchema.SystemContentBlock`).
///
/// - **Upstream**: `@effect/ai-amazon-bedrock/AmazonBedrockSchema.SystemContentBlock`
pub fn amazon_bedrock_schema_system_content_block() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  amazon_bedrock_schema_export("SystemContentBlock")
}

///|
/// Return the `InferenceConfiguration` schema (`@effect/ai-amazon-bedrock/AmazonBedrockSchema.InferenceConfiguration`).
///
/// - **Upstream**: `@effect/ai-amazon-bedrock/AmazonBedrockSchema.InferenceConfiguration`
pub fn amazon_bedrock_schema_inference_configuration() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  amazon_bedrock_schema_export("InferenceConfiguration")
}

///|
/// Return the `ToolSpecification` schema (`@effect/ai-amazon-bedrock/AmazonBedrockSchema.ToolSpecification`).
///
/// - **Upstream**: `@effect/ai-amazon-bedrock/AmazonBedrockSchema.ToolSpecification`
pub fn amazon_bedrock_schema_tool_specification() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  amazon_bedrock_schema_export("ToolSpecification")
}

///|
/// Return the `Tool` schema (`@effect/ai-amazon-bedrock/AmazonBedrockSchema.Tool`).
///
/// - **Upstream**: `@effect/ai-amazon-bedrock/AmazonBedrockSchema.Tool`
pub fn amazon_bedrock_schema_tool() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  amazon_bedrock_schema_export("Tool")
}

///|
/// Return the `ToolChoice` schema (`@effect/ai-amazon-bedrock/AmazonBedrockSchema.ToolChoice`).
///
/// - **Upstream**: `@effect/ai-amazon-bedrock/AmazonBedrockSchema.ToolChoice`
pub fn amazon_bedrock_schema_tool_choice() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  amazon_bedrock_schema_export("ToolChoice")
}

///|
/// Return the `ToolConfiguration` schema (`@effect/ai-amazon-bedrock/AmazonBedrockSchema.ToolConfiguration`).
///
/// - **Upstream**: `@effect/ai-amazon-bedrock/AmazonBedrockSchema.ToolConfiguration`
pub fn amazon_bedrock_schema_tool_configuration() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  amazon_bedrock_schema_export("ToolConfiguration")
}

///|
/// Return the `JsonSchemaDefinition` schema (`@effect/ai-amazon-bedrock/AmazonBedrockSchema.JsonSchemaDefinition`).
///
/// - **Upstream**: `@effect/ai-amazon-bedrock/AmazonBedrockSchema.JsonSchemaDefinition`
pub fn amazon_bedrock_schema_json_schema_definition() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  amazon_bedrock_schema_export("JsonSchemaDefinition")
}

///|
/// Return the `OutputFormat` schema (`@effect/ai-amazon-bedrock/AmazonBedrockSchema.OutputFormat`).
///
/// - **Upstream**: `@effect/ai-amazon-bedrock/AmazonBedrockSchema.OutputFormat`
pub fn amazon_bedrock_schema_output_format() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  amazon_bedrock_schema_export("OutputFormat")
}

///|
/// Return the `OutputConfig` schema (`@effect/ai-amazon-bedrock/AmazonBedrockSchema.OutputConfig`).
///
/// - **Upstream**: `@effect/ai-amazon-bedrock/AmazonBedrockSchema.OutputConfig`
pub fn amazon_bedrock_schema_output_config() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  amazon_bedrock_schema_export("OutputConfig")
}

///|
/// Return the `GuardrailConfiguration` schema (`@effect/ai-amazon-bedrock/AmazonBedrockSchema.GuardrailConfiguration`).
///
/// - **Upstream**: `@effect/ai-amazon-bedrock/AmazonBedrockSchema.GuardrailConfiguration`
pub fn amazon_bedrock_schema_guardrail_configuration() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  amazon_bedrock_schema_export("GuardrailConfiguration")
}

///|
/// Return the `ConverseRequest` schema (`@effect/ai-amazon-bedrock/AmazonBedrockSchema.ConverseRequest`).
///
/// - **Upstream**: `@effect/ai-amazon-bedrock/AmazonBedrockSchema.ConverseRequest`
pub fn amazon_bedrock_schema_converse_request() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  amazon_bedrock_schema_export("ConverseRequest")
}

///|
/// Return the `ConverseMetrics` schema (`@effect/ai-amazon-bedrock/AmazonBedrockSchema.ConverseMetrics`).
///
/// - **Upstream**: `@effect/ai-amazon-bedrock/AmazonBedrockSchema.ConverseMetrics`
pub fn amazon_bedrock_schema_converse_metrics() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  amazon_bedrock_schema_export("ConverseMetrics")
}

///|
/// Return the `ConverseResponse` schema (`@effect/ai-amazon-bedrock/AmazonBedrockSchema.ConverseResponse`).
///
/// - **Upstream**: `@effect/ai-amazon-bedrock/AmazonBedrockSchema.ConverseResponse`
pub fn amazon_bedrock_schema_converse_response() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  amazon_bedrock_schema_export("ConverseResponse")
}

///|
/// Return the `MessageStartEvent` schema (`@effect/ai-amazon-bedrock/AmazonBedrockSchema.MessageStartEvent`).
///
/// - **Upstream**: `@effect/ai-amazon-bedrock/AmazonBedrockSchema.MessageStartEvent`
pub fn amazon_bedrock_schema_message_start_event() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  amazon_bedrock_schema_export("MessageStartEvent")
}

///|
/// Return the `ContentBlockStartEvent` schema (`@effect/ai-amazon-bedrock/AmazonBedrockSchema.ContentBlockStartEvent`).
///
/// - **Upstream**: `@effect/ai-amazon-bedrock/AmazonBedrockSchema.ContentBlockStartEvent`
pub fn amazon_bedrock_schema_content_block_start_event() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  amazon_bedrock_schema_export("ContentBlockStartEvent")
}

///|
/// Return the `ContentBlockDelta` schema (`@effect/ai-amazon-bedrock/AmazonBedrockSchema.ContentBlockDelta`).
///
/// - **Upstream**: `@effect/ai-amazon-bedrock/AmazonBedrockSchema.ContentBlockDelta`
pub fn amazon_bedrock_schema_content_block_delta() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  amazon_bedrock_schema_export("ContentBlockDelta")
}

///|
/// Return the `ContentBlockDeltaEvent` schema (`@effect/ai-amazon-bedrock/AmazonBedrockSchema.ContentBlockDeltaEvent`).
///
/// - **Upstream**: `@effect/ai-amazon-bedrock/AmazonBedrockSchema.ContentBlockDeltaEvent`
pub fn amazon_bedrock_schema_content_block_delta_event() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  amazon_bedrock_schema_export("ContentBlockDeltaEvent")
}

///|
/// Return the `ContentBlockStopEvent` schema (`@effect/ai-amazon-bedrock/AmazonBedrockSchema.ContentBlockStopEvent`).
///
/// - **Upstream**: `@effect/ai-amazon-bedrock/AmazonBedrockSchema.ContentBlockStopEvent`
pub fn amazon_bedrock_schema_content_block_stop_event() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  amazon_bedrock_schema_export("ContentBlockStopEvent")
}

///|
/// Return the `MessageStopEvent` schema (`@effect/ai-amazon-bedrock/AmazonBedrockSchema.MessageStopEvent`).
///
/// - **Upstream**: `@effect/ai-amazon-bedrock/AmazonBedrockSchema.MessageStopEvent`
pub fn amazon_bedrock_schema_message_stop_event() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  amazon_bedrock_schema_export("MessageStopEvent")
}

///|
/// Return the `ConverseStreamMetadataEvent` schema (`@effect/ai-amazon-bedrock/AmazonBedrockSchema.ConverseStreamMetadataEvent`).
///
/// - **Upstream**: `@effect/ai-amazon-bedrock/AmazonBedrockSchema.ConverseStreamMetadataEvent`
pub fn amazon_bedrock_schema_converse_stream_metadata_event() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  amazon_bedrock_schema_export("ConverseStreamMetadataEvent")
}

///|
/// Return the `UnknownConverseStreamEvent` schema (`@effect/ai-amazon-bedrock/AmazonBedrockSchema.UnknownConverseStreamEvent`).
///
/// - **Upstream**: `@effect/ai-amazon-bedrock/AmazonBedrockSchema.UnknownConverseStreamEvent`
pub fn amazon_bedrock_schema_unknown_converse_stream_event() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  amazon_bedrock_schema_export("UnknownConverseStreamEvent")
}

///|
/// Return the `ConverseStreamEvent` schema (`@effect/ai-amazon-bedrock/AmazonBedrockSchema.ConverseStreamEvent`).
///
/// - **Upstream**: `@effect/ai-amazon-bedrock/AmazonBedrockSchema.ConverseStreamEvent`
pub fn amazon_bedrock_schema_converse_stream_event() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  amazon_bedrock_schema_export("ConverseStreamEvent")
}

///|
/// Return the `ConverseStreamException` schema (`@effect/ai-amazon-bedrock/AmazonBedrockSchema.ConverseStreamException`).
///
/// - **Upstream**: `@effect/ai-amazon-bedrock/AmazonBedrockSchema.ConverseStreamException`
pub fn amazon_bedrock_schema_converse_stream_exception() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  amazon_bedrock_schema_export("ConverseStreamException")
}
