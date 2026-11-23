// Generated FFI declarations by scripts/gen-effect.mjs for AiAnthropic. Do not edit.

///|
extern "js" fn ffi_svc_anthropic_client_stream_request(
  self_ : AnthropicClient,
  schema : @ffi.Js,
) -> @ffi.Js =
  #| (self_, schema) => self_.streamRequest(schema)

///|
extern "js" fn ffi_svc_anthropic_client_create_message(
  self_ : AnthropicClient,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.createMessage(options)

///|
extern "js" fn ffi_svc_anthropic_client_create_message_stream(
  self_ : AnthropicClient,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.createMessageStream(options)

///|
extern "js" fn ffi_anthropic_client_make_run(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/ai-anthropic/AnthropicClient").then((m) => m.make(options))

///|
extern "js" fn ffi_anthropic_client_layer_load(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/ai-anthropic/AnthropicClient").then((m) => m.layer(options))

///|
extern "js" fn ffi_opts_anthropic_client_options(
  api_key : @ffi.Js,
  api_url : @ffi.Js,
  api_version : @ffi.Js,
) -> @ffi.Js =
  #| (apiKey, apiUrl, apiVersion) => {
  #|   const _o = {};
  #|   if (apiKey !== undefined) _o["apiKey"] = apiKey;
  #|   if (apiUrl !== undefined) _o["apiUrl"] = apiUrl;
  #|   if (apiVersion !== undefined) _o["apiVersion"] = apiVersion;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_anthropic_client_layer_config_load(
  options : @ffi.Js,
) -> @ffi.Js =
  #| (options) => import("@effect/ai-anthropic/AnthropicClient").then((m) => m.layerConfig(options))

///|
extern "js" fn ffi_anthropic_config_with_client_transform_run(
  self_ : @ffi.Js,
  transform : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js =
  #| (arg_self, transform) => import("@effect/ai-anthropic/AnthropicConfig").then((m) => m.withClientTransform(arg_self, transform))

///|
extern "js" fn ffi_anthropic_language_model_model_load(
  model : @ffi.Js,
  config : @ffi.Js,
) -> @ffi.Js =
  #| (model, config) => import("@effect/ai-anthropic/AnthropicLanguageModel").then((m) => m.model(model, config))

///|
extern "js" fn ffi_anthropic_language_model_make_run(
  args_0 : @ffi.Js,
) -> @ffi.Js =
  #| (args_0) => import("@effect/ai-anthropic/AnthropicLanguageModel").then((m) => m.make(args_0))

///|
extern "js" fn ffi_anthropic_language_model_layer_load(
  options : @ffi.Js,
) -> @ffi.Js =
  #| (options) => import("@effect/ai-anthropic/AnthropicLanguageModel").then((m) => m.layer(options))

///|
extern "js" fn ffi_anthropic_language_model_with_config_override_run(
  self_ : @ffi.Js,
  overrides : @ffi.Js,
) -> @ffi.Js =
  #| (arg_self, overrides) => import("@effect/ai-anthropic/AnthropicLanguageModel").then((m) => m.withConfigOverride(arg_self, overrides))

///|
extern "js" fn ffi_anthropic_telemetry_add_gen_ai_annotations_run(
  span : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (span, options) => import("@effect/ai-anthropic/AnthropicTelemetry").then((m) => m.addGenAIAnnotations(span, options))

///|
extern "js" fn ffi_opts_anthropic_tool_args(failure_mode : @ffi.Js) -> @ffi.Js =
  #| (failureMode) => {
  #|   const _o = {};
  #|   if (failureMode !== undefined) _o["failureMode"] = failureMode;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_anthropic_tool_bash_20241022_run(args : @ffi.Js) -> @ffi.Js =
  #| (args) => import("@effect/ai-anthropic/AnthropicTool").then((m) => m.Bash_20241022(args))

///|
extern "js" fn ffi_opts_anthropic_tool_args_2(
  failure_mode : @ffi.Js,
) -> @ffi.Js =
  #| (failureMode) => {
  #|   const _o = {};
  #|   if (failureMode !== undefined) _o["failureMode"] = failureMode;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_anthropic_tool_bash_20250124_run(args : @ffi.Js) -> @ffi.Js =
  #| (args) => import("@effect/ai-anthropic/AnthropicTool").then((m) => m.Bash_20250124(args))

///|
extern "js" fn ffi_anthropic_tool_code_execution_20250522_run(
  args : @ffi.Js,
) -> @ffi.Js =
  #| (args) => import("@effect/ai-anthropic/AnthropicTool").then((m) => m.CodeExecution_20250522(args))

///|
extern "js" fn ffi_anthropic_tool_code_execution_20250825_run(
  args : @ffi.Js,
) -> @ffi.Js =
  #| (args) => import("@effect/ai-anthropic/AnthropicTool").then((m) => m.CodeExecution_20250825(args))

///|
extern "js" fn ffi_anthropic_tool_computer_use_20241022_run(
  args : @ffi.Js,
) -> @ffi.Js =
  #| (args) => import("@effect/ai-anthropic/AnthropicTool").then((m) => m.ComputerUse_20241022(args))

///|
extern "js" fn ffi_anthropic_tool_computer_use_20250124_run(
  args : @ffi.Js,
) -> @ffi.Js =
  #| (args) => import("@effect/ai-anthropic/AnthropicTool").then((m) => m.ComputerUse_20250124(args))

///|
extern "js" fn ffi_anthropic_tool_computer_use_20251124_run(
  args : @ffi.Js,
) -> @ffi.Js =
  #| (args) => import("@effect/ai-anthropic/AnthropicTool").then((m) => m.ComputerUse_20251124(args))

///|
extern "js" fn ffi_opts_anthropic_tool_args_3(
  failure_mode : @ffi.Js,
) -> @ffi.Js =
  #| (failureMode) => {
  #|   const _o = {};
  #|   if (failureMode !== undefined) _o["failureMode"] = failureMode;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_anthropic_tool_memory_20250818_run(
  args : @ffi.Js,
) -> @ffi.Js =
  #| (args) => import("@effect/ai-anthropic/AnthropicTool").then((m) => m.Memory_20250818(args))

///|
extern "js" fn ffi_opts_anthropic_tool_args_4(
  failure_mode : @ffi.Js,
) -> @ffi.Js =
  #| (failureMode) => {
  #|   const _o = {};
  #|   if (failureMode !== undefined) _o["failureMode"] = failureMode;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_anthropic_tool_text_editor_20241022_run(
  args : @ffi.Js,
) -> @ffi.Js =
  #| (args) => import("@effect/ai-anthropic/AnthropicTool").then((m) => m.TextEditor_20241022(args))

///|
extern "js" fn ffi_opts_anthropic_tool_args_5(
  failure_mode : @ffi.Js,
) -> @ffi.Js =
  #| (failureMode) => {
  #|   const _o = {};
  #|   if (failureMode !== undefined) _o["failureMode"] = failureMode;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_anthropic_tool_text_editor_20250124_run(
  args : @ffi.Js,
) -> @ffi.Js =
  #| (args) => import("@effect/ai-anthropic/AnthropicTool").then((m) => m.TextEditor_20250124(args))

///|
extern "js" fn ffi_opts_anthropic_tool_args_6(
  failure_mode : @ffi.Js,
  max_characters : @ffi.Js,
) -> @ffi.Js =
  #| (failureMode, max_characters) => {
  #|   const _o = {};
  #|   if (failureMode !== undefined) _o["failureMode"] = failureMode;
  #|   if (max_characters !== undefined) _o["max_characters"] = max_characters;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_anthropic_tool_text_editor_20250429_run(
  args : @ffi.Js,
) -> @ffi.Js =
  #| (args) => import("@effect/ai-anthropic/AnthropicTool").then((m) => m.TextEditor_20250429(args))

///|
extern "js" fn ffi_opts_anthropic_tool_args_7(
  failure_mode : @ffi.Js,
  max_characters : @ffi.Js,
) -> @ffi.Js =
  #| (failureMode, max_characters) => {
  #|   const _o = {};
  #|   if (failureMode !== undefined) _o["failureMode"] = failureMode;
  #|   if (max_characters !== undefined) _o["max_characters"] = max_characters;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_anthropic_tool_text_editor_20250728_run(
  args : @ffi.Js,
) -> @ffi.Js =
  #| (args) => import("@effect/ai-anthropic/AnthropicTool").then((m) => m.TextEditor_20250728(args))

///|
extern "js" fn ffi_opts_anthropic_tool_args_8(
  max_uses : @ffi.Js,
  allowed_domains : @ffi.Js,
  blocked_domains : @ffi.Js,
) -> @ffi.Js =
  #| (maxUses, allowedDomains, blockedDomains) => {
  #|   const _o = {};
  #|   if (maxUses !== undefined) _o["maxUses"] = maxUses;
  #|   if (allowedDomains !== undefined) _o["allowedDomains"] = allowedDomains;
  #|   if (blockedDomains !== undefined) _o["blockedDomains"] = blockedDomains;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_anthropic_tool_web_search_20250305_run(
  args : @ffi.Js,
) -> @ffi.Js =
  #| (args) => import("@effect/ai-anthropic/AnthropicTool").then((m) => m.WebSearch_20250305(args))

///|
extern "js" fn ffi_opts_anthropic_tool_args_9(
  max_uses : @ffi.Js,
  allowed_domains : @ffi.Js,
  blocked_domains : @ffi.Js,
  max_content_tokens : @ffi.Js,
) -> @ffi.Js =
  #| (maxUses, allowedDomains, blockedDomains, maxContentTokens) => {
  #|   const _o = {};
  #|   if (maxUses !== undefined) _o["maxUses"] = maxUses;
  #|   if (allowedDomains !== undefined) _o["allowedDomains"] = allowedDomains;
  #|   if (blockedDomains !== undefined) _o["blockedDomains"] = blockedDomains;
  #|   if (maxContentTokens !== undefined) _o["maxContentTokens"] = maxContentTokens;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_anthropic_tool_web_fetch_20250910_run(
  args : @ffi.Js,
) -> @ffi.Js =
  #| (args) => import("@effect/ai-anthropic/AnthropicTool").then((m) => m.WebFetch_20250910(args))

///|
extern "js" fn ffi_svc_defer_loading_value_of(self_ : DeferLoading) -> @ffi.Js =
  #| (self_) => self_.valueOf()

///|
extern "js" fn ffi_anthropic_tool_tool_search_regex_20251119_run(
  args : @ffi.Js,
) -> @ffi.Js =
  #| (args) => import("@effect/ai-anthropic/AnthropicTool").then((m) => m.ToolSearchRegex_20251119(args))

///|
extern "js" fn ffi_anthropic_tool_tool_search_bm25_20251119_run(
  args : @ffi.Js,
) -> @ffi.Js =
  #| (args) => import("@effect/ai-anthropic/AnthropicTool").then((m) => m.ToolSearchBM25_20251119(args))

///|
extern "js" fn ffi_anthropic_workload_identity_make_run(
  options : @ffi.Js,
) -> @ffi.Js =
  #| (options) => import("@effect/ai-anthropic/AnthropicWorkloadIdentity").then((m) => m.make(options))

///|
extern "js" fn ffi_anthropic_workload_identity_layer_load(
  options : @ffi.Js,
) -> @ffi.Js =
  #| (options) => import("@effect/ai-anthropic/AnthropicWorkloadIdentity").then((m) => m.layer(options))

///|
extern "js" fn ffi_generated_make_run(
  http_client : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (httpClient, options) => import("@effect/ai-anthropic/Generated").then((m) => m.make(httpClient, options))

///|
extern "js" fn ffi_generated_anthropic_client_error_run(
  tag : @ffi.Js,
  cause : @ffi.Js,
  response : @ffi.Js,
) -> @ffi.Js =
  #| (tag, cause, response) => import("@effect/ai-anthropic/Generated").then((m) => m.AnthropicClientError(tag, cause, response))
