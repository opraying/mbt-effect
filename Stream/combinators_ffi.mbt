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

///|
#module("effect/Stream")
extern "js" fn ffi_curated_stream_interleave(
  self_ : @ffi.Js,
  that : @ffi.Js,
) -> @ffi.Js = "interleave"

///|
#module("effect/Stream")
extern "js" fn ffi_curated_stream_or_else_if_empty(
  self_ : @ffi.Js,
  or_else : () -> @ffi.Js,
) -> @ffi.Js = "orElseIfEmpty"

///|
#module("effect/Stream")
extern "js" fn ffi_curated_stream_zip_with_prev_next(
  self_ : @ffi.Js,
) -> @ffi.Js = "zipWithPreviousAndNext"

///|
extern "js" fn ffi_curated_stream_const(name : String) -> @ffi.Js =
  #| (name) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   return req("effect/Stream")[name];
  #| }

///|
#module("effect/Stream")
extern "js" fn ffi_curated_stream_ignore(s : @ffi.Js) -> @ffi.Js = "ignore"

///|
#module("effect/Stream")
extern "js" fn ffi_curated_stream_ignore_cause(s : @ffi.Js) -> @ffi.Js = "ignoreCause"

///|
extern "js" fn ffi_curated_stream_from_arrays(
  chunks : FixedArray[@ffi.Js],
) -> @ffi.Js =
  #| (chunks) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   return req("effect/Stream").fromArrays(...chunks);
  #| }

///|
extern "js" fn ffi_curated_stream_race_all(
  streams : FixedArray[@ffi.Js],
) -> @ffi.Js =
  #| (streams) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   return req("effect/Stream").raceAll(...streams);
  #| }

///|
extern "js" fn ffi_curated_stream_zip_latest_all(
  streams : FixedArray[@ffi.Js],
) -> @ffi.Js =
  #| (streams) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   return req("effect/Stream").zipLatestAll(...streams);
  #| }

///|
extern "js" fn ffi_curated_channel_const(name : String) -> @ffi.Js =
  #| (name) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   return req("effect/Channel")[name];
  #| }

///|
extern "js" fn ffi_curated_sink_const(name : String) -> @ffi.Js =
  #| (name) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   return req("effect/Sink")[name];
  #| }

///|
extern "js" fn ffi_curated_channel_unary(
  name : String,
  ch : @ffi.Js,
) -> @ffi.Js =
  #| (name, ch) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   return req("effect/Channel")[name](ch);
  #| }

///|
extern "js" fn ffi_curated_channel_cb(
  name : String,
  ch : @ffi.Js,
  f : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js =
  #| (name, ch, f) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   return req("effect/Channel")[name](ch, f);
  #| }

///|
extern "js" fn ffi_curated_stream_channel(s : @ffi.Js) -> @ffi.Js =
  #| (s) => s.channel

///|
extern "js" fn ffi_curated_stream_flatten_effect(s : @ffi.Js) -> @ffi.Js =
  #| (s) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   return req("effect/Stream").flattenEffect(s);
  #| }

///|
#module("effect/Channel")
extern "js" fn ffi_channel_embed_input(
  self_ : Channel,
  input : (Pull) -> @ffi.Js,
) -> Channel = "embedInput"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_filter_array_effect(
  self_ : Channel,
  predicate : (@ffi.Js, @ffi.Js) -> @ffi.Js,
) -> Channel = "filterArrayEffect"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_filter_effect(
  self_ : Channel,
  predicate : (@ffi.Js) -> @ffi.Js,
) -> Channel = "filterEffect"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_from_transform(
  transform : (Pull, @ffi.Js) -> @ffi.Js,
) -> Channel = "fromTransform"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_has_upstream_failure(cause : @ffi.Js) -> Bool = "hasUpstreamFailure"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_map_input(
  self_ : Channel,
  f : (@ffi.Js) -> @ffi.Js,
) -> Channel = "mapInput"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_map_input_error(
  self_ : Channel,
  f : (@ffi.Js) -> @ffi.Js,
) -> Channel = "mapInputError"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_pull_into_writable_stream(options : @ffi.Js) -> Pull = "pullIntoWritableStream"

///|
extern "js" fn ffi_pull_into_ws_opts(
  writable : WritableStream,
  pull : Pull,
  on_error : (@ffi.Js) -> @ffi.Js,
  close_on_done : @ffi.Js,
  on_abort : @ffi.Js,
) -> @ffi.Js =
  #| (writable, pull, onError, closeOnDone, onAbort) => {
  #|   const o = { writable, pull, onError };
  #|   if (closeOnDone !== undefined) o.closeOnDone = closeOnDone;
  #|   if (onAbort !== undefined) o.onAbort = onAbort;
  #|   return o;
  #| }

///|
#module("effect/Channel")
extern "js" fn ffi_channel_restore_upstream_failure(
  effect : @ffi.Js,
) -> @ffi.Js = "restoreUpstreamFailure"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_scan_effect(
  self_ : Channel,
  initial : @ffi.Js,
  f : (@ffi.Js, @ffi.Js) -> @ffi.Js,
) -> Channel = "scanEffect"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_tap_cause(
  self_ : Channel,
  f : (@ffi.Js) -> @ffi.Js,
) -> Channel = "tapCause"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_transform_pull(
  self_ : Channel,
  f : (Pull, @ffi.Js) -> @ffi.Js,
) -> Channel = "transformPull"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_unwrap_upstream_failure(cause : @ffi.Js) -> @ffi.Js = "unwrapUpstreamFailure"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_upstream_failure_to_defect(pull : Pull) -> Pull = "upstreamFailureToDefect"

///|
extern "js" fn ffi_sink_transform(
  sink : @ffi.Js,
  upstream : Pull,
  scope : @ffi.Js,
) -> @ffi.Js =
  #| (sink, upstream, scope) => sink.transform(upstream, scope)

///|
#module("effect/Stream")
extern "js" fn ffi_stream_catch_cause_filter(
  self_ : @ffi.Js,
  filter : (@ffi.Js) -> @ffi.Js,
  f : (@ffi.Js, @ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "catchCauseFilter"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_catch_filter(
  self_ : @ffi.Js,
  filter : (@ffi.Js) -> @ffi.Js,
  f : (@ffi.Js) -> @ffi.Js,
  or_else : @ffi.Js,
) -> @ffi.Js = "catchFilter"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_catch_if(
  self_ : @ffi.Js,
  refinement : (@ffi.Js) -> Bool,
  f : (@ffi.Js) -> @ffi.Js,
  or_else : @ffi.Js,
) -> @ffi.Js = "catchIf"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_partition_effect(
  self_ : @ffi.Js,
  filter : (@ffi.Js) -> @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "partitionEffect"

///|
extern "js" fn ffi_stream_partition_opts(
  capacity : @ffi.Js,
  concurrency : @ffi.Js,
) -> @ffi.Js =
  #| (capacity, concurrency) => {
  #|   if (capacity === undefined && concurrency === undefined) return undefined;
  #|   const o = {};
  #|   if (capacity !== undefined) o.capacity = capacity;
  #|   if (concurrency !== undefined) o.concurrency = concurrency;
  #|   return o;
  #| }

///|
#module("effect/Stream")
extern "js" fn ffi_stream_tap_error_tag(
  self_ : @ffi.Js,
  tag : String,
  f : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "tapErrorTag"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_transform_pull(
  self_ : @ffi.Js,
  f : (Pull, @ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "transformPull"

///|
#module("effect/Take")
extern "js" fn ffi_take_to_pull(take : Take) -> Pull = "toPull"

///|
#module("effect/Result")
extern "js" fn ffi_scomb_result_succeed(value : @ffi.Js) -> @ffi.Js = "succeed"

///|
#module("effect/Result")
extern "js" fn ffi_scomb_result_fail(err : @ffi.Js) -> @ffi.Js = "fail"

///|
extern "js" fn ffi_make_writable_stream(
  write : (@ffi.Js) -> Unit,
) -> WritableStream =
  #| (write) => new WritableStream({ write(chunk) { write(chunk); } })

///|
extern "js" fn ffi_take_of_array(arr : FixedArray[@ffi.Js]) -> Take =
  #| (arr) => arr

///|
extern "js" fn ffi_take_end() -> Take =
  #| () => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   return req("effect/Exit").void;
  #| }

///|
extern "js" fn ffi_end_value(end : End) -> @ffi.Js =
  #| (end) => end[0]

///|
extern "js" fn ffi_tagged_error_make(tag : String, message : String) -> @ffi.Js =
  #| (tag, message) => ({ _tag: tag, message })
