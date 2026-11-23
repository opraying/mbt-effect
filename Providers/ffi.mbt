// ---- Redacted & Stdio -----------------------------------------------------------

///|
#module("effect/Redacted")
extern "js" fn ffi_redacted_make(value : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/Redacted")
extern "js" fn ffi_redacted_value(redacted : @ffi.Js) -> @ffi.Js = "value"

///|
#module("effect/Stdio")
extern "js" fn ffi_stdio_layer_test(impl_ : @ffi.Js) -> @ffi.Js = "layerTest"

///|
extern "js" fn ffi_stdio_test_opts(
  args : FixedArray[String],
  succeed : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js =
  #| (args, succeed) => ({ args: succeed(args) })
