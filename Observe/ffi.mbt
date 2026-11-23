// ---- Clock & TestClock ----------------------------------------------------------

///|
#module("effect/Clock")
extern "js" fn ffi_clock_with(f : (@ffi.Js) -> @ffi.Js) -> @ffi.Js = "clockWith"

///|
extern "js" fn ffi_clock_millis(clock : @ffi.Js) -> @ffi.Js =
  #| (clock) => clock.currentTimeMillis

///|
extern "js" fn ffi_clock_mono_nanos(clock : @ffi.Js) -> @ffi.Js =
  #| (clock) => clock.monotonicTimeNanos

///|
extern "js" fn ffi_nanos_to_millis(ns : @ffi.Js) -> Double =
  #| (ns) => Number(ns) / 1e6

///|
extern "js" fn ffi_constant_clock(
  millis : Double,
  succeed : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js =
  #| (millis, succeed) => {
  #|   const ns = BigInt(Math.trunc(millis)) * 1000000n;
  #|   const unit = succeed(undefined);
  #|   return {
  #|     currentTimeMillisUnsafe: () => millis,
  #|     currentTimeMillis: succeed(millis),
  #|     currentTimeNanosUnsafe: () => ns,
  #|     currentTimeNanos: succeed(ns),
  #|     monotonicTimeNanosUnsafe: () => ns,
  #|     monotonicTimeNanos: succeed(ns),
  #|     sleep: () => unit,
  #|   };
  #| }

// ---- OTLP -----------------------------------------------------------------------

///|
#module("effect/observability/Otlp")
extern "js" fn ffi_otlp_layer_json(options : @ffi.Js) -> @ffi.Js = "layerJson"

///|
extern "js" fn ffi_otlp_opts(
  base_url : String,
  service_name : String?,
  service_version : String?,
  header_pairs : FixedArray[@ffi.Js],
  has_headers : Bool,
) -> @ffi.Js =
  #| (baseUrl, serviceName, serviceVersion, headerPairs, hasHeaders) => {
  #|   const opts = { baseUrl };
  #|   if (serviceName !== undefined || serviceVersion !== undefined) {
  #|     opts.resource = {};
  #|     if (serviceName !== undefined) opts.resource.serviceName = serviceName;
  #|     if (serviceVersion !== undefined) opts.resource.serviceVersion = serviceVersion;
  #|   }
  #|   if (hasHeaders) opts.headers = Object.fromEntries(headerPairs);
  #|   return opts;
  #| }

// ---- Logger ---------------------------------------------------------------------

///|
#module("effect/Effect")
extern "js" fn ffi_log(msg : String) -> @ffi.Js = "log"

///|
#module("effect/Effect")
extern "js" fn ffi_log_trace(msg : String) -> @ffi.Js = "logTrace"

///|
#module("effect/Effect")
extern "js" fn ffi_log_debug(msg : String) -> @ffi.Js = "logDebug"

///|
#module("effect/Effect")
extern "js" fn ffi_log_info(msg : String) -> @ffi.Js = "logInfo"

///|
#module("effect/Effect")
extern "js" fn ffi_log_warning(msg : String) -> @ffi.Js = "logWarning"

///|
#module("effect/Effect")
extern "js" fn ffi_log_error(msg : String) -> @ffi.Js = "logError"

///|
#module("effect/Effect")
extern "js" fn ffi_log_fatal(msg : String) -> @ffi.Js = "logFatal"

///|
#module("effect/Effect")
extern "js" fn ffi_annotate_logs(
  eff : @ffi.Js,
  key : String,
  value : String,
) -> @ffi.Js = "annotateLogs"

///|
#module("effect/Effect")
extern "js" fn ffi_with_log_span(eff : @ffi.Js, label : String) -> @ffi.Js = "withLogSpan"

///|
#module("effect/Logger")
extern "js" fn ffi_logger_make(on_log : (@ffi.Js) -> Unit) -> @ffi.Js = "make"

///|
#module("effect/Logger")
extern "js" fn ffi_logger_layer(
  loggers : FixedArray[@ffi.Js],
  options : @ffi.Js,
) -> @ffi.Js = "layer"

///|
extern "js" fn ffi_logger_layer_opts(merge : Bool) -> @ffi.Js =
  #| (mergeWithExisting) => ({ mergeWithExisting })

///|
extern "js" fn ffi_log_opt_level(o : @ffi.Js) -> String =
  #| (o) => String(o.logLevel)

///|
extern "js" fn ffi_log_opt_message(o : @ffi.Js) -> String =
  #| (o) => Array.isArray(o.message) ? o.message.map(String).join(" ") : String(o.message)

///|
extern "js" fn ffi_log_opt_timestamp(o : @ffi.Js) -> Double =
  #| (o) => o.date.getTime()

// ---- Tracer & Span --------------------------------------------------------------

///|
#module("effect/Effect")
extern "js" fn ffi_with_span(
  eff : @ffi.Js,
  name : String,
  options : @ffi.Js,
) -> @ffi.Js = "withSpan"

///|
#module("effect/Effect")
extern "js" fn ffi_annotate_current_span(
  key : String,
  value : String,
) -> @ffi.Js = "annotateCurrentSpan"

///|
#module("effect/Tracer")
extern "js" fn ffi_tracer_make(impl_ : @ffi.Js) -> @ffi.Js = "make"

///|
extern "js" fn ffi_span_options(
  kind : String?,
  attr_pairs : FixedArray[@ffi.Js],
  has_attrs : Bool,
) -> @ffi.Js =
  #| (kind, attrPairs, hasAttrs) => {
  #|   const opts = {};
  #|   if (kind !== undefined) opts.kind = kind;
  #|   if (hasAttrs) opts.attributes = Object.fromEntries(attrPairs);
  #|   return opts;
  #| }

///|
extern "js" fn ffi_tracer_impl(
  empty_ctx : () -> @ffi.Js,
  on_span : (@ffi.Js) -> Unit,
) -> @ffi.Js =
  #| (emptyCtx, onSpan) => {
  #|   let seq = 0;
  #|   return {
  #|     span(options) {
  #|       const id = String(++seq);
  #|       const parent = options.parent;
  #|       const traceId = (parent && parent._tag === "Some") ? parent.value.traceId : "trace-" + id;
  #|       const attributes = new Map(options.attributes ? Object.entries(options.attributes) : []);
  #|       const links = options.links ? Array.from(options.links) : [];
  #|       let status = { _tag: "Started", startTime: options.startTime };
  #|       const s = {
  #|         _tag: "Span",
  #|         name: options.name,
  #|         spanId: "span-" + id,
  #|         traceId,
  #|         parent,
  #|         annotations: options.annotations ?? emptyCtx(),
  #|         get status() { return status; },
  #|         attributes,
  #|         links,
  #|         sampled: options.sampled !== false,
  #|         kind: options.kind ?? "internal",
  #|         end(endTime, exit) {
  #|           if (status._tag === "Started") status = { _tag: "Ended", startTime: status.startTime, endTime, exit };
  #|         },
  #|         attribute(k, v) { if (status._tag === "Started") attributes.set(k, v); },
  #|         event() {},
  #|         addLinks(ls) { if (status._tag === "Started") links.push(...ls); },
  #|       };
  #|       onSpan(s);
  #|       return s;
  #|     }
  #|   };
  #| }

///|
#module("effect/Context")
extern "js" fn ffi_ctx_empty() -> @ffi.Js = "empty"

///|
extern "js" fn ffi_span_attr_entries(
  span : @ffi.Js,
) -> FixedArray[FixedArray[String]] =
  #| (span) => Array.from(span.attributes.entries(), ([k, v]) => [String(k), String(v)])

// ---- Metric ---------------------------------------------------------------------

///|
#module("effect/Metric")
extern "js" fn ffi_metric_counter(name : String, options : @ffi.Js) -> @ffi.Js = "counter"

///|
#module("effect/Metric")
extern "js" fn ffi_metric_gauge(name : String, options : @ffi.Js) -> @ffi.Js = "gauge"

///|
#module("effect/Metric")
extern "js" fn ffi_metric_histogram(
  name : String,
  options : @ffi.Js,
) -> @ffi.Js = "histogram"

///|
#module("effect/Metric")
extern "js" fn ffi_metric_frequency(
  name : String,
  options : @ffi.Js,
) -> @ffi.Js = "frequency"

///|
#module("effect/Metric")
extern "js" fn ffi_metric_update(metric : @ffi.Js, input : @ffi.Js) -> @ffi.Js = "update"

///|
#module("effect/Metric")
extern "js" fn ffi_metric_modify(metric : @ffi.Js, input : @ffi.Js) -> @ffi.Js = "modify"

///|
#module("effect/Metric")
extern "js" fn ffi_metric_value(metric : @ffi.Js) -> @ffi.Js = "value"

///|
extern "js" fn ffi_counter_opts(
  description : String?,
  incremental : Bool,
) -> @ffi.Js =
  #| (description, incremental) => ({ description, incremental })

///|
extern "js" fn ffi_desc_opts(description : String?) -> @ffi.Js =
  #| (description) => ({ description })

///|
extern "js" fn ffi_histogram_opts(
  boundaries : FixedArray[Double],
  description : String?,
) -> @ffi.Js =
  #| (boundaries, description) => ({ boundaries, description })

///|
extern "js" fn ffi_new_map() -> @ffi.Js =
  #| () => new Map()

///|
extern "js" fn ffi_map_get_int(map : @ffi.Js, key : String) -> Int32 =
  #| (map, key) => (map.get(key) ?? 0) | 0

///|
#module("effect/observability/PrometheusMetrics")
extern "js" fn ffi_prometheus_format(options : @ffi.Js) -> @ffi.Js = "format"

///|
extern "js" fn ffi_prometheus_opts(prefix : String?) -> @ffi.Js =
  #| (prefix) => (prefix === undefined ? undefined : { prefix })
