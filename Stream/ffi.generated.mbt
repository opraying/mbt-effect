// Generated FFI declarations by scripts/gen-effect.mjs for Stream. Do not edit.

///|
#module("effect/Channel")
extern "js" fn ffi_channel_is_channel(u : @ffi.Js) -> Bool = "isChannel"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_from_pull(effect : @ffi.Js) -> Channel = "fromPull"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_from_transform_bracket(f : ChannelF) -> Channel = "fromTransformBracket"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_to_transform(
  channel : Channel,
) -> ChannelToTransformOut = "toTransform"

///|
extern "js" fn ffi_opts_channel_options(
  buffer_size : @ffi.Js,
  strategy : @ffi.Js,
) -> @ffi.Js =
  #| (bufferSize, strategy) => {
  #|   const _o = {};
  #|   if (bufferSize !== undefined) _o["bufferSize"] = bufferSize;
  #|   if (strategy !== undefined) _o["strategy"] = strategy;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/Channel")
extern "js" fn ffi_channel_callback(f : ChannelF, options : @ffi.Js) -> Channel = "callback"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_callback_array(
  f : ChannelF,
  options : @ffi.Js,
) -> Channel = "callbackArray"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_suspend(evaluate : () -> @ffi.Js) -> Channel = "suspend"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_acquire_use_release(
  acquire : @ffi.Js,
  use_ : (@ffi.Js) -> @ffi.Js,
  release : ChannelRelease,
) -> Channel = "acquireUseRelease"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_acquire_release(
  self_ : @ffi.Js,
  release : ChannelRelease,
) -> Channel = "acquireRelease"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_from_iterator(iterator : () -> @ffi.Js) -> Channel = "fromIterator"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_from_array(array : @ffi.Js) -> Channel = "fromArray"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_from_chunk(chunk : @ffi.Js) -> Channel = "fromChunk"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_from_iterator_array(
  iterator : () -> @ffi.Js,
  chunk_size : @ffi.Js,
) -> Channel = "fromIteratorArray"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_from_iterable(iterable : @ffi.Js) -> Channel = "fromIterable"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_from_iterable_array(
  iterable : @ffi.Js,
  chunk_size : @ffi.Js,
) -> Channel = "fromIterableArray"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_succeed(value : @ffi.Js) -> Channel = "succeed"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_end(value : @ffi.Js) -> Channel = "end"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_end_sync(evaluate : () -> @ffi.Js) -> Channel = "endSync"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_sync(evaluate : () -> @ffi.Js) -> Channel = "sync"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_fail(error : @ffi.Js) -> Channel = "fail"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_fail_sync(evaluate : () -> @ffi.Js) -> Channel = "failSync"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_fail_cause(cause : @ffi.Js) -> Channel = "failCause"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_fail_cause_sync(evaluate : () -> @ffi.Js) -> Channel = "failCauseSync"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_die(defect : @ffi.Js) -> Channel = "die"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_from_effect(effect : @ffi.Js) -> Channel = "fromEffect"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_from_effect_done(effect : @ffi.Js) -> Channel = "fromEffectDone"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_from_effect_drain(effect : @ffi.Js) -> Channel = "fromEffectDrain"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_from_effect_take(effect : @ffi.Js) -> Channel = "fromEffectTake"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_from_queue(queue : Dequeue) -> Channel = "fromQueue"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_from_queue_array(queue : Dequeue) -> Channel = "fromQueueArray"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_identity() -> Channel = "identity"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_from_subscription(subscription : @ffi.Js) -> Channel = "fromSubscription"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_from_subscription_array(
  subscription : @ffi.Js,
) -> Channel = "fromSubscriptionArray"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_from_pub_sub(pubsub : @ffi.Js) -> Channel = "fromPubSub"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_from_pub_sub_array(pubsub : @ffi.Js) -> Channel = "fromPubSubArray"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_from_pub_sub_take(pubsub : @ffi.Js) -> Channel = "fromPubSubTake"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_from_schedule(schedule : @ffi.Js) -> Channel = "fromSchedule"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_from_readable_stream(options : @ffi.Js) -> Channel = "fromReadableStream"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_from_writable_stream(options : @ffi.Js) -> Channel = "fromWritableStream"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_from_transform_stream(options : @ffi.Js) -> Channel = "fromTransformStream"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_from_async_iterable(
  iterable : AsyncIterable,
  on_error : ChannelOnError,
) -> Channel = "fromAsyncIterable"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_from_async_iterable_array(
  iterable : AsyncIterable,
  on_error : ChannelOnError,
) -> Channel = "fromAsyncIterableArray"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_map(
  self_ : Channel,
  f : (@ffi.Js, @ffi.Js) -> @ffi.Js,
) -> Channel = "map"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_map_done(
  self_ : Channel,
  f : (@ffi.Js) -> @ffi.Js,
) -> Channel = "mapDone"

///|
extern "js" fn ffi_opts_channel_options_2(
  concurrency : @ffi.Js,
  buffer_size : @ffi.Js,
) -> @ffi.Js =
  #| (concurrency, bufferSize) => {
  #|   const _o = {};
  #|   if (concurrency !== undefined) _o["concurrency"] = concurrency;
  #|   if (bufferSize !== undefined) _o["bufferSize"] = bufferSize;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/Channel")
extern "js" fn ffi_channel_flat_map(
  self_ : Channel,
  f : (@ffi.Js) -> @ffi.Js,
  options : @ffi.Js,
) -> Channel = "flatMap"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_concat_with(
  self_ : Channel,
  f : (@ffi.Js) -> @ffi.Js,
) -> Channel = "concatWith"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_concat(self_ : Channel, that : Channel) -> Channel = "concat"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_combine(
  self_ : Channel,
  that : Channel,
  s : () -> @ffi.Js,
  f : ChannelF,
) -> Channel = "combine"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_or_else_if_empty(
  self_ : Channel,
  f : (@ffi.Js) -> @ffi.Js,
) -> Channel = "orElseIfEmpty"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_flatten(channels : Channel) -> Channel = "flatten"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_flatten_array(self_ : Channel) -> Channel = "flattenArray"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_flatten_take(self_ : Channel) -> Channel = "flattenTake"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_drain(self_ : Channel) -> Channel = "drain"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_repeat(
  self_ : Channel,
  schedule : @ffi.Js,
) -> Channel = "repeat"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_forever(self_ : Channel) -> Channel = "forever"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_schedule(
  self_ : Channel,
  schedule : @ffi.Js,
) -> Channel = "schedule"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_filter(
  self_ : Channel,
  refinement : (@ffi.Js) -> Bool,
) -> Channel = "filter"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_filter_map(
  self_ : Channel,
  filter : Filter,
) -> Channel = "filterMap"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_filter_map_effect(
  self_ : Channel,
  filter : FilterEffect,
) -> Channel = "filterMapEffect"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_filter_array(
  self_ : Channel,
  refinement : (@ffi.Js) -> Bool,
) -> Channel = "filterArray"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_filter_map_array(
  self_ : Channel,
  filter : Filter,
) -> Channel = "filterMapArray"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_filter_map_array_effect(
  self_ : Channel,
  filter : FilterEffect,
) -> Channel = "filterMapArrayEffect"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_map_accum(
  self_ : Channel,
  initial : () -> @ffi.Js,
  f : ChannelF,
  options : @ffi.Js,
) -> Channel = "mapAccum"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_scan(
  self_ : Channel,
  initial : @ffi.Js,
  f : (@ffi.Js, @ffi.Js) -> @ffi.Js,
) -> Channel = "scan"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_catch_cause(
  self_ : Channel,
  f : (@ffi.Js) -> @ffi.Js,
) -> Channel = "catchCause"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_catch_defect(
  self_ : Channel,
  f : ChannelF,
) -> Channel = "catchDefect"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_catch_cause_if(
  self_ : Channel,
  predicate : (@ffi.Js) -> Bool,
  f : (@ffi.Js) -> @ffi.Js,
) -> Channel = "catchCauseIf"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_catch_cause_filter(
  self_ : Channel,
  filter : Filter,
  f : (@ffi.Js, @ffi.Js) -> @ffi.Js,
) -> Channel = "catchCauseFilter"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_catch_if(
  self_ : Channel,
  refinement : (@ffi.Js) -> Bool,
  f : (@ffi.Js) -> @ffi.Js,
  or_else : @ffi.Js,
) -> Channel = "catchIf"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_catch_filter(
  self_ : Channel,
  filter : Filter,
  f : (@ffi.Js) -> @ffi.Js,
  or_else : @ffi.Js,
) -> Channel = "catchFilter"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_unwrap_reason(
  self_ : Channel,
  error_tag : @ffi.Js,
) -> Channel = "unwrapReason"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_map_error(
  self_ : Channel,
  f : (@ffi.Js) -> @ffi.Js,
) -> Channel = "mapError"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_or_die(self_ : Channel) -> Channel = "orDie"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_retry(
  self_ : Channel,
  schedule : @ffi.Js,
) -> Channel = "retry"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_switch_map(
  self_ : Channel,
  f : (@ffi.Js) -> @ffi.Js,
  options : @ffi.Js,
) -> Channel = "switchMap"

///|
extern "js" fn ffi_opts_channel_options_3(
  concurrency : @ffi.Js,
  buffer_size : @ffi.Js,
  switch_ : @ffi.Js,
) -> @ffi.Js =
  #| (concurrency, bufferSize, opt_switch) => {
  #|   const _o = {};
  #|   if (concurrency !== undefined) _o["concurrency"] = concurrency;
  #|   if (bufferSize !== undefined) _o["bufferSize"] = bufferSize;
  #|   if (opt_switch !== undefined) _o["switch"] = opt_switch;
  #|   return _o;
  #| }

///|
#module("effect/Channel")
extern "js" fn ffi_channel_merge_all(
  channels : Channel,
  options : @ffi.Js,
) -> Channel = "mergeAll"

///|
extern "js" fn ffi_opts_channel_options_4(halt_strategy : @ffi.Js) -> @ffi.Js =
  #| (haltStrategy) => {
  #|   const _o = {};
  #|   if (haltStrategy !== undefined) _o["haltStrategy"] = haltStrategy;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/Channel")
extern "js" fn ffi_channel_merge(
  left : Channel,
  right : Channel,
  options : @ffi.Js,
) -> Channel = "merge"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_merge_effect(
  self_ : Channel,
  effect : @ffi.Js,
) -> Channel = "mergeEffect"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_split_lines() -> Channel = "splitLines"

///|
extern "js" fn ffi_opts_channel_options_5(
  fatal : @ffi.Js,
  ignore_bom : @ffi.Js,
) -> @ffi.Js =
  #| (fatal, ignoreBOM) => {
  #|   const _o = {};
  #|   if (fatal !== undefined) _o["fatal"] = fatal;
  #|   if (ignoreBOM !== undefined) _o["ignoreBOM"] = ignoreBOM;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/Channel")
extern "js" fn ffi_channel_decode_text(
  encoding : @ffi.Js,
  options : @ffi.Js,
) -> Channel = "decodeText"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_encode_text() -> Channel = "encodeText"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_pipe_to(self_ : Channel, that : Channel) -> Channel = "pipeTo"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_pipe_to_or_fail(
  self_ : Channel,
  that : Channel,
) -> Channel = "pipeToOrFail"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_unwrap(channel : @ffi.Js) -> Channel = "unwrap"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_scoped(self_ : Channel) -> Channel = "scoped"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_buffer(
  self_ : Channel,
  options : @ffi.Js,
) -> Channel = "buffer"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_buffer_array(
  self_ : Channel,
  options : @ffi.Js,
) -> Channel = "bufferArray"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_interrupt_when(
  self_ : Channel,
  effect : @ffi.Js,
) -> Channel = "interruptWhen"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_halt_when(
  self_ : Channel,
  effect : @ffi.Js,
) -> Channel = "haltWhen"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_on_error(
  self_ : Channel,
  finalizer : ChannelFinalizer,
) -> Channel = "onError"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_on_exit(
  self_ : Channel,
  finalizer : ChannelFinalizer,
) -> Channel = "onExit"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_on_start(
  self_ : Channel,
  on_start : @ffi.Js,
) -> Channel = "onStart"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_on_end(self_ : Channel, on_end : @ffi.Js) -> Channel = "onEnd"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_ensuring(
  self_ : Channel,
  finalizer : @ffi.Js,
) -> Channel = "ensuring"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_context_with(f : (@ffi.Js) -> @ffi.Js) -> Channel = "contextWith"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_provide_context(
  self_ : Channel,
  context : @ffi.Js,
) -> Channel = "provideContext"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_provide_service(
  self_ : Channel,
  key : Key,
  service : @ffi.Js,
) -> Channel = "provideService"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_provide_service_effect(
  self_ : Channel,
  key : Key,
  service : @ffi.Js,
) -> Channel = "provideServiceEffect"

///|
extern "js" fn ffi_opts_channel_options_6(local_ : @ffi.Js) -> @ffi.Js =
  #| (opt_local) => {
  #|   const _o = {};
  #|   if (opt_local !== undefined) _o["local"] = opt_local;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/Channel")
extern "js" fn ffi_channel_provide(
  self_ : Channel,
  layer : @ffi.Js,
  options : @ffi.Js,
) -> Channel = "provide"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_update_context(
  self_ : Channel,
  f : (@ffi.Js) -> @ffi.Js,
) -> Channel = "updateContext"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_update_service(
  self_ : Channel,
  service : Key,
  f : (@ffi.Js) -> @ffi.Js,
) -> Channel = "updateService"

///|
extern "js" fn ffi_opts_channel_options_7(
  root : @ffi.Js,
  annotations : @ffi.Js,
  kind : @ffi.Js,
  sampled : @ffi.Js,
  level : @ffi.Js,
) -> @ffi.Js =
  #| (root, annotations, kind, sampled, level) => {
  #|   const _o = {};
  #|   if (root !== undefined) _o["root"] = root;
  #|   if (annotations !== undefined) _o["annotations"] = annotations;
  #|   if (kind !== undefined) _o["kind"] = kind;
  #|   if (sampled !== undefined) _o["sampled"] = sampled;
  #|   if (level !== undefined) _o["level"] = level;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/Channel")
extern "js" fn ffi_channel_with_span(
  self_ : Channel,
  name : String,
  options : @ffi.Js,
) -> Channel = "withSpan"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_bind(
  self_ : Channel,
  name : ChannelName,
  f : (@ffi.Js) -> @ffi.Js,
  options : @ffi.Js,
) -> Channel = "bind"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_bind_to(self_ : Channel, name : String) -> Channel = "bindTo"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_run_count(self_ : Channel) -> @ffi.Js = "runCount"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_run_drain(self_ : Channel) -> @ffi.Js = "runDrain"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_run_for_each(
  self_ : Channel,
  f : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "runForEach"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_run_for_each_while(
  self_ : Channel,
  f : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "runForEachWhile"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_mk_uint8_array(self_ : Channel) -> @ffi.Js = "mkUint8Array"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_run_collect(self_ : Channel) -> @ffi.Js = "runCollect"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_run_head(self_ : Channel) -> @ffi.Js = "runHead"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_run_last(self_ : Channel) -> @ffi.Js = "runLast"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_run_fold(
  self_ : Channel,
  initial : () -> @ffi.Js,
  f : (@ffi.Js, @ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "runFold"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_run_fold_effect(
  self_ : Channel,
  initial : () -> @ffi.Js,
  f : (@ffi.Js, @ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "runFoldEffect"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_to_pull(self_ : Channel) -> @ffi.Js = "toPull"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_to_pull_scoped(
  self_ : Channel,
  scope : @ffi.Js,
) -> @ffi.Js = "toPullScoped"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_run_into_queue(
  self_ : Channel,
  queue : @ffi.Js,
) -> @ffi.Js = "runIntoQueue"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_run_into_queue_array(
  self_ : Channel,
  queue : @ffi.Js,
) -> @ffi.Js = "runIntoQueueArray"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_to_queue(
  self_ : Channel,
  options : @ffi.Js,
) -> @ffi.Js = "toQueue"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_to_queue_array(
  self_ : Channel,
  options : @ffi.Js,
) -> @ffi.Js = "toQueueArray"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_to_pub_sub(
  self_ : Channel,
  options : @ffi.Js,
) -> @ffi.Js = "toPubSub"

///|
extern "js" fn ffi_opts_channel_options_8(shutdown_on_end : @ffi.Js) -> @ffi.Js =
  #| (shutdownOnEnd) => {
  #|   const _o = {};
  #|   if (shutdownOnEnd !== undefined) _o["shutdownOnEnd"] = shutdownOnEnd;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/Channel")
extern "js" fn ffi_channel_run_into_pub_sub(
  self_ : Channel,
  pubsub : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "runIntoPubSub"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_to_pub_sub_array(
  self_ : Channel,
  options : @ffi.Js,
) -> @ffi.Js = "toPubSubArray"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_run_into_pub_sub_array(
  self_ : Channel,
  pubsub : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "runIntoPubSubArray"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_to_pub_sub_take(
  self_ : Channel,
  options : @ffi.Js,
) -> @ffi.Js = "toPubSubTake"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_catch_(
  self_ : Channel,
  f : (@ffi.Js) -> @ffi.Js,
) -> Channel = "catch"

///|
#module("effect/Channel")
extern "js" fn ffi_channel_let_(
  self_ : Channel,
  name : ChannelName,
  f : (@ffi.Js) -> @ffi.Js,
) -> Channel = "let"

///|
#module("effect/Pull")
extern "js" fn ffi_pull_catch_done(self_ : @ffi.Js, f : PullF) -> @ffi.Js = "catchDone"

///|
#module("effect/Pull")
extern "js" fn ffi_pull_is_done_cause(cause : @ffi.Js) -> Bool = "isDoneCause"

///|
#module("effect/Pull")
extern "js" fn ffi_pull_is_done_failure(failure : Reason) -> Bool = "isDoneFailure"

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
extern "js" fn ffi_opts_pull_options(
  on_success : (@ffi.Js) -> @ffi.Js,
  on_failure : (@ffi.Js) -> @ffi.Js,
  on_done : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js =
  #| (onSuccess, onFailure, onDone) => {
  #|   const _o = {};
  #|   if (onSuccess !== undefined) _o["onSuccess"] = onSuccess;
  #|   if (onFailure !== undefined) _o["onFailure"] = onFailure;
  #|   if (onDone !== undefined) _o["onDone"] = onDone;
  #|   return _o;
  #| }

///|
#module("effect/Pull")
extern "js" fn ffi_pull_match_effect(
  self_ : Pull,
  options : @ffi.Js,
) -> @ffi.Js = "matchEffect"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_is_sink(u : @ffi.Js) -> Bool = "isSink"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_from_channel(channel : Channel) -> @ffi.Js = "fromChannel"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_from_writable_stream(options : @ffi.Js) -> @ffi.Js = "fromWritableStream"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_from_transform(
  transform : (@ffi.Js, @ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "fromTransform"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_to_channel(self_ : @ffi.Js) -> Channel = "toChannel"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_make() -> Constructor = "make"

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
extern "js" fn ffi_sink_sync(a : () -> @ffi.Js) -> @ffi.Js = "sync"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_suspend(evaluate : () -> @ffi.Js) -> @ffi.Js = "suspend"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_fail_sync(evaluate : () -> @ffi.Js) -> @ffi.Js = "failSync"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_fail_cause(cause : @ffi.Js) -> @ffi.Js = "failCause"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_fail_cause_sync(evaluate : () -> @ffi.Js) -> @ffi.Js = "failCauseSync"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_die(defect : @ffi.Js) -> @ffi.Js = "die"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_ignore_leftover(self_ : @ffi.Js) -> @ffi.Js = "ignoreLeftover"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_fold_array(
  s : () -> @ffi.Js,
  cont_fn : (@ffi.Js) -> Bool,
  f : (@ffi.Js, @ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "foldArray"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_fold_until(
  s : () -> @ffi.Js,
  max : Int32,
  f : (@ffi.Js, @ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "foldUntil"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_as_(self_ : @ffi.Js, a2 : @ffi.Js) -> @ffi.Js = "as"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_map_input(
  self_ : @ffi.Js,
  f : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "mapInput"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_map_input_effect(
  self_ : @ffi.Js,
  f : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "mapInputEffect"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_map_input_array(
  self_ : @ffi.Js,
  f : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "mapInputArray"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_map_input_array_effect(
  self_ : @ffi.Js,
  f : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "mapInputArrayEffect"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_map_end(
  self_ : @ffi.Js,
  f : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "mapEnd"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_map_effect_end(
  self_ : @ffi.Js,
  f : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "mapEffectEnd"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_map_effect(
  self_ : @ffi.Js,
  f : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "mapEffect"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_map_leftover(
  self_ : @ffi.Js,
  f : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "mapLeftover"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_flat_map(
  self_ : @ffi.Js,
  f : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "flatMap"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_reduce_while(
  initial : () -> @ffi.Js,
  predicate : (@ffi.Js) -> Bool,
  f : (@ffi.Js, @ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "reduceWhile"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_reduce_while_effect_2(
  initial : () -> @ffi.Js,
  predicate : (@ffi.Js) -> Bool,
  f : (@ffi.Js, @ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "reduceWhileEffect"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_reduce_while_array(
  initial : () -> @ffi.Js,
  cont_fn : (@ffi.Js) -> Bool,
  f : (@ffi.Js, @ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "reduceWhileArray"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_reduce_while_array_effect(
  initial : () -> @ffi.Js,
  predicate : (@ffi.Js) -> Bool,
  f : (@ffi.Js, @ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "reduceWhileArrayEffect"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_reduce_2(
  initial : () -> @ffi.Js,
  f : (@ffi.Js, @ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "reduce"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_reduce_array(
  initial : () -> @ffi.Js,
  f : (@ffi.Js, @ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "reduceArray"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_reduce_effect(
  initial : () -> @ffi.Js,
  f : (@ffi.Js, @ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "reduceEffect"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_find_effect(
  predicate : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "findEffect"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_take_while(refinement : (@ffi.Js) -> Bool) -> @ffi.Js = "takeWhile"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_take_while_filter(filter : Filter) -> @ffi.Js = "takeWhileFilter"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_take_while_effect(
  predicate : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "takeWhileEffect"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_take_while_filter_effect(
  filter : FilterEffect,
) -> @ffi.Js = "takeWhileFilterEffect"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_take_until(predicate : (@ffi.Js) -> Bool) -> @ffi.Js = "takeUntil"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_take_until_effect(
  predicate : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "takeUntilEffect"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_for_each_array(f : (@ffi.Js) -> @ffi.Js) -> @ffi.Js = "forEachArray"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_for_each_while(f : (@ffi.Js) -> @ffi.Js) -> @ffi.Js = "forEachWhile"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_for_each_while_array(
  f : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "forEachWhileArray"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_unwrap(effect : @ffi.Js) -> @ffi.Js = "unwrap"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_summarized(
  self_ : @ffi.Js,
  summary : @ffi.Js,
  f : (@ffi.Js, @ffi.Js) -> @ffi.Js,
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
  key : Key,
  value : @ffi.Js,
) -> @ffi.Js = "provideService"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_or_else(
  self_ : @ffi.Js,
  f : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "orElse"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_catch_cause(
  self_ : @ffi.Js,
  f : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "catchCause"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_on_exit(
  self_ : @ffi.Js,
  f : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "onExit"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_ensuring(self_ : @ffi.Js, effect : @ffi.Js) -> @ffi.Js = "ensuring"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_catch_(
  self_ : @ffi.Js,
  f : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "catch"

///|
#module("effect/Stream")
extern "js" fn ffi_is_stream(u : @ffi.Js) -> Bool = "isStream"

///|
#module("effect/Stream")
extern "js" fn ffi_from_channel(channel : Channel) -> @ffi.Js = "fromChannel"

///|
#module("effect/Stream")
extern "js" fn ffi_service(service : Key) -> @ffi.Js = "service"

///|
#module("effect/Stream")
extern "js" fn ffi_service_option(service : Key) -> @ffi.Js = "serviceOption"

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
extern "js" fn ffi_stream_transform_pull_bracket(
  self_ : @ffi.Js,
  f : StreamF,
) -> @ffi.Js = "transformPullBracket"

///|
#module("effect/Stream")
extern "js" fn ffi_to_channel(stream : @ffi.Js) -> Channel = "toChannel"

///|
#module("effect/Stream")
extern "js" fn ffi_suspend(stream : () -> @ffi.Js) -> @ffi.Js = "suspend"

///|
#module("effect/Stream")
extern "js" fn ffi_fail_sync(evaluate : () -> @ffi.Js) -> @ffi.Js = "failSync"

///|
#module("effect/Stream")
extern "js" fn ffi_fail_cause(cause : @ffi.Js) -> @ffi.Js = "failCause"

///|
#module("effect/Stream")
extern "js" fn ffi_die(defect : @ffi.Js) -> @ffi.Js = "die"

///|
#module("effect/Stream")
extern "js" fn ffi_fail_cause_sync(evaluate : () -> @ffi.Js) -> @ffi.Js = "failCauseSync"

///|
extern "js" fn ffi_opts_stream_options(chunk_size : @ffi.Js) -> @ffi.Js =
  #| (chunkSize) => {
  #|   const _o = {};
  #|   if (chunkSize !== undefined) _o["chunkSize"] = chunkSize;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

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
extern "js" fn ffi_from_queue(queue : Dequeue) -> @ffi.Js = "fromQueue"

///|
#module("effect/Stream")
extern "js" fn ffi_from_pub_sub_take(pubsub : @ffi.Js) -> @ffi.Js = "fromPubSubTake"

///|
#module("effect/Stream")
extern "js" fn ffi_from_readable_stream(options : @ffi.Js) -> @ffi.Js = "fromReadableStream"

///|
#module("effect/Stream")
extern "js" fn ffi_from_async_iterable(
  iterable : AsyncIterable,
  on_error : StreamOnError,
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
  target : EventListener,
  type_ : String,
  options : @ffi.Js,
) -> @ffi.Js = "fromEventListener"

///|
#module("effect/Stream")
extern "js" fn ffi_unwrap(effect : @ffi.Js) -> @ffi.Js = "unwrap"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_scoped(self_ : @ffi.Js) -> @ffi.Js = "scoped"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_as_(self_ : @ffi.Js, value : @ffi.Js) -> @ffi.Js = "as"

///|
extern "js" fn ffi_opts_stream_options_2(
  on_element : (@ffi.Js) -> @ffi.Js,
  on_error : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js =
  #| (onElement, onError) => {
  #|   const _o = {};
  #|   if (onElement !== undefined) _o["onElement"] = onElement;
  #|   if (onError !== undefined) _o["onError"] = onError;
  #|   return _o;
  #| }

///|
#module("effect/Stream")
extern "js" fn ffi_stream_map_both(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "mapBoth"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_map_array(
  self_ : @ffi.Js,
  f : (@ffi.Js, @ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "mapArray"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_map_array_effect(
  self_ : @ffi.Js,
  f : (@ffi.Js, @ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "mapArrayEffect"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_result(self_ : @ffi.Js) -> @ffi.Js = "result"

///|
extern "js" fn ffi_opts_stream_options_3(
  on_element : (@ffi.Js) -> @ffi.Js,
  on_error : (@ffi.Js) -> @ffi.Js,
  concurrency : @ffi.Js,
) -> @ffi.Js =
  #| (onElement, onError, concurrency) => {
  #|   const _o = {};
  #|   if (onElement !== undefined) _o["onElement"] = onElement;
  #|   if (onError !== undefined) _o["onError"] = onError;
  #|   if (concurrency !== undefined) _o["concurrency"] = concurrency;
  #|   return _o;
  #| }

///|
#module("effect/Stream")
extern "js" fn ffi_stream_tap_both(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "tapBoth"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_tap_sink(self_ : @ffi.Js, sink : @ffi.Js) -> @ffi.Js = "tapSink"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_flatten_array(self_ : @ffi.Js) -> @ffi.Js = "flattenArray"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_drain(self_ : @ffi.Js) -> @ffi.Js = "drain"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_drain_fork(
  self_ : @ffi.Js,
  that : @ffi.Js,
) -> @ffi.Js = "drainFork"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_repeat(
  self_ : @ffi.Js,
  schedule : @ffi.Js,
) -> @ffi.Js = "repeat"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_schedule(
  self_ : @ffi.Js,
  schedule : @ffi.Js,
) -> @ffi.Js = "schedule"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_timeout(
  self_ : @ffi.Js,
  duration : @ffi.Js,
) -> @ffi.Js = "timeout"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_timeout_or_else(
  self_ : @ffi.Js,
  options : StreamOptionsHandle,
) -> @ffi.Js = "timeoutOrElse"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_repeat_elements(
  self_ : @ffi.Js,
  schedule : @ffi.Js,
) -> @ffi.Js = "repeatElements"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_forever(self_ : @ffi.Js) -> @ffi.Js = "forever"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_flatten_iterable(self_ : @ffi.Js) -> @ffi.Js = "flattenIterable"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_flatten_take(self_ : @ffi.Js) -> @ffi.Js = "flattenTake"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_merge_effect(
  self_ : @ffi.Js,
  effect : @ffi.Js,
) -> @ffi.Js = "mergeEffect"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_merge_result(
  self_ : @ffi.Js,
  that : @ffi.Js,
) -> @ffi.Js = "mergeResult"

///|
#module("effect/Stream")
extern "js" fn ffi_merge_left(left : @ffi.Js, right : @ffi.Js) -> @ffi.Js = "mergeLeft"

///|
#module("effect/Stream")
extern "js" fn ffi_merge_right(left : @ffi.Js, right : @ffi.Js) -> @ffi.Js = "mergeRight"

///|
extern "js" fn ffi_opts_stream_options_4(
  concurrency : @ffi.Js,
  buffer_size : @ffi.Js,
) -> @ffi.Js =
  #| (concurrency, bufferSize) => {
  #|   const _o = {};
  #|   if (concurrency !== undefined) _o["concurrency"] = concurrency;
  #|   if (bufferSize !== undefined) _o["bufferSize"] = bufferSize;
  #|   return _o;
  #| }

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
  f : (@ffi.Js, @ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "crossWith"

///|
#module("effect/Stream")
extern "js" fn ffi_zip_with_array(
  left : @ffi.Js,
  right : @ffi.Js,
  f : StreamF,
) -> @ffi.Js = "zipWithArray"

///|
#module("effect/Stream")
extern "js" fn ffi_zip_left(left : @ffi.Js, right : @ffi.Js) -> @ffi.Js = "zipLeft"

///|
#module("effect/Stream")
extern "js" fn ffi_zip_right(left : @ffi.Js, right : @ffi.Js) -> @ffi.Js = "zipRight"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_zip_flatten(
  self_ : @ffi.Js,
  that : @ffi.Js,
) -> @ffi.Js = "zipFlatten"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_zip_with_index(self_ : @ffi.Js) -> @ffi.Js = "zipWithIndex"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_zip_with_next(self_ : @ffi.Js) -> @ffi.Js = "zipWithNext"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_zip_with_previous(self_ : @ffi.Js) -> @ffi.Js = "zipWithPrevious"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_zip_with_previous_and_next(
  self_ : @ffi.Js,
) -> @ffi.Js = "zipWithPreviousAndNext"

///|
#module("effect/Stream")
extern "js" fn ffi_zip_latest(left : @ffi.Js, right : @ffi.Js) -> @ffi.Js = "zipLatest"

///|
#module("effect/Stream")
extern "js" fn ffi_zip_latest_with(
  left : @ffi.Js,
  right : @ffi.Js,
  f : (@ffi.Js, @ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "zipLatestWith"

///|
#module("effect/Stream")
extern "js" fn ffi_race(left : @ffi.Js, right : @ffi.Js) -> @ffi.Js = "race"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_filter_effect(
  self_ : @ffi.Js,
  predicate : (@ffi.Js, @ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "filterEffect"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_filter_map_effect(
  self_ : @ffi.Js,
  filter : FilterEffect,
) -> @ffi.Js = "filterMapEffect"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_partition_queue(
  self_ : @ffi.Js,
  filter : Filter,
  options : @ffi.Js,
) -> @ffi.Js = "partitionQueue"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_partition(
  self_ : @ffi.Js,
  filter : Filter,
  options : @ffi.Js,
) -> @ffi.Js = "partition"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_when(self_ : @ffi.Js, test_ : @ffi.Js) -> @ffi.Js = "when"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_peel(self_ : @ffi.Js, sink : @ffi.Js) -> @ffi.Js = "peel"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_buffer_array(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "bufferArray"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_catch_cause(
  self_ : @ffi.Js,
  f : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "catchCause"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_catch_defect(self_ : @ffi.Js, f : StreamF) -> @ffi.Js = "catchDefect"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_tap_cause(
  self_ : @ffi.Js,
  f : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "tapCause"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_tap_defect(self_ : @ffi.Js, f : StreamF) -> @ffi.Js = "tapDefect"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_catch_tags(
  self_ : @ffi.Js,
  cases : @ffi.Js,
  or_else : @ffi.Js,
) -> @ffi.Js = "catchTags"

///|
fn _gen_try_decode_union_none(_raw : @Effect.RawError) -> Error? {
  None
}

///|
fn _gen_try_decode_union_none_js(e : @ffi.Js) -> @ffi.Js {
  if @ffi.ffi_is_mbt_error(e) {
    e
  } else {
    @ffi.js(@Effect.raw_error_or_upstream(e.cast(), _gen_try_decode_union_none))
  }
}

///|
#module("effect/Stream")
extern "js" fn ffi_stream_unwrap_reason(
  self_ : @ffi.Js,
  error_tag : @ffi.Js,
) -> @ffi.Js = "unwrapReason"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_catch_cause_if(
  self_ : @ffi.Js,
  predicate : (@ffi.Js) -> Bool,
  f : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "catchCauseIf"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_or_else_if_empty(
  self_ : @ffi.Js,
  or_else : () -> @ffi.Js,
) -> @ffi.Js = "orElseIfEmpty"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_or_die(self_ : @ffi.Js) -> @ffi.Js = "orDie"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_retry(self_ : @ffi.Js, policy : @ffi.Js) -> @ffi.Js = "retry"

///|
extern "js" fn ffi_opts_stream_options_5(
  prevent_fallback_on_partial_stream : @ffi.Js,
) -> @ffi.Js =
  #| (preventFallbackOnPartialStream) => {
  #|   const _o = {};
  #|   if (preventFallbackOnPartialStream !== undefined) _o["preventFallbackOnPartialStream"] = preventFallbackOnPartialStream;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/Stream")
extern "js" fn ffi_stream_with_execution_plan(
  self_ : @ffi.Js,
  policy : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "withExecutionPlan"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_limit_bytes(
  self_ : @ffi.Js,
  bytes : @ffi.Js,
  on_limit_reached : () -> @ffi.Js,
) -> @ffi.Js = "limitBytes"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_take_right(self_ : @ffi.Js, n : Int32) -> @ffi.Js = "takeRight"

///|
extern "js" fn ffi_opts_stream_options_6(exclude_last : @ffi.Js) -> @ffi.Js =
  #| (excludeLast) => {
  #|   const _o = {};
  #|   if (excludeLast !== undefined) _o["excludeLast"] = excludeLast;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/Stream")
extern "js" fn ffi_stream_take_until(
  self_ : @ffi.Js,
  predicate : (@ffi.Js, @ffi.Js) -> Bool,
  options : @ffi.Js,
) -> @ffi.Js = "takeUntil"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_take_until_effect(
  self_ : @ffi.Js,
  predicate : (@ffi.Js, @ffi.Js) -> @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "takeUntilEffect"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_take_while_filter(
  self_ : @ffi.Js,
  f : Filter,
) -> @ffi.Js = "takeWhileFilter"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_take_while_effect(
  self_ : @ffi.Js,
  predicate : (@ffi.Js, @ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "takeWhileEffect"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_drop_until(
  self_ : @ffi.Js,
  predicate : (@ffi.Js, @ffi.Js) -> Bool,
) -> @ffi.Js = "dropUntil"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_drop_until_effect(
  self_ : @ffi.Js,
  predicate : (@ffi.Js, @ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "dropUntilEffect"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_drop_while_filter(
  self_ : @ffi.Js,
  filter : Filter,
) -> @ffi.Js = "dropWhileFilter"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_drop_while_effect(
  self_ : @ffi.Js,
  predicate : (@ffi.Js, @ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "dropWhileEffect"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_drop_right(self_ : @ffi.Js, n : Int32) -> @ffi.Js = "dropRight"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_rechunk(self_ : @ffi.Js, size : Int32) -> @ffi.Js = "rechunk"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_sliding(
  self_ : @ffi.Js,
  chunk_size : Int32,
) -> @ffi.Js = "sliding"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_sliding_size(
  self_ : @ffi.Js,
  chunk_size : Int32,
  step_size : Int32,
) -> @ffi.Js = "slidingSize"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_split(
  self_ : @ffi.Js,
  refinement : (@ffi.Js) -> Bool,
) -> @ffi.Js = "split"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_combine(
  self_ : @ffi.Js,
  that : @ffi.Js,
  s : () -> @ffi.Js,
  f : StreamF,
) -> @ffi.Js = "combine"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_combine_array(
  self_ : @ffi.Js,
  that : @ffi.Js,
  s : () -> @ffi.Js,
  f : StreamF,
) -> @ffi.Js = "combineArray"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_map_accum(
  self_ : @ffi.Js,
  initial : () -> @ffi.Js,
  f : StreamF,
  options : @ffi.Js,
) -> @ffi.Js = "mapAccum"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_map_accum_array(
  self_ : @ffi.Js,
  initial : () -> @ffi.Js,
  f : StreamF,
  options : @ffi.Js,
) -> @ffi.Js = "mapAccumArray"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_map_accum_effect(
  self_ : @ffi.Js,
  initial : () -> @ffi.Js,
  f : StreamF,
  options : @ffi.Js,
) -> @ffi.Js = "mapAccumEffect"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_map_accum_array_effect(
  self_ : @ffi.Js,
  initial : () -> @ffi.Js,
  f : StreamF,
  options : @ffi.Js,
) -> @ffi.Js = "mapAccumArrayEffect"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_scan_effect(
  self_ : @ffi.Js,
  initial : () -> @ffi.Js,
  f : (@ffi.Js, @ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "scanEffect"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_throttle_effect(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "throttleEffect"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_throttle(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "throttle"

///|
extern "js" fn ffi_opts_stream_options_7(
  buffer_size : @ffi.Js,
  idle_time_to_live : @ffi.Js,
) -> @ffi.Js =
  #| (bufferSize, idleTimeToLive) => {
  #|   const _o = {};
  #|   if (bufferSize !== undefined) _o["bufferSize"] = bufferSize;
  #|   if (idleTimeToLive !== undefined) _o["idleTimeToLive"] = idleTimeToLive;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/Stream")
extern "js" fn ffi_stream_group_by(
  self_ : @ffi.Js,
  f : (@ffi.Js) -> @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "groupBy"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_group_by_key(
  self_ : @ffi.Js,
  f : (@ffi.Js) -> @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "groupByKey"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_group_adjacent_by(
  self_ : @ffi.Js,
  f : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "groupAdjacentBy"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_transduce(self_ : @ffi.Js, sink : @ffi.Js) -> @ffi.Js = "transduce"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_aggregate(self_ : @ffi.Js, sink : @ffi.Js) -> @ffi.Js = "aggregate"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_aggregate_within(
  self_ : @ffi.Js,
  sink : @ffi.Js,
  schedule : @ffi.Js,
) -> @ffi.Js = "aggregateWithin"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_broadcast_n(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "broadcastN"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_broadcast(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "broadcast"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_share(self_ : @ffi.Js, options : @ffi.Js) -> @ffi.Js = "share"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_pipe_through_channel(
  self_ : @ffi.Js,
  channel : Channel,
) -> @ffi.Js = "pipeThroughChannel"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_pipe_through_channel_or_fail(
  self_ : @ffi.Js,
  channel : Channel,
) -> @ffi.Js = "pipeThroughChannelOrFail"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_pipe_through(
  self_ : @ffi.Js,
  sink : @ffi.Js,
) -> @ffi.Js = "pipeThrough"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_collect(self_ : @ffi.Js) -> @ffi.Js = "collect"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_accumulate(self_ : @ffi.Js) -> @ffi.Js = "accumulate"

///|
#module("effect/Stream")
extern "js" fn ffi_changes(self_ : @ffi.Js) -> @ffi.Js = "changes"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_changes_with(
  self_ : @ffi.Js,
  f : (@ffi.Js, @ffi.Js) -> Bool,
) -> @ffi.Js = "changesWith"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_changes_with_effect(
  self_ : @ffi.Js,
  f : (@ffi.Js, @ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "changesWithEffect"

///|
extern "js" fn ffi_opts_stream_options_8(
  start : @ffi.Js,
  middle : @ffi.Js,
  end : @ffi.Js,
) -> @ffi.Js =
  #| (start, middle, end) => {
  #|   const _o = {};
  #|   if (start !== undefined) _o["start"] = start;
  #|   if (middle !== undefined) _o["middle"] = middle;
  #|   if (end !== undefined) _o["end"] = end;
  #|   return _o;
  #| }

///|
#module("effect/Stream")
extern "js" fn ffi_stream_intersperse_affixes(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "intersperseAffixes"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_interleave(
  self_ : @ffi.Js,
  that : @ffi.Js,
) -> @ffi.Js = "interleave"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_interleave_with(
  self_ : @ffi.Js,
  that : @ffi.Js,
  decider : @ffi.Js,
) -> @ffi.Js = "interleaveWith"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_interrupt_when(
  self_ : @ffi.Js,
  effect : @ffi.Js,
) -> @ffi.Js = "interruptWhen"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_halt_when(
  self_ : @ffi.Js,
  effect : @ffi.Js,
) -> @ffi.Js = "haltWhen"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_on_exit(
  self_ : @ffi.Js,
  finalizer : StreamFinalizer,
) -> @ffi.Js = "onExit"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_on_error(
  self_ : @ffi.Js,
  cleanup : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "onError"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_on_start(
  self_ : @ffi.Js,
  on_start : @ffi.Js,
) -> @ffi.Js = "onStart"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_on_first(
  self_ : @ffi.Js,
  on_first : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "onFirst"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_on_end(self_ : @ffi.Js, on_end : @ffi.Js) -> @ffi.Js = "onEnd"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_provide(
  self_ : @ffi.Js,
  layer : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "provide"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_provide_context(
  self_ : @ffi.Js,
  context : @ffi.Js,
) -> @ffi.Js = "provideContext"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_provide_service(
  self_ : @ffi.Js,
  key : Key,
  service : @ffi.Js,
) -> @ffi.Js = "provideService"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_provide_service_effect(
  self_ : @ffi.Js,
  key : Key,
  service : @ffi.Js,
) -> @ffi.Js = "provideServiceEffect"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_update_context(
  self_ : @ffi.Js,
  f : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "updateContext"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_update_service(
  self_ : @ffi.Js,
  key : Key,
  f : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "updateService"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_with_span(
  self_ : @ffi.Js,
  name : String,
  options : @ffi.Js,
) -> @ffi.Js = "withSpan"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_bind(
  self_ : @ffi.Js,
  name : String,
  f : (@ffi.Js) -> @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "bind"

///|
extern "js" fn ffi_opts_stream_options_9(
  concurrency : @ffi.Js,
  buffer_size : @ffi.Js,
  unordered : @ffi.Js,
) -> @ffi.Js =
  #| (concurrency, bufferSize, unordered) => {
  #|   const _o = {};
  #|   if (concurrency !== undefined) _o["concurrency"] = concurrency;
  #|   if (bufferSize !== undefined) _o["bufferSize"] = bufferSize;
  #|   if (unordered !== undefined) _o["unordered"] = unordered;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/Stream")
extern "js" fn ffi_stream_bind_effect(
  self_ : @ffi.Js,
  name : String,
  f : (@ffi.Js) -> @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "bindEffect"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_bind_to(self_ : @ffi.Js, name : String) -> @ffi.Js = "bindTo"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_run_fold_effect(
  self_ : @ffi.Js,
  initial : () -> @ffi.Js,
  f : (@ffi.Js, @ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "runFoldEffect"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_run_for_each_while(
  self_ : @ffi.Js,
  f : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "runForEachWhile"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_run_for_each_array(
  self_ : @ffi.Js,
  f : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "runForEachArray"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_mk_array_buffer(self_ : @ffi.Js) -> @ffi.Js = "mkArrayBuffer"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_mk_uint8_array(self_ : @ffi.Js) -> @ffi.Js = "mkUint8Array"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_to_readable_stream_with(
  self_ : @ffi.Js,
  context : @ffi.Js,
  options : @ffi.Js,
) -> ReadableStream = "toReadableStreamWith"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_to_readable_stream(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> ReadableStream = "toReadableStream"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_to_readable_stream_effect(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "toReadableStreamEffect"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_to_async_iterable_with(
  self_ : @ffi.Js,
  context : @ffi.Js,
) -> AsyncIterable = "toAsyncIterableWith"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_to_async_iterable_effect(self_ : @ffi.Js) -> @ffi.Js = "toAsyncIterableEffect"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_to_async_iterable(self_ : @ffi.Js) -> AsyncIterable = "toAsyncIterable"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_run_into_pub_sub(
  self_ : @ffi.Js,
  pubsub : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "runIntoPubSub"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_to_pub_sub(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "toPubSub"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_to_pub_sub_take(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "toPubSubTake"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_to_queue(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "toQueue"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_let_(
  self_ : @ffi.Js,
  name : String,
  f : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "let"

///|
extern "js" fn ffi_get_dequeue_strategy(self_ : Dequeue) -> @ffi.Js =
  #| (self_) => self_.strategy

///|
extern "js" fn ffi_get_dequeue_capacity(self_ : Dequeue) -> Double =
  #| (self_) => self_.capacity

///|
extern "js" fn ffi_get_dequeue_schedule_running(self_ : Dequeue) -> @ffi.Js =
  #| (self_) => self_.scheduleRunning
