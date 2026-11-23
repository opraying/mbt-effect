///|
/// `SubscriptionRef<A>` of Effect: a Ref whose current value and every later
/// change can be observed as a stream (`@Stream.Stream::changes(ref)`).
#external
pub type SubscriptionRef[A]

///|
pub fn[A, E, R] SubscriptionRef::make(
  value : A,
) -> @Effect.Effect[SubscriptionRef[A], E, R] {
  ffi_sub_make(@ffi.js(value)).cast()
}

///|
pub fn[A, E, R] SubscriptionRef::get(
  self : SubscriptionRef[A],
) -> @Effect.Effect[A, E, R] {
  ffi_sub_get(@ffi.js(self)).cast()
}

///|
pub fn[A, E, R] SubscriptionRef::set(
  self : SubscriptionRef[A],
  value : A,
) -> @Effect.Effect[Unit, E, R] {
  @ffi.ffi_map(ffi_sub_set(@ffi.js(self), @ffi.js(value)), fn(_) { @ffi.js(()) }).cast()
}

///|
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
pub fn[A, E, R] SubscriptionRef::get_and_update(
  self : SubscriptionRef[A],
  f : (A) -> A,
) -> @Effect.Effect[A, E, R] {
  ffi_sub_get_and_update(@ffi.js(self), fn(a) { @ffi.js(f(a.cast())) }).cast()
}

///|
/// Change the value and return something computed from the old one:
/// `f` returns `(result, new_value)`.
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
pub fn[A, E, R] SynchronizedRef::make(
  value : A,
) -> @Effect.Effect[SynchronizedRef[A], E, R] {
  ffi_sync_make(@ffi.js(value)).cast()
}

///|
pub fn[A, E, R] SynchronizedRef::get(
  self : SynchronizedRef[A],
) -> @Effect.Effect[A, E, R] {
  ffi_sync_get(@ffi.js(self)).cast()
}

///|
pub fn[A, E, R] SynchronizedRef::set(
  self : SynchronizedRef[A],
  value : A,
) -> @Effect.Effect[Unit, E, R] {
  @ffi.ffi_map(ffi_sync_set(@ffi.js(self), @ffi.js(value)), fn(_) {
    @ffi.js(())
  }).cast()
}

///|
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
pub fn[A, E, R] SynchronizedRef::get_and_update(
  self : SynchronizedRef[A],
  f : (A) -> A,
) -> @Effect.Effect[A, E, R] {
  ffi_sync_get_and_update(@ffi.js(self), fn(a) { @ffi.js(f(a.cast())) }).cast()
}

///|
/// Change the value and return something computed from the old one:
/// `f` returns `(result, new_value)`.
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
