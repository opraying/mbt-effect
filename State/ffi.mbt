///|
#module("effect/Ref")
extern "js" fn ffi_ref_get_and_update(
  ref_ : @ffi.Js,
  f : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "getAndUpdate"

///|
#module("effect/SubscriptionRef")
extern "js" fn ffi_sub_make(value : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/SubscriptionRef")
extern "js" fn ffi_sub_get(ref_ : @ffi.Js) -> @ffi.Js = "get"

///|
#module("effect/SubscriptionRef")
extern "js" fn ffi_sub_set(ref_ : @ffi.Js, value : @ffi.Js) -> @ffi.Js = "set"

///|
#module("effect/SubscriptionRef")
extern "js" fn ffi_sub_update(
  ref_ : @ffi.Js,
  f : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "update"

///|
#module("effect/SubscriptionRef")
extern "js" fn ffi_sub_modify(
  ref_ : @ffi.Js,
  f : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "modify"

///|
#module("effect/SubscriptionRef")
extern "js" fn ffi_sub_get_and_update(
  ref_ : @ffi.Js,
  f : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "getAndUpdate"

///|
#module("effect/SynchronizedRef")
extern "js" fn ffi_sync_make(value : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/SynchronizedRef")
extern "js" fn ffi_sync_get(ref_ : @ffi.Js) -> @ffi.Js = "get"

///|
#module("effect/SynchronizedRef")
extern "js" fn ffi_sync_set(ref_ : @ffi.Js, value : @ffi.Js) -> @ffi.Js = "set"

///|
#module("effect/SynchronizedRef")
extern "js" fn ffi_sync_update(
  ref_ : @ffi.Js,
  f : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "update"

///|
#module("effect/SynchronizedRef")
extern "js" fn ffi_sync_modify(
  ref_ : @ffi.Js,
  f : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "modify"

///|
#module("effect/SynchronizedRef")
extern "js" fn ffi_sync_update_effect(
  ref_ : @ffi.Js,
  f : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "updateEffect"

///|
#module("effect/SynchronizedRef")
extern "js" fn ffi_sync_modify_effect(
  ref_ : @ffi.Js,
  f : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "modifyEffect"

///|
#module("effect/SynchronizedRef")
extern "js" fn ffi_sync_get_and_update(
  ref_ : @ffi.Js,
  f : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "getAndUpdate"

// ---- Queue extensions -----------------------------------------------------------

///|
#module("effect/Queue")
extern "js" fn ffi_queue_offer_all(
  queue : @ffi.Js,
  values : FixedArray[@ffi.Js],
) -> @ffi.Js = "offerAll"

///|
extern "js" fn ffi_js_array_empty(arr : @ffi.Js) -> Bool =
  #| (arr) => arr.length === 0

///|
#module("effect/Queue")
extern "js" fn ffi_queue_clear(queue : @ffi.Js) -> @ffi.Js = "clear"

///|
#module("effect/Queue")
extern "js" fn ffi_queue_take_unsafe(queue : @ffi.Js) -> @ffi.Js = "takeUnsafe"

///|
extern "js" fn ffi_queue_take_up_to_sync(
  queue : @ffi.Js,
  max : Int32,
  take_one : (@ffi.Js) -> @ffi.Js,
) -> FixedArray[@ffi.Js] =
  #| (queue, max, takeOne) => {
  #|   const out = [];
  #|   for (let i = 0; i < max; i++) {
  #|     const r = takeOne(queue);
  #|     if (!r || r._tag !== "Success") break;
  #|     out.push(r.value);
  #|   }
  #|   return out;
  #| }

///|
#module("effect/Queue")
extern "js" fn ffi_queue_is_full(queue : @ffi.Js) -> @ffi.Js = "isFull"

///|
extern "js" fn ffi_queue_has_finite_capacity(queue : @ffi.Js) -> Bool =
  #| (q) => Number.isFinite(q.capacity)

///|
extern "js" fn ffi_queue_capacity_int(queue : @ffi.Js) -> Int32 =
  #| (q) => q.capacity | 0

// ---- PubSub ---------------------------------------------------------------------

///|
#module("effect/PubSub")
extern "js" fn ffi_pubsub_bounded(capacity : Int32) -> @ffi.Js = "bounded"

///|
#module("effect/PubSub")
extern "js" fn ffi_pubsub_unbounded() -> @ffi.Js = "unbounded"

///|
#module("effect/PubSub")
extern "js" fn ffi_pubsub_sliding(capacity : Int32) -> @ffi.Js = "sliding"

///|
#module("effect/PubSub")
extern "js" fn ffi_pubsub_dropping(capacity : Int32) -> @ffi.Js = "dropping"

///|
#module("effect/PubSub")
extern "js" fn ffi_pubsub_publish(pubsub : @ffi.Js, value : @ffi.Js) -> @ffi.Js = "publish"

///|
#module("effect/PubSub")
extern "js" fn ffi_pubsub_publish_all(
  pubsub : @ffi.Js,
  values : FixedArray[@ffi.Js],
) -> @ffi.Js = "publishAll"

///|
#module("effect/PubSub")
extern "js" fn ffi_pubsub_subscribe(pubsub : @ffi.Js) -> @ffi.Js = "subscribe"

///|
#module("effect/PubSub")
extern "js" fn ffi_pubsub_take(sub : @ffi.Js) -> @ffi.Js = "take"

///|
#module("effect/PubSub")
extern "js" fn ffi_pubsub_size(pubsub : @ffi.Js) -> @ffi.Js = "size"

///|
#module("effect/PubSub")
extern "js" fn ffi_pubsub_end(pubsub : @ffi.Js, done : @ffi.Js) -> @ffi.Js = "end"

///|
#module("effect/Cause")
extern "js" fn ffi_cause_done() -> @ffi.Js = "Done"

///|
#module("effect/PubSub")
extern "js" fn ffi_pubsub_shutdown(pubsub : @ffi.Js) -> @ffi.Js = "shutdown"

// ---- Latch & Semaphore ----------------------------------------------------------

///|
#module("effect/Latch")
extern "js" fn ffi_latch_make(open : Bool) -> @ffi.Js = "make"

///|
#module("effect/Latch")
extern "js" fn ffi_latch_open(latch : @ffi.Js) -> @ffi.Js = "open"

///|
#module("effect/Latch")
extern "js" fn ffi_latch_close(latch : @ffi.Js) -> @ffi.Js = "close"

///|
#module("effect/Latch")
extern "js" fn ffi_latch_await(latch : @ffi.Js) -> @ffi.Js = "await"

///|
#module("effect/Latch")
extern "js" fn ffi_latch_when_open(latch : @ffi.Js, eff : @ffi.Js) -> @ffi.Js = "whenOpen"

///|
#module("effect/Latch")
extern "js" fn ffi_latch_is_open(latch : @ffi.Js) -> @ffi.Js = "isOpen"

///|
#module("effect/Semaphore")
extern "js" fn ffi_sem_make(permits : Int32) -> @ffi.Js = "make"

///|
#module("effect/Semaphore")
extern "js" fn ffi_sem_with_permits(
  sem : @ffi.Js,
  permits : Int32,
) -> (@ffi.Js) -> @ffi.Js = "withPermits"

// ---- FiberSet & FiberMap --------------------------------------------------------

///|
#module("effect/FiberSet")
extern "js" fn ffi_fset_make() -> @ffi.Js = "make"

///|
#module("effect/FiberSet")
extern "js" fn ffi_fset_run(set : @ffi.Js, eff : @ffi.Js) -> @ffi.Js = "run"

///|
#module("effect/FiberSet")
extern "js" fn ffi_fset_size(set : @ffi.Js) -> @ffi.Js = "size"

///|
#module("effect/FiberSet")
extern "js" fn ffi_fset_clear(set : @ffi.Js) -> @ffi.Js = "clear"

///|
#module("effect/FiberSet")
extern "js" fn ffi_fset_await_empty(set : @ffi.Js) -> @ffi.Js = "awaitEmpty"

///|
#module("effect/FiberSet")
extern "js" fn ffi_fset_join(set : @ffi.Js) -> @ffi.Js = "join"

///|
#module("effect/FiberMap")
extern "js" fn ffi_fmap_make() -> @ffi.Js = "make"

///|
#module("effect/FiberMap")
extern "js" fn ffi_fmap_run(
  map : @ffi.Js,
  key : @ffi.Js,
  eff : @ffi.Js,
) -> @ffi.Js = "run"

///|
#module("effect/FiberMap")
extern "js" fn ffi_fmap_has(map : @ffi.Js, key : @ffi.Js) -> @ffi.Js = "has"

///|
#module("effect/FiberMap")
extern "js" fn ffi_fmap_remove(map : @ffi.Js, key : @ffi.Js) -> @ffi.Js = "remove"

///|
#module("effect/FiberMap")
extern "js" fn ffi_fmap_clear(map : @ffi.Js) -> @ffi.Js = "clear"

///|
#module("effect/FiberMap")
extern "js" fn ffi_fmap_size(map : @ffi.Js) -> @ffi.Js = "size"

///|
#module("effect/FiberMap")
extern "js" fn ffi_fmap_await_empty(map : @ffi.Js) -> @ffi.Js = "awaitEmpty"

///|
#module("effect/FiberMap")
extern "js" fn ffi_fmap_join(map : @ffi.Js) -> @ffi.Js = "join"

// ---- Cache & Pool ---------------------------------------------------------------

///|
#module("effect/Cache")
extern "js" fn ffi_cache_make(options : @ffi.Js) -> @ffi.Js = "make"

///|
extern "js" fn ffi_cache_options(
  capacity : Int32,
  lookup : (@ffi.Js) -> @ffi.Js,
  ttl_millis : Int32?,
) -> @ffi.Js =
  #| (capacity, lookup, ttlMillis) => (ttlMillis === undefined ? { capacity, lookup } : { capacity, lookup, timeToLive: ttlMillis })

///|
extern "js" fn ffi_cache_options_duration(
  capacity : Int32,
  lookup : (@ffi.Js) -> @ffi.Js,
  ttl : @ffi.Js,
) -> @ffi.Js =
  #| (capacity, lookup, timeToLive) => ({ capacity, lookup, timeToLive })

///|
#module("effect/Cache")
extern "js" fn ffi_cache_get(cache : @ffi.Js, key : @ffi.Js) -> @ffi.Js = "get"

///|
#module("effect/Cache")
extern "js" fn ffi_cache_has(cache : @ffi.Js, key : @ffi.Js) -> @ffi.Js = "has"

///|
#module("effect/Cache")
extern "js" fn ffi_cache_set(
  cache : @ffi.Js,
  key : @ffi.Js,
  value : @ffi.Js,
) -> @ffi.Js = "set"

///|
#module("effect/Cache")
extern "js" fn ffi_cache_invalidate(cache : @ffi.Js, key : @ffi.Js) -> @ffi.Js = "invalidate"

///|
#module("effect/Cache")
extern "js" fn ffi_cache_invalidate_all(cache : @ffi.Js) -> @ffi.Js = "invalidateAll"

///|
#module("effect/Cache")
extern "js" fn ffi_cache_size(cache : @ffi.Js) -> @ffi.Js = "size"

///|
#module("effect/Pool")
extern "js" fn ffi_pool_make(options : @ffi.Js) -> @ffi.Js = "make"

///|
extern "js" fn ffi_pool_options(size : Int32, acquire : @ffi.Js) -> @ffi.Js =
  #| (size, acquire) => ({ size, acquire })

///|
#module("effect/Pool")
extern "js" fn ffi_pool_get(pool : @ffi.Js) -> @ffi.Js = "get"

///|
#module("effect/Pool")
extern "js" fn ffi_pool_invalidate(pool : @ffi.Js, item : @ffi.Js) -> @ffi.Js = "invalidate"

// ---- TxRef ----------------------------------------------------------------------

///|
#module("effect/TxRef")
extern "js" fn ffi_tx_ref_make(value : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/TxRef")
extern "js" fn ffi_tx_ref_get(ref_ : @ffi.Js) -> @ffi.Js = "get"

///|
#module("effect/TxRef")
extern "js" fn ffi_tx_ref_set(ref_ : @ffi.Js, value : @ffi.Js) -> @ffi.Js = "set"

///|
#module("effect/TxRef")
extern "js" fn ffi_tx_ref_update(
  ref_ : @ffi.Js,
  f : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "update"

///|
#module("effect/TxRef")
extern "js" fn ffi_tx_ref_modify(
  ref_ : @ffi.Js,
  f : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "modify"
