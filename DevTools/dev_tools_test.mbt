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

///|
struct SockScopeEnv {
  sock : @Effect.Provided[@Socket.Socket]
  scope : @Effect.Provided[@Effect.Scope]
}

///|
impl @Socket.HasSocket for SockScopeEnv with fn socket_cap(self) {
  self.sock
}

///|
impl @Effect.HasScope for SockScopeEnv with fn scope_cap(self) {
  self.scope
}

///|
struct ServerEnv {
  server : @Effect.Provided[@Socket.SocketServer]
}

///|
impl @Socket.HasSocketServer for ServerEnv with fn socket_server_cap(self) {
  self.server
}

///|
async test "DevTools: full client <-> server NDJSON loop (Ping/Pong, Span, SpanEvent, MetricsSnapshot)" {
  let received : Array[String] = []
  let loop_prog : @Effect.Effect[Array[String], Error, @Effect.NoEnv] = @Effect.gen(g => {
      let (client_sock, socket_server) = @DevTools.make_in_memory_socket_pair().bind_ok(
        g,
      )
      let server_layer = @Effect.Layer::succeed(socket_server).prove(fn(
        server,
      ) {
        ServerEnv::{ server, }
      })
      let srv_eff : @Effect.Effect[Unit, Error, ServerEnv] = @DevTools.server_run_with(fn(
          client,
        ) {
          let handle_eff : @Effect.Effect[Unit, @Effect.NoError, ServerEnv] = @Effect.gen(g2 => {
              // Server auto-answers client's initial Ping with Pong; non-Ping requests arrive on queue
              let r1 = client.take_request_json().bind_ok(g2)
              let r2 = client.take_request_json().bind_ok(g2)
              client.send_metrics_request().bind_ok(g2)
              let r3 = client.take_request_json().bind_ok(g2)
              match r1 {
                Some(s) => received.push(s)
                None => ()
              }
              match r2 {
                Some(s) => received.push(s)
                None => ()
              }
              match r3 {
                Some(s) => received.push(s)
                None => ()
              }
            },
          )
          handle_eff
        },
      )
      let srv_fiber = srv_eff.provide_layer(server_layer).fork().bind_ok(g)

      // Build DevToolsClient over client_sock inside a Scope, send Span + SpanEvent, wait for server
      let client_scoped : @Effect.Effect[Unit, Error, SockScopeEnv] = @Effect.gen(g3 => {
          let dt_client = @DevTools.DevToolsClient::make().bind(g3)
          let span_attrs : Map[String, Json] = Map([
            ("env", Json::string("test")),
          ])
          dt_client.send_event(
            @DevTools.DevToolsEvent::span_started(
              span_id="s-1",
              trace_id="t-1",
              name="ndjson-root",
              start_time=1000L,
              attributes=span_attrs,
            ),
          )
          dt_client.send_event(
            @DevTools.DevToolsEvent::span_event(
              trace_id="t-1",
              span_id="s-1",
              name="ndjson-tick",
              start_time=2000L,
              attributes=Map([("n", Json::number(1.0))]),
            ),
          )
          srv_fiber.join().bind(g3)
        },
      )
      let client_no_env : @Effect.Effect[Unit, Error, @Effect.NoEnv] = client_scoped
        .scoped_some(fn(sock : @Effect.Provided[@Socket.Socket], scope) {
          SockScopeEnv::{ sock, scope, }
        })
        .provide_one(client_sock)
      client_no_env.bind(g)
      received
    },
  )
  let msgs = loop_prog |> @Async.wait
  assert_eq(msgs.length(), 3)
  assert_eq(msgs[0].contains("\"_tag\":\"Span\""), true)
  assert_eq(msgs[0].contains("\"name\":\"ndjson-root\""), true)
  assert_eq(msgs[1].contains("\"_tag\":\"SpanEvent\""), true)
  assert_eq(msgs[1].contains("\"name\":\"ndjson-tick\""), true)
  assert_eq(msgs[2].contains("\"_tag\":\"MetricsSnapshot\""), true)
}

///|
#module("effect/Queue")
extern "js" fn ffi_test_dt_queue_unbounded() -> @ffi.Js = "unbounded"

///|
#module("effect/Queue")
extern "js" fn ffi_test_dt_queue_offer(q : @ffi.Js, v : @ffi.Js) -> @ffi.Js = "offer"

///|
#module("effect/Queue")
extern "js" fn ffi_test_dt_queue_shutdown(q : @ffi.Js) -> @ffi.Js = "shutdown"

///|
extern "js" fn ffi_test_dt_make_client(q : @ffi.Js) -> @DevTools.Client =
  #| (queue) => ({ queue, send: () => {} })

///|
extern "js" fn ffi_test_dt_circular_req() -> @ffi.Js =
  #| () => {
  #|   const req = { _tag: "Span", name: "circ" };
  #|   req.self = req;
  #|   return req;
  #| }

///|
async test "DevTools: Client::take_request_json handles Queue.shutdown and circular requests" {
  let prog : @Effect.Effect[(String?, String?), @Effect.NoError, @Effect.NoEnv] = @Effect.gen(g => {
      let q : @ffi.Js = @Effect.unsafe_from_js(ffi_test_dt_queue_unbounded()).bind(
        g,
      )
      let client = ffi_test_dt_make_client(q)
      let _ = (
        @Effect.unsafe_from_js(
          ffi_test_dt_queue_offer(q, ffi_test_dt_circular_req()),
        ) : @Effect.Effect[Bool, @Effect.NoError, @Effect.NoEnv]).bind(g)
      let circ_json = client.take_request_json().bind(g)
      (
        @Effect.unsafe_from_js(ffi_test_dt_queue_shutdown(q)) :
        @Effect.Effect[Unit, @Effect.NoError, @Effect.NoEnv]).bind(g)
      let after_shutdown = client.take_request_json().bind(g)
      (circ_json, after_shutdown)
    },
  )
  let (circ_json, after_shutdown) = prog |> @Async.wait
  match circ_json {
    Some(s) => assert_true(s.contains("[Circular]"))
    None => abort("expected Some(json) with [Circular]")
  }
  assert_eq(after_shutdown, None)
}

///|
test "DevTools: DevToolsEvent heartbeat, metrics events, and to_json" {
  let ping = @DevTools.DevToolsEvent::ping()
  let pong = @DevTools.DevToolsEvent::pong()
  let req = @DevTools.DevToolsEvent::metrics_request()
  let snap = @DevTools.DevToolsEvent::metrics_snapshot_empty()
  assert_eq(ping.to_json().stringify(), "{\"_tag\":\"Ping\"}")
  assert_eq(pong.to_json().stringify(), "{\"_tag\":\"Pong\"}")
  assert_eq(req.to_json().stringify(), "{\"_tag\":\"MetricsRequest\"}")
  assert_eq(
    snap.to_json().stringify(),
    "{\"_tag\":\"MetricsSnapshot\",\"metrics\":[]}",
  )
}

///|
test "DevTools: DevToolsSchema wire schemas round-trip Ping, Pong, and MetricsSnapshot" {
  let req_s = @DevTools.request_schema()
  let res_s = @DevTools.response_schema()
  assert_true(req_s.is_valid(@DevTools.DevToolsEvent::ping()))
  assert_true(req_s.is_valid(@DevTools.DevToolsEvent::metrics_snapshot_empty()))
  assert_true(res_s.is_valid(@DevTools.DevToolsEvent::pong()))
  assert_true(res_s.is_valid(@DevTools.DevToolsEvent::metrics_request()))
  let _ = @DevTools.span_schema()
  let _ = @DevTools.span_event_schema()
  let _ = @DevTools.metric_schema()
}
