///|
#derive(Eq, @debug.Debug)
suberror CombErr {
  Even(Int32)
  Missing(Int32)
  Boom(String)
}

///|
impl Show for CombErr with fn output(self, logger) {
  match self {
    Even(n) => logger.write_string("Even(\{n})")
    Missing(n) => logger.write_string("Missing(\{n})")
    Boom(s) => logger.write_string("Boom(\{s})")
  }
}

///|
test "WS-2 Effect: partition returns (passes, fails) matching Effect 4.1.5" {
  let seen_idx : Array[Int32] = []
  let eff : @Effect.Effect[
    (Array[Int32], Array[CombErr]),
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @Effect.partition([0, 1, 2, 3, 4], fn(n, i) {
    seen_idx.push(i)
    if n % 2 == 0 {
      @Effect.fail(Even(n))
    } else {
      @Effect.succeed(n * 10)
    }
  })
  let (passes, fails) = eff.run_sync()
  assert_eq(seen_idx, [0, 1, 2, 3, 4])
  assert_eq(passes, [10, 30])
  assert_eq(fails, [Even(0), Even(2), Even(4)])
  // Verify returned Arrays are genuine MoonBit Arrays (push works)
  passes.push(50)
  assert_eq(passes.length(), 3)
}

///|
async test "WS-2 Effect: partition with Concurrency::Bounded" {
  let eff : @Effect.Effect[
    (Array[Int32], Array[CombErr]),
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @Effect.partition(
    [1, 2, 3, 4],
    fn(n, _i) {
      @Effect.sleep(1).flat_map(fn(_) {
        if n % 2 == 0 {
          @Effect.fail(Even(n))
        } else {
          @Effect.succeed(n)
        }
      })
    },
    concurrency=@Effect.Concurrency::Bounded(2),
  )
  let (passes, fails) = eff |> @Async.wait
  assert_eq(passes, [1, 3])
  assert_eq(fails, [Even(2), Even(4)])
}

///|
test "WS-2 Effect: validate accumulates all failures into Array[E] and succeeds with Array[B]" {
  let ok_eff : @Effect.Effect[Array[Int32], Array[CombErr], @Effect.NoEnv] = @Effect.validate(
    [1, 3, 5],
    fn(n, i) { @Effect.succeed(n + i) },
  )
  match ok_eff.run_sync_exit() {
    Success(vals) => {
      assert_eq(vals, [1, 4, 7])
      vals.push(9)
      assert_eq(vals.length(), 4)
    }
    Failure(_) => assert_true(false)
  }

  let err_eff : @Effect.Effect[Array[Int32], Array[CombErr], @Effect.NoEnv] = @Effect.validate(
    [0, 1, 2, 3, 4],
    fn(n, _i) {
      if n % 2 == 0 {
        @Effect.fail(Even(n))
      } else {
        @Effect.succeed(n)
      }
    },
  )
  match err_eff.run_sync_exit() {
    Failure(Fail(errs)) => {
      assert_eq(errs, [Even(0), Even(2), Even(4)])
      errs.push(Even(6))
      assert_eq(errs.length(), 4)
    }
    _ => assert_true(false)
  }

  let disc_eff : @Effect.Effect[Unit, Array[CombErr], @Effect.NoEnv] = @Effect.validate_discard(
    [1, 2, 3, 4],
    fn(n, _i) {
      if n % 2 == 0 {
        @Effect.fail(Even(n))
      } else {
        @Effect.succeed(n)
      }
    },
  )
  assert_true(disc_eff.run_sync_exit() is Failure(Fail([Even(2), Even(4)])))
}

///|
test "WS-2 Effect: reduce, find_first, filter, filter_map, filter_map_sync" {
  // reduce: sequential with index + short-circuit on failure
  let log : Array[String] = []
  let sum_eff : @Effect.Effect[Int32, CombErr, @Effect.NoEnv] = @Effect.reduce(
    [10, 20, 30],
    0,
    fn(acc, x, i) {
      @Effect.sync(fn() {
        log.push("\{i}:\{x}")
        acc + x
      })
    },
  )
  assert_eq(sum_eff.run_sync(), 60)
  assert_eq(log, ["0:10", "1:20", "2:30"])

  // find_first: short-circuits on first match
  let checked : Array[Int32] = []
  let found : @Effect.Effect[Int32?, CombErr, @Effect.NoEnv] = @Effect.find_first(
    [1, 2, 3, 4, 5],
    fn(n, _i) {
      @Effect.sync(fn() {
        checked.push(n)
        n > 2
      })
    },
  )
  assert_eq(found.run_sync(), Some(3))
  assert_eq(checked, [1, 2, 3])

  let none_found : @Effect.Effect[Int32?, CombErr, @Effect.NoEnv] = @Effect.find_first(
    [1, 2],
    fn(n, _i) { @Effect.succeed(n > 10) },
  )
  assert_eq(none_found.run_sync(), None)

  // filter: effectful predicate with index
  let filtered : @Effect.Effect[Array[Int32], CombErr, @Effect.NoEnv] = @Effect.filter(
    [10, 15, 20, 25],
    fn(n, i) { @Effect.succeed(n >= 15 && i != 2) },
  )
  assert_eq(filtered.run_sync(), [15, 25])

  // filter_map: effectful Option transformation
  let fmapped : @Effect.Effect[Array[String], CombErr, @Effect.NoEnv] = @Effect.filter_map(
    [1, 2, 3, 4],
    fn(n) {
      if n % 2 == 0 {
        @Effect.succeed(Some("v\{n}"))
      } else {
        @Effect.succeed(None)
      }
    },
  )
  assert_eq(fmapped.run_sync(), ["v2", "v4"])

  // filter_map_sync: pure Option transformation
  let fmapped_sync : @Effect.Effect[
    Array[Int32],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @Effect.filter_map_sync([1, 2, 3, 4], fn(n) {
    if n % 2 == 1 {
      Some(n * 10)
    } else {
      None
    }
  })
  assert_eq(fmapped_sync.run_sync(), [10, 30])
}

///|
async test "WS-2 Effect: first_success_of and race_all_first" {
  let first_ok : @Effect.Effect[String, CombErr, @Effect.NoEnv] = @Effect.first_success_of([
      @Effect.fail(Missing(1)),
      @Effect.fail(Missing(2)),
      @Effect.succeed("winner"),
      @Effect.succeed("never-reached"),
    ],
  )
  assert_eq(first_ok |> @Async.wait, "winner")

  let all_fail : @Effect.Effect[String, CombErr, @Effect.NoEnv] = @Effect.first_success_of([
      @Effect.fail(Missing(1)),
      @Effect.fail(Missing(2)),
    ],
  )
  let all_fail_exit : @Effect.Effect[
    @Effect.Exit[String, CombErr],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = all_fail.exit()
  assert_true((all_fail_exit |> @Async.wait) is Failure(Fail(Missing(2))))

  // race_all_first settles on the first completed fiber EVEN if it fails
  let fast_fail : @Effect.Effect[String, CombErr, @Effect.NoEnv] = @Effect.race_all_first([
      @Effect.sleep(80).map(fn(_) { "slow-ok" }),
      @Effect.fail(Boom("fast-err")),
    ],
  )
  let fast_fail_exit : @Effect.Effect[
    @Effect.Exit[String, CombErr],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = fast_fail.exit()
  assert_true(
    (fast_fail_exit |> @Async.wait) is Failure(Fail(Boom("fast-err"))),
  )

  let fast_ok : @Effect.Effect[String, CombErr, @Effect.NoEnv] = @Effect.race_all_first([
      @Effect.sleep(80).flat_map(fn(_) { @Effect.fail(Boom("slow-err")) }),
      @Effect.succeed("fast-ok"),
    ],
  )
  assert_eq(fast_ok |> @Async.wait, "fast-ok")
}

///|
async test "WS-2 Effect: uninterruptible_mask and interruptible_mask with rank-2 Restore" {
  let events : Array[String] = []
  let prog : @Effect.Effect[Unit, @Effect.NoError, @Effect.NoEnv] = @Effect.gen(g => {
      let masked : @Effect.Effect[Unit, @Effect.NoError, @Effect.NoEnv] = @Effect.uninterruptible_mask(fn(
          restore,
        ) {
          @Effect.sync(fn() { events.push("masked-start") })
          .flat_map(fn(_) { @Effect.sleep(15) })
          .flat_map(fn(_) {
            events.push("masked-end")
            // Restore allows interruption on the slow inner step
            restore.apply(@Effect.sleep(5000))
          })
          .flat_map(fn(_) {
            @Effect.sync(fn() { events.push("after-restore") })
          })
        },
      )
      let fiber = masked.fork().bind(g)
      while events.length() == 0 {
        @Effect.sleep(2).bind(g)
      }
      fiber.interrupt().bind(g)
    },
  )
  prog |> @Async.wait
  assert_eq(events, ["masked-start", "masked-end"])

  // interruptible_mask inside uninterruptible restores uninterruptible via Restore::apply
  let log2 : Array[String] = []
  let prog2 : @Effect.Effect[Int32, @Effect.NoError, @Effect.NoEnv] = @Effect.interruptible_mask(fn(
      restore,
    ) {
      let a : @Effect.Effect[Int32, @Effect.NoError, @Effect.NoEnv] = restore.apply(
        @Effect.succeed(20),
      )
      let b : @Effect.Effect[String, @Effect.NoError, @Effect.NoEnv] = restore.apply(
        @Effect.succeed("ok"),
      )
      a.flat_map(fn(n) {
        b.map(fn(s) {
          log2.push(s)
          n + 22
        })
      })
    },
  ).uninterruptible()
  assert_eq(prog2 |> @Async.wait, 42)
  assert_eq(log2, ["ok"])
}
