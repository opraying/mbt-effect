///|
#module("effect/Stream")
extern "js" fn ffi_stream_succeed(value : @ffi.Js) -> @ffi.Js = "succeed"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_sync(f : () -> @ffi.Js) -> @ffi.Js = "sync"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_range(min : Int32, max : Int32) -> @ffi.Js = "range"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_iterate(
  init : @ffi.Js,
  next : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "iterate"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_from_effect_repeat(eff : @ffi.Js) -> @ffi.Js = "fromEffectRepeat"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_tick(interval : @ffi.Js) -> @ffi.Js = "tick"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_drop(stream : @ffi.Js, n : Int32) -> @ffi.Js = "drop"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_take_while(
  stream : @ffi.Js,
  pred : (@ffi.Js) -> Bool,
) -> @ffi.Js = "takeWhile"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_drop_while(
  stream : @ffi.Js,
  pred : (@ffi.Js) -> Bool,
) -> @ffi.Js = "dropWhile"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_filter_map(
  stream : @ffi.Js,
  filter : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "filterMap"

///|
#module("effect/Result")
extern "js" fn ffi_filter_succeed(value : @ffi.Js) -> @ffi.Js = "succeed"

///|
#module("effect/Result")
extern "js" fn ffi_filter_fail(err : @ffi.Js) -> @ffi.Js = "fail"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_scan(
  stream : @ffi.Js,
  init : () -> @ffi.Js,
  f : (@ffi.Js, @ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "scan"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_zip(left : @ffi.Js, right : @ffi.Js) -> @ffi.Js = "zip"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_zip_with(
  left : @ffi.Js,
  right : @ffi.Js,
  f : (@ffi.Js, @ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "zipWith"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_prepend(
  stream : @ffi.Js,
  prefix : FixedArray[@ffi.Js],
) -> @ffi.Js = "prepend"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_intersperse(
  stream : @ffi.Js,
  separator : @ffi.Js,
) -> @ffi.Js = "intersperse"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_grouped_within(
  stream : @ffi.Js,
  max_size : Int32,
  window : @ffi.Js,
) -> @ffi.Js = "groupedWithin"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_catch(
  stream : @ffi.Js,
  handler : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "catch"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_or_else_succeed(
  stream : @ffi.Js,
  f : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "orElseSucceed"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_tap_error(
  stream : @ffi.Js,
  f : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "tapError"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_chunks(stream : @ffi.Js) -> @ffi.Js = "chunks"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_split_lines(stream : @ffi.Js) -> @ffi.Js = "splitLines"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_mk_string(stream : @ffi.Js) -> @ffi.Js = "mkString"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_decode_text(stream : @ffi.Js) -> @ffi.Js = "decodeText"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_encode_text(stream : @ffi.Js) -> @ffi.Js = "encodeText"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_run_head(stream : @ffi.Js) -> @ffi.Js = "runHead"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_run_last(stream : @ffi.Js) -> @ffi.Js = "runLast"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_run_count(stream : @ffi.Js) -> @ffi.Js = "runCount"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_run_sum(stream : @ffi.Js) -> @ffi.Js = "runSum"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_run_into_queue(
  stream : @ffi.Js,
  queue : @ffi.Js,
) -> @ffi.Js = "runIntoQueue"

///|
extern "js" fn ffi_to_int32(n : @ffi.Js) -> Int32 =
  #| (n) => n | 0

///|
#module("effect/Sink")
extern "js" fn ffi_sink_succeed(value : @ffi.Js) -> @ffi.Js = "succeed"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_fail(err : @ffi.Js) -> @ffi.Js = "fail"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_reduce_while_effect(
  init : () -> @ffi.Js,
  cont : (@ffi.Js) -> Bool,
  step : (@ffi.Js, @ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "reduceWhileEffect"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_some(pred : (@ffi.Js) -> Bool) -> @ffi.Js = "some"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_every(pred : (@ffi.Js) -> Bool) -> @ffi.Js = "every"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_find(pred : (@ffi.Js) -> Bool) -> @ffi.Js = "find"

///|
#module("effect/Sink")
extern "js" fn ffi_curated_sink_take_while(pred : (@ffi.Js) -> Bool) -> @ffi.Js = "takeWhile"
