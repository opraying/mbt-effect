///|
/// An unexpected JavaScript failure value (a thrown exception, a defect).
#external
pub type Defect

///|
pub impl Show for Defect with fn output(self, logger) {
  logger.write_string(@ffi.ffi_to_string(@ffi.js(self)))
}

///|
pub extend Defect with Show::{to_string, output}

///|
pub(all) enum Cause[E] {
  /// Typed failure (`Effect.fail`).
  Fail(E)
  /// Defect (`Effect.die`, a thrown exception).
  Die(Defect)
  Interrupt
}

///|
pub(all) enum Exit[A, E] {
  Success(A)
  Failure(Cause[E])
}

///|
/// Raised by the `run_*` functions for failures outside the typed channel.
#derive(Eq, @debug.Debug)
pub(all) suberror FiberFailure {
  Died(String)
  Interrupted
}

///|
pub extend FiberFailure with Eq::{equal, not_equal}

///|
pub extend FiberFailure with @debug.Debug::{to_repr}

///|
pub impl Show for FiberFailure with fn output(self, logger) {
  match self {
    Died(m) => logger.write_string("FiberFailure::Died(\{m})")
    Interrupted => logger.write_string("FiberFailure::Interrupted")
  }
}

///|
pub extend FiberFailure with Show::{to_string, output}

///|
fn[A, E] decode_exit(exit : @ffi.Js) -> Exit[A, E] {
  let payload = @ffi.ffi_exit_payload(exit)
  match @ffi.ffi_exit_kind(exit) {
    0 => Success(payload.cast())
    1 => Failure(Fail(payload.cast()))
    2 => Failure(Die(payload.cast()))
    _ => Failure(Interrupt)
  }
}

///|
fn[A, E : Error] unwrap_exit(exit : Exit[A, E]) -> A raise {
  match exit {
    Success(a) => a
    Failure(Fail(e)) => raise e
    Failure(Die(d)) => raise Died(d.to_string())
    Failure(Interrupt) => raise Interrupted
  }
}

///|
/// Reify the outcome: the result never fails.
///
/// - **Upstream**: `effect/Effect.exit`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#exit
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L3987
pub fn[A, E, E2, R] Effect::exit(
  self : Effect[A, E, R],
) -> Effect[Exit[A, E], E2, R] {
  @ffi.ffi_map(@ffi.ffi_exit(@ffi.js(self)), fn(x) {
    let e : Exit[A, E] = decode_exit(x)
    @ffi.js(e)
  }).cast()
}

///|
/// Run a synchronous effect to its `Exit`. An effect that suspends is a
/// defect (`Die`).
///
/// - **Upstream**: `effect/Effect.runSyncExit`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#runSyncExit
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L19799
pub fn[A, E] Effect::run_sync_exit(self : Effect[A, E, NoEnv]) -> Exit[A, E] {
  decode_exit(@ffi.ffi_run_sync_exit(@ffi.js(self)))
}

///|
/// Run a synchronous effect. A typed failure is raised as itself; defects
/// and interruption raise `FiberFailure`.
///
/// - **Upstream**: `effect/Effect.runSync`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#runSync
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L19709
pub fn[A, E : Error] Effect::run_sync(self : Effect[A, E, NoEnv]) -> A raise {
  unwrap_exit(self.run_sync_exit())
}

///|
/// Start the effect on a new root fiber and return at once.
///
/// - **Upstream**: `effect/Effect.runFork`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#runFork
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L19330
pub fn[A, E] Effect::run_fork(self : Effect[A, E, NoEnv]) -> Fiber[A, E] {
  @ffi.ffi_run_fork(@ffi.js(self)).cast()
}

///|
/// View a JavaScript `Exit` as a MoonBit one. Unchecked: for bindings that
/// run effects themselves (the `Async` package).
///
/// - **Extension**: MoonBit JS FFI / `ServiceTag` capability bridge.
pub fn[V, A, E] unsafe_exit_from_js(value : V) -> Exit[A, E] {
  decode_exit(@ffi.js(value))
}

///|
/// The value, or raise: a typed failure as itself, a defect or an
/// interruption as `FiberFailure`.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Effect`.
pub fn[A, E : Error] Exit::or_raise(self : Exit[A, E]) -> A raise {
  unwrap_exit(self)
}

///|
/// Construct a `Defect` from a message (`new Error(message)`).
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Effect`.
pub fn Defect::from_string(message : String) -> Defect {
  @ffi.ffi_new_error(message).cast()
}

///|
/// Message of a defect (`error.message` or `String(defect)`).
///
/// - **Extension**: MoonBit `suberror` / standard trait accessor helper.
pub fn Defect::message(self : Defect) -> String {
  @ffi.ffi_error_message(@ffi.js(self))
}

///|
fn[E] decode_cause(cause : @ffi.Js) -> Cause[E] {
  let payload = @ffi.ffi_cause_payload(cause)
  match @ffi.ffi_cause_kind(cause) {
    1 => Fail(payload.cast())
    2 => Die(payload.cast())
    _ => Interrupt
  }
}

///|
fn[E] encode_cause(cause : Cause[E]) -> @ffi.Js {
  match cause {
    Fail(e) => @ffi.ffi_cause_fail(@ffi.js(e))
    Die(d) => @ffi.ffi_cause_die(@ffi.js(d))
    Interrupt => @ffi.ffi_cause_interrupt()
  }
}

///|
/// - **Upstream**: `effect/Cause.hasFails`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Cause#hasFails
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Cause.ts#L915
pub fn[E] Cause::is_fail(self : Cause[E]) -> Bool {
  self is Fail(_)
}

///|
/// - **Upstream**: `effect/Cause.hasDies`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Cause#hasDies
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Cause.ts#L1023
pub fn[E] Cause::is_die(self : Cause[E]) -> Bool {
  self is Die(_)
}

///|
/// - **Upstream**: `effect/Cause.hasInterrupts`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Cause#hasInterrupts
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Cause.ts#L1099
pub fn[E] Cause::is_interrupted(self : Cause[E]) -> Bool {
  self is Interrupt
}

///|
/// Extract the typed error if the cause is `Fail(e)` (`Cause.failureOption`).
///
/// - **Upstream**: `effect/Cause.findErrorOption`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Cause#findErrorOption
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Cause.ts#L997
pub fn[E] Cause::failure_option(self : Cause[E]) -> E? {
  match self {
    Fail(e) => Some(e)
    _ => None
  }
}

///|
/// Extract the defect if the cause is `Die(d)` (`Cause.dieOption`).
///
/// - **Upstream**: `effect/Cause.findDefect`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Cause#findDefect
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Cause.ts#L1077
pub fn[E] Cause::die_option(self : Cause[E]) -> Defect? {
  match self {
    Die(d) => Some(d)
    _ => None
  }
}

///|
/// Transform the typed error inside `Cause::Fail` (`Cause.map`).
///
/// - **Upstream**: `effect/Cause.map`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Cause#map
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Cause.ts#L683
pub fn[E, E2] Cause::map(self : Cause[E], f : (E) -> E2) -> Cause[E2] {
  match self {
    Fail(e) => Fail(f(e))
    Die(d) => Die(d)
    Interrupt => Interrupt
  }
}

///|
/// Pattern-match all three variants of `Cause[E]` cleanly (`Cause.match`).
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Effect`.
pub fn[E, B] Cause::match_(
  self : Cause[E],
  on_fail~ : (E) -> B,
  on_die~ : (Defect) -> B,
  on_interrupt~ : () -> B,
) -> B {
  match self {
    Fail(e) => on_fail(e)
    Die(d) => on_die(d)
    Interrupt => on_interrupt()
  }
}

///|
/// Pretty-print this cause using Effect's `Cause.pretty`.
///
/// - **Upstream**: `effect/Cause.pretty`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Cause#pretty
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Cause.ts#L1281
pub fn[E] Cause::pretty(self : Cause[E]) -> String {
  @ffi.ffi_cause_pretty(encode_cause(self))
}

///|
/// Construct a `Success` exit (`Exit.succeed`).
///
/// - **Upstream**: `effect/Exit.succeed`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Exit#succeed
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Exit.ts#L223
pub fn[A, E] Exit::succeed(value : A) -> Exit[A, E] {
  Success(value)
}

///|
/// Construct a typed `Failure(Fail(e))` exit (`Exit.fail`).
///
/// - **Upstream**: `effect/Exit.fail`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Exit#fail
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Exit.ts#L285
pub fn[A, E] Exit::fail(error : E) -> Exit[A, E] {
  Failure(Fail(error))
}

///|
/// Construct a `Failure(Die(defect))` exit (`Exit.die`).
///
/// - **Upstream**: `effect/Exit.die`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Exit#die
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Exit.ts#L317
pub fn[A, E] Exit::die(defect : Defect) -> Exit[A, E] {
  Failure(Die(defect))
}

///|
/// Construct a `Failure(cause)` exit (`Exit.failCause`).
///
/// - **Upstream**: `effect/Exit.failCause`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Exit#failCause
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Exit.ts#L254
pub fn[A, E] Exit::fail_cause(cause : Cause[E]) -> Exit[A, E] {
  Failure(cause)
}

///|
/// - **Upstream**: `effect/Exit.isSuccess`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Exit#isSuccess
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Exit.ts#L406
pub fn[A, E] Exit::is_success(self : Exit[A, E]) -> Bool {
  self is Success(_)
}

///|
/// - **Upstream**: `effect/Exit.isFailure`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Exit#isFailure
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Exit.ts#L435
pub fn[A, E] Exit::is_failure(self : Exit[A, E]) -> Bool {
  self is Failure(_)
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Effect`.
pub fn[A, E] Exit::to_option(self : Exit[A, E]) -> A? {
  match self {
    Success(a) => Some(a)
    Failure(_) => None
  }
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Effect`.
pub fn[A, E] Exit::cause_option(self : Exit[A, E]) -> Cause[E]? {
  match self {
    Success(_) => None
    Failure(c) => Some(c)
  }
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Effect`.
pub fn[A, E] Exit::to_result(self : Exit[A, E]) -> Result[A, Cause[E]] {
  match self {
    Success(a) => Ok(a)
    Failure(c) => Err(c)
  }
}

///|
/// - **Upstream**: `effect/Exit.map`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Exit#map
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Exit.ts#L880
pub fn[A, B, E] Exit::map(self : Exit[A, E], f : (A) -> B) -> Exit[B, E] {
  match self {
    Success(a) => Success(f(a))
    Failure(c) => Failure(c)
  }
}

///|
/// - **Upstream**: `effect/Exit.mapError`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Exit#mapError
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Exit.ts#L976
pub fn[A, E, E2] Exit::map_error(
  self : Exit[A, E],
  f : (E) -> E2,
) -> Exit[A, E2] {
  match self {
    Success(a) => Success(a)
    Failure(c) => Failure(c.map(f))
  }
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Effect`.
pub fn[A, B, E] Exit::flat_map(
  self : Exit[A, E],
  f : (A) -> Exit[B, E],
) -> Exit[B, E] {
  match self {
    Success(a) => f(a)
    Failure(c) => Failure(c)
  }
}

///|
/// Pattern-match an `Exit[A, E]` (`Exit.match`).
///
/// - **Upstream**: `effect/Exit.match`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Exit#match
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Exit.ts#L776
pub fn[A, E, B] Exit::match_(
  self : Exit[A, E],
  on_failure~ : (Cause[E]) -> B,
  on_success~ : (A) -> B,
) -> B {
  match self {
    Success(a) => on_success(a)
    Failure(c) => on_failure(c)
  }
}

///|
/// Effect v4's standard absence error (`Cause.NoSuchElementError`).
#derive(Eq, @debug.Debug)
pub(all) suberror NoSuchElementError {
  NoSuchElementError
}

///|
pub extend NoSuchElementError with Eq::{equal, not_equal}

///|
pub extend NoSuchElementError with @debug.Debug::{to_repr}

///|
pub impl Show for NoSuchElementError with fn output(self, logger) {
  ignore(self)
  logger.write_string("NoSuchElementError")
}

///|
pub extend NoSuchElementError with Show::{to_string, output}
