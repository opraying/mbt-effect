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
/// Create a `Logger` that formats each emitted `LogEntry` into a `String`
/// (useful as input to `Logger::batched` or `Logger::to_file`).
///
/// - **Extension**: Formatted string logger helper in `opraying/effect/Observe`.
pub fn Logger::make_formatted(format : (LogEntry) -> String) -> Logger {
  ffi_logger_make_ret(fn(o) {
    @ffi.js(
      format({
        level: LogLevel::from_name(ffi_log_opt_level(o)),
        message: ffi_log_opt_message(o),
        timestamp_ms: ffi_log_opt_timestamp(o),
      }),
    )
  }).cast()
}

///|
/// Create a scoped `Logger` that batches formatted outputs of `self` over
/// `window` and passes each batch to `flush` (draining remaining entries on scope close).
///
/// - **Upstream**: `effect/Logger.batched`
pub fn[D : @Effect.ToDuration, E, R : @Effect.HasScope] Logger::batched(
  self : Logger,
  window~ : D,
  flush~ : (Array[String]) -> @Effect.Effect[
    Unit,
    @Effect.NoError,
    @Effect.NoEnv,
  ],
) -> @Effect.Effect[Logger, E, R] {
  let _cap_scope : (R) -> @Effect.Provided[@Effect.Scope] = @Effect.HasScope::scope_cap
  ignore(_cap_scope)
  let dur = window.to_duration()
  @Effect.unsafe_from_js(
    ffi_logger_batched_curated(
      @ffi.js(self),
      ffi_logger_batched_opts(@ffi.js(dur), fn(msgs) {
        @ffi.js(flush(Array::from_fixed_array(msgs)))
      }),
    ),
  )
}

///|
/// Install `loggers` via `Logger.layer(loggers, { mergeWithExisting })`.
///
/// - **Upstream**: `effect/Logger.layer`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Logger#layer
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Logger.ts#L1195
pub fn[E, RIn] Logger::layer(
  loggers : ArrayView[Logger],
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
/// Effect's default in-memory `Tracer` backed by `NativeSpan`.
///
/// - **Upstream**: `effect/Tracer.nativeTracer`
pub fn native_tracer() -> Tracer {
  ffi_native_tracer_singleton().cast()
}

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
  boundaries : ArrayView[Double],
  description? : String,
) -> Histogram {
  ffi_metric_histogram(
    name,
    ffi_histogram_opts(
      FixedArray::makei(boundaries.length(), fn(i) { boundaries[i] }),
      description,
    ),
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
fn metric_attrs_from_map(attributes : Map[String, String]) -> Attributes {
  let pairs : Array[@ffi.Js] = []
  for k, v in attributes {
    pairs.push(@ffi.ffi_pair(@ffi.js(k), @ffi.js(v)))
  }
  ffi_attrs_from_pairs(FixedArray::from_array(pairs)).cast()
}

///|
/// Attach static key-value attributes to a `Counter`, returning a new series handle.
///
/// - **Extension**: Typed attribute attachment helper in `opraying/effect/Observe`.
pub fn Counter::with_attributes(
  self : Counter,
  attributes : Map[String, String],
) -> Counter {
  @ffi.js(
    ffi_metric_with_attributes(
      @ffi.js(self).cast(),
      metric_attrs_from_map(attributes),
    ),
  ).cast()
}

///|
/// Attach static key-value attributes to a `Gauge`, returning a new series handle.
///
/// - **Extension**: Typed attribute attachment helper in `opraying/effect/Observe`.
pub fn Gauge::with_attributes(
  self : Gauge,
  attributes : Map[String, String],
) -> Gauge {
  @ffi.js(
    ffi_metric_with_attributes(
      @ffi.js(self).cast(),
      metric_attrs_from_map(attributes),
    ),
  ).cast()
}

///|
/// Attach static key-value attributes to a `Histogram`, returning a new series handle.
///
/// - **Extension**: Typed attribute attachment helper in `opraying/effect/Observe`.
pub fn Histogram::with_attributes(
  self : Histogram,
  attributes : Map[String, String],
) -> Histogram {
  @ffi.js(
    ffi_metric_with_attributes(
      @ffi.js(self).cast(),
      metric_attrs_from_map(attributes),
    ),
  ).cast()
}

///|
/// Attach static key-value attributes to a `Frequency`, returning a new series handle.
///
/// - **Extension**: Typed attribute attachment helper in `opraying/effect/Observe`.
pub fn Frequency::with_attributes(
  self : Frequency,
  attributes : Map[String, String],
) -> Frequency {
  @ffi.js(
    ffi_metric_with_attributes(
      @ffi.js(self).cast(),
      metric_attrs_from_map(attributes),
    ),
  ).cast()
}

///|
/// Snapshot state of a `Summary` metric including computed quantiles.
#derive(Eq, @debug.Debug)
pub(all) struct SummaryState {
  count : Double
  min : Double
  max : Double
  sum : Double
  quantiles : Array[(Double, Double?)]
}

///|
pub extend SummaryState with Eq::{equal, not_equal}

///|
pub extend SummaryState with @debug.Debug::{to_repr}

///|
/// Create a `Summary` metric tracking sliding-window quantiles (`effect/Metric.summary`).
///
/// - **Upstream**: `effect/Metric.summary`
pub fn[D : @Effect.ToDuration] metric_summary(
  name : String,
  max_age~ : D,
  max_size~ : Int32,
  quantiles~ : ArrayView[Double],
  description? : String,
) -> Summary {
  let age = max_age.to_duration()
  ffi_metric_summary_curated(
    name,
    ffi_summary_opts(
      @ffi.js(age),
      max_size,
      FixedArray::makei(quantiles.length(), fn(i) { quantiles[i] }),
      description,
    ),
  ).cast()
}

///|
/// Record a numeric observation into `self`.
///
/// - **Extension**: Typed `Summary` update helper in `opraying/effect/Observe`.
pub fn[E, R] Summary::observe(
  self : Summary,
  sample : Double,
) -> @Effect.Effect[Unit, E, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(ffi_metric_update(@ffi.js(self), @ffi.js(sample)), fn(_) {
      @ffi.js(())
    }),
  )
}

///|
/// Read the current `SummaryState` (count, min, max, sum, and quantiles).
///
/// - **Extension**: Typed `Summary` state reader in `opraying/effect/Observe`.
pub fn[E, R] Summary::state(
  self : Summary,
) -> @Effect.Effect[SummaryState, E, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(ffi_metric_value(@ffi.js(self)), fn(st) {
      let raw_qs = ffi_summary_quantiles(st)
      let qs : Array[(Double, Double?)] = []
      for i in 0..<raw_qs.length() {
        let pair = raw_qs[i]
        let q : Double = @ffi.ffi_tuple_at(pair, 0).cast()
        let raw_v = @ffi.ffi_tuple_at(pair, 1)
        let v : Double? = if @ffi.ffi_is_nullish(raw_v) {
          None
        } else {
          Some(raw_v.cast())
        }
        qs.push((q, v))
      }
      let out : SummaryState = {
        count: @ffi.ffi_get(st, "count").cast(),
        min: @ffi.ffi_get(st, "min").cast(),
        max: @ffi.ffi_get(st, "max").cast(),
        sum: @ffi.ffi_get(st, "sum").cast(),
        quantiles: qs,
      }
      @ffi.js(out)
    }),
  )
}

///|
/// Attach static key-value attributes to a `Summary`, returning a new series handle.
///
/// - **Extension**: Typed attribute attachment helper in `opraying/effect/Observe`.
pub fn Summary::with_attributes(
  self : Summary,
  attributes : Map[String, String],
) -> Summary {
  @ffi.js(
    ffi_metric_with_attributes(
      @ffi.js(self).cast(),
      metric_attrs_from_map(attributes),
    ),
  ).cast()
}

///|
/// Run `effect` with a fresh, isolated `MetricRegistry` (`new Map()`).
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Observe`.
pub fn[A, E, R] with_fresh_metrics(
  effect : @Effect.Effect[A, E, R],
) -> @Effect.Effect[A, E, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_suspend(fn() {
      @ffi.ffi_provide_service(
        @ffi.js(effect),
        @ffi.ffi_service_key_cached("effect/Metric/MetricRegistry"),
        ffi_new_map(),
      )
    }),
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

///|
/// Synchronously read the current Unix wall-clock timestamp from `Clock` (`currentTimeMillisUnsafe`).
///
/// - **Upstream**: `effect/Clock.Clock.currentTimeMillisUnsafe`
pub fn Clock::current_time_millis_unsafe(self : Clock) -> Double {
  ffi_clock_millis_unsafe(@ffi.js(self))
}

///|
/// Sleep for `duration` using this `Clock` implementation (`Clock.sleep`).
///
/// - **Upstream**: `effect/Clock.Clock.sleep`
pub fn[E, R] Clock::sleep(
  self : Clock,
  duration : @Effect.Duration,
) -> @Effect.Effect[Unit, E, R] {
  @Effect.unsafe_from_js(ffi_clock_sleep(@ffi.js(self), @ffi.js(duration)))
}

///|
/// Format all metrics currently registered in the fiber's `MetricRegistry` as a table (`Metric.dump`).
///
/// - **Upstream**: `effect/Metric.dump`
pub fn[E, R] metric_dump() -> @Effect.Effect[String, E, R] {
  @Effect.unsafe_from_js(ffi_metric_dump())
}

///|
/// Capture a snapshot of all metrics in the fiber's `MetricRegistry` as `Array[Json]` (`Metric.snapshot`).
///
/// - **Upstream**: `effect/Metric.snapshot`
pub fn[E, R] metric_snapshot_json() -> @Effect.Effect[Array[Json], E, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(ffi_metric_snapshot(), fn(raw) {
      let arr : FixedArray[@ffi.Js] = raw.cast()
      let out = Array::makei(arr.length(), fn(i) { @ffi.ffi_js_to_json(arr[i]) })
      @ffi.js(out)
    }),
  )
}

///|
/// Read the current Unix wall-clock timestamp in nanoseconds from the fiber's `Clock`.
///
/// - **Upstream**: `effect/Clock.currentTimeNanos`
pub fn[E, R] current_time_nanos() -> @Effect.Effect[Int64, E, R] {
  @Effect.unsafe_from_js(
    ffi_clock_with(fn(clock) {
      @ffi.ffi_map(ffi_clock_current_nanos(clock), ffi_bigint_to_u64_js)
    }),
  )
}

///|
/// Synchronously read the current Unix wall-clock timestamp in nanoseconds from `Clock`
/// (`Clock.currentTimeNanosUnsafe`).
///
/// - **Upstream**: `effect/Clock.Clock.currentTimeNanosUnsafe`
pub fn Clock::current_time_nanos_unsafe(self : Clock) -> Int64 {
  ffi_clock_nanos_unsafe(@ffi.js(self)).cast()
}

///|
/// Synchronously read the monotonic clock in nanoseconds from `Clock`
/// (`Clock.monotonicTimeNanosUnsafe`).
///
/// - **Upstream**: `effect/Clock.Clock.monotonicTimeNanosUnsafe`
pub fn Clock::monotonic_time_nanos_unsafe(self : Clock) -> Int64 {
  ffi_clock_mono_nanos_unsafe(@ffi.js(self)).cast()
}

///|
/// Return all `LogLevel` values in upstream order (`All`, `Fatal`, `Error`, `Warn`, `Info`, `Debug`, `Trace`, `None`).
///
/// - **Upstream**: `effect/LogLevel.values`
pub fn log_level_values() -> Array[@Effect.LogLevel] {
  let raw = ffi_log_level_values()
  let out : Array[@Effect.LogLevel] = []
  for s in raw {
    match @Effect.LogLevel::from_string(s) {
      Some(lvl) => out.push(lvl)
      None => ()
    }
  }
  out
}

///|
/// Effect's built-in default logger (`Logger.defaultLogger`).
///
/// - **Upstream**: `effect/Logger.defaultLogger`
pub fn Logger::default_logger() -> Logger {
  ffi_observe_mod_const("effect/Logger", "defaultLogger").cast()
}

///|
/// Built-in simple single-line string formatting `Logger` (`Logger.formatSimple`).
///
/// - **Upstream**: `effect/Logger.formatSimple`
pub fn Logger::format_simple() -> Logger {
  ffi_observe_mod_const("effect/Logger", "formatSimple").cast()
}

///|
/// Built-in logfmt string formatting `Logger` (`Logger.formatLogFmt`).
///
/// - **Upstream**: `effect/Logger.formatLogFmt`
pub fn Logger::format_log_fmt() -> Logger {
  ffi_observe_mod_const("effect/Logger", "formatLogFmt").cast()
}

///|
/// Built-in structured object formatting `Logger` (`Logger.formatStructured`).
///
/// - **Upstream**: `effect/Logger.formatStructured`
pub fn Logger::format_structured() -> Logger {
  ffi_observe_mod_const("effect/Logger", "formatStructured").cast()
}

///|
/// Built-in single-line JSON formatting `Logger` (`Logger.formatJson`).
///
/// - **Upstream**: `effect/Logger.formatJson`
pub fn Logger::format_json() -> Logger {
  ffi_observe_mod_const("effect/Logger", "formatJson").cast()
}

///|
/// Built-in logfmt console `Logger` (`Logger.consoleLogFmt`).
///
/// - **Upstream**: `effect/Logger.consoleLogFmt`
pub fn Logger::console_log_fmt() -> Logger {
  ffi_observe_mod_const("effect/Logger", "consoleLogFmt").cast()
}

///|
/// Built-in structured console `Logger` (`Logger.consoleStructured`).
///
/// - **Upstream**: `effect/Logger.consoleStructured`
pub fn Logger::console_structured() -> Logger {
  ffi_observe_mod_const("effect/Logger", "consoleStructured").cast()
}

///|
/// Built-in JSON console `Logger` (`Logger.consoleJson`).
///
/// - **Upstream**: `effect/Logger.consoleJson`
pub fn Logger::console_json() -> Logger {
  ffi_observe_mod_const("effect/Logger", "consoleJson").cast()
}

///|
/// Built-in `Logger` that attaches log entries as events on the active trace span (`Logger.tracerLogger`).
///
/// - **Upstream**: `effect/Logger.tracerLogger`
pub fn Logger::tracer_logger() -> Logger {
  ffi_observe_mod_const("effect/Logger", "tracerLogger").cast()
}

///|
/// Service key string for `Metric.CurrentMetricAttributes` (`"effect/Metric/CurrentMetricAttributes"`).
///
/// - **Upstream**: `effect/Metric.CurrentMetricAttributesKey`
pub fn current_metric_attributes_key() -> String {
  ffi_observe_mod_const("effect/Metric", "CurrentMetricAttributesKey").cast()
}

///|
/// Service key string for `Metric.FiberRuntimeMetrics` (`"effect/Metric/FiberRuntimeMetrics"`).
///
/// - **Upstream**: `effect/Metric.FiberRuntimeMetricsKey`
pub fn fiber_runtime_metrics_key() -> String {
  ffi_observe_mod_const("effect/Metric", "FiberRuntimeMetricsKey").cast()
}

///|
/// Default implementation of the fiber runtime metrics service (`Metric.FiberRuntimeMetricsImpl`).
///
/// - **Upstream**: `effect/Metric.FiberRuntimeMetricsImpl`
pub fn fiber_runtime_metrics_impl() -> FiberRuntimeMetrics {
  ffi_observe_mod_const("effect/Metric", "FiberRuntimeMetricsImpl").cast()
}

///|
/// View a `Counter` as a generic `Metric` handle.
///
/// - **Extension**: Upcast helper to `Metric` in `opraying/effect/Observe`.
pub fn Counter::as_metric(self : Counter) -> Metric {
  @ffi.js(self).cast()
}

///|
/// View a `Gauge` as a generic `Metric` handle.
///
/// - **Extension**: Upcast helper to `Metric` in `opraying/effect/Observe`.
pub fn Gauge::as_metric(self : Gauge) -> Metric {
  @ffi.js(self).cast()
}

///|
/// View a `Histogram` as a generic `Metric` handle.
///
/// - **Extension**: Upcast helper to `Metric` in `opraying/effect/Observe`.
pub fn Histogram::as_metric(self : Histogram) -> Metric {
  @ffi.js(self).cast()
}

///|
/// View a `Frequency` as a generic `Metric` handle.
///
/// - **Extension**: Upcast helper to `Metric` in `opraying/effect/Observe`.
pub fn Frequency::as_metric(self : Frequency) -> Metric {
  @ffi.js(self).cast()
}

///|
/// View a `Summary` as a generic `Metric` handle.
///
/// - **Extension**: Upcast helper to `Metric` in `opraying/effect/Observe`.
pub fn Summary::as_metric(self : Summary) -> Metric {
  @ffi.js(self).cast()
}

///|
/// Type-level contravariant input variance marker of `Metric` (`Metric.Input` in TS; no-op at runtime).
///
/// - **Upstream**: `effect/Metric.Metric.Input`
pub fn[T] Metric::input(self : Metric, value : T) -> Unit {
  ignore(self)
  ignore(value)
}

///|
/// Return the identifier string of `self` (`metric.id`).
///
/// - **Upstream**: `effect/Metric.Metric.id`
pub fn Metric::id(self : Metric) -> String {
  ffi_metric_id(self)
}

///|
/// Return the metric kind tag (`"Counter"`, `"Frequency"`, `"Gauge"`, `"Histogram"`, or `"Summary"`) (`metric.type`).
///
/// - **Upstream**: `effect/Metric.Metric.type`
pub fn Metric::type_(self : Metric) -> String {
  ffi_metric_type(self)
}

///|
/// Return the optional description of `self` (`metric.description`).
///
/// - **Upstream**: `effect/Metric.Metric.description`
pub fn Metric::description(self : Metric) -> String? {
  let raw = ffi_metric_description(self)
  if @ffi.ffi_is_nullish(raw) {
    None
  } else {
    Some(raw.cast())
  }
}

///|
/// Return the optional static attributes attached to `self` (`metric.attributes`).
///
/// - **Upstream**: `effect/Metric.Metric.attributes`
pub fn Metric::attributes(self : Metric) -> Map[String, String]? {
  let raw = ffi_metric_attributes(self)
  if @ffi.ffi_is_nullish(raw) {
    None
  } else {
    Some(@ffi.ffi_record_to_map(raw, fn(v) { v.cast() }))
  }
}

///|
/// Synchronously read the current state of `self` from `context` as `Json` (`metric.valueUnsafe(context)`).
///
/// - **Upstream**: `effect/Metric.Metric.valueUnsafe`
pub fn Metric::value_unsafe(self : Metric, context : @Effect.Context) -> Json {
  @ffi.ffi_js_to_json(ffi_metric_value_unsafe(self, @ffi.js(context)))
}

///|
/// Synchronously update `self` with `input` in `context` (`metric.updateUnsafe(input, context)`).
///
/// - **Upstream**: `effect/Metric.Metric.updateUnsafe`
pub fn[T] Metric::update_unsafe(
  self : Metric,
  input : T,
  context : @Effect.Context,
) -> Unit {
  ffi_metric_update_unsafe(self, @ffi.js(input), @ffi.js(context))
}

///|
/// Synchronously modify `self` with `input` in `context` (`metric.modifyUnsafe(input, context)`).
///
/// - **Upstream**: `effect/Metric.Metric.modifyUnsafe`
pub fn[T] Metric::modify_unsafe(
  self : Metric,
  input : T,
  context : @Effect.Context,
) -> Unit {
  ffi_metric_modify_unsafe(self, @ffi.js(input), @ffi.js(context))
}

///|
/// Service key string for `Tracer.ParentSpan` (`"effect/Tracer/ParentSpan"`).
///
/// - **Upstream**: `effect/Tracer.ParentSpanKey`
pub fn parent_span_key() -> String {
  ffi_observe_mod_const("effect/Tracer", "ParentSpanKey").cast()
}

///|
/// Service key string for `Tracer.Tracer` (`"effect/Tracer"`).
///
/// - **Upstream**: `effect/Tracer.TracerKey`
pub fn tracer_key() -> String {
  ffi_observe_mod_const("effect/Tracer", "TracerKey").cast()
}

///|
/// View an `ExternalSpan` as an `@Effect.AnySpan` for parent/link parameters.
///
/// - **Extension**: Upcast helper to `@Effect.AnySpan` in `opraying/effect/Observe`.
pub fn ExternalSpan::as_any_span(self : ExternalSpan) -> @Effect.AnySpan {
  @ffi.js(self).cast()
}

///|
/// View a `ParentSpan` as an `@Effect.AnySpan` for parent/link parameters.
///
/// - **Extension**: Upcast helper to `@Effect.AnySpan` in `opraying/effect/Observe`.
pub fn ParentSpan::as_any_span(self : ParentSpan) -> @Effect.AnySpan {
  @ffi.js(self).cast()
}

///|
fn build_span_options_js(
  name : String,
  parent : @Effect.AnySpan?,
  annotations : @Effect.Context?,
  start_time : Int64?,
  kind : SpanKind,
  root : Bool,
  sampled : Bool,
) -> @ffi.Js {
  let parent_js = match parent {
    Some(p) => @ffi.ffi_option_some(@ffi.js(p))
    None => @ffi.ffi_option_none()
  }
  let ann_js = match annotations {
    Some(ctx) => @ffi.js(ctx)
    None => ffi_ctx_empty()
  }
  let start_js = match start_time {
    Some(ns) => @ffi.ffi_i64_out(ns)
    None => ffi_now_nanos_bigint()
  }
  ffi_tracer_span_opts(
    name,
    parent_js,
    ann_js,
    start_js,
    kind.name(),
    root,
    sampled,
  )
}

///|
/// Allocate a new in-memory `NativeSpan` (`new Tracer.NativeSpan(...)`), returning `@Effect.Span`.
///
/// - **Upstream**: `effect/Tracer.NativeSpan`
pub fn native_span(
  name : String,
  parent? : @Effect.AnySpan,
  annotations? : @Effect.Context,
  start_time? : Int64,
  kind~ : SpanKind = Internal,
  sampled~ : Bool = true,
) -> @Effect.Span {
  ffi_native_span_new(
    build_span_options_js(
      name, parent, annotations, start_time, kind, false, sampled,
    ),
  ).cast()
}

///|
/// Create a new `@Effect.Span` using this `Tracer` (`tracer.span(options)`).
///
/// - **Upstream**: `effect/Tracer.Tracer.span`
pub fn Tracer::span(
  self : Tracer,
  name : String,
  parent? : @Effect.AnySpan,
  annotations? : @Effect.Context,
  start_time? : Int64,
  kind~ : SpanKind = Internal,
  root~ : Bool = false,
  sampled~ : Bool = true,
) -> @Effect.Span {
  ffi_tracer_span(
    self,
    build_span_options_js(
      name, parent, annotations, start_time, kind, root, sampled,
    ),
  ).cast()
}

///|
/// Return the optional synchronous fiber-context runner attached to `self` (`tracer.context`),
/// or `None` when this tracer does not define one.
///
/// - **Upstream**: `effect/Tracer.Tracer.context`
pub fn Tracer::context(self : Tracer) -> ((() -> Unit) -> Unit)? {
  let raw = ffi_tracer_context(self)
  if @ffi.ffi_is_nullish(raw) {
    None
  } else {
    Some(fn(run) { ffi_tracer_run_in_context(raw, run) })
  }
}

///|
fn map_pairs_opt(map : Map[String, String]?) -> (FixedArray[@ffi.Js], Bool) {
  match map {
    Some(m) => {
      let pairs : Array[@ffi.Js] = []
      for k, v in m {
        pairs.push(@ffi.ffi_pair(@ffi.js(k), @ffi.js(v)))
      }
      (FixedArray::from_array(pairs), true)
    }
    None => (FixedArray::make(0, @ffi.js("")), false)
  }
}

///|
/// Build an `@Http.RouterLayer` mounting the OTLP HTTP proxy routes from OpenTelemetry
/// environment configuration (`OtlpProxy.layerFromConfig`), requiring `@Http.HasHttpClient` in `RIn`.
///
/// - **Upstream**: `effect/observability/OtlpProxy.layerFromConfig`
pub fn[E, RIn : @Http.HasHttpClient] otlp_proxy_router_layer_from_config(
  prefix? : String,
  headers? : Map[String, String],
  timeout? : @Effect.Duration,
  signals? : ArrayView[String],
) -> @Http.RouterLayer[E, RIn] {
  let _h : (RIn) -> @Effect.Provided[@Http.HttpClient] = @Http.HasHttpClient::http_client_cap
  ignore(_h)
  let (header_pairs, has_headers) = map_pairs_opt(headers)
  let timeout_js = match timeout {
    Some(d) => @ffi.js(d)
    None => @ffi.ffi_undefined()
  }
  let (sig_arr, has_signals) = match signals {
    Some(xs) => (FixedArray::makei(xs.length(), fn(i) { xs[i] }), true)
    None => (FixedArray::make(0, ""), false)
  }
  @Http.RouterLayer::from_layer_unchecked(
    @Effect.unsafe_layer_from_js(
      ffi_otlp_proxy_layer_from_config(
        ffi_otlp_proxy_from_config_opts(
          prefix, header_pairs, has_headers, timeout_js, sig_arr, has_signals,
        ),
      ),
    ),
  )
}
