///|
#warnings("-unused_constructor")
suberror AppError {
  NotFound(String)
  Invalid(Int32)
}

///|
#warnings("-unused_constructor")
suberror Other {
  Other
}

///|
struct Counter {
  mut val : Int32
}

///|
/// Fails with `Invalid(n)` the first `failures` times it runs.
fn[R] flaky(
  runs : Counter,
  failures : Int32,
) -> @Effect.Effect[Int32, AppError, R] {
  @Effect.defer_(fn() {
    runs.val += 1
    if runs.val <= failures {
      @Effect.fail(Invalid(runs.val))
    } else {
      @Effect.succeed(runs.val)
    }
  })
}

///|
test "retry: a schedule is polymorphic in its input" {
  let runs : Counter = { val: 0, }
  let e : @Effect.Effect[Int32, AppError, @Effect.NoEnv] = flaky(runs, 2)
    |> @Schedule.retry(@Schedule.Schedule::recurs(5))
  assert_eq(e.run_sync(), 3)
  runs.val = 0
  let too_few : @Effect.Effect[Int32, AppError, @Effect.NoEnv] = flaky(runs, 5)
    |> @Schedule.retry(@Schedule.Schedule::recurs(2))
  assert_true(too_few.run_sync_exit() is Failure(Fail(Invalid(3))))
}

///|
test "retry: while_input sees the failure; retry_times" {
  let runs : Counter = { val: 0, }
  // The closure parameter is inferred from the error type of the effect.
  let e : @Effect.Effect[Int32, AppError, @Effect.NoEnv] = flaky(runs, 5)
    |> @Schedule.retry(
      @Schedule.Schedule::recurs(10).while_input(e => e is Invalid(n) && n < 2),
    )
  assert_true(e.run_sync_exit() is Failure(Fail(Invalid(2))))
  runs.val = 0
  let times : @Effect.Effect[Int32, AppError, @Effect.NoEnv] = flaky(runs, 3)
    |> @Schedule.retry_times(3)
  assert_eq(times.run_sync(), 4)
  runs.val = 0
  let guarded : @Effect.Effect[Int32, AppError, @Effect.NoEnv] = flaky(runs, 3)
    |> @Schedule.retry_times(3, while_=e => e is NotFound(_))
  assert_true(guarded.run_sync_exit() is Failure(Fail(Invalid(1))))
}

///|
/// A policy used at more than one error type is a function: a `let` would
/// fix its input type at the first use.
fn[In, E, R] backoff() -> @Schedule.Schedule[@Schedule.Duration, In, E, R] {
  @Schedule.Schedule::recurs(4).both(@Schedule.Schedule::exponential(1))
}

///|
/// A schedule written against the open Error type.
fn[E, R] not_other() -> @Schedule.Schedule[Int32, Error, E, R] {
  @Schedule.Schedule::recurs(9).while_input(fn(e : Error) { !(e is Other) })
}

///|
async test "retry: delays, both, narrow_input; repeat" {
  let runs : Counter = { val: 0, }
  let e : @Effect.Effect[Int32, AppError, @Effect.NoEnv] = flaky(runs, 3)
    |> @Schedule.retry(backoff())
  assert_eq(e |> @Async.wait, 4)
  runs.val = 0
  let narrowed : @Effect.Effect[Int32, AppError, @Effect.NoEnv] = flaky(runs, 2)
    |> @Schedule.retry(not_other().narrow_input())
  assert_eq(narrowed |> @Async.wait, 3)
  // repeat: the input of the schedule is the value; the result its last output.
  let mut ticks = 0
  let tick : @Effect.Effect[Int32, AppError, @Effect.NoEnv] = @Effect.sync(fn() {
    ticks += 1
    ticks
  })
  let last = tick
    |> @Schedule.repeat(@Schedule.Schedule::recurs(3))
    |> @Async.wait
  assert_eq(ticks, 4)
  assert_eq(last, 3)
  let until_seven = tick
    |> @Schedule.repeat(@Schedule.Schedule::spaced(1).while_input(n => n < 7))
  ignore(until_seven |> @Async.wait)
  assert_eq(ticks, 7)
}

///|
test "Schedule::cron computes next recurrence duration and rejects malformed expressions as defects" {
  let mut seen_ms = -1.0
  let mut runs = 0
  let eff : @Effect.Effect[@Schedule.Duration, @Effect.NoError, @Effect.NoEnv] = @Effect.sync(fn() {
        runs += 1
        runs
      },
    )
    |> @Schedule.repeat(
      @Schedule.Schedule::cron("*/5 * * * *", tz="UTC").while_output(fn(d) {
        seen_ms = d.to_millis()
        false
      }),
    )
  let out = eff.run_sync()
  assert_eq(runs, 1)
  assert_true(seen_ms > 0.0 && seen_ms <= 300_000.0)
  assert_eq(out.to_millis(), seen_ms)

  let bad : @Effect.Effect[@Schedule.Duration, @Effect.NoError, @Effect.NoEnv] = @Effect.succeed(
      1,
    )
    |> @Schedule.repeat(@Schedule.Schedule::cron("not a cron"))
  assert_true(bad.run_sync_exit() is Failure(Die(_)))
}
