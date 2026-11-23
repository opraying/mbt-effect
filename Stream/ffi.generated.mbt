// Generated FFI declarations by scripts/gen-effect.mjs for Stream. Do not edit.

///|
#module("effect/Channel")
extern "js" fn ffi_channel_is_channel(u : @ffi.Js) -> @ffi.Js = "isChannel"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_from_transform(transform : @ffi.Js) -> @ffi.Js = "fromTransform"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_transform_pull(
  self_ : @ffi.Js,
  f : @ffi.Js,
) -> @ffi.Js = "transformPull"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_from_pull(effect : @ffi.Js) -> @ffi.Js = "fromPull"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_from_transform_bracket(f : @ffi.Js) -> @ffi.Js = "fromTransformBracket"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_to_transform(channel : @ffi.Js) -> @ffi.Js = "toTransform"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_callback(f : @ffi.Js, options : @ffi.Js) -> @ffi.Js = "callback"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_callback_array(
  f : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "callbackArray"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_suspend(evaluate : @ffi.Js) -> @ffi.Js = "suspend"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_acquire_use_release(
  acquire : @ffi.Js,
  use_ : @ffi.Js,
  release : @ffi.Js,
) -> @ffi.Js = "acquireUseRelease"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_acquire_release(
  self_ : @ffi.Js,
  release : @ffi.Js,
) -> @ffi.Js = "acquireRelease"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_from_iterator(iterator : @ffi.Js) -> @ffi.Js = "fromIterator"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_from_array(array : @ffi.Js) -> @ffi.Js = "fromArray"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_from_chunk(chunk : @ffi.Js) -> @ffi.Js = "fromChunk"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_from_iterator_array(
  iterator : @ffi.Js,
  chunk_size : @ffi.Js,
) -> @ffi.Js = "fromIteratorArray"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_from_iterable(iterable : @ffi.Js) -> @ffi.Js = "fromIterable"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_from_iterable_array(
  iterable : @ffi.Js,
  chunk_size : @ffi.Js,
) -> @ffi.Js = "fromIterableArray"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_succeed(value : @ffi.Js) -> @ffi.Js = "succeed"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_end(value : @ffi.Js) -> @ffi.Js = "end"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_end_sync(evaluate : @ffi.Js) -> @ffi.Js = "endSync"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_sync(evaluate : @ffi.Js) -> @ffi.Js = "sync"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_fail(error : @ffi.Js) -> @ffi.Js = "fail"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_fail_sync(evaluate : @ffi.Js) -> @ffi.Js = "failSync"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_fail_cause(cause : @ffi.Js) -> @ffi.Js = "failCause"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_fail_cause_sync(evaluate : @ffi.Js) -> @ffi.Js = "failCauseSync"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_die(defect : @ffi.Js) -> @ffi.Js = "die"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_from_effect(effect : @ffi.Js) -> @ffi.Js = "fromEffect"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_from_effect_done(effect : @ffi.Js) -> @ffi.Js = "fromEffectDone"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_from_effect_drain(effect : @ffi.Js) -> @ffi.Js = "fromEffectDrain"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_from_effect_take(effect : @ffi.Js) -> @ffi.Js = "fromEffectTake"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_from_queue(queue : @ffi.Js) -> @ffi.Js = "fromQueue"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_from_queue_array(queue : @ffi.Js) -> @ffi.Js = "fromQueueArray"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_identity() -> @ffi.Js = "identity"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_from_subscription(subscription : @ffi.Js) -> @ffi.Js = "fromSubscription"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_from_subscription_array(
  subscription : @ffi.Js,
) -> @ffi.Js = "fromSubscriptionArray"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_from_pub_sub(pubsub : @ffi.Js) -> @ffi.Js = "fromPubSub"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_from_pub_sub_array(pubsub : @ffi.Js) -> @ffi.Js = "fromPubSubArray"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_from_pub_sub_take(pubsub : @ffi.Js) -> @ffi.Js = "fromPubSubTake"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_from_schedule(schedule : @ffi.Js) -> @ffi.Js = "fromSchedule"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_from_readable_stream(options : @ffi.Js) -> @ffi.Js = "fromReadableStream"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_from_writable_stream(options : @ffi.Js) -> @ffi.Js = "fromWritableStream"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_from_transform_stream(options : @ffi.Js) -> @ffi.Js = "fromTransformStream"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_from_async_iterable(
  iterable : @ffi.Js,
  on_error : @ffi.Js,
) -> @ffi.Js = "fromAsyncIterable"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_from_async_iterable_array(
  iterable : @ffi.Js,
  on_error : @ffi.Js,
) -> @ffi.Js = "fromAsyncIterableArray"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_map(self_ : @ffi.Js, f : @ffi.Js) -> @ffi.Js = "map"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_map_done(self_ : @ffi.Js, f : @ffi.Js) -> @ffi.Js = "mapDone"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_map_done_effect(
  self_ : @ffi.Js,
  f : @ffi.Js,
) -> @ffi.Js = "mapDoneEffect"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_map_effect(
  self_ : @ffi.Js,
  f : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "mapEffect"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_map_input(self_ : @ffi.Js, f : @ffi.Js) -> @ffi.Js = "mapInput"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_map_input_error(
  self_ : @ffi.Js,
  f : @ffi.Js,
) -> @ffi.Js = "mapInputError"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_tap(
  self_ : @ffi.Js,
  f : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "tap"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_flat_map(
  self_ : @ffi.Js,
  f : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "flatMap"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_concat_with(self_ : @ffi.Js, f : @ffi.Js) -> @ffi.Js = "concatWith"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_concat(self_ : @ffi.Js, that : @ffi.Js) -> @ffi.Js = "concat"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_combine(
  self_ : @ffi.Js,
  that : @ffi.Js,
  s : @ffi.Js,
  f : @ffi.Js,
) -> @ffi.Js = "combine"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_or_else_if_empty(
  self_ : @ffi.Js,
  f : @ffi.Js,
) -> @ffi.Js = "orElseIfEmpty"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_flatten(channels : @ffi.Js) -> @ffi.Js = "flatten"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_flatten_array(self_ : @ffi.Js) -> @ffi.Js = "flattenArray"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_flatten_take(self_ : @ffi.Js) -> @ffi.Js = "flattenTake"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_drain(self_ : @ffi.Js) -> @ffi.Js = "drain"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_repeat(
  self_ : @ffi.Js,
  schedule : @ffi.Js,
) -> @ffi.Js = "repeat"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_forever(self_ : @ffi.Js) -> @ffi.Js = "forever"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_schedule(
  self_ : @ffi.Js,
  schedule : @ffi.Js,
) -> @ffi.Js = "schedule"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_filter(
  self_ : @ffi.Js,
  refinement : @ffi.Js,
) -> @ffi.Js = "filter"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_filter_map(
  self_ : @ffi.Js,
  filter : @ffi.Js,
) -> @ffi.Js = "filterMap"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_filter_effect(
  self_ : @ffi.Js,
  predicate : @ffi.Js,
) -> @ffi.Js = "filterEffect"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_filter_map_effect(
  self_ : @ffi.Js,
  filter : @ffi.Js,
) -> @ffi.Js = "filterMapEffect"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_filter_array(
  self_ : @ffi.Js,
  refinement : @ffi.Js,
) -> @ffi.Js = "filterArray"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_filter_map_array(
  self_ : @ffi.Js,
  filter : @ffi.Js,
) -> @ffi.Js = "filterMapArray"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_filter_array_effect(
  self_ : @ffi.Js,
  predicate : @ffi.Js,
) -> @ffi.Js = "filterArrayEffect"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_filter_map_array_effect(
  self_ : @ffi.Js,
  filter : @ffi.Js,
) -> @ffi.Js = "filterMapArrayEffect"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_map_accum(
  self_ : @ffi.Js,
  initial : @ffi.Js,
  f : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "mapAccum"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_scan(
  self_ : @ffi.Js,
  initial : @ffi.Js,
  f : @ffi.Js,
) -> @ffi.Js = "scan"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_scan_effect(
  self_ : @ffi.Js,
  initial : @ffi.Js,
  f : @ffi.Js,
) -> @ffi.Js = "scanEffect"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_catch_cause(self_ : @ffi.Js, f : @ffi.Js) -> @ffi.Js = "catchCause"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_catch_defect(
  self_ : @ffi.Js,
  f : @ffi.Js,
) -> @ffi.Js = "catchDefect"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_tap_cause(self_ : @ffi.Js, f : @ffi.Js) -> @ffi.Js = "tapCause"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_catch_cause_if(
  self_ : @ffi.Js,
  predicate : @ffi.Js,
  f : @ffi.Js,
) -> @ffi.Js = "catchCauseIf"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_catch_cause_filter(
  self_ : @ffi.Js,
  filter : @ffi.Js,
  f : @ffi.Js,
) -> @ffi.Js = "catchCauseFilter"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_tap_error(self_ : @ffi.Js, f : @ffi.Js) -> @ffi.Js = "tapError"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_catch_if(
  self_ : @ffi.Js,
  refinement : @ffi.Js,
  f : @ffi.Js,
  or_else : @ffi.Js,
) -> @ffi.Js = "catchIf"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_catch_filter(
  self_ : @ffi.Js,
  filter : @ffi.Js,
  f : @ffi.Js,
  or_else : @ffi.Js,
) -> @ffi.Js = "catchFilter"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_catch_tag(
  self_ : @ffi.Js,
  k : @ffi.Js,
  f : @ffi.Js,
  or_else : @ffi.Js,
) -> @ffi.Js = "catchTag"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_catch_reason(
  self_ : @ffi.Js,
  error_tag : @ffi.Js,
  reason_tag : @ffi.Js,
  f : @ffi.Js,
  or_else : @ffi.Js,
) -> @ffi.Js = "catchReason"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_catch_reasons(
  self_ : @ffi.Js,
  error_tag : @ffi.Js,
  cases : @ffi.Js,
  or_else : @ffi.Js,
) -> @ffi.Js = "catchReasons"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_unwrap_reason(
  self_ : @ffi.Js,
  error_tag : @ffi.Js,
) -> @ffi.Js = "unwrapReason"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_map_error(self_ : @ffi.Js, f : @ffi.Js) -> @ffi.Js = "mapError"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_or_die(self_ : @ffi.Js) -> @ffi.Js = "orDie"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_ignore_(
  self_or_options : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "ignore"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_ignore_cause(
  self_or_options : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "ignoreCause"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_retry(
  self_ : @ffi.Js,
  schedule : @ffi.Js,
) -> @ffi.Js = "retry"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_switch_map(
  self_ : @ffi.Js,
  f : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "switchMap"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_merge_all(
  channels : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "mergeAll"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_merge(
  left : @ffi.Js,
  right : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "merge"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_merge_effect(
  self_ : @ffi.Js,
  effect : @ffi.Js,
) -> @ffi.Js = "mergeEffect"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_split_lines() -> @ffi.Js = "splitLines"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_decode_text(
  encoding : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "decodeText"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_encode_text() -> @ffi.Js = "encodeText"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_pipe_to(self_ : @ffi.Js, that : @ffi.Js) -> @ffi.Js = "pipeTo"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_pipe_to_or_fail(
  self_ : @ffi.Js,
  that : @ffi.Js,
) -> @ffi.Js = "pipeToOrFail"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_unwrap(channel : @ffi.Js) -> @ffi.Js = "unwrap"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_scoped(self_ : @ffi.Js) -> @ffi.Js = "scoped"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_embed_input(
  self_ : @ffi.Js,
  input : @ffi.Js,
) -> @ffi.Js = "embedInput"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_buffer(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "buffer"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_buffer_array(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "bufferArray"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_interrupt_when(
  self_ : @ffi.Js,
  effect : @ffi.Js,
) -> @ffi.Js = "interruptWhen"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_halt_when(
  self_ : @ffi.Js,
  effect : @ffi.Js,
) -> @ffi.Js = "haltWhen"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_on_error(
  self_ : @ffi.Js,
  finalizer : @ffi.Js,
) -> @ffi.Js = "onError"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_on_exit(
  self_ : @ffi.Js,
  finalizer : @ffi.Js,
) -> @ffi.Js = "onExit"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_on_start(
  self_ : @ffi.Js,
  on_start : @ffi.Js,
) -> @ffi.Js = "onStart"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_on_first(
  self_ : @ffi.Js,
  on_first : @ffi.Js,
) -> @ffi.Js = "onFirst"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_on_end(self_ : @ffi.Js, on_end : @ffi.Js) -> @ffi.Js = "onEnd"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_ensuring(
  self_ : @ffi.Js,
  finalizer : @ffi.Js,
) -> @ffi.Js = "ensuring"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_context_with(f : @ffi.Js) -> @ffi.Js = "contextWith"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_provide_context(
  self_ : @ffi.Js,
  context : @ffi.Js,
) -> @ffi.Js = "provideContext"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_provide_service(
  self_ : @ffi.Js,
  key : @ffi.Js,
  service : @ffi.Js,
) -> @ffi.Js = "provideService"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_provide_service_effect(
  self_ : @ffi.Js,
  key : @ffi.Js,
  service : @ffi.Js,
) -> @ffi.Js = "provideServiceEffect"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_provide(
  self_ : @ffi.Js,
  layer : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "provide"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_update_context(
  self_ : @ffi.Js,
  f : @ffi.Js,
) -> @ffi.Js = "updateContext"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_update_service(
  self_ : @ffi.Js,
  service : @ffi.Js,
  f : @ffi.Js,
) -> @ffi.Js = "updateService"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_with_span(
  self_ : @ffi.Js,
  name : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "withSpan"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_bind(
  self_ : @ffi.Js,
  name : @ffi.Js,
  f : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "bind"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_bind_to(self_ : @ffi.Js, name : @ffi.Js) -> @ffi.Js = "bindTo"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_run_count(self_ : @ffi.Js) -> @ffi.Js = "runCount"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_run_drain(self_ : @ffi.Js) -> @ffi.Js = "runDrain"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_run_for_each(
  self_ : @ffi.Js,
  f : @ffi.Js,
) -> @ffi.Js = "runForEach"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_run_for_each_while(
  self_ : @ffi.Js,
  f : @ffi.Js,
) -> @ffi.Js = "runForEachWhile"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_mk_uint8_array(self_ : @ffi.Js) -> @ffi.Js = "mkUint8Array"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_run_collect(self_ : @ffi.Js) -> @ffi.Js = "runCollect"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_run_head(self_ : @ffi.Js) -> @ffi.Js = "runHead"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_run_last(self_ : @ffi.Js) -> @ffi.Js = "runLast"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_run_fold(
  self_ : @ffi.Js,
  initial : @ffi.Js,
  f : @ffi.Js,
) -> @ffi.Js = "runFold"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_run_fold_effect(
  self_ : @ffi.Js,
  initial : @ffi.Js,
  f : @ffi.Js,
) -> @ffi.Js = "runFoldEffect"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_to_pull(self_ : @ffi.Js) -> @ffi.Js = "toPull"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_to_pull_scoped(
  self_ : @ffi.Js,
  scope : @ffi.Js,
) -> @ffi.Js = "toPullScoped"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_run_into_queue(
  self_ : @ffi.Js,
  queue : @ffi.Js,
) -> @ffi.Js = "runIntoQueue"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_run_into_queue_array(
  self_ : @ffi.Js,
  queue : @ffi.Js,
) -> @ffi.Js = "runIntoQueueArray"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_to_queue(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "toQueue"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_to_queue_array(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "toQueueArray"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_to_pub_sub(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "toPubSub"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_run_into_pub_sub(
  self_ : @ffi.Js,
  pubsub : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "runIntoPubSub"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_to_pub_sub_array(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "toPubSubArray"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_run_into_pub_sub_array(
  self_ : @ffi.Js,
  pubsub : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "runIntoPubSubArray"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_to_pub_sub_take(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "toPubSubTake"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_catch_(self_ : @ffi.Js, f : @ffi.Js) -> @ffi.Js = "catch"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_let_(
  self_ : @ffi.Js,
  name : @ffi.Js,
  f : @ffi.Js,
) -> @ffi.Js = "let"

///|
#module("effect/Pull")
extern "js" fn ffi_pull_catch_done(self_ : @ffi.Js, f : @ffi.Js) -> @ffi.Js = "catchDone"

///|
#module("effect/Pull")
extern "js" fn ffi_pull_is_done_cause(cause : @ffi.Js) -> @ffi.Js = "isDoneCause"

///|
#module("effect/Pull")
extern "js" fn ffi_pull_is_done_failure(failure : @ffi.Js) -> @ffi.Js = "isDoneFailure"

///|
#module("effect/Pull")
extern "js" fn ffi_pull_filter_done(input : @ffi.Js) -> @ffi.Js = "filterDone"

///|
#module("effect/Pull")
extern "js" fn ffi_pull_filter_done_void(input : @ffi.Js) -> @ffi.Js = "filterDoneVoid"

///|
#module("effect/Pull")
extern "js" fn ffi_pull_filter_no_done(input : @ffi.Js) -> @ffi.Js = "filterNoDone"

///|
#module("effect/Pull")
extern "js" fn ffi_pull_filter_done_leftover(cause : @ffi.Js) -> @ffi.Js = "filterDoneLeftover"

///|
#module("effect/Pull")
extern "js" fn ffi_pull_done_exit_from_cause(cause : @ffi.Js) -> @ffi.Js = "doneExitFromCause"

///|
#module("effect/Pull")
extern "js" fn ffi_pull_match_effect(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "matchEffect"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_is_sink(u : @ffi.Js) -> @ffi.Js = "isSink"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_from_channel(channel : @ffi.Js) -> @ffi.Js = "fromChannel"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_from_writable_stream(options : @ffi.Js) -> @ffi.Js = "fromWritableStream"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_from_transform(transform : @ffi.Js) -> @ffi.Js = "fromTransform"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_to_channel(self_ : @ffi.Js) -> @ffi.Js = "toChannel"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_make() -> @ffi.Js = "make"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_from_effect_end(effect : @ffi.Js) -> @ffi.Js = "fromEffectEnd"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_from_effect(effect : @ffi.Js) -> @ffi.Js = "fromEffect"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_from_queue(queue : @ffi.Js) -> @ffi.Js = "fromQueue"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_from_pub_sub(pubsub : @ffi.Js) -> @ffi.Js = "fromPubSub"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_sync(a : @ffi.Js) -> @ffi.Js = "sync"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_suspend(evaluate : @ffi.Js) -> @ffi.Js = "suspend"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_fail_sync(evaluate : @ffi.Js) -> @ffi.Js = "failSync"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_fail_cause(cause : @ffi.Js) -> @ffi.Js = "failCause"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_fail_cause_sync(evaluate : @ffi.Js) -> @ffi.Js = "failCauseSync"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_die(defect : @ffi.Js) -> @ffi.Js = "die"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_ignore_leftover(self_ : @ffi.Js) -> @ffi.Js = "ignoreLeftover"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_fold_array(
  s : @ffi.Js,
  cont_fn : @ffi.Js,
  f : @ffi.Js,
) -> @ffi.Js = "foldArray"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_fold_until(
  s : @ffi.Js,
  max : @ffi.Js,
  f : @ffi.Js,
) -> @ffi.Js = "foldUntil"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_as_(self_ : @ffi.Js, a2 : @ffi.Js) -> @ffi.Js = "as"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_map_input(self_ : @ffi.Js, f : @ffi.Js) -> @ffi.Js = "mapInput"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_map_input_effect(
  self_ : @ffi.Js,
  f : @ffi.Js,
) -> @ffi.Js = "mapInputEffect"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_map_input_array(
  self_ : @ffi.Js,
  f : @ffi.Js,
) -> @ffi.Js = "mapInputArray"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_map_input_array_effect(
  self_ : @ffi.Js,
  f : @ffi.Js,
) -> @ffi.Js = "mapInputArrayEffect"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_map_end(self_ : @ffi.Js, f : @ffi.Js) -> @ffi.Js = "mapEnd"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_map_effect_end(self_ : @ffi.Js, f : @ffi.Js) -> @ffi.Js = "mapEffectEnd"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_map_effect(self_ : @ffi.Js, f : @ffi.Js) -> @ffi.Js = "mapEffect"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_map_leftover(self_ : @ffi.Js, f : @ffi.Js) -> @ffi.Js = "mapLeftover"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_flat_map(self_ : @ffi.Js, f : @ffi.Js) -> @ffi.Js = "flatMap"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_reduce_while(
  initial : @ffi.Js,
  predicate : @ffi.Js,
  f : @ffi.Js,
) -> @ffi.Js = "reduceWhile"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_reduce_while_effect_2(
  initial : @ffi.Js,
  predicate : @ffi.Js,
  f : @ffi.Js,
) -> @ffi.Js = "reduceWhileEffect"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_reduce_while_array(
  initial : @ffi.Js,
  cont_fn : @ffi.Js,
  f : @ffi.Js,
) -> @ffi.Js = "reduceWhileArray"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_reduce_while_array_effect(
  initial : @ffi.Js,
  predicate : @ffi.Js,
  f : @ffi.Js,
) -> @ffi.Js = "reduceWhileArrayEffect"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_reduce_2(initial : @ffi.Js, f : @ffi.Js) -> @ffi.Js = "reduce"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_reduce_array(initial : @ffi.Js, f : @ffi.Js) -> @ffi.Js = "reduceArray"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_reduce_effect(
  initial : @ffi.Js,
  f : @ffi.Js,
) -> @ffi.Js = "reduceEffect"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_find_effect(predicate : @ffi.Js) -> @ffi.Js = "findEffect"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_take_while(refinement : @ffi.Js) -> @ffi.Js = "takeWhile"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_take_while_filter(filter : @ffi.Js) -> @ffi.Js = "takeWhileFilter"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_take_while_effect(predicate : @ffi.Js) -> @ffi.Js = "takeWhileEffect"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_take_while_filter_effect(filter : @ffi.Js) -> @ffi.Js = "takeWhileFilterEffect"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_take_until(predicate : @ffi.Js) -> @ffi.Js = "takeUntil"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_take_until_effect(predicate : @ffi.Js) -> @ffi.Js = "takeUntilEffect"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_for_each_array(f : @ffi.Js) -> @ffi.Js = "forEachArray"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_for_each_while(f : @ffi.Js) -> @ffi.Js = "forEachWhile"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_for_each_while_array(f : @ffi.Js) -> @ffi.Js = "forEachWhileArray"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_unwrap(effect : @ffi.Js) -> @ffi.Js = "unwrap"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_summarized(
  self_ : @ffi.Js,
  summary : @ffi.Js,
  f : @ffi.Js,
) -> @ffi.Js = "summarized"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_with_duration(self_ : @ffi.Js) -> @ffi.Js = "withDuration"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_provide_context(
  self_ : @ffi.Js,
  context : @ffi.Js,
) -> @ffi.Js = "provideContext"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_provide_service(
  self_ : @ffi.Js,
  key : @ffi.Js,
  value : @ffi.Js,
) -> @ffi.Js = "provideService"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_or_else(self_ : @ffi.Js, f : @ffi.Js) -> @ffi.Js = "orElse"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_catch_cause(self_ : @ffi.Js, f : @ffi.Js) -> @ffi.Js = "catchCause"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_on_exit(self_ : @ffi.Js, f : @ffi.Js) -> @ffi.Js = "onExit"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_ensuring(self_ : @ffi.Js, effect : @ffi.Js) -> @ffi.Js = "ensuring"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_catch_(self_ : @ffi.Js, f : @ffi.Js) -> @ffi.Js = "catch"

///|
#module("effect/Stream")
extern "js" fn ffi_is_stream(u : @ffi.Js) -> @ffi.Js = "isStream"

///|
#module("effect/Stream")
extern "js" fn ffi_from_channel(channel : @ffi.Js) -> @ffi.Js = "fromChannel"

///|
#module("effect/Stream")
extern "js" fn ffi_service(service : @ffi.Js) -> @ffi.Js = "service"

///|
#module("effect/Stream")
extern "js" fn ffi_service_option(service : @ffi.Js) -> @ffi.Js = "serviceOption"

///|
#module("effect/Stream")
extern "js" fn ffi_from_effect_drain(effect : @ffi.Js) -> @ffi.Js = "fromEffectDrain"

///|
#module("effect/Stream")
extern "js" fn ffi_from_effect_schedule(
  effect : @ffi.Js,
  schedule : @ffi.Js,
) -> @ffi.Js = "fromEffectSchedule"

///|
#module("effect/Stream")
extern "js" fn ffi_from_pull(pull : @ffi.Js) -> @ffi.Js = "fromPull"

///|
#module("effect/Stream")
extern "js" fn ffi_transform_pull(self_ : @ffi.Js, f : @ffi.Js) -> @ffi.Js = "transformPull"

///|
#module("effect/Stream")
extern "js" fn ffi_transform_pull_bracket(
  self_ : @ffi.Js,
  f : @ffi.Js,
) -> @ffi.Js = "transformPullBracket"

///|
#module("effect/Stream")
extern "js" fn ffi_to_channel(stream : @ffi.Js) -> @ffi.Js = "toChannel"

///|
#module("effect/Stream")
extern "js" fn ffi_callback(f : @ffi.Js, options : @ffi.Js) -> @ffi.Js = "callback"

///|
#module("effect/Stream")
extern "js" fn ffi_suspend(stream : @ffi.Js) -> @ffi.Js = "suspend"

///|
#module("effect/Stream")
extern "js" fn ffi_fail_sync(evaluate : @ffi.Js) -> @ffi.Js = "failSync"

///|
#module("effect/Stream")
extern "js" fn ffi_fail_cause(cause : @ffi.Js) -> @ffi.Js = "failCause"

///|
#module("effect/Stream")
extern "js" fn ffi_die(defect : @ffi.Js) -> @ffi.Js = "die"

///|
#module("effect/Stream")
extern "js" fn ffi_fail_cause_sync(evaluate : @ffi.Js) -> @ffi.Js = "failCauseSync"

///|
#module("effect/Stream")
extern "js" fn ffi_from_iterator_succeed(
  iterator : @ffi.Js,
  max_chunk_size : @ffi.Js,
) -> @ffi.Js = "fromIteratorSucceed"

///|
#module("effect/Stream")
extern "js" fn ffi_from_iterable(
  iterable : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "fromIterable"

///|
#module("effect/Stream")
extern "js" fn ffi_from_iterable_effect(iterable : @ffi.Js) -> @ffi.Js = "fromIterableEffect"

///|
#module("effect/Stream")
extern "js" fn ffi_from_iterable_effect_repeat(iterable : @ffi.Js) -> @ffi.Js = "fromIterableEffectRepeat"

///|
#module("effect/Stream")
extern "js" fn ffi_from_array_effect(effect : @ffi.Js) -> @ffi.Js = "fromArrayEffect"

///|
#module("effect/Stream")
extern "js" fn ffi_from_queue(queue : @ffi.Js) -> @ffi.Js = "fromQueue"

///|
#module("effect/Stream")
extern "js" fn ffi_from_pub_sub_take(pubsub : @ffi.Js) -> @ffi.Js = "fromPubSubTake"

///|
#module("effect/Stream")
extern "js" fn ffi_from_readable_stream(options : @ffi.Js) -> @ffi.Js = "fromReadableStream"

///|
#module("effect/Stream")
extern "js" fn ffi_from_async_iterable(
  iterable : @ffi.Js,
  on_error : @ffi.Js,
) -> @ffi.Js = "fromAsyncIterable"

///|
#module("effect/Stream")
extern "js" fn ffi_from_schedule(schedule : @ffi.Js) -> @ffi.Js = "fromSchedule"

///|
#module("effect/Stream")
extern "js" fn ffi_from_subscription(pubsub : @ffi.Js) -> @ffi.Js = "fromSubscription"

///|
#module("effect/Stream")
extern "js" fn ffi_from_event_listener(
  target : @ffi.Js,
  type_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "fromEventListener"

///|
#module("effect/Stream")
extern "js" fn ffi_paginate(s : @ffi.Js, f : @ffi.Js) -> @ffi.Js = "paginate"

///|
#module("effect/Stream")
extern "js" fn ffi_unwrap(effect : @ffi.Js) -> @ffi.Js = "unwrap"

///|
#module("effect/Stream")
extern "js" fn ffi_scoped(self_ : @ffi.Js) -> @ffi.Js = "scoped"

///|
#module("effect/Stream")
extern "js" fn ffi_as_(self_ : @ffi.Js, value : @ffi.Js) -> @ffi.Js = "as"

///|
#module("effect/Stream")
extern "js" fn ffi_map_both(self_ : @ffi.Js, options : @ffi.Js) -> @ffi.Js = "mapBoth"

///|
#module("effect/Stream")
extern "js" fn ffi_map_array(self_ : @ffi.Js, f : @ffi.Js) -> @ffi.Js = "mapArray"

///|
#module("effect/Stream")
extern "js" fn ffi_flatten_effect(
  self_or_options : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "flattenEffect"

///|
#module("effect/Stream")
extern "js" fn ffi_map_array_effect(self_ : @ffi.Js, f : @ffi.Js) -> @ffi.Js = "mapArrayEffect"

///|
#module("effect/Stream")
extern "js" fn ffi_result(self_ : @ffi.Js) -> @ffi.Js = "result"

///|
#module("effect/Stream")
extern "js" fn ffi_tap_both(self_ : @ffi.Js, options : @ffi.Js) -> @ffi.Js = "tapBoth"

///|
#module("effect/Stream")
extern "js" fn ffi_tap_sink(self_ : @ffi.Js, sink : @ffi.Js) -> @ffi.Js = "tapSink"

///|
#module("effect/Stream")
extern "js" fn ffi_switch_map(
  self_ : @ffi.Js,
  f : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "switchMap"

///|
#module("effect/Stream")
extern "js" fn ffi_flatten(
  self_or_options : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "flatten"

///|
#module("effect/Stream")
extern "js" fn ffi_flatten_array(self_ : @ffi.Js) -> @ffi.Js = "flattenArray"

///|
#module("effect/Stream")
extern "js" fn ffi_drain(self_ : @ffi.Js) -> @ffi.Js = "drain"

///|
#module("effect/Stream")
extern "js" fn ffi_drain_fork(self_ : @ffi.Js, that : @ffi.Js) -> @ffi.Js = "drainFork"

///|
#module("effect/Stream")
extern "js" fn ffi_repeat(self_ : @ffi.Js, schedule : @ffi.Js) -> @ffi.Js = "repeat"

///|
#module("effect/Stream")
extern "js" fn ffi_schedule(self_ : @ffi.Js, schedule : @ffi.Js) -> @ffi.Js = "schedule"

///|
#module("effect/Stream")
extern "js" fn ffi_timeout(self_ : @ffi.Js, duration : @ffi.Js) -> @ffi.Js = "timeout"

///|
#module("effect/Stream")
extern "js" fn ffi_timeout_or_else(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "timeoutOrElse"

///|
#module("effect/Stream")
extern "js" fn ffi_repeat_elements(
  self_ : @ffi.Js,
  schedule : @ffi.Js,
) -> @ffi.Js = "repeatElements"

///|
#module("effect/Stream")
extern "js" fn ffi_forever(self_ : @ffi.Js) -> @ffi.Js = "forever"

///|
#module("effect/Stream")
extern "js" fn ffi_flatten_iterable(self_ : @ffi.Js) -> @ffi.Js = "flattenIterable"

///|
#module("effect/Stream")
extern "js" fn ffi_flatten_take(self_ : @ffi.Js) -> @ffi.Js = "flattenTake"

///|
#module("effect/Stream")
extern "js" fn ffi_merge_effect(self_ : @ffi.Js, effect : @ffi.Js) -> @ffi.Js = "mergeEffect"

///|
#module("effect/Stream")
extern "js" fn ffi_merge_result(self_ : @ffi.Js, that : @ffi.Js) -> @ffi.Js = "mergeResult"

///|
#module("effect/Stream")
extern "js" fn ffi_merge_left(left : @ffi.Js, right : @ffi.Js) -> @ffi.Js = "mergeLeft"

///|
#module("effect/Stream")
extern "js" fn ffi_merge_right(left : @ffi.Js, right : @ffi.Js) -> @ffi.Js = "mergeRight"

///|
#module("effect/Stream")
extern "js" fn ffi_merge_all(streams : @ffi.Js, options : @ffi.Js) -> @ffi.Js = "mergeAll"

///|
#module("effect/Stream")
extern "js" fn ffi_cross(left : @ffi.Js, right : @ffi.Js) -> @ffi.Js = "cross"

///|
#module("effect/Stream")
extern "js" fn ffi_cross_with(
  left : @ffi.Js,
  right : @ffi.Js,
  f : @ffi.Js,
) -> @ffi.Js = "crossWith"

///|
#module("effect/Stream")
extern "js" fn ffi_zip_with_array(
  left : @ffi.Js,
  right : @ffi.Js,
  f : @ffi.Js,
) -> @ffi.Js = "zipWithArray"

///|
#module("effect/Stream")
extern "js" fn ffi_zip_left(left : @ffi.Js, right : @ffi.Js) -> @ffi.Js = "zipLeft"

///|
#module("effect/Stream")
extern "js" fn ffi_zip_right(left : @ffi.Js, right : @ffi.Js) -> @ffi.Js = "zipRight"

///|
#module("effect/Stream")
extern "js" fn ffi_zip_flatten(self_ : @ffi.Js, that : @ffi.Js) -> @ffi.Js = "zipFlatten"

///|
#module("effect/Stream")
extern "js" fn ffi_zip_with_index(self_ : @ffi.Js) -> @ffi.Js = "zipWithIndex"

///|
#module("effect/Stream")
extern "js" fn ffi_zip_with_next(self_ : @ffi.Js) -> @ffi.Js = "zipWithNext"

///|
#module("effect/Stream")
extern "js" fn ffi_zip_with_previous(self_ : @ffi.Js) -> @ffi.Js = "zipWithPrevious"

///|
#module("effect/Stream")
extern "js" fn ffi_zip_with_previous_and_next(self_ : @ffi.Js) -> @ffi.Js = "zipWithPreviousAndNext"

///|
#module("effect/Stream")
extern "js" fn ffi_zip_latest(left : @ffi.Js, right : @ffi.Js) -> @ffi.Js = "zipLatest"

///|
#module("effect/Stream")
extern "js" fn ffi_zip_latest_with(
  left : @ffi.Js,
  right : @ffi.Js,
  f : @ffi.Js,
) -> @ffi.Js = "zipLatestWith"

///|
#module("effect/Stream")
extern "js" fn ffi_race(left : @ffi.Js, right : @ffi.Js) -> @ffi.Js = "race"

///|
#module("effect/Stream")
extern "js" fn ffi_filter_map(self_ : @ffi.Js, filter : @ffi.Js) -> @ffi.Js = "filterMap"

///|
#module("effect/Stream")
extern "js" fn ffi_filter_effect(
  self_ : @ffi.Js,
  predicate : @ffi.Js,
) -> @ffi.Js = "filterEffect"

///|
#module("effect/Stream")
extern "js" fn ffi_filter_map_effect(
  self_ : @ffi.Js,
  filter : @ffi.Js,
) -> @ffi.Js = "filterMapEffect"

///|
#module("effect/Stream")
extern "js" fn ffi_partition_queue(
  self_ : @ffi.Js,
  filter : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "partitionQueue"

///|
#module("effect/Stream")
extern "js" fn ffi_partition_effect(
  self_ : @ffi.Js,
  filter : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "partitionEffect"

///|
#module("effect/Stream")
extern "js" fn ffi_partition(
  self_ : @ffi.Js,
  filter : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "partition"

///|
#module("effect/Stream")
extern "js" fn ffi_when(self_ : @ffi.Js, test_ : @ffi.Js) -> @ffi.Js = "when"

///|
#module("effect/Stream")
extern "js" fn ffi_peel(self_ : @ffi.Js, sink : @ffi.Js) -> @ffi.Js = "peel"

///|
#module("effect/Stream")
extern "js" fn ffi_buffer(self_ : @ffi.Js, options : @ffi.Js) -> @ffi.Js = "buffer"

///|
#module("effect/Stream")
extern "js" fn ffi_buffer_array(self_ : @ffi.Js, options : @ffi.Js) -> @ffi.Js = "bufferArray"

///|
#module("effect/Stream")
extern "js" fn ffi_catch_cause(self_ : @ffi.Js, f : @ffi.Js) -> @ffi.Js = "catchCause"

///|
#module("effect/Stream")
extern "js" fn ffi_catch_defect(self_ : @ffi.Js, f : @ffi.Js) -> @ffi.Js = "catchDefect"

///|
#module("effect/Stream")
extern "js" fn ffi_tap_cause(self_ : @ffi.Js, f : @ffi.Js) -> @ffi.Js = "tapCause"

///|
#module("effect/Stream")
extern "js" fn ffi_tap_error_tag(
  self_ : @ffi.Js,
  k : @ffi.Js,
  f : @ffi.Js,
) -> @ffi.Js = "tapErrorTag"

///|
#module("effect/Stream")
extern "js" fn ffi_tap_defect(self_ : @ffi.Js, f : @ffi.Js) -> @ffi.Js = "tapDefect"

///|
#module("effect/Stream")
extern "js" fn ffi_catch_if(
  self_ : @ffi.Js,
  refinement : @ffi.Js,
  f : @ffi.Js,
  or_else : @ffi.Js,
) -> @ffi.Js = "catchIf"

///|
#module("effect/Stream")
extern "js" fn ffi_catch_filter(
  self_ : @ffi.Js,
  filter : @ffi.Js,
  f : @ffi.Js,
  or_else : @ffi.Js,
) -> @ffi.Js = "catchFilter"

///|
#module("effect/Stream")
extern "js" fn ffi_catch_tag(
  self_ : @ffi.Js,
  k : @ffi.Js,
  f : @ffi.Js,
  or_else : @ffi.Js,
) -> @ffi.Js = "catchTag"

///|
#module("effect/Stream")
extern "js" fn ffi_catch_tags(
  self_ : @ffi.Js,
  cases : @ffi.Js,
  or_else : @ffi.Js,
) -> @ffi.Js = "catchTags"

///|
#module("effect/Stream")
extern "js" fn ffi_catch_reason(
  self_ : @ffi.Js,
  error_tag : @ffi.Js,
  reason_tag : @ffi.Js,
  f : @ffi.Js,
  or_else : @ffi.Js,
) -> @ffi.Js = "catchReason"

///|
#module("effect/Stream")
extern "js" fn ffi_catch_reasons(
  self_ : @ffi.Js,
  error_tag : @ffi.Js,
  cases : @ffi.Js,
  or_else : @ffi.Js,
) -> @ffi.Js = "catchReasons"

///|
#module("effect/Stream")
extern "js" fn ffi_unwrap_reason(
  self_ : @ffi.Js,
  error_tag : @ffi.Js,
) -> @ffi.Js = "unwrapReason"

///|
#module("effect/Stream")
extern "js" fn ffi_catch_cause_if(
  self_ : @ffi.Js,
  predicate : @ffi.Js,
  f : @ffi.Js,
) -> @ffi.Js = "catchCauseIf"

///|
#module("effect/Stream")
extern "js" fn ffi_catch_cause_filter(
  self_ : @ffi.Js,
  filter : @ffi.Js,
  f : @ffi.Js,
) -> @ffi.Js = "catchCauseFilter"

///|
#module("effect/Stream")
extern "js" fn ffi_or_else_if_empty(
  self_ : @ffi.Js,
  or_else : @ffi.Js,
) -> @ffi.Js = "orElseIfEmpty"

///|
#module("effect/Stream")
extern "js" fn ffi_or_die(self_ : @ffi.Js) -> @ffi.Js = "orDie"

///|
#module("effect/Stream")
extern "js" fn ffi_ignore_(
  self_or_options : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "ignore"

///|
#module("effect/Stream")
extern "js" fn ffi_ignore_cause(
  stream_or_options : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "ignoreCause"

///|
#module("effect/Stream")
extern "js" fn ffi_retry(self_ : @ffi.Js, policy : @ffi.Js) -> @ffi.Js = "retry"

///|
#module("effect/Stream")
extern "js" fn ffi_with_execution_plan(
  self_ : @ffi.Js,
  policy : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "withExecutionPlan"

///|
#module("effect/Stream")
extern "js" fn ffi_limit_bytes(
  self_ : @ffi.Js,
  bytes : @ffi.Js,
  on_limit_reached : @ffi.Js,
) -> @ffi.Js = "limitBytes"

///|
#module("effect/Stream")
extern "js" fn ffi_take_right(self_ : @ffi.Js, n : @ffi.Js) -> @ffi.Js = "takeRight"

///|
#module("effect/Stream")
extern "js" fn ffi_take_until(
  self_ : @ffi.Js,
  predicate : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "takeUntil"

///|
#module("effect/Stream")
extern "js" fn ffi_take_until_effect(
  self_ : @ffi.Js,
  predicate : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "takeUntilEffect"

///|
#module("effect/Stream")
extern "js" fn ffi_take_while_filter(self_ : @ffi.Js, f : @ffi.Js) -> @ffi.Js = "takeWhileFilter"

///|
#module("effect/Stream")
extern "js" fn ffi_take_while_effect(
  self_ : @ffi.Js,
  predicate : @ffi.Js,
) -> @ffi.Js = "takeWhileEffect"

///|
#module("effect/Stream")
extern "js" fn ffi_drop_until(self_ : @ffi.Js, predicate : @ffi.Js) -> @ffi.Js = "dropUntil"

///|
#module("effect/Stream")
extern "js" fn ffi_drop_until_effect(
  self_ : @ffi.Js,
  predicate : @ffi.Js,
) -> @ffi.Js = "dropUntilEffect"

///|
#module("effect/Stream")
extern "js" fn ffi_drop_while_filter(
  self_ : @ffi.Js,
  filter : @ffi.Js,
) -> @ffi.Js = "dropWhileFilter"

///|
#module("effect/Stream")
extern "js" fn ffi_drop_while_effect(
  self_ : @ffi.Js,
  predicate : @ffi.Js,
) -> @ffi.Js = "dropWhileEffect"

///|
#module("effect/Stream")
extern "js" fn ffi_drop_right(self_ : @ffi.Js, n : @ffi.Js) -> @ffi.Js = "dropRight"

///|
#module("effect/Stream")
extern "js" fn ffi_rechunk(self_ : @ffi.Js, size : @ffi.Js) -> @ffi.Js = "rechunk"

///|
#module("effect/Stream")
extern "js" fn ffi_sliding(self_ : @ffi.Js, chunk_size : @ffi.Js) -> @ffi.Js = "sliding"

///|
#module("effect/Stream")
extern "js" fn ffi_sliding_size(
  self_ : @ffi.Js,
  chunk_size : @ffi.Js,
  step_size : @ffi.Js,
) -> @ffi.Js = "slidingSize"

///|
#module("effect/Stream")
extern "js" fn ffi_split(self_ : @ffi.Js, refinement : @ffi.Js) -> @ffi.Js = "split"

///|
#module("effect/Stream")
extern "js" fn ffi_combine(
  self_ : @ffi.Js,
  that : @ffi.Js,
  s : @ffi.Js,
  f : @ffi.Js,
) -> @ffi.Js = "combine"

///|
#module("effect/Stream")
extern "js" fn ffi_combine_array(
  self_ : @ffi.Js,
  that : @ffi.Js,
  s : @ffi.Js,
  f : @ffi.Js,
) -> @ffi.Js = "combineArray"

///|
#module("effect/Stream")
extern "js" fn ffi_map_accum(
  self_ : @ffi.Js,
  initial : @ffi.Js,
  f : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "mapAccum"

///|
#module("effect/Stream")
extern "js" fn ffi_map_accum_array(
  self_ : @ffi.Js,
  initial : @ffi.Js,
  f : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "mapAccumArray"

///|
#module("effect/Stream")
extern "js" fn ffi_map_accum_effect(
  self_ : @ffi.Js,
  initial : @ffi.Js,
  f : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "mapAccumEffect"

///|
#module("effect/Stream")
extern "js" fn ffi_map_accum_array_effect(
  self_ : @ffi.Js,
  initial : @ffi.Js,
  f : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "mapAccumArrayEffect"

///|
#module("effect/Stream")
extern "js" fn ffi_scan_effect(
  self_ : @ffi.Js,
  initial : @ffi.Js,
  f : @ffi.Js,
) -> @ffi.Js = "scanEffect"

///|
#module("effect/Stream")
extern "js" fn ffi_throttle_effect(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "throttleEffect"

///|
#module("effect/Stream")
extern "js" fn ffi_throttle(self_ : @ffi.Js, options : @ffi.Js) -> @ffi.Js = "throttle"

///|
#module("effect/Stream")
extern "js" fn ffi_group_by(
  self_ : @ffi.Js,
  f : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "groupBy"

///|
#module("effect/Stream")
extern "js" fn ffi_group_by_key(
  self_ : @ffi.Js,
  f : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "groupByKey"

///|
#module("effect/Stream")
extern "js" fn ffi_group_adjacent_by(self_ : @ffi.Js, f : @ffi.Js) -> @ffi.Js = "groupAdjacentBy"

///|
#module("effect/Stream")
extern "js" fn ffi_transduce(self_ : @ffi.Js, sink : @ffi.Js) -> @ffi.Js = "transduce"

///|
#module("effect/Stream")
extern "js" fn ffi_aggregate(self_ : @ffi.Js, sink : @ffi.Js) -> @ffi.Js = "aggregate"

///|
#module("effect/Stream")
extern "js" fn ffi_aggregate_within(
  self_ : @ffi.Js,
  sink : @ffi.Js,
  schedule : @ffi.Js,
) -> @ffi.Js = "aggregateWithin"

///|
#module("effect/Stream")
extern "js" fn ffi_broadcast_n(self_ : @ffi.Js, options : @ffi.Js) -> @ffi.Js = "broadcastN"

///|
#module("effect/Stream")
extern "js" fn ffi_broadcast(self_ : @ffi.Js, options : @ffi.Js) -> @ffi.Js = "broadcast"

///|
#module("effect/Stream")
extern "js" fn ffi_share(self_ : @ffi.Js, options : @ffi.Js) -> @ffi.Js = "share"

///|
#module("effect/Stream")
extern "js" fn ffi_pipe_through_channel(
  self_ : @ffi.Js,
  channel : @ffi.Js,
) -> @ffi.Js = "pipeThroughChannel"

///|
#module("effect/Stream")
extern "js" fn ffi_pipe_through_channel_or_fail(
  self_ : @ffi.Js,
  channel : @ffi.Js,
) -> @ffi.Js = "pipeThroughChannelOrFail"

///|
#module("effect/Stream")
extern "js" fn ffi_pipe_through(self_ : @ffi.Js, sink : @ffi.Js) -> @ffi.Js = "pipeThrough"

///|
#module("effect/Stream")
extern "js" fn ffi_collect(self_ : @ffi.Js) -> @ffi.Js = "collect"

///|
#module("effect/Stream")
extern "js" fn ffi_accumulate(self_ : @ffi.Js) -> @ffi.Js = "accumulate"

///|
#module("effect/Stream")
extern "js" fn ffi_changes(self_ : @ffi.Js) -> @ffi.Js = "changes"

///|
#module("effect/Stream")
extern "js" fn ffi_changes_with(self_ : @ffi.Js, f : @ffi.Js) -> @ffi.Js = "changesWith"

///|
#module("effect/Stream")
extern "js" fn ffi_changes_with_effect(self_ : @ffi.Js, f : @ffi.Js) -> @ffi.Js = "changesWithEffect"

///|
#module("effect/Stream")
extern "js" fn ffi_intersperse_affixes(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "intersperseAffixes"

///|
#module("effect/Stream")
extern "js" fn ffi_interleave(self_ : @ffi.Js, that : @ffi.Js) -> @ffi.Js = "interleave"

///|
#module("effect/Stream")
extern "js" fn ffi_interleave_with(
  self_ : @ffi.Js,
  that : @ffi.Js,
  decider : @ffi.Js,
) -> @ffi.Js = "interleaveWith"

///|
#module("effect/Stream")
extern "js" fn ffi_interrupt_when(self_ : @ffi.Js, effect : @ffi.Js) -> @ffi.Js = "interruptWhen"

///|
#module("effect/Stream")
extern "js" fn ffi_halt_when(self_ : @ffi.Js, effect : @ffi.Js) -> @ffi.Js = "haltWhen"

///|
#module("effect/Stream")
extern "js" fn ffi_on_exit(self_ : @ffi.Js, finalizer : @ffi.Js) -> @ffi.Js = "onExit"

///|
#module("effect/Stream")
extern "js" fn ffi_on_error(self_ : @ffi.Js, cleanup : @ffi.Js) -> @ffi.Js = "onError"

///|
#module("effect/Stream")
extern "js" fn ffi_on_start(self_ : @ffi.Js, on_start : @ffi.Js) -> @ffi.Js = "onStart"

///|
#module("effect/Stream")
extern "js" fn ffi_on_first(self_ : @ffi.Js, on_first : @ffi.Js) -> @ffi.Js = "onFirst"

///|
#module("effect/Stream")
extern "js" fn ffi_on_end(self_ : @ffi.Js, on_end : @ffi.Js) -> @ffi.Js = "onEnd"

///|
#module("effect/Stream")
extern "js" fn ffi_provide(
  self_ : @ffi.Js,
  layer : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "provide"

///|
#module("effect/Stream")
extern "js" fn ffi_provide_context(
  self_ : @ffi.Js,
  context : @ffi.Js,
) -> @ffi.Js = "provideContext"

///|
#module("effect/Stream")
extern "js" fn ffi_provide_service(
  self_ : @ffi.Js,
  key : @ffi.Js,
  service : @ffi.Js,
) -> @ffi.Js = "provideService"

///|
#module("effect/Stream")
extern "js" fn ffi_provide_service_effect(
  self_ : @ffi.Js,
  key : @ffi.Js,
  service : @ffi.Js,
) -> @ffi.Js = "provideServiceEffect"

///|
#module("effect/Stream")
extern "js" fn ffi_update_context(self_ : @ffi.Js, f : @ffi.Js) -> @ffi.Js = "updateContext"

///|
#module("effect/Stream")
extern "js" fn ffi_update_service(
  self_ : @ffi.Js,
  key : @ffi.Js,
  f : @ffi.Js,
) -> @ffi.Js = "updateService"

///|
#module("effect/Stream")
extern "js" fn ffi_with_span(
  self_ : @ffi.Js,
  name : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "withSpan"

///|
#module("effect/Stream")
extern "js" fn ffi_bind(
  self_ : @ffi.Js,
  name : @ffi.Js,
  f : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "bind"

///|
#module("effect/Stream")
extern "js" fn ffi_bind_effect(
  self_ : @ffi.Js,
  name : @ffi.Js,
  f : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "bindEffect"

///|
#module("effect/Stream")
extern "js" fn ffi_bind_to(self_ : @ffi.Js, name : @ffi.Js) -> @ffi.Js = "bindTo"

///|
#module("effect/Stream")
extern "js" fn ffi_run_fold_effect(
  self_ : @ffi.Js,
  initial : @ffi.Js,
  f : @ffi.Js,
) -> @ffi.Js = "runFoldEffect"

///|
#module("effect/Stream")
extern "js" fn ffi_run_for_each_while(self_ : @ffi.Js, f : @ffi.Js) -> @ffi.Js = "runForEachWhile"

///|
#module("effect/Stream")
extern "js" fn ffi_run_for_each_array(self_ : @ffi.Js, f : @ffi.Js) -> @ffi.Js = "runForEachArray"

///|
#module("effect/Stream")
extern "js" fn ffi_mk_array_buffer(self_ : @ffi.Js) -> @ffi.Js = "mkArrayBuffer"

///|
#module("effect/Stream")
extern "js" fn ffi_mk_uint8_array(self_ : @ffi.Js) -> @ffi.Js = "mkUint8Array"

///|
#module("effect/Stream")
extern "js" fn ffi_to_readable_stream_with(
  self_ : @ffi.Js,
  context : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "toReadableStreamWith"

///|
#module("effect/Stream")
extern "js" fn ffi_to_readable_stream(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "toReadableStream"

///|
#module("effect/Stream")
extern "js" fn ffi_to_readable_stream_effect(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "toReadableStreamEffect"

///|
#module("effect/Stream")
extern "js" fn ffi_to_async_iterable_with(
  self_ : @ffi.Js,
  context : @ffi.Js,
) -> @ffi.Js = "toAsyncIterableWith"

///|
#module("effect/Stream")
extern "js" fn ffi_to_async_iterable_effect(self_ : @ffi.Js) -> @ffi.Js = "toAsyncIterableEffect"

///|
#module("effect/Stream")
extern "js" fn ffi_to_async_iterable(self_ : @ffi.Js) -> @ffi.Js = "toAsyncIterable"

///|
#module("effect/Stream")
extern "js" fn ffi_run_into_pub_sub(
  self_ : @ffi.Js,
  pubsub : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "runIntoPubSub"

///|
#module("effect/Stream")
extern "js" fn ffi_to_pub_sub(self_ : @ffi.Js, options : @ffi.Js) -> @ffi.Js = "toPubSub"

///|
#module("effect/Stream")
extern "js" fn ffi_to_pub_sub_take(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "toPubSubTake"

///|
#module("effect/Stream")
extern "js" fn ffi_to_queue(self_ : @ffi.Js, options : @ffi.Js) -> @ffi.Js = "toQueue"

///|
#module("effect/Stream")
extern "js" fn ffi_let_(
  self_ : @ffi.Js,
  name : @ffi.Js,
  f : @ffi.Js,
) -> @ffi.Js = "let"

///|
#module("effect/Take")
extern "js" fn ffi_take_to_pull(take : @ffi.Js) -> @ffi.Js = "toPull"
