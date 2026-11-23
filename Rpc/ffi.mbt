///|
#module("effect/rpc/Rpc")
extern "js" fn ffi_rpc_make(tag : String, options : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/rpc/RpcSchema")
extern "js" fn ffi_rpc_stream_schema(options : @ffi.Js) -> @ffi.Js = "Stream"

///|
#module("effect/rpc/RpcGroup")
extern "js" fn ffi_rpc_group_make() -> @ffi.Js = "make"

///|
#module("effect/rpc/RpcTest")
extern "js" fn ffi_rpc_test_make_client(group : @ffi.Js) -> @ffi.Js = "makeClient"

///|
#module("effect/rpc/RpcClient")
extern "js" fn ffi_rpc_client_make(group : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/rpc/RpcClient")
extern "js" fn ffi_rpc_layer_protocol_http(options : @ffi.Js) -> @ffi.Js = "layerProtocolHttp"

///|
extern "js" fn ffi_rpc_options(
  payload : @ffi.Js,
  success : @ffi.Js,
  error : @ffi.Js?,
) -> @ffi.Js =
  #| (payload, success, error) => error === undefined ? { payload, success } : { payload, success, error }

///|
extern "js" fn ffi_stream_schema_opts(
  success : @ffi.Js,
  error : @ffi.Js,
) -> @ffi.Js =
  #| (success, error) => ({ success, error })

///|
extern "js" fn ffi_group_add(group : @ffi.Js, rpc : @ffi.Js) -> @ffi.Js =
  #| (group, rpc) => group.add(rpc)

///|
extern "js" fn ffi_group_prefix(group : @ffi.Js, pfx : String) -> @ffi.Js =
  #| (group, pfx) => group.prefix(pfx)

///|
extern "js" fn ffi_group_to_layer(
  group : @ffi.Js,
  handler_pairs : FixedArray[@ffi.Js],
) -> @ffi.Js =
  #| (group, pairs) => group.toLayer(Object.fromEntries(pairs))

///|
extern "js" fn ffi_rpc_call(
  client : @ffi.Js,
  tag : String,
  payload : @ffi.Js,
) -> @ffi.Js =
  #| (client, tag, payload) => client[tag](payload)

///|
extern "js" fn ffi_http_proto_opts(url : String) -> @ffi.Js =
  #| (url) => ({ url })

///|
extern "js" fn ffi_import_ndjson_layer() -> @ffi.Js =
  #| () => import("effect/rpc/RpcSerialization").then((m) => m.layerNdjson)

///|
extern "js" fn ffi_is_rpc_client_error(e : @ffi.Js) -> Bool =
  #| (e) => Boolean(e && typeof e === "object" && ("~effect/rpc/RpcClientError" in e || e._tag === "RpcClientError"))
