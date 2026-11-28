///|
/// `Socket` service (`effect/socket/Socket`).
#external
pub type Socket

///|
pub impl @Effect.ServiceTag for Socket with fn service_id() {
  "effect/socket/Socket"
}

///|
pub extend Socket with @Effect.ServiceTag::{service_id}

///|
pub(open) trait HasSocket {
  fn socket_cap(Self) -> @Effect.Provided[Socket]
}

///|
pub impl HasSocket for @Effect.Provided[Socket] with fn socket_cap(self) {
  self
}

///|
/// - **Upstream**: `effect/socket/Socket.Socket`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/socket/Socket#Socket
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/socket/Socket.ts#L61
pub fn[E, R : HasSocket] socket() -> @Effect.Effect[Socket, E, R] {
  @Effect.service(HasSocket::socket_cap)
}

///|
/// `WebSocketConstructor` service (`@effect/platform/Socket/WebSocketConstructor`).
#external
pub type WebSocketConstructor

///|
pub impl @Effect.ServiceTag for WebSocketConstructor with fn service_id() {
  "@effect/platform/Socket/WebSocketConstructor"
}

///|
pub extend WebSocketConstructor with @Effect.ServiceTag::{service_id}

///|
pub(open) trait HasWebSocketConstructor {
  fn web_socket_constructor_cap(Self) -> @Effect.Provided[WebSocketConstructor]
}

///|
pub impl HasWebSocketConstructor for @Effect.Provided[WebSocketConstructor] with fn web_socket_constructor_cap(
  self,
) {
  self
}

///|
/// Structured reason why a `Socket` operation failed
/// (`effect/socket/Socket.SocketErrorReason`).
///
/// Mirrors all five upstream reason classes in `effect@4.1.5`
/// (`packages/effect/src/socket/Socket.ts#L382-L505`):
/// - `SocketReadError` -> `Read`
/// - `SocketWriteError` -> `Write`
/// - `SocketOpenError` (`kind: "Unknown" | "Timeout"`) -> `Open` / `OpenTimeout`
/// - `SocketUpgradeError` -> `Upgrade`
/// - `SocketCloseError` (`code`, `closeReason?`) -> `Close(code~, close_reason~)`
/// plus `Unknown(String)` for forward-compatible total decoding.
#derive(Eq, Debug)
pub(all) enum SocketErrorReason {
  Read
  Write
  Open
  OpenTimeout
  Upgrade
  Close(code~ : Int32, close_reason~ : String?)
  Unknown(String)
}

///|
pub extend SocketErrorReason with Eq::{equal, not_equal}

///|
pub extend SocketErrorReason with Debug::{to_repr}

///|
pub impl Show for SocketErrorReason with fn output(self, logger) {
  let s = match self {
    Read => "SocketReadError"
    Write => "SocketWriteError"
    Open => "SocketOpenError"
    OpenTimeout => "SocketOpenError(Timeout)"
    Upgrade => "SocketUpgradeError"
    Close(code~, close_reason~) =>
      match close_reason {
        Some(r) => "SocketCloseError(\{code}: \{r})"
        None => "SocketCloseError(\{code})"
      }
    Unknown(tag) => tag
  }
  logger.write_string(s)
}

///|
pub extend SocketErrorReason with Show::{to_string, output}

///|
extern "js" fn ffi_socket_open_is_timeout(reason : @ffi.Js) -> Bool =
  #| (r) => r !== null && typeof r === "object" && r.kind === "Timeout"

///|
extern "js" fn ffi_socket_close_code(reason : @ffi.Js) -> @ffi.Js =
  #| (r) => (r !== null && typeof r === "object" && typeof r.code === "number") ? r.code : 0

///|
extern "js" fn ffi_socket_close_reason(reason : @ffi.Js) -> String? =
  #| (r) => (r !== null && typeof r === "object" && typeof r.closeReason === "string") ? r.closeReason : undefined

///|
/// Decoded `effect/socket/Socket.SocketError`.
#derive(Eq, Debug)
pub(all) suberror SocketError {
  SocketError(reason~ : SocketErrorReason, message~ : String)
}

///|
pub extend SocketError with Eq::{equal, not_equal}

///|
pub extend SocketError with Debug::{to_repr}

///|
pub impl Show for SocketError with fn output(self, logger) {
  let SocketError(reason~, message~) = self
  if message.length() > 0 {
    logger.write_string("\{reason}: \{message}")
  } else {
    logger.write_string(reason.to_string())
  }
}

///|
pub extend SocketError with Show::{to_string, output}

///|
/// - **Extension**: MoonBit `suberror` / standard trait accessor helper.
pub fn SocketError::reason(self : SocketError) -> SocketErrorReason {
  let SocketError(reason~, ..) = self
  reason
}

///|
/// - **Extension**: MoonBit `suberror` / standard trait accessor helper.
pub fn SocketError::message(self : SocketError) -> String {
  let SocketError(message~, ..) = self
  message
}

///|
/// Construct a `SocketError` from decoded upstream error parts.
///
/// - **Extension**: MoonBit `suberror` / standard trait accessor helper.
pub fn SocketError::from_upstream(
  tag : String,
  reason : String?,
  message : String,
) -> SocketError {
  let r : SocketErrorReason = match reason {
    Some("SocketReadError") => Read
    Some("SocketWriteError") => Write
    Some("SocketOpenError") => Open
    Some("SocketUpgradeError") => Upgrade
    Some("SocketCloseError") => Close(code=0, close_reason=None)
    Some(other) => Unknown(other)
    None => Unknown(tag)
  }
  SocketError(reason=r, message~)
}

///|
let socket_err_sample : SocketError = SocketError(
  reason=Unknown("SocketError"),
  message="",
)

///|
fn is_mbt_socket_error(e : @ffi.Js) -> Bool {
  @ffi.ffi_same_proto(e, @ffi.js(socket_err_sample))
}

///|
fn decode_socket_error_val(e : @ffi.Js) -> SocketError {
  if is_mbt_socket_error(e) {
    return e.cast()
  }
  let raw_reason = @ffi.ffi_reason_value(e)
  let reason : SocketErrorReason = match @ffi.ffi_reason_tag(e) {
    Some("SocketReadError") => Read
    Some("SocketWriteError") => Write
    Some("SocketOpenError") =>
      if ffi_socket_open_is_timeout(raw_reason) {
        OpenTimeout
      } else {
        Open
      }
    Some("SocketUpgradeError") => Upgrade
    Some("SocketCloseError") =>
      Close(
        code=@ffi.ffi_to_int32(ffi_socket_close_code(raw_reason)),
        close_reason=ffi_socket_close_reason(raw_reason),
      )
    Some(other) => Unknown(other)
    None =>
      match @ffi.ffi_error_tag(e) {
        Some(t) => Unknown(t)
        None => Unknown("SocketError")
      }
  }
  SocketError(reason~, message=@ffi.ffi_error_message(e))
}

///|
/// Full-fidelity decoder from a raw upstream `SocketError` into MoonBit
/// `SocketError` (preserving `SocketErrorReason`, including `OpenTimeout` and
/// `Close(code~, close_reason~)`).
///
/// - **Extension**: MoonBit `suberror` raw error decoder in `opraying/effect/Socket`.
pub fn SocketError::from_raw(raw : @Effect.RawError) -> SocketError {
  decode_socket_error_val(@ffi.js(raw))
}

///|
fn decode_socket_error(e : @ffi.Js) -> @ffi.Js {
  @ffi.js(decode_socket_error_val(e))
}

// ---- Scoped Reader, Writer & Stream ---------------------------------------------

///|
#external
pub type SocketReader

///|
#external
pub type SocketWriter

///|
/// - **Upstream**: `effect/socket/Socket.Socket.reader`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/socket/Socket#Socket
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/socket/Socket.ts#L107
pub fn[R : @Effect.HasScope] Socket::reader(
  self : Socket,
) -> @Effect.Effect[SocketReader, SocketError, R] {
  let _scope : (R) -> @Effect.Provided[@Effect.Scope] = @Effect.HasScope::scope_cap
  ignore(_scope)
  @Effect.unsafe_from_js(
    @ffi.ffi_map_error(ffi_socket_reader(@ffi.js(self)), decode_socket_error),
  )
}

///|
/// - **Upstream**: `effect/socket/Socket.Socket.writer`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/socket/Socket#Socket
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/socket/Socket.ts#L108
pub fn[E, R : @Effect.HasScope] Socket::writer(
  self : Socket,
) -> @Effect.Effect[SocketWriter, E, R] {
  let _scope : (R) -> @Effect.Provided[@Effect.Scope] = @Effect.HasScope::scope_cap
  ignore(_scope)
  @Effect.unsafe_from_js(ffi_socket_writer(@ffi.js(self)))
}

///|
/// Convert a `Socket` into a binary `@Stream.Stream[Bytes, SocketError, R]`
/// (`Socket.toStream`), decoding all upstream socket failures (including clean
/// close events) into `SocketError`.
///
/// - **Upstream**: `effect/socket/Socket.toStream`
pub fn[R] Socket::to_bytes_stream(
  self : Socket,
) -> @Stream.Stream[Bytes, SocketError, R] {
  @Stream.unsafe_from_js(
    @ffi.ffi_stream_map_error(
      ffi_socket_to_stream(@ffi.js(self)),
      decode_socket_error,
    ),
  )
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Socket`.
pub fn[R] SocketReader::pull_bytes(
  self : SocketReader,
) -> @Effect.Effect[Array[Bytes], SocketError, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(
      @ffi.ffi_map_error(ffi_reader_pull(@ffi.js(self)), decode_socket_error),
      fn(raw) {
        let frames : FixedArray[@ffi.Js] = raw.cast()
        let out = Array::makei(frames.length(), fn(i) {
          ffi_frame_to_bytes(frames[i])
        })
        @ffi.js(out)
      },
    ),
  )
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Socket`.
pub fn[R] SocketReader::pull_strings(
  self : SocketReader,
) -> @Effect.Effect[Array[String], SocketError, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(
      @ffi.ffi_map_error(ffi_reader_pull(@ffi.js(self)), decode_socket_error),
      fn(raw) {
        let frames : FixedArray[@ffi.Js] = raw.cast()
        let out = Array::makei(frames.length(), fn(i) {
          ffi_frame_to_string(frames[i])
        })
        @ffi.js(out)
      },
    ),
  )
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Socket`.
pub fn[R] SocketWriter::write_bytes(
  self : SocketWriter,
  data : Bytes,
) -> @Effect.Effect[Unit, SocketError, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(
      @ffi.ffi_map_error(
        ffi_writer_write_bytes(@ffi.js(self), data),
        decode_socket_error,
      ),
      fn(_) { @ffi.js(()) },
    ),
  )
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Socket`.
pub fn[R] SocketWriter::write_string(
  self : SocketWriter,
  data : String,
) -> @Effect.Effect[Unit, SocketError, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(
      @ffi.ffi_map_error(
        ffi_writer_write_string(@ffi.js(self), data),
        decode_socket_error,
      ),
      fn(_) { @ffi.js(()) },
    ),
  )
}

///|
/// Write a batch of binary frames in order (`Writer.writeAll`).
///
/// - **Extension**: Batch binary write helper on `SocketWriter` in `opraying/effect/Socket`.
pub fn[R] SocketWriter::write_all(
  self : SocketWriter,
  chunks : ArrayView[Bytes],
) -> @Effect.Effect[Unit, SocketError, R] {
  if chunks.length() == 0 {
    return @Effect.succeed(())
  }
  let fixed = FixedArray::makei(chunks.length(), fn(i) { @ffi.js(chunks[i]) })
  @Effect.unsafe_from_js(
    @ffi.ffi_map(
      @ffi.ffi_map_error(
        ffi_writer_write_all(@ffi.js(self), fixed),
        decode_socket_error,
      ),
      fn(_) { @ffi.js(()) },
    ),
  )
}

///|
/// Write a batch of string frames in order (`Writer.writeAll`).
///
/// - **Extension**: Batch string write helper on `SocketWriter` in `opraying/effect/Socket`.
pub fn[R] SocketWriter::write_all_strings(
  self : SocketWriter,
  chunks : ArrayView[String],
) -> @Effect.Effect[Unit, SocketError, R] {
  if chunks.length() == 0 {
    return @Effect.succeed(())
  }
  let fixed = FixedArray::makei(chunks.length(), fn(i) { @ffi.js(chunks[i]) })
  @Effect.unsafe_from_js(
    @ffi.ffi_map(
      @ffi.ffi_map_error(
        ffi_writer_write_all(@ffi.js(self), fixed),
        decode_socket_error,
      ),
      fn(_) { @ffi.js(()) },
    ),
  )
}

///|
/// Close the socket by writing an upstream `CloseEvent(code, reason)`.
///
/// - **Upstream**: `effect/socket/Socket.CloseEvent`
pub fn[R] SocketWriter::close(
  self : SocketWriter,
  code? : Int32,
  reason? : String,
) -> @Effect.Effect[Unit, SocketError, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(
      @ffi.ffi_map_error(
        ffi_writer_close(@ffi.js(self), code, reason),
        decode_socket_error,
      ),
      fn(_) { @ffi.js(()) },
    ),
  )
}

// ---- Duplex In-Memory Sockets & WebSocket Layers --------------------------------

///|
/// Construct an in-memory `Socket` backed by Web `ReadableStream` + `WritableStream`.
///
/// - **Upstream**: `effect/socket/Socket.fromTransformStream`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/socket/Socket#fromTransformStream
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/socket/Socket.ts#L1330
pub fn[E, R] Socket::mock_duplex(
  incoming : ArrayView[String],
  on_write : (String) -> Unit,
) -> @Effect.Effect[Socket, E, R] {
  let acquire = @ffi.ffi_sync(fn() {
    ffi_mock_transform_stream(
      FixedArray::makei(incoming.length(), fn(i) { incoming[i] }),
      on_write,
    )
  })
  @Effect.unsafe_from_js(ffi_socket_from_transform(acquire))
}

///|
/// Create a connected bidirectional in-memory `(left, right)` `Socket` pair
/// where writes to `left` arrive on `right`'s reader and vice versa.
///
/// - **Extension**: In-memory bidirectional `Socket` pair for testing in `opraying/effect/Socket`.
pub fn[E, R] Socket::make_duplex() -> @Effect.Effect[(Socket, Socket), E, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(
      ffi_make_duplex_pair(
        ffi_socket_make,
        ffi_sock_is_close_event,
        ffi_sock_queue_unbounded,
        ffi_sock_queue_offer,
        ffi_sock_queue_fail,
        fn(q) { ffi_sock_queue_take_between(q, 1, 1024) },
        ffi_sock_add_finalizer,
        @ffi.ffi_succeed,
        @ffi.ffi_fail,
        @ffi.ffi_suspend,
        @ffi.ffi_flat_map,
        @ffi.ffi_map,
      ),
      fn(pair) {
        let left : Socket = @ffi.ffi_tuple_at(pair, 0).cast()
        let right : Socket = @ffi.ffi_tuple_at(pair, 1).cast()
        @ffi.js((left, right))
      },
    ),
  )
}

///|
/// Opaque WebSocket event handle delivered to `WebSocket::add_event_listener` callbacks.
#external
pub type WebSocketEvent

///|
/// Register an event listener on a raw `WebSocket` preserving function identity
/// so `remove_event_listener` can unregister the exact callback (`WebSocket.addEventListener`).
///
/// - **Upstream**: `effect/socket/Socket.WebSocket.addEventListener`
pub fn WebSocket::add_event_listener(
  self : WebSocket,
  type_ : String,
  listener : (WebSocketEvent) -> Unit,
  once? : Bool,
) -> Unit {
  let once_js : @ffi.Js = match once {
    Some(b) => @ffi.js(b)
    None => @ffi.ffi_undefined()
  }
  ffi_ws_add_event_listener(@ffi.js(self), type_, listener, once_js)
}

///|
/// Unregister a previously attached event listener from `WebSocket` (`WebSocket.removeEventListener`).
///
/// - **Upstream**: `effect/socket/Socket.WebSocket.removeEventListener`
pub fn WebSocket::remove_event_listener(
  self : WebSocket,
  type_ : String,
  listener : (WebSocketEvent) -> Unit,
) -> Unit {
  ffi_ws_remove_event_listener(@ffi.js(self), type_, listener)
}

///|
/// - **Upstream**: `effect/socket/Socket.layerWebSocketConstructorGlobal`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/socket/Socket#layerWebSocketConstructorGlobal
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/socket/Socket.ts#L901
pub fn[E, RIn] global_websocket_constructor_layer_async() -> @Effect.Layer[
  @Effect.Provided[WebSocketConstructor],
  E,
  RIn,
] {
  @Effect.Layer::unsafe_from_promise(ffi_socket_import_global_ws)
}

///|
/// - **Upstream**: `effect/socket/Socket.layerWebSocket`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/socket/Socket#layerWebSocket
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/socket/Socket.ts#L1298
pub fn[E, RIn : HasWebSocketConstructor] websocket_layer(
  url : String,
) -> @Effect.Layer[@Effect.Provided[Socket], E, RIn] {
  let _cap : (RIn) -> @Effect.Provided[WebSocketConstructor] = HasWebSocketConstructor::web_socket_constructor_cap
  ignore(_cap)
  @Effect.unsafe_layer_from_js(ffi_socket_layer_ws(url))
}

// ---- SocketServer Error & Address -----------------------------------------------

///|
/// Structured reason why a `SocketServer` failed
/// (`effect/socket/SocketServer.SocketServerErrorReason`).
#derive(Eq, Debug)
pub(all) enum SocketServerErrorReason {
  Open
  Unknown(String)
}

///|
pub extend SocketServerErrorReason with Eq::{equal, not_equal}

///|
pub extend SocketServerErrorReason with Debug::{to_repr}

///|
pub impl Show for SocketServerErrorReason with fn output(self, logger) {
  let s = match self {
    Open => "SocketServerOpenError"
    Unknown(tag) => tag
  }
  logger.write_string(s)
}

///|
pub extend SocketServerErrorReason with Show::{to_string, output}

///|
/// Decoded `effect/socket/SocketServer.SocketServerError`.
#derive(Eq, Debug)
pub(all) suberror SocketServerError {
  SocketServerError(reason~ : SocketServerErrorReason, message~ : String)
}

///|
pub extend SocketServerError with Eq::{equal, not_equal}

///|
pub extend SocketServerError with Debug::{to_repr}

///|
pub impl Show for SocketServerError with fn output(self, logger) {
  let SocketServerError(reason~, message~) = self
  if message.length() > 0 {
    logger.write_string("\{reason}: \{message}")
  } else {
    logger.write_string(reason.to_string())
  }
}

///|
pub extend SocketServerError with Show::{to_string, output}

///|
/// - **Extension**: MoonBit `suberror` / standard trait accessor helper.
pub fn SocketServerError::reason(
  self : SocketServerError,
) -> SocketServerErrorReason {
  let SocketServerError(reason~, ..) = self
  reason
}

///|
/// - **Extension**: MoonBit `suberror` / standard trait accessor helper.
pub fn SocketServerError::message(self : SocketServerError) -> String {
  let SocketServerError(message~, ..) = self
  message
}

///|
let socket_server_err_sample : SocketServerError = SocketServerError(
  reason=Unknown("SocketServerError"),
  message="",
)

///|
fn is_mbt_socket_server_error(e : @ffi.Js) -> Bool {
  @ffi.ffi_same_proto(e, @ffi.js(socket_server_err_sample))
}

///|
fn decode_socket_server_error_val(e : @ffi.Js) -> SocketServerError {
  if is_mbt_socket_server_error(e) {
    return e.cast()
  }
  let reason : SocketServerErrorReason = match @ffi.ffi_reason_tag(e) {
    Some("SocketServerOpenError") => Open
    Some(other) => Unknown(other)
    None =>
      match @ffi.ffi_error_tag(e) {
        Some(t) => Unknown(t)
        None => Unknown("SocketServerError")
      }
  }
  SocketServerError(reason~, message=@ffi.ffi_error_message(e))
}

///|
/// Full-fidelity decoder from a raw upstream `SocketServerError` into MoonBit
/// `SocketServerError`.
///
/// - **Extension**: MoonBit `suberror` raw error decoder in `opraying/effect/Socket`.
pub fn SocketServerError::from_raw(raw : @Effect.RawError) -> SocketServerError {
  decode_socket_server_error_val(@ffi.js(raw))
}

///|
/// Bound address of a `SocketServer` (`NetAddress.SocketAddress`).
#derive(Eq, Debug)
pub(all) enum SocketServerAddress {
  Inet(host~ : String, port~ : Int32)
  Unix(path~ : String)
  Other(String)
}

///|
pub extend SocketServerAddress with Eq::{equal, not_equal}

///|
pub extend SocketServerAddress with Debug::{to_repr}

///|
pub impl Show for SocketServerAddress with fn output(self, logger) {
  let s = match self {
    Inet(host~, port~) => "\{host}:\{port}"
    Unix(path~) => path
    Other(s) => s
  }
  logger.write_string(s)
}

///|
pub extend SocketServerAddress with Show::{to_string, output}

///|
/// Read the bound `SocketServerAddress` of a `SocketServer`
/// (`SocketServer.address`).
///
/// - **Extension**: Typed `SocketServer.address` accessor in `opraying/effect/Socket`.
pub fn SocketServer::address(self : SocketServer) -> SocketServerAddress {
  let addr = ffi_socket_server_address(@ffi.js(self))
  match ffi_addr_tag(addr) {
    "InetAddressV4" | "InetAddressV6" =>
      Inet(
        host=ffi_addr_inet_host(addr),
        port=@ffi.ffi_to_int32(ffi_addr_inet_port(addr)),
      )
    _ =>
      match ffi_addr_unix_path(addr) {
        Some(path) => Unix(path~)
        None => Other(ffi_addr_to_string(addr))
      }
  }
}

// ---- DatagramSocket Error & Typed Reader/Writer ---------------------------------

///|
/// Structured reason why a `DatagramSocket` operation failed
/// (`effect/socket/DatagramSocket.DatagramSocketErrorReason`).
#derive(Eq, Debug)
pub(all) enum DatagramSocketErrorReason {
  Open(kind~ : String)
  Read(kind~ : String)
  Write(kind~ : String)
  Closed
  Unsupported(capability~ : String, runtime~ : String)
  Unknown(String)
}

///|
pub extend DatagramSocketErrorReason with Eq::{equal, not_equal}

///|
pub extend DatagramSocketErrorReason with Debug::{to_repr}

///|
pub impl Show for DatagramSocketErrorReason with fn output(self, logger) {
  let s = match self {
    Open(kind~) => "DatagramSocketOpenError(\{kind})"
    Read(kind~) => "DatagramSocketReadError(\{kind})"
    Write(kind~) => "DatagramSocketWriteError(\{kind})"
    Closed => "DatagramSocketClosedError"
    Unsupported(capability~, runtime~) =>
      "DatagramSocketUnsupportedError(\{runtime}: \{capability})"
    Unknown(tag) => tag
  }
  logger.write_string(s)
}

///|
pub extend DatagramSocketErrorReason with Show::{to_string, output}

///|
/// Decoded `effect/socket/DatagramSocket.DatagramSocketError`.
#derive(Eq, Debug)
pub(all) suberror DatagramSocketError {
  DatagramSocketError(reason~ : DatagramSocketErrorReason, message~ : String)
}

///|
pub extend DatagramSocketError with Eq::{equal, not_equal}

///|
pub extend DatagramSocketError with Debug::{to_repr}

///|
pub impl Show for DatagramSocketError with fn output(self, logger) {
  let DatagramSocketError(reason~, message~) = self
  if message.length() > 0 {
    logger.write_string("\{reason}: \{message}")
  } else {
    logger.write_string(reason.to_string())
  }
}

///|
pub extend DatagramSocketError with Show::{to_string, output}

///|
/// - **Extension**: MoonBit `suberror` / standard trait accessor helper.
pub fn DatagramSocketError::reason(
  self : DatagramSocketError,
) -> DatagramSocketErrorReason {
  let DatagramSocketError(reason~, ..) = self
  reason
}

///|
/// - **Extension**: MoonBit `suberror` / standard trait accessor helper.
pub fn DatagramSocketError::message(self : DatagramSocketError) -> String {
  let DatagramSocketError(message~, ..) = self
  message
}

///|
let dg_err_sample : DatagramSocketError = DatagramSocketError(
  reason=Unknown("DatagramSocketError"),
  message="",
)

///|
fn is_mbt_dg_error(e : @ffi.Js) -> Bool {
  @ffi.ffi_same_proto(e, @ffi.js(dg_err_sample))
}

///|
fn decode_dg_error_val(e : @ffi.Js) -> DatagramSocketError {
  if is_mbt_dg_error(e) {
    return e.cast()
  }
  let raw_reason = @ffi.ffi_reason_value(e)
  let reason : DatagramSocketErrorReason = match @ffi.ffi_reason_tag(e) {
    Some("DatagramSocketOpenError") =>
      Open(kind=ffi_dg_reason_str(raw_reason, "kind"))
    Some("DatagramSocketReadError") =>
      Read(kind=ffi_dg_reason_str(raw_reason, "kind"))
    Some("DatagramSocketWriteError") =>
      Write(kind=ffi_dg_reason_str(raw_reason, "kind"))
    Some("DatagramSocketClosedError") => Closed
    Some("DatagramSocketUnsupportedError") =>
      Unsupported(
        capability=ffi_dg_reason_str(raw_reason, "capability"),
        runtime=ffi_dg_reason_str(raw_reason, "runtime"),
      )
    Some(other) => Unknown(other)
    None =>
      match @ffi.ffi_error_tag(e) {
        Some(t) => Unknown(t)
        None => Unknown("DatagramSocketError")
      }
  }
  DatagramSocketError(reason~, message=@ffi.ffi_error_message(e))
}

///|
/// Full-fidelity decoder from a raw upstream `DatagramSocketError` into MoonBit
/// `DatagramSocketError`.
///
/// - **Extension**: MoonBit `suberror` raw error decoder in `opraying/effect/Socket`.
pub fn DatagramSocketError::from_raw(
  raw : @Effect.RawError,
) -> DatagramSocketError {
  decode_dg_error_val(@ffi.js(raw))
}

///|
fn decode_dg_error(e : @ffi.Js) -> @ffi.Js {
  @ffi.js(decode_dg_error_val(e))
}

///|
/// Received UDP datagram packet (`effect/socket/DatagramSocket.Datagram`).
#external
pub type Datagram

///|
/// - **Extension**: Payload getter for `Datagram` in `opraying/effect/Socket`.
pub fn Datagram::payload(self : Datagram) -> Bytes {
  ffi_dg_payload(@ffi.js(self))
}

///|
/// - **Extension**: Sender IP host getter for `Datagram` in `opraying/effect/Socket`.
pub fn Datagram::host(self : Datagram) -> String {
  ffi_addr_inet_host(ffi_dg_address(@ffi.js(self)))
}

///|
/// - **Extension**: Sender port getter for `Datagram` in `opraying/effect/Socket`.
pub fn Datagram::port(self : Datagram) -> Int32 {
  @ffi.ffi_to_int32(ffi_addr_inet_port(ffi_dg_address(@ffi.js(self))))
}

///|
/// Scoped reader handle for a `DatagramSocket`.
#external
pub type DatagramSocketReader

///|
/// Scoped writer handle for a `DatagramSocket`.
#external
pub type DatagramSocketWriter

///|
/// Acquire the scoped reader for `self` (`DatagramSocket.reader`).
///
/// - **Extension**: Typed `DatagramSocket.reader` accessor in `opraying/effect/Socket`.
pub fn[R : @Effect.HasScope] DatagramSocket::reader(
  self : DatagramSocket,
) -> @Effect.Effect[DatagramSocketReader, DatagramSocketError, R] {
  let _scope : (R) -> @Effect.Provided[@Effect.Scope] = @Effect.HasScope::scope_cap
  ignore(_scope)
  @Effect.unsafe_from_js(
    @ffi.ffi_map_error(ffi_dg_reader(@ffi.js(self)), decode_dg_error),
  )
}

///|
/// Acquire the scoped writer for `self` (`DatagramSocket.writer`).
///
/// - **Extension**: Typed `DatagramSocket.writer` accessor in `opraying/effect/Socket`.
pub fn[E, R : @Effect.HasScope] DatagramSocket::writer(
  self : DatagramSocket,
) -> @Effect.Effect[DatagramSocketWriter, E, R] {
  let _scope : (R) -> @Effect.Provided[@Effect.Scope] = @Effect.HasScope::scope_cap
  ignore(_scope)
  @Effect.unsafe_from_js(ffi_dg_writer(@ffi.js(self)))
}

///|
/// Pull queued incoming datagrams from `self` (`DatagramSocket.Reader.pull`).
///
/// - **Extension**: Typed `DatagramSocketReader.pull` helper in `opraying/effect/Socket`.
pub fn[R] DatagramSocketReader::pull(
  self : DatagramSocketReader,
) -> @Effect.Effect[Array[Datagram], DatagramSocketError, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(
      @ffi.ffi_map_error(ffi_dg_reader_pull(@ffi.js(self)), decode_dg_error),
      fn(raw) {
        let arr : FixedArray[Datagram] = raw.cast()
        @ffi.js(Array::from_fixed_array(arr))
      },
    ),
  )
}

///|
/// Number of incoming packets dropped due to receive-buffer overflow since this
/// reader opened (`DatagramSocket.Reader.dropped`).
///
/// - **Extension**: Typed `DatagramSocketReader.dropped` accessor in `opraying/effect/Socket`.
pub fn DatagramSocketReader::dropped(self : DatagramSocketReader) -> Int32 {
  @ffi.ffi_to_int32(ffi_dg_reader_dropped(@ffi.js(self)))
}

///|
/// Send a binary datagram payload, optionally targeting an IP `host` and `port`.
///
/// - **Extension**: Typed `DatagramSocketWriter.write` helper in `opraying/effect/Socket`.
pub fn[R] DatagramSocketWriter::write_bytes(
  self : DatagramSocketWriter,
  payload : Bytes,
  host? : String,
  port? : Int32,
) -> @Effect.Effect[Unit, DatagramSocketError, R] {
  let addr = match (host, port) {
    (Some(h), Some(p)) => ffi_net_inet_from_ip_unsafe(h, p)
    _ => @ffi.ffi_undefined()
  }
  @Effect.unsafe_from_js(
    @ffi.ffi_map(
      @ffi.ffi_map_error(
        ffi_dg_writer_write(@ffi.js(self), @ffi.js(payload), addr),
        decode_dg_error,
      ),
      fn(_) { @ffi.js(()) },
    ),
  )
}

///|
/// Send a UTF-8 string datagram payload, optionally targeting an IP `host` and
/// `port`.
///
/// - **Extension**: Typed `DatagramSocketWriter.write` string helper in `opraying/effect/Socket`.
pub fn[R] DatagramSocketWriter::write_string(
  self : DatagramSocketWriter,
  payload : String,
  host? : String,
  port? : Int32,
) -> @Effect.Effect[Unit, DatagramSocketError, R] {
  let addr = match (host, port) {
    (Some(h), Some(p)) => ffi_net_inet_from_ip_unsafe(h, p)
    _ => @ffi.ffi_undefined()
  }
  @Effect.unsafe_from_js(
    @ffi.ffi_map(
      @ffi.ffi_map_error(
        ffi_dg_writer_write(@ffi.js(self), @ffi.js(payload), addr),
        decode_dg_error,
      ),
      fn(_) { @ffi.js(()) },
    ),
  )
}

///|
/// Reply directly to the sender of a received `Datagram` without re-parsing
/// its address.
///
/// - **Extension**: Typed `DatagramSocketWriter` reply helper in `opraying/effect/Socket`.
pub fn[R] DatagramSocketWriter::reply_bytes(
  self : DatagramSocketWriter,
  datagram : Datagram,
  payload : Bytes,
) -> @Effect.Effect[Unit, DatagramSocketError, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(
      @ffi.ffi_map_error(
        ffi_dg_writer_write(@ffi.js(self), @ffi.js(payload), @ffi.js(datagram)),
        decode_dg_error,
      ),
      fn(_) { @ffi.js(()) },
    ),
  )
}

///|
/// Construct a `Socket` by acquiring a browser/standard `WebSocket` inside the current `Scope`.
///
/// - **Upstream**: `effect/socket/Socket.fromWebSocket`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/socket/Socket#fromWebSocket
pub fn[R : @Effect.HasScope] Socket::from_web_socket(
  acquire : @Effect.Effect[WebSocket, SocketError, R],
) -> @Effect.Effect[Socket, SocketError, R] {
  let _scope : (R) -> @Effect.Provided[@Effect.Scope] = @Effect.HasScope::scope_cap
  ignore(_scope)
  @Effect.unsafe_from_js(
    @ffi.ffi_map_error(
      ffi_socket_from_web_socket(@ffi.js(acquire)),
      decode_socket_error,
    ),
  )
}

///|
/// Construct a `SocketError` representing a read failure (`effect/socket/Socket.SocketReadError`).
///
/// - **Upstream**: `effect/socket/Socket.SocketReadError`
pub fn SocketError::read(message~ : String) -> SocketError {
  SocketError(reason=Read, message~)
}

///|
/// Construct a `SocketError` representing a write failure (`effect/socket/Socket.SocketWriteError`).
///
/// - **Upstream**: `effect/socket/Socket.SocketWriteError`
pub fn SocketError::write(message~ : String) -> SocketError {
  SocketError(reason=Write, message~)
}

///|
/// Construct a `SocketError` representing a connection open failure (`effect/socket/Socket.SocketOpenError`).
///
/// - **Upstream**: `effect/socket/Socket.SocketOpenError`
pub fn SocketError::open(
  message~ : String,
  timeout~ : Bool = false,
) -> SocketError {
  SocketError(reason=if timeout { OpenTimeout } else { Open }, message~)
}

///|
/// Construct a `SocketError` representing an HTTP-to-WebSocket upgrade failure (`effect/socket/Socket.SocketUpgradeError`).
///
/// - **Upstream**: `effect/socket/Socket.SocketUpgradeError`
pub fn SocketError::upgrade(message~ : String) -> SocketError {
  SocketError(reason=Upgrade, message~)
}

///|
/// Construct a `SocketError` representing a peer/local socket closure (`effect/socket/Socket.SocketCloseError`).
///
/// - **Upstream**: `effect/socket/Socket.SocketCloseError`
pub fn SocketError::close(
  code~ : Int32,
  close_reason? : String,
  message~ : String = "",
) -> SocketError {
  SocketError(reason=Close(code~, close_reason~), message~)
}

///|
/// Construct a `SocketServerError` representing a bind/listen failure (`effect/socket/SocketServer.SocketServerOpenError`).
///
/// - **Upstream**: `effect/socket/SocketServer.SocketServerOpenError`
pub fn SocketServerError::open(message~ : String) -> SocketServerError {
  SocketServerError(reason=Open, message~)
}

///|
/// Construct a `SocketServerError` representing an unknown server failure (`effect/socket/SocketServer.SocketServerUnknownError`).
///
/// - **Upstream**: `effect/socket/SocketServer.SocketServerUnknownError`
pub fn SocketServerError::unknown(
  tag~ : String = "SocketServerUnknownError",
  message~ : String,
) -> SocketServerError {
  SocketServerError(reason=Unknown(tag), message~)
}

///|
/// Construct a `DatagramSocketError` representing an open/bind failure (`effect/socket/DatagramSocket.DatagramSocketOpenError`).
///
/// - **Upstream**: `effect/socket/DatagramSocket.DatagramSocketOpenError`
pub fn DatagramSocketError::open(
  kind~ : String = "Unknown",
  message~ : String,
) -> DatagramSocketError {
  DatagramSocketError(reason=Open(kind~), message~)
}

///|
/// Construct a `DatagramSocketError` representing a read failure (`effect/socket/DatagramSocket.DatagramSocketReadError`).
///
/// - **Upstream**: `effect/socket/DatagramSocket.DatagramSocketReadError`
pub fn DatagramSocketError::read(
  kind~ : String = "Unknown",
  message~ : String,
) -> DatagramSocketError {
  DatagramSocketError(reason=Read(kind~), message~)
}

///|
/// Construct a `DatagramSocketError` representing a write failure (`effect/socket/DatagramSocket.DatagramSocketWriteError`).
///
/// - **Upstream**: `effect/socket/DatagramSocket.DatagramSocketWriteError`
pub fn DatagramSocketError::write(
  kind~ : String = "Unknown",
  message~ : String,
) -> DatagramSocketError {
  DatagramSocketError(reason=Write(kind~), message~)
}

///|
/// Construct a `DatagramSocketError` representing a closed datagram socket (`effect/socket/DatagramSocket.DatagramSocketClosedError`).
///
/// - **Upstream**: `effect/socket/DatagramSocket.DatagramSocketClosedError`
pub fn DatagramSocketError::closed(
  message~ : String = "",
) -> DatagramSocketError {
  DatagramSocketError(reason=Closed, message~)
}

///|
/// Construct a `DatagramSocketError` representing an unsupported capability (`effect/socket/DatagramSocket.DatagramSocketUnsupportedError`).
///
/// - **Upstream**: `effect/socket/DatagramSocket.DatagramSocketUnsupportedError`
pub fn DatagramSocketError::unsupported(
  capability~ : String,
  runtime~ : String,
  message~ : String = "",
) -> DatagramSocketError {
  DatagramSocketError(reason=Unsupported(capability~, runtime~), message~)
}
