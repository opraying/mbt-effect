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

///|
async test "Schedule combinators: forever, once, count, elapsed, passthrough, up_to, add_delay, map, as_, tap_input, tap_output, delays" {
  // 1. once & as_
  let mut once_runs = 0
  let once_out : @Effect.Effect[Unit, @Effect.NoError, @Effect.NoEnv] = @Effect.sync(fn() {
        once_runs += 1
        once_runs
      },
    )
    |> @Schedule.repeat(@Schedule.Schedule::once())
  assert_eq(once_out.run_sync(), ())
  assert_eq(once_runs, 2)

  // 2. forever & count bounded by while_output, plus map & as_
  let mut forever_runs = 0
  let mapped_out : @Effect.Effect[String, @Effect.NoError, @Effect.NoEnv] = @Effect.sync(fn() {
        forever_runs += 1
        forever_runs
      },
    )
    |> @Schedule.repeat(
      @Schedule.Schedule::forever()
      .while_output(n => n < 2)
      .map(n => "step-\{n}"),
    )
  assert_eq(mapped_out.run_sync(), "step-2")
  assert_eq(forever_runs, 3)

  let count_const : @Effect.Effect[Int32, @Effect.NoError, @Effect.NoEnv] = @Effect.succeed(
      "x",
    )
    |> @Schedule.repeat(
      @Schedule.Schedule::count().while_output(n => n < 1).as_(99),
    )
  assert_eq(count_const.run_sync(), 99)

  // 3. passthrough & passthrough_of + tap_input + tap_output
  let seen_in : Array[Int32] = []
  let seen_out : Array[Int32] = []
  let mut p_runs = 0
  let pass_eff : @Effect.Effect[Int32, @Effect.NoError, @Effect.NoEnv] = @Effect.sync(fn() {
        p_runs += 1
        p_runs * 10
      },
    )
    |> @Schedule.repeat(
      @Schedule.Schedule::passthrough()
      .tap_input(v => @Effect.sync(fn() { seen_in.push(v) }))
      .tap_output(v => @Effect.sync(fn() { seen_out.push(v) }))
      .while_output(v => v < 30),
    )
  assert_eq(pass_eff.run_sync(), 30)
  assert_eq(seen_in, [10, 20, 30])
  assert_eq(seen_out, [10, 20, 30])

  let pass_of : @Effect.Effect[String, @Effect.NoError, @Effect.NoEnv] = @Effect.succeed(
      "echo",
    )
    |> @Schedule.repeat(@Schedule.Schedule::recurs(2).passthrough_of())
  assert_eq(pass_of.run_sync(), "echo")

  // 4. add_delay, delays, elapsed, and up_to
  let observed_delays : Array[Int32] = []
  let delayed : @Effect.Effect[
    @Schedule.Duration,
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @Effect.succeed(1)
    |> @Schedule.repeat(
      @Schedule.Schedule::recurs(2)
      .add_delay(n => (n + 1) * 2)
      .delays()
      .tap_output(d => {
        @Effect.sync(fn() { observed_delays.push(d.to_millis_int()) })
      }),
    )
  let last_delay = delayed |> @Async.wait
  assert_eq(observed_delays, [2, 4])
  assert_eq(last_delay.to_millis_int(), 0)

  let mut up_to_ticks = 0
  let bounded_by_time : @Effect.Effect[
    @Schedule.Duration,
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @Effect.sync(fn() {
      up_to_ticks += 1
      up_to_ticks
    })
    |> @Schedule.repeat(
      @Schedule.Schedule::elapsed()
      .add_delay(_ => "8 millis")
      .up_to("20 millis"),
    )
  let total_elapsed = bounded_by_time |> @Async.wait
  assert_true(up_to_ticks >= 2 && up_to_ticks <= 6)
  assert_true(total_elapsed.to_millis() >= 8.0)
}

///|
struct LayerRetrySvc {
  attempt : Int32
}

///|
impl @Effect.ServiceTag for LayerRetrySvc with fn service_id() {
  "schedule_test/LayerRetrySvc"
}

///|
test "retry_layer: retries failing layer build according to schedule" {
  let mut attempts = 0
  let flaky_layer : @Effect.Layer[
    @Effect.Provided[LayerRetrySvc],
    AppError,
    @Effect.NoEnv,
  ] = @Effect.Layer::gen(_ => {
    attempts += 1
    if attempts < 3 {
      raise Invalid(attempts)
    }
    { attempt: attempts, }
  })
  let retried = flaky_layer
    |> @Schedule.retry_layer(@Schedule.Schedule::recurs(4))
  let svc_eff : @Effect.Effect[Int32, AppError, @Effect.Provided[LayerRetrySvc]] = @Effect.service(fn(
      p : @Effect.Provided[LayerRetrySvc],
    ) {
      p
    },
  ).map(s => s.attempt)
  assert_eq(svc_eff.provide_layer(retried).run_sync(), 3)
  assert_eq(attempts, 3)
}

///|
async test "Schedule: typed duration, during, fibonacci, windowed, and cron" {
  let one : @Effect.Effect[Int32, @Effect.NoError, @Effect.NoEnv] = @Effect.succeed(
    1,
  )
  let mut dur_step = -1.0
  let d_out = one
    |> @Schedule.repeat(
      @Schedule.Schedule::duration(1).tap_output(fn(d) {
        @Effect.sync(fn() { dur_step = d.to_millis() })
      }),
    )
    |> @Async.wait
  assert_eq(dur_step, 1.0)
  assert_eq(d_out.to_millis(), 0.0)

  let during_out = one
    |> @Schedule.repeat(@Schedule.Schedule::during(2))
    |> @Async.wait
  assert_true(during_out.to_millis() >= 0.0)

  let fib_out = one
    |> @Schedule.repeat(
      @Schedule.Schedule::fibonacci(1).while_output(fn(d) {
        d.to_millis() < 2.0
      }),
    )
    |> @Async.wait
  assert_true(fib_out.to_millis() >= 1.0)

  let win_out = one
    |> @Schedule.repeat(
      @Schedule.Schedule::windowed(1).while_output(fn(_) { false }),
    )
    |> @Async.wait
  assert_eq(win_out, 0)

  let bad_tz : @Effect.Effect[
    @Schedule.Duration,
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @Effect.succeed(1)
    |> @Schedule.repeat(@Schedule.Schedule::cron("* * * * *", tz="Not/A_Zone"))
  assert_true(bad_tz.run_sync_exit() is Failure(Die(_)))
}

///|
async test "Schedule: concat, concat_result, and modify_delay" {
  let c_outputs : Array[String] = []
  let c_sched : @Schedule.Schedule[
    String,
    Int32,
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @Schedule.Schedule::recurs(1)
    .as_("first")
    .concat(@Schedule.Schedule::recurs(1).as_("second"))
    .tap_output(fn(s) { @Effect.sync(fn() { c_outputs.push(s) }) })
  let _ = (
      @Effect.succeed(1) |> @Schedule.repeat(c_sched) :
      @Effect.Effect[String, @Effect.NoError, @Effect.NoEnv])
    |> @Async.wait
  assert_true(c_outputs.contains("first") && c_outputs.contains("second"))

  let res_outputs : Array[Result[String, Int32]] = []
  let cr_sched : @Schedule.Schedule[
    Result[String, Int32],
    Int32,
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @Schedule.Schedule::recurs(1)
    .concat_result(@Schedule.Schedule::recurs(1).as_("done"))
    .tap_output(fn(r) { @Effect.sync(fn() { res_outputs.push(r) }) })
  let cr_last = (
      @Effect.succeed(1) |> @Schedule.repeat(cr_sched) :
      @Effect.Effect[Result[String, Int32], @Effect.NoError, @Effect.NoEnv])
    |> @Async.wait
  assert_eq(cr_last, Ok("done"))
  assert_true(res_outputs.contains(Err(0)) && res_outputs.contains(Ok("done")))

  let seen_delays : Array[Double] = []
  let md_sched : @Schedule.Schedule[
    Int32,
    Int32,
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @Schedule.Schedule::spaced(1000)
    .while_output(fn(n) { n < 1 })
    .modify_delay(fn(d) {
      @Effect.sync(fn() {
        seen_delays.push(d.to_millis())
        @Effect.Duration::millis(0)
      })
    })
  let md_out = (
      @Effect.succeed(1) |> @Schedule.repeat(md_sched) :
      @Effect.Effect[Int32, @Effect.NoError, @Effect.NoEnv])
    |> @Async.wait
  assert_true(md_out >= 0)
  assert_true(seen_delays.length() >= 1 && seen_delays[0] == 1000.0)
}
