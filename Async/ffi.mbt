///|
#module("effect/Effect")
extern "js" fn ffi_callback(
  register : ((@ffi.Js) -> Unit, @js_async.AbortSignal) -> Unit,
) -> @ffi.Js = "callback"

///|
#module("effect/Effect")
extern "js" fn ffi_run_promise_exit(
  eff : @ffi.Js,
  options : @ffi.Js,
) -> @js_async.Promise[@ffi.Js] = "runPromiseExit"

///|
extern "js" fn ffi_signal_options(signal : @js_async.AbortSignal) -> @ffi.Js =
  #| (signal) => ({ signal })

///|
extern "js" fn ffi_signal_aborted(signal : @js_async.AbortSignal) -> Bool =
  #| (signal) => Boolean(signal && signal.aborted)

///|
extern "js" fn ffi_runtime_run_promise_exit(
  runtime : @ffi.Js,
  eff : @ffi.Js,
  options : @ffi.Js,
) -> @js_async.Promise[@ffi.Js] =
  #| (runtime, effect, options) => runtime.runPromiseExit(effect, options)
