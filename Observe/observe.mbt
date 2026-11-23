// ---- Clock & TestClock ----------------------------------------------------------

///|
/// The Effect `Clock` service handle.
#external
pub type Clock

///|
/// Read the current Unix wall-clock timestamp in milliseconds from the fiber's `Clock`.
///
/// - **Upstream**: `effect/Clock.clockWith`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Clock#clockWith
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Clock.ts#L232
pub fn[E, R] current_time_millis() -> @Effect.Effect[Double, E, R] {
  @Effect.unsafe_from_js(ffi_clock_with(ffi_clock_millis))
}

///|
/// Read monotonic elapsed time in milliseconds from the fiber's `Clock`.
///
/// - **Upstream**: `effect/Clock.clockWith`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Clock#clockWith
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Clock.ts#L232
pub fn[E, R] monotonic_millis() -> @Effect.Effect[Double, E, R] {
  @Effect.unsafe_from_js(
    ffi_clock_with(fn(clock) {
      @ffi.ffi_map(ffi_clock_mono_nanos(clock), fn(ns) {
        @ffi.js(ffi_nanos_to_millis(ns))
      })
    }),
  )
}

///|
/// Deterministic constant `Clock` where every read returns `millis` and `sleep`
/// completes immediately.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Observe`.
pub fn Clock::constant(millis : Double) -> Clock {
  ffi_constant_clock(millis, @ffi.ffi_succeed).cast()
}

///|
/// Run `effect` with a custom `Clock` provided in its fiber context.
///
/// - **Upstream**: `effect/Clock.clockWith`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Clock#clockWith
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Clock.ts#L232
pub fn[A, E, R] with_clock(
  effect : @Effect.Effect[A, E, R],
  clock : Clock,
) -> @Effect.Effect[A, E, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_provide_service(
      @ffi.js(effect),
      @ffi.ffi_service_key_cached("effect/Clock"),
      @ffi.js(clock),
    ),
  )
}

// ---- Logger & LogLevel ----------------------------------------------------------

///|
#derive(Eq, Debug)
pub(all) enum LogLevel {
  All
  Trace
  Debug
  Info
  Warn
  Error
  Fatal
  None
}

///|
pub extend LogLevel with Eq::{equal, not_equal}

///|
pub extend LogLevel with Debug::{to_repr}

///|
pub impl Show for LogLevel with fn output(self, logger) {
  logger.write_string(self.name())
}

///|
pub extend LogLevel with Show::{to_string, output}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Observe`.
pub fn LogLevel::name(self : LogLevel) -> String {
  match self {
    All => "All"
    Trace => "Trace"
    Debug => "Debug"
    Info => "Info"
    Warn => "Warn"
    Error => "Error"
    Fatal => "Fatal"
    None => "None"
  }
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Observe`.
pub fn LogLevel::from_name(name : String) -> LogLevel {
  match name {
    "All" => All
    "Trace" => Trace
    "Debug" => Debug
    "Info" => Info
    "Warn" | "Warning" => Warn
    "Error" => Error
    "Fatal" => Fatal
    "None" => None
    _ => Info
  }
}

///|
#derive(Eq, @debug.Debug)
pub(all) struct LogEntry {
  level : LogLevel
  message : String
  timestamp_ms : Double
}

///|
pub extend LogEntry with Eq::{equal, not_equal}

///|
pub extend LogEntry with @debug.Debug::{to_repr}

///|
/// A structured Effect `Logger`.
#external
pub type Logger

///|
/// Create a custom `Logger` from a callback inspecting each emitted `LogEntry`.
///
/// - **Upstream**: `effect/Logger.make`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Logger#make
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Logger.ts#L545
pub fn Logger::make(on_log : (LogEntry) -> Unit) -> Logger {
  ffi_logger_make(fn(o) {
    on_log({
      level: LogLevel::from_name(ffi_log_opt_level(o)),
      message: ffi_log_opt_message(o),
      timestamp_ms: ffi_log_opt_timestamp(o),
    })
  }).cast()
}

///|
/// Install `loggers` via `Logger.layer(loggers, { mergeWithExisting })`.
///
/// - **Upstream**: `effect/Logger.layer`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Logger#layer
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Logger.ts#L1195
pub fn[E, RIn] Logger::layer(
  loggers : Array[Logger],
  merge_with_existing~ : Bool = false,
) -> @Effect.Layer[@Effect.NoEnv, E, RIn] {
  let xs : FixedArray[@ffi.Js] = FixedArray::makei(loggers.length(), fn(i) {
    @ffi.js(loggers[i])
  })
  @Effect.unsafe_layer_from_js(
    ffi_logger_layer(xs, ffi_logger_layer_opts(merge_with_existing)),
  )
}

///|
/// - **Upstream**: `effect/Effect.log`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#log
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L25087
pub fn[E, R] log(message : String) -> @Effect.Effect[Unit, E, R] {
  @Effect.unsafe_from_js(@ffi.ffi_map(ffi_log(message), fn(_) { @ffi.js(()) }))
}

///|
/// - **Upstream**: `effect/Effect.logTrace`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#logTrace
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L25252
pub fn[E, R] log_trace(message : String) -> @Effect.Effect[Unit, E, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(ffi_log_trace(message), fn(_) { @ffi.js(()) }),
  )
}

///|
/// - **Upstream**: `effect/Effect.logDebug`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#logDebug
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L25222
pub fn[E, R] log_debug(message : String) -> @Effect.Effect[Unit, E, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(ffi_log_debug(message), fn(_) { @ffi.js(()) }),
  )
}

///|
/// - **Upstream**: `effect/Effect.logInfo`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#logInfo
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L25192
pub fn[E, R] log_info(message : String) -> @Effect.Effect[Unit, E, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(ffi_log_info(message), fn(_) { @ffi.js(()) }),
  )
}

///|
/// - **Upstream**: `effect/Effect.logWarning`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#logWarning
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L25140
pub fn[E, R] log_warn(message : String) -> @Effect.Effect[Unit, E, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(ffi_log_warning(message), fn(_) { @ffi.js(()) }),
  )
}

///|
/// - **Upstream**: `effect/Effect.logError`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#logError
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L25166
pub fn[E, R] log_error(message : String) -> @Effect.Effect[Unit, E, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(ffi_log_error(message), fn(_) { @ffi.js(()) }),
  )
}

///|
/// - **Upstream**: `effect/Effect.logFatal`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#logFatal
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L25114
pub fn[E, R] log_fatal(message : String) -> @Effect.Effect[Unit, E, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(ffi_log_fatal(message), fn(_) { @ffi.js(()) }),
  )
}

///|
/// Filter out log entries below `level` (`References.MinimumLogLevel`).
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Observe`.
pub fn[A, E, R] with_minimum_log_level(
  effect : @Effect.Effect[A, E, R],
  level : LogLevel,
) -> @Effect.Effect[A, E, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_provide_service(
      @ffi.js(effect),
      @ffi.ffi_service_key_cached("effect/References/MinimumLogLevel"),
      @ffi.js(level.name()),
    ),
  )
}

///|
/// Attach a structured key-value annotation to every log emitted inside `effect`.
///
/// - **Upstream**: `effect/Effect.annotateLogs`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#annotateLogs
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L25393
pub fn[A, E, R] annotate_logs(
  effect : @Effect.Effect[A, E, R],
  key : String,
  value : String,
) -> @Effect.Effect[A, E, R] {
  @Effect.unsafe_from_js(ffi_annotate_logs(@ffi.js(effect), key, value))
}

///|
/// Wrap `effect` in a named log timing span.
///
/// - **Upstream**: `effect/Effect.withLogSpan`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#withLogSpan
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L25720
pub fn[A, E, R] with_log_span(
  effect : @Effect.Effect[A, E, R],
  label : String,
) -> @Effect.Effect[A, E, R] {
  @Effect.unsafe_from_js(ffi_with_log_span(@ffi.js(effect), label))
}

// ---- Tracer & Span --------------------------------------------------------------

///|
#derive(Eq, Debug)
pub(all) enum SpanKind {
  Internal
  Server
  Client
  Producer
  Consumer
}

///|
pub extend SpanKind with Eq::{equal, not_equal}

///|
pub extend SpanKind with Debug::{to_repr}

///|
pub impl Show for SpanKind with fn output(self, logger) {
  logger.write_string(self.name())
}

///|
pub extend SpanKind with Show::{to_string, output}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Observe`.
pub fn SpanKind::name(self : SpanKind) -> String {
  match self {
    Internal => "internal"
    Server => "server"
    Client => "client"
    Producer => "producer"
    Consumer => "consumer"
  }
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Observe`.
pub fn SpanKind::from_name(name : String) -> SpanKind {
  match name {
    "server" => Server
    "client" => Client
    "producer" => Producer
    "consumer" => Consumer
    _ => Internal
  }
}

///|
/// An Effect `Tracer` implementation.
#external
pub type Tracer

///|
/// Snapshot of a recorded trace span.
#derive(Eq, @debug.Debug)
pub(all) struct SpanSnapshot {
  name : String
  span_id : String
  trace_id : String
  kind : SpanKind
  sampled : Bool
  attributes : Map[String, String]
}

///|
pub extend SpanSnapshot with Eq::{equal, not_equal}

///|
pub extend SpanSnapshot with @debug.Debug::{to_repr}

///|
/// Build an in-memory span-collecting `Tracer` paired with a snapshot reader.
///
/// - **Upstream**: `effect/Tracer.make`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Tracer#make
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Tracer.ts#L479
pub fn Tracer::collector() -> (Tracer, () -> Array[SpanSnapshot]) {
  let raw_spans : Array[@ffi.Js] = []
  let tracer : Tracer = ffi_tracer_make(
    ffi_tracer_impl(ffi_ctx_empty, fn(span) { raw_spans.push(span) }),
  ).cast()
  let read = fn() -> Array[SpanSnapshot] {
    raw_spans.map(fn(s) {
      let attrs : Map[String, String] = Map([])
      for kv in ffi_span_attr_entries(s) {
        attrs[kv[0]] = kv[1]
      }
      {
        name: @ffi.ffi_get(s, "name").cast(),
        span_id: @ffi.ffi_get(s, "spanId").cast(),
        trace_id: @ffi.ffi_get(s, "traceId").cast(),
        kind: SpanKind::from_name(@ffi.ffi_get(s, "kind").cast()),
        sampled: @ffi.ffi_get(s, "sampled").cast(),
        attributes: attrs,
      }
    })
  }
  (tracer, read)
}

///|
/// Wrap `effect` in a trace span (`Effect.withSpan`).
///
/// - **Upstream**: `effect/Effect.withSpan`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#withSpan
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L18429
pub fn[A, E, R] with_span(
  effect : @Effect.Effect[A, E, R],
  name : String,
  kind? : SpanKind,
  attributes? : Map[String, String],
) -> @Effect.Effect[A, E, R] {
  let kind_str = match kind {
    Some(k) => Some(k.name())
    None => None
  }
  let pairs : Array[@ffi.Js] = []
  let has_attrs = match attributes {
    Some(m) => {
      for k, v in m {
        pairs.push(@ffi.ffi_pair(@ffi.js(k), @ffi.js(v)))
      }
      true
    }
    None => false
  }
  @Effect.unsafe_from_js(
    ffi_with_span(
      @ffi.js(effect),
      name,
      ffi_span_options(kind_str, FixedArray::from_array(pairs), has_attrs),
    ),
  )
}

///|
/// Attach an attribute to the current fiber's active span.
///
/// - **Upstream**: `effect/Effect.annotateCurrentSpan`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#annotateCurrentSpan
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L17940
pub fn[E, R] annotate_current_span(
  key : String,
  value : String,
) -> @Effect.Effect[Unit, E, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(ffi_annotate_current_span(key, value), fn(_) { @ffi.js(()) }),
  )
}

///|
/// Provide a `Tracer` in the fiber context of `effect`.
///
/// - **Upstream**: `effect/Effect.withTracer`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#withTracer
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L17584
pub fn[A, E, R] with_tracer(
  effect : @Effect.Effect[A, E, R],
  tracer : Tracer,
) -> @Effect.Effect[A, E, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_provide_service(
      @ffi.js(effect),
      @ffi.ffi_service_key_cached("effect/Tracer"),
      @ffi.js(tracer),
    ),
  )
}

// ---- Metric ---------------------------------------------------------------------

///|
#external
pub type Counter

///|
#external
pub type Gauge

///|
#external
pub type Histogram

///|
#external
pub type Frequency

///|
#derive(Eq, @debug.Debug)
pub(all) struct HistogramState {
  count : Double
  min : Double
  max : Double
  sum : Double
}

///|
pub extend HistogramState with Eq::{equal, not_equal}

///|
pub extend HistogramState with @debug.Debug::{to_repr}

///|
/// - **Upstream**: `effect/Metric.counter`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Metric#counter
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Metric.ts#L2156
pub fn Counter::make(
  name : String,
  description? : String,
  incremental~ : Bool = false,
) -> Counter {
  ffi_metric_counter(name, ffi_counter_opts(description, incremental)).cast()
}

///|
/// - **Upstream**: `effect/Metric.update`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Metric#update
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Metric.ts#L3117
pub fn[E, R] Counter::add(
  self : Counter,
  delta : Double,
) -> @Effect.Effect[Unit, E, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(ffi_metric_update(@ffi.js(self), @ffi.js(delta)), fn(_) {
      @ffi.js(())
    }),
  )
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Observe`.
pub fn[E, R] Counter::increment(self : Counter) -> @Effect.Effect[Unit, E, R] {
  self.add(1.0)
}

///|
/// - **Upstream**: `effect/Metric.value`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Metric#value
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Metric.ts#L2917
pub fn[E, R] Counter::count(self : Counter) -> @Effect.Effect[Double, E, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(ffi_metric_value(@ffi.js(self)), fn(st) {
      @ffi.ffi_get(st, "count")
    }),
  )
}

///|
/// - **Upstream**: `effect/Metric.gauge`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Metric#gauge
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Metric.ts#L2359
pub fn Gauge::make(name : String, description? : String) -> Gauge {
  ffi_metric_gauge(name, ffi_desc_opts(description)).cast()
}

///|
/// - **Upstream**: `effect/Metric.update`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Metric#update
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Metric.ts#L3117
pub fn[E, R] Gauge::set(
  self : Gauge,
  value : Double,
) -> @Effect.Effect[Unit, E, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(ffi_metric_update(@ffi.js(self), @ffi.js(value)), fn(_) {
      @ffi.js(())
    }),
  )
}

///|
/// - **Upstream**: `effect/Metric.modify`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Metric#modify
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Metric.ts#L2968
pub fn[E, R] Gauge::modify(
  self : Gauge,
  delta : Double,
) -> @Effect.Effect[Unit, E, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(ffi_metric_modify(@ffi.js(self), @ffi.js(delta)), fn(_) {
      @ffi.js(())
    }),
  )
}

///|
/// - **Upstream**: `effect/Metric.value`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Metric#value
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Metric.ts#L2917
pub fn[E, R] Gauge::value(self : Gauge) -> @Effect.Effect[Double, E, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(ffi_metric_value(@ffi.js(self)), fn(st) {
      @ffi.ffi_get(st, "value")
    }),
  )
}

///|
/// - **Upstream**: `effect/Metric.histogram`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Metric#histogram
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Metric.ts#L2672
pub fn Histogram::make(
  name : String,
  boundaries : Array[Double],
  description? : String,
) -> Histogram {
  ffi_metric_histogram(
    name,
    ffi_histogram_opts(FixedArray::from_array(boundaries), description),
  ).cast()
}

///|
/// - **Upstream**: `effect/Metric.update`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Metric#update
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Metric.ts#L3117
pub fn[E, R] Histogram::observe(
  self : Histogram,
  sample : Double,
) -> @Effect.Effect[Unit, E, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(ffi_metric_update(@ffi.js(self), @ffi.js(sample)), fn(_) {
      @ffi.js(())
    }),
  )
}

///|
/// - **Upstream**: `effect/Metric.value`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Metric#value
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Metric.ts#L2917
pub fn[E, R] Histogram::state(
  self : Histogram,
) -> @Effect.Effect[HistogramState, E, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(ffi_metric_value(@ffi.js(self)), fn(st) {
      let out : HistogramState = {
        count: @ffi.ffi_get(st, "count").cast(),
        min: @ffi.ffi_get(st, "min").cast(),
        max: @ffi.ffi_get(st, "max").cast(),
        sum: @ffi.ffi_get(st, "sum").cast(),
      }
      @ffi.js(out)
    }),
  )
}

///|
/// - **Upstream**: `effect/Metric.frequency`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Metric#frequency
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Metric.ts#L2592
pub fn Frequency::make(name : String, description? : String) -> Frequency {
  ffi_metric_frequency(name, ffi_desc_opts(description)).cast()
}

///|
/// - **Upstream**: `effect/Metric.update`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Metric#update
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Metric.ts#L3117
pub fn[E, R] Frequency::record(
  self : Frequency,
  word : String,
) -> @Effect.Effect[Unit, E, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(ffi_metric_update(@ffi.js(self), @ffi.js(word)), fn(_) {
      @ffi.js(())
    }),
  )
}

///|
/// - **Upstream**: `effect/Metric.value`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Metric#value
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Metric.ts#L2917
pub fn[E, R] Frequency::occurrences(
  self : Frequency,
  word : String,
) -> @Effect.Effect[Int32, E, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(ffi_metric_value(@ffi.js(self)), fn(st) {
      let occ = @ffi.ffi_get(st, "occurrences")
      @ffi.js(ffi_map_get_int(occ, word))
    }),
  )
}

///|
/// Run `effect` with a fresh, isolated `MetricRegistry` (`new Map()`).
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Observe`.
pub fn[A, E, R] with_fresh_metrics(
  effect : @Effect.Effect[A, E, R],
) -> @Effect.Effect[A, E, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_provide_service(
      @ffi.js(effect),
      @ffi.ffi_service_key_cached("effect/Metric/MetricRegistry"),
      ffi_new_map(),
    ),
  )
}

///|
/// Format all metrics in the fiber's `MetricRegistry` in Prometheus text
/// exposition format (`effect/observability/PrometheusMetrics.format`).
///
/// - **Upstream**: `effect/observability/PrometheusMetrics.format`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/observability/PrometheusMetrics#format
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/observability/PrometheusMetrics.ts#L108
pub fn[E, R] prometheus_format(
  prefix? : String,
) -> @Effect.Effect[String, E, R] {
  @Effect.unsafe_from_js(ffi_prometheus_format(ffi_prometheus_opts(prefix)))
}
