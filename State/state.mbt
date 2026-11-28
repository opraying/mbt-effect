///|
/// `Ref<A>` of Effect: a mutable cell whose operations are effects.
#external
pub type Ref[A]

///|
/// - **Upstream**: `effect/Ref.make`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Ref#make
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Ref.ts#L178
pub fn[A, E, R] Ref::make(value : A) -> @Effect.Effect[Ref[A], E, R] {
  @ffi.ffi_ref_make(@ffi.js(value)).cast()
}

///|
/// - **Upstream**: `effect/Ref.get`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Ref#get
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Ref.ts#L206
pub fn[A, E, R] Ref::get(self : Ref[A]) -> @Effect.Effect[A, E, R] {
  @ffi.ffi_ref_get(@ffi.js(self)).cast()
}

///|
/// - **Upstream**: `effect/Ref.set`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Ref#set
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Ref.ts#L243
pub fn[A, E, R] Ref::set(
  self : Ref[A],
  value : A,
) -> @Effect.Effect[Unit, E, R] {
  @ffi.ffi_map(@ffi.ffi_ref_set(@ffi.js(self), @ffi.js(value)), fn(_) {
    @ffi.js(())
  }).cast()
}

///|
/// - **Upstream**: `effect/Ref.update`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Ref#update
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Ref.ts#L1133
pub fn[A, E, R] Ref::update(
  self : Ref[A],
  f : (A) -> A,
) -> @Effect.Effect[Unit, E, R] {
  @ffi.ffi_map(
    @ffi.ffi_ref_update(@ffi.js(self), fn(a) { @ffi.js(f(a.cast())) }),
    fn(_) { @ffi.js(()) },
  ).cast()
}

///|
/// - **Upstream**: `effect/Ref.updateAndGet`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Ref#updateAndGet
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Ref.ts#L1243
pub fn[A, E, R] Ref::update_and_get(
  self : Ref[A],
  f : (A) -> A,
) -> @Effect.Effect[A, E, R] {
  @ffi.ffi_ref_update_and_get(@ffi.js(self), fn(a) { @ffi.js(f(a.cast())) }).cast()
}

///|
/// - **Upstream**: `effect/Ref.getAndSet`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Ref#getAndSet
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Ref.ts#L348
pub fn[A, E, R] Ref::get_and_set(
  self : Ref[A],
  value : A,
) -> @Effect.Effect[A, E, R] {
  @ffi.ffi_ref_get_and_set(@ffi.js(self), @ffi.js(value)).cast()
}

///|
/// - **Upstream**: `effect/Ref.getAndUpdate`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Ref#getAndUpdate
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Ref.ts#L448
pub fn[A, E, R] Ref::get_and_update(
  self : Ref[A],
  f : (A) -> A,
) -> @Effect.Effect[A, E, R] {
  ffi_ref_get_and_update(@ffi.js(self), fn(a) { @ffi.js(f(a.cast())) }).cast()
}

///|
/// Change the value and return something computed from the old one:
/// `f` returns `(result, new_value)`.
///
/// - **Upstream**: `effect/Ref.modify`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Ref#modify
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Ref.ts#L819
pub fn[A, B, E, R] Ref::modify(
  self : Ref[A],
  f : (A) -> (B, A),
) -> @Effect.Effect[B, E, R] {
  @ffi.ffi_ref_modify(@ffi.js(self), fn(a) {
    let (b, next) = f(a.cast())
    @ffi.ffi_pair(@ffi.js(b), @ffi.js(next))
  }).cast()
}

///|
/// `Deferred<A, E>` of Effect: a value (or failure) set once, awaited by
/// any number of fibers.
#external
pub type Deferred[A, E]

///|
/// - **Upstream**: `effect/Deferred.make`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Deferred#make
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Deferred.ts#L178
pub fn[A, E, E2, R] Deferred::make() -> @Effect.Effect[Deferred[A, E], E2, R] {
  @ffi.ffi_deferred_make().cast()
}

///|
/// Wait for the value; fails with the deferred's failure.
///
/// - **Upstream**: `effect/Deferred.await`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Deferred#await
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Deferred.ts
pub fn[A, E, R] Deferred::wait(
  self : Deferred[A, E],
) -> @Effect.Effect[A, E, R] {
  @ffi.ffi_deferred_await(@ffi.js(self)).cast()
}

///|
/// Complete with a value. `false` if it was already completed.
///
/// - **Upstream**: `effect/Deferred.succeed`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Deferred#succeed
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Deferred.ts#L1492
pub fn[A, E, E2, R] Deferred::succeed(
  self : Deferred[A, E],
  value : A,
) -> @Effect.Effect[Bool, E2, R] {
  @ffi.ffi_deferred_succeed(@ffi.js(self), @ffi.js(value)).cast()
}

///|
/// Complete with a failure. `false` if it was already completed.
///
/// - **Upstream**: `effect/Deferred.fail`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Deferred#fail
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Deferred.ts#L622
pub fn[A, E, E2, R] Deferred::fail(
  self : Deferred[A, E],
  error : E,
) -> @Effect.Effect[Bool, E2, R] {
  @ffi.ffi_deferred_fail(@ffi.js(self), @ffi.js(error)).cast()
}

///|
/// - **Upstream**: `effect/Deferred.isDone`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Deferred#isDone
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Deferred.ts#L1406
pub fn[A, E, E2, R] Deferred::is_done(
  self : Deferred[A, E],
) -> @Effect.Effect[Bool, E2, R] {
  @ffi.ffi_deferred_is_done(@ffi.js(self)).cast()
}

///|
/// `Queue<A, Cause.Done>` of Effect: an asynchronous queue that can be
/// ended. `take` suspends while the queue is empty.
#external
pub type Queue[A]

///|
/// A queue that suspends `offer` when `capacity` elements are waiting.
///
/// - **Upstream**: `effect/Queue.bounded`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Queue#bounded
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Queue.ts#L535
pub fn[A, E, R] Queue::bounded(
  capacity : Int32,
) -> @Effect.Effect[Queue[A], E, R] {
  @ffi.ffi_queue_bounded(capacity).cast()
}

///|
/// - **Upstream**: `effect/Queue.unbounded`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Queue#unbounded
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Queue.ts#L649
pub fn[A, E, R] Queue::unbounded() -> @Effect.Effect[Queue[A], E, R] {
  @ffi.ffi_queue_unbounded().cast()
}

///|
/// Create a bounded queue that drops newly offered elements once full (`Queue.dropping`).
///
/// - **Upstream**: `effect/Queue.dropping`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Queue#dropping
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Queue.ts#L610
pub fn[A, E, R] Queue::dropping(
  capacity : Int32,
) -> @Effect.Effect[Queue[A], E, R] {
  ffi_curated_queue_dropping(capacity).cast()
}

///|
/// Create a bounded queue that evicts the oldest buffered element when full (`Queue.sliding`).
///
/// - **Upstream**: `effect/Queue.sliding`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Queue#sliding
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Queue.ts#L573
pub fn[A, E, R] Queue::sliding(
  capacity : Int32,
) -> @Effect.Effect[Queue[A], E, R] {
  ffi_curated_queue_sliding(capacity).cast()
}

///|
/// Shut down `self`, discarding buffered messages and waking pending takers/offers (`Queue.shutdown`).
///
/// - **Extension**: Typed `Queue::shutdown` helper delegating to `Enqueue::shutdown`.
pub fn[A, E, R] Queue::shutdown(self : Queue[A]) -> @Effect.Effect[Bool, E, R] {
  self.as_enqueue().shutdown()
}

///|
/// Return `true` once `self` has transitioned to the `Done` state.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/State`.
pub fn[A, E, R] Queue::is_shutdown(
  self : Queue[A],
) -> @Effect.Effect[Bool, E, R] {
  @ffi.ffi_sync(fn() {
    @ffi.js(ffi_curated_queue_is_shutdown_sync(@ffi.js(self)))
  }).cast()
}

///|
/// `false` if the queue has been ended or shut down.
///
/// - **Upstream**: `effect/Queue.offer`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Queue#offer
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Queue.ts#L692
pub fn[A, E, R] Queue::offer(
  self : Queue[A],
  value : A,
) -> @Effect.Effect[Bool, E, R] {
  @ffi.ffi_queue_offer(@ffi.js(self), @ffi.js(value)).cast()
}

///|
/// The next element; `None` once the queue has been ended and drained.
/// (Effect signals that with a `Cause.Done` failure; it never reaches `E`.)
///
/// - **Upstream**: `effect/Queue.take`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Queue#take
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Queue.ts#L1953
pub fn[A, E, R] Queue::take(self : Queue[A]) -> @Effect.Effect[A?, E, R] {
  @ffi.ffi_catch_if(
    @ffi.ffi_map(@ffi.ffi_queue_take(@ffi.js(self)), fn(a) {
      let some : A? = Some(a.cast())
      @ffi.js(some)
    }),
    @ffi.ffi_is_done,
    fn(_) {
      let none : A? = None
      @ffi.ffi_succeed(@ffi.js(none))
    },
  ).cast()
}

///|
/// No more elements: takers get what is left, then `None`.
///
/// - **Upstream**: `effect/Queue.end`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Queue#end
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Queue.ts#L1343
pub fn[A, E, R] Queue::end(self : Queue[A]) -> @Effect.Effect[Unit, E, R] {
  @ffi.ffi_map(@ffi.ffi_queue_end(@ffi.js(self)), fn(_) { @ffi.js(()) }).cast()
}

///|
/// - **Upstream**: `effect/Queue.size`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Queue#size
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Queue.ts#L2269
pub fn[A, E, R] Queue::size(self : Queue[A]) -> @Effect.Effect[Int32, E, R] {
  @ffi.ffi_map(@ffi.ffi_queue_size(@ffi.js(self)), fn(n) {
    @ffi.js(@ffi.ffi_to_int32(n))
  }).cast()
}

///|
/// Offer a batch of values (`Queue.offerAll`). Returns `true` when every
/// element was accepted, or `false` if the queue ended before accepting all.
///
/// - **Upstream**: `effect/Queue.offerAll`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Queue#offerAll
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Queue.ts#L898
pub fn[A, E, R] Queue::offer_all(
  self : Queue[A],
  values : ArrayView[A],
) -> @Effect.Effect[Bool, E, R] {
  let xs : FixedArray[@ffi.Js] = FixedArray::makei(values.length(), fn(i) {
    @ffi.js(values[i])
  })
  @ffi.ffi_map(ffi_queue_offer_all(@ffi.js(self), xs), fn(rem) {
    @ffi.js(ffi_js_array_empty(rem))
  }).cast()
}

///|
/// Take up to `max` currently available elements without suspending.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/State`.
pub fn[A, E, R] Queue::take_up_to(
  self : Queue[A],
  max : Int32,
) -> @Effect.Effect[Array[A], E, R] {
  @ffi.ffi_sync(fn() {
    let raw = ffi_queue_take_up_to_sync(
      @ffi.js(self),
      max,
      ffi_queue_take_unsafe,
    )
    let out : Array[A] = Array::makei(raw.length(), fn(i) { raw[i].cast() })
    @ffi.js(out)
  }).cast()
}

///|
/// Take all currently buffered elements immediately without suspending (`Queue.clear`).
///
/// - **Upstream**: `effect/Queue.clear`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Queue#clear
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Queue.ts#L1554
pub fn[A, E, R] Queue::take_all(
  self : Queue[A],
) -> @Effect.Effect[Array[A], E, R] {
  @ffi.ffi_map(ffi_queue_clear(@ffi.js(self)), fn(xs) {
    let raw : FixedArray[A] = xs.cast()
    @ffi.js(Array::from_fixed_array(raw))
  }).cast()
}

///|
/// Take the next computed value from a `Dequeue` (e.g., returned by `Reactivity::query`).
///
/// - **Extension**: Typed value consumer for `Dequeue` in `opraying/effect/State`.
pub fn[A, E, R] Dequeue::take_value(self : Dequeue) -> @Effect.Effect[A, E, R] {
  @Effect.unsafe_from_js(@ffi.ffi_queue_take(@ffi.js(self)))
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/State`.
pub fn[A, E, R] Queue::is_empty(self : Queue[A]) -> @Effect.Effect[Bool, E, R] {
  self.size().map(fn(n) { n == 0 })
}

///|
/// - **Upstream**: `effect/Queue.isFull`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Queue#isFull
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Queue.ts#L2298
pub fn[A, E, R] Queue::is_full(self : Queue[A]) -> @Effect.Effect[Bool, E, R] {
  ffi_queue_is_full(@ffi.js(self)).cast()
}

///|
/// Maximum capacity for a bounded queue (`Some(n)`), or `None` for an unbounded queue.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/State`.
pub fn[A] Queue::capacity(self : Queue[A]) -> Int32? {
  let q = @ffi.js(self)
  if ffi_queue_has_finite_capacity(q) {
    Some(ffi_queue_capacity_int(q))
  } else {
    None
  }
}

///|
/// Return the maximum capacity configured for this `Cache` (`Cache.capacity`).
///
/// - **Upstream**: `effect/Cache.Cache.capacity`
pub fn[K, V, E] Cache::max_capacity(self : Cache[K, V, E]) -> Int32 {
  @ffi.ffi_to_int32(ffi_curated_cache_capacity(@ffi.js(self)))
}

///|
/// Synchronously allocate an uncompleted `Deferred[A, E]` outside an `Effect` (`Deferred.makeUnsafe`).
///
/// - **Upstream**: `effect/Deferred.makeUnsafe`
pub fn[A, E] Deferred::make_unsafe() -> Deferred[A, E] {
  ffi_curated_deferred_make_unsafe().cast()
}

///|
/// Construct an empty transactional `TxHashMap` (`TxHashMap.make`).
///
/// - **Upstream**: `effect/TxHashMap.make`
pub fn[E, R] tx_hash_map_make_empty() -> @Effect.Effect[TxHashMap, E, R] {
  @Effect.unsafe_from_js(ffi_curated_tx_hash_map_empty())
}

///|
/// Construct an empty transactional `TxHashSet` (`TxHashSet.make`).
///
/// - **Upstream**: `effect/TxHashSet.make`
pub fn[E, R] tx_hash_set_make_empty() -> @Effect.Effect[TxHashSet, E, R] {
  @Effect.unsafe_from_js(ffi_curated_tx_hash_set_empty())
}

///|
/// Synchronously read the current snapshot value of `self` (`SubscriptionRef.value`).
///
/// - **Upstream**: `effect/SubscriptionRef.SubscriptionRef.value`
pub fn[A] SubscriptionRef::value_now(self : SubscriptionRef[A]) -> A {
  ffi_curated_subscription_ref_value(@ffi.js(self)).cast()
}

///|
/// Access the underlying `Ref[A]` backing `self` (`SynchronizedRef.backing`).
///
/// - **Upstream**: `effect/SynchronizedRef.SynchronizedRef.backing`
pub fn[A] SynchronizedRef::backing(self : SynchronizedRef[A]) -> Ref[A] {
  ffi_curated_synchronized_ref_backing(@ffi.js(self)).cast()
}

///|
/// Read the completed resolution `Effect` stored in `self`, or `None` while pending (`Deferred.effect`).
///
/// - **Upstream**: `effect/Deferred.Deferred.effect`
pub fn[A, E] Deferred::resolved_effect(
  self : Deferred[A, E],
) -> @Effect.Effect[A, E, @Effect.NoEnv]? {
  let raw = ffi_curated_deferred_effect(@ffi.js(self))
  if @ffi.ffi_is_undefined(raw) {
    None
  } else {
    Some(@Effect.unsafe_from_js(raw))
  }
}

///|
/// Return `true` when `self` has been closed (`FiberMap.state`).
///
/// - **Upstream**: `effect/FiberMap.FiberMap.state`
pub fn[K, A, E] FiberMap::is_closed(self : FiberMap[K, A, E]) -> Bool {
  ffi_curated_fiber_map_is_closed(@ffi.js(self))
}

///|
/// Return `true` when `self` has been closed (`FiberSet.state`).
///
/// - **Upstream**: `effect/FiberSet.FiberSet.state`
pub fn[A, E] FiberSet::is_closed(self : FiberSet[A, E]) -> Bool {
  ffi_curated_fiber_set_is_closed(@ffi.js(self))
}

///|
/// Return `true` when `self` is shutting down (`Pool.state`).
///
/// - **Upstream**: `effect/Pool.Pool.state`
pub fn[A, E] Pool::is_shutting_down(self : Pool[A, E]) -> Bool {
  ffi_curated_pool_is_shutting_down(@ffi.js(self))
}

///|
/// Synchronous mutable reference cell (`effect/MutableRef`).
#external
pub type MutableRef[A]

///|
/// Read the current value stored in `self` (`MutableRef.get`).
///
/// - **Extension**: MoonBit idiomatic accessor for `MutableRef` in `opraying/effect/State`.
pub fn[A] MutableRef::get(self : MutableRef[A]) -> A {
  ffi_mutable_ref_get(@ffi.js(self)).cast()
}

///|
/// Opaque Effect JS `Option<A>` value returned by internal mutable cells.
#external
pub type EffectOption[A]

///|
/// Decode an `EffectOption[A]` handle into a MoonBit `A?`.
///
/// - **Extension**: MoonBit idiomatic decoder for `EffectOption` in `opraying/effect/State`.
pub fn[A] EffectOption::to_option(self : EffectOption[A]) -> A? {
  let raw = @ffi.js(self)
  if @ffi.ffi_option_is_some(raw) {
    Some(@ffi.ffi_option_value(raw).cast())
  } else {
    None
  }
}

///|
/// Mutable hash map backing Effect `Cache` entries (`effect/MutableHashMap`).
#external
pub type MutableHashMap[K, V]

///|
/// Opaque `Cache.Entry<A, E>` stored inside `Cache.map`.
#external
pub type CacheEntry[V, E]

///|
/// Return the number of entries stored in `self` (`MutableHashMap.size`).
///
/// - **Extension**: MoonBit idiomatic accessor for `MutableHashMap` in `opraying/effect/State`.
pub fn[K, V] MutableHashMap::size(self : MutableHashMap[K, V]) -> Int32 {
  @ffi.ffi_to_int32(ffi_mutable_hashmap_size(@ffi.js(self)))
}

///|
/// Check whether `key` exists in `self` (`MutableHashMap.has`).
///
/// - **Extension**: MoonBit idiomatic accessor for `MutableHashMap` in `opraying/effect/State`.
pub fn[K, V] MutableHashMap::has(self : MutableHashMap[K, V], key : K) -> Bool {
  ffi_mutable_hashmap_has(@ffi.js(self), @ffi.js(key))
}

///|
/// Access the underlying `MutableRef[A]` backing `self` (`Ref.ref`).
///
/// - **Upstream**: `effect/Ref.Ref.ref`
pub fn[A] Ref::ref_(self : Ref[A]) -> MutableRef[A] {
  ffi_ref_raw_ref(@ffi.js(self)).cast()
}

///|
/// Opaque callback registered on a pending `Deferred` waiter.
#external
pub type DeferredResume[A, E]

///|
/// Invoke a suspended `Deferred` waiter callback with `effect`.
///
/// - **Extension**: MoonBit idiomatic helper for `DeferredResume` in `opraying/effect/State`.
pub fn[A, E] DeferredResume::call(
  self : DeferredResume[A, E],
  effect : @Effect.Effect[A, E, @Effect.NoEnv],
) -> Unit {
  ffi_deferred_resume_call(@ffi.js(self), @ffi.js(effect))
}

///|
/// Return the currently queued waiter callbacks on `self`, or `None` when none are waiting (`Deferred.resumes`).
///
/// - **Upstream**: `effect/Deferred.Deferred.resumes`
pub fn[A, E] Deferred::resumes(
  self : Deferred[A, E],
) -> Array[DeferredResume[A, E]]? {
  let raw = @ffi.js(self)
  if ffi_deferred_has_resumes(raw) {
    let arr = ffi_deferred_resumes(raw)
    Some(Array::makei(arr.length(), fn(i) { arr[i].cast() }))
  } else {
    None
  }
}

///|
/// Invoke the underlying lookup function for `key` directly (`Cache.lookup`).
///
/// - **Upstream**: `effect/Cache.Cache.lookup`
pub fn[K, V, E, R] Cache::lookup(
  self : Cache[K, V, E],
  key : K,
) -> @Effect.Effect[V, E, R] {
  @Effect.unsafe_from_js(ffi_cache_lookup(@ffi.js(self), @ffi.js(key)))
}

///|
/// Access the backing `MutableHashMap` storing entries for `self` (`Cache.map`).
///
/// - **Upstream**: `effect/Cache.Cache.map`
pub fn[K, V, E] Cache::map(
  self : Cache[K, V, E],
) -> MutableHashMap[K, CacheEntry[V, E]] {
  ffi_cache_map(@ffi.js(self)).cast()
}

///|
/// Compute the configured time-to-live duration for `exit` and `key` (`Cache.timeToLive`).
///
/// - **Upstream**: `effect/Cache.Cache.timeToLive`
pub fn[K, V, E] Cache::time_to_live(
  self : Cache[K, V, E],
  exit : @Effect.ExitRaw,
  key : K,
) -> @Effect.Duration {
  ffi_cache_time_to_live(@ffi.js(self), @ffi.js(exit), @ffi.js(key)).cast()
}

///|
/// Compute the configured time-to-live duration for a successful `value` and `key`.
///
/// - **Extension**: MoonBit idiomatic helper calling `Cache::time_to_live` in `opraying/effect/State`.
pub fn[K, V, E] Cache::time_to_live_for_value(
  self : Cache[K, V, E],
  value : V,
  key : K,
) -> @Effect.Duration {
  self.time_to_live(ffi_exit_succeed(@ffi.js(value)).cast(), key)
}

///|
/// Construct an `Order` from a MoonBit comparison function returning `< 0`, `0`, or `> 0`.
///
/// - **Extension**: MoonBit idiomatic constructor for `Order` in `opraying/effect/State`.
pub fn[A] Order::from_compare(cmp : (A, A) -> Int32) -> Order {
  ffi_order_from_compare(fn(a, b) { cmp(a.cast(), b.cast()) }).cast()
}

///|
/// Opaque pending-waiter map attached to a `TxRef` (`Map<unknown, () => void>`).
#external
pub type TxRefPending

///|
/// Return the number of pending transaction waiters on `self`.
///
/// - **Extension**: MoonBit idiomatic accessor for `TxRefPending` in `opraying/effect/State`.
pub fn TxRefPending::size(self : TxRefPending) -> Int32 {
  @ffi.ffi_to_int32(ffi_js_map_size(@ffi.js(self)))
}

///|
/// Access the pending transaction waiter map of `self` (`TxRef.pending`).
///
/// - **Upstream**: `effect/TxRef.TxRef.pending`
pub fn[A] TxRef::pending(self : TxRef[A]) -> TxRefPending {
  ffi_tx_ref_pending(@ffi.js(self)).cast()
}

///|
/// Read the current committed value stored in `self` (`TxRef.value`).
///
/// - **Upstream**: `effect/TxRef.TxRef.value`
pub fn[A] TxRef::value(self : TxRef[A]) -> A {
  ffi_tx_ref_value(@ffi.js(self)).cast()
}

///|
/// Read the current version counter of `self` (`TxRef.version`).
///
/// - **Upstream**: `effect/TxRef.TxRef.version`
pub fn[A] TxRef::version(self : TxRef[A]) -> Double {
  ffi_tx_ref_version(@ffi.js(self))
}

///|
/// Access the underlying `TxRef[Chunk]` backing `self` (`TxChunk.ref`).
///
/// - **Upstream**: `effect/TxChunk.TxChunk.ref`
pub fn TxChunk::ref_(self : TxChunk) -> TxRef[Chunk] {
  ffi_tx_wrapper_ref(@ffi.js(self)).cast()
}

///|
/// Opaque internal value stored inside `TxDeferred.ref` (`Option<Result<A, E>>`).
#external
pub type TxDeferredState

///|
/// Return `true` when `self` holds a completed `Option.some(...)` state.
///
/// - **Extension**: MoonBit idiomatic accessor for `TxDeferredState` in `opraying/effect/State`.
pub fn TxDeferredState::is_completed(self : TxDeferredState) -> Bool {
  @ffi.ffi_option_is_some(@ffi.js(self))
}

///|
/// Access the underlying `TxRef[TxDeferredState]` backing `self` (`TxDeferred.ref`).
///
/// - **Upstream**: `effect/TxDeferred.TxDeferred.ref`
pub fn TxDeferred::ref_(self : TxDeferred) -> TxRef[TxDeferredState] {
  ffi_tx_wrapper_ref(@ffi.js(self)).cast()
}

///|
/// Access the underlying `TxRef[HashMap]` backing `self` (`TxHashMap.ref`).
///
/// - **Upstream**: `effect/TxHashMap.TxHashMap.ref`
pub fn TxHashMap::ref_(self : TxHashMap) -> TxRef[HashMap] {
  ffi_tx_wrapper_ref(@ffi.js(self)).cast()
}

///|
/// Access the underlying `TxRef[HashSet]` backing `self` (`TxHashSet.ref`).
///
/// - **Upstream**: `effect/TxHashSet.TxHashSet.ref`
pub fn TxHashSet::ref_(self : TxHashSet) -> TxRef[HashSet] {
  ffi_tx_wrapper_ref(@ffi.js(self)).cast()
}

///|
/// Return the `Order` used to prioritize elements in `self` (`TxPriorityQueue.ord`).
///
/// - **Upstream**: `effect/TxPriorityQueue.TxPriorityQueue.ord`
pub fn TxPriorityQueue::ord(self : TxPriorityQueue) -> Order {
  ffi_tx_priority_queue_ord(@ffi.js(self)).cast()
}

///|
/// Access the underlying `TxRef[Chunk]` backing `self` (`TxPriorityQueue.ref`).
///
/// - **Upstream**: `effect/TxPriorityQueue.TxPriorityQueue.ref`
pub fn TxPriorityQueue::ref_(self : TxPriorityQueue) -> TxRef[Chunk] {
  ffi_tx_wrapper_ref(@ffi.js(self)).cast()
}

///|
/// Buffering strategy of a `TxPubSub` (`"bounded" | "unbounded" | "dropping" | "sliding"`).
#derive(Eq, Debug)
pub(all) enum TxPubSubStrategy {
  Bounded
  Unbounded
  Dropping
  Sliding
}

///|
pub extend TxPubSubStrategy with Eq::{equal, not_equal}

///|
pub extend TxPubSubStrategy with Debug::{to_repr}

///|
pub impl Show for TxPubSubStrategy with fn output(self, logger) {
  let s = match self {
    Bounded => "bounded"
    Unbounded => "unbounded"
    Dropping => "dropping"
    Sliding => "sliding"
  }
  logger.write_string(s)
}

///|
pub extend TxPubSubStrategy with Show::{to_string, output}

///|
/// Parse an upstream `TxPubSub` strategy literal string into `TxPubSubStrategy`.
///
/// - **Extension**: MoonBit idiomatic string parser for `TxPubSubStrategy` in `opraying/effect/State`.
pub fn TxPubSubStrategy::from_string(s : String) -> TxPubSubStrategy? {
  match s {
    "bounded" => Some(Bounded)
    "unbounded" => Some(Unbounded)
    "dropping" => Some(Dropping)
    "sliding" => Some(Sliding)
    _ => None
  }
}

///|
/// Return the buffering strategy configured for `self` (`TxPubSub.strategy`).
///
/// - **Upstream**: `effect/TxPubSub.TxPubSub.strategy`
pub fn TxPubSub::strategy(self : TxPubSub) -> TxPubSubStrategy {
  TxPubSubStrategy::from_string(ffi_tx_pub_sub_strategy(@ffi.js(self))).unwrap_or(
    Unbounded,
  )
}

///|
/// Access the underlying `TxRef[Double]` holding available permits (`TxSemaphore.permitsRef`).
///
/// - **Upstream**: `effect/TxSemaphore.TxSemaphore.permitsRef`
pub fn TxSemaphore::permits_ref(self : TxSemaphore) -> TxRef[Double] {
  ffi_tx_semaphore_permits_ref(@ffi.js(self)).cast()
}
