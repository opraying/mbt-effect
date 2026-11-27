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
///
/// - **Upstream**: `effect/Schedule.recurs`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schedule#recurs
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schedule.ts#L1497
pub fn[In, E, R] Schedule::recurs(times : Int32) -> Schedule[Int32, In, E, R] {
  @ffi.ffi_schedule_recurs(times).cast()
}

///|
/// Recur forever, `duration` apart (`Int` millis, `Duration`, or `"5 seconds"`).
///
/// - **Upstream**: `effect/Schedule.spaced`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schedule#spaced
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schedule.ts#L1527
pub fn[D : @Effect.ToDuration, In, E, R] Schedule::spaced(
  duration : D,
) -> Schedule[Int32, In, E, R] {
  let d = duration.to_duration()
  @ffi.ffi_schedule_spaced(@ffi.js(d)).cast()
}

///|
/// Recur forever on a fixed interval of `duration`.
///
/// - **Upstream**: `effect/Schedule.fixed`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schedule#fixed
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schedule.ts#L1144
pub fn[D : @Effect.ToDuration, In, E, R] Schedule::fixed(
  duration : D,
) -> Schedule[Int32, In, E, R] {
  let d = duration.to_duration()
  @ffi.ffi_schedule_fixed(@ffi.js(d)).cast()
}

///|
/// Recur forever with delays `base * factor^n`.
///
/// - **Upstream**: `effect/Schedule.exponential`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schedule#exponential
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schedule.ts#L1059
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
///
/// - **Upstream**: `effect/Cron.parse`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Cron#parse
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Cron.ts#L614
pub fn[In, E, R] Schedule::cron(
  expr : String,
  tz? : String,
) -> Schedule[Duration, In, E, R] {
  let tz_js = match tz {
    Some(s) => @ffi.js(s)
    None => @ffi.ffi_undefined()
  }
  let res = ffi_cron_parse(expr, tz_js, ffi_cron_parse_raw)
  if ffi_cron_ok(res) {
    ffi_schedule_cron(ffi_cron_val(res)).cast()
  } else {
    ffi_schedule_from_step(@ffi.ffi_die(ffi_cron_err(res))).cast()
  }
}

///|
/// Continue only while the input (the failure, for `retry`) satisfies
/// `pred`.
///
/// - **Upstream**: `effect/Schedule.while`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schedule#while
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schedule.ts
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
///
/// - **Upstream**: `effect/Schedule.while`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schedule#while
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schedule.ts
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
///
/// - **Upstream**: `effect/Schedule.max`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schedule#max
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schedule.ts#L764
pub fn[Out, Out2, In, E, R] Schedule::both(
  self : Schedule[Out, In, E, R],
  other : Schedule[Out2, In, E, R],
) -> Schedule[Duration, In, E, R] {
  @ffi.ffi_schedule_max([@ffi.js(self), @ffi.js(other)]).cast()
}

///|
/// Continue while either continues, with the shorter of the two delays
/// (`Schedule.min`).
///
/// - **Upstream**: `effect/Schedule.min`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schedule#min
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schedule.ts#L991
pub fn[Out, Out2, In, E, R] Schedule::either(
  self : Schedule[Out, In, E, R],
  other : Schedule[Out2, In, E, R],
) -> Schedule[Duration, In, E, R] {
  @ffi.ffi_schedule_min([@ffi.js(self), @ffi.js(other)]).cast()
}

///|
/// Add random jitter to the delays.
///
/// - **Upstream**: `effect/Schedule.jittered`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schedule#jittered
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schedule.ts#L1419
pub fn[Out, In, E, R] Schedule::jittered(
  self : Schedule[Out, In, E, R],
) -> Schedule[Out, In, E, R] {
  @ffi.ffi_schedule_jittered(@ffi.js(self)).cast()
}

///|
/// Recur forever without delay, outputting the repetition count `0, 1, 2, ...`
/// (`Schedule.forever`).
///
/// - **Upstream**: `effect/Schedule.forever`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schedule#forever
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schedule.ts#L1941
pub fn[In, E, R] Schedule::forever() -> Schedule[Int32, In, E, R] {
  Schedule::spaced(@Effect.Duration::zero())
}

///|
/// Recur once immediately and then stop, outputting `()` (`Schedule.once`).
///
/// - **Upstream**: `effect/Schedule.once`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schedule#once
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schedule.ts#L1956
pub fn[In, E, R] Schedule::once() -> Schedule[Unit, In, E, R] {
  Schedule::recurs(1).as_(())
}

///|
/// Recur forever without delay, outputting the recurrence count `0, 1, 2, ...`
/// (`Schedule.count`).
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Schedule`.
pub fn[In, E, R] Schedule::count() -> Schedule[Int32, In, E, R] {
  Schedule::forever()
}

///|
/// Recur forever without delay, outputting the elapsed `Duration` since the
/// schedule started (`Schedule.elapsed`).
///
/// - **Upstream**: `effect/Schedule.fromStepWithMetadata`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schedule#fromStepWithMetadata
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schedule.ts#L319
pub fn[In, E, R] Schedule::elapsed() -> Schedule[Duration, In, E, R] {
  let zero = @ffi.js(@Effect.Duration::zero())
  ffi_schedule_from_step_with_metadata(
    @ffi.ffi_succeed(
      @ffi.js(fn(meta : @ffi.Js) -> @ffi.Js {
        let d = @ffi.ffi_duration_from_millis(ffi_metadata_elapsed(meta))
        @ffi.ffi_succeed(@ffi.ffi_pair(d, zero))
      }),
    ),
  ).cast()
}

///|
/// Recur forever without delay, echoing each input value as its output
/// (`Schedule.identity` / `Schedule.passthrough`).
///
/// - **Upstream**: `effect/Schedule.identity`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schedule#identity
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schedule.ts
pub fn[In, E, R] Schedule::passthrough() -> Schedule[In, In, E, R] {
  ffi_schedule_identity().cast()
}

///|
/// Preserve `self`'s delays and completion while replacing its output with each
/// step's input (`Schedule.passthrough(self)`).
///
/// - **Upstream**: `effect/Schedule.passthrough`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schedule#passthrough
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schedule.ts#L1452
pub fn[Out, In, E, R] Schedule::passthrough_of(
  self : Schedule[Out, In, E, R],
) -> Schedule[In, In, E, R] {
  ffi_schedule_passthrough(@ffi.js(self)).cast()
}

///|
/// Bound `self` to recur only while total elapsed time is at most `duration`
/// (`Schedule.upTo`).
///
/// - **Upstream**: `effect/Schedule.upTo`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schedule#upTo
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schedule.ts#L1687
pub fn[Out, In, E, R, D : @Effect.ToDuration] Schedule::up_to(
  self : Schedule[Out, In, E, R],
  duration : D,
) -> Schedule[Out, In, E, R] {
  let d = duration.to_duration()
  ffi_schedule_up_to(@ffi.js(self), ffi_up_to_options(@ffi.js(d))).cast()
}

///|
/// Add an extra delay computed from each output to `self`'s recurrence delay
/// (`Schedule.addDelay`).
///
/// - **Upstream**: `effect/Schedule.addDelay`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schedule#addDelay
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schedule.ts#L482
pub fn[Out, In, E, R, D : @Effect.ToDuration] Schedule::add_delay(
  self : Schedule[Out, In, E, R],
  f : (Out) -> D,
) -> Schedule[Out, In, E, R] {
  ffi_schedule_add_delay(@ffi.js(self), fn(meta) {
    let d = f(@ffi.ffi_metadata_output(meta).cast()).to_duration()
    @ffi.ffi_succeed(@ffi.js(d))
  }).cast()
}

///|
/// Transform the output of `self` with `f` (`Schedule.map`).
///
/// - **Upstream**: `effect/Schedule.map`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schedule#map
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schedule.ts#L1199
pub fn[Out, Out2, In, E, R] Schedule::map(
  self : Schedule[Out, In, E, R],
  f : (Out) -> Out2,
) -> Schedule[Out2, In, E, R] {
  ffi_schedule_map(@ffi.js(self), fn(meta) {
    @ffi.ffi_succeed(@ffi.js(f(@ffi.ffi_metadata_output(meta).cast())))
  }).cast()
}

///|
/// Replace every output of `self` with a constant `value` (`Schedule.as`).
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Schedule`.
pub fn[Out, Out2, In, E, R] Schedule::as_(
  self : Schedule[Out, In, E, R],
  value : Out2,
) -> Schedule[Out2, In, E, R] {
  self.map(fn(_) { value })
}

///|
/// Run an effectful observer on each schedule input (`Schedule.tapInput`).
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Schedule`.
pub fn[Out, In, E, R] Schedule::tap_input(
  self : Schedule[Out, In, E, R],
  f : (In) -> @Effect.Effect[Unit, E, R],
) -> Schedule[Out, In, E, R] {
  ffi_schedule_tap(@ffi.js(self), fn(meta) {
    @ffi.js(f(@ffi.ffi_metadata_input(meta).cast()))
  }).cast()
}

///|
/// Run an effectful observer on each schedule output (`Schedule.tapOutput`).
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Schedule`.
pub fn[Out, In, E, R] Schedule::tap_output(
  self : Schedule[Out, In, E, R],
  f : (Out) -> @Effect.Effect[Unit, E, R],
) -> Schedule[Out, In, E, R] {
  ffi_schedule_tap(@ffi.js(self), fn(meta) {
    @ffi.js(f(@ffi.ffi_metadata_output(meta).cast()))
  }).cast()
}

///|
/// Output the computed delay `Duration` of each recurrence of `self`
/// (`Schedule.delays`).
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Schedule`.
pub fn[Out, In, E, R] Schedule::delays(
  self : Schedule[Out, In, E, R],
) -> Schedule[Duration, In, E, R] {
  ffi_schedule_map(@ffi.js(self), fn(meta) {
    @ffi.ffi_succeed(ffi_metadata_duration(meta))
  }).cast()
}

///|
/// Contravariance by hand: a schedule that accepts every `Error` accepts
/// an `In`. Identity.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Schedule`.
pub fn[Out, In : Error, E, R] Schedule::narrow_input(
  self : Schedule[Out, Error, E, R],
) -> Schedule[Out, In, E, R] = "%identity"

///|
/// `Effect.retry(effect, policy)`: run again after a typed failure, as long
/// as the schedule (whose input is the failure) continues. Written for a
/// pipeline: `lookup(id) |> @Schedule.retry(@Schedule.Schedule::recurs(3))`.
///
/// - **Upstream**: `effect/Effect.retry`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#retry
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L7895
pub fn[A, E, R, Out] retry(
  effect : @Effect.Effect[A, E, R],
  policy : Schedule[Out, E, E, R],
) -> @Effect.Effect[A, E, R] {
  @Effect.unsafe_from_js(@ffi.ffi_retry(@ffi.js(effect), @ffi.js(policy)))
}

///|
/// Retry at most `times` times, optionally only `while_` the failure
/// satisfies a predicate.
///
/// - **Upstream**: `effect/Effect.retry`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#retry
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L7895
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
///
/// - **Upstream**: `effect/Effect.repeat`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#repeat
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L16317
pub fn[A, E, R, Out] repeat(
  effect : @Effect.Effect[A, E, R],
  policy : Schedule[Out, A, E, R],
) -> @Effect.Effect[Out, E, R] {
  @Effect.unsafe_from_js(@ffi.ffi_repeat(@ffi.js(effect), @ffi.js(policy)))
}

///|
/// Retry constructing `layer` whenever it fails with a typed error, according to
/// `policy` (`Layer.retry`). Designed for pipelines:
/// `db_layer |> @Schedule.retry_layer(@Schedule.Schedule::recurs(3))`.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Schedule`.
pub fn[ROut, E, RIn, Out] retry_layer(
  layer : @Effect.Layer[ROut, E, RIn],
  policy : Schedule[Out, E, E, RIn],
) -> @Effect.Layer[ROut, E, RIn] {
  @Effect.unsafe_layer_from_js(
    @ffi.ffi_layer_from_build_memo(fn(memo_map, scope) {
      @ffi.ffi_retry(
        @ffi.ffi_layer_build_with_memo_map(
          @ffi.ffi_layer_fresh(@ffi.js(layer)),
          memo_map,
          scope,
        ),
        @ffi.js(policy),
      )
    }),
  )
}

///|
/// Run `self` to completion, then run `other`, merging their outputs (`Schedule.concat`).
///
/// - **Upstream**: `effect/Schedule.concat`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schedule#concat
pub fn[Out, In, E, R] Schedule::concat(
  self : Schedule[Out, In, E, R],
  other : Schedule[Out, In, E, R],
) -> Schedule[Out, In, E, R] {
  ffi_schedule_concat(@ffi.js(self), @ffi.js(other)).cast()
}

///|
/// Run `self` to completion, then run `other`, wrapping `self` outputs as `Err(Out)`
/// and `other` outputs as `Ok(Out2)` (`Schedule.concatResult`).
///
/// - **Upstream**: `effect/Schedule.concatResult`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schedule#concatResult
pub fn[Out, Out2, In, E, R] Schedule::concat_result(
  self : Schedule[Out, In, E, R],
  other : Schedule[Out2, In, E, R],
) -> Schedule[Result[Out2, Out], In, E, R] {
  ffi_schedule_map(ffi_schedule_concat_result(@ffi.js(self), @ffi.js(other)), fn(
    meta,
  ) {
    let raw = @ffi.ffi_metadata_output(meta)
    let res : Result[Out2, Out] = if ffi_sched_res_is_success(raw) {
      Ok(ffi_sched_res_val(raw).cast())
    } else {
      Err(ffi_sched_res_val(raw).cast())
    }
    @ffi.ffi_succeed(@ffi.js(res))
  }).cast()
}

///|
/// Adjust the delay before the next recurrence of `self` via an effectful callback
/// receiving the scheduled delay `Duration` (`Schedule.modifyDelay`).
///
/// - **Upstream**: `effect/Schedule.modifyDelay`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schedule#modifyDelay
pub fn[Out, In, E, R, D : @Effect.ToDuration] Schedule::modify_delay(
  self : Schedule[Out, In, E, R],
  f : (@Effect.Duration) -> @Effect.Effect[D, E, R],
) -> Schedule[Out, In, E, R] {
  ffi_schedule_modify_delay(@ffi.js(self), fn(meta) {
    let d : @Effect.Duration = ffi_metadata_duration(meta).cast()
    @ffi.ffi_map(@ffi.js(f(d)), fn(val) {
      let dur : D = val.cast()
      @ffi.js(dur.to_duration())
    })
  }).cast()
}
