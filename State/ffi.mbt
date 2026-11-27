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

///|
#module("effect/Queue")
extern "js" fn ffi_curated_queue_dropping(capacity : Int32) -> @ffi.Js = "dropping"

///|
#module("effect/Queue")
extern "js" fn ffi_curated_queue_sliding(capacity : Int32) -> @ffi.Js = "sliding"

///|
extern "js" fn ffi_curated_queue_is_shutdown_sync(q : @ffi.Js) -> Bool =
  #| (q) => Boolean(q && q.state && q.state._tag === "Done")

///|
extern "js" fn ffi_curated_cache_capacity(c : @ffi.Js) -> @ffi.Js =
  #| (c) => c.capacity

///|
#module("effect/Deferred")
extern "js" fn ffi_curated_deferred_make_unsafe() -> @ffi.Js = "makeUnsafe"

///|
extern "js" fn ffi_curated_tx_hash_map_empty() -> @ffi.Js =
  #| () => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   return req("effect/TxHashMap").make();
  #| }

///|
extern "js" fn ffi_curated_tx_hash_set_empty() -> @ffi.Js =
  #| () => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   return req("effect/TxHashSet").make();
  #| }

///|
extern "js" fn ffi_curated_subscription_ref_value(sr : @ffi.Js) -> @ffi.Js =
  #| (sr) => sr.value

///|
extern "js" fn ffi_curated_synchronized_ref_backing(sr : @ffi.Js) -> @ffi.Js =
  #| (sr) => sr.backing

///|
extern "js" fn ffi_curated_deferred_effect(d : @ffi.Js) -> @ffi.Js =
  #| (d) => d.effect

///|
extern "js" fn ffi_curated_fiber_map_is_closed(fm : @ffi.Js) -> Bool =
  #| (fm) => Boolean(fm && fm.state && fm.state._tag === "Closed")

///|
extern "js" fn ffi_curated_fiber_set_is_closed(fs : @ffi.Js) -> Bool =
  #| (fs) => Boolean(fs && fs.state && fs.state._tag === "Closed")

///|
extern "js" fn ffi_curated_pool_is_shutting_down(p : @ffi.Js) -> Bool =
  #| (p) => Boolean(p && p.state && p.state.isShuttingDown)

// ---- Internal / Interface Property & Strategy FFI -------------------------------

///|
extern "js" fn ffi_mutable_ref_get(r : @ffi.Js) -> @ffi.Js =
  #| (r) => r.current

///|
#module("effect/MutableHashMap")
extern "js" fn ffi_mutable_hashmap_size(m : @ffi.Js) -> @ffi.Js = "size"

///|
#module("effect/MutableHashMap")
extern "js" fn ffi_mutable_hashmap_has(m : @ffi.Js, key : @ffi.Js) -> Bool = "has"

///|
extern "js" fn ffi_exit_succeed(v : @ffi.Js) -> @ffi.Js =
  #| (v) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   return req("effect/Exit").succeed(v);
  #| }

///|
extern "js" fn ffi_js_map_size(m : @ffi.Js) -> @ffi.Js =
  #| (m) => m.size | 0

///|
extern "js" fn ffi_order_from_compare(
  cmp : (@ffi.Js, @ffi.Js) -> Int32,
) -> @ffi.Js =
  #| (cmp) => (a, b) => {
  #|   const c = cmp(a, b);
  #|   return c < 0 ? -1 : c > 0 ? 1 : 0;
  #| }

///|
extern "js" fn ffi_ref_raw_ref(r : @ffi.Js) -> @ffi.Js =
  #| (r) => r.ref

///|
extern "js" fn ffi_deferred_has_resumes(d : @ffi.Js) -> Bool =
  #| (d) => Array.isArray(d.resumes)

///|
extern "js" fn ffi_deferred_resumes(d : @ffi.Js) -> FixedArray[@ffi.Js] =
  #| (d) => Array.isArray(d.resumes) ? d.resumes.slice() : []

///|
extern "js" fn ffi_deferred_resume_call(
  resume_fn : @ffi.Js,
  eff : @ffi.Js,
) -> Unit =
  #| (fn, eff) => fn(eff)

///|
extern "js" fn ffi_cache_lookup(c : @ffi.Js, key : @ffi.Js) -> @ffi.Js =
  #| (c, key) => c.lookup(key)

///|
extern "js" fn ffi_cache_map(c : @ffi.Js) -> @ffi.Js =
  #| (c) => c.map

///|
extern "js" fn ffi_cache_time_to_live(
  c : @ffi.Js,
  exit : @ffi.Js,
  key : @ffi.Js,
) -> @ffi.Js =
  #| (c, exit, key) => c.timeToLive(exit, key)

///|
extern "js" fn ffi_scoped_cache_lookup(sc : @ffi.Js, key : @ffi.Js) -> @ffi.Js =
  #| (sc, key) => sc.lookup(key)

///|
extern "js" fn ffi_scoped_cache_state(sc : @ffi.Js) -> @ffi.Js =
  #| (sc) => sc.state

///|
extern "js" fn ffi_scoped_cache_state_tag(st : @ffi.Js) -> String =
  #| (st) => st && typeof st._tag === "string" ? st._tag : ""

///|
extern "js" fn ffi_scoped_cache_time_to_live(
  sc : @ffi.Js,
  exit : @ffi.Js,
  key : @ffi.Js,
) -> @ffi.Js =
  #| (sc, exit, key) => sc.timeToLive(exit, key)

///|
extern "js" fn ffi_pool_config(p : @ffi.Js) -> @ffi.Js =
  #| (p) => p.config

///|
extern "js" fn ffi_pool_config_min(cfg : @ffi.Js) -> @ffi.Js =
  #| (cfg) => cfg.minSize | 0

///|
extern "js" fn ffi_pool_config_max(cfg : @ffi.Js) -> @ffi.Js =
  #| (cfg) => cfg.maxSize | 0

///|
extern "js" fn ffi_pool_config_concurrency(cfg : @ffi.Js) -> @ffi.Js =
  #| (cfg) => cfg.concurrency | 0

///|
extern "js" fn ffi_pool_config_is_fixed(cfg : @ffi.Js) -> Bool =
  #| (cfg) => Boolean(cfg.isFixed)

///|
extern "js" fn ffi_pool_config_target_utilization(cfg : @ffi.Js) -> Double =
  #| (cfg) => Number(cfg.targetUtilization)

///|
extern "js" fn ffi_pool_config_acquire(cfg : @ffi.Js) -> @ffi.Js =
  #| (cfg) => cfg.acquire

///|
extern "js" fn ffi_pubsub_back_pressure_strategy_make() -> @ffi.Js =
  #| () => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   return new (req("effect/PubSub").BackPressureStrategy)();
  #| }

///|
extern "js" fn ffi_pubsub_dropping_strategy_make() -> @ffi.Js =
  #| () => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   return new (req("effect/PubSub").DroppingStrategy)();
  #| }

///|
extern "js" fn ffi_pubsub_sliding_strategy_make() -> @ffi.Js =
  #| () => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   return new (req("effect/PubSub").SlidingStrategy)();
  #| }

///|
extern "js" fn ffi_pubsub_strategy_is_back_pressure(s : @ffi.Js) -> Bool =
  #| (s) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   return s instanceof req("effect/PubSub").BackPressureStrategy;
  #| }

///|
extern "js" fn ffi_pubsub_strategy_is_dropping(s : @ffi.Js) -> Bool =
  #| (s) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   return s instanceof req("effect/PubSub").DroppingStrategy;
  #| }

///|
extern "js" fn ffi_pubsub_strategy_is_sliding(s : @ffi.Js) -> Bool =
  #| (s) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   return s instanceof req("effect/PubSub").SlidingStrategy;
  #| }

///|
extern "js" fn ffi_pubsub_options_make(
  atomic_fn : () -> @ffi.Js,
  strategy_fn : () -> @ffi.Js,
) -> @ffi.Js =
  #| (atomicPubSub, strategy) => ({ atomicPubSub, strategy })

///|
extern "js" fn ffi_pubsub_ended(ps : @ffi.Js) -> @ffi.Js =
  #| (ps) => ps.ended

///|
extern "js" fn ffi_pubsub_raw_pubsub(ps : @ffi.Js) -> @ffi.Js =
  #| (ps) => ps.pubsub

///|
extern "js" fn ffi_pubsub_atomic_capacity(a : @ffi.Js) -> Double =
  #| (a) => Number(a.capacity)

///|
extern "js" fn ffi_pubsub_scope(ps : @ffi.Js) -> @ffi.Js =
  #| (ps) => ps.scope

///|
extern "js" fn ffi_closeable_scope_state_tag(s : @ffi.Js) -> String =
  #| (s) => s && s.state && typeof s.state._tag === "string" ? s.state._tag : ""

///|
extern "js" fn ffi_pubsub_shutdown_flag(ps : @ffi.Js) -> @ffi.Js =
  #| (ps) => ps.shutdownFlag

///|
extern "js" fn ffi_pubsub_shutdown_hook(ps : @ffi.Js) -> @ffi.Js =
  #| (ps) => ps.shutdownHook

///|
extern "js" fn ffi_pubsub_strategy(ps : @ffi.Js) -> @ffi.Js =
  #| (ps) => ps.strategy

///|
extern "js" fn ffi_pubsub_subscribers(ps : @ffi.Js) -> @ffi.Js =
  #| (ps) => ps.subscribers

///|
extern "js" fn ffi_fiber_map_deferred(fm : @ffi.Js) -> @ffi.Js =
  #| (fm) => fm.deferred

///|
extern "js" fn ffi_fiber_set_deferred(fs : @ffi.Js) -> @ffi.Js =
  #| (fs) => fs.deferred

///|
extern "js" fn ffi_subscription_ref_pubsub(sr : @ffi.Js) -> @ffi.Js =
  #| (sr) => sr.pubsub

///|
extern "js" fn ffi_subscription_ref_semaphore(sr : @ffi.Js) -> @ffi.Js =
  #| (sr) => sr.semaphore

///|
extern "js" fn ffi_synchronized_ref_semaphore(sr : @ffi.Js) -> @ffi.Js =
  #| (sr) => sr.semaphore

///|
extern "js" fn ffi_tx_ref_pending(tr : @ffi.Js) -> @ffi.Js =
  #| (tr) => tr.pending

///|
extern "js" fn ffi_tx_ref_value(tr : @ffi.Js) -> @ffi.Js =
  #| (tr) => tr.value

///|
extern "js" fn ffi_tx_ref_version(tr : @ffi.Js) -> Double =
  #| (tr) => tr.version

///|
extern "js" fn ffi_tx_wrapper_ref(x : @ffi.Js) -> @ffi.Js =
  #| (x) => x.ref

///|
extern "js" fn ffi_tx_priority_queue_ord(pq : @ffi.Js) -> @ffi.Js =
  #| (pq) => pq.ord

///|
extern "js" fn ffi_tx_pub_sub_strategy(tps : @ffi.Js) -> String =
  #| (tps) => tps.strategy

///|
extern "js" fn ffi_tx_semaphore_permits_ref(tsem : @ffi.Js) -> @ffi.Js =
  #| (tsem) => tsem.permitsRef
