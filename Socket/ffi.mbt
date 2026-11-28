///|
extern "js" fn ffi_socket_reader(sock : @ffi.Js) -> @ffi.Js =
  #| (sock) => sock.reader

///|
extern "js" fn ffi_socket_writer(sock : @ffi.Js) -> @ffi.Js =
  #| (sock) => sock.writer

///|
extern "js" fn ffi_reader_pull(reader : @ffi.Js) -> @ffi.Js =
  #| (reader) => reader.pull

///|
extern "js" fn ffi_frame_to_string(frame : @ffi.Js) -> String =
  #| (frame) => typeof frame === "string" ? frame : new TextDecoder().decode(frame)

///|
extern "js" fn ffi_frame_to_bytes(frame : @ffi.Js) -> Bytes =
  #| (frame) => frame instanceof Uint8Array ? frame.slice() : new TextEncoder().encode(String(frame))

///|
extern "js" fn ffi_writer_write_bytes(
  writer : @ffi.Js,
  data : Bytes,
) -> @ffi.Js =
  #| (writer, data) => writer.write(data)

///|
extern "js" fn ffi_writer_write_string(
  writer : @ffi.Js,
  data : String,
) -> @ffi.Js =
  #| (writer, data) => writer.write(data)

///|
extern "js" fn ffi_writer_write_all(
  writer : @ffi.Js,
  chunks : FixedArray[@ffi.Js],
) -> @ffi.Js =
  #| (writer, chunks) => writer.writeAll(chunks)

///|
extern "js" fn ffi_writer_close(
  writer : @ffi.Js,
  code : Int32?,
  reason : String?,
) -> @ffi.Js =
  #| (writer, code, reason) => writer.write({
  #|   "~effect/socket/Socket/CloseEvent": "~effect/socket/Socket/CloseEvent",
  #|   code: code === undefined ? 1000 : code,
  #|   reason
  #| })

///|
#module("effect/socket/Socket")
extern "js" fn ffi_socket_to_stream(sock : @ffi.Js) -> @ffi.Js = "toStream"

///|
#module("effect/socket/Socket")
extern "js" fn ffi_socket_from_transform(acquire : @ffi.Js) -> @ffi.Js = "fromTransformStream"

///|
extern "js" fn ffi_mock_transform_stream(
  incoming : FixedArray[String],
  on_write : (String) -> Unit,
) -> @ffi.Js =
  #| (incoming, onWrite) => ({
  #|   readable: new ReadableStream({
  #|     start(ctrl) {
  #|       for (const s of incoming) ctrl.enqueue(new TextEncoder().encode(s))
  #|       ctrl.close()
  #|     }
  #|   }),
  #|   writable: new WritableStream({
  #|     write(chunk) {
  #|       onWrite(typeof chunk === "string" ? chunk : new TextDecoder().decode(chunk))
  #|     }
  #|   })
  #| })

///|
#module("effect/socket/Socket")
extern "js" fn ffi_socket_make(options : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/socket/Socket")
extern "js" fn ffi_sock_is_close_event(u : @ffi.Js) -> Bool = "isCloseEvent"

///|
#module("effect/Queue")
extern "js" fn ffi_sock_queue_unbounded() -> @ffi.Js = "unbounded"

///|
#module("effect/Queue")
extern "js" fn ffi_sock_queue_offer(q : @ffi.Js, v : @ffi.Js) -> @ffi.Js = "offer"

///|
#module("effect/Queue")
extern "js" fn ffi_sock_queue_fail(q : @ffi.Js, e : @ffi.Js) -> @ffi.Js = "fail"

///|
#module("effect/Queue")
extern "js" fn ffi_sock_queue_take_between(
  q : @ffi.Js,
  min : Int32,
  max : Int32,
) -> @ffi.Js = "takeBetween"

///|
#module("effect/Effect")
extern "js" fn ffi_sock_add_finalizer(f : () -> @ffi.Js) -> @ffi.Js = "addFinalizer"

///|
extern "js" fn ffi_make_duplex_pair(
  socket_make : (@ffi.Js) -> @ffi.Js,
  is_close_event : (@ffi.Js) -> Bool,
  queue_unbounded : () -> @ffi.Js,
  queue_offer : (@ffi.Js, @ffi.Js) -> @ffi.Js,
  queue_fail : (@ffi.Js, @ffi.Js) -> @ffi.Js,
  queue_pull : (@ffi.Js) -> @ffi.Js,
  add_finalizer : (() -> @ffi.Js) -> @ffi.Js,
  succeed : (@ffi.Js) -> @ffi.Js,
  fail : (@ffi.Js) -> @ffi.Js,
  suspend_eff : (() -> @ffi.Js) -> @ffi.Js,
  flat_map : (@ffi.Js, (@ffi.Js) -> @ffi.Js) -> @ffi.Js,
  map_eff : (@ffi.Js, (@ffi.Js) -> @ffi.Js) -> @ffi.Js,
) -> @ffi.Js =
  #| (socketMake, isCloseEvent, qUnbounded, qOffer, qFail, qPull, addFinalizer, succeed, fail, suspendEff, flatMap, mapEff) => {
  #|   const makeCloseError = (code, closeReason) => {
  #|     const reason = {
  #|       _tag: "SocketCloseError",
  #|       code,
  #|       ...(closeReason !== undefined ? { closeReason } : {}),
  #|       message: closeReason ? `${code}: ${closeReason}` : `${code}`,
  #|     };
  #|     const err = new Error(reason.message);
  #|     err._tag = "SocketError";
  #|     err["~effect/socket/Socket/SocketError"] = "~effect/socket/Socket/SocketError";
  #|     err.reason = reason;
  #|     return err;
  #|   };
  #|   const makeWriteError = (cause) => {
  #|     const reason = {
  #|       _tag: "SocketWriteError",
  #|       cause,
  #|       message: "An error occurred during Write",
  #|     };
  #|     const err = new Error(cause instanceof Error ? cause.message : String(cause));
  #|     err._tag = "SocketError";
  #|     err["~effect/socket/Socket/SocketError"] = "~effect/socket/Socket/SocketError";
  #|     err.reason = reason;
  #|     return err;
  #|   };
  #|   const makeSide = (inQ, outQ) => {
  #|     let outClosed = false;
  #|     const closeOut = (code, reason, closeIn) => suspendEff(() => {
  #|       if (outClosed) return succeed(undefined);
  #|       outClosed = true;
  #|       const err = makeCloseError(code, reason);
  #|       const eff = qFail(outQ, err);
  #|       const chained = closeIn ? flatMap(eff, () => qFail(inQ, err)) : eff;
  #|       return mapEff(chained, () => undefined);
  #|     });
  #|     const writeOne = (chunk) => suspendEff(() => {
  #|       if (outClosed) return fail(makeWriteError(new Error("Socket is closed")));
  #|       if (isCloseEvent(chunk)) {
  #|         const code = typeof chunk.code === "number" ? chunk.code : 1000;
  #|         return closeOut(code, chunk.reason, true);
  #|       }
  #|       return flatMap(qOffer(outQ, chunk), (ok) =>
  #|         ok ? succeed(undefined) : fail(makeWriteError(new Error("Socket is closed")))
  #|       );
  #|     });
  #|     const writeAll = (chunks) => suspendEff(() => {
  #|       let eff = succeed(undefined);
  #|       for (let i = 0; i < chunks.length; i++) {
  #|         const c = chunks[i];
  #|         eff = flatMap(eff, () => writeOne(c));
  #|       }
  #|       return eff;
  #|     });
  #|     const reader = flatMap(
  #|       addFinalizer(() => mapEff(qFail(inQ, makeCloseError(1000, undefined)), () => undefined)),
  #|       () => succeed({
  #|         pull: qPull(inQ),
  #|         upgrade: () => fail({
  #|           _tag: "SocketError",
  #|           "~effect/socket/Socket/SocketError": "~effect/socket/Socket/SocketError",
  #|           reason: { _tag: "SocketUpgradeError" },
  #|           message: "Socket does not support TLS upgrade",
  #|         }),
  #|       })
  #|     );
  #|     const writer = flatMap(
  #|       addFinalizer(() => closeOut(1000, undefined, false)),
  #|       () => succeed({ write: writeOne, writeAll })
  #|     );
  #|     return socketMake({ reader, writer });
  #|   };
  #|   return flatMap(qUnbounded(), (aToB) =>
  #|     mapEff(qUnbounded(), (bToA) => [makeSide(bToA, aToB), makeSide(aToB, bToA)])
  #|   );
  #| }

///|
extern "js" fn ffi_ws_add_event_listener(
  ws : @ffi.Js,
  type_ : String,
  listener : (WebSocketEvent) -> Unit,
  once : @ffi.Js,
) -> Unit =
  #| (ws, type, listener, once) => {
  #|   if (once === undefined) ws.addEventListener(type, listener);
  #|   else ws.addEventListener(type, listener, { once });
  #| }

///|
extern "js" fn ffi_ws_remove_event_listener(
  ws : @ffi.Js,
  type_ : String,
  listener : (WebSocketEvent) -> Unit,
) -> Unit =
  #| (ws, type, listener) => { ws.removeEventListener(type, listener); }

///|
#module("effect/socket/Socket")
extern "js" fn ffi_socket_layer_ws(url : String) -> @ffi.Js = "layerWebSocket"

///|
extern "js" fn ffi_socket_import_global_ws() -> @ffi.Js =
  #| () => import("effect/socket/Socket").then((S) => S.layerWebSocketConstructorGlobal)

// ---- SocketServer & DatagramSocket FFI ------------------------------------------

///|
extern "js" fn ffi_socket_server_address(server : @ffi.Js) -> @ffi.Js =
  #| (s) => s.address

///|
extern "js" fn ffi_addr_tag(addr : @ffi.Js) -> String =
  #| (a) => (a && typeof a._tag === "string") ? a._tag : ""

///|
extern "js" fn ffi_addr_inet_host(addr : @ffi.Js) -> String =
  #| (a) => (a && a.address !== undefined && a.address !== null) ? String(a.address) : ""

///|
extern "js" fn ffi_addr_inet_port(addr : @ffi.Js) -> @ffi.Js =
  #| (a) => (a && typeof a.port === "number") ? (a.port | 0) : 0

///|
extern "js" fn ffi_addr_unix_path(addr : @ffi.Js) -> String? =
  #| (a) => (a && typeof a.path === "string") ? a.path : undefined

///|
extern "js" fn ffi_addr_to_string(addr : @ffi.Js) -> String =
  #| (a) => String(a)

///|
extern "js" fn ffi_dg_reason_str(reason : @ffi.Js, key : String) -> String =
  #| (r, k) => (r && typeof r === "object" && typeof r[k] === "string") ? r[k] : ""

///|
extern "js" fn ffi_dg_reader(sock : @ffi.Js) -> @ffi.Js =
  #| (s) => s.reader

///|
extern "js" fn ffi_dg_writer(sock : @ffi.Js) -> @ffi.Js =
  #| (s) => s.writer

///|
extern "js" fn ffi_dg_reader_pull(reader : @ffi.Js) -> @ffi.Js =
  #| (r) => r.pull

///|
extern "js" fn ffi_dg_reader_dropped(reader : @ffi.Js) -> @ffi.Js =
  #| (r) => (r && typeof r.dropped === "function") ? (r.dropped() | 0) : 0

///|
extern "js" fn ffi_dg_payload(dg : @ffi.Js) -> Bytes =
  #| (d) => d.payload instanceof Uint8Array ? d.payload.slice() : new Uint8Array(0)

///|
extern "js" fn ffi_dg_address(dg : @ffi.Js) -> @ffi.Js =
  #| (d) => d.address

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_net_inet_from_ip_unsafe(
  host : String,
  port : Int32,
) -> @ffi.Js = "inetAddressFromIpStringUnsafe"

///|
extern "js" fn ffi_dg_writer_write(
  writer : @ffi.Js,
  payload : @ffi.Js,
  address : @ffi.Js,
) -> @ffi.Js =
  #| (w, payload, address) => w.write(address === undefined ? { payload } : { payload, address })

///|
#module("effect/socket/Socket")
extern "js" fn ffi_socket_from_web_socket(acquire : @ffi.Js) -> @ffi.Js = "fromWebSocket"
