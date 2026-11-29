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
#derive(Eq, @debug.Debug)
pub(all) struct NoEnv {}

///|
/// The error type of an effect that must not fail (a finalizer). It has no
/// accessible constructor, and effects that cannot fail are polymorphic in
/// `E`, so they fit.
#warnings("-unused_constructor")
#derive(Eq, @debug.Debug)
pub suberror NoError {
  NoError
}

///|
/// View a JavaScript value as an effect. Unchecked: this is how a binding
/// states the type of an Effect produced by TypeScript code.
///
/// For open-`Error` channels (`Effect[A, Error, R]`), prefer `from_js_error` so
/// raw JavaScript failures are wrapped into `UpstreamError` at the boundary.
///
/// - **Extension**: MoonBit JS FFI / `ServiceTag` capability bridge.
pub fn[T, A, E, R] unsafe_from_js(value : T) -> Effect[A, E, R] = "%identity"

///|
/// View a raw JavaScript `Effect<A, unknown, R>` value as a sound
/// `Effect[A, Error, R]`, normalizing non-MoonBit JS errors into `UpstreamError`
/// at the source while passing compiled MoonBit `suberror` values through
/// unchanged.
///
/// - **Extension**: MoonBit JS FFI open-`Error` source adapter in `opraying/effect/Effect`.
pub fn[T, A, R] from_js_error(value : T) -> Effect[A, Error, R] {
  unsafe_from_js(value).decode_error_to_upstream()
}

///|
/// - **Upstream**: `effect/Effect.succeedNone`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#succeedNone
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L1735
pub fn[A, E, R] succeed(value : A) -> Effect[A, E, R] {
  @ffi.ffi_succeed(@ffi.js(value)).cast()
}

///|
/// - **Upstream**: `effect/Effect.fail`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#fail
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L2439
pub fn[A, E, R] fail(error : E) -> Effect[A, E, R] {
  @ffi.ffi_fail(@ffi.js(error)).cast()
}

///|
/// A defect: an unexpected failure outside the typed error channel.
///
/// - **Upstream**: `effect/Effect.die`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#die
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L2572
pub fn[A, E, R] die(message : String) -> Effect[A, E, R] {
  @ffi.ffi_die(@ffi.ffi_new_error(message)).cast()
}

///|
/// Lazily run a pure, non-raising computation.
///
/// - **Upstream**: `effect/Effect.sync`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#sync
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L1895
pub fn[A, E, R] sync(f : () -> A) -> Effect[A, E, R] {
  @ffi.ffi_sync(fn() { @ffi.js(f()) }).cast()
}

///|
/// Lazily run a MoonBit function that may `raise E`; the raised error
/// becomes the typed failure.
///
/// - **Upstream**: `effect/Effect.try`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#try
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts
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
/// - **Upstream**: `effect/Effect.suspend`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#suspend
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L1851
pub fn[A, E, R] defer_(f : () -> Effect[A, E, R]) -> Effect[A, E, R] {
  @ffi.ffi_suspend(fn() { @ffi.js(f()) }).cast()
}

///|
/// - **Upstream**: `effect/Effect.map`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#map
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L4054
pub fn[A, B, E, R] Effect::map(
  self : Effect[A, E, R],
  f : (A) -> B,
) -> Effect[B, E, R] {
  @ffi.ffi_map(@ffi.js(self), fn(a) { @ffi.js(f(a.cast())) }).cast()
}

///|
/// - **Upstream**: `effect/Effect.flatMap`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#flatMap
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L2970
pub fn[A, B, E, R] Effect::flat_map(
  self : Effect[A, E, R],
  f : (A) -> Effect[B, E, R],
) -> Effect[B, E, R] {
  @ffi.ffi_flat_map(@ffi.js(self), fn(a) { @ffi.js(f(a.cast())) }).cast()
}

///|
/// - **Upstream**: `effect/Effect.tap`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#tap
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L3627
pub fn[A, B, E, R] Effect::tap(
  self : Effect[A, E, R],
  f : (A) -> Effect[B, E, R],
) -> Effect[A, E, R] {
  @ffi.ffi_tap(@ffi.js(self), fn(a) { @ffi.js(f(a.cast())) }).cast()
}

///|
/// Recover from every typed failure; the error type changes to `E2`.
///
/// - **Upstream**: `effect/Effect.catch`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#catch
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts
pub fn[A, E, E2, R] Effect::catch_(
  self : Effect[A, E, R],
  f : (E) -> Effect[A, E2, R],
) -> Effect[A, E2, R] {
  @ffi.ffi_catch(@ffi.js(self), fn(e) { @ffi.js(f(e.cast())) }).cast()
}

///|
/// Recover from some typed failures: `None` keeps the failure.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Effect`.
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
/// - **Upstream**: `effect/Effect.mapError`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#mapError
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L6786
pub fn[A, E, E2, R] Effect::map_error(
  self : Effect[A, E, R],
  f : (E) -> E2,
) -> Effect[A, E2, R] {
  @ffi.ffi_map_error(@ffi.js(self), fn(e) { @ffi.js(f(e.cast())) }).cast()
}

///|
/// Widen a precise error type to the open `Error` type (the MoonBit
/// counterpart of an error union).
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Effect`.
pub fn[A, E : Error, R] Effect::widen(
  self : Effect[A, E, R],
) -> Effect[A, Error, R] = "%identity"

///|
/// Widen a precise error type to the open `Error` type (`Effect[A, Error, R]`).
/// Explicit counterpart of `Effect::relax` (environment widening).
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Effect`.
pub fn[A, E : Error, R] Effect::widen_error(
  self : Effect[A, E, R],
) -> Effect[A, Error, R] = "%identity"

///|
/// Pipeline-friendly tracing wrapper (`Effect.withSpan`), wrapping `effect` in
/// a child span named `name`.
///
/// - **Upstream**: `effect/Effect.withSpan`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#withSpan
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L18429
pub fn[A, E, R] with_span(
  effect : Effect[A, E, R],
  name : String,
) -> Effect[A, E, R] {
  @ffi.ffi_effect_with_span(@ffi.js(effect), name).cast()
}

///|
/// Run a direct-style `gen` block inside a named trace span, aligned with
/// Effect v4's `Effect.fn("name")(function*() { ... })`.
///
/// - **Upstream**: `effect/Effect.fn`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#fn
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts
pub fn[A, E : Error, R] fn_traced(
  name : String,
  body : async (Gen[E, R]) -> A raise E,
) -> Effect[A, E, R] {
  gen(body) |> with_span(name)
}

///|
/// Build a traced single-argument effect function, aligned with Effect v4's
/// `Effect.fn("name")(function*(arg) { ... })`.
///
/// - **Upstream**: `effect/Effect.fn`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#fn
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts
pub fn[Arg, A, E : Error, R] fn_traced1(
  name : String,
  body : async (Gen[E, R], Arg) -> A raise E,
) -> (Arg) -> Effect[A, E, R] {
  fn(arg) { gen(g => body(g, arg)) |> with_span(name) }
}

///|
/// Run `finalizer` when the effect ends: success, failure or interruption.
///
/// - **Upstream**: `effect/Effect.ensuring`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#ensuring
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L14334
pub fn[A, E, R] Effect::ensuring(
  self : Effect[A, E, R],
  finalizer : Effect[Unit, NoError, R],
) -> Effect[A, E, R] {
  @ffi.ffi_ensuring(@ffi.js(self), @ffi.js(finalizer)).cast()
}

///|
/// - **Upstream**: `effect/Effect.onInterrupt`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#onInterrupt
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L15926
pub fn[A, E, R] Effect::on_interrupt(
  self : Effect[A, E, R],
  finalizer : Effect[Unit, NoError, R],
) -> Effect[A, E, R] {
  @ffi.ffi_on_interrupt(@ffi.js(self), fn(_) { @ffi.js(finalizer) }).cast()
}

///|
/// Run every effect and collect the results in order. `concurrency=0` is
/// unbounded; the default `1` is sequential.
///
/// - **Upstream**: `effect/Effect.all`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#all
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L540
pub fn[A, E, R] all(
  effects : ArrayView[Effect[A, E, R]],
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
/// - **Upstream**: `effect/Effect.sleep`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#sleep
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L9630
pub fn[D : ToDuration, E, R] sleep(duration : D) -> Effect[Unit, E, R] {
  let d = duration.to_duration()
  @ffi.ffi_map(@ffi.ffi_sleep(@ffi.js(d)), fn(_) { @ffi.js(()) }).cast()
}

///|
/// `Some(a)` if the effect finishes within `duration`, else `None` (the effect
/// is interrupted). Accepts `Int` millis, `Duration`, or `"5 seconds"`.
///
/// - **Upstream**: `effect/Effect.timeoutOption`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#timeoutOption
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L9280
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
///
/// - **Upstream**: `effect/Effect.timeoutOption`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#timeoutOption
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L9280
pub fn[A, E, R, D : ToDuration] timeout(
  effect : Effect[A, E, R],
  duration : D,
) -> Effect[A?, E, R] {
  effect.timeout(duration)
}

///|
/// Interrupt `self` if it exceeds `duration` and run `on_timeout` (`Effect.timeoutOrElse`).
///
/// - **Upstream**: `effect/Effect.timeoutOrElse`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#timeoutOrElse
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L9428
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
///
/// - **Upstream**: `effect/Effect.delay`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#delay
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L9559
pub fn[A, E, R, D : ToDuration] Effect::delay(
  self : Effect[A, E, R],
  duration : D,
) -> Effect[A, E, R] {
  let d = duration.to_duration()
  @ffi.ffi_delay(@ffi.js(self), @ffi.js(d)).cast()
}

///|
/// - **Upstream**: `effect/Effect.delay`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#delay
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L9559
pub fn[A, E, R, D : ToDuration] delay(
  effect : Effect[A, E, R],
  duration : D,
) -> Effect[A, E, R] {
  effect.delay(duration)
}

///|
/// Race two effects; the loser is interrupted cleanly.
///
/// - **Upstream**: `effect/Effect.race`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#race
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L9819
pub fn[A, E, R] Effect::race(
  self : Effect[A, E, R],
  that : Effect[A, E, R],
) -> Effect[A, E, R] {
  @ffi.ffi_race(@ffi.js(self), @ffi.js(that)).cast()
}

///|
/// - **Upstream**: `effect/Effect.race`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#race
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L9819
pub fn[A, E, R] race(
  effect : Effect[A, E, R],
  that : Effect[A, E, R],
) -> Effect[A, E, R] {
  effect.race(that)
}

///|
/// Run `self` then `that` and pair their results.
///
/// - **Upstream**: `effect/Effect.zip`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#zip
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L4412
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
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Effect`.
pub fn[A, E, R] Effect::from_infallible(
  self : Effect[A, NoError, R],
) -> Effect[A, E, R] = "%identity"

///|
/// A running fiber.
#external
pub type Fiber[A, E]

///|
/// Fork as a child of the current fiber.
///
/// - **Upstream**: `effect/Effect.forkChild`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#forkChild
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L18861
pub fn[A, E, E2, R] Effect::fork(
  self : Effect[A, E, R],
) -> Effect[Fiber[A, E], E2, R] {
  @ffi.ffi_fork_child(@ffi.js(self)).cast()
}

///|
/// - **Upstream**: `effect/Fiber.join`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Fiber#join
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Fiber.ts#L332
pub fn[A, E, R] Fiber::join(self : Fiber[A, E]) -> Effect[A, E, R] {
  @ffi.ffi_fiber_join(@ffi.js(self)).cast()
}

///|
/// - **Upstream**: `effect/Fiber.interrupt`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Fiber#interrupt
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Fiber.ts#L413
pub fn[A, E, E2, R] Fiber::interrupt(self : Fiber[A, E]) -> Effect[Unit, E2, R] {
  @ffi.ffi_map(@ffi.ffi_fiber_interrupt(@ffi.js(self)), fn(_) { @ffi.js(()) }).cast()
}

///|
/// An effect that needs nothing fits any environment. Identity.
///
/// - **Extension**: MoonBit row-polymorphic capability environment combinator.
pub fn[A, E, R] Effect::relax(self : Effect[A, E, NoEnv]) -> Effect[A, E, R] = "%identity"

///|
/// Execute `self` inside an atomic software transaction (`Effect.tx`), so
/// `TxRef` reads and writes commit atomically.
///
/// - **Upstream**: `effect/Effect.tx`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#tx
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L27280
pub fn[A, E, R] Effect::tx(self : Effect[A, E, R]) -> Effect[A, E, R] {
  @ffi.ffi_tx(@ffi.js(self)).cast()
}

///|
/// Retry the enclosing `Effect::tx` transaction once a `TxRef` read so far changes.
///
/// - **Upstream**: `effect/Effect.txRetry`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#txRetry
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L27444
pub fn[A, E, R] tx_retry() -> Effect[A, E, R] {
  @ffi.ffi_tx_retry().cast()
}

// ---- Idiomatic MoonBit bridges & TypeScript Effect combinators -----------------

///|
/// Succeed with `()` (`Effect.void`).
///
/// - **Upstream**: `effect/Effect.void`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#void
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts
pub fn[E, R] unit() -> Effect[Unit, E, R] {
  succeed(())
}

///|
/// Lift a MoonBit `Result[A, E]` into `Effect[A, E, R]`.
///
/// - **Upstream**: `effect/Effect.fromResult`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#fromResult
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L2770
pub fn[A, E, R] from_result(res : Result[A, E]) -> Effect[A, E, R] {
  match res {
    Ok(a) => succeed(a)
    Err(e) => fail(e)
  }
}

///|
/// Lift a MoonBit `A?` into `Effect[A, E, R]`, failing with `on_none()` on `None`.
///
/// - **Upstream**: `effect/Effect.fromNullishOr`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#fromNullishOr
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L2890
pub fn[A, E, R] from_option(opt : A?, on_none : () -> E) -> Effect[A, E, R] {
  match opt {
    Some(a) => succeed(a)
    None => sync(on_none).flat_map(fail)
  }
}

///|
/// Replace the success value with a constant `value` (`Effect.as`).
///
/// - **Upstream**: `effect/Effect.as`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#as
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L4216
pub fn[A, B, E, R] Effect::as_(
  self : Effect[A, E, R],
  value : B,
) -> Effect[B, E, R] {
  @ffi.ffi_as(@ffi.js(self), @ffi.js(value)).cast()
}

///|
/// Discard the success value (`Effect.asVoid`).
///
/// - **Upstream**: `effect/Effect.asVoid`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#asVoid
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L4319
pub fn[A, E, R] Effect::as_unit(self : Effect[A, E, R]) -> Effect[Unit, E, R] {
  self.map(fn(_) { () })
}

///|
/// Discard both success and typed failure (`Effect.ignore`), producing an
/// infallible `Effect[Unit, E2, R]`.
///
/// - **Upstream**: `effect/Effect.asVoid`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#asVoid
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L4319
pub fn[A, E, E2, R] Effect::ignore(
  self : Effect[A, E, R],
) -> Effect[Unit, E2, R] {
  @ffi.ffi_map(@ffi.ffi_ignore(@ffi.js(self)), fn(_) { @ffi.js(()) }).cast()
}

///|
/// Sequence `that` after `self`, keeping `that`'s value (`Effect.andThen` / `*>`).
///
/// - **Upstream**: `effect/Effect.andThen`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#andThen
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L3240
pub fn[A, B, E, R] Effect::and_then(
  self : Effect[A, E, R],
  that : Effect[B, E, R],
) -> Effect[B, E, R] {
  @ffi.ffi_and_then(@ffi.js(self), @ffi.js(that)).cast()
}

///|
/// Sequence `that` after `self`, keeping `self`'s value (`<*`).
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Effect`.
pub fn[A, B, E, R] Effect::zip_left(
  self : Effect[A, E, R],
  that : Effect[B, E, R],
) -> Effect[A, E, R] {
  self.flat_map(fn(a) { that.as_(a) })
}

///|
/// Observe typed failures without recovering (`Effect.tapError`).
///
/// - **Upstream**: `effect/Effect.tapError`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#tapError
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L7089
pub fn[A, B, E, R] Effect::tap_error(
  self : Effect[A, E, R],
  f : (E) -> Effect[B, E, R],
) -> Effect[A, E, R] {
  @ffi.ffi_tap_error(@ffi.js(self), fn(e) { @ffi.js(f(e.cast())) }).cast()
}

///|
/// Recover from failures matching `pred` (`Effect.catchIf`).
///
/// - **Upstream**: `effect/Effect.catchIf`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#catchIf
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L6119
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
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Effect`.
pub fn[A, E, E2, R] Effect::or_else(
  self : Effect[A, E, R],
  fallback : () -> Effect[A, E2, R],
) -> Effect[A, E2, R] {
  self.catch_(fn(_) { fallback() })
}

///|
/// Recover from any typed failure with a pure fallback value (`Effect.orElseSucceed`).
///
/// - **Upstream**: `effect/Effect.orElseSucceed`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#orElseSucceed
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L8923
pub fn[A, E, E2, R] Effect::or_else_succeed(
  self : Effect[A, E, R],
  fallback : () -> A,
) -> Effect[A, E2, R] {
  @ffi.ffi_or_else_succeed(@ffi.js(self), fn() { @ffi.js(fallback()) }).cast()
}

///|
/// Recover from every typed failure with a pure function `(E) -> A`
/// (shorthand for `self.catch_(e => succeed(f(e)))`).
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Effect`.
pub fn[A, E, E2, R] Effect::catch_all_succeed(
  self : Effect[A, E, R],
  f : (E) -> A,
) -> Effect[A, E2, R] {
  self.catch_(fn(e) { succeed(f(e)) })
}

///|
/// Escalate any typed failure `E : Show` into an untyped defect (`Effect.orDie`).
///
/// - **Upstream**: `effect/Effect.orDie`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#orDie
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L7054
pub fn[A, E : Show, E2, R] Effect::or_die(
  self : Effect[A, E, R],
) -> Effect[A, E2, R] {
  self.catch_(fn(e) { die(e.to_string()) })
}

///|
/// Escalate typed failures into defects with a custom formatter (`Effect.orDieWith`).
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Effect`.
pub fn[A, E, E2, R] Effect::or_die_with(
  self : Effect[A, E, R],
  format : (E) -> String,
) -> Effect[A, E2, R] {
  self.catch_(fn(e) { die(format(e)) })
}

///|
/// Swap the success and failure channels (`Effect.flip`).
///
/// - **Upstream**: `effect/Effect.flip`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#flip
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L4351
pub fn[A, E, R] Effect::flip(self : Effect[A, E, R]) -> Effect[E, A, R] {
  @ffi.ffi_flip(@ffi.js(self)).cast()
}

///|
/// Repeat `self` forever until it fails or is interrupted (`Effect.forever`).
///
/// - **Upstream**: `effect/Effect.forever`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#forever
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L16220
pub fn[A, B, E, R] Effect::forever(self : Effect[A, E, R]) -> Effect[B, E, R] {
  @ffi.ffi_forever(@ffi.js(self)).cast()
}

///|
/// Repeat `self` `n` additional times (`Effect.repeatN`).
///
/// - **Upstream**: `effect/Effect.repeat`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#repeat
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L16317
pub fn[A, E, R] Effect::repeat_n(
  self : Effect[A, E, R],
  n : Int32,
) -> Effect[A, E, R] {
  @ffi.ffi_repeat_n(@ffi.js(self), n).cast()
}

///|
/// Retry `self` up to `times` times on typed failure without importing `@Schedule`.
///
/// - **Upstream**: `effect/Effect.retry`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#retry
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L7895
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
///
/// - **Upstream**: `effect/Effect.option`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#option
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L3944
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
///
/// - **Upstream**: `effect/Effect.result`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#result
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L3897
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
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Effect`.
pub fn[A, E, R] Effect::some_or_fail(
  self : Effect[A?, E, R],
  on_none : () -> E,
) -> Effect[A, E, R] {
  self.flat_map(fn(opt) { from_option(opt, on_none) })
}

///|
/// Measure execution duration alongside the result (`Effect.timed`).
///
/// - **Upstream**: `effect/Effect.timed`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#timed
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L9657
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
///
/// - **Upstream**: `effect/Effect.forEach`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#forEach
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L1163
pub fn[A, B, E, R] for_each(
  items : ArrayView[A],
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
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Effect`.
pub fn[A, B, E, R] for_each_discard(
  items : ArrayView[A],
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
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Effect`.
pub fn[A, B, E, R] for_each_iter(
  items : Iter[A],
  f : (A) -> Effect[B, E, R],
  concurrency~ : Int32 = 1,
) -> Effect[Array[B], E, R] {
  for_each(items.collect(), f, concurrency~)
}

///|
/// Run all effects and discard their values.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Effect`.
pub fn[A, E, R] all_discard(
  effects : ArrayView[Effect[A, E, R]],
  concurrency~ : Int32 = 1,
) -> Effect[Unit, E, R] {
  for_each_discard(effects, fn(e) { e }, concurrency~)
}

///|
/// Tuple-2 heterogeneous `Effect.all`.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Effect`.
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
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Effect`.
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
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Effect`.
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
///
/// - **Upstream**: `effect/Effect.raceAll`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#raceAll
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L9711
pub fn[A, E, R] race_all(
  effects : ArrayView[Effect[A, E, R]],
) -> Effect[A, E, R] {
  let xs : FixedArray[@ffi.Js] = FixedArray::makei(effects.length(), fn(i) {
    @ffi.js(effects[i])
  })
  @ffi.ffi_race_all(xs).cast()
}

///|
/// Run `effect` only when `cond` is `true`, returning `Some(a)` or `None` (`Effect.when`).
///
/// - **Upstream**: `effect/Effect.when`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#when
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L11221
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
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Effect`.
pub fn[A, E, R] unless(
  cond : Bool,
  effect : () -> Effect[A, E, R],
) -> Effect[A?, E, R] {
  when(!cond, effect)
}

// ---- Phase 6: Cause, Defect, Pattern Matching & _tag Combinators --------------

///|
/// Fail with a full `Cause[E]` (`Effect.failCause`).
///
/// - **Upstream**: `effect/Effect.failCause`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#failCause
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L2500
pub fn[A, E, R] fail_cause(cause : Cause[E]) -> Effect[A, E, R] {
  @ffi.ffi_fail_cause(encode_cause(cause)).cast()
}

///|
/// Lift `A?` into `Effect[A, NoSuchElementError, R]` (`Effect.fromOption`).
///
/// - **Upstream**: `effect/Effect.fromOption`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#fromOption
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L2812
pub fn[A, R] from_some(opt : A?) -> Effect[A, NoSuchElementError, R] {
  from_option(opt, fn() { NoSuchElementError })
}

///|
/// Fold both success and typed failure purely into `B` (`Effect.match`).
///
/// - **Upstream**: `effect/Effect.match`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#match
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L11369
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
///
/// - **Upstream**: `effect/Effect.matchEffect`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#matchEffect
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L12268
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
///
/// - **Upstream**: `effect/Effect.matchCause`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#matchCause
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L11700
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
///
/// - **Upstream**: `effect/Effect.matchCauseEffect`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#matchCauseEffect
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L12069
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
///
/// - **Upstream**: `effect/Effect.catchCause`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#catchCause
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L5804
pub fn[A, E, E2, R] Effect::catch_cause(
  self : Effect[A, E, R],
  f : (Cause[E]) -> Effect[A, E2, R],
) -> Effect[A, E2, R] {
  @ffi.ffi_catch_cause(@ffi.js(self), fn(c) { @ffi.js(f(decode_cause(c))) }).cast()
}

///|
/// Recover from defects (`Effect.die` / thrown JS exceptions) without catching typed
/// errors or interruption (`Effect.catchDefect`).
///
/// - **Upstream**: `effect/Effect.catchDefect`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#catchDefect
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L5963
pub fn[A, E, R] Effect::catch_defect(
  self : Effect[A, E, R],
  f : (Defect) -> Effect[A, E, R],
) -> Effect[A, E, R] {
  @ffi.ffi_catch_defect(@ffi.js(self), fn(d) { @ffi.js(f(d.cast())) }).cast()
}

///|
/// Observe full failure causes without recovering (`Effect.tapCause`).
///
/// - **Upstream**: `effect/Effect.tapCause`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#tapCause
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L7335
pub fn[A, B, E, R] Effect::tap_cause(
  self : Effect[A, E, R],
  f : (Cause[E]) -> Effect[B, E, R],
) -> Effect[A, E, R] {
  @ffi.ffi_tap_cause(@ffi.js(self), fn(c) { @ffi.js(f(decode_cause(c))) }).cast()
}

///|
/// Observe defects without recovering (`Effect.tapDefect`).
///
/// - **Upstream**: `effect/Effect.tapDefect`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#tapDefect
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L7673
pub fn[A, B, E, R] Effect::tap_defect(
  self : Effect[A, E, R],
  f : (Defect) -> Effect[B, E, R],
) -> Effect[A, E, R] {
  @ffi.ffi_tap_defect(@ffi.js(self), fn(d) { @ffi.js(f(d.cast())) }).cast()
}

///|
/// Discard the success value and typed failure of `self`, succeeding with `Unit` (`Effect.ignore`).
///
/// Defects are NOT swallowed (use `Effect::ignore_cause` to also ignore defects).
///
/// - **Upstream**: `effect/Effect.ignore`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#ignore
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L8544
pub fn[A, E, E2, R] Effect::ignore_(
  self : Effect[A, E, R],
  log? : Bool,
  message? : String,
) -> Effect[Unit, E2, R] {
  let opts = @ffi.ffi_ignore_opts(
    match log {
      Some(b) => @ffi.js(b)
      None => @ffi.ffi_undefined()
    },
    match message {
      Some(m) => @ffi.js(m)
      None => @ffi.ffi_undefined()
    },
  )
  @ffi.ffi_map(@ffi.ffi_ignore_with(@ffi.js(self), opts), fn(_) { @ffi.js(()) }).cast()
}

///|
/// Fork `self` into a detached daemon fiber that outlives the parent fiber's scope (`Effect.forkDetach`).
///
/// - **Upstream**: `effect/Effect.forkDetach`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#forkDetach
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L19169
pub fn[A, E, E2, R] Effect::fork_detach(
  self : Effect[A, E, R],
  start_immediately? : Bool,
) -> Effect[Fiber[A, E], E2, R] {
  let opts = @ffi.ffi_fork_detach_opts(
    match start_immediately {
      Some(b) => @ffi.js(b)
      None => @ffi.ffi_undefined()
    },
  )
  @ffi.ffi_fork_detach(@ffi.js(self), opts).cast()
}

///|
/// Discard all failures including defects (`Effect.ignoreCause`).
///
/// - **Upstream**: `effect/Effect.ignoreCause`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#ignoreCause
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L8592
pub fn[A, E, E2, R] Effect::ignore_cause(
  self : Effect[A, E, R],
) -> Effect[Unit, E2, R] {
  @ffi.ffi_map(@ffi.ffi_ignore_cause(@ffi.js(self)), fn(_) { @ffi.js(()) }).cast()
}

///|
/// Recover from a `NoSuchElementError` as `None` (`Effect.catchNoSuchElement`).
///
/// - **Upstream**: `effect/Effect.catchNoSuchElement`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#catchNoSuchElement
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L6496
pub fn[A, E2, R] Effect::catch_no_such_element(
  self : Effect[A, NoSuchElementError, R],
) -> Effect[A?, E2, R] {
  self.map(fn(a) { Some(a) }).catch_(fn(_) { succeed(None) })
}

///|
/// Catch a typed JS/Effect error whose `_tag` property equals `tag` (`Effect.catchTag`).
/// Works seamlessly with `@Interop.tagged` errors and generated Effect ADTs.
///
/// - **Upstream**: `effect/Effect.catchTag`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#catchTag
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L4773
pub fn[A, E, R] Effect::catch_tag(
  self : Effect[A, E, R],
  tag : String,
  f : (E) -> Effect[A, E, R],
) -> Effect[A, E, R] {
  @ffi.ffi_catch_tag(@ffi.js(self), tag, fn(e) { @ffi.js(f(e.cast())) }).cast()
}

///|
/// Catch multiple `_tag`-discriminated errors in one pass (`Effect.catchTags`).
///
/// - **Upstream**: `effect/Effect.catchTags`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#catchTags
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L4987
pub fn[A, E, R] Effect::catch_tags(
  self : Effect[A, E, R],
  handlers : ArrayView[(String, (E) -> Effect[A, E, R])],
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
///
/// - **Upstream**: `effect/Effect.catchReason`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#catchReason
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L5215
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
///
/// - **Upstream**: `effect/Effect.unwrapReason`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#unwrapReason
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L5669
pub fn[A, E, Reason, R] Effect::unwrap_reason(
  self : Effect[A, E, R],
  error_tag : String,
) -> Effect[A, Reason, R] {
  @ffi.ffi_unwrap_reason(@ffi.js(self), error_tag).cast()
}

///|
/// Observe typed failures matching `_tag == tag` without recovering (`Effect.tapErrorTag`).
///
/// - **Upstream**: `effect/Effect.tapErrorTag`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#tapErrorTag
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L7198
pub fn[A, B, E, R] Effect::tap_error_tag(
  self : Effect[A, E, R],
  tag : String,
  f : (E) -> Effect[B, E, R],
) -> Effect[A, E, R] {
  @ffi.ffi_tap_error_tag(@ffi.js(self), tag, fn(e) { @ffi.js(f(e.cast())) }).cast()
}

///|
/// Read the `_tag` discriminator string of any Effect/JS tagged value or error.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Effect`.
pub fn[V] tag_of(value : V) -> String? {
  @ffi.ffi_error_tag(@ffi.js(value))
}

///|
/// Read the nested `reason._tag` discriminator string of a compound Effect error.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Effect`.
pub fn[V] reason_tag_of(value : V) -> String? {
  @ffi.ffi_reason_tag(@ffi.js(value))
}
