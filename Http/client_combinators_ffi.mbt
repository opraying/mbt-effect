// Package-local FFI bindings for WS-2 hand-written HttpClient combinators.
// All signatures strictly adhere to MoonBit v0.10.20 --target js ABI rules.

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_hc_retry_transient(
  client : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "retryTransient"

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_hc_filter_status(
  client : @ffi.Js,
  pred : (@ffi.Js) -> Bool,
) -> @ffi.Js = "filterStatus"

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_hc_tap_request(
  client : @ffi.Js,
  f : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "tapRequest"

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_hc_map_request_effect(
  client : @ffi.Js,
  f : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "mapRequestEffect"

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_hc_filter_or_else(
  client : @ffi.Js,
  pred : (@ffi.Js) -> Bool,
  or_else : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "filterOrElse"

///|
extern "js" fn ffi_hc_retry_transient_opts(
  schedule : @ffi.Js,
  times : @ffi.Js,
  retry_on : @ffi.Js,
  while_ : @ffi.Js,
) -> @ffi.Js =
  #| (schedule, times, retryOn, while_) => {
  #|   const o = {};
  #|   if (schedule !== undefined) o.schedule = schedule;
  #|   if (times !== undefined) o.times = times;
  #|   if (retryOn !== undefined) o.retryOn = retryOn;
  #|   if (while_ !== undefined) o.while = while_;
  #|   return o;
  #| }
