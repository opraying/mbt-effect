///|
#module("effect/devtools/DevTools")
extern "js" fn ffi_devtools_layer_ws(url : String?) -> @ffi.Js = "layerWebSocket"

///|
extern "js" fn ffi_import_devtools_layer_socket() -> @ffi.Js =
  #| () => import("effect/devtools/DevTools").then((m) => m.layerSocket)
