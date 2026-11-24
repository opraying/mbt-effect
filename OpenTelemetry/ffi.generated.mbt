// Generated FFI declarations by scripts/gen-effect.mjs for OpenTelemetry. Do not edit.

///|
extern "js" fn ffi_opts_node_sdk_config(shutdown_timeout : @ffi.Js) -> @ffi.Js =
  #| (shutdownTimeout) => {
  #|   const _o = {};
  #|   if (shutdownTimeout !== undefined) _o["shutdownTimeout"] = shutdownTimeout;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_node_sdk_layer_tracer_provider_load(
  processor : @ffi.Js,
  config : @ffi.Js,
) -> @ffi.Js =
  #| (processor, config) => import("@effect/opentelemetry/NodeSdk").then((m) => m.layerTracerProvider(processor, config))

///|
extern "js" fn ffi_node_sdk_layer_load(evaluate : () -> @ffi.Js) -> @ffi.Js =
  #| (evaluate) => import("@effect/opentelemetry/NodeSdk").then((m) => m.layer(evaluate))

///|
extern "js" fn ffi_node_sdk_layer_empty() -> @ffi.Js =
  #| () => import("@effect/opentelemetry/NodeSdk").then((m) => m.layerEmpty)

///|
extern "js" fn ffi_otel_logger_log_level_to_severity_number_run(
  level : @ffi.Js,
) -> @ffi.Js =
  #| (level) => import("@effect/opentelemetry/OtelLogger").then((m) => m.logLevelToSeverityNumber(level))

///|
extern "js" fn ffi_opts_otel_logger_options(
  merge_with_existing : @ffi.Js,
) -> @ffi.Js =
  #| (mergeWithExisting) => {
  #|   const _o = {};
  #|   if (mergeWithExisting !== undefined) _o["mergeWithExisting"] = mergeWithExisting;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_otel_logger_layer_load(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/opentelemetry/OtelLogger").then((m) => m.layer(options))

///|
extern "js" fn ffi_otel_logger_layer_logger_provider_load(
  processor : @ffi.Js,
  config : @ffi.Js,
) -> @ffi.Js =
  #| (processor, config) => import("@effect/opentelemetry/OtelLogger").then((m) => m.layerLoggerProvider(processor, config))

///|
extern "js" fn ffi_otel_metrics_make_producer_run(
  temporality : @ffi.Js,
) -> @ffi.Js =
  #| (temporality) => import("@effect/opentelemetry/OtelMetrics").then((m) => m.makeProducer(temporality))

///|
extern "js" fn ffi_otel_metrics_register_producer_run(
  self_ : @ffi.Js,
  metric_reader : () -> @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (arg_self, metricReader, options) => import("@effect/opentelemetry/OtelMetrics").then((m) => m.registerProducer(arg_self, metricReader, options))

///|
extern "js" fn ffi_opts_otel_metrics_options(
  shutdown_timeout : @ffi.Js,
  temporality : @ffi.Js,
) -> @ffi.Js =
  #| (shutdownTimeout, temporality) => {
  #|   const _o = {};
  #|   if (shutdownTimeout !== undefined) _o["shutdownTimeout"] = shutdownTimeout;
  #|   if (temporality !== undefined) _o["temporality"] = temporality;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_otel_metrics_layer_load(
  evaluate : () -> @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (evaluate, options) => import("@effect/opentelemetry/OtelMetrics").then((m) => m.layer(evaluate, options))

///|
extern "js" fn ffi_opts_otel_tracer_options(
  trace_id : @ffi.Js,
  span_id : @ffi.Js,
  trace_flags : @ffi.Js,
  trace_state : @ffi.Js,
) -> @ffi.Js =
  #| (traceId, spanId, traceFlags, traceState) => {
  #|   const _o = {};
  #|   if (traceId !== undefined) _o["traceId"] = traceId;
  #|   if (spanId !== undefined) _o["spanId"] = spanId;
  #|   if (traceFlags !== undefined) _o["traceFlags"] = traceFlags;
  #|   if (traceState !== undefined) _o["traceState"] = traceState;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_otel_tracer_make_external_span_run(
  options : @ffi.Js,
) -> @ffi.Js =
  #| (options) => import("@effect/opentelemetry/OtelTracer").then((m) => m.makeExternalSpan(options))

///|
extern "js" fn ffi_otel_tracer_layer_global_provider() -> @ffi.Js =
  #| () => import("@effect/opentelemetry/OtelTracer").then((m) => m.layerGlobalProvider)

///|
extern "js" fn ffi_otel_tracer_layer_tracer() -> @ffi.Js =
  #| () => import("@effect/opentelemetry/OtelTracer").then((m) => m.layerTracer)

///|
extern "js" fn ffi_otel_tracer_layer_global_tracer() -> @ffi.Js =
  #| () => import("@effect/opentelemetry/OtelTracer").then((m) => m.layerGlobalTracer)

///|
extern "js" fn ffi_otel_tracer_layer_global() -> @ffi.Js =
  #| () => import("@effect/opentelemetry/OtelTracer").then((m) => m.layerGlobal)

///|
extern "js" fn ffi_otel_tracer_layer_without_otel_tracer() -> @ffi.Js =
  #| () => import("@effect/opentelemetry/OtelTracer").then((m) => m.layerWithoutOtelTracer)

///|
extern "js" fn ffi_otel_tracer_layer() -> @ffi.Js =
  #| () => import("@effect/opentelemetry/OtelTracer").then((m) => m.layer)

///|
extern "js" fn ffi_otel_tracer_with_span_context_run(
  self_ : @ffi.Js,
  span_context : @ffi.Js,
) -> @ffi.Js =
  #| (arg_self, spanContext) => import("@effect/opentelemetry/OtelTracer").then((m) => m.withSpanContext(arg_self, spanContext))

///|
extern "js" fn ffi_opts_resource_config(
  service_name : @ffi.Js,
  service_version : @ffi.Js,
  attributes : @ffi.Js,
) -> @ffi.Js =
  #| (serviceName, serviceVersion, attributes) => {
  #|   const _o = {};
  #|   if (serviceName !== undefined) _o["serviceName"] = serviceName;
  #|   if (serviceVersion !== undefined) _o["serviceVersion"] = serviceVersion;
  #|   if (attributes !== undefined) _o["attributes"] = attributes;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_resource_layer_load(config : @ffi.Js) -> @ffi.Js =
  #| (config) => import("@effect/opentelemetry/Resource").then((m) => m.layer(config))

///|
extern "js" fn ffi_resource_config_to_attributes_run(
  options : @ffi.Js,
) -> @ffi.Js =
  #| (options) => import("@effect/opentelemetry/Resource").then((m) => m.configToAttributes(options))

///|
extern "js" fn ffi_resource_layer_from_env_load(
  additional_attributes : @ffi.Js,
) -> @ffi.Js =
  #| (additionalAttributes) => import("@effect/opentelemetry/Resource").then((m) => m.layerFromEnv(additionalAttributes))

///|
extern "js" fn ffi_resource_layer_empty() -> @ffi.Js =
  #| () => import("@effect/opentelemetry/Resource").then((m) => m.layerEmpty)

///|
extern "js" fn ffi_web_sdk_layer_tracer_provider_load(
  processor : @ffi.Js,
  config : @ffi.Js,
) -> @ffi.Js =
  #| (processor, config) => import("@effect/opentelemetry/WebSdk").then((m) => m.layerTracerProvider(processor, config))

///|
extern "js" fn ffi_web_sdk_layer_load(evaluate : () -> @ffi.Js) -> @ffi.Js =
  #| (evaluate) => import("@effect/opentelemetry/WebSdk").then((m) => m.layer(evaluate))
