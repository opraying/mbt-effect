// Generated FFI declarations by scripts/gen-effect.mjs for DevTools. Do not edit.

///|
#module("effect/devtools/DevTools")
extern "js" fn ffi_layer(url : @ffi.Js) -> @ffi.Js = "layer"

///|
extern "js" fn ffi_svc_dev_tools_client_send_unsafe(
  self_ : DevToolsClient,
  arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, _) => self_.sendUnsafe(_)

///|
extern "js" fn ffi_client_layer() -> @ffi.Js =
  #| () => import("effect/devtools/DevToolsClient").then((m) => m.layer)

///|
extern "js" fn ffi_client_layer_tracer() -> @ffi.Js =
  #| () => import("effect/devtools/DevToolsClient").then((m) => m.layerTracer)

///|
#module("effect/devtools/DevToolsServer")
extern "js" fn ffi_server_run(handle : DevToolsServerHandle) -> @ffi.Js = "run"
