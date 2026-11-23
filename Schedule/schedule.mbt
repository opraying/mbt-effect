///|
/// `Schedule<Output, Input, Error, Env>` of Effect: when to run again, given
/// the inputs seen so far (the failures for `retry`, the values for
/// `repeat`).
///
/// TypeScript's `Schedule` is contravariant in `Input`; MoonBit's type
/// parameters are invariant. The constructors are therefore polymorphic in
/// `In` (a `recurs(3)` fits any input), and a schedule fixed at `In = Error`
/// is narrowed with `narrow_input`. A `let`-bound schedule is monomorphic:
/// make a policy that is used at several error types a function.
#external
pub type Schedule[Out, In, E, R]

///|
/// A span of time, re-exported from `@Effect.Duration`.
pub type Duration = @Effect.Duration

///|
/// At most `times` recurrences, without delay. The output is the count.
pub fn[In, E, R] Schedule::recurs(times : Int32) -> Schedule[Int32, In, E, R] {
  @ffi.ffi_schedule_recurs(times).cast()
}

///|
/// Recur forever, `duration` apart (`Int` millis, `Duration`, or `"5 seconds"`).
pub fn[D : @Effect.ToDuration, In, E, R] Schedule::spaced(
  duration : D,
) -> Schedule[Int32, In, E, R] {
  let d = duration.to_duration()
  @ffi.ffi_schedule_spaced(@ffi.js(d)).cast()
}

///|
/// Recur forever on a fixed interval of `duration`.
pub fn[D : @Effect.ToDuration, In, E, R] Schedule::fixed(
  duration : D,
) -> Schedule[Int32, In, E, R] {
  let d = duration.to_duration()
  @ffi.ffi_schedule_fixed(@ffi.js(d)).cast()
}

///|
/// Recur forever with delays `base * factor^n`.
pub fn[D : @Effect.ToDuration, In, E, R] Schedule::exponential(
  base : D,
  factor~ : Double = 2.0,
) -> Schedule[Duration, In, E, R] {
  let d = base.to_duration()
  @ffi.ffi_schedule_exponential(@ffi.js(d), factor).cast()
}

///|
/// Recur on a 5- or 6-field cron expression (`Schedule.cron`), yielding the
/// `Duration` until each scheduled occurrence.
pub fn[In, E, R] Schedule::cron(
  expr : String,
  tz? : String,
) -> Schedule[Duration, In, E, R] {
  let res = ffi_cron_parse(expr, tz)
  if ffi_cron_ok(res) {
    ffi_schedule_cron(ffi_cron_val(res)).cast()
  } else {
    ffi_schedule_from_step(@ffi.ffi_die(ffi_cron_err(res))).cast()
  }
}

///|
/// Continue only while the input (the failure, for `retry`) satisfies
/// `pred`.
pub fn[Out, In, E, R] Schedule::while_input(
  self : Schedule[Out, In, E, R],
  pred : (In) -> Bool,
) -> Schedule[Out, In, E, R] {
  @ffi.ffi_schedule_while(@ffi.js(self), fn(meta) {
    pred(@ffi.ffi_metadata_input(meta).cast())
  }).cast()
}

///|
/// Continue only while the output of the schedule satisfies `pred`.
pub fn[Out, In, E, R] Schedule::while_output(
  self : Schedule[Out, In, E, R],
  pred : (Out) -> Bool,
) -> Schedule[Out, In, E, R] {
  @ffi.ffi_schedule_while(@ffi.js(self), fn(meta) {
    pred(@ffi.ffi_metadata_output(meta).cast())
  }).cast()
}

///|
/// Continue while both continue, with the longer of the two delays
/// (`Schedule.max`): `recurs(5).both(exponential(10))`.
pub fn[Out, Out2, In, E, R] Schedule::both(
  self : Schedule[Out, In, E, R],
  other : Schedule[Out2, In, E, R],
) -> Schedule[Duration, In, E, R] {
  @ffi.ffi_schedule_max([@ffi.js(self), @ffi.js(other)]).cast()
}

///|
/// Continue while either continues, with the shorter of the two delays
/// (`Schedule.min`).
pub fn[Out, Out2, In, E, R] Schedule::either(
  self : Schedule[Out, In, E, R],
  other : Schedule[Out2, In, E, R],
) -> Schedule[Duration, In, E, R] {
  @ffi.ffi_schedule_min([@ffi.js(self), @ffi.js(other)]).cast()
}

///|
/// Add random jitter to the delays.
pub fn[Out, In, E, R] Schedule::jittered(
  self : Schedule[Out, In, E, R],
) -> Schedule[Out, In, E, R] {
  @ffi.ffi_schedule_jittered(@ffi.js(self)).cast()
}

///|
/// Contravariance by hand: a schedule that accepts every `Error` accepts
/// an `In`. Identity.
pub fn[Out, In : Error, E, R] Schedule::narrow_input(
  self : Schedule[Out, Error, E, R],
) -> Schedule[Out, In, E, R] = "%identity"

///|
/// `Effect.retry(effect, policy)`: run again after a typed failure, as long
/// as the schedule (whose input is the failure) continues. Written for a
/// pipeline: `lookup(id) |> @Schedule.retry(@Schedule.Schedule::recurs(3))`.
pub fn[A, E, R, Out] retry(
  effect : @Effect.Effect[A, E, R],
  policy : Schedule[Out, E, E, R],
) -> @Effect.Effect[A, E, R] {
  @Effect.unsafe_from_js(@ffi.ffi_retry(@ffi.js(effect), @ffi.js(policy)))
}

///|
/// Retry at most `times` times, optionally only `while_` the failure
/// satisfies a predicate.
pub fn[A, E, R] retry_times(
  effect : @Effect.Effect[A, E, R],
  times : Int32,
  while_? : (E) -> Bool,
) -> @Effect.Effect[A, E, R] {
  let pred = match while_ {
    Some(f) => @ffi.js(fn(e : @ffi.Js) -> Bool { f(e.cast()) })
    None => @ffi.ffi_undefined()
  }
  @Effect.unsafe_from_js(
    @ffi.ffi_retry(@ffi.js(effect), @ffi.ffi_retry_options(times, pred)),
  )
}

///|
/// `Effect.repeat(effect, policy)`: run again after a success, as long as
/// the schedule (whose input is the value) continues. The result is the last
/// output of the schedule.
pub fn[A, E, R, Out] repeat(
  effect : @Effect.Effect[A, E, R],
  policy : Schedule[Out, A, E, R],
) -> @Effect.Effect[Out, E, R] {
  @Effect.unsafe_from_js(@ffi.ffi_repeat(@ffi.js(effect), @ffi.js(policy)))
}
