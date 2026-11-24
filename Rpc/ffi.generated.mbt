// Generated FFI declarations by scripts/gen-effect.mjs for Rpc. Do not edit.

///|
#module("effect/rpc/OpenRpc")
extern "js" fn ffi_open_rpc_annotations(options : OpenRpcOptions) -> @ffi.Js = "annotations"

///|
#module("effect/rpc/OpenRpc")
extern "js" fn ffi_open_rpc_from_rpc_group(
  group : RpcGroup,
  options : @ffi.Js,
) -> OpenRPCSpec = "fromRpcGroup"

///|
#module("effect/rpc/Rpc")
extern "js" fn ffi_is_rpc(u : @ffi.Js) -> Bool = "isRpc"

///|
#module("effect/rpc/Rpc")
extern "js" fn ffi_custom(f : RpcF) -> RpcCustomOut = "custom"

///|
#module("effect/rpc/Rpc")
extern "js" fn ffi_exit_schema(self_ : @ffi.Js) -> @ffi.Js = "exitSchema"

///|
#module("effect/rpc/Rpc")
extern "js" fn ffi_is_wrapper(u : RpcObject) -> Bool = "isWrapper"

///|
extern "js" fn ffi_opts_rpc_options(
  fork : @ffi.Js,
  uninterruptible : @ffi.Js,
) -> @ffi.Js =
  #| (fork, uninterruptible) => {
  #|   const _o = {};
  #|   if (fork !== undefined) _o["fork"] = fork;
  #|   if (uninterruptible !== undefined) _o["uninterruptible"] = uninterruptible;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/rpc/Rpc")
extern "js" fn ffi_wrap(options : @ffi.Js) -> RpcWrapOut = "wrap"

///|
#module("effect/rpc/Rpc")
extern "js" fn ffi_unwrap(value : WrapperOr) -> @ffi.Js = "unwrap"

///|
#module("effect/rpc/Rpc")
extern "js" fn ffi_wrapper_or_wrap_map(
  self_ : WrapperOr,
  f : (@ffi.Js) -> @ffi.Js,
) -> WrapperOr = "wrapMap"

///|
#module("effect/rpc/Rpc")
extern "js" fn ffi_fork(value : @ffi.Js) -> Wrapper = "fork"

///|
#module("effect/rpc/Rpc")
extern "js" fn ffi_uninterruptible(value : @ffi.Js) -> Wrapper = "uninterruptible"

///|
#module("effect/rpc/RpcClient")
extern "js" fn ffi_client_make_no_serialization(
  group : RpcGroup,
  options : @ffi.Js,
) -> @ffi.Js = "makeNoSerialization"

///|
#module("effect/rpc/RpcClient")
extern "js" fn ffi_client_with_headers(
  effect : @ffi.Js,
  headers : @ffi.Js,
) -> @ffi.Js = "withHeaders"

///|
extern "js" fn ffi_svc_protocol_run(
  self_ : Protocol,
  client_id : Double,
  f : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js =
  #| (self_, clientId, f) => self_.run(clientId, f)

///|
extern "js" fn ffi_svc_protocol_send(
  self_ : Protocol,
  client_id : Double,
  request : FromClientEncoded,
  transferables : @ffi.Js,
) -> @ffi.Js =
  #| (self_, clientId, request, transferables) => self_.send(clientId, request, transferables)

///|
extern "js" fn ffi_svc_protocol_codec_for(
  self_ : Protocol,
  schema : @ffi.Js,
) -> @ffi.Js =
  #| (self_, schema) => self_.codecFor(schema)

///|
#module("effect/rpc/RpcClient")
extern "js" fn ffi_client_make_protocol_http(
  client : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "makeProtocolHttp"

///|
extern "js" fn ffi_opts_rpc_client_options(
  retry_transient_errors : @ffi.Js,
  on_ping_timeout : @ffi.Js,
) -> @ffi.Js =
  #| (retryTransientErrors, onPingTimeout) => {
  #|   const _o = {};
  #|   if (retryTransientErrors !== undefined) _o["retryTransientErrors"] = retryTransientErrors;
  #|   if (onPingTimeout !== undefined) _o["onPingTimeout"] = onPingTimeout;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/rpc/RpcClient")
extern "js" fn ffi_client_make_protocol_socket(options : @ffi.Js) -> @ffi.Js = "makeProtocolSocket"

///|
#module("effect/rpc/RpcClient")
extern "js" fn ffi_client_layer_protocol_socket(options : @ffi.Js) -> @ffi.Js = "layerProtocolSocket"

///|
extern "js" fn ffi_opts_rpc_client_options_2(
  concurrency : @ffi.Js,
  target_utilization : @ffi.Js,
) -> @ffi.Js =
  #| (concurrency, targetUtilization) => {
  #|   const _o = {};
  #|   if (concurrency !== undefined) _o["concurrency"] = concurrency;
  #|   if (targetUtilization !== undefined) _o["targetUtilization"] = targetUtilization;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/rpc/RpcClient")
extern "js" fn ffi_client_make_protocol_worker(options : @ffi.Js) -> @ffi.Js = "makeProtocolWorker"

///|
#module("effect/rpc/RpcClient")
extern "js" fn ffi_client_layer_protocol_worker(options : @ffi.Js) -> @ffi.Js = "layerProtocolWorker"

///|
#module("effect/rpc/RpcMiddleware")
extern "js" fn ffi_middleware_service() -> RpcMiddlewareServiceOut = "Service"

///|
#module("effect/rpc/RpcSchema")
extern "js" fn ffi_schema_is_stream_schema(schema : Constraint) -> Bool = "isStreamSchema"

///|
extern "js" fn ffi_svc_rpc_serialization_make_unsafe(
  self_ : RpcSerialization,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.makeUnsafe(options)

///|
extern "js" fn ffi_svc_rpc_serialization_codec_for(
  self_ : RpcSerialization,
  schema : @ffi.Js,
) -> @ffi.Js =
  #| (self_, schema) => self_.codecFor(schema)

///|
#module("effect/rpc/RpcSerialization")
extern "js" fn ffi_serialization_make_ndjson(
  options : @ffi.Js,
) -> RpcSerializationMakeNdjsonOut = "makeNdjson"

///|
extern "js" fn ffi_opts_rpc_serialization_options(
  content_type : @ffi.Js,
  control_messages : @ffi.Js,
) -> @ffi.Js =
  #| (contentType, controlMessages) => {
  #|   const _o = {};
  #|   if (contentType !== undefined) _o["contentType"] = contentType;
  #|   if (controlMessages !== undefined) _o["controlMessages"] = controlMessages;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/rpc/RpcSerialization")
extern "js" fn ffi_serialization_json_rpc(
  options : @ffi.Js,
) -> RpcSerializationJsonRpcOut = "jsonRpc"

///|
#module("effect/rpc/RpcSerialization")
extern "js" fn ffi_serialization_nd_json_rpc(
  options : @ffi.Js,
) -> RpcSerializationNdJsonRpcOut = "ndJsonRpc"

///|
extern "js" fn ffi_serialization_layer_json() -> @ffi.Js =
  #| () => import("effect/rpc/RpcSerialization").then((m) => m.layerJson)

///|
extern "js" fn ffi_serialization_layer_ndjson() -> @ffi.Js =
  #| () => import("effect/rpc/RpcSerialization").then((m) => m.layerNdjson)

///|
#module("effect/rpc/RpcSerialization")
extern "js" fn ffi_serialization_layer_ndjson_with(
  options : @ffi.Js,
) -> @ffi.Js = "layerNdjsonWith"

///|
#module("effect/rpc/RpcSerialization")
extern "js" fn ffi_serialization_layer_json_rpc(options : @ffi.Js) -> @ffi.Js = "layerJsonRpc"

///|
#module("effect/rpc/RpcSerialization")
extern "js" fn ffi_serialization_layer_nd_json_rpc(
  options : @ffi.Js,
) -> @ffi.Js = "layerNdJsonRpc"

///|
extern "js" fn ffi_opts_rpc_serialization_options_2(
  fingerprint_payloads : @ffi.Js,
) -> @ffi.Js =
  #| (fingerprintPayloads) => {
  #|   const _o = {};
  #|   if (fingerprintPayloads !== undefined) _o["fingerprintPayloads"] = fingerprintPayloads;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/rpc/RpcSerialization")
extern "js" fn ffi_serialization_layer_schema_binary(
  options : @ffi.Js,
) -> @ffi.Js = "layerSchemaBinary"

///|
#module("effect/rpc/RpcServer")
extern "js" fn ffi_server_make_no_serialization(
  group : RpcGroup,
  options : @ffi.Js,
) -> @ffi.Js = "makeNoSerialization"

///|
extern "js" fn ffi_opts_rpc_server_options(
  disable_tracing : @ffi.Js,
  span_prefix : @ffi.Js,
  span_attributes : @ffi.Js,
  disable_fatal_defects : @ffi.Js,
) -> @ffi.Js =
  #| (disableTracing, spanPrefix, spanAttributes, disableFatalDefects) => {
  #|   const _o = {};
  #|   if (disableTracing !== undefined) _o["disableTracing"] = disableTracing;
  #|   if (spanPrefix !== undefined) _o["spanPrefix"] = spanPrefix;
  #|   if (spanAttributes !== undefined) _o["spanAttributes"] = spanAttributes;
  #|   if (disableFatalDefects !== undefined) _o["disableFatalDefects"] = disableFatalDefects;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/rpc/RpcServer")
extern "js" fn ffi_server_make(group : RpcGroup, options : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/rpc/RpcServer")
extern "js" fn ffi_server_layer(group : RpcGroup, options : @ffi.Js) -> @ffi.Js = "layer"

///|
#module("effect/rpc/RpcServer")
extern "js" fn ffi_server_layer_http(options : @ffi.Js) -> @ffi.Js = "layerHttp"

///|
extern "js" fn ffi_server_layer_protocol_socket_server() -> @ffi.Js =
  #| () => import("effect/rpc/RpcServer").then((m) => m.layerProtocolSocketServer)

///|
#module("effect/rpc/RpcServer")
extern "js" fn ffi_server_make_protocol_websocket(
  options : RpcServerOptions,
) -> @ffi.Js = "makeProtocolWebsocket"

///|
#module("effect/rpc/RpcServer")
extern "js" fn ffi_server_layer_protocol_websocket(
  options : RpcServerOptions,
) -> @ffi.Js = "layerProtocolWebsocket"

///|
#module("effect/rpc/RpcServer")
extern "js" fn ffi_server_make_protocol_with_http_effect(
  options : @ffi.Js,
) -> @ffi.Js = "makeProtocolWithHttpEffect"

///|
#module("effect/rpc/RpcServer")
extern "js" fn ffi_server_make_protocol_http(options : @ffi.Js) -> @ffi.Js = "makeProtocolHttp"

///|
#module("effect/rpc/RpcServer")
extern "js" fn ffi_server_layer_protocol_http(options : @ffi.Js) -> @ffi.Js = "layerProtocolHttp"

///|
extern "js" fn ffi_server_layer_protocol_stdio() -> @ffi.Js =
  #| () => import("effect/rpc/RpcServer").then((m) => m.layerProtocolStdio)

///|
extern "js" fn ffi_server_layer_protocol_worker_runner() -> @ffi.Js =
  #| () => import("effect/rpc/RpcServer").then((m) => m.layerProtocolWorkerRunner)

///|
extern "js" fn ffi_svc_initial_message_iterator_281474976710661(
  self_ : InitialMessage,
) -> @ffi.Js =
  #| (self_) => self_.__@iterator@281474976710661()

///|
extern "js" fn ffi_svc_initial_message_to_string(
  self_ : InitialMessage,
) -> @ffi.Js =
  #| (self_) => self_.toString()

///|
extern "js" fn ffi_svc_initial_message_to_json(
  self_ : InitialMessage,
) -> @ffi.Js =
  #| (self_) => self_.toJSON()

///|
extern "js" fn ffi_svc_initial_message_node_inspect_symbol_281474976710837(
  self_ : InitialMessage,
) -> @ffi.Js =
  #| (self_) => self_.__@NodeInspectSymbol@281474976710837()

///|
extern "js" fn ffi_svc_initial_message_pipe(self_ : InitialMessage) -> @ffi.Js =
  #| (self_) => self_.pipe()

///|
#module("effect/rpc/RpcWorker")
extern "js" fn ffi_worker_make_initial_message(
  schema : @ffi.Js,
  effect : @ffi.Js,
) -> @ffi.Js = "makeInitialMessage"

///|
fn _gen_try_decode_union_a0c506d4(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "SchemaError" => {
      let _e : Error = @Schema.SchemaError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
#module("effect/rpc/RpcWorker")
extern "js" fn ffi_worker_layer_initial_message(
  schema : @ffi.Js,
  build : @ffi.Js,
) -> @ffi.Js = "layerInitialMessage"

///|
#module("effect/rpc/RpcWorker")
extern "js" fn ffi_worker_initial_message(schema : @ffi.Js) -> @ffi.Js = "initialMessage"

///|
fn _gen_try_decode_union_944b65ff(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "NoSuchElementError" => {
      let _e : Error = @Effect.NoSuchElementError::from_raw(_raw)
      Some(_e)
    }
    "SchemaError" => {
      let _e : Error = @Schema.SchemaError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}
