///|
/// `PubSub<A>` of Effect: broadcast hub where every subscriber receives
/// every message published after subscribing.
#external
pub type PubSub[A]

///|
/// Scoped subscriber handle created by `PubSub::subscribe`.
#external
pub type Subscription[A]

///|
pub fn[A, E, R] PubSub::bounded(
  capacity : Int32,
) -> @Effect.Effect[PubSub[A], E, R] {
  ffi_pubsub_bounded(capacity).cast()
}

///|
pub fn[A, E, R] PubSub::unbounded() -> @Effect.Effect[PubSub[A], E, R] {
  ffi_pubsub_unbounded().cast()
}

///|
pub fn[A, E, R] PubSub::sliding(
  capacity : Int32,
) -> @Effect.Effect[PubSub[A], E, R] {
  ffi_pubsub_sliding(capacity).cast()
}

///|
pub fn[A, E, R] PubSub::dropping(
  capacity : Int32,
) -> @Effect.Effect[PubSub[A], E, R] {
  ffi_pubsub_dropping(capacity).cast()
}

///|
pub fn[A, E, R] PubSub::publish(
  self : PubSub[A],
  value : A,
) -> @Effect.Effect[Bool, E, R] {
  ffi_pubsub_publish(@ffi.js(self), @ffi.js(value)).cast()
}

///|
pub fn[A, E, R] PubSub::publish_all(
  self : PubSub[A],
  values : Array[A],
) -> @Effect.Effect[Bool, E, R] {
  let xs : FixedArray[@ffi.Js] = FixedArray::makei(values.length(), fn(i) {
    @ffi.js(values[i])
  })
  ffi_pubsub_publish_all(@ffi.js(self), xs).cast()
}

///|
pub fn[A, E, R : @Effect.HasScope] PubSub::subscribe(
  self : PubSub[A],
) -> @Effect.Effect[Subscription[A], E, R] {
  let _cap : (R) -> @Effect.Provided[@Effect.Scope] = @Effect.HasScope::scope_cap
  ffi_pubsub_subscribe(@ffi.js(self)).cast()
}

///|
/// Take the next message for this subscriber, or `None` once the `PubSub` ends.
pub fn[A, E, R] Subscription::take(
  self : Subscription[A],
) -> @Effect.Effect[A?, E, R] {
  @ffi.ffi_catch_if(
    @ffi.ffi_map(ffi_pubsub_take(@ffi.js(self)), fn(a) {
      let out : A? = if @ffi.ffi_is_done(a) { None } else { Some(a.cast()) }
      @ffi.js(out)
    }),
    @ffi.ffi_is_done,
    fn(_) {
      let none : A? = None
      @ffi.ffi_succeed(@ffi.js(none))
    },
  ).cast()
}

///|
pub fn[A, E, R] PubSub::size(self : PubSub[A]) -> @Effect.Effect[Int32, E, R] {
  ffi_pubsub_size(@ffi.js(self)).cast()
}

///|
pub fn[A, E, R] PubSub::end(self : PubSub[A]) -> @Effect.Effect[Unit, E, R] {
  @ffi.ffi_map(ffi_pubsub_end(@ffi.js(self), ffi_cause_done()), fn(_) {
    @ffi.js(())
  }).cast()
}

///|
pub fn[A, E, R] PubSub::shutdown(
  self : PubSub[A],
) -> @Effect.Effect[Unit, E, R] {
  @ffi.ffi_map(ffi_pubsub_shutdown(@ffi.js(self)), fn(_) { @ffi.js(()) }).cast()
}

// ---- Latch & Semaphore ----------------------------------------------------------

///|
/// Reusable boolean gate (`effect/Latch`).
#external
pub type Latch

///|
pub fn[E, R] Latch::make(open~ : Bool = false) -> @Effect.Effect[Latch, E, R] {
  ffi_latch_make(open).cast()
}

///|
pub fn[E, R] Latch::open(self : Latch) -> @Effect.Effect[Bool, E, R] {
  ffi_latch_open(@ffi.js(self)).cast()
}

///|
pub fn[E, R] Latch::close(self : Latch) -> @Effect.Effect[Bool, E, R] {
  ffi_latch_close(@ffi.js(self)).cast()
}

///|
pub fn[E, R] Latch::wait(self : Latch) -> @Effect.Effect[Unit, E, R] {
  @ffi.ffi_map(ffi_latch_await(@ffi.js(self)), fn(_) { @ffi.js(()) }).cast()
}

///|
pub fn[A, E, R] Latch::when_open(
  self : Latch,
  effect : @Effect.Effect[A, E, R],
) -> @Effect.Effect[A, E, R] {
  ffi_latch_when_open(@ffi.js(self), @ffi.js(effect)).cast()
}

///|
pub fn[E, R] Latch::is_open(self : Latch) -> @Effect.Effect[Bool, E, R] {
  ffi_latch_is_open(@ffi.js(self)).cast()
}

///|
/// Counting semaphore (`effect/Semaphore`).
#external
pub type Semaphore

///|
pub fn[E, R] Semaphore::make(
  permits : Int32,
) -> @Effect.Effect[Semaphore, E, R] {
  ffi_sem_make(permits).cast()
}

///|
pub fn[A, E, R] Semaphore::with_permit(
  self : Semaphore,
  effect : @Effect.Effect[A, E, R],
) -> @Effect.Effect[A, E, R] {
  ffi_sem_with_permits(@ffi.js(self), 1)(@ffi.js(effect)).cast()
}

///|
pub fn[A, E, R] Semaphore::with_permits(
  self : Semaphore,
  permits : Int32,
  effect : @Effect.Effect[A, E, R],
) -> @Effect.Effect[A, E, R] {
  ffi_sem_with_permits(@ffi.js(self), permits)(@ffi.js(effect)).cast()
}

// ---- FiberSet & FiberMap --------------------------------------------------------

///|
/// Scoped set of supervised background fibers (`effect/FiberSet`).
#external
pub type FiberSet[A, E]

///|
pub fn[A, E, E2, R : @Effect.HasScope] FiberSet::make() -> @Effect.Effect[
  FiberSet[A, E],
  E2,
  R,
] {
  let _cap : (R) -> @Effect.Provided[@Effect.Scope] = @Effect.HasScope::scope_cap
  ffi_fset_make().cast()
}

///|
pub fn[A, E, E2, R] FiberSet::run(
  self : FiberSet[A, E],
  effect : @Effect.Effect[A, E, R],
) -> @Effect.Effect[Unit, E2, R] {
  @ffi.ffi_map(ffi_fset_run(@ffi.js(self), @ffi.js(effect)), fn(_) {
    @ffi.js(())
  }).cast()
}

///|
pub fn[A, E, E2, R] FiberSet::size(
  self : FiberSet[A, E],
) -> @Effect.Effect[Int32, E2, R] {
  ffi_fset_size(@ffi.js(self)).cast()
}

///|
pub fn[A, E, E2, R] FiberSet::clear(
  self : FiberSet[A, E],
) -> @Effect.Effect[Unit, E2, R] {
  @ffi.ffi_map(ffi_fset_clear(@ffi.js(self)), fn(_) { @ffi.js(()) }).cast()
}

///|
pub fn[A, E, E2, R] FiberSet::await_empty(
  self : FiberSet[A, E],
) -> @Effect.Effect[Unit, E2, R] {
  @ffi.ffi_map(ffi_fset_await_empty(@ffi.js(self)), fn(_) { @ffi.js(()) }).cast()
}

///|
pub fn[A, E, R] FiberSet::join(
  self : FiberSet[A, E],
) -> @Effect.Effect[Unit, E, R] {
  @ffi.ffi_map(ffi_fset_join(@ffi.js(self)), fn(_) { @ffi.js(()) }).cast()
}

///|
/// Keyed map of supervised background fibers (`effect/FiberMap`). Replacing a
/// key interrupts the previous fiber at that key. Use primitive keys (`String`,
/// `Int32`) so JavaScript key equality matches MoonBit equality.
#external
pub type FiberMap[K, A, E]

///|
pub fn[K, A, E, E2, R : @Effect.HasScope] FiberMap::make() -> @Effect.Effect[
  FiberMap[K, A, E],
  E2,
  R,
] {
  let _cap : (R) -> @Effect.Provided[@Effect.Scope] = @Effect.HasScope::scope_cap
  ffi_fmap_make().cast()
}

///|
pub fn[K, A, E, E2, R] FiberMap::run(
  self : FiberMap[K, A, E],
  key : K,
  effect : @Effect.Effect[A, E, R],
) -> @Effect.Effect[Unit, E2, R] {
  @ffi.ffi_map(ffi_fmap_run(@ffi.js(self), @ffi.js(key), @ffi.js(effect)), fn(
    _,
  ) {
    @ffi.js(())
  }).cast()
}

///|
pub fn[K, A, E, E2, R] FiberMap::has(
  self : FiberMap[K, A, E],
  key : K,
) -> @Effect.Effect[Bool, E2, R] {
  ffi_fmap_has(@ffi.js(self), @ffi.js(key)).cast()
}

///|
pub fn[K, A, E, E2, R] FiberMap::remove(
  self : FiberMap[K, A, E],
  key : K,
) -> @Effect.Effect[Unit, E2, R] {
  @ffi.ffi_map(ffi_fmap_remove(@ffi.js(self), @ffi.js(key)), fn(_) {
    @ffi.js(())
  }).cast()
}

///|
pub fn[K, A, E, E2, R] FiberMap::clear(
  self : FiberMap[K, A, E],
) -> @Effect.Effect[Unit, E2, R] {
  @ffi.ffi_map(ffi_fmap_clear(@ffi.js(self)), fn(_) { @ffi.js(()) }).cast()
}

///|
pub fn[K, A, E, E2, R] FiberMap::size(
  self : FiberMap[K, A, E],
) -> @Effect.Effect[Int32, E2, R] {
  ffi_fmap_size(@ffi.js(self)).cast()
}

///|
pub fn[K, A, E, E2, R] FiberMap::await_empty(
  self : FiberMap[K, A, E],
) -> @Effect.Effect[Unit, E2, R] {
  @ffi.ffi_map(ffi_fmap_await_empty(@ffi.js(self)), fn(_) { @ffi.js(()) }).cast()
}

///|
pub fn[K, A, E, R] FiberMap::join(
  self : FiberMap[K, A, E],
) -> @Effect.Effect[Unit, E, R] {
  @ffi.ffi_map(ffi_fmap_join(@ffi.js(self)), fn(_) { @ffi.js(()) }).cast()
}

// ---- Cache & Pool ---------------------------------------------------------------

///|
/// Concurrent deduplicating lookup cache (`effect/Cache`). Use primitive keys
/// (`String`, `Int32`) so JavaScript key equality matches MoonBit equality.
#external
pub type Cache[K, V, E]

///|
pub fn[K, V, E, E2, R] Cache::make(
  capacity~ : Int32,
  lookup : (K) -> @Effect.Effect[V, E, @Effect.NoEnv],
  ttl_millis? : Int32,
) -> @Effect.Effect[Cache[K, V, E], E2, R] {
  ffi_cache_make(
    ffi_cache_options(capacity, fn(k) { @ffi.js(lookup(k.cast())) }, ttl_millis),
  ).cast()
}

///|
/// Build a `Cache` with any `D : @Effect.ToDuration` time-to-live (`Cache.make`).
pub fn[K, V, E, E2, R, D : @Effect.ToDuration] Cache::make_with_ttl(
  capacity~ : Int32,
  ttl~ : D,
  lookup : (K) -> @Effect.Effect[V, E, @Effect.NoEnv],
) -> @Effect.Effect[Cache[K, V, E], E2, R] {
  let d = ttl.to_duration()
  ffi_cache_make(
    ffi_cache_options_duration(
      capacity,
      fn(k) { @ffi.js(lookup(k.cast())) },
      @ffi.js(d),
    ),
  ).cast()
}

///|
pub fn[K, V, E, R] Cache::get(
  self : Cache[K, V, E],
  key : K,
) -> @Effect.Effect[V, E, R] {
  ffi_cache_get(@ffi.js(self), @ffi.js(key)).cast()
}

///|
pub fn[K, V, E, E2, R] Cache::has(
  self : Cache[K, V, E],
  key : K,
) -> @Effect.Effect[Bool, E2, R] {
  ffi_cache_has(@ffi.js(self), @ffi.js(key)).cast()
}

///|
pub fn[K, V, E, E2, R] Cache::set(
  self : Cache[K, V, E],
  key : K,
  value : V,
) -> @Effect.Effect[Unit, E2, R] {
  @ffi.ffi_map(ffi_cache_set(@ffi.js(self), @ffi.js(key), @ffi.js(value)), fn(
    _,
  ) {
    @ffi.js(())
  }).cast()
}

///|
pub fn[K, V, E, E2, R] Cache::invalidate(
  self : Cache[K, V, E],
  key : K,
) -> @Effect.Effect[Unit, E2, R] {
  @ffi.ffi_map(ffi_cache_invalidate(@ffi.js(self), @ffi.js(key)), fn(_) {
    @ffi.js(())
  }).cast()
}

///|
pub fn[K, V, E, E2, R] Cache::invalidate_all(
  self : Cache[K, V, E],
) -> @Effect.Effect[Unit, E2, R] {
  @ffi.ffi_map(ffi_cache_invalidate_all(@ffi.js(self)), fn(_) { @ffi.js(()) }).cast()
}

///|
pub fn[K, V, E, E2, R] Cache::size(
  self : Cache[K, V, E],
) -> @Effect.Effect[Int32, E2, R] {
  ffi_cache_size(@ffi.js(self)).cast()
}

///|
/// Scoped resource pool (`effect/Pool`).
#external
pub type Pool[A, E]

///|
pub fn[A, E, E2, R : @Effect.HasScope] Pool::make(
  size~ : Int32,
  acquire : @Effect.Effect[A, E, @Effect.ScopeOnly],
) -> @Effect.Effect[Pool[A, E], E2, R] {
  let _cap : (R) -> @Effect.Provided[@Effect.Scope] = @Effect.HasScope::scope_cap
  ffi_pool_make(ffi_pool_options(size, @ffi.js(acquire))).cast()
}

///|
pub fn[A, E, R : @Effect.HasScope] Pool::get(
  self : Pool[A, E],
) -> @Effect.Effect[A, E, R] {
  let _cap : (R) -> @Effect.Provided[@Effect.Scope] = @Effect.HasScope::scope_cap
  ffi_pool_get(@ffi.js(self)).cast()
}

///|
pub fn[A, E, E2, R] Pool::invalidate(
  self : Pool[A, E],
  item : A,
) -> @Effect.Effect[Unit, E2, R] {
  @ffi.ffi_map(ffi_pool_invalidate(@ffi.js(self), @ffi.js(item)), fn(_) {
    @ffi.js(())
  }).cast()
}

// ---- TxRef ----------------------------------------------------------------------

///|
/// Transactional mutable reference (`effect/TxRef`), read and written inside
/// `@Effect.Effect::tx(...)`.
#external
pub type TxRef[A]

///|
pub fn[A, E, R] TxRef::make(value : A) -> @Effect.Effect[TxRef[A], E, R] {
  ffi_tx_ref_make(@ffi.js(value)).cast()
}

///|
pub fn[A, E, R] TxRef::get(self : TxRef[A]) -> @Effect.Effect[A, E, R] {
  ffi_tx_ref_get(@ffi.js(self)).cast()
}

///|
pub fn[A, E, R] TxRef::set(
  self : TxRef[A],
  value : A,
) -> @Effect.Effect[Unit, E, R] {
  @ffi.ffi_map(ffi_tx_ref_set(@ffi.js(self), @ffi.js(value)), fn(_) {
    @ffi.js(())
  }).cast()
}

///|
pub fn[A, E, R] TxRef::update(
  self : TxRef[A],
  f : (A) -> A,
) -> @Effect.Effect[Unit, E, R] {
  @ffi.ffi_map(
    ffi_tx_ref_update(@ffi.js(self), fn(a) { @ffi.js(f(a.cast())) }),
    fn(_) { @ffi.js(()) },
  ).cast()
}

///|
pub fn[A, E, R] TxRef::get_and_update(
  self : TxRef[A],
  f : (A) -> A,
) -> @Effect.Effect[A, E, R] {
  self.modify(fn(a) { (a, f(a)) })
}

///|
pub fn[A, B, E, R] TxRef::modify(
  self : TxRef[A],
  f : (A) -> (B, A),
) -> @Effect.Effect[B, E, R] {
  ffi_tx_ref_modify(@ffi.js(self), fn(a) {
    let (b, next) = f(a.cast())
    @ffi.ffi_pair(@ffi.js(b), @ffi.js(next))
  }).cast()
}
