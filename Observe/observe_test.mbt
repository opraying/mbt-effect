///|
test "Observe: Clock, Logger filtering, Tracer spans, and Metrics" {
  // 1. Constant Clock + Logger + MinimumLogLevel
  let entries : Array[String] = []
  let logger = @Observe.Logger::make(fn(e) {
    entries.push("\{e.level.name()}:\{e.message}@\{e.timestamp_ms.to_int()}")
  })
  let log_eff : @Effect.Effect[Double, @Effect.NoError, @Effect.NoEnv] = @Effect.gen(g => {
        g.bind(@Observe.log_info("filtered"))
        g.bind(@Observe.log_warn("kept-warn"))
        g.bind(@Observe.log_error("kept-err"))
        g.bind(@Observe.current_time_millis())
      },
    )
    |> @Observe.with_minimum_log_level(@Observe.Warn)
    |> @Observe.with_clock(@Observe.Clock::constant(1700.0))
  let log_prog = log_eff.provide_layer(@Observe.Logger::layer([logger]))
  assert_eq(log_prog.run_sync(), 1700.0)
  assert_eq(entries, ["Warn:kept-warn@1700", "Error:kept-err@1700"])

  // 2. Tracer collector & Span attributes
  let (tracer, read_spans) = @Observe.Tracer::collector()
  let traced : @Effect.Effect[String, @Effect.NoError, @Effect.NoEnv] = @Effect.gen(g => {
        g.bind(@Observe.annotate_current_span("user", "ada"))
        "done"
      },
    )
    |> @Observe.with_span("fetch-profile", kind=@Observe.Client, attributes={
      "http.method": "GET",
    })
    |> @Observe.with_tracer(tracer)
  assert_eq(traced.run_sync(), "done")
  let spans = read_spans()
  assert_eq(spans.length(), 1)
  assert_eq(spans[0].name, "fetch-profile")
  assert_eq(spans[0].kind, @Observe.Client)
  assert_eq(spans[0].attributes.get("http.method"), Some("GET"))
  assert_eq(spans[0].attributes.get("user"), Some("ada"))

  // 4. Metrics in an isolated registry
  let reqs = @Observe.Counter::make("requests", incremental=true)
  let cpu = @Observe.Gauge::make("cpu")
  let lat = @Observe.Histogram::make("latency", [10.0, 50.0, 100.0])
  let codes = @Observe.Frequency::make("status")
  let metrics_prog : @Effect.Effect[
    (Double, Double, Double, Int32),
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @Effect.gen(g => {
      g.bind(reqs.increment())
      g.bind(reqs.add(4.0))
      g.bind(cpu.set(40.0))
      g.bind(cpu.modify(2.5))
      g.bind(lat.observe(12.0))
      g.bind(lat.observe(48.0))
      g.bind(codes.record("200"))
      g.bind(codes.record("200"))
      g.bind(codes.record("404"))
      let c = g.bind(reqs.count())
      let gv = g.bind(cpu.value())
      let hs = g.bind(lat.state())
      let ok200 = g.bind(codes.occurrences("200"))
      (c, gv, hs.sum, ok200)
    })
    |> @Observe.with_fresh_metrics
  assert_eq(metrics_prog.run_sync(), (5.0, 42.5, 60.0, 2))
}

///|
async test "Observe: TestClock advances 60s sleep deterministically without waiting" {
  let sleep_eff : @Effect.Effect[Bool, @Effect.NoError, @Effect.NoEnv] = @Effect.gen(g => {
      let fiber = g.bind(@Effect.sleep("60 seconds").map(fn(_) { true }).fork())
      g.bind(@Observe.test_clock_adjust(@Effect.seconds(30)))
      g.bind(@Observe.test_clock_adjust("30 seconds"))
      g.bind(fiber.join())
    },
  )
  let done = sleep_eff.provide_layer(@Observe.test_clock_layer()) |> @Async.wait
  assert_eq(done, true)
}

///|
test "Observe: Eq and Debug derives on LogEntry, SpanSnapshot, and HistogramState" {
  let e1 : @Observe.LogEntry = {
    level: @Observe.Info,
    message: "boot",
    timestamp_ms: 100.0,
  }
  let e2 : @Observe.LogEntry = {
    level: @Observe.Info,
    message: "boot",
    timestamp_ms: 100.0,
  }
  @debug.assert_eq(e1, e2)

  let s1 : @Observe.SpanSnapshot = {
    name: "rpc",
    span_id: "span-1",
    trace_id: "trace-1",
    kind: @Observe.Server,
    sampled: true,
    attributes: { "k": "v" },
  }
  let s2 : @Observe.SpanSnapshot = {
    name: "rpc",
    span_id: "span-1",
    trace_id: "trace-1",
    kind: @Observe.Server,
    sampled: true,
    attributes: { "k": "v" },
  }
  @debug.assert_eq(s1, s2)

  let h1 : @Observe.HistogramState = {
    count: 2.0,
    min: 1.0,
    max: 5.0,
    sum: 6.0,
  }
  let h2 : @Observe.HistogramState = {
    count: 2.0,
    min: 1.0,
    max: 5.0,
    sum: 6.0,
  }
  @debug.assert_eq(h1, h2)
}

///|
test "Observe: PrometheusMetrics exposition format for Counter, Gauge, and Histogram" {
  let reqs = @Observe.Counter::make(
    "http_requests_total",
    description="Total HTTP requests",
    incremental=true,
  )
  let mem = @Observe.Gauge::make("heap_bytes", description="Heap bytes")
  let dur = @Observe.Histogram::make(
    "latency_ms",
    [10.0, 50.0, 100.0],
    description="Request latency",
  )
  let prog : @Effect.Effect[(String, String), @Effect.NoError, @Effect.NoEnv] = @Effect.gen(g => {
        g.bind(reqs.add(7.0))
        g.bind(mem.set(2048.0))
        g.bind(dur.observe(25.0))
        let plain = g.bind(@Observe.prometheus_format())
        let prefixed = g.bind(@Observe.prometheus_format(prefix="holt"))
        (plain, prefixed)
      },
    )
    |> @Observe.with_fresh_metrics
  let (plain, prefixed) = prog.run_sync()
  assert_true(plain.contains("# TYPE http_requests_total counter"))
  assert_true(plain.contains("http_requests_total 7"))
  assert_true(plain.contains("# TYPE heap_bytes gauge"))
  assert_true(plain.contains("heap_bytes 2048"))
  assert_true(plain.contains("# TYPE latency_ms histogram"))
  assert_true(plain.contains("latency_ms_bucket{le=\"50\"} 1"))
  assert_true(plain.contains("latency_ms_sum 25"))
  assert_true(plain.contains("latency_ms_count 1"))
  assert_true(prefixed.contains("holt_http_requests_total 7"))
}
