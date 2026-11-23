// Generated FFI declarations by scripts/gen-effect.mjs for State. Do not edit.

///|
#module("effect/Cache")
extern "js" fn ffi_cache_make_with(
  lookup : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "makeWith"

///|
#module("effect/Cache")
extern "js" fn ffi_cache_get_option(self_ : @ffi.Js, key : @ffi.Js) -> @ffi.Js = "getOption"

///|
#module("effect/Cache")
extern "js" fn ffi_cache_get_success(self_ : @ffi.Js, key : @ffi.Js) -> @ffi.Js = "getSuccess"

///|
#module("effect/Cache")
extern "js" fn ffi_cache_invalidate_when(
  self_ : @ffi.Js,
  key : @ffi.Js,
  f : @ffi.Js,
) -> @ffi.Js = "invalidateWhen"

///|
#module("effect/Cache")
extern "js" fn ffi_cache_refresh(self_ : @ffi.Js, key : @ffi.Js) -> @ffi.Js = "refresh"

///|
#module("effect/Cache")
extern "js" fn ffi_cache_keys(self_ : @ffi.Js) -> @ffi.Js = "keys"

///|
#module("effect/Cache")
extern "js" fn ffi_cache_values(self_ : @ffi.Js) -> @ffi.Js = "values"

///|
#module("effect/Cache")
extern "js" fn ffi_cache_entries(self_ : @ffi.Js) -> @ffi.Js = "entries"

///|
#module("effect/Deferred")
extern "js" fn ffi_deferred_is_deferred(u : @ffi.Js) -> @ffi.Js = "isDeferred"

///|
#module("effect/Deferred")
extern "js" fn ffi_deferred_make_unsafe() -> @ffi.Js = "makeUnsafe"

///|
#module("effect/Deferred")
extern "js" fn ffi_deferred_complete(
  self_ : @ffi.Js,
  effect : @ffi.Js,
) -> @ffi.Js = "complete"

///|
#module("effect/Deferred")
extern "js" fn ffi_deferred_complete_with(
  self_ : @ffi.Js,
  effect : @ffi.Js,
) -> @ffi.Js = "completeWith"

///|
#module("effect/Deferred")
extern "js" fn ffi_deferred_done(self_ : @ffi.Js, exit : @ffi.Js) -> @ffi.Js = "done"

///|
#module("effect/Deferred")
extern "js" fn ffi_deferred_fail_sync(
  self_ : @ffi.Js,
  evaluate : @ffi.Js,
) -> @ffi.Js = "failSync"

///|
#module("effect/Deferred")
extern "js" fn ffi_deferred_fail_cause(
  self_ : @ffi.Js,
  cause : @ffi.Js,
) -> @ffi.Js = "failCause"

///|
#module("effect/Deferred")
extern "js" fn ffi_deferred_fail_cause_sync(
  self_ : @ffi.Js,
  evaluate : @ffi.Js,
) -> @ffi.Js = "failCauseSync"

///|
#module("effect/Deferred")
extern "js" fn ffi_deferred_die(self_ : @ffi.Js, defect : @ffi.Js) -> @ffi.Js = "die"

///|
#module("effect/Deferred")
extern "js" fn ffi_deferred_die_sync(
  self_ : @ffi.Js,
  evaluate : @ffi.Js,
) -> @ffi.Js = "dieSync"

///|
#module("effect/Deferred")
extern "js" fn ffi_deferred_interrupt(self_ : @ffi.Js) -> @ffi.Js = "interrupt"

///|
#module("effect/Deferred")
extern "js" fn ffi_deferred_interrupt_with(
  self_ : @ffi.Js,
  fiber_id : @ffi.Js,
) -> @ffi.Js = "interruptWith"

///|
#module("effect/Deferred")
extern "js" fn ffi_deferred_is_done_unsafe(self_ : @ffi.Js) -> @ffi.Js = "isDoneUnsafe"

///|
#module("effect/Deferred")
extern "js" fn ffi_deferred_poll(self_ : @ffi.Js) -> @ffi.Js = "poll"

///|
#module("effect/Deferred")
extern "js" fn ffi_deferred_sync(
  self_ : @ffi.Js,
  evaluate : @ffi.Js,
) -> @ffi.Js = "sync"

///|
#module("effect/Deferred")
extern "js" fn ffi_deferred_done_unsafe(
  self_ : @ffi.Js,
  effect : @ffi.Js,
) -> @ffi.Js = "doneUnsafe"

///|
#module("effect/Deferred")
extern "js" fn ffi_deferred_into(
  self_ : @ffi.Js,
  deferred : @ffi.Js,
) -> @ffi.Js = "into"

///|
#module("effect/FiberMap")
extern "js" fn ffi_fiber_map_is_fiber_map(u : @ffi.Js) -> @ffi.Js = "isFiberMap"

///|
#module("effect/FiberMap")
extern "js" fn ffi_fiber_map_make_runtime() -> @ffi.Js = "makeRuntime"

///|
#module("effect/FiberMap")
extern "js" fn ffi_fiber_map_make_runtime_promise() -> @ffi.Js = "makeRuntimePromise"

///|
#module("effect/FiberMap")
extern "js" fn ffi_fiber_map_set_unsafe(
  self_ : @ffi.Js,
  key : @ffi.Js,
  fiber : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "setUnsafe"

///|
#module("effect/FiberMap")
extern "js" fn ffi_fiber_map_set(
  self_ : @ffi.Js,
  key : @ffi.Js,
  fiber : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "set"

///|
#module("effect/FiberMap")
extern "js" fn ffi_fiber_map_get_unsafe(
  self_ : @ffi.Js,
  key : @ffi.Js,
) -> @ffi.Js = "getUnsafe"

///|
#module("effect/FiberMap")
extern "js" fn ffi_fiber_map_get(self_ : @ffi.Js, key : @ffi.Js) -> @ffi.Js = "get"

///|
#module("effect/FiberMap")
extern "js" fn ffi_fiber_map_has_unsafe(
  self_ : @ffi.Js,
  key : @ffi.Js,
) -> @ffi.Js = "hasUnsafe"

///|
#module("effect/FiberMap")
extern "js" fn ffi_fiber_map_runtime(self_ : @ffi.Js) -> @ffi.Js = "runtime"

///|
#module("effect/FiberMap")
extern "js" fn ffi_fiber_map_runtime_promise(self_ : @ffi.Js) -> @ffi.Js = "runtimePromise"

///|
#module("effect/FiberSet")
extern "js" fn ffi_fiber_set_is_fiber_set(u : @ffi.Js) -> @ffi.Js = "isFiberSet"

///|
#module("effect/FiberSet")
extern "js" fn ffi_fiber_set_make_runtime() -> @ffi.Js = "makeRuntime"

///|
#module("effect/FiberSet")
extern "js" fn ffi_fiber_set_make_runtime_promise() -> @ffi.Js = "makeRuntimePromise"

///|
#module("effect/FiberSet")
extern "js" fn ffi_fiber_set_add_unsafe(
  self_ : @ffi.Js,
  fiber : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "addUnsafe"

///|
#module("effect/FiberSet")
extern "js" fn ffi_fiber_set_add(
  self_ : @ffi.Js,
  fiber : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "add"

///|
#module("effect/FiberSet")
extern "js" fn ffi_fiber_set_runtime(self_ : @ffi.Js) -> @ffi.Js = "runtime"

///|
#module("effect/FiberSet")
extern "js" fn ffi_fiber_set_runtime_promise(self_ : @ffi.Js) -> @ffi.Js = "runtimePromise"

///|
#module("effect/Latch")
extern "js" fn ffi_latch_make_unsafe(open_ : @ffi.Js) -> @ffi.Js = "makeUnsafe"

///|
#module("effect/Latch")
extern "js" fn ffi_latch_open_unsafe(self_ : @ffi.Js) -> @ffi.Js = "openUnsafe"

///|
#module("effect/Latch")
extern "js" fn ffi_latch_release(self_ : @ffi.Js) -> @ffi.Js = "release"

///|
#module("effect/Latch")
extern "js" fn ffi_latch_close_unsafe(self_ : @ffi.Js) -> @ffi.Js = "closeUnsafe"

///|
#module("effect/PartitionedSemaphore")
extern "js" fn ffi_partitioned_semaphore_make_unsafe(
  options : @ffi.Js,
) -> @ffi.Js = "makeUnsafe"

///|
#module("effect/PartitionedSemaphore")
extern "js" fn ffi_partitioned_semaphore_make(options : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/PartitionedSemaphore")
extern "js" fn ffi_partitioned_semaphore_available(self_ : @ffi.Js) -> @ffi.Js = "available"

///|
#module("effect/PartitionedSemaphore")
extern "js" fn ffi_partitioned_semaphore_capacity(self_ : @ffi.Js) -> @ffi.Js = "capacity"

///|
#module("effect/PartitionedSemaphore")
extern "js" fn ffi_partitioned_semaphore_take(
  self_ : @ffi.Js,
  key : @ffi.Js,
  permits : @ffi.Js,
) -> @ffi.Js = "take"

///|
#module("effect/PartitionedSemaphore")
extern "js" fn ffi_partitioned_semaphore_release(
  self_ : @ffi.Js,
  permits : @ffi.Js,
) -> @ffi.Js = "release"

///|
#module("effect/PartitionedSemaphore")
extern "js" fn ffi_partitioned_semaphore_with_permits(
  self_ : @ffi.Js,
  key : @ffi.Js,
  permits : @ffi.Js,
  effect : @ffi.Js,
) -> @ffi.Js = "withPermits"

///|
#module("effect/PartitionedSemaphore")
extern "js" fn ffi_partitioned_semaphore_with_permit(
  self_ : @ffi.Js,
  key : @ffi.Js,
  effect : @ffi.Js,
) -> @ffi.Js = "withPermit"

///|
#module("effect/PartitionedSemaphore")
extern "js" fn ffi_partitioned_semaphore_with_permits_if_available(
  self_ : @ffi.Js,
  permits : @ffi.Js,
  effect : @ffi.Js,
) -> @ffi.Js = "withPermitsIfAvailable"

///|
#module("effect/Pool")
extern "js" fn ffi_pool_is_pool(u : @ffi.Js) -> @ffi.Js = "isPool"

///|
#module("effect/Pool")
extern "js" fn ffi_pool_make_with_ttl(options : @ffi.Js) -> @ffi.Js = "makeWithTTL"

///|
#module("effect/Pool")
extern "js" fn ffi_pool_make_with_strategy(options : @ffi.Js) -> @ffi.Js = "makeWithStrategy"

///|
#module("effect/Pool")
extern "js" fn ffi_pool_use_(self_ : @ffi.Js, f : @ffi.Js) -> @ffi.Js = "use"

///|
#module("effect/Pool")
extern "js" fn ffi_pool_reserve(self_ : @ffi.Js, item : @ffi.Js) -> @ffi.Js = "reserve"

///|
#module("effect/Pool")
extern "js" fn ffi_pool_stats(self_ : @ffi.Js) -> @ffi.Js = "stats"

///|
#module("effect/PubSub")
extern "js" fn ffi_pub_sub_is_pub_sub(u : @ffi.Js) -> @ffi.Js = "isPubSub"

///|
#module("effect/PubSub")
extern "js" fn ffi_pub_sub_make(options : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/PubSub")
extern "js" fn ffi_pub_sub_make_atomic_bounded(capacity : @ffi.Js) -> @ffi.Js = "makeAtomicBounded"

///|
#module("effect/PubSub")
extern "js" fn ffi_pub_sub_make_atomic_unbounded(options : @ffi.Js) -> @ffi.Js = "makeAtomicUnbounded"

///|
#module("effect/PubSub")
extern "js" fn ffi_pub_sub_capacity(self_ : @ffi.Js) -> @ffi.Js = "capacity"

///|
#module("effect/PubSub")
extern "js" fn ffi_pub_sub_size_unsafe(self_ : @ffi.Js) -> @ffi.Js = "sizeUnsafe"

///|
#module("effect/PubSub")
extern "js" fn ffi_pub_sub_is_full(self_ : @ffi.Js) -> @ffi.Js = "isFull"

///|
#module("effect/PubSub")
extern "js" fn ffi_pub_sub_is_empty(self_ : @ffi.Js) -> @ffi.Js = "isEmpty"

///|
#module("effect/PubSub")
extern "js" fn ffi_pub_sub_end_unsafe(
  self_ : @ffi.Js,
  value : @ffi.Js,
) -> @ffi.Js = "endUnsafe"

///|
#module("effect/PubSub")
extern "js" fn ffi_pub_sub_is_shutdown(self_ : @ffi.Js) -> @ffi.Js = "isShutdown"

///|
#module("effect/PubSub")
extern "js" fn ffi_pub_sub_is_shutdown_unsafe(self_ : @ffi.Js) -> @ffi.Js = "isShutdownUnsafe"

///|
#module("effect/PubSub")
extern "js" fn ffi_pub_sub_await_shutdown(self_ : @ffi.Js) -> @ffi.Js = "awaitShutdown"

///|
#module("effect/PubSub")
extern "js" fn ffi_pub_sub_publish_unsafe(
  self_ : @ffi.Js,
  value : @ffi.Js,
) -> @ffi.Js = "publishUnsafe"

///|
#module("effect/PubSub")
extern "js" fn ffi_pub_sub_take_all(self_ : @ffi.Js) -> @ffi.Js = "takeAll"

///|
#module("effect/PubSub")
extern "js" fn ffi_pub_sub_take_up_to(
  self_ : @ffi.Js,
  max : @ffi.Js,
) -> @ffi.Js = "takeUpTo"

///|
#module("effect/PubSub")
extern "js" fn ffi_pub_sub_take_between(
  self_ : @ffi.Js,
  min : @ffi.Js,
  max : @ffi.Js,
) -> @ffi.Js = "takeBetween"

///|
#module("effect/PubSub")
extern "js" fn ffi_pub_sub_remaining(self_ : @ffi.Js) -> @ffi.Js = "remaining"

///|
#module("effect/PubSub")
extern "js" fn ffi_pub_sub_remaining_unsafe(self_ : @ffi.Js) -> @ffi.Js = "remainingUnsafe"

///|
#module("effect/Queue")
extern "js" fn ffi_queue_is_queue(u : @ffi.Js) -> @ffi.Js = "isQueue"

///|
#module("effect/Queue")
extern "js" fn ffi_queue_is_enqueue(u : @ffi.Js) -> @ffi.Js = "isEnqueue"

///|
#module("effect/Queue")
extern "js" fn ffi_queue_is_dequeue(u : @ffi.Js) -> @ffi.Js = "isDequeue"

///|
#module("effect/Queue")
extern "js" fn ffi_queue_as_enqueue(self_ : @ffi.Js) -> @ffi.Js = "asEnqueue"

///|
#module("effect/Queue")
extern "js" fn ffi_queue_as_dequeue(self_ : @ffi.Js) -> @ffi.Js = "asDequeue"

///|
#module("effect/Queue")
extern "js" fn ffi_queue_make(options : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/Queue")
extern "js" fn ffi_queue_sliding(capacity : @ffi.Js) -> @ffi.Js = "sliding"

///|
#module("effect/Queue")
extern "js" fn ffi_queue_dropping(capacity : @ffi.Js) -> @ffi.Js = "dropping"

///|
#module("effect/Queue")
extern "js" fn ffi_queue_offer_unsafe(
  self_ : @ffi.Js,
  message : @ffi.Js,
) -> @ffi.Js = "offerUnsafe"

///|
#module("effect/Queue")
extern "js" fn ffi_queue_offer_all_unsafe(
  self_ : @ffi.Js,
  messages : @ffi.Js,
) -> @ffi.Js = "offerAllUnsafe"

///|
#module("effect/Queue")
extern "js" fn ffi_queue_fail(self_ : @ffi.Js, error : @ffi.Js) -> @ffi.Js = "fail"

///|
#module("effect/Queue")
extern "js" fn ffi_queue_fail_cause(
  self_ : @ffi.Js,
  cause : @ffi.Js,
) -> @ffi.Js = "failCause"

///|
#module("effect/Queue")
extern "js" fn ffi_queue_fail_cause_unsafe(
  self_ : @ffi.Js,
  cause : @ffi.Js,
) -> @ffi.Js = "failCauseUnsafe"

///|
#module("effect/Queue")
extern "js" fn ffi_queue_end_unsafe(self_ : @ffi.Js) -> @ffi.Js = "endUnsafe"

///|
#module("effect/Queue")
extern "js" fn ffi_queue_interrupt(self_ : @ffi.Js) -> @ffi.Js = "interrupt"

///|
#module("effect/Queue")
extern "js" fn ffi_queue_shutdown(self_ : @ffi.Js) -> @ffi.Js = "shutdown"

///|
#module("effect/Queue")
extern "js" fn ffi_queue_shutdown_unsafe(self_ : @ffi.Js) -> @ffi.Js = "shutdownUnsafe"

///|
#module("effect/Queue")
extern "js" fn ffi_queue_take_all(self_ : @ffi.Js) -> @ffi.Js = "takeAll"

///|
#module("effect/Queue")
extern "js" fn ffi_queue_collect(self_ : @ffi.Js) -> @ffi.Js = "collect"

///|
#module("effect/Queue")
extern "js" fn ffi_queue_take_n(self_ : @ffi.Js, n : @ffi.Js) -> @ffi.Js = "takeN"

///|
#module("effect/Queue")
extern "js" fn ffi_queue_take_between(
  self_ : @ffi.Js,
  min : @ffi.Js,
  max : @ffi.Js,
) -> @ffi.Js = "takeBetween"

///|
#module("effect/Queue")
extern "js" fn ffi_queue_poll(self_ : @ffi.Js) -> @ffi.Js = "poll"

///|
#module("effect/Queue")
extern "js" fn ffi_queue_peek(self_ : @ffi.Js) -> @ffi.Js = "peek"

///|
#module("effect/Queue")
extern "js" fn ffi_queue_flush_unsafe(self_ : @ffi.Js) -> @ffi.Js = "flushUnsafe"

///|
#module("effect/Queue")
extern "js" fn ffi_queue_flush(self_ : @ffi.Js) -> @ffi.Js = "flush"

///|
#module("effect/Queue")
extern "js" fn ffi_queue_size_unsafe(self_ : @ffi.Js) -> @ffi.Js = "sizeUnsafe"

///|
#module("effect/Queue")
extern "js" fn ffi_queue_is_full_unsafe(self_ : @ffi.Js) -> @ffi.Js = "isFullUnsafe"

///|
#module("effect/Queue")
extern "js" fn ffi_queue_into(effect : @ffi.Js, self_ : @ffi.Js) -> @ffi.Js = "into"

///|
#module("effect/Queue")
extern "js" fn ffi_queue_await_(self_ : @ffi.Js) -> @ffi.Js = "await"

///|
#module("effect/Ref")
extern "js" fn ffi_ref_make_unsafe(value : @ffi.Js) -> @ffi.Js = "makeUnsafe"

///|
#module("effect/Ref")
extern "js" fn ffi_ref_get_and_update_some(
  self_ : @ffi.Js,
  pf : @ffi.Js,
) -> @ffi.Js = "getAndUpdateSome"

///|
#module("effect/Ref")
extern "js" fn ffi_ref_set_and_get(self_ : @ffi.Js, value : @ffi.Js) -> @ffi.Js = "setAndGet"

///|
#module("effect/Ref")
extern "js" fn ffi_ref_modify_some(self_ : @ffi.Js, pf : @ffi.Js) -> @ffi.Js = "modifySome"

///|
#module("effect/Ref")
extern "js" fn ffi_ref_update_some(self_ : @ffi.Js, f : @ffi.Js) -> @ffi.Js = "updateSome"

///|
#module("effect/Ref")
extern "js" fn ffi_ref_update_some_and_get(
  self_ : @ffi.Js,
  pf : @ffi.Js,
) -> @ffi.Js = "updateSomeAndGet"

///|
#module("effect/Ref")
extern "js" fn ffi_ref_get_unsafe(self_ : @ffi.Js) -> @ffi.Js = "getUnsafe"

///|
#module("effect/ScopedCache")
extern "js" fn ffi_scoped_cache_make_with(options : @ffi.Js) -> @ffi.Js = "makeWith"

///|
#module("effect/ScopedCache")
extern "js" fn ffi_scoped_cache_make(options : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/ScopedCache")
extern "js" fn ffi_scoped_cache_get(self_ : @ffi.Js, key : @ffi.Js) -> @ffi.Js = "get"

///|
#module("effect/ScopedCache")
extern "js" fn ffi_scoped_cache_get_option(
  self_ : @ffi.Js,
  key : @ffi.Js,
) -> @ffi.Js = "getOption"

///|
#module("effect/ScopedCache")
extern "js" fn ffi_scoped_cache_get_success(
  self_ : @ffi.Js,
  key : @ffi.Js,
) -> @ffi.Js = "getSuccess"

///|
#module("effect/ScopedCache")
extern "js" fn ffi_scoped_cache_set(
  self_ : @ffi.Js,
  key : @ffi.Js,
  value : @ffi.Js,
) -> @ffi.Js = "set"

///|
#module("effect/ScopedCache")
extern "js" fn ffi_scoped_cache_has(self_ : @ffi.Js, key : @ffi.Js) -> @ffi.Js = "has"

///|
#module("effect/ScopedCache")
extern "js" fn ffi_scoped_cache_invalidate(
  self_ : @ffi.Js,
  key : @ffi.Js,
) -> @ffi.Js = "invalidate"

///|
#module("effect/ScopedCache")
extern "js" fn ffi_scoped_cache_invalidate_when(
  self_ : @ffi.Js,
  key : @ffi.Js,
  f : @ffi.Js,
) -> @ffi.Js = "invalidateWhen"

///|
#module("effect/ScopedCache")
extern "js" fn ffi_scoped_cache_refresh(
  self_ : @ffi.Js,
  key : @ffi.Js,
) -> @ffi.Js = "refresh"

///|
#module("effect/ScopedCache")
extern "js" fn ffi_scoped_cache_invalidate_all(self_ : @ffi.Js) -> @ffi.Js = "invalidateAll"

///|
#module("effect/ScopedCache")
extern "js" fn ffi_scoped_cache_size(self_ : @ffi.Js) -> @ffi.Js = "size"

///|
#module("effect/ScopedCache")
extern "js" fn ffi_scoped_cache_keys(self_ : @ffi.Js) -> @ffi.Js = "keys"

///|
#module("effect/ScopedCache")
extern "js" fn ffi_scoped_cache_values(self_ : @ffi.Js) -> @ffi.Js = "values"

///|
#module("effect/ScopedCache")
extern "js" fn ffi_scoped_cache_entries(self_ : @ffi.Js) -> @ffi.Js = "entries"

///|
#module("effect/Semaphore")
extern "js" fn ffi_semaphore_make_unsafe(permits : @ffi.Js) -> @ffi.Js = "makeUnsafe"

///|
#module("effect/Semaphore")
extern "js" fn ffi_semaphore_resize(
  self_ : @ffi.Js,
  permits : @ffi.Js,
) -> @ffi.Js = "resize"

///|
#module("effect/Semaphore")
extern "js" fn ffi_semaphore_with_permit(
  self_ : @ffi.Js,
  effect : @ffi.Js,
) -> @ffi.Js = "withPermit"

///|
#module("effect/Semaphore")
extern "js" fn ffi_semaphore_with_permits_if_available(
  self_ : @ffi.Js,
  permits : @ffi.Js,
  effect : @ffi.Js,
) -> @ffi.Js = "withPermitsIfAvailable"

///|
#module("effect/Semaphore")
extern "js" fn ffi_semaphore_take(
  self_ : @ffi.Js,
  permits : @ffi.Js,
) -> @ffi.Js = "take"

///|
#module("effect/Semaphore")
extern "js" fn ffi_semaphore_take_scoped(
  self_ : @ffi.Js,
  permits : @ffi.Js,
) -> @ffi.Js = "takeScoped"

///|
#module("effect/Semaphore")
extern "js" fn ffi_semaphore_take_if_available(
  self_ : @ffi.Js,
  permits : @ffi.Js,
) -> @ffi.Js = "takeIfAvailable"

///|
#module("effect/Semaphore")
extern "js" fn ffi_semaphore_release(
  self_ : @ffi.Js,
  permits : @ffi.Js,
) -> @ffi.Js = "release"

///|
#module("effect/Semaphore")
extern "js" fn ffi_semaphore_release_all(self_ : @ffi.Js) -> @ffi.Js = "releaseAll"

///|
#module("effect/SubscriptionRef")
extern "js" fn ffi_subscription_ref_is_subscription_ref(u : @ffi.Js) -> @ffi.Js = "isSubscriptionRef"

///|
#module("effect/SubscriptionRef")
extern "js" fn ffi_subscription_ref_changes(self_ : @ffi.Js) -> @ffi.Js = "changes"

///|
#module("effect/SubscriptionRef")
extern "js" fn ffi_subscription_ref_get_unsafe(self_ : @ffi.Js) -> @ffi.Js = "getUnsafe"

///|
#module("effect/SubscriptionRef")
extern "js" fn ffi_subscription_ref_get_and_set(
  self_ : @ffi.Js,
  value : @ffi.Js,
) -> @ffi.Js = "getAndSet"

///|
#module("effect/SubscriptionRef")
extern "js" fn ffi_subscription_ref_get_and_update_effect(
  self_ : @ffi.Js,
  update : @ffi.Js,
) -> @ffi.Js = "getAndUpdateEffect"

///|
#module("effect/SubscriptionRef")
extern "js" fn ffi_subscription_ref_get_and_update_some(
  self_ : @ffi.Js,
  update : @ffi.Js,
) -> @ffi.Js = "getAndUpdateSome"

///|
#module("effect/SubscriptionRef")
extern "js" fn ffi_subscription_ref_get_and_update_some_effect(
  self_ : @ffi.Js,
  update : @ffi.Js,
) -> @ffi.Js = "getAndUpdateSomeEffect"

///|
#module("effect/SubscriptionRef")
extern "js" fn ffi_subscription_ref_modify_effect(
  self_ : @ffi.Js,
  modify : @ffi.Js,
) -> @ffi.Js = "modifyEffect"

///|
#module("effect/SubscriptionRef")
extern "js" fn ffi_subscription_ref_modify_some(
  self_ : @ffi.Js,
  modify : @ffi.Js,
) -> @ffi.Js = "modifySome"

///|
#module("effect/SubscriptionRef")
extern "js" fn ffi_subscription_ref_modify_some_effect(
  self_ : @ffi.Js,
  modify : @ffi.Js,
) -> @ffi.Js = "modifySomeEffect"

///|
#module("effect/SubscriptionRef")
extern "js" fn ffi_subscription_ref_set_and_get(
  self_ : @ffi.Js,
  value : @ffi.Js,
) -> @ffi.Js = "setAndGet"

///|
#module("effect/SubscriptionRef")
extern "js" fn ffi_subscription_ref_update_effect(
  self_ : @ffi.Js,
  update : @ffi.Js,
) -> @ffi.Js = "updateEffect"

///|
#module("effect/SubscriptionRef")
extern "js" fn ffi_subscription_ref_update_and_get(
  self_ : @ffi.Js,
  update : @ffi.Js,
) -> @ffi.Js = "updateAndGet"

///|
#module("effect/SubscriptionRef")
extern "js" fn ffi_subscription_ref_update_and_get_effect(
  self_ : @ffi.Js,
  update : @ffi.Js,
) -> @ffi.Js = "updateAndGetEffect"

///|
#module("effect/SubscriptionRef")
extern "js" fn ffi_subscription_ref_update_some(
  self_ : @ffi.Js,
  update : @ffi.Js,
) -> @ffi.Js = "updateSome"

///|
#module("effect/SubscriptionRef")
extern "js" fn ffi_subscription_ref_update_some_effect(
  self_ : @ffi.Js,
  update : @ffi.Js,
) -> @ffi.Js = "updateSomeEffect"

///|
#module("effect/SubscriptionRef")
extern "js" fn ffi_subscription_ref_update_some_and_get(
  self_ : @ffi.Js,
  update : @ffi.Js,
) -> @ffi.Js = "updateSomeAndGet"

///|
#module("effect/SubscriptionRef")
extern "js" fn ffi_subscription_ref_update_some_and_get_effect(
  self_ : @ffi.Js,
  update : @ffi.Js,
) -> @ffi.Js = "updateSomeAndGetEffect"

///|
#module("effect/SynchronizedRef")
extern "js" fn ffi_synchronized_ref_make_unsafe(value : @ffi.Js) -> @ffi.Js = "makeUnsafe"

///|
#module("effect/SynchronizedRef")
extern "js" fn ffi_synchronized_ref_get_unsafe(self_ : @ffi.Js) -> @ffi.Js = "getUnsafe"

///|
#module("effect/SynchronizedRef")
extern "js" fn ffi_synchronized_ref_get_and_set(
  self_ : @ffi.Js,
  value : @ffi.Js,
) -> @ffi.Js = "getAndSet"

///|
#module("effect/SynchronizedRef")
extern "js" fn ffi_synchronized_ref_get_and_update_effect(
  self_ : @ffi.Js,
  f : @ffi.Js,
) -> @ffi.Js = "getAndUpdateEffect"

///|
#module("effect/SynchronizedRef")
extern "js" fn ffi_synchronized_ref_get_and_update_some(
  self_ : @ffi.Js,
  pf : @ffi.Js,
) -> @ffi.Js = "getAndUpdateSome"

///|
#module("effect/SynchronizedRef")
extern "js" fn ffi_synchronized_ref_get_and_update_some_effect(
  self_ : @ffi.Js,
  pf : @ffi.Js,
) -> @ffi.Js = "getAndUpdateSomeEffect"

///|
#module("effect/SynchronizedRef")
extern "js" fn ffi_synchronized_ref_modify_some(
  self_ : @ffi.Js,
  pf : @ffi.Js,
) -> @ffi.Js = "modifySome"

///|
#module("effect/SynchronizedRef")
extern "js" fn ffi_synchronized_ref_modify_some_effect(
  self_ : @ffi.Js,
  pf : @ffi.Js,
) -> @ffi.Js = "modifySomeEffect"

///|
#module("effect/SynchronizedRef")
extern "js" fn ffi_synchronized_ref_set_and_get(
  self_ : @ffi.Js,
  value : @ffi.Js,
) -> @ffi.Js = "setAndGet"

///|
#module("effect/SynchronizedRef")
extern "js" fn ffi_synchronized_ref_update_and_get(
  self_ : @ffi.Js,
  f : @ffi.Js,
) -> @ffi.Js = "updateAndGet"

///|
#module("effect/SynchronizedRef")
extern "js" fn ffi_synchronized_ref_update_and_get_effect(
  self_ : @ffi.Js,
  f : @ffi.Js,
) -> @ffi.Js = "updateAndGetEffect"

///|
#module("effect/SynchronizedRef")
extern "js" fn ffi_synchronized_ref_update_some(
  self_ : @ffi.Js,
  f : @ffi.Js,
) -> @ffi.Js = "updateSome"

///|
#module("effect/SynchronizedRef")
extern "js" fn ffi_synchronized_ref_update_some_effect(
  self_ : @ffi.Js,
  pf : @ffi.Js,
) -> @ffi.Js = "updateSomeEffect"

///|
#module("effect/SynchronizedRef")
extern "js" fn ffi_synchronized_ref_update_some_and_get(
  self_ : @ffi.Js,
  pf : @ffi.Js,
) -> @ffi.Js = "updateSomeAndGet"

///|
#module("effect/SynchronizedRef")
extern "js" fn ffi_synchronized_ref_update_some_and_get_effect(
  self_ : @ffi.Js,
  pf : @ffi.Js,
) -> @ffi.Js = "updateSomeAndGetEffect"

///|
#module("effect/TxChunk")
extern "js" fn ffi_tx_chunk_make(initial : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/TxChunk")
extern "js" fn ffi_tx_chunk_empty() -> @ffi.Js = "empty"

///|
#module("effect/TxChunk")
extern "js" fn ffi_tx_chunk_from_iterable(iterable : @ffi.Js) -> @ffi.Js = "fromIterable"

///|
#module("effect/TxChunk")
extern "js" fn ffi_tx_chunk_make_unsafe(ref_ : @ffi.Js) -> @ffi.Js = "makeUnsafe"

///|
#module("effect/TxChunk")
extern "js" fn ffi_tx_chunk_is_tx_chunk(u : @ffi.Js) -> @ffi.Js = "isTxChunk"

///|
#module("effect/TxChunk")
extern "js" fn ffi_tx_chunk_modify(self_ : @ffi.Js, f : @ffi.Js) -> @ffi.Js = "modify"

///|
#module("effect/TxChunk")
extern "js" fn ffi_tx_chunk_update(self_ : @ffi.Js, f : @ffi.Js) -> @ffi.Js = "update"

///|
#module("effect/TxChunk")
extern "js" fn ffi_tx_chunk_get(self_ : @ffi.Js) -> @ffi.Js = "get"

///|
#module("effect/TxChunk")
extern "js" fn ffi_tx_chunk_set(self_ : @ffi.Js, chunk : @ffi.Js) -> @ffi.Js = "set"

///|
#module("effect/TxChunk")
extern "js" fn ffi_tx_chunk_append(
  self_ : @ffi.Js,
  element : @ffi.Js,
) -> @ffi.Js = "append"

///|
#module("effect/TxChunk")
extern "js" fn ffi_tx_chunk_prepend(
  self_ : @ffi.Js,
  element : @ffi.Js,
) -> @ffi.Js = "prepend"

///|
#module("effect/TxChunk")
extern "js" fn ffi_tx_chunk_size(self_ : @ffi.Js) -> @ffi.Js = "size"

///|
#module("effect/TxChunk")
extern "js" fn ffi_tx_chunk_is_empty(self_ : @ffi.Js) -> @ffi.Js = "isEmpty"

///|
#module("effect/TxChunk")
extern "js" fn ffi_tx_chunk_is_non_empty(self_ : @ffi.Js) -> @ffi.Js = "isNonEmpty"

///|
#module("effect/TxChunk")
extern "js" fn ffi_tx_chunk_take(self_ : @ffi.Js, n : @ffi.Js) -> @ffi.Js = "take"

///|
#module("effect/TxChunk")
extern "js" fn ffi_tx_chunk_drop(self_ : @ffi.Js, n : @ffi.Js) -> @ffi.Js = "drop"

///|
#module("effect/TxChunk")
extern "js" fn ffi_tx_chunk_slice(
  self_ : @ffi.Js,
  start : @ffi.Js,
  end : @ffi.Js,
) -> @ffi.Js = "slice"

///|
#module("effect/TxChunk")
extern "js" fn ffi_tx_chunk_map(self_ : @ffi.Js, f : @ffi.Js) -> @ffi.Js = "map"

///|
#module("effect/TxChunk")
extern "js" fn ffi_tx_chunk_filter(
  self_ : @ffi.Js,
  refinement : @ffi.Js,
) -> @ffi.Js = "filter"

///|
#module("effect/TxChunk")
extern "js" fn ffi_tx_chunk_append_all(
  self_ : @ffi.Js,
  other : @ffi.Js,
) -> @ffi.Js = "appendAll"

///|
#module("effect/TxChunk")
extern "js" fn ffi_tx_chunk_prepend_all(
  self_ : @ffi.Js,
  other : @ffi.Js,
) -> @ffi.Js = "prependAll"

///|
#module("effect/TxChunk")
extern "js" fn ffi_tx_chunk_concat(self_ : @ffi.Js, other : @ffi.Js) -> @ffi.Js = "concat"

///|
#module("effect/TxDeferred")
extern "js" fn ffi_tx_deferred_make() -> @ffi.Js = "make"

///|
#module("effect/TxDeferred")
extern "js" fn ffi_tx_deferred_poll(self_ : @ffi.Js) -> @ffi.Js = "poll"

///|
#module("effect/TxDeferred")
extern "js" fn ffi_tx_deferred_done(
  self_ : @ffi.Js,
  result : @ffi.Js,
) -> @ffi.Js = "done"

///|
#module("effect/TxDeferred")
extern "js" fn ffi_tx_deferred_succeed(
  self_ : @ffi.Js,
  value : @ffi.Js,
) -> @ffi.Js = "succeed"

///|
#module("effect/TxDeferred")
extern "js" fn ffi_tx_deferred_fail(
  self_ : @ffi.Js,
  error : @ffi.Js,
) -> @ffi.Js = "fail"

///|
#module("effect/TxDeferred")
extern "js" fn ffi_tx_deferred_is_tx_deferred(u : @ffi.Js) -> @ffi.Js = "isTxDeferred"

///|
#module("effect/TxDeferred")
extern "js" fn ffi_tx_deferred_await_(self_ : @ffi.Js) -> @ffi.Js = "await"

///|
#module("effect/TxHashMap")
extern "js" fn ffi_tx_hash_map_empty() -> @ffi.Js = "empty"

///|
#module("effect/TxHashMap")
extern "js" fn ffi_tx_hash_map_from_iterable(entries : @ffi.Js) -> @ffi.Js = "fromIterable"

///|
#module("effect/TxHashMap")
extern "js" fn ffi_tx_hash_map_get(self_ : @ffi.Js, key : @ffi.Js) -> @ffi.Js = "get"

///|
#module("effect/TxHashMap")
extern "js" fn ffi_tx_hash_map_set(
  self_ : @ffi.Js,
  key : @ffi.Js,
  value : @ffi.Js,
) -> @ffi.Js = "set"

///|
#module("effect/TxHashMap")
extern "js" fn ffi_tx_hash_map_has(self_ : @ffi.Js, key : @ffi.Js) -> @ffi.Js = "has"

///|
#module("effect/TxHashMap")
extern "js" fn ffi_tx_hash_map_remove(
  self_ : @ffi.Js,
  key : @ffi.Js,
) -> @ffi.Js = "remove"

///|
#module("effect/TxHashMap")
extern "js" fn ffi_tx_hash_map_clear(self_ : @ffi.Js) -> @ffi.Js = "clear"

///|
#module("effect/TxHashMap")
extern "js" fn ffi_tx_hash_map_size(self_ : @ffi.Js) -> @ffi.Js = "size"

///|
#module("effect/TxHashMap")
extern "js" fn ffi_tx_hash_map_is_empty(self_ : @ffi.Js) -> @ffi.Js = "isEmpty"

///|
#module("effect/TxHashMap")
extern "js" fn ffi_tx_hash_map_is_non_empty(self_ : @ffi.Js) -> @ffi.Js = "isNonEmpty"

///|
#module("effect/TxHashMap")
extern "js" fn ffi_tx_hash_map_modify(
  self_ : @ffi.Js,
  key : @ffi.Js,
  f : @ffi.Js,
) -> @ffi.Js = "modify"

///|
#module("effect/TxHashMap")
extern "js" fn ffi_tx_hash_map_modify_at(
  self_ : @ffi.Js,
  key : @ffi.Js,
  f : @ffi.Js,
) -> @ffi.Js = "modifyAt"

///|
#module("effect/TxHashMap")
extern "js" fn ffi_tx_hash_map_keys(self_ : @ffi.Js) -> @ffi.Js = "keys"

///|
#module("effect/TxHashMap")
extern "js" fn ffi_tx_hash_map_values(self_ : @ffi.Js) -> @ffi.Js = "values"

///|
#module("effect/TxHashMap")
extern "js" fn ffi_tx_hash_map_entries(self_ : @ffi.Js) -> @ffi.Js = "entries"

///|
#module("effect/TxHashMap")
extern "js" fn ffi_tx_hash_map_snapshot(self_ : @ffi.Js) -> @ffi.Js = "snapshot"

///|
#module("effect/TxHashMap")
extern "js" fn ffi_tx_hash_map_union(
  self_ : @ffi.Js,
  other : @ffi.Js,
) -> @ffi.Js = "union"

///|
#module("effect/TxHashMap")
extern "js" fn ffi_tx_hash_map_remove_many(
  self_ : @ffi.Js,
  keys : @ffi.Js,
) -> @ffi.Js = "removeMany"

///|
#module("effect/TxHashMap")
extern "js" fn ffi_tx_hash_map_set_many(
  self_ : @ffi.Js,
  entries : @ffi.Js,
) -> @ffi.Js = "setMany"

///|
#module("effect/TxHashMap")
extern "js" fn ffi_tx_hash_map_is_tx_hash_map(value : @ffi.Js) -> @ffi.Js = "isTxHashMap"

///|
#module("effect/TxHashMap")
extern "js" fn ffi_tx_hash_map_get_hash(
  self_ : @ffi.Js,
  key : @ffi.Js,
  hash : @ffi.Js,
) -> @ffi.Js = "getHash"

///|
#module("effect/TxHashMap")
extern "js" fn ffi_tx_hash_map_has_hash(
  self_ : @ffi.Js,
  key : @ffi.Js,
  hash : @ffi.Js,
) -> @ffi.Js = "hasHash"

///|
#module("effect/TxHashMap")
extern "js" fn ffi_tx_hash_map_map(self_ : @ffi.Js, f : @ffi.Js) -> @ffi.Js = "map"

///|
#module("effect/TxHashMap")
extern "js" fn ffi_tx_hash_map_filter(
  self_ : @ffi.Js,
  predicate : @ffi.Js,
) -> @ffi.Js = "filter"

///|
#module("effect/TxHashMap")
extern "js" fn ffi_tx_hash_map_reduce(
  self_ : @ffi.Js,
  zero : @ffi.Js,
  f : @ffi.Js,
) -> @ffi.Js = "reduce"

///|
#module("effect/TxHashMap")
extern "js" fn ffi_tx_hash_map_filter_map(
  self_ : @ffi.Js,
  f : @ffi.Js,
) -> @ffi.Js = "filterMap"

///|
#module("effect/TxHashMap")
extern "js" fn ffi_tx_hash_map_has_by(
  self_ : @ffi.Js,
  predicate : @ffi.Js,
) -> @ffi.Js = "hasBy"

///|
#module("effect/TxHashMap")
extern "js" fn ffi_tx_hash_map_find_first(
  self_ : @ffi.Js,
  predicate : @ffi.Js,
) -> @ffi.Js = "findFirst"

///|
#module("effect/TxHashMap")
extern "js" fn ffi_tx_hash_map_some(
  self_ : @ffi.Js,
  predicate : @ffi.Js,
) -> @ffi.Js = "some"

///|
#module("effect/TxHashMap")
extern "js" fn ffi_tx_hash_map_every(
  self_ : @ffi.Js,
  predicate : @ffi.Js,
) -> @ffi.Js = "every"

///|
#module("effect/TxHashMap")
extern "js" fn ffi_tx_hash_map_for_each(
  self_ : @ffi.Js,
  f : @ffi.Js,
) -> @ffi.Js = "forEach"

///|
#module("effect/TxHashMap")
extern "js" fn ffi_tx_hash_map_flat_map(
  self_ : @ffi.Js,
  f : @ffi.Js,
) -> @ffi.Js = "flatMap"

///|
#module("effect/TxHashMap")
extern "js" fn ffi_tx_hash_map_compact(self_ : @ffi.Js) -> @ffi.Js = "compact"

///|
#module("effect/TxHashMap")
extern "js" fn ffi_tx_hash_map_to_entries(self_ : @ffi.Js) -> @ffi.Js = "toEntries"

///|
#module("effect/TxHashMap")
extern "js" fn ffi_tx_hash_map_to_values(self_ : @ffi.Js) -> @ffi.Js = "toValues"

///|
#module("effect/TxHashSet")
extern "js" fn ffi_tx_hash_set_empty() -> @ffi.Js = "empty"

///|
#module("effect/TxHashSet")
extern "js" fn ffi_tx_hash_set_from_iterable(values : @ffi.Js) -> @ffi.Js = "fromIterable"

///|
#module("effect/TxHashSet")
extern "js" fn ffi_tx_hash_set_from_hash_set(hash_set : @ffi.Js) -> @ffi.Js = "fromHashSet"

///|
#module("effect/TxHashSet")
extern "js" fn ffi_tx_hash_set_is_tx_hash_set(u : @ffi.Js) -> @ffi.Js = "isTxHashSet"

///|
#module("effect/TxHashSet")
extern "js" fn ffi_tx_hash_set_add(self_ : @ffi.Js, value : @ffi.Js) -> @ffi.Js = "add"

///|
#module("effect/TxHashSet")
extern "js" fn ffi_tx_hash_set_remove(
  self_ : @ffi.Js,
  value : @ffi.Js,
) -> @ffi.Js = "remove"

///|
#module("effect/TxHashSet")
extern "js" fn ffi_tx_hash_set_has(self_ : @ffi.Js, value : @ffi.Js) -> @ffi.Js = "has"

///|
#module("effect/TxHashSet")
extern "js" fn ffi_tx_hash_set_size(self_ : @ffi.Js) -> @ffi.Js = "size"

///|
#module("effect/TxHashSet")
extern "js" fn ffi_tx_hash_set_is_empty(self_ : @ffi.Js) -> @ffi.Js = "isEmpty"

///|
#module("effect/TxHashSet")
extern "js" fn ffi_tx_hash_set_is_non_empty(self_ : @ffi.Js) -> @ffi.Js = "isNonEmpty"

///|
#module("effect/TxHashSet")
extern "js" fn ffi_tx_hash_set_clear(self_ : @ffi.Js) -> @ffi.Js = "clear"

///|
#module("effect/TxHashSet")
extern "js" fn ffi_tx_hash_set_union(
  self_ : @ffi.Js,
  that : @ffi.Js,
) -> @ffi.Js = "union"

///|
#module("effect/TxHashSet")
extern "js" fn ffi_tx_hash_set_intersection(
  self_ : @ffi.Js,
  that : @ffi.Js,
) -> @ffi.Js = "intersection"

///|
#module("effect/TxHashSet")
extern "js" fn ffi_tx_hash_set_difference(
  self_ : @ffi.Js,
  that : @ffi.Js,
) -> @ffi.Js = "difference"

///|
#module("effect/TxHashSet")
extern "js" fn ffi_tx_hash_set_is_subset(
  self_ : @ffi.Js,
  that : @ffi.Js,
) -> @ffi.Js = "isSubset"

///|
#module("effect/TxHashSet")
extern "js" fn ffi_tx_hash_set_some(
  self_ : @ffi.Js,
  predicate : @ffi.Js,
) -> @ffi.Js = "some"

///|
#module("effect/TxHashSet")
extern "js" fn ffi_tx_hash_set_every(
  self_ : @ffi.Js,
  predicate : @ffi.Js,
) -> @ffi.Js = "every"

///|
#module("effect/TxHashSet")
extern "js" fn ffi_tx_hash_set_map(self_ : @ffi.Js, f : @ffi.Js) -> @ffi.Js = "map"

///|
#module("effect/TxHashSet")
extern "js" fn ffi_tx_hash_set_filter(
  self_ : @ffi.Js,
  refinement : @ffi.Js,
) -> @ffi.Js = "filter"

///|
#module("effect/TxHashSet")
extern "js" fn ffi_tx_hash_set_reduce(
  self_ : @ffi.Js,
  zero : @ffi.Js,
  f : @ffi.Js,
) -> @ffi.Js = "reduce"

///|
#module("effect/TxHashSet")
extern "js" fn ffi_tx_hash_set_to_hash_set(self_ : @ffi.Js) -> @ffi.Js = "toHashSet"

///|
#module("effect/TxPriorityQueue")
extern "js" fn ffi_tx_priority_queue_empty(order : @ffi.Js) -> @ffi.Js = "empty"

///|
#module("effect/TxPriorityQueue")
extern "js" fn ffi_tx_priority_queue_from_iterable(
  order : @ffi.Js,
  iterable : @ffi.Js,
) -> @ffi.Js = "fromIterable"

///|
#module("effect/TxPriorityQueue")
extern "js" fn ffi_tx_priority_queue_make(order : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/TxPriorityQueue")
extern "js" fn ffi_tx_priority_queue_size(self_ : @ffi.Js) -> @ffi.Js = "size"

///|
#module("effect/TxPriorityQueue")
extern "js" fn ffi_tx_priority_queue_is_empty(self_ : @ffi.Js) -> @ffi.Js = "isEmpty"

///|
#module("effect/TxPriorityQueue")
extern "js" fn ffi_tx_priority_queue_is_non_empty(self_ : @ffi.Js) -> @ffi.Js = "isNonEmpty"

///|
#module("effect/TxPriorityQueue")
extern "js" fn ffi_tx_priority_queue_peek(self_ : @ffi.Js) -> @ffi.Js = "peek"

///|
#module("effect/TxPriorityQueue")
extern "js" fn ffi_tx_priority_queue_peek_option(self_ : @ffi.Js) -> @ffi.Js = "peekOption"

///|
#module("effect/TxPriorityQueue")
extern "js" fn ffi_tx_priority_queue_offer(
  self_ : @ffi.Js,
  value : @ffi.Js,
) -> @ffi.Js = "offer"

///|
#module("effect/TxPriorityQueue")
extern "js" fn ffi_tx_priority_queue_offer_all(
  self_ : @ffi.Js,
  values : @ffi.Js,
) -> @ffi.Js = "offerAll"

///|
#module("effect/TxPriorityQueue")
extern "js" fn ffi_tx_priority_queue_take(self_ : @ffi.Js) -> @ffi.Js = "take"

///|
#module("effect/TxPriorityQueue")
extern "js" fn ffi_tx_priority_queue_take_all(self_ : @ffi.Js) -> @ffi.Js = "takeAll"

///|
#module("effect/TxPriorityQueue")
extern "js" fn ffi_tx_priority_queue_take_option(self_ : @ffi.Js) -> @ffi.Js = "takeOption"

///|
#module("effect/TxPriorityQueue")
extern "js" fn ffi_tx_priority_queue_take_up_to(
  self_ : @ffi.Js,
  n : @ffi.Js,
) -> @ffi.Js = "takeUpTo"

///|
#module("effect/TxPriorityQueue")
extern "js" fn ffi_tx_priority_queue_remove_if(
  self_ : @ffi.Js,
  predicate : @ffi.Js,
) -> @ffi.Js = "removeIf"

///|
#module("effect/TxPriorityQueue")
extern "js" fn ffi_tx_priority_queue_retain_if(
  self_ : @ffi.Js,
  predicate : @ffi.Js,
) -> @ffi.Js = "retainIf"

///|
#module("effect/TxPriorityQueue")
extern "js" fn ffi_tx_priority_queue_to_array(self_ : @ffi.Js) -> @ffi.Js = "toArray"

///|
#module("effect/TxPriorityQueue")
extern "js" fn ffi_tx_priority_queue_is_tx_priority_queue(
  u : @ffi.Js,
) -> @ffi.Js = "isTxPriorityQueue"

///|
#module("effect/TxPubSub")
extern "js" fn ffi_tx_pub_sub_bounded(capacity : @ffi.Js) -> @ffi.Js = "bounded"

///|
#module("effect/TxPubSub")
extern "js" fn ffi_tx_pub_sub_dropping(capacity : @ffi.Js) -> @ffi.Js = "dropping"

///|
#module("effect/TxPubSub")
extern "js" fn ffi_tx_pub_sub_sliding(capacity : @ffi.Js) -> @ffi.Js = "sliding"

///|
#module("effect/TxPubSub")
extern "js" fn ffi_tx_pub_sub_unbounded() -> @ffi.Js = "unbounded"

///|
#module("effect/TxPubSub")
extern "js" fn ffi_tx_pub_sub_capacity(self_ : @ffi.Js) -> @ffi.Js = "capacity"

///|
#module("effect/TxPubSub")
extern "js" fn ffi_tx_pub_sub_size(self_ : @ffi.Js) -> @ffi.Js = "size"

///|
#module("effect/TxPubSub")
extern "js" fn ffi_tx_pub_sub_is_empty(self_ : @ffi.Js) -> @ffi.Js = "isEmpty"

///|
#module("effect/TxPubSub")
extern "js" fn ffi_tx_pub_sub_is_non_empty(self_ : @ffi.Js) -> @ffi.Js = "isNonEmpty"

///|
#module("effect/TxPubSub")
extern "js" fn ffi_tx_pub_sub_is_full(self_ : @ffi.Js) -> @ffi.Js = "isFull"

///|
#module("effect/TxPubSub")
extern "js" fn ffi_tx_pub_sub_is_shutdown(self_ : @ffi.Js) -> @ffi.Js = "isShutdown"

///|
#module("effect/TxPubSub")
extern "js" fn ffi_tx_pub_sub_publish(
  self_ : @ffi.Js,
  value : @ffi.Js,
) -> @ffi.Js = "publish"

///|
#module("effect/TxPubSub")
extern "js" fn ffi_tx_pub_sub_publish_all(
  self_ : @ffi.Js,
  values : @ffi.Js,
) -> @ffi.Js = "publishAll"

///|
#module("effect/TxPubSub")
extern "js" fn ffi_tx_pub_sub_subscribe(self_ : @ffi.Js) -> @ffi.Js = "subscribe"

///|
#module("effect/TxPubSub")
extern "js" fn ffi_tx_pub_sub_acquire_subscriber(self_ : @ffi.Js) -> @ffi.Js = "acquireSubscriber"

///|
#module("effect/TxPubSub")
extern "js" fn ffi_tx_pub_sub_release_subscriber(
  self_ : @ffi.Js,
  queue : @ffi.Js,
) -> @ffi.Js = "releaseSubscriber"

///|
#module("effect/TxPubSub")
extern "js" fn ffi_tx_pub_sub_shutdown(self_ : @ffi.Js) -> @ffi.Js = "shutdown"

///|
#module("effect/TxPubSub")
extern "js" fn ffi_tx_pub_sub_await_shutdown(self_ : @ffi.Js) -> @ffi.Js = "awaitShutdown"

///|
#module("effect/TxPubSub")
extern "js" fn ffi_tx_pub_sub_is_tx_pub_sub(u : @ffi.Js) -> @ffi.Js = "isTxPubSub"

///|
#module("effect/TxQueue")
extern "js" fn ffi_tx_queue_is_tx_enqueue(u : @ffi.Js) -> @ffi.Js = "isTxEnqueue"

///|
#module("effect/TxQueue")
extern "js" fn ffi_tx_queue_is_tx_dequeue(u : @ffi.Js) -> @ffi.Js = "isTxDequeue"

///|
#module("effect/TxQueue")
extern "js" fn ffi_tx_queue_is_tx_queue(u : @ffi.Js) -> @ffi.Js = "isTxQueue"

///|
#module("effect/TxQueue")
extern "js" fn ffi_tx_queue_bounded(capacity : @ffi.Js) -> @ffi.Js = "bounded"

///|
#module("effect/TxQueue")
extern "js" fn ffi_tx_queue_unbounded() -> @ffi.Js = "unbounded"

///|
#module("effect/TxQueue")
extern "js" fn ffi_tx_queue_dropping(capacity : @ffi.Js) -> @ffi.Js = "dropping"

///|
#module("effect/TxQueue")
extern "js" fn ffi_tx_queue_sliding(capacity : @ffi.Js) -> @ffi.Js = "sliding"

///|
#module("effect/TxQueue")
extern "js" fn ffi_tx_queue_offer(self_ : @ffi.Js, value : @ffi.Js) -> @ffi.Js = "offer"

///|
#module("effect/TxQueue")
extern "js" fn ffi_tx_queue_offer_all(
  self_ : @ffi.Js,
  values : @ffi.Js,
) -> @ffi.Js = "offerAll"

///|
#module("effect/TxQueue")
extern "js" fn ffi_tx_queue_take(self_ : @ffi.Js) -> @ffi.Js = "take"

///|
#module("effect/TxQueue")
extern "js" fn ffi_tx_queue_poll(self_ : @ffi.Js) -> @ffi.Js = "poll"

///|
#module("effect/TxQueue")
extern "js" fn ffi_tx_queue_take_all(self_ : @ffi.Js) -> @ffi.Js = "takeAll"

///|
#module("effect/TxQueue")
extern "js" fn ffi_tx_queue_take_n(self_ : @ffi.Js, n : @ffi.Js) -> @ffi.Js = "takeN"

///|
#module("effect/TxQueue")
extern "js" fn ffi_tx_queue_take_between(
  self_ : @ffi.Js,
  min : @ffi.Js,
  max : @ffi.Js,
) -> @ffi.Js = "takeBetween"

///|
#module("effect/TxQueue")
extern "js" fn ffi_tx_queue_peek(self_ : @ffi.Js) -> @ffi.Js = "peek"

///|
#module("effect/TxQueue")
extern "js" fn ffi_tx_queue_size(self_ : @ffi.Js) -> @ffi.Js = "size"

///|
#module("effect/TxQueue")
extern "js" fn ffi_tx_queue_is_empty(self_ : @ffi.Js) -> @ffi.Js = "isEmpty"

///|
#module("effect/TxQueue")
extern "js" fn ffi_tx_queue_is_non_empty(self_ : @ffi.Js) -> @ffi.Js = "isNonEmpty"

///|
#module("effect/TxQueue")
extern "js" fn ffi_tx_queue_is_full(self_ : @ffi.Js) -> @ffi.Js = "isFull"

///|
#module("effect/TxQueue")
extern "js" fn ffi_tx_queue_interrupt(self_ : @ffi.Js) -> @ffi.Js = "interrupt"

///|
#module("effect/TxQueue")
extern "js" fn ffi_tx_queue_fail(self_ : @ffi.Js, error : @ffi.Js) -> @ffi.Js = "fail"

///|
#module("effect/TxQueue")
extern "js" fn ffi_tx_queue_fail_cause(
  self_ : @ffi.Js,
  cause : @ffi.Js,
) -> @ffi.Js = "failCause"

///|
#module("effect/TxQueue")
extern "js" fn ffi_tx_queue_end(self_ : @ffi.Js) -> @ffi.Js = "end"

///|
#module("effect/TxQueue")
extern "js" fn ffi_tx_queue_clear(self_ : @ffi.Js) -> @ffi.Js = "clear"

///|
#module("effect/TxQueue")
extern "js" fn ffi_tx_queue_shutdown(self_ : @ffi.Js) -> @ffi.Js = "shutdown"

///|
#module("effect/TxQueue")
extern "js" fn ffi_tx_queue_is_open(self_ : @ffi.Js) -> @ffi.Js = "isOpen"

///|
#module("effect/TxQueue")
extern "js" fn ffi_tx_queue_is_closing(self_ : @ffi.Js) -> @ffi.Js = "isClosing"

///|
#module("effect/TxQueue")
extern "js" fn ffi_tx_queue_is_done(self_ : @ffi.Js) -> @ffi.Js = "isDone"

///|
#module("effect/TxQueue")
extern "js" fn ffi_tx_queue_is_shutdown(self_ : @ffi.Js) -> @ffi.Js = "isShutdown"

///|
#module("effect/TxQueue")
extern "js" fn ffi_tx_queue_await_completion(self_ : @ffi.Js) -> @ffi.Js = "awaitCompletion"

///|
#module("effect/TxReentrantLock")
extern "js" fn ffi_tx_reentrant_lock_make() -> @ffi.Js = "make"

///|
#module("effect/TxReentrantLock")
extern "js" fn ffi_tx_reentrant_lock_acquire_read(self_ : @ffi.Js) -> @ffi.Js = "acquireRead"

///|
#module("effect/TxReentrantLock")
extern "js" fn ffi_tx_reentrant_lock_acquire_write(self_ : @ffi.Js) -> @ffi.Js = "acquireWrite"

///|
#module("effect/TxReentrantLock")
extern "js" fn ffi_tx_reentrant_lock_release_read(self_ : @ffi.Js) -> @ffi.Js = "releaseRead"

///|
#module("effect/TxReentrantLock")
extern "js" fn ffi_tx_reentrant_lock_release_write(self_ : @ffi.Js) -> @ffi.Js = "releaseWrite"

///|
#module("effect/TxReentrantLock")
extern "js" fn ffi_tx_reentrant_lock_read_lock(self_ : @ffi.Js) -> @ffi.Js = "readLock"

///|
#module("effect/TxReentrantLock")
extern "js" fn ffi_tx_reentrant_lock_write_lock(self_ : @ffi.Js) -> @ffi.Js = "writeLock"

///|
#module("effect/TxReentrantLock")
extern "js" fn ffi_tx_reentrant_lock_with_read_lock(
  self_ : @ffi.Js,
  effect : @ffi.Js,
) -> @ffi.Js = "withReadLock"

///|
#module("effect/TxReentrantLock")
extern "js" fn ffi_tx_reentrant_lock_with_write_lock(
  self_ : @ffi.Js,
  effect : @ffi.Js,
) -> @ffi.Js = "withWriteLock"

///|
#module("effect/TxReentrantLock")
extern "js" fn ffi_tx_reentrant_lock_with_lock(
  self_ : @ffi.Js,
  effect : @ffi.Js,
) -> @ffi.Js = "withLock"

///|
#module("effect/TxReentrantLock")
extern "js" fn ffi_tx_reentrant_lock_read_locks(self_ : @ffi.Js) -> @ffi.Js = "readLocks"

///|
#module("effect/TxReentrantLock")
extern "js" fn ffi_tx_reentrant_lock_write_locks(self_ : @ffi.Js) -> @ffi.Js = "writeLocks"

///|
#module("effect/TxReentrantLock")
extern "js" fn ffi_tx_reentrant_lock_locked(self_ : @ffi.Js) -> @ffi.Js = "locked"

///|
#module("effect/TxReentrantLock")
extern "js" fn ffi_tx_reentrant_lock_read_locked(self_ : @ffi.Js) -> @ffi.Js = "readLocked"

///|
#module("effect/TxReentrantLock")
extern "js" fn ffi_tx_reentrant_lock_write_locked(self_ : @ffi.Js) -> @ffi.Js = "writeLocked"

///|
#module("effect/TxReentrantLock")
extern "js" fn ffi_tx_reentrant_lock_is_tx_reentrant_lock(
  u : @ffi.Js,
) -> @ffi.Js = "isTxReentrantLock"

///|
#module("effect/TxRef")
extern "js" fn ffi_tx_ref_make_unsafe(initial : @ffi.Js) -> @ffi.Js = "makeUnsafe"

///|
#module("effect/TxSemaphore")
extern "js" fn ffi_tx_semaphore_make(permits : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/TxSemaphore")
extern "js" fn ffi_tx_semaphore_available(self_ : @ffi.Js) -> @ffi.Js = "available"

///|
#module("effect/TxSemaphore")
extern "js" fn ffi_tx_semaphore_capacity(self_ : @ffi.Js) -> @ffi.Js = "capacity"

///|
#module("effect/TxSemaphore")
extern "js" fn ffi_tx_semaphore_acquire(self_ : @ffi.Js) -> @ffi.Js = "acquire"

///|
#module("effect/TxSemaphore")
extern "js" fn ffi_tx_semaphore_acquire_n(
  self_ : @ffi.Js,
  n : @ffi.Js,
) -> @ffi.Js = "acquireN"

///|
#module("effect/TxSemaphore")
extern "js" fn ffi_tx_semaphore_try_acquire(self_ : @ffi.Js) -> @ffi.Js = "tryAcquire"

///|
#module("effect/TxSemaphore")
extern "js" fn ffi_tx_semaphore_try_acquire_n(
  self_ : @ffi.Js,
  n : @ffi.Js,
) -> @ffi.Js = "tryAcquireN"

///|
#module("effect/TxSemaphore")
extern "js" fn ffi_tx_semaphore_release(self_ : @ffi.Js) -> @ffi.Js = "release"

///|
#module("effect/TxSemaphore")
extern "js" fn ffi_tx_semaphore_release_n(
  self_ : @ffi.Js,
  n : @ffi.Js,
) -> @ffi.Js = "releaseN"

///|
#module("effect/TxSemaphore")
extern "js" fn ffi_tx_semaphore_with_permit(
  self_ : @ffi.Js,
  effect : @ffi.Js,
) -> @ffi.Js = "withPermit"

///|
#module("effect/TxSemaphore")
extern "js" fn ffi_tx_semaphore_with_permits(
  self_ : @ffi.Js,
  n : @ffi.Js,
  effect : @ffi.Js,
) -> @ffi.Js = "withPermits"

///|
#module("effect/TxSemaphore")
extern "js" fn ffi_tx_semaphore_with_permit_scoped(self_ : @ffi.Js) -> @ffi.Js = "withPermitScoped"

///|
#module("effect/TxSemaphore")
extern "js" fn ffi_tx_semaphore_is_tx_semaphore(u : @ffi.Js) -> @ffi.Js = "isTxSemaphore"

///|
#module("effect/TxSubscriptionRef")
extern "js" fn ffi_tx_subscription_ref_make(value : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/TxSubscriptionRef")
extern "js" fn ffi_tx_subscription_ref_get(self_ : @ffi.Js) -> @ffi.Js = "get"

///|
#module("effect/TxSubscriptionRef")
extern "js" fn ffi_tx_subscription_ref_modify(
  self_ : @ffi.Js,
  f : @ffi.Js,
) -> @ffi.Js = "modify"

///|
#module("effect/TxSubscriptionRef")
extern "js" fn ffi_tx_subscription_ref_set(
  self_ : @ffi.Js,
  value : @ffi.Js,
) -> @ffi.Js = "set"

///|
#module("effect/TxSubscriptionRef")
extern "js" fn ffi_tx_subscription_ref_update(
  self_ : @ffi.Js,
  f : @ffi.Js,
) -> @ffi.Js = "update"

///|
#module("effect/TxSubscriptionRef")
extern "js" fn ffi_tx_subscription_ref_get_and_set(
  self_ : @ffi.Js,
  value : @ffi.Js,
) -> @ffi.Js = "getAndSet"

///|
#module("effect/TxSubscriptionRef")
extern "js" fn ffi_tx_subscription_ref_get_and_update(
  self_ : @ffi.Js,
  f : @ffi.Js,
) -> @ffi.Js = "getAndUpdate"

///|
#module("effect/TxSubscriptionRef")
extern "js" fn ffi_tx_subscription_ref_update_and_get(
  self_ : @ffi.Js,
  f : @ffi.Js,
) -> @ffi.Js = "updateAndGet"

///|
#module("effect/TxSubscriptionRef")
extern "js" fn ffi_tx_subscription_ref_changes(self_ : @ffi.Js) -> @ffi.Js = "changes"

///|
#module("effect/TxSubscriptionRef")
extern "js" fn ffi_tx_subscription_ref_changes_stream(
  self_ : @ffi.Js,
) -> @ffi.Js = "changesStream"

///|
#module("effect/TxSubscriptionRef")
extern "js" fn ffi_tx_subscription_ref_is_tx_subscription_ref(
  u : @ffi.Js,
) -> @ffi.Js = "isTxSubscriptionRef"
