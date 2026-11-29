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
/// - **Upstream**: `effect/PubSub.bounded`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/PubSub#bounded
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/PubSub.ts#L380
pub fn[A, E, R] PubSub::bounded(
  capacity : Int32,
) -> @Effect.Effect[PubSub[A], E, R] {
  ffi_pubsub_bounded(capacity).cast()
}

///|
/// - **Upstream**: `effect/PubSub.unbounded`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/PubSub#unbounded
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/PubSub.ts#L520
pub fn[A, E, R] PubSub::unbounded() -> @Effect.Effect[PubSub[A], E, R] {
  ffi_pubsub_unbounded().cast()
}

///|
/// - **Upstream**: `effect/PubSub.sliding`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/PubSub#sliding
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/PubSub.ts#L479
pub fn[A, E, R] PubSub::sliding(
  capacity : Int32,
) -> @Effect.Effect[PubSub[A], E, R] {
  ffi_pubsub_sliding(capacity).cast()
}

///|
/// - **Upstream**: `effect/PubSub.dropping`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/PubSub#dropping
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/PubSub.ts#L430
pub fn[A, E, R] PubSub::dropping(
  capacity : Int32,
) -> @Effect.Effect[PubSub[A], E, R] {
  ffi_pubsub_dropping(capacity).cast()
}

///|
/// - **Upstream**: `effect/PubSub.publish`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/PubSub#publish
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/PubSub.ts#L1223
pub fn[A, E, R] PubSub::publish(
  self : PubSub[A],
  value : A,
) -> @Effect.Effect[Bool, E, R] {
  ffi_pubsub_publish(@ffi.js(self), @ffi.js(value)).cast()
}

///|
/// - **Upstream**: `effect/PubSub.publishAll`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/PubSub#publishAll
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/PubSub.ts#L1485
pub fn[A, E, R] PubSub::publish_all(
  self : PubSub[A],
  values : ArrayView[A],
) -> @Effect.Effect[Bool, E, R] {
  let xs : FixedArray[@ffi.Js] = FixedArray::makei(values.length(), fn(i) {
    @ffi.js(values[i])
  })
  ffi_pubsub_publish_all(@ffi.js(self), xs).cast()
}

///|
/// - **Upstream**: `effect/PubSub.subscribe`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/PubSub#subscribe
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/PubSub.ts#L1631
pub fn[A, E, R : @Effect.HasScope] PubSub::subscribe(
  self : PubSub[A],
) -> @Effect.Effect[Subscription[A], E, R] {
  let _cap : (R) -> @Effect.Provided[@Effect.Scope] = @Effect.HasScope::scope_cap
  ffi_pubsub_subscribe(@ffi.js(self)).cast()
}

///|
/// Take the next message for this subscriber, or `None` once the `PubSub` ends.
///
/// - **Upstream**: `effect/PubSub.take`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/PubSub#take
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/PubSub.ts#L1699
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
/// - **Upstream**: `effect/PubSub.size`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/PubSub#size
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/PubSub.ts#L672
pub fn[A, E, R] PubSub::size(self : PubSub[A]) -> @Effect.Effect[Int32, E, R] {
  @ffi.ffi_map(ffi_pubsub_size(@ffi.js(self)), fn(n) {
    @ffi.js(@ffi.ffi_to_int32(n))
  }).cast()
}

///|
/// - **Upstream**: `effect/PubSub.end`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/PubSub#end
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/PubSub.ts#L893
pub fn[A, E, R] PubSub::end(self : PubSub[A]) -> @Effect.Effect[Unit, E, R] {
  @ffi.ffi_map(ffi_pubsub_end(@ffi.js(self), ffi_cause_done()), fn(_) {
    @ffi.js(())
  }).cast()
}

///|
/// - **Upstream**: `effect/PubSub.shutdown`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/PubSub#shutdown
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/PubSub.ts#L822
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
/// - **Upstream**: `effect/Latch.make`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Latch#make
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Latch.ts#L200
pub fn[E, R] Latch::make(open~ : Bool = false) -> @Effect.Effect[Latch, E, R] {
  ffi_latch_make(open).cast()
}

///|
/// - **Upstream**: `effect/Latch.open`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Latch#open
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Latch.ts#L221
pub fn[E, R] Latch::open(self : Latch) -> @Effect.Effect[Bool, E, R] {
  ffi_latch_open(@ffi.js(self)).cast()
}

///|
/// - **Upstream**: `effect/Latch.close`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Latch#close
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Latch.ts#L321
pub fn[E, R] Latch::close(self : Latch) -> @Effect.Effect[Bool, E, R] {
  ffi_latch_close(@ffi.js(self)).cast()
}

///|
/// - **Upstream**: `effect/Latch.await`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Latch#await
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Latch.ts
pub fn[E, R] Latch::wait(self : Latch) -> @Effect.Effect[Unit, E, R] {
  @ffi.ffi_map(ffi_latch_await(@ffi.js(self)), fn(_) { @ffi.js(()) }).cast()
}

///|
/// - **Upstream**: `effect/Latch.whenOpen`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Latch#whenOpen
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Latch.ts#L371
pub fn[A, E, R] Latch::when_open(
  self : Latch,
  effect : @Effect.Effect[A, E, R],
) -> @Effect.Effect[A, E, R] {
  ffi_latch_when_open(@ffi.js(self), @ffi.js(effect)).cast()
}

///|
/// - **Upstream**: `effect/Latch.isOpen`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Latch#isOpen
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Latch.ts#L440
pub fn[E, R] Latch::is_open(self : Latch) -> @Effect.Effect[Bool, E, R] {
  ffi_latch_is_open(@ffi.js(self)).cast()
}

///|
/// Counting semaphore (`effect/Semaphore`).
#external
pub type Semaphore

///|
/// - **Upstream**: `effect/Semaphore.make`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Semaphore#make
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Semaphore.ts#L438
pub fn[E, R] Semaphore::make(
  permits : Int32,
) -> @Effect.Effect[Semaphore, E, R] {
  ffi_sem_make(permits).cast()
}

///|
/// - **Upstream**: `effect/Semaphore.withPermits`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Semaphore#withPermits
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Semaphore.ts#L531
pub fn[A, E, R] Semaphore::with_permit(
  self : Semaphore,
  effect : @Effect.Effect[A, E, R],
) -> @Effect.Effect[A, E, R] {
  ffi_sem_with_permits(@ffi.js(self), 1)(@ffi.js(effect)).cast()
}

///|
/// - **Upstream**: `effect/Semaphore.withPermits`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Semaphore#withPermits
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Semaphore.ts#L531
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
/// - **Upstream**: `effect/FiberSet.make`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/FiberSet#make
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/FiberSet.ts#L161
pub fn[A, E, E2, R : @Effect.HasScope] FiberSet::make() -> @Effect.Effect[
  FiberSet[A, E],
  E2,
  R,
] {
  let _cap : (R) -> @Effect.Provided[@Effect.Scope] = @Effect.HasScope::scope_cap
  ffi_fset_make().cast()
}

///|
/// - **Upstream**: `effect/FiberSet.run`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/FiberSet#run
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/FiberSet.ts#L659
pub fn[A, E, E2, R] FiberSet::run(
  self : FiberSet[A, E],
  effect : @Effect.Effect[A, E, R],
) -> @Effect.Effect[Unit, E2, R] {
  @ffi.ffi_map(ffi_fset_run(@ffi.js(self), @ffi.js(effect)), fn(_) {
    @ffi.js(())
  }).cast()
}

///|
/// - **Upstream**: `effect/FiberSet.size`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/FiberSet#size
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/FiberSet.ts#L970
pub fn[A, E, E2, R] FiberSet::size(
  self : FiberSet[A, E],
) -> @Effect.Effect[Int32, E2, R] {
  @ffi.ffi_map(ffi_fset_size(@ffi.js(self)), fn(n) {
    @ffi.js(@ffi.ffi_to_int32(n))
  }).cast()
}

///|
/// - **Upstream**: `effect/FiberSet.clear`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/FiberSet#clear
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/FiberSet.ts#L594
pub fn[A, E, E2, R] FiberSet::clear(
  self : FiberSet[A, E],
) -> @Effect.Effect[Unit, E2, R] {
  @ffi.ffi_map(ffi_fset_clear(@ffi.js(self)), fn(_) { @ffi.js(()) }).cast()
}

///|
/// - **Upstream**: `effect/FiberSet.awaitEmpty`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/FiberSet#awaitEmpty
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/FiberSet.ts#L1038
pub fn[A, E, E2, R] FiberSet::await_empty(
  self : FiberSet[A, E],
) -> @Effect.Effect[Unit, E2, R] {
  @ffi.ffi_map(ffi_fset_await_empty(@ffi.js(self)), fn(_) { @ffi.js(()) }).cast()
}

///|
/// - **Upstream**: `effect/FiberSet.join`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/FiberSet#join
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/FiberSet.ts#L1007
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
/// - **Upstream**: `effect/FiberMap.make`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/FiberMap#make
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/FiberMap.ts#L171
pub fn[K, A, E, E2, R : @Effect.HasScope] FiberMap::make() -> @Effect.Effect[
  FiberMap[K, A, E],
  E2,
  R,
] {
  let _cap : (R) -> @Effect.Provided[@Effect.Scope] = @Effect.HasScope::scope_cap
  ffi_fmap_make().cast()
}

///|
/// - **Upstream**: `effect/FiberMap.run`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/FiberMap#run
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/FiberMap.ts#L1289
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
/// - **Upstream**: `effect/FiberMap.has`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/FiberMap#has
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/FiberMap.ts#L1007
pub fn[K, A, E, E2, R] FiberMap::has(
  self : FiberMap[K, A, E],
  key : K,
) -> @Effect.Effect[Bool, E2, R] {
  ffi_fmap_has(@ffi.js(self), @ffi.js(key)).cast()
}

///|
/// - **Upstream**: `effect/FiberMap.remove`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/FiberMap#remove
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/FiberMap.ts#L1100
pub fn[K, A, E, E2, R] FiberMap::remove(
  self : FiberMap[K, A, E],
  key : K,
) -> @Effect.Effect[Unit, E2, R] {
  @ffi.ffi_map(ffi_fmap_remove(@ffi.js(self), @ffi.js(key)), fn(_) {
    @ffi.js(())
  }).cast()
}

///|
/// - **Upstream**: `effect/FiberMap.clear`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/FiberMap#clear
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/FiberMap.ts#L1217
pub fn[K, A, E, E2, R] FiberMap::clear(
  self : FiberMap[K, A, E],
) -> @Effect.Effect[Unit, E2, R] {
  @ffi.ffi_map(ffi_fmap_clear(@ffi.js(self)), fn(_) { @ffi.js(()) }).cast()
}

///|
/// - **Upstream**: `effect/FiberMap.size`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/FiberMap#size
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/FiberMap.ts#L1639
pub fn[K, A, E, E2, R] FiberMap::size(
  self : FiberMap[K, A, E],
) -> @Effect.Effect[Int32, E2, R] {
  @ffi.ffi_map(ffi_fmap_size(@ffi.js(self)), fn(n) {
    @ffi.js(@ffi.ffi_to_int32(n))
  }).cast()
}

///|
/// - **Upstream**: `effect/FiberMap.awaitEmpty`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/FiberMap#awaitEmpty
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/FiberMap.ts#L1708
pub fn[K, A, E, E2, R] FiberMap::await_empty(
  self : FiberMap[K, A, E],
) -> @Effect.Effect[Unit, E2, R] {
  @ffi.ffi_map(ffi_fmap_await_empty(@ffi.js(self)), fn(_) { @ffi.js(()) }).cast()
}

///|
/// - **Upstream**: `effect/FiberMap.join`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/FiberMap#join
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/FiberMap.ts#L1676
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
/// - **Upstream**: `effect/Cache.make`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Cache#make
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Cache.ts#L297
pub fn[K, V, E, E2, R] Cache::make(
  capacity~ : Int32,
  lookup : (K) -> @Effect.Effect[V, E, R],
  ttl_millis? : Int32,
) -> @Effect.Effect[Cache[K, V, E], E2, R] {
  ffi_cache_make(
    ffi_cache_options(capacity, fn(k) { @ffi.js(lookup(k.cast())) }, ttl_millis),
  ).cast()
}

///|
/// Build a `Cache` with any `D : @Effect.ToDuration` time-to-live (`Cache.make`).
///
/// - **Upstream**: `effect/Cache.make`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Cache#make
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Cache.ts#L297
pub fn[K, V, E, E2, R, D : @Effect.ToDuration] Cache::make_with_ttl(
  capacity~ : Int32,
  ttl~ : D,
  lookup : (K) -> @Effect.Effect[V, E, R],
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
/// - **Upstream**: `effect/Cache.get`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Cache#get
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Cache.ts#L430
pub fn[K, V, E, R] Cache::get(
  self : Cache[K, V, E],
  key : K,
) -> @Effect.Effect[V, E, R] {
  ffi_cache_get(@ffi.js(self), @ffi.js(key)).cast()
}

///|
/// - **Upstream**: `effect/Cache.has`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Cache#has
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Cache.ts#L1587
pub fn[K, V, E, E2, R] Cache::has(
  self : Cache[K, V, E],
  key : K,
) -> @Effect.Effect[Bool, E2, R] {
  ffi_cache_has(@ffi.js(self), @ffi.js(key)).cast()
}

///|
/// - **Upstream**: `effect/Cache.set`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Cache#set
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Cache.ts#L1244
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
/// - **Upstream**: `effect/Cache.invalidate`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Cache#invalidate
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Cache.ts#L1845
pub fn[K, V, E, E2, R] Cache::invalidate(
  self : Cache[K, V, E],
  key : K,
) -> @Effect.Effect[Unit, E2, R] {
  @ffi.ffi_map(ffi_cache_invalidate(@ffi.js(self), @ffi.js(key)), fn(_) {
    @ffi.js(())
  }).cast()
}

///|
/// - **Upstream**: `effect/Cache.invalidateAll`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Cache#invalidateAll
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Cache.ts#L2568
pub fn[K, V, E, E2, R] Cache::invalidate_all(
  self : Cache[K, V, E],
) -> @Effect.Effect[Unit, E2, R] {
  @ffi.ffi_map(ffi_cache_invalidate_all(@ffi.js(self)), fn(_) { @ffi.js(()) }).cast()
}

///|
/// - **Upstream**: `effect/Cache.size`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Cache#size
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Cache.ts#L2615
pub fn[K, V, E, E2, R] Cache::size(
  self : Cache[K, V, E],
) -> @Effect.Effect[Int32, E2, R] {
  @ffi.ffi_map(ffi_cache_size(@ffi.js(self)), fn(n) {
    @ffi.js(@ffi.ffi_to_int32(n))
  }).cast()
}

///|
/// Scoped resource pool (`effect/Pool`).
#external
pub type Pool[A, E]

///|
/// - **Upstream**: `effect/Pool.make`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Pool#make
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Pool.ts#L264
pub fn[A, E, E2, R : @Effect.HasScope] Pool::make(
  size~ : Int32,
  acquire : @Effect.Effect[A, E, R],
) -> @Effect.Effect[Pool[A, E], E2, R] {
  let _cap : (R) -> @Effect.Provided[@Effect.Scope] = @Effect.HasScope::scope_cap
  ffi_pool_make(ffi_pool_options(size, @ffi.js(acquire))).cast()
}

///|
/// - **Upstream**: `effect/Pool.get`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Pool#get
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Pool.ts#L485
pub fn[A, E, R : @Effect.HasScope] Pool::get(
  self : Pool[A, E],
) -> @Effect.Effect[A, E, R] {
  let _cap : (R) -> @Effect.Provided[@Effect.Scope] = @Effect.HasScope::scope_cap
  ffi_pool_get(@ffi.js(self)).cast()
}

///|
/// - **Upstream**: `effect/Pool.invalidate`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Pool#invalidate
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Pool.ts#L918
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
/// - **Upstream**: `effect/TxRef.make`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/TxRef#make
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/TxRef.ts#L105
pub fn[A, E, R] TxRef::make(value : A) -> @Effect.Effect[TxRef[A], E, R] {
  ffi_tx_ref_make(@ffi.js(value)).cast()
}

///|
/// - **Upstream**: `effect/TxRef.get`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/TxRef#get
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/TxRef.ts#L388
pub fn[A, E, R] TxRef::get(self : TxRef[A]) -> @Effect.Effect[A, E, R] {
  ffi_tx_ref_get(@ffi.js(self)).cast()
}

///|
/// - **Upstream**: `effect/TxRef.set`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/TxRef#set
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/TxRef.ts#L424
pub fn[A, E, R] TxRef::set(
  self : TxRef[A],
  value : A,
) -> @Effect.Effect[Unit, E, R] {
  @ffi.ffi_map(ffi_tx_ref_set(@ffi.js(self), @ffi.js(value)), fn(_) {
    @ffi.js(())
  }).cast()
}

///|
/// - **Upstream**: `effect/TxRef.update`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/TxRef#update
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/TxRef.ts#L290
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
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/State`.
pub fn[A, E, R] TxRef::get_and_update(
  self : TxRef[A],
  f : (A) -> A,
) -> @Effect.Effect[A, E, R] {
  self.modify(fn(a) { (a, f(a)) })
}

///|
/// - **Upstream**: `effect/TxRef.modify`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/TxRef#modify
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/TxRef.ts#L182
pub fn[A, B, E, R] TxRef::modify(
  self : TxRef[A],
  f : (A) -> (B, A),
) -> @Effect.Effect[B, E, R] {
  ffi_tx_ref_modify(@ffi.js(self), fn(a) {
    let (b, next) = f(a.cast())
    @ffi.ffi_pair(@ffi.js(b), @ffi.js(next))
  }).cast()
}

// ---- PubSub Strategies, Internal Fields, FiberSet/FiberMap & Pool Config -------

///|
/// Abstract delivery strategy for `PubSub` (`PubSub.Strategy<A>`).
#external
pub type PubSubStrategy[A]

///|
/// Backpressure strategy suspending publishers when `PubSub` is full (`PubSub.BackPressureStrategy`).
#external
pub type BackPressureStrategy[A]

///|
/// Construct a `BackPressureStrategy[A]` instance (`PubSub.BackPressureStrategy`).
///
/// - **Upstream**: `effect/PubSub.BackPressureStrategy`
pub fn[A] BackPressureStrategy::make() -> BackPressureStrategy[A] {
  ffi_pubsub_back_pressure_strategy_make().cast()
}

///|
/// Upcast `BackPressureStrategy[A]` to `PubSubStrategy[A]`.
///
/// - **Extension**: MoonBit zero-cost strategy upcast in `opraying/effect/State`.
pub fn[A] BackPressureStrategy::as_strategy(
  self : BackPressureStrategy[A],
) -> PubSubStrategy[A] {
  @ffi.js(self).cast()
}

///|
/// Dropping strategy discarding new messages when `PubSub` is full (`PubSub.DroppingStrategy`).
#external
pub type DroppingStrategy[A]

///|
/// Construct a `DroppingStrategy[A]` instance (`PubSub.DroppingStrategy`).
///
/// - **Upstream**: `effect/PubSub.DroppingStrategy`
pub fn[A] DroppingStrategy::make() -> DroppingStrategy[A] {
  ffi_pubsub_dropping_strategy_make().cast()
}

///|
/// Upcast `DroppingStrategy[A]` to `PubSubStrategy[A]`.
///
/// - **Extension**: MoonBit zero-cost strategy upcast in `opraying/effect/State`.
pub fn[A] DroppingStrategy::as_strategy(
  self : DroppingStrategy[A],
) -> PubSubStrategy[A] {
  @ffi.js(self).cast()
}

///|
/// Sliding strategy evicting oldest buffered messages when `PubSub` is full (`PubSub.SlidingStrategy`).
#external
pub type SlidingStrategy[A]

///|
/// Construct a `SlidingStrategy[A]` instance (`PubSub.SlidingStrategy`).
///
/// - **Upstream**: `effect/PubSub.SlidingStrategy`
pub fn[A] SlidingStrategy::make() -> SlidingStrategy[A] {
  ffi_pubsub_sliding_strategy_make().cast()
}

///|
/// Upcast `SlidingStrategy[A]` to `PubSubStrategy[A]`.
///
/// - **Extension**: MoonBit zero-cost strategy upcast in `opraying/effect/State`.
pub fn[A] SlidingStrategy::as_strategy(
  self : SlidingStrategy[A],
) -> PubSubStrategy[A] {
  @ffi.js(self).cast()
}

///|
/// Return `true` when `self` is a `BackPressureStrategy`.
///
/// - **Extension**: MoonBit runtime strategy check in `opraying/effect/State`.
pub fn[A] PubSubStrategy::is_back_pressure(self : PubSubStrategy[A]) -> Bool {
  ffi_pubsub_strategy_is_back_pressure(@ffi.js(self))
}

///|
/// Return `true` when `self` is a `DroppingStrategy`.
///
/// - **Extension**: MoonBit runtime strategy check in `opraying/effect/State`.
pub fn[A] PubSubStrategy::is_dropping(self : PubSubStrategy[A]) -> Bool {
  ffi_pubsub_strategy_is_dropping(@ffi.js(self))
}

///|
/// Return `true` when `self` is a `SlidingStrategy`.
///
/// - **Extension**: MoonBit runtime strategy check in `opraying/effect/State`.
pub fn[A] PubSubStrategy::is_sliding(self : PubSubStrategy[A]) -> Bool {
  ffi_pubsub_strategy_is_sliding(@ffi.js(self))
}

///|
/// Build a `PubSubOptionsHandle` for `PubSub::make` from lazy `atomic_pub_sub` and `strategy` builders.
///
/// - **Extension**: MoonBit idiomatic builder for `PubSubOptionsHandle` in `opraying/effect/State`.
pub fn[A] pub_sub_options(
  atomic_pub_sub~ : () -> Atomic,
  strategy~ : () -> PubSubStrategy[A],
) -> PubSubOptionsHandle {
  ffi_pubsub_options_make(fn() { @ffi.js(atomic_pub_sub()) }, fn() {
    @ffi.js(strategy())
  }).cast()
}

///|
/// Closeable Effect scope handle (`Scope.Closeable`).
#external
pub type CloseableScope

///|
/// Return the internal state tag (`"Empty"`, `"Open"`, or `"Closed"`) of `self`.
///
/// - **Extension**: MoonBit idiomatic accessor for `CloseableScope` in `opraying/effect/State`.
pub fn CloseableScope::state_tag(self : CloseableScope) -> String {
  ffi_closeable_scope_state_tag(@ffi.js(self))
}

///|
/// Subscriber registry map of a `PubSub` (`PubSub.Subscribers<A>`).
#external
pub type PubSubSubscribers[A]

///|
/// Return the number of active subscribers registered in `self`.
///
/// - **Extension**: MoonBit idiomatic accessor for `PubSubSubscribers` in `opraying/effect/State`.
pub fn[A] PubSubSubscribers::size(self : PubSubSubscribers[A]) -> Int32 {
  @ffi.ffi_to_int32(ffi_js_map_size(@ffi.js(self)))
}

///|
/// Return the configured capacity of an `Atomic` `PubSub` storage buffer.
///
/// - **Extension**: MoonBit idiomatic accessor for `Atomic` in `opraying/effect/State`.
pub fn Atomic::capacity(self : Atomic) -> Double {
  ffi_pubsub_atomic_capacity(@ffi.js(self))
}

///|
/// Access the `MutableRef` holding the optional terminal value of `self` (`PubSub.ended`).
///
/// - **Upstream**: `effect/PubSub.PubSub.ended`
pub fn[A] PubSub::ended(self : PubSub[A]) -> MutableRef[EffectOption[A]] {
  ffi_pubsub_ended(@ffi.js(self)).cast()
}

///|
/// Access the underlying `Atomic` ring/buffer storage of `self` (`PubSub.pubsub`).
///
/// - **Upstream**: `effect/PubSub.PubSub.pubsub`
pub fn[A] PubSub::pubsub(self : PubSub[A]) -> Atomic {
  ffi_pubsub_raw_pubsub(@ffi.js(self)).cast()
}

///|
/// Access the `CloseableScope` governing `self` (`PubSub.scope`).
///
/// - **Upstream**: `effect/PubSub.PubSub.scope`
pub fn[A] PubSub::scope(self : PubSub[A]) -> CloseableScope {
  ffi_pubsub_scope(@ffi.js(self)).cast()
}

///|
/// Access the `MutableRef[Bool]` indicating whether `self` has been shut down (`PubSub.shutdownFlag`).
///
/// - **Upstream**: `effect/PubSub.PubSub.shutdownFlag`
pub fn[A] PubSub::shutdown_flag(self : PubSub[A]) -> MutableRef[Bool] {
  ffi_pubsub_shutdown_flag(@ffi.js(self)).cast()
}

///|
/// Access the `Latch` opened when `self` shuts down (`PubSub.shutdownHook`).
///
/// - **Upstream**: `effect/PubSub.PubSub.shutdownHook`
pub fn[A] PubSub::shutdown_hook(self : PubSub[A]) -> Latch {
  ffi_pubsub_shutdown_hook(@ffi.js(self)).cast()
}

///|
/// Access the `PubSubStrategy[A]` governing surplus handling for `self` (`PubSub.strategy`).
///
/// - **Upstream**: `effect/PubSub.PubSub.strategy`
pub fn[A] PubSub::strategy(self : PubSub[A]) -> PubSubStrategy[A] {
  ffi_pubsub_strategy(@ffi.js(self)).cast()
}

///|
/// Access the active subscriber registry of `self` (`PubSub.subscribers`).
///
/// - **Upstream**: `effect/PubSub.PubSub.subscribers`
pub fn[A] PubSub::subscribers(self : PubSub[A]) -> PubSubSubscribers[A] {
  ffi_pubsub_subscribers(@ffi.js(self)).cast()
}

///|
/// Access the completion `Deferred` associated with `self` (`FiberMap.deferred`).
///
/// - **Upstream**: `effect/FiberMap.FiberMap.deferred`
pub fn[K, A, E] FiberMap::deferred(
  self : FiberMap[K, A, E],
) -> Deferred[Unit, @Effect.UpstreamError] {
  ffi_fiber_map_deferred(@ffi.js(self)).cast()
}

///|
/// Access the completion `Deferred` associated with `self` (`FiberSet.deferred`).
///
/// - **Upstream**: `effect/FiberSet.FiberSet.deferred`
pub fn[A, E] FiberSet::deferred(
  self : FiberSet[A, E],
) -> Deferred[Unit, @Effect.UpstreamError] {
  ffi_fiber_set_deferred(@ffi.js(self)).cast()
}

///|
/// Normalized configuration object for a `Pool[A, E]` (`Pool.Config<A, E>`).
#external
pub type PoolConfig[A, E]

///|
/// Access the normalized `PoolConfig[A, E]` of `self` (`Pool.config`).
///
/// - **Upstream**: `effect/Pool.Pool.config`
pub fn[A, E] Pool::config(self : Pool[A, E]) -> PoolConfig[A, E] {
  ffi_pool_config(@ffi.js(self)).cast()
}

///|
/// Return the minimum pool size configured in `self`.
///
/// - **Extension**: MoonBit idiomatic accessor for `PoolConfig` in `opraying/effect/State`.
pub fn[A, E] PoolConfig::min_size(self : PoolConfig[A, E]) -> Int32 {
  @ffi.ffi_to_int32(ffi_pool_config_min(@ffi.js(self)))
}

///|
/// Return the maximum pool size configured in `self`.
///
/// - **Extension**: MoonBit idiomatic accessor for `PoolConfig` in `opraying/effect/State`.
pub fn[A, E] PoolConfig::max_size(self : PoolConfig[A, E]) -> Int32 {
  @ffi.ffi_to_int32(ffi_pool_config_max(@ffi.js(self)))
}

///|
/// Return the per-item concurrency limit configured in `self`.
///
/// - **Extension**: MoonBit idiomatic accessor for `PoolConfig` in `opraying/effect/State`.
pub fn[A, E] PoolConfig::concurrency(self : PoolConfig[A, E]) -> Int32 {
  @ffi.ffi_to_int32(ffi_pool_config_concurrency(@ffi.js(self)))
}

///|
/// Return `true` when `self` represents a fixed-size pool.
///
/// - **Extension**: MoonBit idiomatic accessor for `PoolConfig` in `opraying/effect/State`.
pub fn[A, E] PoolConfig::is_fixed(self : PoolConfig[A, E]) -> Bool {
  ffi_pool_config_is_fixed(@ffi.js(self))
}

///|
/// Return the target utilization ratio configured in `self`.
///
/// - **Extension**: MoonBit idiomatic accessor for `PoolConfig` in `opraying/effect/State`.
pub fn[A, E] PoolConfig::target_utilization(self : PoolConfig[A, E]) -> Double {
  ffi_pool_config_target_utilization(@ffi.js(self))
}

///|
/// Access the scoped resource acquisition effect configured in `self`.
///
/// - **Extension**: MoonBit idiomatic accessor for `PoolConfig` in `opraying/effect/State`.
pub fn[A, E, R : @Effect.HasScope] PoolConfig::acquire(
  self : PoolConfig[A, E],
) -> @Effect.Effect[A, E, R] {
  let _cap : (R) -> @Effect.Provided[@Effect.Scope] = @Effect.HasScope::scope_cap
  ignore(_cap)
  @Effect.unsafe_from_js(ffi_pool_config_acquire(@ffi.js(self)))
}
