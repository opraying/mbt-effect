///|
#derive(Eq)
suberror RetryCombErr {
  NetErr(Int32)
  FallbackErr(String)
}

///|
impl Show for RetryCombErr with output(self, logger) {
  match self {
    NetErr(n) => logger.write_string("NetErr(\{n})")
    FallbackErr(s) => logger.write_string("FallbackErr(\{s})")
  }
}

///|
test "WS-2 Schedule: retry_or_else and retry_or_else_either" {
  let mut attempts = 0
  let always_fail : @Effect.Effect[String, RetryCombErr, @Effect.NoEnv] = @Effect.defer_(
    fn() {
      attempts += 1
      @Effect.fail(NetErr(attempts))
    },
  )
  let recovered : @Effect.Effect[String, @Effect.NoError, @Effect.NoEnv] = always_fail
    |> @Schedule.retry_or_else(@Schedule.Schedule::recurs(2), fn(err, count) {
      @Effect.succeed("fallback:\{err}:count=\{count}")
    })
  assert_eq(recovered.run_sync(), "fallback:NetErr(3):count=2")
  assert_eq(attempts, 3)

  // When retries succeed before exhaustion, or_else does not run
  attempts = 0
  let recovers_on_2 : @Effect.Effect[String, RetryCombErr, @Effect.NoEnv] = @Effect.defer_(
    fn() {
      attempts += 1
      if attempts < 2 {
        @Effect.fail(NetErr(attempts))
      } else {
        @Effect.succeed("ok-\{attempts}")
      }
    },
  )
  let ok_res : @Effect.Effect[String, RetryCombErr, @Effect.NoEnv] = recovers_on_2
    |> @Schedule.retry_or_else(@Schedule.Schedule::recurs(3), fn(_e, _c) {
      @Effect.fail(FallbackErr("should-not-run"))
    })
  assert_eq(ok_res.run_sync(), "ok-2")

  // retry_or_else_either preserves distinct fallback type A2
  attempts = 0
  let either_eff : @Effect.Effect[
    Result[String, Int32],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = always_fail
    |> @Schedule.retry_or_else_either(
      @Schedule.Schedule::recurs(1),
      fn(_err, count) { @Effect.succeed(count + 100) },
    )
  assert_eq(either_eff.run_sync(), Err(101))
}

///|
test "WS-2 Schedule: tap metadata, min, max, both_pair, either_pair" {
  let attempts_seen : Array[Int32] = []
  let outputs_seen : Array[Int32] = []
  let inputs_seen : Array[String] = []
  let tapped = @Schedule.Schedule::recurs(3).tap(fn(meta) {
    @Effect.sync(fn() {
      attempts_seen.push(meta.attempt)
      outputs_seen.push(meta.output)
      inputs_seen.push(meta.input)
    })
  })
  let mut n = 0
  let eff : @Effect.Effect[String, @Effect.NoError, @Effect.NoEnv] = @Effect.sync(
    fn() {
      n += 1
      "v\{n}"
    },
  )
  let last = (eff |> @Schedule.repeat(tapped)).run_sync()
  assert_eq(last, 3)
  assert_eq(attempts_seen, [1, 2, 3])
  assert_eq(outputs_seen, [0, 1, 2])
  assert_eq(inputs_seen, ["v1", "v2", "v3"])

  // Schedule::max stops when the shortest schedule stops
  let mut max_runs = 0
  let max_eff : @Effect.Effect[Int32, @Effect.NoError, @Effect.NoEnv] = @Effect.sync(
    fn() {
      max_runs += 1
      max_runs
    },
  )
  ignore(
    (max_eff
    |> @Schedule.repeat(
      @Schedule.Schedule::max([
        @Schedule.Schedule::recurs(2),
        @Schedule.Schedule::recurs(5),
      ]),
    )).run_sync(),
  )
  assert_eq(max_runs, 3)

  // Schedule::min continues while any schedule continues
  let mut min_runs = 0
  let min_eff : @Effect.Effect[Int32, @Effect.NoError, @Effect.NoEnv] = @Effect.sync(
    fn() {
      min_runs += 1
      min_runs
    },
  )
  ignore(
    (min_eff
    |> @Schedule.repeat(
      @Schedule.Schedule::min([
        @Schedule.Schedule::recurs(1),
        @Schedule.Schedule::recurs(4),
      ]),
    )).run_sync(),
  )
  assert_eq(min_runs, 5)

  // both_pair preserves both typed outputs (Int32, String)
  let pair_log : Array[(Int32, String)] = []
  let both_sched = @Schedule.Schedule::recurs(2)
    .both_pair(@Schedule.Schedule::recurs(5).map(fn(i) { "s\{i}" }))
    .tap_output(fn(p) { @Effect.sync(fn() { pair_log.push(p) }) })
  let mut b_runs = 0
  let b_eff : @Effect.Effect[Int32, @Effect.NoError, @Effect.NoEnv] = @Effect.sync(
    fn() {
      b_runs += 1
      b_runs
    },
  )
  ignore((b_eff |> @Schedule.repeat(both_sched)).run_sync())
  assert_eq(pair_log, [(0, "s0"), (1, "s1")])

  // either_pair continues while either continues, never re-calls a finished
  // branch's step function, and terminates with the completing branch's final
  // output (no trailing (None, None)).
  let either_log : Array[(Int32?, String?)] = []
  let mut left_steps = 0
  let mut right_steps = 0
  let left_sched = @Schedule.Schedule::recurs(1).map(fn(i) {
    left_steps += 1
    i
  })
  let right_sched = @Schedule.Schedule::recurs(3).map(fn(i) {
    right_steps += 1
    "e\{i}"
  })
  let either_sched = left_sched
    .either_pair(right_sched)
    .tap_output(fn(p) { @Effect.sync(fn() { either_log.push(p) }) })
  let mut e_runs = 0
  let e_eff : @Effect.Effect[Int32, @Effect.NoError, @Effect.NoEnv] = @Effect.sync(
    fn() {
      e_runs += 1
      e_runs
    },
  )
  let either_final = (e_eff |> @Schedule.repeat(either_sched)).run_sync()
  assert_eq(e_runs, 4)
  assert_eq(either_log, [
    (Some(0), Some("e0")),
    (None, Some("e1")),
    (None, Some("e2")),
  ])
  // Final result carries right branch's done output, never (None, None)
  assert_eq(either_final, (None, Some("e3")))
  // Left branch finished at step 1 (attempt 2) and was NEVER stepped on attempts 3..4
  assert_eq(left_steps, 2)
  assert_eq(right_steps, 4)

  // Mirror direction: longer left branch, shorter right branch
  let mut l2_steps = 0
  let mut r2_steps = 0
  let mut m_runs = 0
  let m_eff : @Effect.Effect[Int32, @Effect.NoError, @Effect.NoEnv] = @Effect.sync(
    fn() {
      m_runs += 1
      m_runs
    },
  )
  let mirror_final = (m_eff
  |> @Schedule.repeat(
    @Schedule.Schedule::recurs(3)
    .map(fn(i) {
      l2_steps += 1
      i
    })
    .either_pair(
      @Schedule.Schedule::recurs(1).map(fn(i) {
        r2_steps += 1
        "r\{i}"
      }),
    ),
  )).run_sync()
  assert_eq(m_runs, 4)
  assert_eq(mirror_final, (Some(3), None))
  assert_eq(l2_steps, 4)
  assert_eq(r2_steps, 2)

  // Equal lengths: both complete on the same step
  let mut eq_runs = 0
  let eq_eff : @Effect.Effect[Int32, @Effect.NoError, @Effect.NoEnv] = @Effect.sync(
    fn() {
      eq_runs += 1
      eq_runs
    },
  )
  let eq_final = (eq_eff
  |> @Schedule.repeat(
    @Schedule.Schedule::recurs(2).either_pair(@Schedule.Schedule::recurs(2)),
  )).run_sync()
  assert_eq(eq_runs, 3)
  assert_eq(eq_final, (Some(2), Some(2)))
}
