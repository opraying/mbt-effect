// Generated FFI declarations by scripts/gen-effect.mjs for PlatformNode. Do not edit.

///|
extern "js" fn ffi_address_resolver_layer() -> @ffi.Js =
  #| () => import("@effect/platform-node/NodeAddressResolver").then((m) => m.layer)

///|
extern "js" fn ffi_child_process_spawner_layer() -> @ffi.Js =
  #| () => import("@effect/platform-node/NodeChildProcessSpawner").then((m) => m.layer)

///|
extern "js" fn ffi_child_process_spawner_flatten_command_run(
  command : @ffi.Js,
) -> @ffi.Js =
  #| (command) => import("@effect/platform-node/NodeChildProcessSpawner").then((m) => m.flattenCommand(command))

///|
extern "js" fn ffi_cluster_http_layer_load(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/platform-node/NodeClusterHttp").then((m) => m.layer(options))

///|
extern "js" fn ffi_cluster_http_layer_http_server() -> @ffi.Js =
  #| () => import("@effect/platform-node/NodeClusterHttp").then((m) => m.layerHttpServer)

///|
extern "js" fn ffi_cluster_http_layer_k8s_http_client() -> @ffi.Js =
  #| () => import("@effect/platform-node/NodeClusterHttp").then((m) => m.layerK8sHttpClient)

///|
extern "js" fn ffi_cluster_socket_layer_load(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/platform-node/NodeClusterSocket").then((m) => m.layer(options))

///|
extern "js" fn ffi_cluster_socket_layer_dispatcher_k8s() -> @ffi.Js =
  #| () => import("@effect/platform-node/NodeClusterSocket").then((m) => m.layerDispatcherK8s)

///|
extern "js" fn ffi_cluster_socket_layer_k8s_http_client() -> @ffi.Js =
  #| () => import("@effect/platform-node/NodeClusterSocket").then((m) => m.layerK8sHttpClient)

///|
extern "js" fn ffi_cluster_socket_layer_client_protocol() -> @ffi.Js =
  #| () => import("@effect/platform-node/NodeClusterSocket").then((m) => m.layerClientProtocol)

///|
extern "js" fn ffi_cluster_socket_layer_socket_server() -> @ffi.Js =
  #| () => import("@effect/platform-node/NodeClusterSocket").then((m) => m.layerSocketServer)

///|
extern "js" fn ffi_crypto_layer_secure_random() -> @ffi.Js =
  #| () => import("@effect/platform-node/NodeCrypto").then((m) => m.layerSecureRandom)

///|
extern "js" fn ffi_crypto_layer_digest() -> @ffi.Js =
  #| () => import("@effect/platform-node/NodeCrypto").then((m) => m.layerDigest)

///|
extern "js" fn ffi_crypto_layer_mac() -> @ffi.Js =
  #| () => import("@effect/platform-node/NodeCrypto").then((m) => m.layerMac)

///|
extern "js" fn ffi_crypto_layer_kdf() -> @ffi.Js =
  #| () => import("@effect/platform-node/NodeCrypto").then((m) => m.layerKdf)

///|
extern "js" fn ffi_crypto_layer_aead() -> @ffi.Js =
  #| () => import("@effect/platform-node/NodeCrypto").then((m) => m.layerAead)

///|
extern "js" fn ffi_crypto_layer_cipher() -> @ffi.Js =
  #| () => import("@effect/platform-node/NodeCrypto").then((m) => m.layerCipher)

///|
extern "js" fn ffi_crypto_layer_signature() -> @ffi.Js =
  #| () => import("@effect/platform-node/NodeCrypto").then((m) => m.layerSignature)

///|
extern "js" fn ffi_crypto_layer_key_agreement() -> @ffi.Js =
  #| () => import("@effect/platform-node/NodeCrypto").then((m) => m.layerKeyAgreement)

///|
extern "js" fn ffi_crypto_layer_key_wrap() -> @ffi.Js =
  #| () => import("@effect/platform-node/NodeCrypto").then((m) => m.layerKeyWrap)

///|
extern "js" fn ffi_crypto_layer() -> @ffi.Js =
  #| () => import("@effect/platform-node/NodeCrypto").then((m) => m.layer)

///|
extern "js" fn ffi_datagram_socket_make_run(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/platform-node/NodeDatagramSocket").then((m) => m.make(options))

///|
extern "js" fn ffi_datagram_socket_from_socket_run(
  acquire : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (acquire, options) => import("@effect/platform-node/NodeDatagramSocket").then((m) => m.fromSocket(acquire, options))

///|
extern "js" fn ffi_datagram_socket_layer_load(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/platform-node/NodeDatagramSocket").then((m) => m.layer(options))

///|
extern "js" fn ffi_dns_layer() -> @ffi.Js =
  #| () => import("@effect/platform-node/NodeDns").then((m) => m.layer)

///|
extern "js" fn ffi_dns_layer_config_load(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/platform-node/NodeDns").then((m) => m.layerConfig(options))

///|
extern "js" fn ffi_opts_node_dns_options(
  timeout : @ffi.Js,
  tries : @ffi.Js,
) -> @ffi.Js =
  #| (timeout, tries) => {
  #|   const _o = {};
  #|   if (timeout !== undefined) _o["timeout"] = timeout;
  #|   if (tries !== undefined) _o["tries"] = tries;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_dns_make_run(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/platform-node/NodeDns").then((m) => m.make(options))

///|
extern "js" fn ffi_file_system_layer() -> @ffi.Js =
  #| () => import("@effect/platform-node/NodeFileSystem").then((m) => m.layer)

///|
extern "js" fn ffi_svc_dispatcher_event_names(self_ : Dispatcher) -> @ffi.Js =
  #| (self_) => self_.eventNames()

///|
extern "js" fn ffi_svc_dispatcher_get_max_listeners(
  self_ : Dispatcher,
) -> @ffi.Js =
  #| (self_) => self_.getMaxListeners()

///|
extern "js" fn ffi_svc_dispatcher_listener_count(
  self_ : Dispatcher,
  event_name : DispatcherListenerCountEventName,
  listener : @ffi.Js,
) -> @ffi.Js =
  #| (self_, eventName, listener) => self_.listenerCount(eventName, listener)

///|
extern "js" fn ffi_svc_dispatcher_dispatch(
  self_ : Dispatcher,
  options : DispatchOptions,
  handler : DispatchHandler,
) -> @ffi.Js =
  #| (self_, options, handler) => self_.dispatch(options, handler)

///|
extern "js" fn ffi_svc_dispatcher_connect(
  self_ : Dispatcher,
  options : ConnectOptions,
  callback : DispatcherConnectCallback,
) -> @ffi.Js =
  #| (self_, options, callback) => self_.connect(options, callback)

///|
extern "js" fn ffi_svc_dispatcher_compose(
  self_ : Dispatcher,
  dispatchers : FixedArray[@ffi.Js],
) -> @ffi.Js =
  #| (self_, dispatchers) => self_.compose(dispatchers)

///|
extern "js" fn ffi_svc_dispatcher_request(
  self_ : Dispatcher,
  options : RequestOptions,
  callback : DispatcherRequestCallback,
) -> @ffi.Js =
  #| (self_, options, callback) => self_.request(options, callback)

///|
extern "js" fn ffi_svc_dispatcher_pipeline(
  self_ : Dispatcher,
  options : PipelineOptions,
  handler : PipelineHandler,
) -> @ffi.Js =
  #| (self_, options, handler) => self_.pipeline(options, handler)

///|
extern "js" fn ffi_svc_dispatcher_stream(
  self_ : Dispatcher,
  options : RequestOptions,
  factory : StreamFactory,
  callback : DispatcherStreamCallback,
) -> @ffi.Js =
  #| (self_, options, factory, callback) => self_.stream(options, factory, callback)

///|
extern "js" fn ffi_svc_dispatcher_upgrade(
  self_ : Dispatcher,
  options : UpgradeOptions,
  callback : DispatcherUpgradeCallback,
) -> @ffi.Js =
  #| (self_, options, callback) => self_.upgrade(options, callback)

///|
extern "js" fn ffi_svc_dispatcher_close(
  self_ : Dispatcher,
  callback : () -> @ffi.Js,
) -> @ffi.Js =
  #| (self_, callback) => self_.close(callback)

///|
extern "js" fn ffi_svc_dispatcher_destroy(
  self_ : Dispatcher,
  err : DispatcherDestroyErr,
  callback : () -> @ffi.Js,
) -> @ffi.Js =
  #| (self_, err, callback) => self_.destroy(err, callback)

///|
extern "js" fn ffi_svc_dispatcher_on(
  self_ : Dispatcher,
  event_name : String,
  callback : DispatcherOnCallback,
) -> @ffi.Js =
  #| (self_, eventName, callback) => self_.on(eventName, callback)

///|
extern "js" fn ffi_svc_dispatcher_once(
  self_ : Dispatcher,
  event_name : String,
  callback : DispatcherOnceCallback,
) -> @ffi.Js =
  #| (self_, eventName, callback) => self_.once(eventName, callback)

///|
extern "js" fn ffi_svc_dispatcher_off(
  self_ : Dispatcher,
  event_name : String,
  callback : DispatcherOffCallback,
) -> @ffi.Js =
  #| (self_, eventName, callback) => self_.off(eventName, callback)

///|
extern "js" fn ffi_svc_dispatcher_add_listener(
  self_ : Dispatcher,
  event_name : String,
  callback : DispatcherAddListenerCallback,
) -> @ffi.Js =
  #| (self_, eventName, callback) => self_.addListener(eventName, callback)

///|
extern "js" fn ffi_svc_dispatcher_remove_listener(
  self_ : Dispatcher,
  event_name : String,
  callback : DispatcherRemoveListenerCallback,
) -> @ffi.Js =
  #| (self_, eventName, callback) => self_.removeListener(eventName, callback)

///|
extern "js" fn ffi_svc_dispatcher_prepend_listener(
  self_ : Dispatcher,
  event_name : String,
  callback : DispatcherPrependListenerCallback,
) -> @ffi.Js =
  #| (self_, eventName, callback) => self_.prependListener(eventName, callback)

///|
extern "js" fn ffi_svc_dispatcher_prepend_once_listener(
  self_ : Dispatcher,
  event_name : String,
  callback : DispatcherPrependOnceListenerCallback,
) -> @ffi.Js =
  #| (self_, eventName, callback) => self_.prependOnceListener(eventName, callback)

///|
extern "js" fn ffi_svc_dispatcher_listeners(
  self_ : Dispatcher,
  event_name : String,
) -> @ffi.Js =
  #| (self_, eventName) => self_.listeners(eventName)

///|
extern "js" fn ffi_svc_dispatcher_raw_listeners(
  self_ : Dispatcher,
  event_name : String,
) -> @ffi.Js =
  #| (self_, eventName) => self_.rawListeners(eventName)

///|
extern "js" fn ffi_svc_dispatcher_emit(
  self_ : Dispatcher,
  event_name : String,
  origin : String,
  targets : FixedArray[@ffi.Js],
) -> @ffi.Js =
  #| (self_, eventName, origin, targets) => self_.emit(eventName, origin, targets)

///|
extern "js" fn ffi_svc_dispatcher_remove_all_listeners(
  self_ : Dispatcher,
  event_name : @ffi.Js,
) -> @ffi.Js =
  #| (self_, eventName) => self_.removeAllListeners(eventName)

///|
extern "js" fn ffi_svc_dispatcher_set_max_listeners(
  self_ : Dispatcher,
  n : Int32,
) -> @ffi.Js =
  #| (self_, n) => self_.setMaxListeners(n)

///|
extern "js" fn ffi_http_client_make_dispatcher_options_run(
  options : @ffi.Js,
) -> @ffi.Js =
  #| (options) => import("@effect/platform-node/NodeHttpClient").then((m) => m.makeDispatcherOptions(options))

///|
extern "js" fn ffi_http_client_layer_dispatcher_options_load(
  options : @ffi.Js,
) -> @ffi.Js =
  #| (options) => import("@effect/platform-node/NodeHttpClient").then((m) => m.layerDispatcherOptions(options))

///|
extern "js" fn ffi_http_client_layer_dispatcher() -> @ffi.Js =
  #| () => import("@effect/platform-node/NodeHttpClient").then((m) => m.layerDispatcher)

///|
extern "js" fn ffi_http_client_dispatcher_layer_global() -> @ffi.Js =
  #| () => import("@effect/platform-node/NodeHttpClient").then((m) => m.dispatcherLayerGlobal)

///|
extern "js" fn ffi_http_client_layer_undici_no_dispatcher() -> @ffi.Js =
  #| () => import("@effect/platform-node/NodeHttpClient").then((m) => m.layerUndiciNoDispatcher)

///|
extern "js" fn ffi_http_client_layer_undici() -> @ffi.Js =
  #| () => import("@effect/platform-node/NodeHttpClient").then((m) => m.layerUndici)

///|
extern "js" fn ffi_http_client_layer_undici_options_load(
  options : @ffi.Js,
) -> @ffi.Js =
  #| (options) => import("@effect/platform-node/NodeHttpClient").then((m) => m.layerUndiciOptions(options))

///|
extern "js" fn ffi_http_client_make_agent_run(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/platform-node/NodeHttpClient").then((m) => m.makeAgent(options))

///|
extern "js" fn ffi_http_client_layer_agent_options_load(
  options : @ffi.Js,
) -> @ffi.Js =
  #| (options) => import("@effect/platform-node/NodeHttpClient").then((m) => m.layerAgentOptions(options))

///|
extern "js" fn ffi_http_client_layer_agent() -> @ffi.Js =
  #| () => import("@effect/platform-node/NodeHttpClient").then((m) => m.layerAgent)

///|
extern "js" fn ffi_http_client_layer_node_http_no_agent() -> @ffi.Js =
  #| () => import("@effect/platform-node/NodeHttpClient").then((m) => m.layerNodeHttpNoAgent)

///|
extern "js" fn ffi_http_client_layer_node_http() -> @ffi.Js =
  #| () => import("@effect/platform-node/NodeHttpClient").then((m) => m.layerNodeHttp)

///|
extern "js" fn ffi_http_client_layer_node_http_options_load(
  options : @ffi.Js,
) -> @ffi.Js =
  #| (options) => import("@effect/platform-node/NodeHttpClient").then((m) => m.layerNodeHttpOptions(options))

///|
extern "js" fn ffi_http_client_layer_fetch() -> @ffi.Js =
  #| () => import("@effect/platform-node/NodeHttpClient").then((m) => m.layerFetch)

///|
extern "js" fn ffi_http_platform_layer() -> @ffi.Js =
  #| () => import("@effect/platform-node/NodeHttpPlatform").then((m) => m.layer)

///|
extern "js" fn ffi_http_server_make_run(
  evaluate : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (evaluate, options) => import("@effect/platform-node/NodeHttpServer").then((m) => m.make(evaluate, options))

///|
extern "js" fn ffi_http_server_make_handler_run(
  http_effect : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (httpEffect, options) => import("@effect/platform-node/NodeHttpServer").then((m) => m.makeHandler(httpEffect, options))

///|
extern "js" fn ffi_http_server_make_upgrade_handler_run(
  lazy_wss : @ffi.Js,
  http_effect : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (lazyWss, httpEffect, options) => import("@effect/platform-node/NodeHttpServer").then((m) => m.makeUpgradeHandler(lazyWss, httpEffect, options))

///|
extern "js" fn ffi_http_server_layer_server_load(
  evaluate : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (evaluate, options) => import("@effect/platform-node/NodeHttpServer").then((m) => m.layerServer(evaluate, options))

///|
extern "js" fn ffi_http_server_layer_http_services() -> @ffi.Js =
  #| () => import("@effect/platform-node/NodeHttpServer").then((m) => m.layerHttpServices)

///|
extern "js" fn ffi_http_server_layer_load(
  evaluate : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (evaluate, options) => import("@effect/platform-node/NodeHttpServer").then((m) => m.layer(evaluate, options))

///|
extern "js" fn ffi_http_server_layer_config_load(
  evaluate : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (evaluate, options) => import("@effect/platform-node/NodeHttpServer").then((m) => m.layerConfig(evaluate, options))

///|
extern "js" fn ffi_http_server_layer_test() -> @ffi.Js =
  #| () => import("@effect/platform-node/NodeHttpServer").then((m) => m.layerTest)

///|
extern "js" fn ffi_http_server_request_to_incoming_message_run(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (arg_self) => import("@effect/platform-node/NodeHttpServerRequest").then((m) => m.toIncomingMessage(arg_self))

///|
extern "js" fn ffi_http_server_request_to_server_response_run(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (arg_self) => import("@effect/platform-node/NodeHttpServerRequest").then((m) => m.toServerResponse(arg_self))

///|
extern "js" fn ffi_multipart_stream_run(
  source : @ffi.Js,
  headers : @ffi.Js,
) -> @ffi.Js =
  #| (source, headers) => import("@effect/platform-node/NodeMultipart").then((m) => m.stream(source, headers))

///|
extern "js" fn ffi_multipart_persisted_run(
  source : @ffi.Js,
  headers : @ffi.Js,
) -> @ffi.Js =
  #| (source, headers) => import("@effect/platform-node/NodeMultipart").then((m) => m.persisted(source, headers))

///|
extern "js" fn ffi_multipart_file_to_readable_run(file : @ffi.Js) -> @ffi.Js =
  #| (file) => import("@effect/platform-node/NodeMultipart").then((m) => m.fileToReadable(file))

///|
extern "js" fn ffi_multipart_parser_make_run(config : @ffi.Js) -> @ffi.Js =
  #| (config) => import("@effect/platform-node/NodeMultipartParser").then((m) => m.make(config))

///|
extern "js" fn ffi_path_layer() -> @ffi.Js =
  #| () => import("@effect/platform-node/NodePath").then((m) => m.layer)

///|
extern "js" fn ffi_path_layer_posix() -> @ffi.Js =
  #| () => import("@effect/platform-node/NodePath").then((m) => m.layerPosix)

///|
extern "js" fn ffi_path_layer_win32() -> @ffi.Js =
  #| () => import("@effect/platform-node/NodePath").then((m) => m.layerWin32)

///|
extern "js" fn ffi_svc_node_redis_use_(
  self_ : NodeRedis,
  f : NodeRedisUseF,
) -> @ffi.Js =
  #| (self_, f) => self_.use(f)

///|
extern "js" fn ffi_redis_layer_load(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/platform-node/NodeRedis").then((m) => m.layer(options))

///|
extern "js" fn ffi_redis_layer_config_load(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/platform-node/NodeRedis").then((m) => m.layerConfig(options))

///|
extern "js" fn ffi_opts_node_runtime_options(
  disable_error_reporting : @ffi.Js,
) -> @ffi.Js =
  #| (disableErrorReporting) => {
  #|   const _o = {};
  #|   if (disableErrorReporting !== undefined) _o["disableErrorReporting"] = disableErrorReporting;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_runtime_run_main_run(
  effect : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (effect, options) => import("@effect/platform-node/NodeRuntime").then((m) => m.runMain(effect, options))

///|
extern "js" fn ffi_services_layer() -> @ffi.Js =
  #| () => import("@effect/platform-node/NodeServices").then((m) => m.layer)

///|
extern "js" fn ffi_sink_from_writable_run(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/platform-node/NodeSink").then((m) => m.fromWritable(options))

///|
extern "js" fn ffi_sink_from_writable_channel_run(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/platform-node/NodeSink").then((m) => m.fromWritableChannel(options))

///|
extern "js" fn ffi_sink_pull_into_writable_run(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/platform-node/NodeSink").then((m) => m.pullIntoWritable(options))

///|
extern "js" fn ffi_socket_layer_web_socket_constructor() -> @ffi.Js =
  #| () => import("@effect/platform-node/NodeSocket").then((m) => m.layerWebSocketConstructor)

///|
extern "js" fn ffi_opts_node_socket_options(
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
extern "js" fn ffi_socket_layer_web_socket_load(
  url : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (url, options) => import("@effect/platform-node/NodeSocket").then((m) => m.layerWebSocket(url, options))

///|
extern "js" fn ffi_svc_net_socket_event_names(self_ : NetSocket) -> @ffi.Js =
  #| (self_) => self_.eventNames()

///|
extern "js" fn ffi_svc_net_socket_get_max_listeners(
  self_ : NetSocket,
) -> @ffi.Js =
  #| (self_) => self_.getMaxListeners()

///|
extern "js" fn ffi_svc_net_socket_set_max_listeners(
  self_ : NetSocket,
  n : Int32,
) -> @ffi.Js =
  #| (self_, n) => self_.setMaxListeners(n)

///|
extern "js" fn ffi_svc_net_socket_destroy_soon(self_ : NetSocket) -> @ffi.Js =
  #| (self_) => self_.destroySoon()

///|
extern "js" fn ffi_svc_net_socket_write(
  self_ : NetSocket,
  buffer : String,
  cb : @ffi.Js,
) -> @ffi.Js =
  #| (self_, buffer, cb) => self_.write(buffer, cb)

///|
extern "js" fn ffi_svc_net_socket_connect(
  self_ : NetSocket,
  options : SocketConnectOpts,
  connection_listener : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options, connectionListener) => self_.connect(options, connectionListener)

///|
extern "js" fn ffi_svc_net_socket_set_encoding(
  self_ : NetSocket,
  encoding : @ffi.Js,
) -> @ffi.Js =
  #| (self_, encoding) => self_.setEncoding(encoding)

///|
extern "js" fn ffi_svc_net_socket_pause(self_ : NetSocket) -> @ffi.Js =
  #| (self_) => self_.pause()

///|
extern "js" fn ffi_svc_net_socket_reset_and_destroy(
  self_ : NetSocket,
) -> @ffi.Js =
  #| (self_) => self_.resetAndDestroy()

///|
extern "js" fn ffi_svc_net_socket_resume_(self_ : NetSocket) -> @ffi.Js =
  #| (self_) => self_.resume()

///|
extern "js" fn ffi_svc_net_socket_set_timeout(
  self_ : NetSocket,
  timeout : Int32,
  callback : @ffi.Js,
) -> @ffi.Js =
  #| (self_, timeout, callback) => self_.setTimeout(timeout, callback)

///|
extern "js" fn ffi_svc_net_socket_set_no_delay(
  self_ : NetSocket,
  no_delay : @ffi.Js,
) -> @ffi.Js =
  #| (self_, noDelay) => self_.setNoDelay(noDelay)

///|
extern "js" fn ffi_svc_net_socket_set_keep_alive(
  self_ : NetSocket,
  options : SetKeepAliveOptions,
) -> @ffi.Js =
  #| (self_, options) => self_.setKeepAlive(options)

///|
extern "js" fn ffi_svc_net_socket_get_type_of_service(
  self_ : NetSocket,
) -> @ffi.Js =
  #| (self_) => self_.getTypeOfService()

///|
extern "js" fn ffi_svc_net_socket_set_type_of_service(
  self_ : NetSocket,
  tos : Int32,
) -> @ffi.Js =
  #| (self_, tos) => self_.setTypeOfService(tos)

///|
extern "js" fn ffi_svc_net_socket_address(self_ : NetSocket) -> @ffi.Js =
  #| (self_) => self_.address()

///|
extern "js" fn ffi_svc_net_socket_unref(self_ : NetSocket) -> @ffi.Js =
  #| (self_) => self_.unref()

///|
extern "js" fn ffi_svc_net_socket_ref_(self_ : NetSocket) -> @ffi.Js =
  #| (self_) => self_.ref()

///|
extern "js" fn ffi_svc_net_socket_end(
  self_ : NetSocket,
  callback : @ffi.Js,
) -> @ffi.Js =
  #| (self_, callback) => self_.end(callback)

///|
extern "js" fn ffi_svc_net_socket_add_listener(
  self_ : NetSocket,
  event_name : @ffi.Js,
  listener : NetSocketAddListenerListener,
) -> @ffi.Js =
  #| (self_, eventName, listener) => self_.addListener(eventName, listener)

///|
extern "js" fn ffi_svc_net_socket_listener_count(
  self_ : NetSocket,
  event_name : @ffi.Js,
  listener : @ffi.Js,
) -> @ffi.Js =
  #| (self_, eventName, listener) => self_.listenerCount(eventName, listener)

///|
extern "js" fn ffi_svc_net_socket_listeners(
  self_ : NetSocket,
  event_name : @ffi.Js,
) -> @ffi.Js =
  #| (self_, eventName) => self_.listeners(eventName)

///|
extern "js" fn ffi_svc_net_socket_off(
  self_ : NetSocket,
  event_name : @ffi.Js,
  listener : NetSocketOffListener,
) -> @ffi.Js =
  #| (self_, eventName, listener) => self_.off(eventName, listener)

///|
extern "js" fn ffi_svc_net_socket_on(
  self_ : NetSocket,
  event_name : @ffi.Js,
  listener : NetSocketOnListener,
) -> @ffi.Js =
  #| (self_, eventName, listener) => self_.on(eventName, listener)

///|
extern "js" fn ffi_svc_net_socket_once(
  self_ : NetSocket,
  event_name : @ffi.Js,
  listener : NetSocketOnceListener,
) -> @ffi.Js =
  #| (self_, eventName, listener) => self_.once(eventName, listener)

///|
extern "js" fn ffi_svc_net_socket_prepend_listener(
  self_ : NetSocket,
  event_name : @ffi.Js,
  listener : NetSocketPrependListenerListener,
) -> @ffi.Js =
  #| (self_, eventName, listener) => self_.prependListener(eventName, listener)

///|
extern "js" fn ffi_svc_net_socket_prepend_once_listener(
  self_ : NetSocket,
  event_name : @ffi.Js,
  listener : NetSocketPrependOnceListenerListener,
) -> @ffi.Js =
  #| (self_, eventName, listener) => self_.prependOnceListener(eventName, listener)

///|
extern "js" fn ffi_svc_net_socket_raw_listeners(
  self_ : NetSocket,
  event_name : @ffi.Js,
) -> @ffi.Js =
  #| (self_, eventName) => self_.rawListeners(eventName)

///|
extern "js" fn ffi_svc_net_socket_remove_all_listeners(
  self_ : NetSocket,
  event_name : @ffi.Js,
) -> @ffi.Js =
  #| (self_, eventName) => self_.removeAllListeners(eventName)

///|
extern "js" fn ffi_svc_net_socket_remove_listener(
  self_ : NetSocket,
  event_name : @ffi.Js,
  listener : NetSocketRemoveListenerListener,
) -> @ffi.Js =
  #| (self_, eventName, listener) => self_.removeListener(eventName, listener)

///|
extern "js" fn ffi_svc_net_socket_read(
  self_ : NetSocket,
  size : Int32,
) -> @ffi.Js =
  #| (self_, size) => self_._read(size)

///|
extern "js" fn ffi_svc_net_socket_is_paused(self_ : NetSocket) -> @ffi.Js =
  #| (self_) => self_.isPaused()

///|
extern "js" fn ffi_svc_net_socket_unpipe(
  self_ : NetSocket,
  destination : @ffi.Js,
) -> @ffi.Js =
  #| (self_, destination) => self_.unpipe(destination)

///|
extern "js" fn ffi_svc_net_socket_unshift(
  self_ : NetSocket,
  chunk : @ffi.Js,
  encoding : @ffi.Js,
) -> @ffi.Js =
  #| (self_, chunk, encoding) => self_.unshift(chunk, encoding)

///|
extern "js" fn ffi_svc_net_socket_wrap(
  self_ : NetSocket,
  stream : ReadableStream,
) -> @ffi.Js =
  #| (self_, stream) => self_.wrap(stream)

///|
extern "js" fn ffi_svc_net_socket_push(
  self_ : NetSocket,
  chunk : @ffi.Js,
  encoding : @ffi.Js,
) -> @ffi.Js =
  #| (self_, chunk, encoding) => self_.push(chunk, encoding)

///|
extern "js" fn ffi_opts_net_socket_pipe_options(end : @ffi.Js) -> @ffi.Js =
  #| (end) => {
  #|   const _o = {};
  #|   if (end !== undefined) _o["end"] = end;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_svc_net_socket_pipe(
  self_ : NetSocket,
  destination : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, destination, options) => self_.pipe(destination, options)

///|
extern "js" fn ffi_svc_net_socket_compose(
  self_ : NetSocket,
  stream : NetSocketComposeStream,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, stream, options) => self_.compose(stream, options)

///|
extern "js" fn ffi_opts_net_socket_iterator_options(
  destroy_on_return : @ffi.Js,
) -> @ffi.Js =
  #| (destroyOnReturn) => {
  #|   const _o = {};
  #|   if (destroyOnReturn !== undefined) _o["destroyOnReturn"] = destroyOnReturn;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_svc_net_socket_iterator(
  self_ : NetSocket,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.iterator(options)

///|
extern "js" fn ffi_opts_net_socket_map_options(
  concurrency : @ffi.Js,
  high_water_mark : @ffi.Js,
) -> @ffi.Js =
  #| (concurrency, highWaterMark) => {
  #|   const _o = {};
  #|   if (concurrency !== undefined) _o["concurrency"] = concurrency;
  #|   if (highWaterMark !== undefined) _o["highWaterMark"] = highWaterMark;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_svc_net_socket_map(
  self_ : NetSocket,
  fn_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, arg_fn, options) => self_.map(arg_fn, options)

///|
extern "js" fn ffi_opts_net_socket_filter_options(
  concurrency : @ffi.Js,
  high_water_mark : @ffi.Js,
) -> @ffi.Js =
  #| (concurrency, highWaterMark) => {
  #|   const _o = {};
  #|   if (concurrency !== undefined) _o["concurrency"] = concurrency;
  #|   if (highWaterMark !== undefined) _o["highWaterMark"] = highWaterMark;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_svc_net_socket_filter(
  self_ : NetSocket,
  fn_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, arg_fn, options) => self_.filter(arg_fn, options)

///|
extern "js" fn ffi_opts_net_socket_for_each_options(
  concurrency : @ffi.Js,
) -> @ffi.Js =
  #| (concurrency) => {
  #|   const _o = {};
  #|   if (concurrency !== undefined) _o["concurrency"] = concurrency;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_svc_net_socket_for_each(
  self_ : NetSocket,
  fn_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, arg_fn, options) => self_.forEach(arg_fn, options)

///|
extern "js" fn ffi_svc_net_socket_to_array(
  self_ : NetSocket,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.toArray(options)

///|
extern "js" fn ffi_opts_net_socket_some_options(
  concurrency : @ffi.Js,
) -> @ffi.Js =
  #| (concurrency) => {
  #|   const _o = {};
  #|   if (concurrency !== undefined) _o["concurrency"] = concurrency;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_svc_net_socket_some(
  self_ : NetSocket,
  fn_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, arg_fn, options) => self_.some(arg_fn, options)

///|
extern "js" fn ffi_opts_net_socket_find_options(
  concurrency : @ffi.Js,
) -> @ffi.Js =
  #| (concurrency) => {
  #|   const _o = {};
  #|   if (concurrency !== undefined) _o["concurrency"] = concurrency;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_svc_net_socket_find(
  self_ : NetSocket,
  fn_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, arg_fn, options) => self_.find(arg_fn, options)

///|
extern "js" fn ffi_opts_net_socket_every_options(
  concurrency : @ffi.Js,
) -> @ffi.Js =
  #| (concurrency) => {
  #|   const _o = {};
  #|   if (concurrency !== undefined) _o["concurrency"] = concurrency;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_svc_net_socket_every(
  self_ : NetSocket,
  fn_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, arg_fn, options) => self_.every(arg_fn, options)

///|
extern "js" fn ffi_opts_net_socket_flat_map_options(
  concurrency : @ffi.Js,
) -> @ffi.Js =
  #| (concurrency) => {
  #|   const _o = {};
  #|   if (concurrency !== undefined) _o["concurrency"] = concurrency;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_svc_net_socket_flat_map(
  self_ : NetSocket,
  fn_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, arg_fn, options) => self_.flatMap(arg_fn, options)

///|
extern "js" fn ffi_svc_net_socket_drop(
  self_ : NetSocket,
  limit : Int32,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, limit, options) => self_.drop(limit, options)

///|
extern "js" fn ffi_svc_net_socket_take(
  self_ : NetSocket,
  limit : Int32,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, limit, options) => self_.take(limit, options)

///|
extern "js" fn ffi_svc_net_socket_reduce(
  self_ : NetSocket,
  fn_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_, arg_fn) => self_.reduce(arg_fn)

///|
extern "js" fn ffi_svc_net_socket_destroy(
  self_ : NetSocket,
  error : NetSocketDestroyError,
  callback : @ffi.Js,
) -> @ffi.Js =
  #| (self_, error, callback) => self_._destroy(error, callback)

///|
extern "js" fn ffi_svc_net_socket_async_iterator_281474976787107(
  self_ : NetSocket,
) -> @ffi.Js =
  #| (self_) => self_.__@asyncIterator@281474976787107()

///|
extern "js" fn ffi_svc_net_socket_to_async_streamable_281474979392991(
  self_ : NetSocket,
) -> @ffi.Js =
  #| (self_) => self_.__@toAsyncStreamable@281474979392991()

///|
extern "js" fn ffi_svc_net_socket_async_dispose_281474976727472(
  self_ : NetSocket,
) -> @ffi.Js =
  #| (self_) => self_.__@asyncDispose@281474976727472()

///|
extern "js" fn ffi_svc_net_socket_final_(
  self_ : NetSocket,
  callback : @ffi.Js,
) -> @ffi.Js =
  #| (self_, callback) => self_._final(callback)

///|
extern "js" fn ffi_svc_net_socket_set_default_encoding(
  self_ : NetSocket,
  encoding : BufferEncoding,
) -> @ffi.Js =
  #| (self_, encoding) => self_.setDefaultEncoding(encoding)

///|
extern "js" fn ffi_svc_net_socket_cork(self_ : NetSocket) -> @ffi.Js =
  #| (self_) => self_.cork()

///|
extern "js" fn ffi_svc_net_socket_uncork(self_ : NetSocket) -> @ffi.Js =
  #| (self_) => self_.uncork()

///|
extern "js" fn ffi_socket_make_net_run(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/platform-node/NodeSocket").then((m) => m.makeNet(options))

///|
extern "js" fn ffi_opts_node_socket_options_2(
  open_timeout : @ffi.Js,
  chunk_size : @ffi.Js,
  tls_server : @ffi.Js,
  disable_reconnects : @ffi.Js,
) -> @ffi.Js =
  #| (openTimeout, chunkSize, tlsServer, disableReconnects) => {
  #|   const _o = {};
  #|   if (openTimeout !== undefined) _o["openTimeout"] = openTimeout;
  #|   if (chunkSize !== undefined) _o["chunkSize"] = chunkSize;
  #|   if (tlsServer !== undefined) _o["tlsServer"] = tlsServer;
  #|   if (disableReconnects !== undefined) _o["disableReconnects"] = disableReconnects;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_socket_from_duplex_run(
  open_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (arg_open, options) => import("@effect/platform-node/NodeSocket").then((m) => m.fromDuplex(arg_open, options))

///|
extern "js" fn ffi_socket_make_net_channel_run(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/platform-node/NodeSocket").then((m) => m.makeNetChannel(options))

///|
extern "js" fn ffi_socket_layer_net_load(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/platform-node/NodeSocket").then((m) => m.layerNet(options))

///|
extern "js" fn ffi_socket_make_tls_run(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/platform-node/NodeSocket").then((m) => m.makeTls(options))

///|
extern "js" fn ffi_socket_make_tls_channel_run(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/platform-node/NodeSocket").then((m) => m.makeTlsChannel(options))

///|
extern "js" fn ffi_socket_layer_tls_load(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/platform-node/NodeSocket").then((m) => m.layerTls(options))

///|
extern "js" fn ffi_svc_incoming_message_set_timeout(
  self_ : IncomingMessage,
  msecs : Int32,
  callback : @ffi.Js,
) -> @ffi.Js =
  #| (self_, msecs, callback) => self_.setTimeout(msecs, callback)

///|
extern "js" fn ffi_svc_incoming_message_destroy(
  self_ : IncomingMessage,
  error : @ffi.Js,
) -> @ffi.Js =
  #| (self_, error) => self_.destroy(error)

///|
extern "js" fn ffi_svc_incoming_message_add_listener(
  self_ : IncomingMessage,
  event_name : @ffi.Js,
  listener : IncomingMessageAddListenerListener,
) -> @ffi.Js =
  #| (self_, eventName, listener) => self_.addListener(eventName, listener)

///|
extern "js" fn ffi_svc_incoming_message_listener_count(
  self_ : IncomingMessage,
  event_name : @ffi.Js,
  listener : @ffi.Js,
) -> @ffi.Js =
  #| (self_, eventName, listener) => self_.listenerCount(eventName, listener)

///|
extern "js" fn ffi_svc_incoming_message_listeners(
  self_ : IncomingMessage,
  event_name : @ffi.Js,
) -> @ffi.Js =
  #| (self_, eventName) => self_.listeners(eventName)

///|
extern "js" fn ffi_svc_incoming_message_off(
  self_ : IncomingMessage,
  event_name : @ffi.Js,
  listener : IncomingMessageOffListener,
) -> @ffi.Js =
  #| (self_, eventName, listener) => self_.off(eventName, listener)

///|
extern "js" fn ffi_svc_incoming_message_on(
  self_ : IncomingMessage,
  event_name : @ffi.Js,
  listener : IncomingMessageOnListener,
) -> @ffi.Js =
  #| (self_, eventName, listener) => self_.on(eventName, listener)

///|
extern "js" fn ffi_svc_incoming_message_once(
  self_ : IncomingMessage,
  event_name : @ffi.Js,
  listener : IncomingMessageOnceListener,
) -> @ffi.Js =
  #| (self_, eventName, listener) => self_.once(eventName, listener)

///|
extern "js" fn ffi_svc_incoming_message_prepend_listener(
  self_ : IncomingMessage,
  event_name : @ffi.Js,
  listener : IncomingMessagePrependListenerListener,
) -> @ffi.Js =
  #| (self_, eventName, listener) => self_.prependListener(eventName, listener)

///|
extern "js" fn ffi_svc_incoming_message_prepend_once_listener(
  self_ : IncomingMessage,
  event_name : @ffi.Js,
  listener : IncomingMessagePrependOnceListenerListener,
) -> @ffi.Js =
  #| (self_, eventName, listener) => self_.prependOnceListener(eventName, listener)

///|
extern "js" fn ffi_svc_incoming_message_raw_listeners(
  self_ : IncomingMessage,
  event_name : @ffi.Js,
) -> @ffi.Js =
  #| (self_, eventName) => self_.rawListeners(eventName)

///|
extern "js" fn ffi_svc_incoming_message_remove_all_listeners(
  self_ : IncomingMessage,
  event_name : @ffi.Js,
) -> @ffi.Js =
  #| (self_, eventName) => self_.removeAllListeners(eventName)

///|
extern "js" fn ffi_svc_incoming_message_remove_listener(
  self_ : IncomingMessage,
  event_name : @ffi.Js,
  listener : IncomingMessageRemoveListenerListener,
) -> @ffi.Js =
  #| (self_, eventName, listener) => self_.removeListener(eventName, listener)

///|
extern "js" fn ffi_svc_incoming_message_event_names(
  self_ : IncomingMessage,
) -> @ffi.Js =
  #| (self_) => self_.eventNames()

///|
extern "js" fn ffi_svc_incoming_message_get_max_listeners(
  self_ : IncomingMessage,
) -> @ffi.Js =
  #| (self_) => self_.getMaxListeners()

///|
extern "js" fn ffi_svc_incoming_message_set_max_listeners(
  self_ : IncomingMessage,
  n : Int32,
) -> @ffi.Js =
  #| (self_, n) => self_.setMaxListeners(n)

///|
extern "js" fn ffi_opts_incoming_message_pipe_options(end : @ffi.Js) -> @ffi.Js =
  #| (end) => {
  #|   const _o = {};
  #|   if (end !== undefined) _o["end"] = end;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_svc_incoming_message_pipe(
  self_ : IncomingMessage,
  destination : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, destination, options) => self_.pipe(destination, options)

///|
extern "js" fn ffi_svc_incoming_message_read(
  self_ : IncomingMessage,
  size : Int32,
) -> @ffi.Js =
  #| (self_, size) => self_._read(size)

///|
extern "js" fn ffi_svc_incoming_message_set_encoding(
  self_ : IncomingMessage,
  encoding : BufferEncoding,
) -> @ffi.Js =
  #| (self_, encoding) => self_.setEncoding(encoding)

///|
extern "js" fn ffi_svc_incoming_message_pause(
  self_ : IncomingMessage,
) -> @ffi.Js =
  #| (self_) => self_.pause()

///|
extern "js" fn ffi_svc_incoming_message_resume_(
  self_ : IncomingMessage,
) -> @ffi.Js =
  #| (self_) => self_.resume()

///|
extern "js" fn ffi_svc_incoming_message_is_paused(
  self_ : IncomingMessage,
) -> @ffi.Js =
  #| (self_) => self_.isPaused()

///|
extern "js" fn ffi_svc_incoming_message_unpipe(
  self_ : IncomingMessage,
  destination : @ffi.Js,
) -> @ffi.Js =
  #| (self_, destination) => self_.unpipe(destination)

///|
extern "js" fn ffi_svc_incoming_message_unshift(
  self_ : IncomingMessage,
  chunk : @ffi.Js,
  encoding : @ffi.Js,
) -> @ffi.Js =
  #| (self_, chunk, encoding) => self_.unshift(chunk, encoding)

///|
extern "js" fn ffi_svc_incoming_message_wrap(
  self_ : IncomingMessage,
  stream : ReadableStream,
) -> @ffi.Js =
  #| (self_, stream) => self_.wrap(stream)

///|
extern "js" fn ffi_svc_incoming_message_push(
  self_ : IncomingMessage,
  chunk : @ffi.Js,
  encoding : @ffi.Js,
) -> @ffi.Js =
  #| (self_, chunk, encoding) => self_.push(chunk, encoding)

///|
extern "js" fn ffi_svc_incoming_message_compose(
  self_ : IncomingMessage,
  stream : IncomingMessageComposeStream,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, stream, options) => self_.compose(stream, options)

///|
extern "js" fn ffi_opts_incoming_message_iterator_options(
  destroy_on_return : @ffi.Js,
) -> @ffi.Js =
  #| (destroyOnReturn) => {
  #|   const _o = {};
  #|   if (destroyOnReturn !== undefined) _o["destroyOnReturn"] = destroyOnReturn;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_svc_incoming_message_iterator(
  self_ : IncomingMessage,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.iterator(options)

///|
extern "js" fn ffi_opts_incoming_message_map_options(
  concurrency : @ffi.Js,
  high_water_mark : @ffi.Js,
) -> @ffi.Js =
  #| (concurrency, highWaterMark) => {
  #|   const _o = {};
  #|   if (concurrency !== undefined) _o["concurrency"] = concurrency;
  #|   if (highWaterMark !== undefined) _o["highWaterMark"] = highWaterMark;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_svc_incoming_message_map(
  self_ : IncomingMessage,
  fn_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, arg_fn, options) => self_.map(arg_fn, options)

///|
extern "js" fn ffi_opts_incoming_message_filter_options(
  concurrency : @ffi.Js,
  high_water_mark : @ffi.Js,
) -> @ffi.Js =
  #| (concurrency, highWaterMark) => {
  #|   const _o = {};
  #|   if (concurrency !== undefined) _o["concurrency"] = concurrency;
  #|   if (highWaterMark !== undefined) _o["highWaterMark"] = highWaterMark;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_svc_incoming_message_filter(
  self_ : IncomingMessage,
  fn_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, arg_fn, options) => self_.filter(arg_fn, options)

///|
extern "js" fn ffi_opts_incoming_message_for_each_options(
  concurrency : @ffi.Js,
) -> @ffi.Js =
  #| (concurrency) => {
  #|   const _o = {};
  #|   if (concurrency !== undefined) _o["concurrency"] = concurrency;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_svc_incoming_message_for_each(
  self_ : IncomingMessage,
  fn_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, arg_fn, options) => self_.forEach(arg_fn, options)

///|
extern "js" fn ffi_svc_incoming_message_to_array(
  self_ : IncomingMessage,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.toArray(options)

///|
extern "js" fn ffi_opts_incoming_message_some_options(
  concurrency : @ffi.Js,
) -> @ffi.Js =
  #| (concurrency) => {
  #|   const _o = {};
  #|   if (concurrency !== undefined) _o["concurrency"] = concurrency;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_svc_incoming_message_some(
  self_ : IncomingMessage,
  fn_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, arg_fn, options) => self_.some(arg_fn, options)

///|
extern "js" fn ffi_opts_incoming_message_find_options(
  concurrency : @ffi.Js,
) -> @ffi.Js =
  #| (concurrency) => {
  #|   const _o = {};
  #|   if (concurrency !== undefined) _o["concurrency"] = concurrency;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_svc_incoming_message_find(
  self_ : IncomingMessage,
  fn_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, arg_fn, options) => self_.find(arg_fn, options)

///|
extern "js" fn ffi_opts_incoming_message_every_options(
  concurrency : @ffi.Js,
) -> @ffi.Js =
  #| (concurrency) => {
  #|   const _o = {};
  #|   if (concurrency !== undefined) _o["concurrency"] = concurrency;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_svc_incoming_message_every(
  self_ : IncomingMessage,
  fn_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, arg_fn, options) => self_.every(arg_fn, options)

///|
extern "js" fn ffi_opts_incoming_message_flat_map_options(
  concurrency : @ffi.Js,
) -> @ffi.Js =
  #| (concurrency) => {
  #|   const _o = {};
  #|   if (concurrency !== undefined) _o["concurrency"] = concurrency;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_svc_incoming_message_flat_map(
  self_ : IncomingMessage,
  fn_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, arg_fn, options) => self_.flatMap(arg_fn, options)

///|
extern "js" fn ffi_svc_incoming_message_drop(
  self_ : IncomingMessage,
  limit : Int32,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, limit, options) => self_.drop(limit, options)

///|
extern "js" fn ffi_svc_incoming_message_take(
  self_ : IncomingMessage,
  limit : Int32,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, limit, options) => self_.take(limit, options)

///|
extern "js" fn ffi_svc_incoming_message_reduce(
  self_ : IncomingMessage,
  fn_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_, arg_fn) => self_.reduce(arg_fn)

///|
extern "js" fn ffi_svc_incoming_message_async_iterator_281474976787107(
  self_ : IncomingMessage,
) -> @ffi.Js =
  #| (self_) => self_.__@asyncIterator@281474976787107()

///|
extern "js" fn ffi_svc_incoming_message_to_async_streamable_281474979392991(
  self_ : IncomingMessage,
) -> @ffi.Js =
  #| (self_) => self_.__@toAsyncStreamable@281474979392991()

///|
extern "js" fn ffi_svc_incoming_message_async_dispose_281474976727472(
  self_ : IncomingMessage,
) -> @ffi.Js =
  #| (self_) => self_.__@asyncDispose@281474976727472()

///|
extern "js" fn ffi_socket_server_make_run(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/platform-node/NodeSocketServer").then((m) => m.make(options))

///|
extern "js" fn ffi_socket_server_layer_load(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/platform-node/NodeSocketServer").then((m) => m.layer(options))

///|
extern "js" fn ffi_socket_server_make_tls_run(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/platform-node/NodeSocketServer").then((m) => m.makeTls(options))

///|
extern "js" fn ffi_socket_server_layer_tls_load(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/platform-node/NodeSocketServer").then((m) => m.layerTls(options))

///|
extern "js" fn ffi_socket_server_make_web_socket_run(
  options : @ffi.Js,
) -> @ffi.Js =
  #| (options) => import("@effect/platform-node/NodeSocketServer").then((m) => m.makeWebSocket(options))

///|
extern "js" fn ffi_socket_server_layer_web_socket_load(
  options : @ffi.Js,
) -> @ffi.Js =
  #| (options) => import("@effect/platform-node/NodeSocketServer").then((m) => m.layerWebSocket(options))

///|
extern "js" fn ffi_stdio_layer() -> @ffi.Js =
  #| () => import("@effect/platform-node/NodeStdio").then((m) => m.layer)

///|
extern "js" fn ffi_stream_from_readable_run(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/platform-node/NodeStream").then((m) => m.fromReadable(options))

///|
extern "js" fn ffi_stream_from_readable_channel_run(
  options : @ffi.Js,
) -> @ffi.Js =
  #| (options) => import("@effect/platform-node/NodeStream").then((m) => m.fromReadableChannel(options))

///|
extern "js" fn ffi_stream_from_duplex_run(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/platform-node/NodeStream").then((m) => m.fromDuplex(options))

///|
extern "js" fn ffi_stream_pipe_through_duplex_run(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (arg_self, options) => import("@effect/platform-node/NodeStream").then((m) => m.pipeThroughDuplex(arg_self, options))

///|
extern "js" fn ffi_stream_pipe_through_simple_run(
  self_ : @ffi.Js,
  duplex : @ffi.Js,
) -> @ffi.Js =
  #| (arg_self, duplex) => import("@effect/platform-node/NodeStream").then((m) => m.pipeThroughSimple(arg_self, duplex))

///|
extern "js" fn ffi_stream_to_readable_run(stream : @ffi.Js) -> @ffi.Js =
  #| (stream) => import("@effect/platform-node/NodeStream").then((m) => m.toReadable(stream))

///|
extern "js" fn ffi_stream_to_readable_never_run(stream : @ffi.Js) -> @ffi.Js =
  #| (stream) => import("@effect/platform-node/NodeStream").then((m) => m.toReadableNever(stream))

///|
extern "js" fn ffi_stream_to_string_run(
  readable : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (readable, options) => import("@effect/platform-node/NodeStream").then((m) => m.toString(readable, options))

///|
extern "js" fn ffi_stream_to_array_buffer_run(
  readable : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (readable, options) => import("@effect/platform-node/NodeStream").then((m) => m.toArrayBuffer(readable, options))

///|
extern "js" fn ffi_stream_to_uint8_array_run(
  readable : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (readable, options) => import("@effect/platform-node/NodeStream").then((m) => m.toUint8Array(readable, options))

///|
extern "js" fn ffi_terminal_make_run(should_quit : @ffi.Js) -> @ffi.Js =
  #| (shouldQuit) => import("@effect/platform-node/NodeTerminal").then((m) => m.make(shouldQuit))

///|
extern "js" fn ffi_terminal_layer() -> @ffi.Js =
  #| () => import("@effect/platform-node/NodeTerminal").then((m) => m.layer)

///|
extern "js" fn ffi_ws_layer_web_socket_constructor() -> @ffi.Js =
  #| () => import("@effect/platform-node/NodeWS").then((m) => m.layerWebSocketConstructor)

///|
extern "js" fn ffi_ws_create_web_socket_stream_run(
  websocket : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (websocket, options) => import("@effect/platform-node/NodeWS").then((m) => m.createWebSocketStream(websocket, options))

///|
extern "js" fn ffi_worker_layer_platform() -> @ffi.Js =
  #| () => import("@effect/platform-node/NodeWorker").then((m) => m.layerPlatform)

///|
extern "js" fn ffi_worker_layer_load(spawn : @ffi.Js) -> @ffi.Js =
  #| (spawn) => import("@effect/platform-node/NodeWorker").then((m) => m.layer(spawn))

///|
extern "js" fn ffi_worker_runner_layer() -> @ffi.Js =
  #| () => import("@effect/platform-node/NodeWorkerRunner").then((m) => m.layer)

///|
extern "js" fn ffi_undici_fetch_run(
  input : @ffi.Js,
  init_ : @ffi.Js,
) -> @ffi.Js =
  #| (input, arg_init) => import("@effect/platform-node/Undici").then((m) => m.fetch(input, arg_init))

///|
extern "js" fn ffi_opts_undici_attributes(
  path : @ffi.Js,
  domain : @ffi.Js,
) -> @ffi.Js =
  #| (path, domain) => {
  #|   const _o = {};
  #|   if (path !== undefined) _o["path"] = path;
  #|   if (domain !== undefined) _o["domain"] = domain;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_undici_delete_cookie_run(
  headers : @ffi.Js,
  name : @ffi.Js,
  attributes : @ffi.Js,
) -> @ffi.Js =
  #| (headers, name, attributes) => import("@effect/platform-node/Undici").then((m) => m.deleteCookie(headers, name, attributes))

///|
extern "js" fn ffi_undici_get_cookies_run(headers : @ffi.Js) -> @ffi.Js =
  #| (headers) => import("@effect/platform-node/Undici").then((m) => m.getCookies(headers))

///|
extern "js" fn ffi_undici_get_set_cookies_run(headers : @ffi.Js) -> @ffi.Js =
  #| (headers) => import("@effect/platform-node/Undici").then((m) => m.getSetCookies(headers))

///|
extern "js" fn ffi_undici_set_cookie_run(
  headers : @ffi.Js,
  cookie : @ffi.Js,
) -> @ffi.Js =
  #| (headers, cookie) => import("@effect/platform-node/Undici").then((m) => m.setCookie(headers, cookie))

///|
extern "js" fn ffi_undici_parse_cookie_run(cookie : @ffi.Js) -> @ffi.Js =
  #| (cookie) => import("@effect/platform-node/Undici").then((m) => m.parseCookie(cookie))

///|
extern "js" fn ffi_undici_ping_run(ws : @ffi.Js, body : @ffi.Js) -> @ffi.Js =
  #| (ws, body) => import("@effect/platform-node/Undici").then((m) => m.ping(ws, body))

///|
extern "js" fn ffi_undici_parse_mime_type_run(input : @ffi.Js) -> @ffi.Js =
  #| (input) => import("@effect/platform-node/Undici").then((m) => m.parseMIMEType(input))

///|
extern "js" fn ffi_undici_serialize_a_mime_type_run(
  mime_type : @ffi.Js,
) -> @ffi.Js =
  #| (mimeType) => import("@effect/platform-node/Undici").then((m) => m.serializeAMimeType(mimeType))

///|
extern "js" fn ffi_opts_undici_options(
  port : @ffi.Js,
  timeout : @ffi.Js,
  allow_h2 : @ffi.Js,
  prefer_h2 : @ffi.Js,
) -> @ffi.Js =
  #| (port, timeout, allowH2, preferH2) => {
  #|   const _o = {};
  #|   if (port !== undefined) _o["port"] = port;
  #|   if (timeout !== undefined) _o["timeout"] = timeout;
  #|   if (allowH2 !== undefined) _o["allowH2"] = allowH2;
  #|   if (preferH2 !== undefined) _o["preferH2"] = preferH2;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_undici_build_connector_run(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/platform-node/Undici").then((m) => m.buildConnector(options))

///|
extern "js" fn ffi_undici_request_run(
  url : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (url, options) => import("@effect/platform-node/Undici").then((m) => m.request(url, options))

///|
extern "js" fn ffi_undici_stream_run(
  url : @ffi.Js,
  options : @ffi.Js,
  factory : @ffi.Js,
) -> @ffi.Js =
  #| (url, options, factory) => import("@effect/platform-node/Undici").then((m) => m.stream(url, options, factory))

///|
extern "js" fn ffi_undici_pipeline_run(
  url : @ffi.Js,
  options : @ffi.Js,
  handler : @ffi.Js,
) -> @ffi.Js =
  #| (url, options, handler) => import("@effect/platform-node/Undici").then((m) => m.pipeline(url, options, handler))

///|
extern "js" fn ffi_undici_connect_run(
  url : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (url, options) => import("@effect/platform-node/Undici").then((m) => m.connect(url, options))

///|
extern "js" fn ffi_undici_upgrade_run(
  url : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (url, options) => import("@effect/platform-node/Undici").then((m) => m.upgrade(url, options))

///|
extern "js" fn ffi_undici_set_global_dispatcher_run(
  dispatcher : @ffi.Js,
) -> @ffi.Js =
  #| (dispatcher) => import("@effect/platform-node/Undici").then((m) => m.setGlobalDispatcher(dispatcher))

///|
extern "js" fn ffi_undici_get_global_dispatcher_run() -> @ffi.Js =
  #| () => import("@effect/platform-node/Undici").then((m) => m.getGlobalDispatcher())

///|
extern "js" fn ffi_undici_set_global_origin_run(origin : @ffi.Js) -> @ffi.Js =
  #| (origin) => import("@effect/platform-node/Undici").then((m) => m.setGlobalOrigin(origin))

///|
extern "js" fn ffi_undici_get_global_origin_run() -> @ffi.Js =
  #| () => import("@effect/platform-node/Undici").then((m) => m.getGlobalOrigin())

///|
extern "js" fn ffi_undici_install_run() -> @ffi.Js =
  #| () => import("@effect/platform-node/Undici").then((m) => m.install())
