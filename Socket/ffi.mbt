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
  #| (frame) => frame instanceof Uint8Array ? frame : new TextEncoder().encode(String(frame))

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
extern "js" fn ffi_socket_layer_ws(url : String) -> @ffi.Js = "layerWebSocket"

///|
extern "js" fn ffi_socket_import_global_ws() -> @ffi.Js =
  #| () => import("effect/socket/Socket").then((S) => S.layerWebSocketConstructorGlobal)
