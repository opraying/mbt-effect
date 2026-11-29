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
/// Primary view of an Effect failure cause (`Fail`, `Die`, or `Interrupt`).
///
/// Note on compound causes: when a JS Effect `Cause` carries multiple reasons
/// (e.g. `ensuring(fail, die)` or `[Interrupt, Die]`), `decode_exit` / `decode_cause`
/// attach the original JS `Cause` via a GC-safe `WeakMap` keyed by this `Cause`
/// instance's object identity. Use `Cause::reasons` to inspect every reason and
/// `Cause::map` to transform failures while preserving compound reasons;
/// reconstructing a fresh `Fail(e)` or `Die(d)` via pattern matching produces a
/// new single-reason `Cause` and drops any attached compound reasons.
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
/// A single reason inside an Effect v4 `Cause` (`Fail`, `Die`, or `Interrupt`).
/// Compound causes (such as `ensuring(fail, die)` or `[Interrupt, Die]`) may
/// contain multiple reasons; inspect all of them via `Cause::reasons`.
pub(all) enum CauseReason[E] {
  /// Typed failure reason (`Cause.Fail`).
  FailReason(E)
  /// Defect reason (`Cause.Die`).
  DieReason(Defect)
  /// Interruption reason (`Cause.Interrupt`).
  InterruptReason
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Effect`.
pub fn[E] CauseReason::is_fail(self : CauseReason[E]) -> Bool {
  self is FailReason(_)
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Effect`.
pub fn[E] CauseReason::is_die(self : CauseReason[E]) -> Bool {
  self is DieReason(_)
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Effect`.
pub fn[E] CauseReason::is_interrupt(self : CauseReason[E]) -> Bool {
  self is InterruptReason
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Effect`.
pub fn[E] CauseReason::failure_option(self : CauseReason[E]) -> E? {
  match self {
    FailReason(e) => Some(e)
    _ => None
  }
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Effect`.
pub fn[E] CauseReason::die_option(self : CauseReason[E]) -> Defect? {
  match self {
    DieReason(d) => Some(d)
    _ => None
  }
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Effect`.
pub fn[E, E2] CauseReason::map(
  self : CauseReason[E],
  f : (E) -> E2 raise?,
) -> CauseReason[E2] raise? {
  match self {
    FailReason(e) => FailReason(f(e))
    DieReason(d) => DieReason(d)
    InterruptReason => InterruptReason
  }
}

///|
fn[E] decode_raw_reasons(raw_cause : @ffi.Js) -> Array[CauseReason[E]] {
  let raw = @ffi.ffi_cause_reasons(raw_cause)
  Array::makei(raw.length(), fn(i) {
    let r = raw[i]
    match @ffi.ffi_cause_reason_kind(r) {
      1 => FailReason(@ffi.ffi_cause_reason_payload(r).cast())
      2 => DieReason(@ffi.ffi_cause_reason_payload(r).cast())
      _ => InterruptReason
    }
  })
}

///|
fn[E] decode_cause_from_raw(raw_cause : @ffi.Js) -> Cause[E] {
  let payload = @ffi.ffi_cause_payload(raw_cause)
  let cause : Cause[E] = match @ffi.ffi_cause_kind(raw_cause) {
    1 => Fail(payload.cast())
    2 => Die(payload.cast())
    _ => Interrupt
  }
  if !(cause is Interrupt) && @ffi.ffi_cause_reasons(raw_cause).length() > 1 {
    @ffi.ffi_cause_attach(@ffi.js(cause), raw_cause)
  }
  cause
}

///|
fn[A, E] decode_exit(exit : @ffi.Js) -> Exit[A, E] {
  match @ffi.ffi_exit_kind(exit) {
    0 => Success(@ffi.ffi_exit_payload(exit).cast())
    _ => Failure(decode_cause_from_raw(@ffi.ffi_exit_cause(exit)))
  }
}

///|
fn[A, E : Error] unwrap_exit(exit : Exit[A, E]) -> A raise {
  match exit {
    Success(a) => a
    Failure(Fail(e)) => {
      let raw = @ffi.js(e)
      if @ffi.ffi_is_mbt_error(raw) {
        raise e
      } else {
        raise decode_upstream_error_val(raw)
      }
    }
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
  decode_cause_from_raw(cause)
}

///|
fn[E] encode_cause(cause : Cause[E]) -> @ffi.Js {
  let attached = @ffi.ffi_cause_get_attached(@ffi.js(cause))
  if !@ffi.ffi_is_undefined(attached) {
    return attached
  }
  match cause {
    Fail(e) => @ffi.ffi_cause_fail(@ffi.js(e))
    Die(d) => @ffi.ffi_cause_die(@ffi.js(d))
    Interrupt => @ffi.ffi_cause_interrupt()
  }
}

///|
/// Encode a typed MoonBit `Exit[A, E]` back into an upstream Effect `ExitRaw`
/// handle (preserving compound causes attached to `Cause[E]`).
///
/// - **Extension**: MoonBit typed `Exit` -> upstream `ExitRaw` encoder in `opraying/effect/Effect`.
pub fn[A, E] Exit::to_raw(self : Exit[A, E]) -> ExitRaw {
  match self {
    Success(a) => ffi_rr_exit_succeed(@ffi.js(a)).cast()
    Failure(cause) => ffi_rr_exit_fail_cause(encode_cause(cause)).cast()
  }
}

///|
/// Return every reason contained in this `Cause` without dropping compound reasons
/// (e.g. `Effect.ensuring(fail, die)` or `[Interrupt, Die]`).
///
/// - **Upstream**: `effect/Cause.Cause`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Cause#Cause
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Cause.ts
pub fn[E] Cause::reasons(self : Cause[E]) -> Array[CauseReason[E]] {
  let attached = @ffi.ffi_cause_get_attached(@ffi.js(self))
  if !@ffi.ffi_is_undefined(attached) {
    return decode_raw_reasons(attached)
  }
  match self {
    Fail(e) => [FailReason(e)]
    Die(d) => [DieReason(d)]
    Interrupt => [InterruptReason]
  }
}

///|
/// True if any reason in this `Cause` is a typed failure (`Cause.hasFails`).
///
/// - **Upstream**: `effect/Cause.hasFails`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Cause#hasFails
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Cause.ts#L915
pub fn[E] Cause::has_fail(self : Cause[E]) -> Bool {
  self.reasons().iter().any(fn(r) { r.is_fail() })
}

///|
/// True if any reason in this `Cause` is a defect (`Cause.hasDies`).
///
/// - **Upstream**: `effect/Cause.hasDies`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Cause#hasDies
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Cause.ts#L1023
pub fn[E] Cause::has_die(self : Cause[E]) -> Bool {
  self.reasons().iter().any(fn(r) { r.is_die() })
}

///|
/// True if any reason in this `Cause` is an interruption (`Cause.hasInterrupts`),
/// including compound causes like `[Interrupt, Die]`.
///
/// - **Upstream**: `effect/Cause.hasInterrupts`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Cause#hasInterrupts
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Cause.ts#L1099
pub fn[E] Cause::has_interrupt(self : Cause[E]) -> Bool {
  self.reasons().iter().any(fn(r) { r.is_interrupt() })
}

///|
/// True iff this `Cause` contains only interruption reasons (no `Fail` or `Die`).
///
/// - **Upstream**: `effect/Cause.hasInterruptsOnly`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Cause#hasInterruptsOnly
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Cause.ts
pub fn[E] Cause::is_interrupted_only(self : Cause[E]) -> Bool {
  let rs = self.reasons()
  rs.length() > 0 && rs.iter().all(fn(r) { r.is_interrupt() })
}

///|
/// Collect all typed failures from this `Cause`.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Effect`.
pub fn[E] Cause::failures(self : Cause[E]) -> Array[E] {
  let out : Array[E] = []
  for r in self.reasons() {
    match r {
      FailReason(e) => out.push(e)
      _ => ()
    }
  }
  out
}

///|
/// Collect all defects from this `Cause`.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Effect`.
pub fn[E] Cause::defects(self : Cause[E]) -> Array[Defect] {
  let out : Array[Defect] = []
  for r in self.reasons() {
    match r {
      DieReason(d) => out.push(d)
      _ => ()
    }
  }
  out
}

///|
/// - **Upstream**: `effect/Cause.hasFails`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Cause#hasFails
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Cause.ts#L915
pub fn[E] Cause::is_fail(self : Cause[E]) -> Bool {
  self.has_fail()
}

///|
/// - **Upstream**: `effect/Cause.hasDies`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Cause#hasDies
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Cause.ts#L1023
pub fn[E] Cause::is_die(self : Cause[E]) -> Bool {
  self.has_die()
}

///|
/// - **Upstream**: `effect/Cause.hasInterrupts`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Cause#hasInterrupts
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Cause.ts#L1099
pub fn[E] Cause::is_interrupted(self : Cause[E]) -> Bool {
  self.has_interrupt()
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
/// Extract the first defect if the cause contains any `Die(d)` (`Cause.findDefect`).
///
/// - **Upstream**: `effect/Cause.findDefect`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Cause#findDefect
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Cause.ts#L1077
pub fn[E] Cause::die_option(self : Cause[E]) -> Defect? {
  match self {
    Die(d) => Some(d)
    _ => self.defects().get(0)
  }
}

///|
/// Transform every typed failure inside `self` (`Cause.map`), invoking `f`
/// once per `Fail` reason while preserving compound causes.
///
/// - **Upstream**: `effect/Cause.map`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Cause#map
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Cause.ts#L683
pub fn[E, E2] Cause::map(self : Cause[E], f : (E) -> E2) -> Cause[E2] {
  let attached = @ffi.ffi_cause_get_attached(@ffi.js(self))
  if !@ffi.ffi_is_undefined(attached) {
    let mapped_raw = @ffi.ffi_cause_map(attached, fn(e) { @ffi.js(f(e.cast())) })
    return decode_cause_from_raw(mapped_raw)
  }
  match self {
    Fail(e) => Fail(f(e))
    Die(d) => Die(d)
    Interrupt => Interrupt
  }
}

///|
/// Expose the full failure `Cause[E]` of `self` in the typed error channel
/// (`Effect.sandbox`), preserving typed failures, defects, interruptions, and
/// compound causes.
///
/// - **Upstream**: `effect/Effect.sandbox`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#sandbox
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L8487
pub fn[A, E, R] Effect::sandbox(
  self : Effect[A, E, R],
) -> Effect[A, Cause[E], R] {
  @ffi.ffi_map_error(@ffi.ffi_effect_sandbox(@ffi.js(self)), fn(raw_cause) {
    let c : Cause[E] = decode_cause_from_raw(raw_cause)
    @ffi.js(c)
  }).cast()
}

///|
/// Pattern-match all three variants of `Cause[E]` cleanly (`Cause.match`).
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Effect`.
pub fn[E, B] Cause::match_(
  self : Cause[E],
  on_fail~ : (E) -> B raise?,
  on_die~ : (Defect) -> B raise?,
  on_interrupt~ : () -> B raise?,
) -> B raise? {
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
pub fn[A, B, E] Exit::map(
  self : Exit[A, E],
  f : (A) -> B raise?,
) -> Exit[B, E] raise? {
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
  f : (A) -> Exit[B, E] raise?,
) -> Exit[B, E] raise? {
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
  on_failure~ : (Cause[E]) -> B raise?,
  on_success~ : (A) -> B raise?,
) -> B raise? {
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
/// Effect v4's standard timeout error (`Cause.TimeoutError`), e.g. from
/// `Effect::timeout_or_fail`. `message` is the upstream message (may be empty).
#derive(Eq, @debug.Debug)
pub(all) suberror TimeoutError {
  TimeoutError(message~ : String)
}

///|
pub extend TimeoutError with Eq::{equal, not_equal}

///|
pub extend TimeoutError with @debug.Debug::{to_repr}

///|
pub impl Show for TimeoutError with fn output(self, logger) {
  let TimeoutError(message~) = self
  logger.write_string(
    if message == "" {
      "TimeoutError"
    } else {
      "TimeoutError: " + message
    },
  )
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

///|
/// Effect v4's standard invalid-argument error (`Cause.IllegalArgumentError`).
#derive(Eq, @debug.Debug)
pub(all) suberror IllegalArgumentError {
  IllegalArgumentError(message~ : String)
}

///|
pub extend IllegalArgumentError with Eq::{equal, not_equal}

///|
pub extend IllegalArgumentError with @debug.Debug::{to_repr}

///|
pub impl Show for IllegalArgumentError with fn output(self, logger) {
  let IllegalArgumentError(message~) = self
  logger.write_string(
    if message == "" {
      "IllegalArgumentError"
    } else {
      "IllegalArgumentError: " + message
    },
  )
}

///|
pub extend IllegalArgumentError with Show::{to_string, output}

///|
/// Effect v4's standard capacity-exceeded error (`Cause.ExceededCapacityError`).
#derive(Eq, @debug.Debug)
pub(all) suberror ExceededCapacityError {
  ExceededCapacityError(message~ : String)
}

///|
pub extend ExceededCapacityError with Eq::{equal, not_equal}

///|
pub extend ExceededCapacityError with @debug.Debug::{to_repr}

///|
pub impl Show for ExceededCapacityError with fn output(self, logger) {
  let ExceededCapacityError(message~) = self
  logger.write_string(
    if message == "" {
      "ExceededCapacityError"
    } else {
      "ExceededCapacityError: " + message
    },
  )
}

///|
pub extend ExceededCapacityError with Show::{to_string, output}

///|
/// Effect v4's standard unknown error wrapper (`Cause.UnknownError`).
#derive(Eq, @debug.Debug)
pub(all) suberror UnknownError {
  UnknownError(message~ : String)
}

///|
pub extend UnknownError with Eq::{equal, not_equal}

///|
pub extend UnknownError with @debug.Debug::{to_repr}

///|
pub impl Show for UnknownError with fn output(self, logger) {
  let UnknownError(message~) = self
  logger.write_string(
    if message == "" {
      "UnknownError"
    } else {
      "UnknownError: " + message
    },
  )
}

///|
pub extend UnknownError with Show::{to_string, output}
