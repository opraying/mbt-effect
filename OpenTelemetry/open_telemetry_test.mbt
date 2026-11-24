///|
test "OpenTelemetry: typed Layer and Effect construction is lazy" {
  let resource_layer : @Effect.Layer[
    @Effect.NoEnv,
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @OpenTelemetry.resource_layer_empty()
  let tracer_layer : @Effect.Layer[
    @Effect.NoEnv,
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @OpenTelemetry.otel_tracer_layer().provide(
    @OpenTelemetry.otel_tracer_layer_global_provider(),
  )
  let logger_layer : @Effect.Layer[
    @Effect.NoEnv,
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @OpenTelemetry.otel_logger_layer()
  let sdk_empty : @Effect.Layer[@Effect.NoEnv, @Effect.NoError, @Effect.NoEnv] = @OpenTelemetry.node_sdk_layer_empty()

  let combined = resource_layer.merge3(tracer_layer, logger_layer, fn(_, _, _) {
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
  )

  let ok : @Effect.Effect[String, @Effect.NoError, @Effect.NoEnv] = @Effect.succeed(
    "ok",
  )
  assert_eq(ok.run_sync(), "ok")
}
