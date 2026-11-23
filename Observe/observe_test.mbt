///|
test "Observe: Clock, Logger filtering, Tracer spans, and Metrics" {
  // 1. Constant Clock + Logger + MinimumLogLevel
  let entries : Array[String] = []
  let logger = @Observe.Logger::make(fn(e) {
    entries.push("\{e.level.name()}:\{e.message}@\{e.timestamp_ms.to_int()}")
  })
  let log_eff : @Effect.Effect[Double, @Effect.NoError, @Effect.NoEnv] = @Effect.gen(g => {
        @Observe.log_info("filtered").bind(g)
        @Observe.log_warn("kept-warn").bind(g)
        @Observe.log_error("kept-err").bind(g)
        @Observe.current_time_millis().bind(g)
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
        @Observe.annotate_current_span("user", "ada").bind(g)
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
      reqs.increment().bind(g)
      reqs.add(4.0).bind(g)
      cpu.set(40.0).bind(g)
      cpu.modify(2.5).bind(g)
      lat.observe(12.0).bind(g)
      lat.observe(48.0).bind(g)
      codes.record("200").bind(g)
      codes.record("200").bind(g)
      codes.record("404").bind(g)
      let c = reqs.count().bind(g)
      let gv = cpu.value().bind(g)
      let hs = lat.state().bind(g)
      let ok200 = codes.occurrences("200").bind(g)
      (c, gv, hs.sum, ok200)
    })
    |> @Observe.with_fresh_metrics
  assert_eq(metrics_prog.run_sync(), (5.0, 42.5, 60.0, 2))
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
        reqs.add(7.0).bind(g)
        mem.set(2048.0).bind(g)
        dur.observe(25.0).bind(g)
        let plain = @Observe.prometheus_format().bind(g)
        let prefixed = @Observe.prometheus_format(prefix="holt").bind(g)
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

///|
struct OtlpHttpOnly {
  http : @Effect.Provided[@Http.HttpClient]
}

///|
impl @Http.HasHttpClient for OtlpHttpOnly with fn http_client_cap(self) {
  self.http
}

///|
async test "Observe: Otlp JSON telemetry exporter layer builds over MoonBit HttpClient" {
  let requests : Array[String] = []
  let http = @Http.HttpClient::make(fn(req) {
    requests.push(req.url())
    Ok(@Http.HttpClientResponse::mock(req, status=200, body="{}"))
  })
  let http_layer : @Effect.Layer[OtlpHttpOnly, @Effect.NoError, @Effect.NoEnv] = @Http.layer(
    http,
  ).prove(fn(h) { OtlpHttpOnly::{ http: h, } })
  let otlp : @Effect.Layer[@Effect.NoEnv, @Effect.NoError, @Effect.NoEnv] = @Observe.otlp_json_layer(
    base_url="https://otel.example.test",
    service_name="mbt-effect",
    service_version="0.1.0",
  ).provide(http_layer)

  let traced : @Effect.Effect[String, @Effect.NoError, @Effect.NoEnv] = @Observe.log_info(
      "booted",
    ).map(fn(_) { "ok" })
    |> @Observe.with_span("startup")
  assert_eq(traced.provide_layer(otlp) |> @Async.wait, "ok")
  assert_true(requests.length() > 0)
}
