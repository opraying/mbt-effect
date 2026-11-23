// ---- Clock & TestClock ----------------------------------------------------------

///|
/// The Effect `Clock` service handle.
#external
pub type Clock

///|
/// Read the current Unix wall-clock timestamp in milliseconds from the fiber's `Clock`.
pub fn[E, R] current_time_millis() -> @Effect.Effect[Double, E, R] {
  @Effect.unsafe_from_js(ffi_clock_with(ffi_clock_millis))
}

///|
/// Read monotonic elapsed time in milliseconds from the fiber's `Clock`.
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
pub fn Clock::constant(millis : Double) -> Clock {
  ffi_constant_clock(millis, @ffi.ffi_succeed).cast()
}

///|
/// Run `effect` with a custom `Clock` provided in its fiber context.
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

///|
/// Deterministic `TestClock` layer (`effect/testing/TestClock.layer()`).
/// Under this layer, `sleep`, `timeout`, and `Schedule` waits advance instantly
/// when `test_clock_adjust` or `test_clock_set_time` is called.
pub fn[E, RIn] test_clock_layer() -> @Effect.Layer[@Effect.NoEnv, E, RIn] {
  @Effect.unsafe_layer_from_js(ffi_test_clock_layer())
}

///|
/// Advance the active `TestClock` by `duration` (`Int` millis, `Duration`, or `"5 seconds"`).
pub fn[D : @Effect.ToDuration, E, R] test_clock_adjust(
  duration : D,
) -> @Effect.Effect[Unit, E, R] {
  let d = duration.to_duration()
  @Effect.unsafe_from_js(
    @ffi.ffi_map(ffi_test_clock_adjust(@ffi.js(d)), fn(_) { @ffi.js(()) }),
  )
}

///|
/// Set the active `TestClock` to `timestamp` milliseconds.
pub fn[E, R] test_clock_set_time(
  timestamp : Double,
) -> @Effect.Effect[Unit, E, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(ffi_test_clock_set_time(timestamp), fn(_) { @ffi.js(()) }),
  )
}

///|
/// Run `effect` against the live system clock even inside a `TestClock` layer.
pub fn[A, E, R] with_live_clock(
  effect : @Effect.Effect[A, E, R],
) -> @Effect.Effect[A, E, R] {
  @Effect.unsafe_from_js(ffi_test_clock_with_live(@ffi.js(effect)))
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
pub fn[E, R] log(message : String) -> @Effect.Effect[Unit, E, R] {
  @Effect.unsafe_from_js(@ffi.ffi_map(ffi_log(message), fn(_) { @ffi.js(()) }))
}

///|
pub fn[E, R] log_trace(message : String) -> @Effect.Effect[Unit, E, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(ffi_log_trace(message), fn(_) { @ffi.js(()) }),
  )
}

///|
pub fn[E, R] log_debug(message : String) -> @Effect.Effect[Unit, E, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(ffi_log_debug(message), fn(_) { @ffi.js(()) }),
  )
}

///|
pub fn[E, R] log_info(message : String) -> @Effect.Effect[Unit, E, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(ffi_log_info(message), fn(_) { @ffi.js(()) }),
  )
}

///|
pub fn[E, R] log_warn(message : String) -> @Effect.Effect[Unit, E, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(ffi_log_warning(message), fn(_) { @ffi.js(()) }),
  )
}

///|
pub fn[E, R] log_error(message : String) -> @Effect.Effect[Unit, E, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(ffi_log_error(message), fn(_) { @ffi.js(()) }),
  )
}

///|
pub fn[E, R] log_fatal(message : String) -> @Effect.Effect[Unit, E, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(ffi_log_fatal(message), fn(_) { @ffi.js(()) }),
  )
}

///|
/// Filter out log entries below `level` (`References.MinimumLogLevel`).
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
pub fn[A, E, R] annotate_logs(
  effect : @Effect.Effect[A, E, R],
  key : String,
  value : String,
) -> @Effect.Effect[A, E, R] {
  @Effect.unsafe_from_js(ffi_annotate_logs(@ffi.js(effect), key, value))
}

///|
/// Wrap `effect` in a named log timing span.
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
pub fn Counter::make(
  name : String,
  description? : String,
  incremental~ : Bool = false,
) -> Counter {
  ffi_metric_counter(name, ffi_counter_opts(description, incremental)).cast()
}

///|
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
pub fn[E, R] Counter::increment(self : Counter) -> @Effect.Effect[Unit, E, R] {
  self.add(1.0)
}

///|
pub fn[E, R] Counter::count(self : Counter) -> @Effect.Effect[Double, E, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(ffi_metric_value(@ffi.js(self)), fn(st) {
      @ffi.ffi_get(st, "count")
    }),
  )
}

///|
pub fn Gauge::make(name : String, description? : String) -> Gauge {
  ffi_metric_gauge(name, ffi_desc_opts(description)).cast()
}

///|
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
pub fn[E, R] Gauge::value(self : Gauge) -> @Effect.Effect[Double, E, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(ffi_metric_value(@ffi.js(self)), fn(st) {
      @ffi.ffi_get(st, "value")
    }),
  )
}

///|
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
pub fn Frequency::make(name : String, description? : String) -> Frequency {
  ffi_metric_frequency(name, ffi_desc_opts(description)).cast()
}

///|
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
pub fn[E, R] prometheus_format(
  prefix? : String,
) -> @Effect.Effect[String, E, R] {
  @Effect.unsafe_from_js(ffi_prometheus_format(ffi_prometheus_opts(prefix)))
}
