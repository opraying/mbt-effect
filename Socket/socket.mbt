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
fn decode_socket_error_val(e : @ffi.Js) -> SocketError {
  if @ffi.ffi_is_mbt_error(e) {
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
  if @ffi.ffi_is_mbt_error(e) {
    e
  } else {
    @ffi.js(decode_socket_error_val(e))
  }
}

// ---- Scoped Reader & Writer -----------------------------------------------------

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
  @Effect.unsafe_from_js(ffi_socket_writer(@ffi.js(self)))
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

// ---- Duplex Transform Mock & WebSocket Layers -----------------------------------

///|
/// Construct an in-memory `Socket` backed by Web `ReadableStream` + `WritableStream`.
///
/// - **Upstream**: `effect/socket/Socket.fromTransformStream`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/socket/Socket#fromTransformStream
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/socket/Socket.ts#L1330
pub fn[E, R] Socket::mock_duplex(
  incoming : Array[String],
  on_write : (String) -> Unit,
) -> @Effect.Effect[Socket, E, R] {
  let acquire = @ffi.ffi_sync(fn() {
    ffi_mock_transform_stream(FixedArray::from_array(incoming), on_write)
  })
  @Effect.unsafe_from_js(ffi_socket_from_transform(acquire))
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
  @Effect.unsafe_layer_from_js(ffi_socket_layer_ws(url))
}
