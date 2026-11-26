// Package-local FFI bindings for WS-2 hand-written Stream combinators.
// All signatures strictly adhere to MoonBit v0.10.20 --target js ABI rules.

///|
#module("effect/Stream")
extern "js" fn ffi_scomb_paginate(
  init : @ffi.Js,
  f : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "paginate"

///|
#module("effect/Stream")
extern "js" fn ffi_scomb_callback(
  f : (@ffi.Js) -> @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "callback"

///|
#module("effect/Stream")
extern "js" fn ffi_scomb_switch_map(
  stream : @ffi.Js,
  f : (@ffi.Js) -> @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "switchMap"

///|
#module("effect/Stream")
extern "js" fn ffi_scomb_flat_map_opts(
  stream : @ffi.Js,
  f : (@ffi.Js) -> @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "flatMap"

///|
#module("effect/Stream")
extern "js" fn ffi_scomb_map_effect_opts(
  stream : @ffi.Js,
  f : (@ffi.Js, @ffi.Js) -> @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "mapEffect"

///|
#module("effect/Stream")
extern "js" fn ffi_scomb_from_iterator_succeed(
  iterator : @ffi.Js,
  max_chunk_size : @ffi.Js,
) -> @ffi.Js = "fromIteratorSucceed"

///|
#module("effect/Stream")
extern "js" fn ffi_scomb_buffer(stream : @ffi.Js, options : @ffi.Js) -> @ffi.Js = "buffer"

///|
#module("effect/Stream")
extern "js" fn ffi_scomb_flatten(
  stream : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "flatten"

///|
#module("effect/Queue")
extern "js" fn ffi_scomb_queue_offer_unsafe(
  queue : @ffi.Js,
  value : @ffi.Js,
) -> Bool = "offerUnsafe"

///|
#module("effect/Queue")
extern "js" fn ffi_scomb_queue_fail(
  queue : @ffi.Js,
  error : @ffi.Js,
) -> @ffi.Js = "fail"

///|
#module("effect/Queue")
extern "js" fn ffi_scomb_queue_offer_all(
  queue : @ffi.Js,
  values : FixedArray[@ffi.Js],
) -> @ffi.Js = "offerAll"

///|
extern "js" fn ffi_scomb_js_array_empty(arr : @ffi.Js) -> Bool =
  #| (arr) => arr.length === 0

///|
extern "js" fn ffi_scomb_singleton(a : @ffi.Js) -> @ffi.Js =
  #| (a) => [a]

///|
extern "js" fn ffi_scomb_callback_opts(
  buffer_size : @ffi.Js,
  strategy : @ffi.Js,
) -> @ffi.Js =
  #| (bufferSize, strategy) => {
  #|   if (bufferSize === undefined && strategy === undefined) return undefined;
  #|   const o = {};
  #|   if (bufferSize !== undefined) o.bufferSize = bufferSize;
  #|   if (strategy !== undefined) o.strategy = strategy;
  #|   return o;
  #| }

///|
extern "js" fn ffi_scomb_conc_buf_opts(
  concurrency : @ffi.Js,
  buffer_size : @ffi.Js,
) -> @ffi.Js =
  #| (concurrency, bufferSize) => {
  #|   if (concurrency === undefined && bufferSize === undefined) return undefined;
  #|   const o = {};
  #|   if (concurrency !== undefined) o.concurrency = concurrency;
  #|   if (bufferSize !== undefined) o.bufferSize = bufferSize;
  #|   return o;
  #| }

///|
extern "js" fn ffi_scomb_map_effect_options(
  concurrency : @ffi.Js,
  unordered : @ffi.Js,
) -> @ffi.Js =
  #| (concurrency, unordered) => {
  #|   if (concurrency === undefined && unordered === undefined) return undefined;
  #|   const o = {};
  #|   if (concurrency !== undefined) o.concurrency = concurrency;
  #|   if (unordered !== undefined) o.unordered = unordered;
  #|   return o;
  #| }

///|
extern "js" fn ffi_scomb_buffer_opts(
  capacity : Int32,
  strategy : @ffi.Js,
) -> @ffi.Js =
  #| (capacity, strategy) => strategy === undefined ? ({ capacity }) : ({ capacity, strategy })

///|
extern "js" fn ffi_scomb_buffer_unbounded_opts() -> @ffi.Js =
  #| () => ({ capacity: "unbounded" })

///|
extern "js" fn ffi_scomb_make_js_iter(step : () -> @ffi.Js) -> @ffi.Js =
  #| (step) => ({
  #|   [Symbol.iterator]() { return this; },
  #|   next() { return step(); }
  #| })

///|
extern "js" fn ffi_scomb_iter_yield(value : @ffi.Js) -> @ffi.Js =
  #| (value) => ({ done: false, value })

///|
extern "js" fn ffi_scomb_iter_done() -> @ffi.Js =
  #| () => ({ done: true, value: undefined })
