// Generated FFI declarations by scripts/gen-effect.mjs for Mcp. Do not edit.

///|
#module("effect/ai/McpClient")
extern "js" fn ffi_client_is_mcp_client(value : @ffi.Js) -> Bool = "isMcpClient"

///|
#module("effect/ai/McpClient")
extern "js" fn ffi_client_make(options : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/ai/McpClient")
extern "js" fn ffi_client_toolkit(
  client : McpClient,
  prefix : @ffi.Js,
) -> @ffi.Js = "toolkit"

///|
extern "js" fn ffi_svc_transport_request(
  self_ : Transport,
  message : @ffi.Js,
  tool : @ffi.Js,
) -> @ffi.Js =
  #| (self_, message, tool) => self_.request(message, tool)

///|
extern "js" fn ffi_svc_transport_notify(
  self_ : Transport,
  message : JsonRpcNotification,
) -> @ffi.Js =
  #| (self_, message) => self_.notify(message)

///|
extern "js" fn ffi_svc_transport_is_callable(
  self_ : Transport,
  tool : Tool,
) -> @ffi.Js =
  #| (self_, tool) => self_.isCallable(tool)

///|
#module("effect/ai/McpClient")
extern "js" fn ffi_client_stdio(options : @ffi.Js) -> @ffi.Js = "stdio"

///|
#module("effect/ai/McpClient")
extern "js" fn ffi_client_layer_stdio(options : @ffi.Js) -> @ffi.Js = "layerStdio"

///|
#module("effect/ai/McpClient")
extern "js" fn ffi_client_http(options : @ffi.Js) -> @ffi.Js = "http"

///|
#module("effect/ai/McpClient")
extern "js" fn ffi_client_layer_http(options : @ffi.Js) -> @ffi.Js = "layerHttp"

///|
extern "js" fn ffi_opts_mcp_server_options(global : @ffi.Js) -> @ffi.Js =
  #| (global) => {
  #|   const _o = {};
  #|   if (global !== undefined) _o["global"] = global;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/ai/McpServer")
extern "js" fn ffi_server_middleware(
  middleware : @ffi.Js,
  options : @ffi.Js,
) -> Made = "middleware"

///|
extern "js" fn ffi_opts_mcp_server_options_2(global : @ffi.Js) -> @ffi.Js =
  #| (global) => {
  #|   const _o = {};
  #|   if (global !== undefined) _o["global"] = global;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/ai/McpServer")
extern "js" fn ffi_server_visibility(
  check : @ffi.Js,
  options : @ffi.Js,
) -> Made = "visibility"

///|
#module("effect/ai/McpServer")
extern "js" fn ffi_server_run(options : @ffi.Js) -> @ffi.Js = "run"

///|
#module("effect/ai/McpServer")
extern "js" fn ffi_server_layer(options : @ffi.Js) -> @ffi.Js = "layer"

///|
#module("effect/ai/McpServer")
extern "js" fn ffi_server_layer_stdio(options : @ffi.Js) -> @ffi.Js = "layerStdio"

///|
#module("effect/ai/McpServer")
extern "js" fn ffi_server_layer_http(options : @ffi.Js) -> @ffi.Js = "layerHttp"

///|
#module("effect/ai/McpServer")
extern "js" fn ffi_server_layer_http_request_scoped(
  options : @ffi.Js,
) -> @ffi.Js = "layerHttpRequestScoped"

///|
#module("effect/ai/McpServer")
extern "js" fn ffi_server_register_toolkit(
  toolkit : Toolkit,
  options : ToolkitOptions,
) -> @ffi.Js = "registerToolkit"

///|
#module("effect/ai/McpServer")
extern "js" fn ffi_server_register_resource(options : @ffi.Js) -> @ffi.Js = "registerResource"

///|
#module("effect/ai/McpServer")
extern "js" fn ffi_server_register_skill(options : SkillOptions) -> @ffi.Js = "registerSkill"

///|
#module("effect/ai/McpServer")
extern "js" fn ffi_server_skill(options : SkillOptions) -> @ffi.Js = "skill"

///|
#module("effect/ai/McpServer")
extern "js" fn ffi_server_register_prompt(options : @ffi.Js) -> @ffi.Js = "registerPrompt"

///|
#module("effect/ai/McpServer")
extern "js" fn ffi_server_prompt(options : @ffi.Js) -> @ffi.Js = "prompt"

///|
#module("effect/ai/McpServer")
extern "js" fn ffi_server_elicit(options : McpServerOptions) -> @ffi.Js = "elicit"

///|
#module("effect/ai/McpServer")
extern "js" fn ffi_server_decode_name_header(value : String) -> @ffi.Js = "decodeNameHeader"

///|
#module("effect/ai/McpTest")
extern "js" fn ffi_test_make_client(
  registrations : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "makeClient"
