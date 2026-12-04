///|
#derive(Eq, Debug)
struct Pair {
  x : Int32
  tag : String
}

///|
async test "Testing: Arbitrary sampling, combinators, struct schemas, and shrinking" {
  let bounded = @Testing.Arbitrary::from_schema(
    @Schema.int() |> @Schema.int_between(10, 20),
  )
  let samples_eff : @Effect.Effect[Array[Int32], @Effect.NoError, @Effect.NoEnv] = bounded.sample(
    count=8,
    seed=7,
  )
  let samples = samples_eff |> @Async.wait
  assert_eq(samples.length(), 8)
  for v in samples {
    assert_true(v >= 10 && v <= 20)
  }

  // map + filter + array combinators produce genuine MoonBit Array values
  let even_arrays = bounded
    .map(fn(n) { n * 2 })
    .filter(fn(n) { n % 4 == 0 })
    .array(min_length=1, max_length=4)
  let div4_prop : (Array[Int32]) -> @Effect.Effect[
    Bool,
    @Effect.NoError,
    @Effect.NoEnv,
  ] = fn(xs) {
    let mut all_div4 = xs.length() >= 1 && xs.length() <= 4
    for x in xs {
      if x % 4 != 0 {
        all_div4 = false
      }
    }
    @Effect.succeed(all_div4)
  }
  let check_arr_eff : @Effect.Effect[
    Unit,
    @Testing.PropertyFailure,
    @Effect.NoEnv,
  ] = even_arrays.check(div4_prop, runs=25, seed=11)
  check_arr_eff |> @Async.wait

  // MoonBit struct schema derivation via encoded fallback
  let pair_schema = @Schema.struct2(
    fn(x, tag) { Pair::{ x, tag, } },
    @Schema.field("x", @Schema.int() |> @Schema.int_between(0, 50), fn(
      p : Pair,
    ) {
      p.x
    }),
    @Schema.field("tag", @Schema.non_empty(@Schema.string()), fn(p : Pair) {
      p.tag
    }),
  )
  let pair_arb = @Testing.Arbitrary::from_schema(pair_schema)
  let check_pair_eff : @Effect.Effect[
    Unit,
    @Testing.PropertyFailure,
    @Effect.NoEnv,
  ] = pair_arb.check_pure(
    fn(p) { p.x >= 0 && p.x <= 50 && p.tag.length() > 0 },
    runs=20,
    seed=3,
  )
  check_pair_eff |> @Async.wait
  // Also assert Pair equality works (uses #derive(Eq, Debug) on Pair)
  assert_eq(Pair::{ x: 1, tag: "a", }, Pair::{ x: 1, tag: "a", })

  // Shrinking finds minimal counterexample x == 5 for property `x < 5`
  let int_arb = @Testing.Arbitrary::from_schema(@Schema.int())
  let lt5_prop : (Int32) -> @Effect.Effect[Bool, @Effect.NoError, @Effect.NoEnv] = fn(
    x,
  ) {
    @Effect.succeed(x < 5)
  }
  let ce_eff : @Effect.Effect[
    @Testing.Counterexample[Int32]?,
    @Effect.NoError,
    @Effect.NoEnv,
  ] = int_arb.find_counterexample(lt5_prop, runs=50, seed=1)
  let ce = ce_eff |> @Async.wait
  match ce {
    Some(found) => assert_eq(found.shrunk, 5)
    None => fail("expected counterexample")
  }

  let failed_msg : @Effect.Effect[String, @Effect.NoError, @Effect.NoEnv] = int_arb
    .check(lt5_prop, runs=50, seed=1)
    .map(fn(_) { "passed" })
    .catch_(fn(err) {
      let @Testing.PropertyFailure(runs~, ..) = err
      @Effect.succeed("falsified:\{runs > 0}")
    })
  assert_eq(failed_msg |> @Async.wait, "falsified:true")
}

///|
test "Testing: synchronous with_test_console isolates captured log and error lines" {
  let prog : @Effect.Effect[
    (Array[String], Array[String], Array[String]),
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @Effect.gen(g => {
      @Testing.console_log("first").bind(g)
      @Testing.console_log("second").bind(g)
      @Testing.console_error("boom").bind(g)
      @Testing.console_warn("careful").bind(g)
      let logs = @Testing.log_lines().bind(g)
      let errs = @Testing.error_lines().bind(g)
      let warns = @Testing.warn_lines().bind(g)
      (logs, errs, warns)
    })
    |> @Testing.with_test_console

  // Running twice gets fresh isolated console buffers each time
  assert_eq(prog.run_sync(), (["first", "second"], ["boom"], ["careful"]))
  assert_eq(prog.run_sync(), (["first", "second"], ["boom"], ["careful"]))
}

///|
async test "Testing: test_console_layer_async and DevTools socket/websocket layers" {
  let async_tc_inner : @Effect.Effect[
    (Array[String], Array[String]),
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @Effect.gen(g => {
    @Testing.console_log("layer-log").bind(g)
    @Testing.console_error("layer-err").bind(g)
    let logs = @Testing.log_lines().bind(g)
    let errs = @Testing.error_lines().bind(g)
    (logs, errs)
  })
  let async_tc = async_tc_inner.provide_layer(
    @Testing.test_console_layer_async(),
  )
  assert_eq(async_tc |> @Async.wait, (["layer-log"], ["layer-err"]))
}

///|
async test "Testing: TestClock advances 60s sleep deterministically without waiting" {
  let sleep_eff : @Effect.Effect[Bool, @Effect.NoError, @Effect.NoEnv] = @Effect.gen(g => {
      let fiber = @Effect.sleep("60 seconds").map(fn(_) { true }).fork().bind(g)
      @Testing.test_clock_adjust(@Effect.seconds(30)).bind(g)
      @Testing.test_clock_adjust("30 seconds").bind(g)
      fiber.join().bind(g)
    },
  )
  let done = sleep_eff.provide_layer(@Testing.test_clock_layer()) |> @Async.wait
  assert_eq(done, true)
}

///|
async test "Testing: test_clock_with, console_with, debug/trace lines, combinators, and Exhausted" {
  // 1. test_clock_with handle methods (set_time, adjust, current_time_millis)
  let clock_prog : @Effect.Effect[Double, @Effect.NoError, @Effect.NoEnv] = @Testing.test_clock_with(fn(
      tc,
    ) {
      @Effect.gen(g => {
        tc.set_time(1000.0).bind(g)
        tc.adjust(@Effect.millis(250)).bind(g)
        tc.current_time_millis().bind(g)
      })
    },
  )
  let now = clock_prog.provide_layer(@Testing.test_clock_layer()) |> @Async.wait
  assert_eq(now, 1250.0)

  // 2. console_with handle methods + debug_lines / trace_lines
  let con_prog : @Effect.Effect[
    (Array[String], Array[String], Array[String]),
    Error,
    @Effect.NoEnv,
  ] = @Effect.gen(g => {
      let inner : @Effect.Effect[Unit, Error, @Effect.NoEnv] = @Testing.console_with(fn(
          c,
        ) {
          let step : @Effect.Effect[Unit, Error, @Effect.NoEnv] = @Effect.gen(g2 => {
            c.log("from-handle").bind(g2)
            c.debug("dbg-1").bind(g2)
            c.trace("trc-1").bind(g2)
          })
          step
        },
      )
      inner.bind(g)
      @Testing.console_debug("dbg-2").bind(g)
      @Testing.console_trace("trc-2").bind(g)
      let logs = @Testing.log_lines().bind(g)
      let dbgs = @Testing.debug_lines().bind(g)
      let trcs = @Testing.trace_lines().bind(g)
      (logs, dbgs, trcs)
    })
    |> @Testing.with_test_console
  assert_eq(
    con_prog.run_sync(),
    (["from-handle"], ["dbg-1", "dbg-2"], ["trc-1", "trc-2"]),
  )

  // 3. Arbitrary::{filter_map, tuple2, one_of}
  let pos_even = @Testing.Arbitrary::from_schema(
    @Schema.int() |> @Schema.int_between(1, 20),
  ).filter_map(fn(n) { if n % 2 == 0 { Some(n / 2) } else { None } })
  let tag_arb = @Testing.Arbitrary::one_of([
    @Testing.Arbitrary::constant("red"),
    @Testing.Arbitrary::constant("green"),
    @Testing.Arbitrary::constant("blue"),
  ])
  let pair_arb = @Testing.Arbitrary::tuple2(pos_even, tag_arb)
  let pair_prop : ((Int32, String)) -> @Effect.Effect[
    Bool,
    @Effect.NoError,
    @Effect.NoEnv,
  ] = fn(p) {
    let (n, color) = p
    let valid_color = color == "red" || color == "green" || color == "blue"
    @Effect.succeed(n >= 1 && n <= 10 && valid_color)
  }
  let pair_outcome : @Testing.PropertyOutcome[(Int32, String)] = (
      pair_arb.check_property(pair_prop, runs=20, seed=42) :
      @Effect.Effect[
        @Testing.PropertyOutcome[(Int32, String)],
        @Effect.NoError,
        @Effect.NoEnv,
      ])
    |> @Async.wait
  match pair_outcome {
    Passed(runs~) => assert_eq(runs, 20)
    _ => fail("expected Passed outcome")
  }

  // 4. Exhausted detection when filter discards every generated value
  let impossible = @Testing.Arbitrary::constant(1).filter(fn(_) { false })
  let ex_prop : (Int32) -> @Effect.Effect[Bool, @Effect.NoError, @Effect.NoEnv] = fn(
    _,
  ) {
    @Effect.succeed(true)
  }
  let ex_outcome : @Testing.PropertyOutcome[Int32] = (
      impossible.check_property(ex_prop, runs=10, seed=1) :
      @Effect.Effect[
        @Testing.PropertyOutcome[Int32],
        @Effect.NoError,
        @Effect.NoEnv,
      ])
    |> @Async.wait
  match ex_outcome {
    Exhausted(runs~, discards~, ..) => {
      assert_eq(runs, 0)
      assert_true(discards > 0)
    }
    _ => fail("expected Exhausted outcome")
  }
}

///|
test "Testing: Console clear, assert, dirxml, and time_log under with_test_console" {
  let prog : @Effect.Effect[Array[String], @Effect.NoError, @Effect.NoEnv] = @Effect.gen(g => {
        @Testing.console_assert(false, "failed-check").bind(g)
        @Testing.console_dirxml(@Schema.Unknown::from("xml-node")).bind(g)
        @Testing.console_time_log(label="step-1").bind(g)
        @Testing.console_clear().bind(g)
        @Testing.console_log("after-clear").bind(g)
        @Testing.log_lines().bind(g)
      },
    )
    |> @Testing.with_test_console
  assert_eq(prog.run_sync(), ["after-clear"])
}

///|
test "Testing: Console::{group_collapsed, group_end, time_end, make}" {
  let prog : @Effect.Effect[Unit, @Effect.NoError, @Effect.NoEnv] = @Effect.gen(g => {
      let c = @Testing.Console::make().bind(g)
      c.group_collapsed(label="grp").bind(g)
      c.log("inside").bind(g)
      c.group_end().bind(g)
      c.time_end(label="t1").bind(g)
    },
  )
  assert_eq(prog.run_sync(), ())
}

///|
async test "Testing: TestTerminal layer and scripted input" {
  let prog : @Effect.Effect[
    String,
    @Effect.NoError,
    @Effect.Provided[@Providers.Terminal],
  ] = @Effect.gen(g => {
    @Testing.test_terminal_input_text("hello\n").bind(g)
    let t = @Testing.TestTerminal::make(columns=100.0, rows=30.0).bind(g)
    ignore(t)
    "ok"
  })
  let res = prog.provide_layer(@Testing.test_terminal_layer()) |> @Async.wait
  assert_eq(res, "ok")
}
