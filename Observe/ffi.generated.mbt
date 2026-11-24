// Generated FFI declarations by scripts/gen-effect.mjs for Observe. Do not edit.

///|
#module("effect/LogLevel")
extern "js" fn ffi_log_level_order(self_ : @ffi.Js, that : @ffi.Js) -> Ordering = "Order"

///|
#module("effect/LogLevel")
extern "js" fn ffi_log_level_equivalence(
  self_ : @ffi.Js,
  that : @ffi.Js,
) -> Bool = "Equivalence"

///|
#module("effect/LogLevel")
extern "js" fn ffi_log_level_get_ordinal(self_ : @ffi.Js) -> Double = "getOrdinal"

///|
#module("effect/LogLevel")
extern "js" fn ffi_log_level_is_greater_than(
  self_ : @ffi.Js,
  that : @ffi.Js,
) -> Bool = "isGreaterThan"

///|
#module("effect/LogLevel")
extern "js" fn ffi_log_level_is_greater_than_or_equal_to(
  self_ : @ffi.Js,
  that : @ffi.Js,
) -> Bool = "isGreaterThanOrEqualTo"

///|
#module("effect/LogLevel")
extern "js" fn ffi_log_level_is_less_than(
  self_ : @ffi.Js,
  that : @ffi.Js,
) -> Bool = "isLessThan"

///|
#module("effect/LogLevel")
extern "js" fn ffi_log_level_is_less_than_or_equal_to(
  self_ : @ffi.Js,
  that : @ffi.Js,
) -> Bool = "isLessThanOrEqualTo"

///|
#module("effect/LogLevel")
extern "js" fn ffi_log_level_is_enabled(self_ : @ffi.Js) -> @ffi.Js = "isEnabled"

///|
#module("effect/Logger")
extern "js" fn ffi_logger_is_logger(u : @ffi.Js) -> Bool = "isLogger"

///|
#module("effect/Logger")
extern "js" fn ffi_logger_map(
  self_ : Logger,
  f : (@ffi.Js) -> @ffi.Js,
) -> Logger = "map"

///|
#module("effect/Logger")
extern "js" fn ffi_logger_with_console_log(self_ : Logger) -> Logger = "withConsoleLog"

///|
#module("effect/Logger")
extern "js" fn ffi_logger_with_console_error(self_ : Logger) -> Logger = "withConsoleError"

///|
#module("effect/Logger")
extern "js" fn ffi_logger_with_leveled_console(self_ : Logger) -> Logger = "withLeveledConsole"

///|
#module("effect/Logger")
extern "js" fn ffi_logger_batched(
  self_ : Logger,
  options : LoggerOptionsHandle,
) -> @ffi.Js = "batched"

///|
extern "js" fn ffi_opts_logger_options(mode : @ffi.Js) -> @ffi.Js =
  #| (mode) => {
  #|   const _o = {};
  #|   if (mode !== undefined) _o["mode"] = mode;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/Logger")
extern "js" fn ffi_logger_console_pretty(options : @ffi.Js) -> Logger = "consolePretty"

///|
extern "js" fn ffi_opts_logger_options_2(colors : @ffi.Js) -> @ffi.Js =
  #| (colors) => {
  #|   const _o = {};
  #|   if (colors !== undefined) _o["colors"] = colors;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/Logger")
extern "js" fn ffi_logger_console_pretty_browser(options : @ffi.Js) -> Logger = "consolePrettyBrowser"

///|
#module("effect/Logger")
extern "js" fn ffi_logger_console_pretty_tty(options : @ffi.Js) -> Logger = "consolePrettyTty"

///|
extern "js" fn ffi_opts_logger_options_3(
  flag : @ffi.Js,
  mode : @ffi.Js,
  batch_window : @ffi.Js,
) -> @ffi.Js =
  #| (flag, mode, batchWindow) => {
  #|   const _o = {};
  #|   if (flag !== undefined) _o["flag"] = flag;
  #|   if (mode !== undefined) _o["mode"] = mode;
  #|   if (batchWindow !== undefined) _o["batchWindow"] = batchWindow;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/Logger")
extern "js" fn ffi_logger_to_file(
  self_ : Logger,
  path : String,
  options : @ffi.Js,
) -> @ffi.Js = "toFile"

///|
#module("effect/Metric")
extern "js" fn ffi_metric_is_metric(u : @ffi.Js) -> Bool = "isMetric"

///|
#module("effect/Metric")
extern "js" fn ffi_metric_summary(name : String, options : @ffi.Js) -> Summary = "summary"

///|
#module("effect/Metric")
extern "js" fn ffi_metric_summary_with_timestamp(
  name : String,
  options : @ffi.Js,
) -> Summary = "summaryWithTimestamp"

///|
extern "js" fn ffi_opts_metric_options(
  description : @ffi.Js,
  boundaries : @ffi.Js,
) -> @ffi.Js =
  #| (description, boundaries) => {
  #|   const _o = {};
  #|   if (description !== undefined) _o["description"] = description;
  #|   if (boundaries !== undefined) _o["boundaries"] = boundaries;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/Metric")
extern "js" fn ffi_metric_timer(name : String, options : @ffi.Js) -> Histogram = "timer"

///|
#module("effect/Metric")
extern "js" fn ffi_metric_remove(self_ : Metric) -> @ffi.Js = "remove"

///|
#module("effect/Metric")
extern "js" fn ffi_metric_remove_unsafe(
  self_ : Metric,
  context : @ffi.Js,
) -> Unit = "removeUnsafe"

///|
#module("effect/Metric")
extern "js" fn ffi_metric_register_unsafe(
  self_ : Metric,
  context : @ffi.Js,
  hooks : Hooks,
) -> Registration = "registerUnsafe"

///|
#module("effect/Metric")
extern "js" fn ffi_metric_map_input(
  self_ : Metric,
  f : (@ffi.Js, @ffi.Js) -> @ffi.Js,
) -> Metric = "mapInput"

///|
#module("effect/Metric")
extern "js" fn ffi_metric_with_constant_input(
  self_ : Metric,
  input : @ffi.Js,
) -> Metric = "withConstantInput"

///|
#module("effect/Metric")
extern "js" fn ffi_metric_with_attributes(
  self_ : Metric,
  attributes : Attributes,
) -> Metric = "withAttributes"

///|
#module("effect/Metric")
extern "js" fn ffi_metric_snapshot_unsafe(context : @ffi.Js) -> @ffi.Js = "snapshotUnsafe"

///|
#module("effect/Metric")
extern "js" fn ffi_metric_boundaries_from_iterable(
  iterable : @ffi.Js,
) -> @ffi.Js = "boundariesFromIterable"

///|
extern "js" fn ffi_opts_metric_options_2(
  start : @ffi.Js,
  width : @ffi.Js,
  count : @ffi.Js,
) -> @ffi.Js =
  #| (start, width, count) => {
  #|   const _o = {};
  #|   if (start !== undefined) _o["start"] = start;
  #|   if (width !== undefined) _o["width"] = width;
  #|   if (count !== undefined) _o["count"] = count;
  #|   return _o;
  #| }

///|
#module("effect/Metric")
extern "js" fn ffi_metric_linear_boundaries(options : @ffi.Js) -> @ffi.Js = "linearBoundaries"

///|
extern "js" fn ffi_opts_metric_options_3(
  start : @ffi.Js,
  factor : @ffi.Js,
  count : @ffi.Js,
) -> @ffi.Js =
  #| (start, factor, count) => {
  #|   const _o = {};
  #|   if (start !== undefined) _o["start"] = start;
  #|   if (factor !== undefined) _o["factor"] = factor;
  #|   if (count !== undefined) _o["count"] = count;
  #|   return _o;
  #| }

///|
#module("effect/Metric")
extern "js" fn ffi_metric_exponential_boundaries(options : @ffi.Js) -> @ffi.Js = "exponentialBoundaries"

///|
extern "js" fn ffi_metric_enable_runtime_metrics_layer() -> @ffi.Js =
  #| () => import("effect/Metric").then((m) => m.enableRuntimeMetricsLayer)

///|
extern "js" fn ffi_metric_disable_runtime_metrics_layer() -> @ffi.Js =
  #| () => import("effect/Metric").then((m) => m.disableRuntimeMetricsLayer)

///|
#module("effect/Metric")
extern "js" fn ffi_metric_enable_runtime_metrics(self_ : @ffi.Js) -> @ffi.Js = "enableRuntimeMetrics"

///|
#module("effect/Metric")
extern "js" fn ffi_metric_disable_runtime_metrics(self_ : @ffi.Js) -> @ffi.Js = "disableRuntimeMetrics"

///|
extern "js" fn ffi_opts_tracer_options(
  span_id : @ffi.Js,
  trace_id : @ffi.Js,
  sampled : @ffi.Js,
  annotations : @ffi.Js,
) -> @ffi.Js =
  #| (spanId, traceId, sampled, annotations) => {
  #|   const _o = {};
  #|   if (spanId !== undefined) _o["spanId"] = spanId;
  #|   if (traceId !== undefined) _o["traceId"] = traceId;
  #|   if (sampled !== undefined) _o["sampled"] = sampled;
  #|   if (annotations !== undefined) _o["annotations"] = annotations;
  #|   return _o;
  #| }

///|
#module("effect/Tracer")
extern "js" fn ffi_tracer_external_span(options : @ffi.Js) -> ExternalSpan = "externalSpan"

///|
#module("effect/observability/Otlp")
extern "js" fn ffi_otlp_layer(options : @ffi.Js) -> @ffi.Js = "layer"

///|
extern "js" fn ffi_opts_otlp_options(
  logger_exclude_log_spans : @ffi.Js,
  logger_merge_with_existing : @ffi.Js,
) -> @ffi.Js =
  #| (loggerExcludeLogSpans, loggerMergeWithExisting) => {
  #|   const _o = {};
  #|   if (loggerExcludeLogSpans !== undefined) _o["loggerExcludeLogSpans"] = loggerExcludeLogSpans;
  #|   if (loggerMergeWithExisting !== undefined) _o["loggerMergeWithExisting"] = loggerMergeWithExisting;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/observability/Otlp")
extern "js" fn ffi_otlp_layer_from_config(options : @ffi.Js) -> @ffi.Js = "layerFromConfig"

///|
#module("effect/observability/Otlp")
extern "js" fn ffi_otlp_layer_protobuf(options : @ffi.Js) -> @ffi.Js = "layerProtobuf"

///|
extern "js" fn ffi_svc_flusher_register(
  self_ : Flusher,
  run : @ffi.Js,
) -> @ffi.Js =
  #| (self_, run) => self_.register(run)

///|
extern "js" fn ffi_otlp_exporter_layer_flusher() -> @ffi.Js =
  #| () => import("effect/observability/OtlpExporter").then((m) => m.layerFlusher)

///|
#module("effect/observability/OtlpExporter")
extern "js" fn ffi_otlp_exporter_make(options : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/observability/OtlpLogger")
extern "js" fn ffi_otlp_logger_make(options : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/observability/OtlpLogger")
extern "js" fn ffi_otlp_logger_layer(options : @ffi.Js) -> @ffi.Js = "layer"

///|
extern "js" fn ffi_opts_otlp_logger_options(
  headers : @ffi.Js,
  exclude_log_spans : @ffi.Js,
  merge_with_existing : @ffi.Js,
) -> @ffi.Js =
  #| (headers, excludeLogSpans, mergeWithExisting) => {
  #|   const _o = {};
  #|   if (headers !== undefined) _o["headers"] = headers;
  #|   if (excludeLogSpans !== undefined) _o["excludeLogSpans"] = excludeLogSpans;
  #|   if (mergeWithExisting !== undefined) _o["mergeWithExisting"] = mergeWithExisting;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/observability/OtlpLogger")
extern "js" fn ffi_otlp_logger_layer_from_config(options : @ffi.Js) -> @ffi.Js = "layerFromConfig"

///|
#module("effect/observability/OtlpMetrics")
extern "js" fn ffi_otlp_metrics_make(options : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/observability/OtlpMetrics")
extern "js" fn ffi_otlp_metrics_layer(options : @ffi.Js) -> @ffi.Js = "layer"

///|
extern "js" fn ffi_opts_otlp_metrics_options(headers : @ffi.Js) -> @ffi.Js =
  #| (headers) => {
  #|   const _o = {};
  #|   if (headers !== undefined) _o["headers"] = headers;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/observability/OtlpMetrics")
extern "js" fn ffi_otlp_metrics_layer_from_config(options : @ffi.Js) -> @ffi.Js = "layerFromConfig"

///|
#module("effect/observability/OtlpProxy")
extern "js" fn ffi_otlp_proxy_make(options : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/observability/OtlpProxy")
extern "js" fn ffi_otlp_proxy_layer(options : @ffi.Js) -> @ffi.Js = "layer"

///|
extern "js" fn ffi_opts_otlp_proxy_options(
  headers : @ffi.Js,
  max_body_size : @ffi.Js,
  timeout : @ffi.Js,
  prefix : @ffi.Js,
) -> @ffi.Js =
  #| (headers, maxBodySize, timeout, prefix) => {
  #|   const _o = {};
  #|   if (headers !== undefined) _o["headers"] = headers;
  #|   if (maxBodySize !== undefined) _o["maxBodySize"] = maxBodySize;
  #|   if (timeout !== undefined) _o["timeout"] = timeout;
  #|   if (prefix !== undefined) _o["prefix"] = prefix;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/observability/OtlpProxy")
extern "js" fn ffi_otlp_proxy_layer_from_config(options : @ffi.Js) -> @ffi.Js = "layerFromConfig"

///|
extern "js" fn ffi_opts_otlp_resource_options(
  service_name : @ffi.Js,
  service_version : @ffi.Js,
  attributes : @ffi.Js,
) -> @ffi.Js =
  #| (serviceName, serviceVersion, attributes) => {
  #|   const _o = {};
  #|   if (serviceName !== undefined) _o["serviceName"] = serviceName;
  #|   if (serviceVersion !== undefined) _o["serviceVersion"] = serviceVersion;
  #|   if (attributes !== undefined) _o["attributes"] = attributes;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/observability/OtlpResource")
extern "js" fn ffi_otlp_resource_make(options : @ffi.Js) -> Resource = "make"

///|
#module("effect/observability/OtlpResource")
extern "js" fn ffi_otlp_resource_from_config(options : @ffi.Js) -> @ffi.Js = "fromConfig"

///|
#module("effect/observability/OtlpResource")
extern "js" fn ffi_otlp_resource_service_name_unsafe(
  resource : Resource,
) -> String = "serviceNameUnsafe"

///|
#module("effect/observability/OtlpResource")
extern "js" fn ffi_otlp_resource_entries_to_attributes(
  entries : @ffi.Js,
) -> @ffi.Js = "entriesToAttributes"

///|
#module("effect/observability/OtlpResource")
extern "js" fn ffi_otlp_resource_unknown_to_attribute_value(
  value : @ffi.Js,
) -> AnyValue = "unknownToAttributeValue"

///|
extern "js" fn ffi_svc_otlp_serialization_traces(
  self_ : OtlpSerialization,
  data : TraceData,
) -> @ffi.Js =
  #| (self_, data) => self_.traces(data)

///|
extern "js" fn ffi_svc_otlp_serialization_metrics(
  self_ : OtlpSerialization,
  data : MetricsData,
) -> @ffi.Js =
  #| (self_, data) => self_.metrics(data)

///|
extern "js" fn ffi_svc_otlp_serialization_logs(
  self_ : OtlpSerialization,
  data : LogsData,
) -> @ffi.Js =
  #| (self_, data) => self_.logs(data)

///|
extern "js" fn ffi_otlp_serialization_layer_json() -> @ffi.Js =
  #| () => import("effect/observability/OtlpSerialization").then((m) => m.layerJson)

///|
extern "js" fn ffi_otlp_serialization_layer_protobuf() -> @ffi.Js =
  #| () => import("effect/observability/OtlpSerialization").then((m) => m.layerProtobuf)

///|
#module("effect/observability/OtlpTracer")
extern "js" fn ffi_otlp_tracer_make(options : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/observability/OtlpTracer")
extern "js" fn ffi_otlp_tracer_layer(options : @ffi.Js) -> @ffi.Js = "layer"

///|
#module("effect/observability/OtlpTracer")
extern "js" fn ffi_otlp_tracer_layer_from_config(options : @ffi.Js) -> @ffi.Js = "layerFromConfig"

///|
extern "js" fn ffi_opts_prometheus_metrics_options(
  prefix : @ffi.Js,
  metric_name_mapper : @ffi.Js,
) -> @ffi.Js =
  #| (prefix, metricNameMapper) => {
  #|   const _o = {};
  #|   if (prefix !== undefined) _o["prefix"] = prefix;
  #|   if (metricNameMapper !== undefined) _o["metricNameMapper"] = metricNameMapper;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/observability/PrometheusMetrics")
extern "js" fn ffi_prometheus_metrics_format_unsafe(
  context : @ffi.Js,
  options : @ffi.Js,
) -> String = "formatUnsafe"

///|
#module("effect/observability/PrometheusMetrics")
extern "js" fn ffi_prometheus_metrics_layer_http(options : @ffi.Js) -> @ffi.Js = "layerHttp"

///|
extern "js" fn ffi_get_any_value_string_value(self_ : AnyValue) -> @ffi.Js =
  #| (self_) => self_.stringValue

///|
extern "js" fn ffi_get_any_value_bool_value(self_ : AnyValue) -> @ffi.Js =
  #| (self_) => self_.boolValue

///|
extern "js" fn ffi_get_any_value_double_value(self_ : AnyValue) -> @ffi.Js =
  #| (self_) => self_.doubleValue

///|
extern "js" fn ffi_get_any_value_bytes_value(self_ : AnyValue) -> @ffi.Js =
  #| (self_) => self_.bytesValue

///|
extern "js" fn ffi_get_external_span_tag(self_ : ExternalSpan) -> String =
  #| (self_) => self_._tag

///|
extern "js" fn ffi_get_external_span_span_id(self_ : ExternalSpan) -> String =
  #| (self_) => self_.spanId

///|
extern "js" fn ffi_get_external_span_trace_id(self_ : ExternalSpan) -> String =
  #| (self_) => self_.traceId

///|
extern "js" fn ffi_get_external_span_sampled(self_ : ExternalSpan) -> @ffi.Js =
  #| (self_) => self_.sampled

///|
extern "js" fn ffi_get_external_span_annotations(
  self_ : ExternalSpan,
) -> @ffi.Js =
  #| (self_) => self_.annotations

///|
extern "js" fn ffi_get_key_value_key(self_ : KeyValue) -> String =
  #| (self_) => self_.key

///|
extern "js" fn ffi_get_key_value_value(self_ : KeyValue) -> AnyValue =
  #| (self_) => self_.value

///|
extern "js" fn ffi_get_resource_attributes(self_ : Resource) -> @ffi.Js =
  #| (self_) => self_.attributes

///|
extern "js" fn ffi_get_resource_dropped_attributes_count(
  self_ : Resource,
) -> @ffi.Js =
  #| (self_) => self_.droppedAttributesCount
