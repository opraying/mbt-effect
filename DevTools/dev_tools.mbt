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

// ---- DevToolsClient, Telemetry Events & Tracer ----------------------------------

///|
/// Create a scoped `DevToolsClient` speaking the NDJSON devtools protocol over
/// the current `@Socket.Socket` in context (`DevToolsClient.make`).
///
/// - **Upstream**: `effect/devtools/DevToolsClient.make`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/devtools/DevToolsClient#make
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/devtools/DevToolsClient.ts#L170
pub fn[E, R : @Socket.HasSocket + @Effect.HasScope] DevToolsClient::make() -> @Effect.Effect[
  DevToolsClient,
  E,
  R,
] {
  let _cap_sock : (R) -> @Effect.Provided[@Socket.Socket] = @Socket.HasSocket::socket_cap
  let _cap_scope : (R) -> @Effect.Provided[@Effect.Scope] = @Effect.HasScope::scope_cap
  @Effect.unsafe_from_js(
    @ffi.ffi_flat_map(@ffi.ffi_promise(ffi_import_devtools_client_make), fn(
      eff,
    ) {
      eff
    }),
  )
}

///|
/// Create a `@Observe.Tracer` that delegates to the current tracer while forwarding
/// span starts, span events, and span completions to `DevToolsClient`
/// (`DevToolsClient.makeTracer`).
///
/// - **Upstream**: `effect/devtools/DevToolsClient.makeTracer`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/devtools/DevToolsClient#makeTracer
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/devtools/DevToolsClient.ts#L254
pub fn[E, R : HasDevToolsClient] make_tracer() -> @Effect.Effect[
  @Observe.Tracer,
  E,
  R,
] {
  let _cap : (R) -> @Effect.Provided[DevToolsClient] = HasDevToolsClient::dev_tools_client_cap
  @Effect.unsafe_from_js(
    @ffi.ffi_flat_map(
      @ffi.ffi_promise(ffi_import_devtools_client_make_tracer),
      fn(eff) { eff },
    ),
  )
}

///|
/// Typed DevTools telemetry payload (`Span` or `SpanEvent`) sent via `DevToolsClient::send_event`.
#external
pub type DevToolsEvent

///|
fn attrs_to_js_record(attrs : Map[String, Json]?) -> @ffi.Js {
  match attrs {
    None => @ffi.ffi_obj_new()
    Some(m) => @ffi.ffi_map_to_record(m, @ffi.ffi_json_to_js)
  }
}

///|
/// Build a `Span` telemetry payload with `Started` status (`DevToolsSchema.Span`).
///
/// - **Extension**: Typed `Span` builder for `DevToolsClient::send_event` in `opraying/effect/DevTools`.
pub fn DevToolsEvent::span_started(
  span_id~ : String,
  trace_id~ : String,
  name~ : String,
  start_time~ : Int64,
  sampled~ : Bool = true,
  attributes? : Map[String, Json],
) -> DevToolsEvent {
  ffi_dt_make_span_started(
    span_id,
    trace_id,
    name,
    sampled,
    @ffi.ffi_i64_out(start_time),
    attrs_to_js_record(attributes),
    @ffi.ffi_option_none(),
  ).cast()
}

///|
/// Build a `Span` telemetry payload with `Ended` (succeeded) status (`DevToolsSchema.Span`).
///
/// - **Extension**: Typed `Span` builder for `DevToolsClient::send_event` in `opraying/effect/DevTools`.
pub fn DevToolsEvent::span_ended(
  span_id~ : String,
  trace_id~ : String,
  name~ : String,
  start_time~ : Int64,
  end_time~ : Int64,
  sampled~ : Bool = true,
  attributes? : Map[String, Json],
) -> DevToolsEvent {
  ffi_dt_make_span_ended(
    span_id,
    trace_id,
    name,
    sampled,
    @ffi.ffi_i64_out(start_time),
    @ffi.ffi_i64_out(end_time),
    ffi_dt_exit_succeed(@ffi.ffi_undefined()),
    attrs_to_js_record(attributes),
    @ffi.ffi_option_none(),
  ).cast()
}

///|
/// Build a `SpanEvent` telemetry payload (`DevToolsSchema.SpanEvent`).
///
/// - **Extension**: Typed `SpanEvent` builder for `DevToolsClient::send_event` in `opraying/effect/DevTools`.
pub fn DevToolsEvent::span_event(
  trace_id~ : String,
  span_id~ : String,
  name~ : String,
  start_time~ : Int64,
  attributes? : Map[String, Json],
) -> DevToolsEvent {
  let attrs_js : @ffi.Js = match attributes {
    None => @ffi.ffi_undefined()
    Some(m) => @ffi.ffi_map_to_record(m, @ffi.ffi_json_to_js)
  }
  ffi_dt_make_span_event(
    trace_id,
    span_id,
    name,
    @ffi.ffi_i64_out(start_time),
    attrs_js,
  ).cast()
}

///|
/// Enqueue a typed `DevToolsEvent` (`Span` or `SpanEvent`) onto `self` without risking
/// an `undefined` payload (`DevToolsClient.sendUnsafe`).
///
/// - **Extension**: Sound non-optional `DevToolsClient::send_event` wrapper in `opraying/effect/DevTools`.
pub fn DevToolsClient::send_event(
  self : DevToolsClient,
  event : DevToolsEvent,
) -> Unit {
  ffi_dt_send_unsafe(@ffi.js(self), @ffi.js(event))
}

// ---- DevToolsServer Client & Sound Server Runner --------------------------------

///|
/// Opaque handle to a connected `DevToolsServer.Client` session
/// (`effect/devtools/DevToolsServer.Client`).
#external
pub type Client

///|
/// Take the next decoded non-Ping request from a connected server `Client` as a JSON string,
/// returning `None` when the connection's queue closes (`Cause.Done`).
///
/// - **Extension**: Typed `DevToolsServer.Client` queue reader in `opraying/effect/DevTools`.
pub fn[E, R] Client::take_request_json(
  self : Client,
) -> @Effect.Effect[String?, E, R] {
  let q = ffi_dt_client_queue(@ffi.js(self))
  let raw_take = @ffi.ffi_queue_take(q)
  let mapped = @ffi.ffi_map(raw_take, fn(req) {
    let opt : String? = Some(ffi_dt_request_to_json(req))
    @ffi.js(opt)
  })
  let handled = ffi_dt_catch_cause(mapped, fn(cause) {
    if ffi_dt_is_queue_closed_cause(q, cause) {
      let none_val : String? = None
      @ffi.ffi_succeed(@ffi.js(none_val))
    } else {
      ffi_dt_fail_cause(cause)
    }
  })
  @Effect.unsafe_from_js(handled)
}

///|
/// Ask the connected DevTools client to send a `MetricsSnapshot` (`MetricsRequest`).
///
/// - **Extension**: Typed `DevToolsServer.Client` response sender in `opraying/effect/DevTools`.
pub fn[E, R] Client::send_metrics_request(
  self : Client,
) -> @Effect.Effect[Unit, E, R] {
  @Effect.unsafe_from_js(
    ffi_dt_client_send_response(@ffi.js(self), "MetricsRequest"),
  )
}

///|
/// Send a `Pong` heartbeat response to the connected DevTools client (`DevToolsSchema.Pong`).
///
/// - **Extension**: Typed `DevToolsServer.Client` response sender in `opraying/effect/DevTools`.
pub fn[E, R] Client::send_pong(self : Client) -> @Effect.Effect[Unit, E, R] {
  @Effect.unsafe_from_js(ffi_dt_client_send_response(@ffi.js(self), "Pong"))
}

///|
/// Run the DevTools NDJSON socket server with a typed handler whose errors satisfy
/// `E : Error`, returning `Error` (preserving handler `E` or decoded `@Effect.UpstreamError`
/// for socket server failures) (`DevToolsServer.run`).
///
/// - **Upstream**: `effect/devtools/DevToolsServer.run`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/devtools/DevToolsServer#run
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/devtools/DevToolsServer.ts#L55
pub fn[E : Error, R : @Socket.HasSocketServer] server_run_with(
  handle : (Client) -> @Effect.Effect[Unit, E, R],
) -> @Effect.Effect[Unit, Error, R] {
  let _cap : (R) -> @Effect.Provided[@Socket.SocketServer] = @Socket.HasSocketServer::socket_server_cap
  @Effect.unsafe_from_js(
    @ffi.ffi_map_error(
      ffi_devtools_server_run(fn(c) { @ffi.js(handle(c.cast()).widen()) }),
      fn(e) {
        if @ffi.ffi_is_mbt_error(e) {
          e
        } else {
          let err : Error = @Effect.upstream_error_from_js(e)
          @ffi.js(err)
        }
      },
    ),
  )
}

///|
/// Construct an in-memory connected `(@Socket.Socket, @Socket.SocketServer)` duplex pair
/// for running end-to-end `DevToolsClient` <-> `DevToolsServer` sessions without TCP ports.
///
/// - **Extension**: In-memory connected socket/server pair for `opraying/effect/DevTools`.
pub fn[E, R] make_in_memory_socket_pair() -> @Effect.Effect[
  (@Socket.Socket, @Socket.SocketServer),
  E,
  R,
] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(
      ffi_dt_make_in_memory_pair(
        ffi_dt_socket_from_transform, @ffi.ffi_succeed, @ffi.ffi_flat_map, @ffi.ffi_map,
        @ffi.ffi_suspend,
      ),
      fn(pair) {
        let client_sock : @Socket.Socket = @ffi.ffi_tuple_at(pair, 0).cast()
        let server : @Socket.SocketServer = @ffi.ffi_tuple_at(pair, 1).cast()
        @ffi.js((client_sock, server))
      },
    ),
  )
}

///|
/// Build a `Ping` heartbeat `DevToolsEvent` (`DevToolsSchema.Ping`).
///
/// - **Upstream**: `effect/devtools/DevToolsSchema.Ping`
pub fn DevToolsEvent::ping() -> DevToolsEvent {
  ffi_dt_tag_obj("Ping").cast()
}

///|
/// Build a `Pong` heartbeat `DevToolsEvent` (`DevToolsSchema.Pong`).
///
/// - **Upstream**: `effect/devtools/DevToolsSchema.Pong`
pub fn DevToolsEvent::pong() -> DevToolsEvent {
  ffi_dt_tag_obj("Pong").cast()
}

///|
/// Build a `MetricsRequest` payload (`DevToolsSchema.MetricsRequest`).
///
/// - **Upstream**: `effect/devtools/DevToolsSchema.MetricsRequest`
pub fn DevToolsEvent::metrics_request() -> DevToolsEvent {
  ffi_dt_tag_obj("MetricsRequest").cast()
}

///|
/// Build an empty `MetricsSnapshot` payload (`DevToolsSchema.MetricsSnapshot`).
///
/// - **Upstream**: `effect/devtools/DevToolsSchema.MetricsSnapshot`
pub fn DevToolsEvent::metrics_snapshot_empty() -> DevToolsEvent {
  ffi_dt_empty_metrics_snapshot().cast()
}

///|
/// Convert a `DevToolsEvent` payload to MoonBit `Json` for structured inspection.
///
/// - **Extension**: JSON inspection helper for `DevToolsEvent` in `opraying/effect/DevTools`.
pub fn DevToolsEvent::to_json(self : DevToolsEvent) -> Json {
  @ffi.ffi_js_to_json(@ffi.js(self))
}

///|
/// Wire schema for an Effect DevTools `Span` payload (`DevToolsSchema.Span`).
///
/// - **Upstream**: `effect/devtools/DevToolsSchema.Span`
pub fn span_schema() -> @Schema.Schema[DevToolsEvent, @Schema.Unknown] {
  @Schema.unsafe_from_js(ffi_dts_const("Span"))
}

///|
/// Wire schema for a `SpanEvent` payload (`DevToolsSchema.SpanEvent`).
///
/// - **Upstream**: `effect/devtools/DevToolsSchema.SpanEvent`
pub fn span_event_schema() -> @Schema.Schema[DevToolsEvent, @Schema.Unknown] {
  @Schema.unsafe_from_js(ffi_dts_const("SpanEvent"))
}

///|
/// Wire schema for a `SpanStatus` union (`DevToolsSchema.SpanStatus`).
///
/// - **Upstream**: `effect/devtools/DevToolsSchema.SpanStatus`
pub fn span_status_schema() -> @Schema.Schema[DevToolsEvent, @Schema.Unknown] {
  @Schema.unsafe_from_js(ffi_dts_const("SpanStatus"))
}

///|
/// Wire schema for a `Started` span status (`DevToolsSchema.SpanStatusStarted`).
///
/// - **Upstream**: `effect/devtools/DevToolsSchema.SpanStatusStarted`
pub fn span_status_started_schema() -> @Schema.Schema[
  DevToolsEvent,
  @Schema.Unknown,
] {
  @Schema.unsafe_from_js(ffi_dts_const("SpanStatusStarted"))
}

///|
/// Wire schema for an `Ended` span status (`DevToolsSchema.SpanStatusEnded`).
///
/// - **Upstream**: `effect/devtools/DevToolsSchema.SpanStatusEnded`
pub fn span_status_ended_schema() -> @Schema.Schema[
  DevToolsEvent,
  @Schema.Unknown,
] {
  @Schema.unsafe_from_js(ffi_dts_const("SpanStatusEnded"))
}

///|
/// Wire schema for an `ExternalSpan` parent (`DevToolsSchema.ExternalSpan`).
///
/// - **Upstream**: `effect/devtools/DevToolsSchema.ExternalSpan`
pub fn external_span_schema() -> @Schema.Schema[DevToolsEvent, @Schema.Unknown] {
  @Schema.unsafe_from_js(ffi_dts_const("ExternalSpan"))
}

///|
/// Wire schema for a `ParentSpan` union (`DevToolsSchema.ParentSpan`).
///
/// - **Upstream**: `effect/devtools/DevToolsSchema.ParentSpan`
pub fn parent_span_schema() -> @Schema.Schema[DevToolsEvent, @Schema.Unknown] {
  @Schema.unsafe_from_js(ffi_dts_const("ParentSpan"))
}

///|
/// Wire schema for any DevTools `Metric` snapshot (`DevToolsSchema.Metric`).
///
/// - **Upstream**: `effect/devtools/DevToolsSchema.Metric`
pub fn metric_schema() -> @Schema.Schema[DevToolsEvent, @Schema.Unknown] {
  @Schema.unsafe_from_js(ffi_dts_const("Metric"))
}

///|
/// Wire schema for a `MetricLabel` pair (`DevToolsSchema.MetricLabel`).
///
/// - **Upstream**: `effect/devtools/DevToolsSchema.MetricLabel`
pub fn metric_label_schema() -> @Schema.Schema[DevToolsEvent, @Schema.Unknown] {
  @Schema.unsafe_from_js(ffi_dts_const("MetricLabel"))
}

///|
/// Wire schema for a `Counter` metric snapshot (`DevToolsSchema.Counter`).
///
/// - **Upstream**: `effect/devtools/DevToolsSchema.Counter`
pub fn counter_schema() -> @Schema.Schema[DevToolsEvent, @Schema.Unknown] {
  @Schema.unsafe_from_js(ffi_dts_const("Counter"))
}

///|
/// Wire schema for a `Gauge` metric snapshot (`DevToolsSchema.Gauge`).
///
/// - **Upstream**: `effect/devtools/DevToolsSchema.Gauge`
pub fn gauge_schema() -> @Schema.Schema[DevToolsEvent, @Schema.Unknown] {
  @Schema.unsafe_from_js(ffi_dts_const("Gauge"))
}

///|
/// Wire schema for a `Histogram` metric snapshot (`DevToolsSchema.Histogram`).
///
/// - **Upstream**: `effect/devtools/DevToolsSchema.Histogram`
pub fn histogram_schema() -> @Schema.Schema[DevToolsEvent, @Schema.Unknown] {
  @Schema.unsafe_from_js(ffi_dts_const("Histogram"))
}

///|
/// Wire schema for a `Summary` metric snapshot (`DevToolsSchema.Summary`).
///
/// - **Upstream**: `effect/devtools/DevToolsSchema.Summary`
pub fn summary_schema() -> @Schema.Schema[DevToolsEvent, @Schema.Unknown] {
  @Schema.unsafe_from_js(ffi_dts_const("Summary"))
}

///|
/// Wire schema for a `Frequency` metric snapshot (`DevToolsSchema.Frequency`).
///
/// - **Upstream**: `effect/devtools/DevToolsSchema.Frequency`
pub fn frequency_schema() -> @Schema.Schema[DevToolsEvent, @Schema.Unknown] {
  @Schema.unsafe_from_js(ffi_dts_const("Frequency"))
}

///|
/// Wire schema for DevTools protocol `Request` messages (`DevToolsSchema.Request`).
///
/// - **Upstream**: `effect/devtools/DevToolsSchema.Request`
pub fn request_schema() -> @Schema.Schema[DevToolsEvent, @Schema.Unknown] {
  @Schema.unsafe_from_js(ffi_dts_const("Request"))
}

///|
/// Wire schema for DevTools protocol `Response` messages (`DevToolsSchema.Response`).
///
/// - **Upstream**: `effect/devtools/DevToolsSchema.Response`
pub fn response_schema() -> @Schema.Schema[DevToolsEvent, @Schema.Unknown] {
  @Schema.unsafe_from_js(ffi_dts_const("Response"))
}
