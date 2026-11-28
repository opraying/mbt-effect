///|
test "OpenTelemetry: typed Layer and Effect construction is lazy" {
  let resource_layer : @Effect.Layer[
    @Effect.Provided[@OpenTelemetry.Resource],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @OpenTelemetry.resource_layer_empty()
  let tracer_layer : @Effect.Layer[
    @Effect.Provided[@OpenTelemetry.OtelTracer],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @OpenTelemetry.otel_tracer_layer().provide(
    @OpenTelemetry.otel_tracer_layer_global_provider(),
  )
  let logger_layer : @Effect.Layer[
    @Effect.NoEnv,
    @Effect.NoError,
    @Effect.Provided[@OpenTelemetry.OtelLoggerProvider],
  ] = @OpenTelemetry.otel_logger_layer()
  let sdk_empty : @Effect.Layer[@Effect.NoEnv, @Effect.NoError, @Effect.NoEnv] = @OpenTelemetry.node_sdk_layer_empty()
  ignore(logger_layer)

  let combined = resource_layer.merge2(tracer_layer, fn(_, _) {
    @Effect.NoEnv::{ }
  })
  let rt : @Effect.ManagedRuntime[@Effect.NoEnv, @Effect.NoError] = @Effect.ManagedRuntime::make(
    combined.provide(sdk_empty),
  )
  ignore(rt)

  let _producer : @Effect.Effect[
    @OpenTelemetry.MetricProducer,
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @OpenTelemetry.otel_metrics_make_producer()
  let _ext_span : @Effect.Effect[
    @Observe.ExternalSpan,
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @OpenTelemetry.otel_tracer_make_external_span(
    trace_id="0123456789abcdef0123456789abcdef",
    span_id="0123456789abcdef",
    trace_state=(),
  )

  let ok : @Effect.Effect[String, @Effect.NoError, @Effect.NoEnv] = @Effect.succeed(
    "ok",
  )
  assert_eq(ok.run_sync(), "ok")
}

///|
test "OpenTelemetry: curated sdk_config, in_memory_span_processor, and typed Resource layers" {
  let (proc, read_spans) = @OpenTelemetry.in_memory_span_processor()
  assert_eq(read_spans().length(), 0)
  let _cfg : @OpenTelemetry.Configuration = @OpenTelemetry.sdk_config(
    service_name="mbt-app",
    service_version="0.3.13",
    attributes=Map([("env", "test")]),
    span_processor=proc,
  )
  let _res : @Effect.Layer[
    @Effect.Provided[@OpenTelemetry.Resource],
    @Effect.UpstreamError,
    @Effect.NoEnv,
  ] = @OpenTelemetry.resource_service_layer(service_name="mbt-app")
  let _node : @Effect.Layer[
    @Effect.Provided[@OpenTelemetry.Resource],
    @Effect.UpstreamError,
    @Effect.NoEnv,
  ] = @OpenTelemetry.node_sdk_service_layer(
    service_name="mbt-app",
    span_processor=proc,
  )
  let _web : @Effect.Layer[
    @Effect.Provided[@OpenTelemetry.Resource],
    @Effect.UpstreamError,
    @Effect.NoEnv,
  ] = @OpenTelemetry.web_sdk_service_layer(service_name="mbt-web")

  // Simulate OTel SDK v2 span (parentSpanContext.spanId) hitting in_memory_span_processor
  ffi_test_emit_otel_v2_span(proc)
  let spans = read_spans()
  assert_eq(spans.length(), 1)
  assert_eq(spans[0].name, "child-op")
  assert_eq(spans[0].trace_id, "t-123")
  assert_eq(spans[0].span_id, "s-456")
  assert_eq(spans[0].parent_span_id, Some("parent-789"))
  assert_eq(spans[0].status_code, 2)
  assert_eq(spans[0].attributes.get("k"), Some("v"))
}

///|
test "OpenTelemetry: otel_logger_make and otel_tracer_current_otel_span construct lazily" {
  let _logger : @Effect.Effect[
    @Observe.Logger,
    @Effect.NoError,
    @Effect.Provided[@OpenTelemetry.OtelLoggerProvider],
  ] = @OpenTelemetry.otel_logger_make()
  let _span : @Effect.Effect[
    @Schema.Unknown,
    @Effect.NoSuchElementError,
    @Effect.NoEnv,
  ] = @OpenTelemetry.otel_tracer_current_otel_span()
  let _tracer : @Effect.Effect[
    @Observe.Tracer,
    @Effect.NoError,
    @Effect.Provided[@OpenTelemetry.OtelTracer],
  ] = @OpenTelemetry.otel_tracer_make()
  assert_true(true)
}

///|
extern "js" fn ffi_test_emit_otel_v2_span(
  proc : @OpenTelemetry.SpanProcessorHandle,
) -> Unit =
  #| (p) => {
  #|   p.onEnd({
  #|     name: "child-op",
  #|     spanContext: () => ({ traceId: "t-123", spanId: "s-456" }),
  #|     parentSpanContext: { traceId: "t-123", spanId: "parent-789" },
  #|     status: { code: 2 },
  #|     attributes: { k: "v" },
  #|   });
  #| }
