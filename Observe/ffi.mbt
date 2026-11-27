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

///|
extern "js" fn ffi_native_tracer_singleton() -> @ffi.Js =
  #| () => {
  #|   const req = typeof require === "function"
  #|     ? require
  #|     : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   return req("effect/Tracer").nativeTracer;
  #| }

///|
extern "js" fn ffi_flusher_flush(flusher : @ffi.Js) -> @ffi.Js =
  #| (flusher) => flusher.flush

///|
#module("effect/Logger")
extern "js" fn ffi_logger_make_ret(on_log : (@ffi.Js) -> @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/Logger")
extern "js" fn ffi_logger_batched_curated(
  logger : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "batched"

///|
extern "js" fn ffi_logger_batched_opts(
  window : @ffi.Js,
  flush : (FixedArray[String]) -> @ffi.Js,
) -> @ffi.Js =
  #| (window, flush) => ({
  #|   window,
  #|   flush: (msgs) => flush(Array.from(msgs, (m) => (m === undefined ? "" : String(m)))),
  #| })

///|
extern "js" fn ffi_attrs_from_pairs(pairs : FixedArray[@ffi.Js]) -> @ffi.Js =
  #| (pairs) => Object.fromEntries(pairs)

///|
#module("effect/Metric")
extern "js" fn ffi_metric_summary_curated(
  name : String,
  options : @ffi.Js,
) -> @ffi.Js = "summary"

///|
extern "js" fn ffi_summary_opts(
  max_age : @ffi.Js,
  max_size : Int32,
  quantiles : FixedArray[Double],
  description : String?,
) -> @ffi.Js =
  #| (maxAge, maxSize, quantiles, description) => {
  #|   const opts = { maxAge, maxSize, quantiles };
  #|   if (description !== undefined) opts.description = description;
  #|   return opts;
  #| }

///|
extern "js" fn ffi_summary_quantiles(st : @ffi.Js) -> FixedArray[@ffi.Js] =
  #| (st) => Array.from(st.quantiles)

///|
#module("effect/observability/OtlpProxy")
extern "js" fn ffi_otlp_proxy_layer_curated(options : @ffi.Js) -> @ffi.Js = "layer"

///|
extern "js" fn ffi_otlp_proxy_opts(
  base_url : String,
  prefix : String?,
  header_pairs : FixedArray[@ffi.Js],
  has_headers : Bool,
) -> @ffi.Js =
  #| (baseUrl, prefix, headerPairs, hasHeaders) => {
  #|   const opts = { baseUrl };
  #|   if (prefix !== undefined) opts.prefix = prefix;
  #|   if (hasHeaders) opts.headers = Object.fromEntries(headerPairs);
  #|   return opts;
  #| }

///|
#module("effect/observability/PrometheusMetrics")
extern "js" fn ffi_prometheus_layer_http_curated(options : @ffi.Js) -> @ffi.Js = "layerHttp"

///|
extern "js" fn ffi_prometheus_http_opts(
  path : String?,
  prefix : String?,
) -> @ffi.Js =
  #| (path, prefix) => {
  #|   const opts = {};
  #|   if (path !== undefined) opts.path = path;
  #|   if (prefix !== undefined) opts.prefix = prefix;
  #|   return opts;
  #| }

///|
extern "js" fn ffi_clock_millis_unsafe(clock : @ffi.Js) -> Double =
  #| (c) => Number(c.currentTimeMillisUnsafe())

///|
extern "js" fn ffi_clock_sleep(clock : @ffi.Js, duration : @ffi.Js) -> @ffi.Js =
  #| (c, d) => c.sleep(d)

///|
extern "js" fn ffi_metric_dump() -> @ffi.Js =
  #| () => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   return req("effect/Metric").dump;
  #| }

///|
extern "js" fn ffi_metric_snapshot() -> @ffi.Js =
  #| () => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   return req("effect/Metric").snapshot;
  #| }

///|
extern "js" fn ffi_clock_current_nanos(clock : @ffi.Js) -> @ffi.Js =
  #| (clock) => clock.currentTimeNanos

///|
extern "js" fn ffi_bigint_to_u64_js(ns : @ffi.Js) -> @ffi.Js =
  #| (ns) => BigInt.asUintN(64, ns)

///|
extern "js" fn ffi_clock_nanos_unsafe(clock : @ffi.Js) -> @ffi.Js =
  #| (c) => BigInt.asUintN(64, c.currentTimeNanosUnsafe())

///|
extern "js" fn ffi_clock_mono_nanos_unsafe(clock : @ffi.Js) -> @ffi.Js =
  #| (c) => BigInt.asUintN(64, c.monotonicTimeNanosUnsafe())

///|
extern "js" fn ffi_observe_mod_const(
  mod_name : String,
  export_name : String,
) -> @ffi.Js =
  #| (modName, exportName) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   return req(modName)[exportName];
  #| }

///|
extern "js" fn ffi_log_level_values() -> FixedArray[String] =
  #| () => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   return Array.from(req("effect/LogLevel").values, String);
  #| }

///|
extern "js" fn ffi_metric_id(m : Metric) -> String =
  #| (m) => String(m.id)

///|
extern "js" fn ffi_metric_type(m : Metric) -> String =
  #| (m) => String(m.type)

///|
extern "js" fn ffi_metric_description(m : Metric) -> @ffi.Js =
  #| (m) => m.description

///|
extern "js" fn ffi_metric_attributes(m : Metric) -> @ffi.Js =
  #| (m) => m.attributes

///|
extern "js" fn ffi_metric_value_unsafe(m : Metric, ctx : @ffi.Js) -> @ffi.Js =
  #| (m, ctx) => {
  #|   const s = m.valueUnsafe(ctx);
  #|   if (s && s.occurrences instanceof Map) {
  #|     return { ...s, occurrences: Object.fromEntries(s.occurrences) };
  #|   }
  #|   return s;
  #| }

///|
extern "js" fn ffi_metric_update_unsafe(
  m : Metric,
  input : @ffi.Js,
  ctx : @ffi.Js,
) -> Unit =
  #| (m, input, ctx) => { m.updateUnsafe(input, ctx); }

///|
extern "js" fn ffi_metric_modify_unsafe(
  m : Metric,
  input : @ffi.Js,
  ctx : @ffi.Js,
) -> Unit =
  #| (m, input, ctx) => { m.modifyUnsafe(input, ctx); }

///|
extern "js" fn ffi_now_nanos_bigint() -> @ffi.Js =
  #| () => BigInt(Date.now()) * 1000000n

///|
extern "js" fn ffi_tracer_span_opts(
  name : String,
  parent : @ffi.Js,
  annotations : @ffi.Js,
  start_time : @ffi.Js,
  kind : String,
  root : Bool,
  sampled : Bool,
) -> @ffi.Js =
  #| (name, parent, annotations, startTime, kind, root, sampled) => ({
  #|   name,
  #|   parent,
  #|   annotations,
  #|   links: [],
  #|   startTime,
  #|   kind,
  #|   root,
  #|   sampled,
  #| })

///|
extern "js" fn ffi_tracer_span(tracer : Tracer, options : @ffi.Js) -> @ffi.Js =
  #| (tracer, options) => tracer.span(options)

///|
extern "js" fn ffi_native_span_new(options : @ffi.Js) -> @ffi.Js =
  #| (options) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   const { NativeSpan } = req("effect/Tracer");
  #|   return new NativeSpan(options);
  #| }

///|
extern "js" fn ffi_tracer_context(tracer : Tracer) -> @ffi.Js =
  #| (tracer) => typeof tracer.context === "function" ? tracer.context : undefined

///|
extern "js" fn ffi_tracer_run_in_context(
  ctx_fn : @ffi.Js,
  f : () -> Unit,
) -> Unit =
  #| (ctxFn, f) => {
  #|   const prim = { ["~effect/Effect/evaluate"]: (_fiber) => { f(); return undefined; } };
  #|   ctxFn(prim, undefined);
  #| }

///|
#module("effect/observability/OtlpProxy")
extern "js" fn ffi_otlp_proxy_layer_from_config(options : @ffi.Js) -> @ffi.Js = "layerFromConfig"

///|
extern "js" fn ffi_otlp_proxy_from_config_opts(
  prefix : String?,
  header_pairs : FixedArray[@ffi.Js],
  has_headers : Bool,
  timeout : @ffi.Js,
  signals : FixedArray[String],
  has_signals : Bool,
) -> @ffi.Js =
  #| (prefix, headerPairs, hasHeaders, timeout, signals, hasSignals) => {
  #|   const opts = {};
  #|   if (prefix !== undefined) opts.prefix = prefix;
  #|   if (hasHeaders) opts.headers = Object.fromEntries(headerPairs);
  #|   if (timeout !== undefined) opts.timeout = timeout;
  #|   if (hasSignals) opts.signals = signals;
  #|   return Object.keys(opts).length ? opts : undefined;
  #| }
