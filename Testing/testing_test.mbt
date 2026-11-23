///|
#derive(Eq, Debug)
struct Pair {
  x : Int32
  tag : String
}

///|
struct SockEnv {
  sock : @Effect.Provided[@Socket.Socket]
}

///|
impl @Socket.HasSocket for SockEnv with fn socket_cap(self) {
  self.sock
}

///|
struct WsCtorEnv {
  ws : @Effect.Provided[@Socket.WebSocketConstructor]
}

///|
impl @Socket.HasWebSocketConstructor for WsCtorEnv with fn web_socket_constructor_cap(
  self,
) {
  self.ws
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

  // DevTools over an in-memory mock Socket installs the delegating DevTools Tracer
  let (collector, read_spans) = @Observe.Tracer::collector()
  let sock_eff : @Effect.Effect[@Socket.Socket, @Effect.NoError, @Effect.NoEnv] = @Socket.Socket::mock_duplex(
    ["{\"_tag\":\"Pong\"}\n"],
    fn(_) { () },
  )
  let sock_layer = @Effect.Layer::effect(sock_eff).prove(fn(sock) {
    SockEnv::{ sock, }
  })
  let dt_layer = @Testing.devtools_socket_layer_async().provide(sock_layer)
  let base_traced : @Effect.Effect[String, @Effect.NoError, @Effect.NoEnv] = @Effect.succeed(
      "ok",
    )
    |> @Observe.with_span("devtools-span")
  let traced = base_traced.provide_layer(dt_layer)
    |> @Observe.with_tracer(collector)
  assert_eq(traced |> @Async.wait, "ok")
  let spans = read_spans()
  assert_eq(spans.length(), 1)
  assert_eq(spans[0].name, "devtools-span")

  // Typecheck & construct devtools_websocket_layer wired with global WebSocketConstructor
  let ws_ctor : @Effect.Layer[WsCtorEnv, @Effect.NoError, @Effect.NoEnv] = @Socket.global_websocket_constructor_layer_async().prove(fn(
      ws,
    ) {
      WsCtorEnv::{ ws, }
    },
  )
  let _ws_dt : @Effect.Layer[@Effect.NoEnv, @Effect.NoError, @Effect.NoEnv] = @Testing.devtools_websocket_layer(
    url="ws://127.0.0.1:34437",
  ).provide(ws_ctor)
}
