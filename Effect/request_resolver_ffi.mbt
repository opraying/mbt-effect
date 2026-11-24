// Package-local FFI bindings for typed Request / RequestResolver batching (Phase 10 WS-2 #21).
// All signatures strictly adhere to MoonBit v0.10.20 --target js ABI rules.

///|
#module("effect/Effect")
extern "js" fn ffi_rr_request(req : @ffi.Js, resolver : @ffi.Js) -> @ffi.Js = "request"

///|
#module("effect/Request")
extern "js" fn ffi_rr_tagged_ctor(tag : String) -> (@ffi.Js) -> @ffi.Js = "tagged"

///|
extern "js" fn ffi_rr_make_request(
  ctor : (@ffi.Js) -> @ffi.Js,
  key : @ffi.Js,
  payload : @ffi.Js,
) -> @ffi.Js =
  #| (ctor, key, payload) => {
  #|   const req = key === undefined ? ctor({ payload }) : ctor({ key });
  #|   Object.defineProperty(req, "__mbt_payload", { value: payload, enumerable: false });
  #|   return req;
  #| }

///|
extern "js" fn ffi_rr_entry_payload(entry : @ffi.Js) -> @ffi.Js =
  #| (entry) => entry.request.__mbt_payload

///|
extern "js" fn ffi_rr_entry_complete_unsafe(
  entry : @ffi.Js,
  exit : @ffi.Js,
) -> Unit =
  #| (entry, exit) => { entry.completeUnsafe(exit); }

///|
#module("effect/Exit")
extern "js" fn ffi_rr_exit_succeed(value : @ffi.Js) -> @ffi.Js = "succeed"

///|
#module("effect/Exit")
extern "js" fn ffi_rr_exit_fail(error : @ffi.Js) -> @ffi.Js = "fail"

///|
#module("effect/Exit")
extern "js" fn ffi_rr_exit_fail_cause(cause : @ffi.Js) -> @ffi.Js = "failCause"

///|
#module("effect/RequestResolver")
extern "js" fn ffi_rr_make(
  run_all : (FixedArray[@ffi.Js]) -> @ffi.Js,
) -> @ffi.Js = "make"

///|
#module("effect/RequestResolver")
extern "js" fn ffi_rr_from_function(f : (@ffi.Js) -> @ffi.Js) -> @ffi.Js = "fromFunction"

///|
#module("effect/RequestResolver")
extern "js" fn ffi_rr_from_function_batched(
  f : (FixedArray[@ffi.Js]) -> FixedArray[@ffi.Js],
) -> @ffi.Js = "fromFunctionBatched"

///|
#module("effect/RequestResolver")
extern "js" fn ffi_rr_from_effect(f : (@ffi.Js) -> @ffi.Js) -> @ffi.Js = "fromEffect"

///|
#module("effect/RequestResolver")
extern "js" fn ffi_rr_set_delay(
  resolver : @ffi.Js,
  duration : @ffi.Js,
) -> @ffi.Js = "setDelay"

///|
#module("effect/RequestResolver")
extern "js" fn ffi_rr_batch_n(resolver : @ffi.Js, n : Int32) -> @ffi.Js = "batchN"

///|
#module("effect/RequestResolver")
extern "js" fn ffi_rr_with_span(resolver : @ffi.Js, name : String) -> @ffi.Js = "withSpan"

///|
#module("effect/RequestResolver")
extern "js" fn ffi_rr_with_cache(
  resolver : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "withCache"

///|
extern "js" fn ffi_rr_cache_opts(
  capacity : Int32,
  strategy : @ffi.Js,
) -> @ffi.Js =
  #| (capacity, strategy) => strategy === undefined ? ({ capacity }) : ({ capacity, strategy })
