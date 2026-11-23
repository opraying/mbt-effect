///|
/// `Ref<A>` of Effect: a mutable cell whose operations are effects.
#external
pub type Ref[A]

///|
pub fn[A, E, R] Ref::make(value : A) -> @Effect.Effect[Ref[A], E, R] {
  @ffi.ffi_ref_make(@ffi.js(value)).cast()
}

///|
pub fn[A, E, R] Ref::get(self : Ref[A]) -> @Effect.Effect[A, E, R] {
  @ffi.ffi_ref_get(@ffi.js(self)).cast()
}

///|
pub fn[A, E, R] Ref::set(
  self : Ref[A],
  value : A,
) -> @Effect.Effect[Unit, E, R] {
  @ffi.ffi_map(@ffi.ffi_ref_set(@ffi.js(self), @ffi.js(value)), fn(_) {
    @ffi.js(())
  }).cast()
}

///|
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
pub fn[A, E, R] Ref::update_and_get(
  self : Ref[A],
  f : (A) -> A,
) -> @Effect.Effect[A, E, R] {
  @ffi.ffi_ref_update_and_get(@ffi.js(self), fn(a) { @ffi.js(f(a.cast())) }).cast()
}

///|
pub fn[A, E, R] Ref::get_and_set(
  self : Ref[A],
  value : A,
) -> @Effect.Effect[A, E, R] {
  @ffi.ffi_ref_get_and_set(@ffi.js(self), @ffi.js(value)).cast()
}

///|
pub fn[A, E, R] Ref::get_and_update(
  self : Ref[A],
  f : (A) -> A,
) -> @Effect.Effect[A, E, R] {
  ffi_ref_get_and_update(@ffi.js(self), fn(a) { @ffi.js(f(a.cast())) }).cast()
}

///|
/// Change the value and return something computed from the old one:
/// `f` returns `(result, new_value)`.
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
pub fn[A, E, E2, R] Deferred::make() -> @Effect.Effect[Deferred[A, E], E2, R] {
  @ffi.ffi_deferred_make().cast()
}

///|
/// Wait for the value; fails with the deferred's failure.
pub fn[A, E, R] Deferred::wait(
  self : Deferred[A, E],
) -> @Effect.Effect[A, E, R] {
  @ffi.ffi_deferred_await(@ffi.js(self)).cast()
}

///|
/// Complete with a value. `false` if it was already completed.
pub fn[A, E, E2, R] Deferred::succeed(
  self : Deferred[A, E],
  value : A,
) -> @Effect.Effect[Bool, E2, R] {
  @ffi.ffi_deferred_succeed(@ffi.js(self), @ffi.js(value)).cast()
}

///|
/// Complete with a failure. `false` if it was already completed.
pub fn[A, E, E2, R] Deferred::fail(
  self : Deferred[A, E],
  error : E,
) -> @Effect.Effect[Bool, E2, R] {
  @ffi.ffi_deferred_fail(@ffi.js(self), @ffi.js(error)).cast()
}

///|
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
pub fn[A, E, R] Queue::bounded(
  capacity : Int32,
) -> @Effect.Effect[Queue[A], E, R] {
  @ffi.ffi_queue_bounded(capacity).cast()
}

///|
pub fn[A, E, R] Queue::unbounded() -> @Effect.Effect[Queue[A], E, R] {
  @ffi.ffi_queue_unbounded().cast()
}

///|
/// `false` if the queue has been ended or shut down.
pub fn[A, E, R] Queue::offer(
  self : Queue[A],
  value : A,
) -> @Effect.Effect[Bool, E, R] {
  @ffi.ffi_queue_offer(@ffi.js(self), @ffi.js(value)).cast()
}

///|
/// The next element; `None` once the queue has been ended and drained.
/// (Effect signals that with a `Cause.Done` failure; it never reaches `E`.)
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
pub fn[A, E, R] Queue::end(self : Queue[A]) -> @Effect.Effect[Unit, E, R] {
  @ffi.ffi_map(@ffi.ffi_queue_end(@ffi.js(self)), fn(_) { @ffi.js(()) }).cast()
}

///|
pub fn[A, E, R] Queue::size(self : Queue[A]) -> @Effect.Effect[Int32, E, R] {
  @ffi.ffi_queue_size(@ffi.js(self)).cast()
}

///|
/// Offer a batch of values (`Queue.offerAll`). Returns `true` when every
/// element was accepted, or `false` if the queue ended before accepting all.
pub fn[A, E, R] Queue::offer_all(
  self : Queue[A],
  values : Array[A],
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
pub fn[A, E, R] Queue::take_all(
  self : Queue[A],
) -> @Effect.Effect[Array[A], E, R] {
  @ffi.ffi_map(ffi_queue_clear(@ffi.js(self)), fn(xs) {
    let raw : FixedArray[A] = xs.cast()
    @ffi.js(Array::from_fixed_array(raw))
  }).cast()
}

///|
pub fn[A, E, R] Queue::is_empty(self : Queue[A]) -> @Effect.Effect[Bool, E, R] {
  self.size().map(fn(n) { n == 0 })
}

///|
pub fn[A, E, R] Queue::is_full(self : Queue[A]) -> @Effect.Effect[Bool, E, R] {
  ffi_queue_is_full(@ffi.js(self)).cast()
}

///|
/// Maximum capacity for a bounded queue (`Some(n)`), or `None` for an unbounded queue.
pub fn[A] Queue::capacity(self : Queue[A]) -> Int32? {
  let q = @ffi.js(self)
  if ffi_queue_has_finite_capacity(q) {
    Some(ffi_queue_capacity_int(q))
  } else {
    None
  }
}
