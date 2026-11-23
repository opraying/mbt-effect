///|
/// Install Effect's DevTools telemetry tracer over a WebSocket URL
/// (`DevTools.layerWebSocket`, defaulting to `ws://localhost:34437`).
///
/// - **Upstream**: `effect/devtools/DevTools.layerWebSocket` (`v4.1.5`)
pub fn[E, RIn : @Socket.HasWebSocketConstructor] devtools_websocket_layer(
  url? : String,
) -> @Effect.Layer[@Effect.NoEnv, E, RIn] {
  let _cap : (RIn) -> @Effect.Provided[@Socket.WebSocketConstructor] = @Socket.HasWebSocketConstructor::web_socket_constructor_cap
  @Effect.unsafe_layer_from_js(ffi_devtools_layer_ws(url))
}

///|
/// Install Effect's DevTools telemetry tracer over an existing `@Socket.Socket`
/// in context (`DevTools.layerSocket`).
///
/// - **Upstream**: `effect/devtools/DevTools.layerSocket` (`v4.1.5`)
pub fn[E, RIn : @Socket.HasSocket] devtools_socket_layer_async() -> @Effect.Layer[
  @Effect.NoEnv,
  E,
  RIn,
] {
  let _cap : (RIn) -> @Effect.Provided[@Socket.Socket] = @Socket.HasSocket::socket_cap
  @Effect.Layer::unsafe_from_promise(ffi_import_devtools_layer_socket)
}
