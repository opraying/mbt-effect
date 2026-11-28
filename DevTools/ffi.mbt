///|
#module("effect/devtools/DevTools")
extern "js" fn ffi_devtools_layer_ws(url : String?) -> @ffi.Js = "layerWebSocket"

///|
#module("effect/devtools/DevToolsServer")
extern "js" fn ffi_devtools_server_run(
  handle : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "run"

///|
#module("effect/Exit")
extern "js" fn ffi_dt_exit_succeed(value : @ffi.Js) -> @ffi.Js = "succeed"

///|
#module("effect/socket/Socket")
extern "js" fn ffi_dt_socket_from_transform(acquire : @ffi.Js) -> @ffi.Js = "fromTransformStream"

///|
extern "js" fn ffi_import_devtools_layer_socket() -> @ffi.Js =
  #| () => import("effect/devtools/DevTools").then((m) => m.layerSocket)

///|
extern "js" fn ffi_import_devtools_client_make() -> @ffi.Js =
  #| () => import("effect/devtools/DevToolsClient").then((m) => m.make)

///|
extern "js" fn ffi_import_devtools_client_make_tracer() -> @ffi.Js =
  #| () => import("effect/devtools/DevToolsClient").then((m) => m.makeTracer)

///|
extern "js" fn ffi_dt_send_unsafe(client : @ffi.Js, event : @ffi.Js) -> Unit =
  #| (client, event) => { client.sendUnsafe(event) }

///|
extern "js" fn ffi_dt_make_span_started(
  span_id : String,
  trace_id : String,
  name : String,
  sampled : Bool,
  start_time : @ffi.Js,
  attrs : @ffi.Js,
  parent : @ffi.Js,
) -> @ffi.Js =
  #| (spanId, traceId, name, sampled, startTime, attrs, parent) => ({
  #|   _tag: "Span",
  #|   spanId,
  #|   traceId,
  #|   name,
  #|   sampled,
  #|   attributes: new Map(Object.entries(attrs)),
  #|   status: { _tag: "Started", startTime },
  #|   parent
  #| })

///|
extern "js" fn ffi_dt_make_span_ended(
  span_id : String,
  trace_id : String,
  name : String,
  sampled : Bool,
  start_time : @ffi.Js,
  end_time : @ffi.Js,
  exit_val : @ffi.Js,
  attrs : @ffi.Js,
  parent : @ffi.Js,
) -> @ffi.Js =
  #| (spanId, traceId, name, sampled, startTime, endTime, exit, attrs, parent) => ({
  #|   _tag: "Span",
  #|   spanId,
  #|   traceId,
  #|   name,
  #|   sampled,
  #|   attributes: new Map(Object.entries(attrs)),
  #|   status: { _tag: "Ended", startTime, endTime, exit },
  #|   parent
  #| })

///|
extern "js" fn ffi_dt_make_span_event(
  trace_id : String,
  span_id : String,
  name : String,
  start_time : @ffi.Js,
  attrs : @ffi.Js,
) -> @ffi.Js =
  #| (traceId, spanId, name, startTime, attrs) => ({
  #|   _tag: "SpanEvent",
  #|   traceId,
  #|   spanId,
  #|   name,
  #|   startTime,
  #|   attributes: attrs
  #| })

///|
extern "js" fn ffi_dt_client_queue(client : @ffi.Js) -> @ffi.Js =
  #| (c) => c.queue

///|
extern "js" fn ffi_dt_client_send_response(
  client : @ffi.Js,
  tag : String,
) -> @ffi.Js =
  #| (c, tag) => c.send({ _tag: tag })

///|
#module("effect/Effect")
extern "js" fn ffi_dt_catch_cause(
  eff : @ffi.Js,
  f : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "catchCause"

///|
#module("effect/Effect")
extern "js" fn ffi_dt_fail_cause(cause : @ffi.Js) -> @ffi.Js = "failCause"

///|
extern "js" fn ffi_dt_is_queue_closed_cause(
  queue : @ffi.Js,
  cause : @ffi.Js,
) -> Bool =
  #| (q, cause) => {
  #|   if (cause && Array.isArray(cause.reasons)) {
  #|     if (cause.reasons.some((r) => r && r._tag === "Fail" && r.error && r.error._tag === "Done")) {
  #|       return true;
  #|     }
  #|     if (q && q.state && q.state._tag === "Done" && cause.reasons.length > 0 &&
  #|         cause.reasons.every((r) => r && r._tag === "Interrupt" && r.fiberId === undefined)) {
  #|       return true;
  #|     }
  #|   }
  #|   return false;
  #| }

///|
extern "js" fn ffi_dt_request_to_json(req : @ffi.Js) -> String =
  #| (req) => {
  #|   const seen = new WeakSet();
  #|   return JSON.stringify(req, (_k, v) => {
  #|     if (typeof v === "bigint") return v.toString();
  #|     if (v instanceof Map) return Object.fromEntries(v.entries());
  #|     if (v !== null && typeof v === "object") {
  #|       if (seen.has(v)) return "[Circular]";
  #|       seen.add(v);
  #|     }
  #|     return v;
  #|   }) ?? "null";
  #| }

///|
extern "js" fn ffi_dt_make_in_memory_pair(
  from_transform : (@ffi.Js) -> @ffi.Js,
  succeed : (@ffi.Js) -> @ffi.Js,
  flat_map : (@ffi.Js, (@ffi.Js) -> @ffi.Js) -> @ffi.Js,
  map_eff : (@ffi.Js, (@ffi.Js) -> @ffi.Js) -> @ffi.Js,
  suspend_eff : (() -> @ffi.Js) -> @ffi.Js,
) -> @ffi.Js =
  #| (fromTransform, succeed, flatMap, mapEff, suspendEff) => suspendEff(() => {
  #|   let c2sCtrl;
  #|   let s2cCtrl;
  #|   let c2sClosed = false;
  #|   let s2cClosed = false;
  #|   const closeC2s = () => { if (!c2sClosed) { c2sClosed = true; try { c2sCtrl.close(); } catch {} } };
  #|   const closeS2c = () => { if (!s2cClosed) { s2cClosed = true; try { s2cCtrl.close(); } catch {} } };
  #|   const c2s = new ReadableStream({ start(c) { c2sCtrl = c; }, cancel() { closeS2c(); } });
  #|   const s2c = new ReadableStream({ start(c) { s2cCtrl = c; }, cancel() { closeC2s(); } });
  #|   const enc = new TextEncoder();
  #|   const toBytes = (chunk) => typeof chunk === "string" ? enc.encode(chunk) : chunk;
  #|   const clientSockEff = fromTransform(succeed({
  #|     readable: s2c,
  #|     writable: new WritableStream({
  #|       write(chunk) { try { c2sCtrl.enqueue(toBytes(chunk)); } catch {} },
  #|       close() { closeC2s(); },
  #|       abort() { closeC2s(); }
  #|     })
  #|   }));
  #|   const serverSockEff = fromTransform(succeed({
  #|     readable: c2s,
  #|     writable: new WritableStream({
  #|       write(chunk) { try { s2cCtrl.enqueue(toBytes(chunk)); } catch {} },
  #|       close() { closeS2c(); },
  #|       abort() { closeS2c(); }
  #|     })
  #|   }));
  #|   return flatMap(clientSockEff, (clientSock) =>
  #|     mapEff(serverSockEff, (serverSock) => {
  #|       const server = {
  #|         address: { _tag: "TcpAddress", hostname: "127.0.0.1", port: 0 },
  #|         run: (handle) => handle(serverSock)
  #|       };
  #|       return [clientSock, server];
  #|     })
  #|   );
  #| })

///|
extern "js" fn ffi_dt_tag_obj(tag : String) -> @ffi.Js =
  #| (tag) => ({ _tag: tag })

///|
extern "js" fn ffi_dt_empty_metrics_snapshot() -> @ffi.Js =
  #| () => ({ _tag: "MetricsSnapshot", metrics: [] })

///|
extern "js" fn ffi_dts_const(name : String) -> @ffi.Js =
  #| (name) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   return req("effect/devtools/DevToolsSchema")[name];
  #| }
