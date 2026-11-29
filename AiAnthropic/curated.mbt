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
/// Options object for `@effect/ai-anthropic/AnthropicClient`.
///
/// - **Upstream**: `@effect/ai-anthropic/AnthropicClient.AnthropicClient`
#external
pub type AnthropicClientOptions

///|
/// Construct `AnthropicClientOptions` from a JSON object.
///
/// - **Extension**: JSON constructor for `AnthropicClientOptions`.
pub fn AnthropicClientOptions::from_json(json : Json) -> AnthropicClientOptions {
  @ffi.ffi_json_to_js(json).cast()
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
pub fn[E, R : @Http.HasHttpClient] AnthropicClient::make(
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
/// Options object for `anthropic_language_model_make`.
#external
pub type AnthropicLanguageModelArgs0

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

///|
fn anthropic_tool_schema_export(
  name : String,
) -> @Schema.Schema[@Schema.Unknown, @Schema.Unknown] {
  @Schema.unsafe_from_js(
    ffi_anthropic_module_prop("@effect/ai-anthropic/AnthropicTool", name),
  )
}

///|
/// Return the `CodeExecutionProgrammaticToolCall` schema (`@effect/ai-anthropic/AnthropicTool.CodeExecutionProgrammaticToolCall`).
///
/// - **Upstream**: `@effect/ai-anthropic/AnthropicTool.CodeExecutionProgrammaticToolCall`
pub fn anthropic_tool_code_execution_programmatic_tool_call() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  anthropic_tool_schema_export("CodeExecutionProgrammaticToolCall")
}

///|
/// Return the `CodeExecutionBashCommand` schema (`@effect/ai-anthropic/AnthropicTool.CodeExecutionBashCommand`).
///
/// - **Upstream**: `@effect/ai-anthropic/AnthropicTool.CodeExecutionBashCommand`
pub fn anthropic_tool_code_execution_bash_command() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  anthropic_tool_schema_export("CodeExecutionBashCommand")
}

///|
/// Return the `CodeExecutionTextEditorView` schema (`@effect/ai-anthropic/AnthropicTool.CodeExecutionTextEditorView`).
///
/// - **Upstream**: `@effect/ai-anthropic/AnthropicTool.CodeExecutionTextEditorView`
pub fn anthropic_tool_code_execution_text_editor_view() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  anthropic_tool_schema_export("CodeExecutionTextEditorView")
}

///|
/// Return the `CodeExecutionTextEditorCreate` schema (`@effect/ai-anthropic/AnthropicTool.CodeExecutionTextEditorCreate`).
///
/// - **Upstream**: `@effect/ai-anthropic/AnthropicTool.CodeExecutionTextEditorCreate`
pub fn anthropic_tool_code_execution_text_editor_create() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  anthropic_tool_schema_export("CodeExecutionTextEditorCreate")
}

///|
/// Return the `CodeExecutionTextEditorStrReplace` schema (`@effect/ai-anthropic/AnthropicTool.CodeExecutionTextEditorStrReplace`).
///
/// - **Upstream**: `@effect/ai-anthropic/AnthropicTool.CodeExecutionTextEditorStrReplace`
pub fn anthropic_tool_code_execution_text_editor_str_replace() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  anthropic_tool_schema_export("CodeExecutionTextEditorStrReplace")
}

///|
/// Return the `CodeExecution_20250825_Parameters` schema (`@effect/ai-anthropic/AnthropicTool.CodeExecution_20250825_Parameters`).
///
/// - **Upstream**: `@effect/ai-anthropic/AnthropicTool.CodeExecution_20250825_Parameters`
pub fn anthropic_tool_code_execution_20250825_parameters() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  anthropic_tool_schema_export("CodeExecution_20250825_Parameters")
}

///|
/// Return the `Coordinate` schema (`@effect/ai-anthropic/AnthropicTool.Coordinate`).
///
/// - **Upstream**: `@effect/ai-anthropic/AnthropicTool.Coordinate`
pub fn anthropic_tool_coordinate() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  anthropic_tool_schema_export("Coordinate")
}

///|
/// Return the `Region` schema (`@effect/ai-anthropic/AnthropicTool.Region`).
///
/// - **Upstream**: `@effect/ai-anthropic/AnthropicTool.Region`
pub fn anthropic_tool_region() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  anthropic_tool_schema_export("Region")
}

///|
/// Return the `ScrollDirection` schema (`@effect/ai-anthropic/AnthropicTool.ScrollDirection`).
///
/// - **Upstream**: `@effect/ai-anthropic/AnthropicTool.ScrollDirection`
pub fn anthropic_tool_scroll_direction() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  anthropic_tool_schema_export("ScrollDirection")
}

///|
/// Return the `ModifierKey` schema (`@effect/ai-anthropic/AnthropicTool.ModifierKey`).
///
/// - **Upstream**: `@effect/ai-anthropic/AnthropicTool.ModifierKey`
pub fn anthropic_tool_modifier_key() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  anthropic_tool_schema_export("ModifierKey")
}

///|
/// Return the `ComputerUseKeyAction` schema (`@effect/ai-anthropic/AnthropicTool.ComputerUseKeyAction`).
///
/// - **Upstream**: `@effect/ai-anthropic/AnthropicTool.ComputerUseKeyAction`
pub fn anthropic_tool_computer_use_key_action() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  anthropic_tool_schema_export("ComputerUseKeyAction")
}

///|
/// Return the `ComputerUseLeftClickAction` schema (`@effect/ai-anthropic/AnthropicTool.ComputerUseLeftClickAction`).
///
/// - **Upstream**: `@effect/ai-anthropic/AnthropicTool.ComputerUseLeftClickAction`
pub fn anthropic_tool_computer_use_left_click_action() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  anthropic_tool_schema_export("ComputerUseLeftClickAction")
}

///|
/// Return the `ComputerUseMouseMoveAction` schema (`@effect/ai-anthropic/AnthropicTool.ComputerUseMouseMoveAction`).
///
/// - **Upstream**: `@effect/ai-anthropic/AnthropicTool.ComputerUseMouseMoveAction`
pub fn anthropic_tool_computer_use_mouse_move_action() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  anthropic_tool_schema_export("ComputerUseMouseMoveAction")
}

///|
/// Return the `ComputerUseScreenshotAction` schema (`@effect/ai-anthropic/AnthropicTool.ComputerUseScreenshotAction`).
///
/// - **Upstream**: `@effect/ai-anthropic/AnthropicTool.ComputerUseScreenshotAction`
pub fn anthropic_tool_computer_use_screenshot_action() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  anthropic_tool_schema_export("ComputerUseScreenshotAction")
}

///|
/// Return the `TypeAction` schema (`@effect/ai-anthropic/AnthropicTool.TypeAction`).
///
/// - **Upstream**: `@effect/ai-anthropic/AnthropicTool.TypeAction`
pub fn anthropic_tool_type_action() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  anthropic_tool_schema_export("TypeAction")
}

///|
/// Return the `ComputerUseDoubleClickAction` schema (`@effect/ai-anthropic/AnthropicTool.ComputerUseDoubleClickAction`).
///
/// - **Upstream**: `@effect/ai-anthropic/AnthropicTool.ComputerUseDoubleClickAction`
pub fn anthropic_tool_computer_use_double_click_action() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  anthropic_tool_schema_export("ComputerUseDoubleClickAction")
}

///|
/// Return the `ComputerUseHoldKeyAction` schema (`@effect/ai-anthropic/AnthropicTool.ComputerUseHoldKeyAction`).
///
/// - **Upstream**: `@effect/ai-anthropic/AnthropicTool.ComputerUseHoldKeyAction`
pub fn anthropic_tool_computer_use_hold_key_action() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  anthropic_tool_schema_export("ComputerUseHoldKeyAction")
}

///|
/// Return the `ComputerUseLeftClickDragAction` schema (`@effect/ai-anthropic/AnthropicTool.ComputerUseLeftClickDragAction`).
///
/// - **Upstream**: `@effect/ai-anthropic/AnthropicTool.ComputerUseLeftClickDragAction`
pub fn anthropic_tool_computer_use_left_click_drag_action() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  anthropic_tool_schema_export("ComputerUseLeftClickDragAction")
}

///|
/// Return the `ComputerUseLeftMouseDownAction` schema (`@effect/ai-anthropic/AnthropicTool.ComputerUseLeftMouseDownAction`).
///
/// - **Upstream**: `@effect/ai-anthropic/AnthropicTool.ComputerUseLeftMouseDownAction`
pub fn anthropic_tool_computer_use_left_mouse_down_action() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  anthropic_tool_schema_export("ComputerUseLeftMouseDownAction")
}

///|
/// Return the `ComputerUseLeftMouseUpAction` schema (`@effect/ai-anthropic/AnthropicTool.ComputerUseLeftMouseUpAction`).
///
/// - **Upstream**: `@effect/ai-anthropic/AnthropicTool.ComputerUseLeftMouseUpAction`
pub fn anthropic_tool_computer_use_left_mouse_up_action() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  anthropic_tool_schema_export("ComputerUseLeftMouseUpAction")
}

///|
/// Return the `ComputerUseMiddleClickAction` schema (`@effect/ai-anthropic/AnthropicTool.ComputerUseMiddleClickAction`).
///
/// - **Upstream**: `@effect/ai-anthropic/AnthropicTool.ComputerUseMiddleClickAction`
pub fn anthropic_tool_computer_use_middle_click_action() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  anthropic_tool_schema_export("ComputerUseMiddleClickAction")
}

///|
/// Return the `ComputerUseRightClickAction` schema (`@effect/ai-anthropic/AnthropicTool.ComputerUseRightClickAction`).
///
/// - **Upstream**: `@effect/ai-anthropic/AnthropicTool.ComputerUseRightClickAction`
pub fn anthropic_tool_computer_use_right_click_action() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  anthropic_tool_schema_export("ComputerUseRightClickAction")
}

///|
/// Return the `ComputerUseScrollAction` schema (`@effect/ai-anthropic/AnthropicTool.ComputerUseScrollAction`).
///
/// - **Upstream**: `@effect/ai-anthropic/AnthropicTool.ComputerUseScrollAction`
pub fn anthropic_tool_computer_use_scroll_action() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  anthropic_tool_schema_export("ComputerUseScrollAction")
}

///|
/// Return the `ComputerUseTripleClickAction` schema (`@effect/ai-anthropic/AnthropicTool.ComputerUseTripleClickAction`).
///
/// - **Upstream**: `@effect/ai-anthropic/AnthropicTool.ComputerUseTripleClickAction`
pub fn anthropic_tool_computer_use_triple_click_action() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  anthropic_tool_schema_export("ComputerUseTripleClickAction")
}

///|
/// Return the `ComputerUseWaitAction` schema (`@effect/ai-anthropic/AnthropicTool.ComputerUseWaitAction`).
///
/// - **Upstream**: `@effect/ai-anthropic/AnthropicTool.ComputerUseWaitAction`
pub fn anthropic_tool_computer_use_wait_action() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  anthropic_tool_schema_export("ComputerUseWaitAction")
}

///|
/// Return the `ComputerUseZoomAction` schema (`@effect/ai-anthropic/AnthropicTool.ComputerUseZoomAction`).
///
/// - **Upstream**: `@effect/ai-anthropic/AnthropicTool.ComputerUseZoomAction`
pub fn anthropic_tool_computer_use_zoom_action() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  anthropic_tool_schema_export("ComputerUseZoomAction")
}

///|
/// Return the `ViewRange` schema (`@effect/ai-anthropic/AnthropicTool.ViewRange`).
///
/// - **Upstream**: `@effect/ai-anthropic/AnthropicTool.ViewRange`
pub fn anthropic_tool_view_range() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  anthropic_tool_schema_export("ViewRange")
}

///|
/// Return the `MemoryCreateCommand` schema (`@effect/ai-anthropic/AnthropicTool.MemoryCreateCommand`).
///
/// - **Upstream**: `@effect/ai-anthropic/AnthropicTool.MemoryCreateCommand`
pub fn anthropic_tool_memory_create_command() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  anthropic_tool_schema_export("MemoryCreateCommand")
}

///|
/// Return the `MemoryDeleteCommand` schema (`@effect/ai-anthropic/AnthropicTool.MemoryDeleteCommand`).
///
/// - **Upstream**: `@effect/ai-anthropic/AnthropicTool.MemoryDeleteCommand`
pub fn anthropic_tool_memory_delete_command() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  anthropic_tool_schema_export("MemoryDeleteCommand")
}

///|
/// Return the `MemoryInsertCommand` schema (`@effect/ai-anthropic/AnthropicTool.MemoryInsertCommand`).
///
/// - **Upstream**: `@effect/ai-anthropic/AnthropicTool.MemoryInsertCommand`
pub fn anthropic_tool_memory_insert_command() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  anthropic_tool_schema_export("MemoryInsertCommand")
}

///|
/// Return the `MemoryRenameCommand` schema (`@effect/ai-anthropic/AnthropicTool.MemoryRenameCommand`).
///
/// - **Upstream**: `@effect/ai-anthropic/AnthropicTool.MemoryRenameCommand`
pub fn anthropic_tool_memory_rename_command() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  anthropic_tool_schema_export("MemoryRenameCommand")
}

///|
/// Return the `MemoryStrReplaceCommand` schema (`@effect/ai-anthropic/AnthropicTool.MemoryStrReplaceCommand`).
///
/// - **Upstream**: `@effect/ai-anthropic/AnthropicTool.MemoryStrReplaceCommand`
pub fn anthropic_tool_memory_str_replace_command() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  anthropic_tool_schema_export("MemoryStrReplaceCommand")
}

///|
/// Return the `MemoryViewCommand` schema (`@effect/ai-anthropic/AnthropicTool.MemoryViewCommand`).
///
/// - **Upstream**: `@effect/ai-anthropic/AnthropicTool.MemoryViewCommand`
pub fn anthropic_tool_memory_view_command() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  anthropic_tool_schema_export("MemoryViewCommand")
}

///|
/// Return the `TextEditorViewCommand` schema (`@effect/ai-anthropic/AnthropicTool.TextEditorViewCommand`).
///
/// - **Upstream**: `@effect/ai-anthropic/AnthropicTool.TextEditorViewCommand`
pub fn anthropic_tool_text_editor_view_command() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  anthropic_tool_schema_export("TextEditorViewCommand")
}

///|
/// Return the `TextEditorCreateCommand` schema (`@effect/ai-anthropic/AnthropicTool.TextEditorCreateCommand`).
///
/// - **Upstream**: `@effect/ai-anthropic/AnthropicTool.TextEditorCreateCommand`
pub fn anthropic_tool_text_editor_create_command() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  anthropic_tool_schema_export("TextEditorCreateCommand")
}

///|
/// Return the `TextEditorStrReplaceCommand` schema (`@effect/ai-anthropic/AnthropicTool.TextEditorStrReplaceCommand`).
///
/// - **Upstream**: `@effect/ai-anthropic/AnthropicTool.TextEditorStrReplaceCommand`
pub fn anthropic_tool_text_editor_str_replace_command() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  anthropic_tool_schema_export("TextEditorStrReplaceCommand")
}

///|
/// Return the `TextEditorInsertCommand` schema (`@effect/ai-anthropic/AnthropicTool.TextEditorInsertCommand`).
///
/// - **Upstream**: `@effect/ai-anthropic/AnthropicTool.TextEditorInsertCommand`
pub fn anthropic_tool_text_editor_insert_command() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  anthropic_tool_schema_export("TextEditorInsertCommand")
}

///|
/// Return the `TextEditorInsertTextCommand` schema (`@effect/ai-anthropic/AnthropicTool.TextEditorInsertTextCommand`).
///
/// - **Upstream**: `@effect/ai-anthropic/AnthropicTool.TextEditorInsertTextCommand`
pub fn anthropic_tool_text_editor_insert_text_command() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  anthropic_tool_schema_export("TextEditorInsertTextCommand")
}

///|
/// Return the `TextEditorUndoEditCommand` schema (`@effect/ai-anthropic/AnthropicTool.TextEditorUndoEditCommand`).
///
/// - **Upstream**: `@effect/ai-anthropic/AnthropicTool.TextEditorUndoEditCommand`
pub fn anthropic_tool_text_editor_undo_edit_command() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  anthropic_tool_schema_export("TextEditorUndoEditCommand")
}

///|
/// Return the `WebSearchUserLocation` schema (`@effect/ai-anthropic/AnthropicTool.WebSearchUserLocation`).
///
/// - **Upstream**: `@effect/ai-anthropic/AnthropicTool.WebSearchUserLocation`
pub fn anthropic_tool_web_search_user_location() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  anthropic_tool_schema_export("WebSearchUserLocation")
}

///|
/// Return the `WebSearch_20250305_Args` schema (`@effect/ai-anthropic/AnthropicTool.WebSearch_20250305_Args`).
///
/// - **Upstream**: `@effect/ai-anthropic/AnthropicTool.WebSearch_20250305_Args`
pub fn anthropic_tool_web_search_20250305_args() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  anthropic_tool_schema_export("WebSearch_20250305_Args")
}

///|
/// Return the `WebSearchParameters` schema (`@effect/ai-anthropic/AnthropicTool.WebSearchParameters`).
///
/// - **Upstream**: `@effect/ai-anthropic/AnthropicTool.WebSearchParameters`
pub fn anthropic_tool_web_search_parameters() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  anthropic_tool_schema_export("WebSearchParameters")
}

///|
/// Return the `WebFetchCitationsConfig` schema (`@effect/ai-anthropic/AnthropicTool.WebFetchCitationsConfig`).
///
/// - **Upstream**: `@effect/ai-anthropic/AnthropicTool.WebFetchCitationsConfig`
pub fn anthropic_tool_web_fetch_citations_config() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  anthropic_tool_schema_export("WebFetchCitationsConfig")
}

///|
/// Return the `WebFetch_20250910_Args` schema (`@effect/ai-anthropic/AnthropicTool.WebFetch_20250910_Args`).
///
/// - **Upstream**: `@effect/ai-anthropic/AnthropicTool.WebFetch_20250910_Args`
pub fn anthropic_tool_web_fetch_20250910_args() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  anthropic_tool_schema_export("WebFetch_20250910_Args")
}

///|
/// Return the `WebFetchParameters` schema (`@effect/ai-anthropic/AnthropicTool.WebFetchParameters`).
///
/// - **Upstream**: `@effect/ai-anthropic/AnthropicTool.WebFetchParameters`
pub fn anthropic_tool_web_fetch_parameters() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  anthropic_tool_schema_export("WebFetchParameters")
}

///|
/// Return the `ToolSearchRegexParameters` schema (`@effect/ai-anthropic/AnthropicTool.ToolSearchRegexParameters`).
///
/// - **Upstream**: `@effect/ai-anthropic/AnthropicTool.ToolSearchRegexParameters`
pub fn anthropic_tool_tool_search_regex_parameters() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  anthropic_tool_schema_export("ToolSearchRegexParameters")
}

///|
/// Return the `ToolSearchBM25Parameters` schema (`@effect/ai-anthropic/AnthropicTool.ToolSearchBM25Parameters`).
///
/// - **Upstream**: `@effect/ai-anthropic/AnthropicTool.ToolSearchBM25Parameters`
pub fn anthropic_tool_tool_search_bm25_parameters() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  anthropic_tool_schema_export("ToolSearchBM25Parameters")
}
