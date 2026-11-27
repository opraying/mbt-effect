// Hand-written typed Schedule combinators (Phase 10 WS-2 #8, #17, #18).

///|
/// Snapshot of schedule execution metadata delivered to `Schedule::tap`
/// (`effect/Schedule.Metadata`).
pub(all) struct ScheduleMetadata[Out, In] {
  input : In
  output : Out
  attempt : Int32
  start : Double
  now : Double
  elapsed : Double
  elapsed_since_previous : Double
  duration : Duration
}

///|
/// Retry `effect` according to `policy`, and if retries are exhausted invoke
/// `or_else(last_error, last_schedule_output)` as a fallback effect
/// (`Effect.retryOrElse`).
///
/// Designed for pipelines:
/// `fetch() |> @Schedule.retry_or_else(@Schedule.Schedule::recurs(2), fn(err, count) { ... })`.
///
/// - **Upstream**: `effect/Effect.retryOrElse`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#retryOrElse
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts
pub fn[A, E, E2, R, Out] retry_or_else(
  effect : @Effect.Effect[A, E, R],
  policy : Schedule[Out, E, E2, R],
  or_else : (E, Out) -> @Effect.Effect[A, E2, R],
) -> @Effect.Effect[A, E2, R] {
  @Effect.unsafe_from_js(
    ffi_sched_retry_or_else(@ffi.js(effect), @ffi.js(policy), fn(e, out) {
      @ffi.js(or_else(e.cast(), out.cast()))
    }),
  )
}

///|
/// Retry `effect` according to `policy`, returning `Ok(a)` on success or
/// `Err(a2)` from `or_else(last_error, last_schedule_output)` when retries are
/// exhausted (`Effect.retryOrElse` with distinct fallback type `A2`).
///
/// - **Extension**: MoonBit typed variant of `effect/Effect.retryOrElse` preserving distinct fallback type `A2`.
pub fn[A, A2, E, E2, R, Out] retry_or_else_either(
  effect : @Effect.Effect[A, E, R],
  policy : Schedule[Out, E, E2, R],
  or_else : (E, Out) -> @Effect.Effect[A2, E2, R],
) -> @Effect.Effect[Result[A, A2], E2, R] {
  let ok_eff : @Effect.Effect[Result[A, A2], E, R] = effect.map(fn(a) { Ok(a) })
  retry_or_else(ok_eff, policy, fn(e, out) {
    or_else(e, out).map(fn(a2) { Err(a2) })
  })
}

///|
/// Run an effectful observer receiving full `ScheduleMetadata[Out, In]` on every
/// decision of `self` without altering inputs, outputs, or delays (`Schedule.tap`).
///
/// - **Upstream**: `effect/Schedule.tap`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schedule#tap
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schedule.ts
pub fn[Out, In, E, R] Schedule::tap(
  self : Schedule[Out, In, E, R],
  f : (ScheduleMetadata[Out, In]) -> @Effect.Effect[Unit, E, R],
) -> Schedule[Out, In, E, R] {
  ffi_schedule_tap(@ffi.js(self), fn(raw) {
    let meta : ScheduleMetadata[Out, In] = {
      input: @ffi.ffi_metadata_input(raw).cast(),
      output: @ffi.ffi_metadata_output(raw).cast(),
      attempt: @ffi.ffi_to_int32(ffi_sched_meta_attempt(raw)),
      start: ffi_sched_meta_start(raw),
      now: ffi_sched_meta_now(raw),
      elapsed: ffi_metadata_elapsed(raw),
      elapsed_since_previous: ffi_sched_meta_elapsed_prev(raw),
      duration: ffi_metadata_duration(raw).cast(),
    }
    @ffi.js(f(meta))
  }).cast()
}

///|
/// Run an effectful observer on both the input and output of every schedule
/// step (`Schedule.tap`).
///
/// - **Extension**: MoonBit convenience wrapper over `effect/Schedule.tap`.
pub fn[Out, In, E, R] Schedule::tap_input_output(
  self : Schedule[Out, In, E, R],
  f : (In, Out) -> @Effect.Effect[Unit, E, R],
) -> Schedule[Out, In, E, R] {
  self.tap(fn(m) { f(m.input, m.output) })
}

///|
/// Combine a non-empty slice of schedules, continuing while ANY schedule
/// continues with the minimum computed delay (`Schedule.min`).
///
/// - **Upstream**: `effect/Schedule.min`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schedule#min
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schedule.ts
pub fn[Out, In, E, R] Schedule::min(
  schedules : ArrayView[Schedule[Out, In, E, R]],
) -> Schedule[Duration, In, E, R] {
  let xs = FixedArray::makei(schedules.length(), fn(i) { @ffi.js(schedules[i]) })
  @ffi.ffi_schedule_min(xs).cast()
}

///|
/// Combine a non-empty slice of schedules, continuing while ALL schedules
/// continue with the maximum computed delay (`Schedule.max`).
///
/// - **Upstream**: `effect/Schedule.max`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schedule#max
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schedule.ts
pub fn[Out, In, E, R] Schedule::max(
  schedules : ArrayView[Schedule[Out, In, E, R]],
) -> Schedule[Duration, In, E, R] {
  let xs = FixedArray::makei(schedules.length(), fn(i) { @ffi.js(schedules[i]) })
  @ffi.ffi_schedule_max(xs).cast()
}

///|
/// Intersect two schedules (continue while BOTH continue, waiting the longer
/// delay) while preserving BOTH typed outputs as `(Out, Out2)`.
///
/// - **Extension**: MoonBit typed intersection combinator over `effect/Schedule.fromStep`.
pub fn[Out, Out2, In, E, R] Schedule::both_pair(
  self : Schedule[Out, In, E, R],
  other : Schedule[Out2, In, E, R],
) -> Schedule[(Out, Out2), In, E, R] {
  let step_eff = ffi_sched_both_pair_step(
    @ffi.js(self),
    @ffi.js(other),
    ffi_sched_to_step,
    @ffi.ffi_flat_map,
    @ffi.ffi_map,
    @ffi.ffi_succeed,
    @ffi.ffi_fail_cause,
    ffi_sched_pull_match_effect,
    ffi_sched_cause_done,
    @ffi.ffi_duration_max,
    fn(o1, o2) {
      let pair : (Out, Out2) = (o1.cast(), o2.cast())
      @ffi.js(pair)
    },
  )
  ffi_schedule_from_step(step_eff).cast()
}

///|
/// Union two schedules (continue while EITHER continues, waiting the shorter
/// delay when both continue) while preserving typed outputs as `(Out?, Out2?)`.
///
/// Once a branch completes, its step function is never called again. When the
/// remaining branch(es) complete, the terminal output carries the final done
/// value(s) of the branch(es) that completed on that step rather than a
/// trailing `(None, None)`.
///
/// - **Extension**: MoonBit typed union combinator over `effect/Schedule.fromStep`.
pub fn[Out, Out2, In, E, R] Schedule::either_pair(
  self : Schedule[Out, In, E, R],
  other : Schedule[Out2, In, E, R],
) -> Schedule[(Out?, Out2?), In, E, R] {
  let step_eff = ffi_sched_either_pair_step(
    @ffi.js(self),
    @ffi.js(other),
    ffi_sched_to_step,
    @ffi.ffi_flat_map,
    @ffi.ffi_map,
    @ffi.ffi_succeed,
    @ffi.ffi_fail_cause,
    ffi_sched_pull_match_effect,
    ffi_sched_cause_done,
    @ffi.ffi_duration_min,
    fn(ok1, o1, ok2, o2) {
      let a : Out? = if ok1 { Some(o1.cast()) } else { None }
      let b : Out2? = if ok2 { Some(o2.cast()) } else { None }
      let pair : (Out?, Out2?) = (a, b)
      @ffi.js(pair)
    },
  )
  ffi_schedule_from_step(step_eff).cast()
}

///|
/// Sleep once for `duration_input`, emit that `Duration`, and stop (`Schedule.duration`).
///
/// - **Upstream**: `effect/Schedule.duration`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schedule#duration
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schedule.ts#L926
pub fn[D : @Effect.ToDuration, In, E, R] Schedule::duration(
  duration_input : D,
) -> Schedule[Duration, In, E, R] {
  ffi_curated_sched_duration(@ffi.js(duration_input.to_duration())).cast()
}

///|
/// Recur until total elapsed time reaches `duration` (`Schedule.during`).
///
/// - **Upstream**: `effect/Schedule.during`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schedule#during
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schedule.ts#L957
pub fn[D : @Effect.ToDuration, In, E, R] Schedule::during(
  duration : D,
) -> Schedule[Duration, In, E, R] {
  ffi_curated_sched_during(@ffi.js(duration.to_duration())).cast()
}

///|
/// Recur forever with Fibonacci backoff delays starting from `one` (`Schedule.fibonacci`).
///
/// - **Upstream**: `effect/Schedule.fibonacci`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schedule#fibonacci
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schedule.ts#L1092
pub fn[D : @Effect.ToDuration, In, E, R] Schedule::fibonacci(
  one : D,
) -> Schedule[Duration, In, E, R] {
  ffi_curated_sched_fibonacci(@ffi.js(one.to_duration())).cast()
}

///|
/// Sleep until the start of each successive `interval` window and output the count (`Schedule.windowed`).
///
/// - **Upstream**: `effect/Schedule.windowed`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schedule#windowed
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schedule.ts#L1902
pub fn[D : @Effect.ToDuration, In, E, R] Schedule::windowed(
  interval : D,
) -> Schedule[Int32, In, E, R] {
  let raw : Schedule[@ffi.Js, In, E, R] = ffi_curated_sched_windowed(
    @ffi.js(interval.to_duration()),
  ).cast()
  raw.map(fn(n) { @ffi.ffi_to_int32(n) })
}
