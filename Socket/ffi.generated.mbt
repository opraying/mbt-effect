// Generated FFI declarations by scripts/gen-effect.mjs for Socket. Do not edit.

///|
#module("effect/socket/DatagramSocket")
extern "js" fn ffi_datagram_socket_make(options : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/socket/DatagramSocket")
extern "js" fn ffi_datagram_socket_is_datagram_socket_error(
  u : @ffi.Js,
) -> @ffi.Js = "isDatagramSocketError"

///|
#module("effect/socket/DatagramSocket")
extern "js" fn ffi_datagram_socket_make_from_backing_socket(
  open_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "makeFromBackingSocket"

///|
#module("effect/socket/Socket")
extern "js" fn ffi_is_socket(u : @ffi.Js) -> @ffi.Js = "isSocket"

///|
#module("effect/socket/Socket")
extern "js" fn ffi_make(options : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/socket/Socket")
extern "js" fn ffi_reader_bytes(self_ : @ffi.Js) -> @ffi.Js = "readerBytes"

///|
#module("effect/socket/Socket")
extern "js" fn ffi_reader_string(
  self_ : @ffi.Js,
  encoding : @ffi.Js,
) -> @ffi.Js = "readerString"

///|
#module("effect/socket/Socket")
extern "js" fn ffi_is_close_event(u : @ffi.Js) -> @ffi.Js = "isCloseEvent"

///|
#module("effect/socket/Socket")
extern "js" fn ffi_is_socket_error(u : @ffi.Js) -> @ffi.Js = "isSocketError"

///|
#module("effect/socket/Socket")
extern "js" fn ffi_to_channel(self_ : @ffi.Js) -> @ffi.Js = "toChannel"

///|
#module("effect/socket/Socket")
extern "js" fn ffi_to_channel_string(
  self_ : @ffi.Js,
  encoding : @ffi.Js,
) -> @ffi.Js = "toChannelString"

///|
#module("effect/socket/Socket")
extern "js" fn ffi_to_channel_with() -> @ffi.Js = "toChannelWith"

///|
#module("effect/socket/Socket")
extern "js" fn ffi_to_stream(self_ : @ffi.Js) -> @ffi.Js = "toStream"

///|
#module("effect/socket/Socket")
extern "js" fn ffi_make_channel() -> @ffi.Js = "makeChannel"

///|
extern "js" fn ffi_svc_web_socket_add_event_listener(
  self_ : @ffi.Js,
  type_ : @ffi.Js,
  listener : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, arg_type, listener, options) => self_.addEventListener(arg_type, listener, options)

///|
extern "js" fn ffi_svc_web_socket_remove_event_listener(
  self_ : @ffi.Js,
  type_ : @ffi.Js,
  listener : @ffi.Js,
) -> @ffi.Js =
  #| (self_, arg_type, listener) => self_.removeEventListener(arg_type, listener)

///|
extern "js" fn ffi_svc_web_socket_close(
  self_ : @ffi.Js,
  code : @ffi.Js,
  reason : @ffi.Js,
) -> @ffi.Js =
  #| (self_, code, reason) => self_.close(code, reason)

///|
extern "js" fn ffi_svc_web_socket_send(
  self_ : @ffi.Js,
  data : @ffi.Js,
) -> @ffi.Js =
  #| (self_, data) => self_.send(data)

///|
#module("effect/socket/Socket")
extern "js" fn ffi_make_web_socket(url : @ffi.Js, options : @ffi.Js) -> @ffi.Js = "makeWebSocket"

///|
#module("effect/socket/Socket")
extern "js" fn ffi_from_web_socket(
  acquire : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "fromWebSocket"

///|
#module("effect/socket/Socket")
extern "js" fn ffi_make_web_socket_channel(
  url : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "makeWebSocketChannel"

///|
extern "js" fn ffi_svc_socket_server_run(
  self_ : @ffi.Js,
  handler : @ffi.Js,
) -> @ffi.Js =
  #| (self_, handler) => self_.run(handler)
