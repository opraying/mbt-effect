// Generated FFI declarations by scripts/gen-effect.mjs for Socket. Do not edit.

///|
#module("effect/socket/DatagramSocket")
extern "js" fn ffi_datagram_socket_make(
  options : DatagramSocketOptions,
) -> DatagramSocket = "make"

///|
#module("effect/socket/DatagramSocket")
extern "js" fn ffi_datagram_socket_is_datagram_socket_error(
  u : DatagramSocketU,
) -> Bool = "isDatagramSocketError"

///|
#module("effect/socket/DatagramSocket")
extern "js" fn ffi_datagram_socket_make_from_backing_socket(
  open_ : DatagramSocketOpen,
  options : @ffi.Js,
) -> @ffi.Js = "makeFromBackingSocket"

///|
#module("effect/socket/Socket")
extern "js" fn ffi_is_socket(u : SocketU) -> Bool = "isSocket"

///|
#module("effect/socket/Socket")
extern "js" fn ffi_make(options : SocketOptions) -> Socket = "make"

///|
#module("effect/socket/Socket")
extern "js" fn ffi_socket_reader_bytes(self_ : Socket) -> @ffi.Js = "readerBytes"

///|
#module("effect/socket/Socket")
extern "js" fn ffi_socket_reader_string(
  self_ : Socket,
  encoding : @ffi.Js,
) -> @ffi.Js = "readerString"

///|
#module("effect/socket/Socket")
extern "js" fn ffi_is_close_event(u : SocketU) -> Bool = "isCloseEvent"

///|
#module("effect/socket/Socket")
extern "js" fn ffi_is_socket_error(u : SocketU) -> Bool = "isSocketError"

///|
#module("effect/socket/Socket")
extern "js" fn ffi_socket_to_channel(self_ : Socket) -> Channel = "toChannel"

///|
#module("effect/socket/Socket")
extern "js" fn ffi_socket_to_channel_string(
  self_ : Socket,
  encoding : @ffi.Js,
) -> Channel = "toChannelString"

///|
#module("effect/socket/Socket")
extern "js" fn ffi_to_channel_with() -> SocketToChannelWithOut = "toChannelWith"

///|
#module("effect/socket/Socket")
extern "js" fn ffi_socket_to_stream(self_ : Socket) -> SocketStream = "toStream"

///|
#module("effect/socket/Socket")
extern "js" fn ffi_make_channel() -> Channel = "makeChannel"

///|
extern "js" fn ffi_opts_web_socket_add_event_listener_options(
  once : @ffi.Js,
) -> @ffi.Js =
  #| (once) => {
  #|   const _o = {};
  #|   if (once !== undefined) _o["once"] = once;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_svc_web_socket_add_event_listener(
  self_ : WebSocket,
  type_ : String,
  listener : WebSocketAddEventListenerListener,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, arg_type, listener, options) => self_.addEventListener(arg_type, listener, options)

///|
extern "js" fn ffi_svc_web_socket_remove_event_listener(
  self_ : WebSocket,
  type_ : String,
  listener : WebSocketRemoveEventListenerListener,
) -> @ffi.Js =
  #| (self_, arg_type, listener) => self_.removeEventListener(arg_type, listener)

///|
extern "js" fn ffi_svc_web_socket_close(
  self_ : WebSocket,
  code : @ffi.Js,
  reason : @ffi.Js,
) -> @ffi.Js =
  #| (self_, code, reason) => self_.close(code, reason)

///|
extern "js" fn ffi_svc_web_socket_send(
  self_ : WebSocket,
  data : String,
) -> @ffi.Js =
  #| (self_, data) => self_.send(data)

///|
extern "js" fn ffi_opts_socket_options(
  open_timeout : @ffi.Js,
  high_water_mark : @ffi.Js,
) -> @ffi.Js =
  #| (openTimeout, highWaterMark) => {
  #|   const _o = {};
  #|   if (openTimeout !== undefined) _o["openTimeout"] = openTimeout;
  #|   if (highWaterMark !== undefined) _o["highWaterMark"] = highWaterMark;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/socket/Socket")
extern "js" fn ffi_make_web_socket(
  url : SocketUrl,
  options : @ffi.Js,
) -> @ffi.Js = "makeWebSocket"

///|
extern "js" fn ffi_opts_socket_options_2(
  open_timeout : @ffi.Js,
  high_water_mark : @ffi.Js,
  disable_reconnects : @ffi.Js,
) -> @ffi.Js =
  #| (openTimeout, highWaterMark, disableReconnects) => {
  #|   const _o = {};
  #|   if (openTimeout !== undefined) _o["openTimeout"] = openTimeout;
  #|   if (highWaterMark !== undefined) _o["highWaterMark"] = highWaterMark;
  #|   if (disableReconnects !== undefined) _o["disableReconnects"] = disableReconnects;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/socket/Socket")
extern "js" fn ffi_from_web_socket(
  acquire : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "fromWebSocket"

///|
extern "js" fn ffi_opts_socket_options_3(
  open_timeout : @ffi.Js,
  high_water_mark : @ffi.Js,
) -> @ffi.Js =
  #| (openTimeout, highWaterMark) => {
  #|   const _o = {};
  #|   if (openTimeout !== undefined) _o["openTimeout"] = openTimeout;
  #|   if (highWaterMark !== undefined) _o["highWaterMark"] = highWaterMark;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/socket/Socket")
extern "js" fn ffi_make_web_socket_channel(
  url : String,
  options : @ffi.Js,
) -> Channel = "makeWebSocketChannel"

///|
extern "js" fn ffi_svc_socket_server_run(
  self_ : SocketServer,
  handler : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js =
  #| (self_, handler) => self_.run(handler)
