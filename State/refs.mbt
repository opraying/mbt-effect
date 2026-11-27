///|
/// `SubscriptionRef<A>` of Effect: a Ref whose current value and every later
/// change can be observed as a stream (`@Stream.Stream::changes(ref)`).
#external
pub type SubscriptionRef[A]

///|
/// - **Upstream**: `effect/SubscriptionRef.make`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/SubscriptionRef#make
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/SubscriptionRef.ts#L116
pub fn[A, E, R] SubscriptionRef::make(
  value : A,
) -> @Effect.Effect[SubscriptionRef[A], E, R] {
  ffi_sub_make(@ffi.js(value)).cast()
}

///|
/// - **Upstream**: `effect/SubscriptionRef.get`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/SubscriptionRef#get
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/SubscriptionRef.ts#L223
pub fn[A, E, R] SubscriptionRef::get(
  self : SubscriptionRef[A],
) -> @Effect.Effect[A, E, R] {
  ffi_sub_get(@ffi.js(self)).cast()
}

///|
/// - **Upstream**: `effect/SubscriptionRef.set`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/SubscriptionRef#set
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/SubscriptionRef.ts#L1240
pub fn[A, E, R] SubscriptionRef::set(
  self : SubscriptionRef[A],
  value : A,
) -> @Effect.Effect[Unit, E, R] {
  @ffi.ffi_map(ffi_sub_set(@ffi.js(self), @ffi.js(value)), fn(_) { @ffi.js(()) }).cast()
}

///|
/// - **Upstream**: `effect/SubscriptionRef.update`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/SubscriptionRef#update
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/SubscriptionRef.ts#L1395
pub fn[A, E, R] SubscriptionRef::update(
  self : SubscriptionRef[A],
  f : (A) -> A,
) -> @Effect.Effect[Unit, E, R] {
  @ffi.ffi_map(ffi_sub_update(@ffi.js(self), fn(a) { @ffi.js(f(a.cast())) }), fn(
    _,
  ) {
    @ffi.js(())
  }).cast()
}

///|
/// - **Upstream**: `effect/SubscriptionRef.getAndUpdate`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/SubscriptionRef#getAndUpdate
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/SubscriptionRef.ts#L336
pub fn[A, E, R] SubscriptionRef::get_and_update(
  self : SubscriptionRef[A],
  f : (A) -> A,
) -> @Effect.Effect[A, E, R] {
  ffi_sub_get_and_update(@ffi.js(self), fn(a) { @ffi.js(f(a.cast())) }).cast()
}

///|
/// Change the value and return something computed from the old one:
/// `f` returns `(result, new_value)`.
///
/// - **Upstream**: `effect/SubscriptionRef.modify`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/SubscriptionRef#modify
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/SubscriptionRef.ts#L776
pub fn[A, B, E, R] SubscriptionRef::modify(
  self : SubscriptionRef[A],
  f : (A) -> (B, A),
) -> @Effect.Effect[B, E, R] {
  ffi_sub_modify(@ffi.js(self), fn(a) {
    let (b, next) = f(a.cast())
    @ffi.ffi_pair(@ffi.js(b), @ffi.js(next))
  }).cast()
}

///|
/// `SynchronizedRef<A>` of Effect: a Ref whose updates may be effects; they
/// run one at a time, so a read-compute-write is atomic even across awaits.
#external
pub type SynchronizedRef[A]

///|
/// - **Upstream**: `effect/SynchronizedRef.make`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/SynchronizedRef#make
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/SynchronizedRef.ts#L96
pub fn[A, E, R] SynchronizedRef::make(
  value : A,
) -> @Effect.Effect[SynchronizedRef[A], E, R] {
  ffi_sync_make(@ffi.js(value)).cast()
}

///|
/// - **Upstream**: `effect/SynchronizedRef.get`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/SynchronizedRef#get
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/SynchronizedRef.ts#L129
pub fn[A, E, R] SynchronizedRef::get(
  self : SynchronizedRef[A],
) -> @Effect.Effect[A, E, R] {
  ffi_sync_get(@ffi.js(self)).cast()
}

///|
/// - **Upstream**: `effect/SynchronizedRef.set`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/SynchronizedRef#set
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/SynchronizedRef.ts#L731
pub fn[A, E, R] SynchronizedRef::set(
  self : SynchronizedRef[A],
  value : A,
) -> @Effect.Effect[Unit, E, R] {
  @ffi.ffi_map(ffi_sync_set(@ffi.js(self), @ffi.js(value)), fn(_) {
    @ffi.js(())
  }).cast()
}

///|
/// - **Upstream**: `effect/SynchronizedRef.update`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/SynchronizedRef#update
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/SynchronizedRef.ts#L843
pub fn[A, E, R] SynchronizedRef::update(
  self : SynchronizedRef[A],
  f : (A) -> A,
) -> @Effect.Effect[Unit, E, R] {
  @ffi.ffi_map(ffi_sync_update(@ffi.js(self), fn(a) { @ffi.js(f(a.cast())) }), fn(
    _,
  ) {
    @ffi.js(())
  }).cast()
}

///|
/// - **Upstream**: `effect/SynchronizedRef.getAndUpdate`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/SynchronizedRef#getAndUpdate
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/SynchronizedRef.ts#L208
pub fn[A, E, R] SynchronizedRef::get_and_update(
  self : SynchronizedRef[A],
  f : (A) -> A,
) -> @Effect.Effect[A, E, R] {
  ffi_sync_get_and_update(@ffi.js(self), fn(a) { @ffi.js(f(a.cast())) }).cast()
}

///|
/// Change the value and return something computed from the old one:
/// `f` returns `(result, new_value)`.
///
/// - **Upstream**: `effect/SynchronizedRef.modify`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/SynchronizedRef#modify
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/SynchronizedRef.ts#L472
pub fn[A, B, E, R] SynchronizedRef::modify(
  self : SynchronizedRef[A],
  f : (A) -> (B, A),
) -> @Effect.Effect[B, E, R] {
  ffi_sync_modify(@ffi.js(self), fn(a) {
    let (b, next) = f(a.cast())
    @ffi.ffi_pair(@ffi.js(b), @ffi.js(next))
  }).cast()
}

///|
/// Update with an effect. Other updates wait until it is done.
///
/// - **Upstream**: `effect/SynchronizedRef.updateEffect`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/SynchronizedRef#updateEffect
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/SynchronizedRef.ts#L905
pub fn[A, E, R] SynchronizedRef::update_effect(
  self : SynchronizedRef[A],
  f : (A) -> @Effect.Effect[A, E, R],
) -> @Effect.Effect[Unit, E, R] {
  @ffi.ffi_map(
    ffi_sync_update_effect(@ffi.js(self), fn(a) { @ffi.js(f(a.cast())) }),
    fn(_) { @ffi.js(()) },
  ).cast()
}

///|
/// `modify` with an effect: `f` returns `(result, new_value)`.
///
/// - **Upstream**: `effect/SynchronizedRef.modifyEffect`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/SynchronizedRef#modifyEffect
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/SynchronizedRef.ts#L531
pub fn[A, B, E, R] SynchronizedRef::modify_effect(
  self : SynchronizedRef[A],
  f : (A) -> @Effect.Effect[(B, A), E, R],
) -> @Effect.Effect[B, E, R] {
  ffi_sync_modify_effect(@ffi.js(self), fn(a) {
    @ffi.ffi_map(@ffi.js(f(a.cast())), fn(pair) {
      let (b, next) : (B, A) = pair.cast()
      @ffi.ffi_pair(@ffi.js(b), @ffi.js(next))
    })
  }).cast()
}

///|
/// Access the underlying `PubSub[A]` broadcasting changes for `self` (`SubscriptionRef.pubsub`).
///
/// - **Upstream**: `effect/SubscriptionRef.SubscriptionRef.pubsub`
pub fn[A] SubscriptionRef::pubsub(self : SubscriptionRef[A]) -> PubSub[A] {
  ffi_subscription_ref_pubsub(@ffi.js(self)).cast()
}

///|
/// Access the `Semaphore` serializing updates to `self` (`SubscriptionRef.semaphore`).
///
/// - **Upstream**: `effect/SubscriptionRef.SubscriptionRef.semaphore`
pub fn[A] SubscriptionRef::semaphore(self : SubscriptionRef[A]) -> Semaphore {
  ffi_subscription_ref_semaphore(@ffi.js(self)).cast()
}

///|
/// Access the `Semaphore` serializing effectful updates to `self` (`SynchronizedRef.semaphore`).
///
/// - **Upstream**: `effect/SynchronizedRef.SynchronizedRef.semaphore`
pub fn[A] SynchronizedRef::semaphore(self : SynchronizedRef[A]) -> Semaphore {
  ffi_synchronized_ref_semaphore(@ffi.js(self)).cast()
}
