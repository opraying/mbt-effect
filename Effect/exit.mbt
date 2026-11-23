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
pub fn[A, E] Effect::run_sync_exit(self : Effect[A, E, NoEnv]) -> Exit[A, E] {
  decode_exit(@ffi.ffi_run_sync_exit(@ffi.js(self)))
}

///|
/// Run a synchronous effect. A typed failure is raised as itself; defects
/// and interruption raise `FiberFailure`.
pub fn[A, E : Error] Effect::run_sync(self : Effect[A, E, NoEnv]) -> A raise {
  unwrap_exit(self.run_sync_exit())
}

///|
/// Start the effect on a new root fiber and return at once.
pub fn[A, E] Effect::run_fork(self : Effect[A, E, NoEnv]) -> Fiber[A, E] {
  @ffi.ffi_run_fork(@ffi.js(self)).cast()
}

///|
/// View a JavaScript `Exit` as a MoonBit one. Unchecked: for bindings that
/// run effects themselves (the `Async` package).
pub fn[V, A, E] unsafe_exit_from_js(value : V) -> Exit[A, E] {
  decode_exit(@ffi.js(value))
}

///|
/// The value, or raise: a typed failure as itself, a defect or an
/// interruption as `FiberFailure`.
pub fn[A, E : Error] Exit::or_raise(self : Exit[A, E]) -> A raise {
  unwrap_exit(self)
}
