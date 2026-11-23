///|
/// An Effect (TypeScript) value seen from MoonBit.
///
/// `Effect[A, E, R]` *is* the JavaScript `Effect<A, E, R>` object: the type
/// parameters are phantom, the value crosses the FFI unchanged in both
/// directions.
///
/// - `A`: success value.
/// - `E`: typed failure. Usually a `suberror`, so it can be re-raised with
///   `raise E` inside `gen`.
/// - `R`: the services the effect needs from the Effect `Context`. `R` is a
///   bundle of `Provided[S]` proofs; a requirement is a trait bound on it
///   (`fn[R : HasDb + HasLog]`), and an effect that needs nothing is
///   polymorphic in `R`.
#external
pub type Effect[A, E, R]

///|
/// The environment of a runnable effect: it implements no capability trait,
/// so `Effect[A, E, NoEnv]` proves that every requirement was provided.
pub(all) struct NoEnv {}

///|
/// The error type of an effect that must not fail (a finalizer). It has no
/// accessible constructor, and effects that cannot fail are polymorphic in
/// `E`, so they fit.
#warnings("-unused_constructor")
pub suberror NoError {
  NoError
}

///|
/// View a JavaScript value as an effect. Unchecked: this is how a binding
/// states the type of an Effect produced by TypeScript code.
pub fn[T, A, E, R] unsafe_from_js(value : T) -> Effect[A, E, R] = "%identity"

///|
pub fn[A, E, R] succeed(value : A) -> Effect[A, E, R] {
  @ffi.ffi_succeed(@ffi.js(value)).cast()
}

///|
pub fn[A, E, R] fail(error : E) -> Effect[A, E, R] {
  @ffi.ffi_fail(@ffi.js(error)).cast()
}

///|
/// A defect: an unexpected failure outside the typed error channel.
pub fn[A, E, R] die(message : String) -> Effect[A, E, R] {
  @ffi.ffi_die(@ffi.ffi_new_error(message)).cast()
}

///|
/// Lazily run a pure, non-raising computation.
pub fn[A, E, R] sync(f : () -> A) -> Effect[A, E, R] {
  @ffi.ffi_sync(fn() { @ffi.js(f()) }).cast()
}

///|
/// Lazily run a MoonBit function that may `raise E`; the raised error
/// becomes the typed failure.
pub fn[A, E : Error, R] attempt(f : () -> A raise E) -> Effect[A, E, R] {
  @ffi.ffi_suspend(fn() {
    let r : Result[A, E] = Ok(f()) catch { e => Err(e) }
    match r {
      Ok(a) => @ffi.ffi_succeed(@ffi.js(a))
      Err(e) => @ffi.ffi_fail(@ffi.js(e))
    }
  }).cast()
}

///|
pub fn[A, E, R] defer_(f : () -> Effect[A, E, R]) -> Effect[A, E, R] {
  @ffi.ffi_suspend(fn() { @ffi.js(f()) }).cast()
}

///|
pub fn[A, B, E, R] Effect::map(
  self : Effect[A, E, R],
  f : (A) -> B,
) -> Effect[B, E, R] {
  @ffi.ffi_map(@ffi.js(self), fn(a) { @ffi.js(f(a.cast())) }).cast()
}

///|
pub fn[A, B, E, R] Effect::flat_map(
  self : Effect[A, E, R],
  f : (A) -> Effect[B, E, R],
) -> Effect[B, E, R] {
  @ffi.ffi_flat_map(@ffi.js(self), fn(a) { @ffi.js(f(a.cast())) }).cast()
}

///|
pub fn[A, B, E, R] Effect::tap(
  self : Effect[A, E, R],
  f : (A) -> Effect[B, E, R],
) -> Effect[A, E, R] {
  @ffi.ffi_tap(@ffi.js(self), fn(a) { @ffi.js(f(a.cast())) }).cast()
}

///|
/// Recover from every typed failure; the error type changes to `E2`.
pub fn[A, E, E2, R] Effect::catch_(
  self : Effect[A, E, R],
  f : (E) -> Effect[A, E2, R],
) -> Effect[A, E2, R] {
  @ffi.ffi_catch(@ffi.js(self), fn(e) { @ffi.js(f(e.cast())) }).cast()
}

///|
/// Recover from some typed failures: `None` keeps the failure.
pub fn[A, E, R] Effect::catch_some(
  self : Effect[A, E, R],
  f : (E) -> Effect[A, E, R]?,
) -> Effect[A, E, R] {
  @ffi.ffi_catch(@ffi.js(self), fn(e) {
    match f(e.cast()) {
      Some(recovery) => @ffi.js(recovery)
      None => @ffi.ffi_fail(e)
    }
  }).cast()
}

///|
pub fn[A, E, E2, R] Effect::map_error(
  self : Effect[A, E, R],
  f : (E) -> E2,
) -> Effect[A, E2, R] {
  @ffi.ffi_map_error(@ffi.js(self), fn(e) { @ffi.js(f(e.cast())) }).cast()
}

///|
/// Widen a precise error type to the open `Error` type (the MoonBit
/// counterpart of an error union).
pub fn[A, E : Error, R] Effect::widen(
  self : Effect[A, E, R],
) -> Effect[A, Error, R] = "%identity"

///|
/// Run `finalizer` when the effect ends: success, failure or interruption.
pub fn[A, E, R] Effect::ensuring(
  self : Effect[A, E, R],
  finalizer : Effect[Unit, NoError, R],
) -> Effect[A, E, R] {
  @ffi.ffi_ensuring(@ffi.js(self), @ffi.js(finalizer)).cast()
}

///|
pub fn[A, E, R] Effect::on_interrupt(
  self : Effect[A, E, R],
  finalizer : Effect[Unit, NoError, R],
) -> Effect[A, E, R] {
  @ffi.ffi_on_interrupt(@ffi.js(self), fn(_) { @ffi.js(finalizer) }).cast()
}

///|
/// Run every effect and collect the results in order. `concurrency=0` is
/// unbounded; the default `1` is sequential.
pub fn[A, E, R] all(
  effects : Array[Effect[A, E, R]],
  concurrency~ : Int32 = 1,
) -> Effect[Array[A], E, R] {
  let xs : FixedArray[@ffi.Js] = FixedArray::makei(effects.length(), fn(i) {
    @ffi.js(effects[i])
  })
  @ffi.ffi_map(@ffi.ffi_all(xs, @ffi.ffi_concurrency(concurrency)), fn(out) {
    let out : FixedArray[A] = out.cast()
    @ffi.js(Array::from_fixed_array(out))
  }).cast()
}

///|
pub fn[E, R] sleep(millis : Int32) -> Effect[Unit, E, R] {
  @ffi.ffi_map(@ffi.ffi_sleep(millis), fn(_) { @ffi.js(()) }).cast()
}

///|
/// `Some(a)` if the effect finishes within `millis`, else `None` (the effect
/// is interrupted).
pub fn[A, E, R] Effect::timeout(
  self : Effect[A, E, R],
  millis : Int32,
) -> Effect[A?, E, R] {
  @ffi.ffi_map(@ffi.ffi_timeout_option(@ffi.js(self), millis), fn(o) {
    let r : A? = if @ffi.ffi_option_is_some(o) {
      Some(@ffi.ffi_option_value(o).cast())
    } else {
      None
    }
    @ffi.js(r)
  }).cast()
}

///|
/// `timeout` as a function, for pipelines:
/// `@Effect.gen(g => ...) |> @Effect.scoped |> @Effect.timeout(20)`.
/// A pipeline is checked like a call, so the `gen` block gets its expected
/// type; a method chain (`gen(...).timeout(20)`) does not give it one.
pub fn[A, E, R] timeout(
  effect : Effect[A, E, R],
  millis : Int32,
) -> Effect[A?, E, R] {
  effect.timeout(millis)
}

///|
/// Delay execution of `self` by `millis`.
pub fn[A, E, R] Effect::delay(
  self : Effect[A, E, R],
  millis : Int32,
) -> Effect[A, E, R] {
  @ffi.ffi_delay(@ffi.js(self), millis).cast()
}

///|
pub fn[A, E, R] delay(
  effect : Effect[A, E, R],
  millis : Int32,
) -> Effect[A, E, R] {
  effect.delay(millis)
}

///|
/// Race two effects; the loser is interrupted cleanly.
pub fn[A, E, R] Effect::race(
  self : Effect[A, E, R],
  that : Effect[A, E, R],
) -> Effect[A, E, R] {
  @ffi.ffi_race(@ffi.js(self), @ffi.js(that)).cast()
}

///|
pub fn[A, E, R] race(
  self_ : Effect[A, E, R],
  that : Effect[A, E, R],
) -> Effect[A, E, R] {
  self_.race(that)
}

///|
/// Run `self` then `that` and pair their results.
pub fn[A, B, E, R] Effect::zip(
  self : Effect[A, E, R],
  that : Effect[B, E, R],
) -> Effect[(A, B), E, R] {
  @ffi.ffi_map(@ffi.ffi_zip(@ffi.js(self), @ffi.js(that)), fn(pair) {
    let xs : FixedArray[@ffi.Js] = pair.cast()
    let out : (A, B) = (xs[0].cast(), xs[1].cast())
    @ffi.js(out)
  }).cast()
}

///|
/// An effect that cannot fail, at any error type. Identity: `NoError` has
/// no value, so nothing can be mis-typed.
pub fn[A, E, R] Effect::from_infallible(
  self : Effect[A, NoError, R],
) -> Effect[A, E, R] = "%identity"

///|
/// A running fiber.
#external
pub type Fiber[A, E]

///|
/// Fork as a child of the current fiber.
pub fn[A, E, E2, R] Effect::fork(
  self : Effect[A, E, R],
) -> Effect[Fiber[A, E], E2, R] {
  @ffi.ffi_fork_child(@ffi.js(self)).cast()
}

///|
pub fn[A, E, R] Fiber::join(self : Fiber[A, E]) -> Effect[A, E, R] {
  @ffi.ffi_fiber_join(@ffi.js(self)).cast()
}

///|
pub fn[A, E, E2, R] Fiber::interrupt(self : Fiber[A, E]) -> Effect[Unit, E2, R] {
  @ffi.ffi_map(@ffi.ffi_fiber_interrupt(@ffi.js(self)), fn(_) { @ffi.js(()) }).cast()
}

///|
/// An effect that needs nothing fits any environment. Identity.
pub fn[A, E, R] Effect::relax(self : Effect[A, E, NoEnv]) -> Effect[A, E, R] = "%identity"

///|
/// Execute `self` inside an atomic software transaction (`Effect.tx`), so
/// `TxRef` reads and writes commit atomically.
pub fn[A, E, R] Effect::tx(self : Effect[A, E, R]) -> Effect[A, E, R] {
  @ffi.ffi_tx(@ffi.js(self)).cast()
}

///|
/// Retry the enclosing `Effect::tx` transaction once a `TxRef` read so far changes.
pub fn[A, E, R] tx_retry() -> Effect[A, E, R] {
  @ffi.ffi_tx_retry().cast()
}
