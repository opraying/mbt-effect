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
pub fn[D : ToDuration, E, R] sleep(duration : D) -> Effect[Unit, E, R] {
  let d = duration.to_duration()
  @ffi.ffi_map(@ffi.ffi_sleep(@ffi.js(d)), fn(_) { @ffi.js(()) }).cast()
}

///|
/// `Some(a)` if the effect finishes within `duration`, else `None` (the effect
/// is interrupted). Accepts `Int` millis, `Duration`, or `"5 seconds"`.
pub fn[A, E, R, D : ToDuration] Effect::timeout(
  self : Effect[A, E, R],
  duration : D,
) -> Effect[A?, E, R] {
  let d = duration.to_duration()
  @ffi.ffi_map(@ffi.ffi_timeout_option(@ffi.js(self), @ffi.js(d)), fn(o) {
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
pub fn[A, E, R, D : ToDuration] timeout(
  effect : Effect[A, E, R],
  duration : D,
) -> Effect[A?, E, R] {
  effect.timeout(duration)
}

///|
/// Interrupt `self` if it exceeds `duration` and run `on_timeout` (`Effect.timeoutOrElse`).
pub fn[A, E, R, D : ToDuration] Effect::timeout_or_else(
  self : Effect[A, E, R],
  duration : D,
  on_timeout : () -> Effect[A, E, R],
) -> Effect[A, E, R] {
  let d = duration.to_duration()
  @ffi.ffi_timeout_or_else(
    @ffi.js(self),
    @ffi.ffi_timeout_or_else_opts(@ffi.js(d), fn() { @ffi.js(on_timeout()) }),
  ).cast()
}

///|
/// Delay execution of `self` by `duration` (`Int` millis, `Duration`, or string).
pub fn[A, E, R, D : ToDuration] Effect::delay(
  self : Effect[A, E, R],
  duration : D,
) -> Effect[A, E, R] {
  let d = duration.to_duration()
  @ffi.ffi_delay(@ffi.js(self), @ffi.js(d)).cast()
}

///|
pub fn[A, E, R, D : ToDuration] delay(
  effect : Effect[A, E, R],
  duration : D,
) -> Effect[A, E, R] {
  effect.delay(duration)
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

// ---- Idiomatic MoonBit bridges & TypeScript Effect combinators -----------------

///|
/// Succeed with `()` (`Effect.void`).
pub fn[E, R] unit() -> Effect[Unit, E, R] {
  succeed(())
}

///|
/// Lift a MoonBit `Result[A, E]` into `Effect[A, E, R]`.
pub fn[A, E, R] from_result(res : Result[A, E]) -> Effect[A, E, R] {
  match res {
    Ok(a) => succeed(a)
    Err(e) => fail(e)
  }
}

///|
/// Lift a MoonBit `A?` into `Effect[A, E, R]`, failing with `on_none()` on `None`.
pub fn[A, E, R] from_option(opt : A?, on_none : () -> E) -> Effect[A, E, R] {
  match opt {
    Some(a) => succeed(a)
    None => sync(on_none).flat_map(fail)
  }
}

///|
/// Replace the success value with a constant `value` (`Effect.as`).
pub fn[A, B, E, R] Effect::as_(
  self : Effect[A, E, R],
  value : B,
) -> Effect[B, E, R] {
  @ffi.ffi_as(@ffi.js(self), @ffi.js(value)).cast()
}

///|
/// Discard the success value (`Effect.asVoid`).
pub fn[A, E, R] Effect::as_unit(self : Effect[A, E, R]) -> Effect[Unit, E, R] {
  self.map(fn(_) { () })
}

///|
/// Discard both success and typed failure (`Effect.ignore`), producing an
/// infallible `Effect[Unit, E2, R]`.
pub fn[A, E, E2, R] Effect::ignore(
  self : Effect[A, E, R],
) -> Effect[Unit, E2, R] {
  @ffi.ffi_map(@ffi.ffi_ignore(@ffi.js(self)), fn(_) { @ffi.js(()) }).cast()
}

///|
/// Sequence `that` after `self`, keeping `that`'s value (`Effect.andThen` / `*>`).
pub fn[A, B, E, R] Effect::and_then(
  self : Effect[A, E, R],
  that : Effect[B, E, R],
) -> Effect[B, E, R] {
  @ffi.ffi_and_then(@ffi.js(self), @ffi.js(that)).cast()
}

///|
/// Sequence `that` after `self`, keeping `self`'s value (`<*`).
pub fn[A, B, E, R] Effect::zip_left(
  self : Effect[A, E, R],
  that : Effect[B, E, R],
) -> Effect[A, E, R] {
  self.flat_map(fn(a) { that.as_(a) })
}

///|
/// Observe typed failures without recovering (`Effect.tapError`).
pub fn[A, B, E, R] Effect::tap_error(
  self : Effect[A, E, R],
  f : (E) -> Effect[B, E, R],
) -> Effect[A, E, R] {
  @ffi.ffi_tap_error(@ffi.js(self), fn(e) { @ffi.js(f(e.cast())) }).cast()
}

///|
/// Recover from failures matching `pred` (`Effect.catchIf`).
pub fn[A, E, R] Effect::catch_if(
  self : Effect[A, E, R],
  pred : (E) -> Bool,
  handler : (E) -> Effect[A, E, R],
) -> Effect[A, E, R] {
  @ffi.ffi_catch_if(@ffi.js(self), fn(e) { pred(e.cast()) }, fn(e) {
    @ffi.js(handler(e.cast()))
  }).cast()
}

///|
/// Fall back to `fallback()` on any typed failure (`Effect.orElse`).
pub fn[A, E, E2, R] Effect::or_else(
  self : Effect[A, E, R],
  fallback : () -> Effect[A, E2, R],
) -> Effect[A, E2, R] {
  self.catch_(fn(_) { fallback() })
}

///|
/// Recover from any typed failure with a pure fallback value (`Effect.orElseSucceed`).
pub fn[A, E, E2, R] Effect::or_else_succeed(
  self : Effect[A, E, R],
  fallback : () -> A,
) -> Effect[A, E2, R] {
  @ffi.ffi_or_else_succeed(@ffi.js(self), fn() { @ffi.js(fallback()) }).cast()
}

///|
/// Recover from every typed failure with a pure function `(E) -> A`
/// (shorthand for `self.catch_(e => succeed(f(e)))`).
pub fn[A, E, E2, R] Effect::catch_all_succeed(
  self : Effect[A, E, R],
  f : (E) -> A,
) -> Effect[A, E2, R] {
  self.catch_(fn(e) { succeed(f(e)) })
}

///|
/// Escalate any typed failure `E : Show` into an untyped defect (`Effect.orDie`).
pub fn[A, E : Show, E2, R] Effect::or_die(
  self : Effect[A, E, R],
) -> Effect[A, E2, R] {
  self.catch_(fn(e) { die(e.to_string()) })
}

///|
/// Escalate typed failures into defects with a custom formatter (`Effect.orDieWith`).
pub fn[A, E, E2, R] Effect::or_die_with(
  self : Effect[A, E, R],
  format : (E) -> String,
) -> Effect[A, E2, R] {
  self.catch_(fn(e) { die(format(e)) })
}

///|
/// Swap the success and failure channels (`Effect.flip`).
pub fn[A, E, R] Effect::flip(self : Effect[A, E, R]) -> Effect[E, A, R] {
  @ffi.ffi_flip(@ffi.js(self)).cast()
}

///|
/// Repeat `self` forever until it fails or is interrupted (`Effect.forever`).
pub fn[A, B, E, R] Effect::forever(self : Effect[A, E, R]) -> Effect[B, E, R] {
  @ffi.ffi_forever(@ffi.js(self)).cast()
}

///|
/// Repeat `self` `n` additional times (`Effect.repeatN`).
pub fn[A, E, R] Effect::repeat_n(
  self : Effect[A, E, R],
  n : Int32,
) -> Effect[A, E, R] {
  @ffi.ffi_repeat_n(@ffi.js(self), n).cast()
}

///|
/// Retry `self` up to `times` times on typed failure without importing `@Schedule`.
pub fn[A, E, R] Effect::retry_n(
  self : Effect[A, E, R],
  times : Int32,
  while_? : (E) -> Bool,
) -> Effect[A, E, R] {
  let pred = match while_ {
    Some(f) => @ffi.js(fn(e : @ffi.Js) -> Bool { f(e.cast()) })
    None => @ffi.ffi_undefined()
  }
  @ffi.ffi_retry(@ffi.js(self), @ffi.ffi_retry_options(times, pred)).cast()
}

///|
/// Convert typed failure into `None` and success into `Some(a)` (`Effect.option`).
pub fn[A, E, E2, R] Effect::option(self : Effect[A, E, R]) -> Effect[A?, E2, R] {
  @ffi.ffi_map(@ffi.ffi_option(@ffi.js(self)), fn(o) {
    let r : A? = if @ffi.ffi_option_is_some(o) {
      Some(@ffi.ffi_option_value(o).cast())
    } else {
      None
    }
    @ffi.js(r)
  }).cast()
}

///|
/// Reify typed failure and success as MoonBit `Result[A, E]` (`Effect.result`).
pub fn[A, E, E2, R] Effect::result(
  self : Effect[A, E, R],
) -> Effect[Result[A, E], E2, R] {
  @ffi.ffi_map(@ffi.ffi_result(@ffi.js(self)), fn(r) {
    let out : Result[A, E] = if @ffi.ffi_result_is_ok(r) {
      Ok(@ffi.ffi_result_ok(r).cast())
    } else {
      Err(@ffi.ffi_result_err(r).cast())
    }
    @ffi.js(out)
  }).cast()
}

///|
/// Unwrap an `Effect[A?, E, R]`, failing with `on_none()` when the result is `None`.
pub fn[A, E, R] Effect::some_or_fail(
  self : Effect[A?, E, R],
  on_none : () -> E,
) -> Effect[A, E, R] {
  self.flat_map(fn(opt) { from_option(opt, on_none) })
}

///|
/// Measure execution duration alongside the result (`Effect.timed`).
pub fn[A, E, R] Effect::timed(
  self : Effect[A, E, R],
) -> Effect[(Duration, A), E, R] {
  @ffi.ffi_map(@ffi.ffi_timed(@ffi.js(self)), fn(tup) {
    let d : Duration = @ffi.ffi_tuple_at(tup, 0).cast()
    let a : A = @ffi.ffi_tuple_at(tup, 1).cast()
    @ffi.js((d, a))
  }).cast()
}

///|
/// Map each item of `items` to an effect and collect results (`Effect.forEach`).
/// `concurrency=0` runs unbounded; default `1` is sequential.
pub fn[A, B, E, R] for_each(
  items : Array[A],
  f : (A) -> Effect[B, E, R],
  concurrency~ : Int32 = 1,
) -> Effect[Array[B], E, R] {
  let xs : FixedArray[@ffi.Js] = FixedArray::makei(items.length(), fn(i) {
    @ffi.js(items[i])
  })
  @ffi.ffi_map(
    @ffi.ffi_for_each(
      xs,
      fn(x) { @ffi.js(f(x.cast())) },
      @ffi.ffi_for_each_options(concurrency, false),
    ),
    fn(out) {
      let out : FixedArray[B] = out.cast()
      @ffi.js(Array::from_fixed_array(out))
    },
  ).cast()
}

///|
/// Run an effect for each item, discarding results (`Effect.forEach(..., { discard: true })`).
pub fn[A, B, E, R] for_each_discard(
  items : Array[A],
  f : (A) -> Effect[B, E, R],
  concurrency~ : Int32 = 1,
) -> Effect[Unit, E, R] {
  let xs : FixedArray[@ffi.Js] = FixedArray::makei(items.length(), fn(i) {
    @ffi.js(items[i])
  })
  @ffi.ffi_map(
    @ffi.ffi_for_each(
      xs,
      fn(x) { @ffi.js(f(x.cast())) },
      @ffi.ffi_for_each_options(concurrency, true),
    ),
    fn(_) { @ffi.js(()) },
  ).cast()
}

///|
/// `for_each` over any MoonBit `Iter[A]`.
pub fn[A, B, E, R] for_each_iter(
  items : Iter[A],
  f : (A) -> Effect[B, E, R],
  concurrency~ : Int32 = 1,
) -> Effect[Array[B], E, R] {
  for_each(items.collect(), f, concurrency~)
}

///|
/// Run all effects and discard their values.
pub fn[A, E, R] all_discard(
  effects : Array[Effect[A, E, R]],
  concurrency~ : Int32 = 1,
) -> Effect[Unit, E, R] {
  for_each_discard(effects, fn(e) { e }, concurrency~)
}

///|
/// Tuple-2 heterogeneous `Effect.all`.
pub fn[A, B, E, R] all2(
  e1 : Effect[A, E, R],
  e2 : Effect[B, E, R],
  concurrency~ : Int32 = 1,
) -> Effect[(A, B), E, R] {
  let xs : FixedArray[@ffi.Js] = [@ffi.js(e1), @ffi.js(e2)]
  @ffi.ffi_map(@ffi.ffi_all(xs, @ffi.ffi_concurrency(concurrency)), fn(out) {
    let a : A = @ffi.ffi_tuple_at(out, 0).cast()
    let b : B = @ffi.ffi_tuple_at(out, 1).cast()
    @ffi.js((a, b))
  }).cast()
}

///|
/// Tuple-3 heterogeneous `Effect.all`.
pub fn[A, B, C, E, R] all3(
  e1 : Effect[A, E, R],
  e2 : Effect[B, E, R],
  e3 : Effect[C, E, R],
  concurrency~ : Int32 = 1,
) -> Effect[(A, B, C), E, R] {
  let xs : FixedArray[@ffi.Js] = [@ffi.js(e1), @ffi.js(e2), @ffi.js(e3)]
  @ffi.ffi_map(@ffi.ffi_all(xs, @ffi.ffi_concurrency(concurrency)), fn(out) {
    let a : A = @ffi.ffi_tuple_at(out, 0).cast()
    let b : B = @ffi.ffi_tuple_at(out, 1).cast()
    let c : C = @ffi.ffi_tuple_at(out, 2).cast()
    @ffi.js((a, b, c))
  }).cast()
}

///|
/// Tuple-4 heterogeneous `Effect.all`.
pub fn[A, B, C, D, E, R] all4(
  e1 : Effect[A, E, R],
  e2 : Effect[B, E, R],
  e3 : Effect[C, E, R],
  e4 : Effect[D, E, R],
  concurrency~ : Int32 = 1,
) -> Effect[(A, B, C, D), E, R] {
  let xs : FixedArray[@ffi.Js] = [
    @ffi.js(e1),
    @ffi.js(e2),
    @ffi.js(e3),
    @ffi.js(e4),
  ]
  @ffi.ffi_map(@ffi.ffi_all(xs, @ffi.ffi_concurrency(concurrency)), fn(out) {
    let a : A = @ffi.ffi_tuple_at(out, 0).cast()
    let b : B = @ffi.ffi_tuple_at(out, 1).cast()
    let c : C = @ffi.ffi_tuple_at(out, 2).cast()
    let d : D = @ffi.ffi_tuple_at(out, 3).cast()
    @ffi.js((a, b, c, d))
  }).cast()
}

///|
/// Race a non-empty array of effects (`Effect.raceAll`); losers are interrupted.
pub fn[A, E, R] race_all(effects : Array[Effect[A, E, R]]) -> Effect[A, E, R] {
  let xs : FixedArray[@ffi.Js] = FixedArray::makei(effects.length(), fn(i) {
    @ffi.js(effects[i])
  })
  @ffi.ffi_race_all(xs).cast()
}

///|
/// Run `effect` only when `cond` is `true`, returning `Some(a)` or `None` (`Effect.when`).
pub fn[A, E, R] when(
  cond : Bool,
  effect : () -> Effect[A, E, R],
) -> Effect[A?, E, R] {
  if cond {
    defer_(effect).map(fn(a) { Some(a) })
  } else {
    succeed(None)
  }
}

///|
/// Run `effect` only when `cond` is `false` (`Effect.unless`).
pub fn[A, E, R] unless(
  cond : Bool,
  effect : () -> Effect[A, E, R],
) -> Effect[A?, E, R] {
  when(!cond, effect)
}

// ---- Phase 6: Cause, Defect, Pattern Matching & _tag Combinators --------------

///|
/// Fail with a full `Cause[E]` (`Effect.failCause`).
pub fn[A, E, R] fail_cause(cause : Cause[E]) -> Effect[A, E, R] {
  @ffi.ffi_fail_cause(encode_cause(cause)).cast()
}

///|
/// Lift `A?` into `Effect[A, NoSuchElementError, R]` (`Effect.fromOption`).
pub fn[A, R] from_some(opt : A?) -> Effect[A, NoSuchElementError, R] {
  from_option(opt, fn() { NoSuchElementError })
}

///|
/// Fold both success and typed failure purely into `B` (`Effect.match`).
pub fn[A, B, E, E2, R] Effect::match_(
  self : Effect[A, E, R],
  on_failure~ : (E) -> B,
  on_success~ : (A) -> B,
) -> Effect[B, E2, R] {
  @ffi.ffi_match(
    @ffi.js(self),
    @ffi.ffi_match_handlers(fn(e) { @ffi.js(on_failure(e.cast())) }, fn(a) {
      @ffi.js(on_success(a.cast()))
    }),
  ).cast()
}

///|
/// Fold both success and typed failure with effectful handlers (`Effect.matchEffect`).
pub fn[A, B, E, E2, R] Effect::match_effect(
  self : Effect[A, E, R],
  on_failure~ : (E) -> Effect[B, E2, R],
  on_success~ : (A) -> Effect[B, E2, R],
) -> Effect[B, E2, R] {
  @ffi.ffi_match_effect(
    @ffi.js(self),
    @ffi.ffi_match_handlers(fn(e) { @ffi.js(on_failure(e.cast())) }, fn(a) {
      @ffi.js(on_success(a.cast()))
    }),
  ).cast()
}

///|
/// Fold success and full failure `Cause[E]` purely into `B` (`Effect.matchCause`).
pub fn[A, B, E, E2, R] Effect::match_cause(
  self : Effect[A, E, R],
  on_failure~ : (Cause[E]) -> B,
  on_success~ : (A) -> B,
) -> Effect[B, E2, R] {
  @ffi.ffi_match_cause(
    @ffi.js(self),
    @ffi.ffi_match_handlers(fn(c) { @ffi.js(on_failure(decode_cause(c))) }, fn(
      a,
    ) {
      @ffi.js(on_success(a.cast()))
    }),
  ).cast()
}

///|
/// Fold success and full failure `Cause[E]` with effectful handlers (`Effect.matchCauseEffect`).
pub fn[A, B, E, E2, R] Effect::match_cause_effect(
  self : Effect[A, E, R],
  on_failure~ : (Cause[E]) -> Effect[B, E2, R],
  on_success~ : (A) -> Effect[B, E2, R],
) -> Effect[B, E2, R] {
  @ffi.ffi_match_cause_effect(
    @ffi.js(self),
    @ffi.ffi_match_handlers(fn(c) { @ffi.js(on_failure(decode_cause(c))) }, fn(
      a,
    ) {
      @ffi.js(on_success(a.cast()))
    }),
  ).cast()
}

///|
/// Recover from any failure `Cause[E]` (typed failure, defect, or interruption)
/// (`Effect.catchCause`).
pub fn[A, E, E2, R] Effect::catch_cause(
  self : Effect[A, E, R],
  f : (Cause[E]) -> Effect[A, E2, R],
) -> Effect[A, E2, R] {
  @ffi.ffi_catch_cause(@ffi.js(self), fn(c) { @ffi.js(f(decode_cause(c))) }).cast()
}

///|
/// Recover from defects (`Effect.die` / thrown JS exceptions) without catching typed
/// errors or interruption (`Effect.catchDefect`).
pub fn[A, E, R] Effect::catch_defect(
  self : Effect[A, E, R],
  f : (Defect) -> Effect[A, E, R],
) -> Effect[A, E, R] {
  @ffi.ffi_catch_defect(@ffi.js(self), fn(d) { @ffi.js(f(d.cast())) }).cast()
}

///|
/// Observe full failure causes without recovering (`Effect.tapCause`).
pub fn[A, B, E, R] Effect::tap_cause(
  self : Effect[A, E, R],
  f : (Cause[E]) -> Effect[B, E, R],
) -> Effect[A, E, R] {
  @ffi.ffi_tap_cause(@ffi.js(self), fn(c) { @ffi.js(f(decode_cause(c))) }).cast()
}

///|
/// Observe defects without recovering (`Effect.tapDefect`).
pub fn[A, B, E, R] Effect::tap_defect(
  self : Effect[A, E, R],
  f : (Defect) -> Effect[B, E, R],
) -> Effect[A, E, R] {
  @ffi.ffi_tap_defect(@ffi.js(self), fn(d) { @ffi.js(f(d.cast())) }).cast()
}

///|
/// Discard all failures including defects (`Effect.ignoreCause`).
pub fn[A, E, E2, R] Effect::ignore_cause(
  self : Effect[A, E, R],
) -> Effect[Unit, E2, R] {
  @ffi.ffi_map(@ffi.ffi_ignore_cause(@ffi.js(self)), fn(_) { @ffi.js(()) }).cast()
}

///|
/// Recover from a `NoSuchElementError` as `None` (`Effect.catchNoSuchElement`).
pub fn[A, E2, R] Effect::catch_no_such_element(
  self : Effect[A, NoSuchElementError, R],
) -> Effect[A?, E2, R] {
  self.map(fn(a) { Some(a) }).catch_(fn(_) { succeed(None) })
}

///|
/// Catch a typed JS/Effect error whose `_tag` property equals `tag` (`Effect.catchTag`).
/// Works seamlessly with `@Interop.tagged` errors and generated Effect ADTs.
pub fn[A, E, R] Effect::catch_tag(
  self : Effect[A, E, R],
  tag : String,
  f : (E) -> Effect[A, E, R],
) -> Effect[A, E, R] {
  @ffi.ffi_catch_tag(@ffi.js(self), tag, fn(e) { @ffi.js(f(e.cast())) }).cast()
}

///|
/// Catch multiple `_tag`-discriminated errors in one pass (`Effect.catchTags`).
pub fn[A, E, R] Effect::catch_tags(
  self : Effect[A, E, R],
  handlers : Array[(String, (E) -> Effect[A, E, R])],
) -> Effect[A, E, R] {
  let tags = FixedArray::makei(handlers.length(), fn(i) { handlers[i].0 })
  let fns = FixedArray::makei(handlers.length(), fn(i) {
    let h = handlers[i].1
    fn(e : @ffi.Js) -> @ffi.Js { @ffi.js(h(e.cast())) }
  })
  @ffi.ffi_catch_tags(@ffi.js(self), @ffi.ffi_make_tag_handlers(tags, fns)).cast()
}

///|
/// Catch a nested `reason._tag` inside a container error with `_tag == error_tag`
/// (`Effect.catchReason`, e.g. `AiError` / `PlatformError` / `HttpClientError`).
pub fn[A, E, Reason, R] Effect::catch_reason(
  self : Effect[A, E, R],
  error_tag : String,
  reason_tag : String,
  f : (Reason) -> Effect[A, E, R],
) -> Effect[A, E, R] {
  @ffi.ffi_catch_reason(@ffi.js(self), error_tag, reason_tag, fn(reason) {
    @ffi.js(f(reason.cast()))
  }).cast()
}

///|
/// Promote `error.reason` into the error channel when `error._tag == error_tag`
/// (`Effect.unwrapReason`).
pub fn[A, E, Reason, R] Effect::unwrap_reason(
  self : Effect[A, E, R],
  error_tag : String,
) -> Effect[A, Reason, R] {
  @ffi.ffi_unwrap_reason(@ffi.js(self), error_tag).cast()
}

///|
/// Observe typed failures matching `_tag == tag` without recovering (`Effect.tapErrorTag`).
pub fn[A, B, E, R] Effect::tap_error_tag(
  self : Effect[A, E, R],
  tag : String,
  f : (E) -> Effect[B, E, R],
) -> Effect[A, E, R] {
  @ffi.ffi_tap_error_tag(@ffi.js(self), tag, fn(e) { @ffi.js(f(e.cast())) }).cast()
}

///|
/// Read the `_tag` discriminator string of any Effect/JS tagged value or error.
pub fn[V] tag_of(value : V) -> String? {
  @ffi.ffi_error_tag(@ffi.js(value))
}

///|
/// Read the nested `reason._tag` discriminator string of a compound Effect error.
pub fn[V] reason_tag_of(value : V) -> String? {
  @ffi.ffi_reason_tag(@ffi.js(value))
}
