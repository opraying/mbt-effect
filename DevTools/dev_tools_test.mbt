///|
struct SockEnv {
  sock : @Effect.Provided[@Socket.Socket]
}

///|
impl @Socket.HasSocket for SockEnv with fn socket_cap(self) {
  self.sock
}

///|
struct WsCtorEnv {
  ws : @Effect.Provided[@Socket.WebSocketConstructor]
}

///|
impl @Socket.HasWebSocketConstructor for WsCtorEnv with fn web_socket_constructor_cap(
  self,
) {
  self.ws
}

///|
async test "DevTools: layerSocket and layerWebSocket wire telemetry spans cleanly" {
  let (collector, read_spans) = @Observe.Tracer::collector()
  let sock_eff : @Effect.Effect[@Socket.Socket, @Effect.NoError, @Effect.NoEnv] = @Socket.Socket::mock_duplex(
    ["{\"_tag\":\"Pong\"}\n"],
    fn(_) { () },
  )
  let sock_layer = @Effect.Layer::effect(sock_eff).prove(fn(sock) {
    SockEnv::{ sock, }
  })
  let dt_layer = @DevTools.devtools_socket_layer_async().provide(sock_layer)
  let base_traced : @Effect.Effect[String, @Effect.NoError, @Effect.NoEnv] = @Effect.succeed(
      "ok",
    )
    |> @Observe.with_span("devtools-span")
  let traced = base_traced.provide_layer(dt_layer)
    |> @Observe.with_tracer(collector)
  assert_eq(traced |> @Async.wait, "ok")
  let spans = read_spans()
  assert_eq(spans.length(), 1)
  assert_eq(spans[0].name, "devtools-span")

  let ws_ctor : @Effect.Layer[WsCtorEnv, @Effect.NoError, @Effect.NoEnv] = @Socket.global_websocket_constructor_layer_async().prove(fn(
      ws,
    ) {
      WsCtorEnv::{ ws, }
    },
  )
  let _ws_dt : @Effect.Layer[@Effect.NoEnv, @Effect.NoError, @Effect.NoEnv] = @DevTools.devtools_websocket_layer(
    url="ws://127.0.0.1:34437",
  ).provide(ws_ctor)
}
