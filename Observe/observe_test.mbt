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
  let otlp : @Effect.Layer[
    @Effect.Provided[@Observe.Flusher],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @Observe.otlp_json_layer(
    base_url="https://otel.example.test",
    service_name="mbt-effect",
    service_version="0.1.0",
  ).provide(http_layer)

  let traced : @Effect.Effect[
    String,
    @Effect.NoError,
    @Effect.Provided[@Observe.Flusher],
  ] = @Effect.gen(g => {
      @Observe.log_info("booted").bind(g)
      let flusher = @Observe.flusher().bind(g)
      flusher.flush().bind(g)
      "ok"
    })
    |> @Observe.with_span("startup")
  assert_eq(traced.provide_layer(otlp) |> @Async.wait, "ok")
  assert_true(requests.length() > 0)
}

///|
test "Observe: native_tracer, metric with_attributes, and Summary" {
  // 1. native_tracer runs spans cleanly
  let nt = @Observe.native_tracer()
  let nt_prog : @Effect.Effect[String, @Effect.NoError, @Effect.NoEnv] = @Effect.gen(g => {
        @Observe.annotate_current_span("k", "v").bind(g)
        "native-ok"
      },
    )
    |> @Observe.with_span("native-root")
    |> @Observe.with_tracer(nt)
  assert_eq(nt_prog.run_sync(), "native-ok")

  // 2. Counter/Gauge/Histogram/Frequency with_attributes isolate distinct series
  let base_c = @Observe.Counter::make("attr_reqs", incremental=true)
  let c_prod = base_c.with_attributes({ "env": "prod" })
  let c_dev = base_c.with_attributes({ "env": "dev" })

  let base_g = @Observe.Gauge::make("attr_mem")
  let g_a = base_g.with_attributes({ "node": "a" })
  let g_b = base_g.with_attributes({ "node": "b" })

  let base_h = @Observe.Histogram::make("attr_lat", [10.0, 50.0])
  let h_get = base_h.with_attributes({ "method": "GET" })

  let base_f = @Observe.Frequency::make("attr_codes")
  let f_api = base_f.with_attributes({ "svc": "api" })

  let sum = @Observe.metric_summary(
    "req_summary",
    max_age="1 minute",
    max_size=100,
    quantiles=[0.5, 0.9],
    description="Request latency quantiles",
  )

  let prog : @Effect.Effect[
    (Double, Double, Double, Double, Double, Int32, @Observe.SummaryState),
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @Effect.gen(g => {
      c_prod.add(3.0).bind(g)
      c_dev.add(7.0).bind(g)
      g_a.set(10.0).bind(g)
      g_b.set(20.0).bind(g)
      h_get.observe(15.0).bind(g)
      f_api.record("ok").bind(g)
      f_api.record("ok").bind(g)
      sum.observe(10.0).bind(g)
      sum.observe(20.0).bind(g)
      sum.observe(30.0).bind(g)
      (
        c_prod.count().bind(g),
        c_dev.count().bind(g),
        g_a.value().bind(g),
        g_b.value().bind(g),
        h_get.state().bind(g).sum,
        f_api.occurrences("ok").bind(g),
        sum.state().bind(g),
      )
    })
    |> @Observe.with_fresh_metrics
  let (cp, cd, ga, gb, hs, fo, ss) = prog.run_sync()
  assert_eq((cp, cd, ga, gb, hs, fo), (3.0, 7.0, 10.0, 20.0, 15.0, 2))
  assert_eq(ss.count, 3.0)
  assert_eq(ss.min, 10.0)
  assert_eq(ss.max, 30.0)
  assert_eq(ss.sum, 60.0)
  assert_eq(ss.quantiles.length(), 2)
  assert_eq(ss.quantiles[0].0, 0.5)
  assert_eq(ss.quantiles[0].1, Some(20.0))

  // Verify RouterLayer builders construct cleanly
  let _prom_router : @Http.RouterLayer[@Effect.NoError, @Effect.NoEnv] = @Observe.prometheus_metrics_router_layer(
    path="/metrics",
    prefix="app",
  )
  let _proxy_router : @Http.RouterLayer[@Effect.NoError, OtlpHttpOnly] = @Observe.otlp_proxy_router_layer(
    base_url="https://otel.example.test",
    prefix="/otlp",
  )
}

///|
async test "Observe: Logger::batched flushes buffered messages on scope close" {
  let batches : Array[Array[String]] = []
  let base = @Observe.Logger::make_formatted(fn(e) {
    "\{e.level.name()}:\{e.message}"
  })
  let prog : @Effect.Effect[Unit, @Effect.NoError, @Effect.ScopeOnly] = @Effect.gen(g => {
      let batched = base
        .batched(window="10 seconds", flush=fn(msgs) {
          @Effect.sync(fn() { batches.push(msgs) })
        })
        .bind(g)
      let inner : @Effect.Effect[Unit, @Effect.NoError, @Effect.NoEnv] = @Effect.gen(g2 => {
          @Observe.log_info("alpha").bind(g2)
          @Observe.log_warn("beta").bind(g2)
        },
      )
      inner.provide_layer(@Observe.Logger::layer([batched])).bind(g)
    },
  )
  @Effect.scoped(prog) |> @Async.wait
  assert_eq(batches, [["Info:alpha", "Warn:beta"]])
}

///|
extern "js" fn ffi_test_is_upstream_native_tracer(t : @Observe.Tracer) -> Bool =
  #| (t) => {
  #|   const req = typeof require === "function"
  #|     ? require
  #|     : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   return t === req("effect/Tracer").nativeTracer;
  #| }

///|
test "Observe: native_tracer matches upstream singleton and with_fresh_metrics isolates repeated runs" {
  let nt = @Observe.native_tracer()
  assert_true(ffi_test_is_upstream_native_tracer(nt))

  let c = @Observe.Counter::make("fresh_isolated_counter", incremental=true)
  let prog : @Effect.Effect[Double, @Effect.NoError, @Effect.NoEnv] = @Effect.gen(g => {
        c.increment().bind(g)
        c.count().bind(g)
      },
    )
    |> @Observe.with_fresh_metrics
  assert_eq(prog.run_sync(), 1.0)
  assert_eq(prog.run_sync(), 1.0)
}

///|
test "Observe: Clock::current_time_millis_unsafe, Clock::sleep, metric_dump, and metric_snapshot_json" {
  let clk = @Observe.Clock::constant(1234.0)
  assert_eq(clk.current_time_millis_unsafe(), 1234.0)

  let c = @Observe.Counter::make("obs_step3_ctr", incremental=true)
  let prog : @Effect.Effect[(String, Int32), @Effect.NoError, @Effect.NoEnv] = @Effect.gen(g => {
        clk.sleep(@Effect.Duration::millis(50)).bind(g)
        c.increment().bind(g)
        let dumped = @Observe.metric_dump().bind(g)
        let snap = @Observe.metric_snapshot_json().bind(g)
        (dumped, snap.length())
      },
    )
    |> @Observe.with_fresh_metrics
  let (dumped, snap_len) = prog.run_sync()
  assert_true(dumped.contains("obs_step3_ctr"))
  assert_true(snap_len >= 1)
}

///|
extern "js" fn ffi_test_tracer_with_context(
  on_eval : () -> Unit,
) -> @Observe.Tracer =
  #| (onEval) => ({
  #|   span(opts) {
  #|     const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|     return new (req("effect/Tracer").NativeSpan)(opts);
  #|   },
  #|   context(prim, fiber) {
  #|     onEval();
  #|     return prim["~effect/Effect/evaluate"](fiber);
  #|   },
  #| })

///|
test "Observe: Clock nanos, LogLevel::values, Logger presets, Metric interface, Tracer span/context/keys, OtlpProxy::layerFromConfig" {
  // 1. Clock nanosecond APIs (live + constant clock)
  let clk = @Observe.Clock::constant(1234.0)
  assert_eq(clk.current_time_nanos_unsafe(), 1_234_000_000L)
  assert_eq(clk.monotonic_time_nanos_unsafe(), 1_234_000_000L)
  let nanos_eff : @Effect.Effect[Int64, @Effect.NoError, @Effect.NoEnv] = @Observe.current_time_nanos()
    |> @Observe.with_clock(clk)
  assert_eq(nanos_eff.run_sync(), 1_234_000_000L)
  assert_true(
    (
      @Observe.current_time_nanos() :
      @Effect.Effect[Int64, @Effect.NoError, @Effect.NoEnv]).run_sync() >
    0L,
  )

  // 2. LogLevel.values
  let lvls = @Observe.log_level_values()
  assert_eq(lvls.length(), 8)
  assert_eq(lvls[0], @Effect.LogLevel::All)
  assert_eq(lvls[7], @Effect.LogLevel::None_)

  // 3. Logger constants & formatters
  assert_true(@Observe.logger_is_logger(@Observe.Logger::default_logger()))
  assert_true(@Observe.logger_is_logger(@Observe.Logger::console_json()))
  assert_true(@Observe.logger_is_logger(@Observe.Logger::console_log_fmt()))
  assert_true(@Observe.logger_is_logger(@Observe.Logger::console_structured()))
  assert_true(@Observe.logger_is_logger(@Observe.Logger::tracer_logger()))
  assert_true(@Observe.logger_is_logger(@Observe.Logger::format_structured()))
  let formatted_lines : Array[String] = []
  let simple_cap = @Observe.Logger::format_simple().map(fn(s : String) -> Unit {
    formatted_lines.push(s)
  })
  let logfmt_cap = @Observe.Logger::format_log_fmt().map(fn(
    s : String,
  ) -> Unit {
    formatted_lines.push(s)
  })
  let json_cap = @Observe.Logger::format_json().map(fn(s : String) -> Unit {
    formatted_lines.push(s)
  })
  let log_eff : @Effect.Effect[Unit, @Effect.NoError, @Effect.NoEnv] = @Observe.log_info(
    "obs-msg",
  )
  log_eff
  .provide_layer(@Observe.Logger::layer([simple_cap, logfmt_cap, json_cap]))
  .run_sync()
  assert_eq(formatted_lines.length(), 3)
  assert_true(formatted_lines[0].contains("obs-msg"))
  assert_true(formatted_lines[1].contains("obs-msg"))
  assert_true(formatted_lines[2].contains("\"obs-msg\""))

  // 4. Metric keys, FiberRuntimeMetricsImpl, and Metric interface members
  assert_eq(
    @Observe.current_metric_attributes_key(),
    "effect/Metric/CurrentMetricAttributes",
  )
  assert_eq(
    @Observe.fiber_runtime_metrics_key(),
    "effect/Metric/FiberRuntimeMetrics",
  )
  let frm = @Observe.fiber_runtime_metrics_impl()
  let frm_check : @Effect.Effect[Bool, @Effect.NoError, @Effect.NoEnv] = @Observe.fiber_runtime_metrics_override()
    .provide_upstream_reference(frm)
    .map(fn(o) { o is Some(_) })
  assert_eq(frm_check.run_sync(), true)

  let ctr = @Observe.Counter::make("parity_ctr", description="counter desc").with_attributes({
      "env": "test",
    },
  )
  let m = ctr.as_metric()
  m.input(1.0)
  assert_eq(m.id(), "parity_ctr")
  assert_eq(m.type_(), "Counter")
  assert_eq(m.description(), Some("counter desc"))
  assert_true(m.attributes() is None)
  let metric_prog : @Effect.Effect[Json, @Effect.NoError, @Effect.NoEnv] = @Effect.gen(g => {
        let ctx = @Effect.context().bind(g)
        m.update_unsafe(3.0, ctx)
        m.modify_unsafe(4.0, ctx)
        m.value_unsafe(ctx)
      },
    )
    |> @Observe.with_fresh_metrics
  let val_json = metric_prog.run_sync()
  guard val_json is Object(obj) else { fail("expected metric state object") }
  assert_eq(obj.get("count"), Some(Json::number(7.0)))

  // 5. Tracer keys, NativeSpan, Tracer::span, Tracer::context
  assert_eq(@Observe.parent_span_key(), "effect/Tracer/ParentSpan")
  assert_eq(@Observe.tracer_key(), "effect/Tracer")
  let ext = @Observe.tracer_external_span(span_id="ext-1", trace_id="tr-1")
  let nspan = @Observe.native_span(
    "native-op",
    parent=ext.as_any_span(),
    start_time=1000L,
    kind=@Observe.Server,
  )
  assert_eq(nspan.name(), "native-op")
  nspan.attribute("k", "v")
  assert_eq(nspan.is_ended(), false)
  let ok_exit : @Effect.Exit[String, @Effect.NoError] = @Effect.Exit::succeed(
    "ok",
  )
  nspan.end(2000L, ok_exit)
  assert_eq(nspan.is_ended(), true)

  let nt = @Observe.native_tracer()
  assert_true(nt.context() is None)
  let tspan = nt.span("direct-span", root=true, kind=@Observe.Client)
  assert_eq(tspan.name(), "direct-span")
  assert_eq(tspan.sampled(), true)

  let mut eval_calls = 0
  let mut body_ran = false
  let ctx_tracer = ffi_test_tracer_with_context(fn() { eval_calls += 1 })
  guard ctx_tracer.context() is Some(run_ctx) else {
    fail("expected Tracer::context to be Some")
  }
  run_ctx(fn() { body_ran = true })
  assert_eq(eval_calls, 1)
  assert_eq(body_ran, true)

  // 6. OtlpProxy.layerFromConfig builder
  let _proxy_cfg : @Http.RouterLayer[@Effect.NoError, OtlpHttpOnly] = @Observe.otlp_proxy_router_layer_from_config(
    prefix="/otlp-cfg",
    headers={ "x-token": "ok" },
    timeout=@Effect.Duration::seconds(5),
    signals=["traces", "logs"],
  )
}

///|
struct OtlpLoggerEnv {
  http : @Effect.Provided[@Http.HttpClient]
  ser : @Effect.Provided[@Observe.OtlpSerialization]
}

///|
impl @Http.HasHttpClient for OtlpLoggerEnv with fn http_client_cap(self) {
  self.http
}

///|
impl @Observe.HasOtlpSerialization for OtlpLoggerEnv with fn otlp_serialization_cap(
  self,
) {
  self.ser
}

///|
test "Observe: OtlpLogger restored options (resource, headers, export_interval, shutdown_timeout)" {
  let _mk = fn(http, ser) { OtlpLoggerEnv::{ http, ser, } }
  ignore(_mk)
  let _layer : @Effect.Layer[
    @Effect.Provided[@Observe.Flusher],
    @Effect.NoError,
    OtlpLoggerEnv,
  ] = @Observe.otlp_logger_layer(
    url="http://127.0.0.1:4318/v1/logs",
    resource={ "serviceName": "mbt-test" },
    headers=@Http.Headers::from_map({ "x-otlp": "1" }),
    export_interval=@Effect.Duration::seconds(2),
    shutdown_timeout=@Effect.Duration::seconds(3),
    exclude_log_spans=true,
    merge_with_existing=false,
  )
}
