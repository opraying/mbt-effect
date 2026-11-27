// expect: ok
// Stage 2 @effect/* curated capabilities infer cleanly across PlatformNode,
// PlatformBrowser, OpenTelemetry, AiOpenai, and AtomReact.

///|
fn stage2_capabilities_infer(
  hooks : @AtomReact.ReactHooks,
  counter : @Atom.Atom[Int32, Int32],
) -> (
  @Effect.Layer[
    @PlatformNode.NodeHttpTestEnv,
    @Effect.UpstreamError,
    @Effect.NoEnv,
  ],
  @Effect.Layer[
    @PlatformBrowser.BrowserAppServices,
    @Effect.NoError,
    @Effect.NoEnv,
  ],
  @Effect.Layer[
    @Effect.Provided[@OpenTelemetry.Resource],
    @Effect.UpstreamError,
    @Effect.NoEnv,
  ],
  @Effect.Layer[
    @Effect.Provided[@Ai.DecisionModel],
    @Effect.NoError,
    @Effect.Provided[@Http.HttpClient],
  ],
  (Int32, (Int32) -> Unit),
) {
  (
    @PlatformNode.http_server_test_layer(),
    @PlatformBrowser.app_services_layer(),
    @OpenTelemetry.node_sdk_service_layer(service_name="svc"),
    @AiOpenai.decision_layer("gpt-4o-mini"),
    hooks.use_atom(counter),
  )
}
