// Generated FFI declarations by scripts/gen-effect.mjs for PlatformNode. Do not edit.

///|
extern "js" fn ffi_address_resolver_layer() -> @ffi.Js =
  #| () => import("@effect/platform-node/NodeAddressResolver").then((m) => m.layer)

///|
extern "js" fn ffi_child_process_spawner_layer() -> @ffi.Js =
  #| () => import("@effect/platform-node/NodeChildProcessSpawner").then((m) => m.layer)

///|
#module("@effect/platform-node/NodeChildProcessSpawner")
extern "js" fn ffi_child_process_spawner_flatten_command(
  command : @ffi.Js,
) -> FlattenedPipeline = "flattenCommand"

///|
#module("@effect/platform-node/NodeClusterHttp")
extern "js" fn ffi_cluster_http_layer(options : @ffi.Js) -> @ffi.Js = "layer"

///|
fn _gen_try_decode_union_26e8bd39(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "ConfigError" => {
      let _e : Error = @Config.ConfigError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_cluster_http_layer_http_server() -> @ffi.Js =
  #| () => import("@effect/platform-node/NodeClusterHttp").then((m) => m.layerHttpServer)

///|
extern "js" fn ffi_cluster_http_layer_k8s_http_client() -> @ffi.Js =
  #| () => import("@effect/platform-node/NodeClusterHttp").then((m) => m.layerK8sHttpClient)

///|
extern "js" fn ffi_opts_node_cluster_socket_options(
  serialization : @ffi.Js,
  runner_health : @ffi.Js,
) -> @ffi.Js =
  #| (serialization, runnerHealth) => {
  #|   const _o = {};
  #|   if (serialization !== undefined) _o["serialization"] = serialization;
  #|   if (runnerHealth !== undefined) _o["runnerHealth"] = runnerHealth;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("@effect/platform-node/NodeClusterSocket")
extern "js" fn ffi_cluster_socket_layer(options : @ffi.Js) -> @ffi.Js = "layer"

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
extern "js" fn ffi_opts_node_datagram_socket_options(
  family : @ffi.Js,
  reuse_address : @ffi.Js,
  reuse_port : @ffi.Js,
  ipv6_only : @ffi.Js,
  kernel_receive_buffer_size : @ffi.Js,
  kernel_send_buffer_size : @ffi.Js,
  broadcast : @ffi.Js,
  ttl : @ffi.Js,
  on_error : @ffi.Js,
) -> @ffi.Js =
  #| (family, reuseAddress, reusePort, ipv6Only, kernelReceiveBufferSize, kernelSendBufferSize, broadcast, ttl, onError) => {
  #|   const _o = {};
  #|   if (family !== undefined) _o["family"] = family;
  #|   if (reuseAddress !== undefined) _o["reuseAddress"] = reuseAddress;
  #|   if (reusePort !== undefined) _o["reusePort"] = reusePort;
  #|   if (ipv6Only !== undefined) _o["ipv6Only"] = ipv6Only;
  #|   if (kernelReceiveBufferSize !== undefined) _o["kernelReceiveBufferSize"] = kernelReceiveBufferSize;
  #|   if (kernelSendBufferSize !== undefined) _o["kernelSendBufferSize"] = kernelSendBufferSize;
  #|   if (broadcast !== undefined) _o["broadcast"] = broadcast;
  #|   if (ttl !== undefined) _o["ttl"] = ttl;
  #|   if (onError !== undefined) _o["onError"] = onError;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("@effect/platform-node/NodeDatagramSocket")
extern "js" fn ffi_datagram_socket_make(options : @ffi.Js) -> @ffi.Js = "make"

///|
extern "js" fn ffi_opts_node_datagram_socket_options_2(
  on_error : @ffi.Js,
) -> @ffi.Js =
  #| (onError) => {
  #|   const _o = {};
  #|   if (onError !== undefined) _o["onError"] = onError;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("@effect/platform-node/NodeDatagramSocket")
extern "js" fn ffi_datagram_socket_from_socket(
  acquire : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "fromSocket"

///|
#module("@effect/platform-node/NodeDatagramSocket")
extern "js" fn ffi_datagram_socket_layer(options : @ffi.Js) -> @ffi.Js = "layer"

///|
extern "js" fn ffi_dns_layer() -> @ffi.Js =
  #| () => import("@effect/platform-node/NodeDns").then((m) => m.layer)

///|
#module("@effect/platform-node/NodeDns")
extern "js" fn ffi_dns_layer_config(options : @ffi.Js) -> @ffi.Js = "layerConfig"

///|
fn _gen_try_decode_union_6809d717(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "ConfigError" => {
      let _e : Error = @Config.ConfigError::from_raw(_raw)
      Some(_e)
    }
    "NetAddressError" => {
      let _e : Error = @Net.NetAddressError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_opts_node_dns_options(
  name_servers : @ffi.Js,
  timeout : @ffi.Js,
  tries : @ffi.Js,
) -> @ffi.Js =
  #| (nameServers, timeout, tries) => {
  #|   const _o = {};
  #|   if (nameServers !== undefined) _o["nameServers"] = nameServers;
  #|   if (timeout !== undefined) _o["timeout"] = timeout;
  #|   if (tries !== undefined) _o["tries"] = tries;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("@effect/platform-node/NodeDns")
extern "js" fn ffi_dns_make(options : @ffi.Js) -> @ffi.Js = "make"

///|
extern "js" fn ffi_file_system_layer() -> @ffi.Js =
  #| () => import("@effect/platform-node/NodeFileSystem").then((m) => m.layer)

///|
#module("@effect/platform-node/NodeHttpClient")
extern "js" fn ffi_http_client_make_dispatcher_options(
  options : @ffi.Js,
) -> @ffi.Js = "makeDispatcherOptions"

///|
#module("@effect/platform-node/NodeHttpClient")
extern "js" fn ffi_http_client_layer_dispatcher_options(
  options : @ffi.Js,
) -> @ffi.Js = "layerDispatcherOptions"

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
#module("@effect/platform-node/NodeHttpClient")
extern "js" fn ffi_http_client_layer_undici_options(
  options : @ffi.Js,
) -> @ffi.Js = "layerUndiciOptions"

///|
#module("@effect/platform-node/NodeHttpClient")
extern "js" fn ffi_http_client_make_agent(options : @ffi.Js) -> @ffi.Js = "makeAgent"

///|
#module("@effect/platform-node/NodeHttpClient")
extern "js" fn ffi_http_client_layer_agent_options(
  options : @ffi.Js,
) -> @ffi.Js = "layerAgentOptions"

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
#module("@effect/platform-node/NodeHttpClient")
extern "js" fn ffi_http_client_layer_node_http_options(
  options : @ffi.Js,
) -> @ffi.Js = "layerNodeHttpOptions"

///|
extern "js" fn ffi_http_client_layer_fetch() -> @ffi.Js =
  #| () => import("@effect/platform-node/NodeHttpClient").then((m) => m.layerFetch)

///|
extern "js" fn ffi_http_platform_layer() -> @ffi.Js =
  #| () => import("@effect/platform-node/NodeHttpPlatform").then((m) => m.layer)

///|
#module("@effect/platform-node/NodeHttpServer")
extern "js" fn ffi_http_server_make(
  evaluate : () -> @ffi.Js,
  options : NodeHttpServerOptions,
) -> @ffi.Js = "make"

///|
#module("@effect/platform-node/NodeHttpServer")
extern "js" fn ffi_http_server_make_handler(
  http_effect : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "makeHandler"

///|
#module("@effect/platform-node/NodeHttpServer")
extern "js" fn ffi_http_server_make_upgrade_handler(
  lazy_wss : @ffi.Js,
  http_effect : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "makeUpgradeHandler"

///|
#module("@effect/platform-node/NodeHttpServer")
extern "js" fn ffi_http_server_layer_server(
  evaluate : () -> @ffi.Js,
  options : NodeHttpServerOptions,
) -> @ffi.Js = "layerServer"

///|
extern "js" fn ffi_http_server_layer_http_services() -> @ffi.Js =
  #| () => import("@effect/platform-node/NodeHttpServer").then((m) => m.layerHttpServices)

///|
#module("@effect/platform-node/NodeHttpServer")
extern "js" fn ffi_http_server_layer(
  evaluate : () -> @ffi.Js,
  options : NodeHttpServerOptions,
) -> @ffi.Js = "layer"

///|
#module("@effect/platform-node/NodeHttpServer")
extern "js" fn ffi_http_server_layer_config(
  evaluate : () -> @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "layerConfig"

///|
extern "js" fn ffi_http_server_layer_test() -> @ffi.Js =
  #| () => import("@effect/platform-node/NodeHttpServer").then((m) => m.layerTest)

///|
#module("@effect/platform-node/NodeHttpServerRequest")
extern "js" fn ffi_http_server_request_to_incoming_message(
  self_ : @ffi.Js,
) -> NodeHttpServerRequestToIncomingMessageOut = "toIncomingMessage"

///|
#module("@effect/platform-node/NodeHttpServerRequest")
extern "js" fn ffi_http_server_request_to_server_response(
  self_ : @ffi.Js,
) -> Http2ServerResponse = "toServerResponse"

///|
#module("@effect/platform-node/NodeMultipart")
extern "js" fn ffi_multipart_stream(
  source : Readable,
  headers : IncomingHttpHeaders,
) -> @ffi.Js = "stream"

///|
fn _gen_decode_upstream_err(e : @ffi.Js) -> @ffi.Js {
  if @ffi.ffi_is_mbt_error(e) {
    e
  } else {
    @ffi.js(@Effect.upstream_error_from_js(e))
  }
}

///|
#module("@effect/platform-node/NodeMultipart")
extern "js" fn ffi_multipart_persisted(
  source : Readable,
  headers : IncomingHttpHeaders,
) -> @ffi.Js = "persisted"

///|
#module("@effect/platform-node/NodeMultipart")
extern "js" fn ffi_multipart_file_to_readable(file : File) -> Readable = "fileToReadable"

///|
#module("@effect/platform-node/NodeMultipartParser")
extern "js" fn ffi_multipart_parser_make(
  config : NodeConfig,
) -> MultipartStream = "make"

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
  f : NodeRedisF,
) -> @ffi.Js =
  #| (self_, f) => self_.use(f)

///|
extern "js" fn ffi_opts_node_redis_options(
  url : @ffi.Js,
  username : @ffi.Js,
  password : @ffi.Js,
  name : @ffi.Js,
  database : @ffi.Js,
  commands_queue_max_length : @ffi.Js,
  disable_offline_queue : @ffi.Js,
  readonly_ : @ffi.Js,
  ping_interval : @ffi.Js,
  disable_client_info : @ffi.Js,
  client_info_tag : @ffi.Js,
  emit_invalidate : @ffi.Js,
  maint_notifications : @ffi.Js,
  maint_endpoint_type : @ffi.Js,
  maint_relaxed_command_timeout : @ffi.Js,
  maint_relaxed_socket_timeout : @ffi.Js,
  max_connections : @ffi.Js,
  min_connections : @ffi.Js,
  idle_timeout : @ffi.Js,
  acquire_timeout : @ffi.Js,
) -> @ffi.Js =
  #| (url, username, password, name, database, commandsQueueMaxLength, disableOfflineQueue, opt_readonly, pingInterval, disableClientInfo, clientInfoTag, emitInvalidate, maintNotifications, maintEndpointType, maintRelaxedCommandTimeout, maintRelaxedSocketTimeout, maxConnections, minConnections, idleTimeout, acquireTimeout) => {
  #|   const _o = {};
  #|   if (url !== undefined) _o["url"] = url;
  #|   if (username !== undefined) _o["username"] = username;
  #|   if (password !== undefined) _o["password"] = password;
  #|   if (name !== undefined) _o["name"] = name;
  #|   if (database !== undefined) _o["database"] = database;
  #|   if (commandsQueueMaxLength !== undefined) _o["commandsQueueMaxLength"] = commandsQueueMaxLength;
  #|   if (disableOfflineQueue !== undefined) _o["disableOfflineQueue"] = disableOfflineQueue;
  #|   if (opt_readonly !== undefined) _o["readonly"] = opt_readonly;
  #|   if (pingInterval !== undefined) _o["pingInterval"] = pingInterval;
  #|   if (disableClientInfo !== undefined) _o["disableClientInfo"] = disableClientInfo;
  #|   if (clientInfoTag !== undefined) _o["clientInfoTag"] = clientInfoTag;
  #|   if (emitInvalidate !== undefined) _o["emitInvalidate"] = emitInvalidate;
  #|   if (maintNotifications !== undefined) _o["maintNotifications"] = maintNotifications;
  #|   if (maintEndpointType !== undefined) _o["maintEndpointType"] = maintEndpointType;
  #|   if (maintRelaxedCommandTimeout !== undefined) _o["maintRelaxedCommandTimeout"] = maintRelaxedCommandTimeout;
  #|   if (maintRelaxedSocketTimeout !== undefined) _o["maintRelaxedSocketTimeout"] = maintRelaxedSocketTimeout;
  #|   if (maxConnections !== undefined) _o["maxConnections"] = maxConnections;
  #|   if (minConnections !== undefined) _o["minConnections"] = minConnections;
  #|   if (idleTimeout !== undefined) _o["idleTimeout"] = idleTimeout;
  #|   if (acquireTimeout !== undefined) _o["acquireTimeout"] = acquireTimeout;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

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
#module("@effect/platform-node/NodeRuntime")
extern "js" fn ffi_runtime_run_main(
  effect : @ffi.Js,
  options : @ffi.Js,
) -> Unit = "runMain"

///|
extern "js" fn ffi_services_layer() -> @ffi.Js =
  #| () => import("@effect/platform-node/NodeServices").then((m) => m.layer)

///|
#module("@effect/platform-node/NodeSink")
extern "js" fn ffi_sink_from_writable(options : @ffi.Js) -> @ffi.Js = "fromWritable"

///|
#module("@effect/platform-node/NodeSink")
extern "js" fn ffi_sink_from_writable_channel(options : @ffi.Js) -> Channel = "fromWritableChannel"

///|
extern "js" fn ffi_socket_layer_web_socket_constructor() -> @ffi.Js =
  #| () => import("@effect/platform-node/NodeSocket").then((m) => m.layerWebSocketConstructor)

///|
extern "js" fn ffi_opts_node_socket_options(
  open_timeout : @ffi.Js,
  protocols : @ffi.Js,
  high_water_mark : @ffi.Js,
) -> @ffi.Js =
  #| (openTimeout, protocols, highWaterMark) => {
  #|   const _o = {};
  #|   if (openTimeout !== undefined) _o["openTimeout"] = openTimeout;
  #|   if (protocols !== undefined) _o["protocols"] = protocols;
  #|   if (highWaterMark !== undefined) _o["highWaterMark"] = highWaterMark;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("@effect/platform-node/NodeSocket")
extern "js" fn ffi_socket_layer_web_socket(
  url : String,
  options : @ffi.Js,
) -> @ffi.Js = "layerWebSocket"

///|
extern "js" fn ffi_opts_node_socket_options_2(
  timeout : @ffi.Js,
  fd : @ffi.Js,
  allow_half_open : @ffi.Js,
  readable : @ffi.Js,
  writable : @ffi.Js,
  no_delay : @ffi.Js,
  keep_alive : @ffi.Js,
  keep_alive_initial_delay : @ffi.Js,
  type_of_service : @ffi.Js,
  open_timeout : @ffi.Js,
  chunk_size : @ffi.Js,
) -> @ffi.Js =
  #| (timeout, fd, allowHalfOpen, readable, writable, noDelay, keepAlive, keepAliveInitialDelay, typeOfService, openTimeout, chunkSize) => {
  #|   const _o = {};
  #|   if (timeout !== undefined) _o["timeout"] = timeout;
  #|   if (fd !== undefined) _o["fd"] = fd;
  #|   if (allowHalfOpen !== undefined) _o["allowHalfOpen"] = allowHalfOpen;
  #|   if (readable !== undefined) _o["readable"] = readable;
  #|   if (writable !== undefined) _o["writable"] = writable;
  #|   if (noDelay !== undefined) _o["noDelay"] = noDelay;
  #|   if (keepAlive !== undefined) _o["keepAlive"] = keepAlive;
  #|   if (keepAliveInitialDelay !== undefined) _o["keepAliveInitialDelay"] = keepAliveInitialDelay;
  #|   if (typeOfService !== undefined) _o["typeOfService"] = typeOfService;
  #|   if (openTimeout !== undefined) _o["openTimeout"] = openTimeout;
  #|   if (chunkSize !== undefined) _o["chunkSize"] = chunkSize;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("@effect/platform-node/NodeSocket")
extern "js" fn ffi_socket_make_net(options : @ffi.Js) -> @ffi.Js = "makeNet"

///|
extern "js" fn ffi_opts_node_socket_options_3(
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
#module("@effect/platform-node/NodeSocket")
extern "js" fn ffi_socket_from_duplex(
  open_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "fromDuplex"

///|
#module("@effect/platform-node/NodeSocket")
extern "js" fn ffi_socket_make_net_channel(options : @ffi.Js) -> Channel = "makeNetChannel"

///|
#module("@effect/platform-node/NodeSocket")
extern "js" fn ffi_socket_layer_net(options : @ffi.Js) -> @ffi.Js = "layerNet"

///|
#module("@effect/platform-node/NodeSocket")
extern "js" fn ffi_socket_make_tls(options : @ffi.Js) -> @ffi.Js = "makeTls"

///|
#module("@effect/platform-node/NodeSocket")
extern "js" fn ffi_socket_make_tls_channel(options : @ffi.Js) -> Channel = "makeTlsChannel"

///|
#module("@effect/platform-node/NodeSocket")
extern "js" fn ffi_socket_layer_tls(options : @ffi.Js) -> @ffi.Js = "layerTls"

///|
#module("@effect/platform-node/NodeSocketServer")
extern "js" fn ffi_socket_server_make(
  options : NodeSocketServerOptions,
) -> @ffi.Js = "make"

///|
#module("@effect/platform-node/NodeSocketServer")
extern "js" fn ffi_socket_server_layer(
  options : NodeSocketServerOptions,
) -> @ffi.Js = "layer"

///|
#module("@effect/platform-node/NodeSocketServer")
extern "js" fn ffi_socket_server_make_tls(
  options : NodeSocketServerOptions,
) -> @ffi.Js = "makeTls"

///|
#module("@effect/platform-node/NodeSocketServer")
extern "js" fn ffi_socket_server_layer_tls(
  options : NodeSocketServerOptions,
) -> @ffi.Js = "layerTls"

///|
#module("@effect/platform-node/NodeSocketServer")
extern "js" fn ffi_socket_server_make_web_socket(
  options : ServerOptions,
) -> @ffi.Js = "makeWebSocket"

///|
#module("@effect/platform-node/NodeSocketServer")
extern "js" fn ffi_socket_server_layer_web_socket(
  options : ServerOptions,
) -> @ffi.Js = "layerWebSocket"

///|
extern "js" fn ffi_stdio_layer() -> @ffi.Js =
  #| () => import("@effect/platform-node/NodeStdio").then((m) => m.layer)

///|
#module("@effect/platform-node/NodeStream")
extern "js" fn ffi_stream_from_readable(options : @ffi.Js) -> @ffi.Js = "fromReadable"

///|
#module("@effect/platform-node/NodeStream")
extern "js" fn ffi_stream_from_readable_channel(options : @ffi.Js) -> Channel = "fromReadableChannel"

///|
#module("@effect/platform-node/NodeStream")
extern "js" fn ffi_stream_from_duplex(options : @ffi.Js) -> Channel = "fromDuplex"

///|
#module("@effect/platform-node/NodeStream")
extern "js" fn ffi_stream_pipe_through_duplex(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "pipeThroughDuplex"

///|
#module("@effect/platform-node/NodeStream")
extern "js" fn ffi_stream_pipe_through_simple(
  self_ : @ffi.Js,
  duplex : () -> @ffi.Js,
) -> @ffi.Js = "pipeThroughSimple"

///|
fn _gen_try_decode_union_none(_raw : @Effect.RawError) -> Error? {
  None
}

///|
fn _gen_try_decode_union_none_js(e : @ffi.Js) -> @ffi.Js {
  if @ffi.ffi_is_mbt_error(e) {
    e
  } else {
    @ffi.js(@Effect.raw_error_or_upstream(e.cast(), _gen_try_decode_union_none))
  }
}

///|
#module("@effect/platform-node/NodeStream")
extern "js" fn ffi_stream_to_readable(stream : @ffi.Js) -> @ffi.Js = "toReadable"

///|
#module("@effect/platform-node/NodeStream")
extern "js" fn ffi_stream_to_readable_never(stream : @ffi.Js) -> Readable = "toReadableNever"

///|
extern "js" fn ffi_opts_node_stream_options(
  destroy_on_overflow : @ffi.Js,
) -> @ffi.Js =
  #| (destroyOnOverflow) => {
  #|   const _o = {};
  #|   if (destroyOnOverflow !== undefined) _o["destroyOnOverflow"] = destroyOnOverflow;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("@effect/platform-node/NodeStream")
extern "js" fn ffi_stream_to_string(
  readable : LazyArg,
  options : @ffi.Js,
) -> @ffi.Js = "toString"

///|
#module("@effect/platform-node/NodeStream")
extern "js" fn ffi_stream_to_array_buffer(
  readable : LazyArg,
  options : @ffi.Js,
) -> @ffi.Js = "toArrayBuffer"

///|
#module("@effect/platform-node/NodeStream")
extern "js" fn ffi_stream_to_uint8_array(
  readable : LazyArg,
  options : @ffi.Js,
) -> @ffi.Js = "toUint8Array"

///|
#module("@effect/platform-node/NodeTerminal")
extern "js" fn ffi_terminal_make(should_quit : @ffi.Js) -> @ffi.Js = "make"

///|
extern "js" fn ffi_terminal_layer() -> @ffi.Js =
  #| () => import("@effect/platform-node/NodeTerminal").then((m) => m.layer)

///|
extern "js" fn ffi_ws_layer_web_socket_constructor() -> @ffi.Js =
  #| () => import("@effect/platform-node/NodeWS").then((m) => m.layerWebSocketConstructor)

///|
extern "js" fn ffi_opts_node_ws_options(
  allow_half_open : @ffi.Js,
  readable_object_mode : @ffi.Js,
  writable_object_mode : @ffi.Js,
  readable_high_water_mark : @ffi.Js,
  writable_high_water_mark : @ffi.Js,
  writable_corked : @ffi.Js,
  emit_close : @ffi.Js,
  high_water_mark : @ffi.Js,
  object_mode : @ffi.Js,
  auto_destroy : @ffi.Js,
  encoding : @ffi.Js,
  decode_strings : @ffi.Js,
  default_encoding : @ffi.Js,
) -> @ffi.Js =
  #| (allowHalfOpen, readableObjectMode, writableObjectMode, readableHighWaterMark, writableHighWaterMark, writableCorked, emitClose, highWaterMark, objectMode, autoDestroy, encoding, decodeStrings, defaultEncoding) => {
  #|   const _o = {};
  #|   if (allowHalfOpen !== undefined) _o["allowHalfOpen"] = allowHalfOpen;
  #|   if (readableObjectMode !== undefined) _o["readableObjectMode"] = readableObjectMode;
  #|   if (writableObjectMode !== undefined) _o["writableObjectMode"] = writableObjectMode;
  #|   if (readableHighWaterMark !== undefined) _o["readableHighWaterMark"] = readableHighWaterMark;
  #|   if (writableHighWaterMark !== undefined) _o["writableHighWaterMark"] = writableHighWaterMark;
  #|   if (writableCorked !== undefined) _o["writableCorked"] = writableCorked;
  #|   if (emitClose !== undefined) _o["emitClose"] = emitClose;
  #|   if (highWaterMark !== undefined) _o["highWaterMark"] = highWaterMark;
  #|   if (objectMode !== undefined) _o["objectMode"] = objectMode;
  #|   if (autoDestroy !== undefined) _o["autoDestroy"] = autoDestroy;
  #|   if (encoding !== undefined) _o["encoding"] = encoding;
  #|   if (decodeStrings !== undefined) _o["decodeStrings"] = decodeStrings;
  #|   if (defaultEncoding !== undefined) _o["defaultEncoding"] = defaultEncoding;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("@effect/platform-node/NodeWS")
extern "js" fn ffi_ws_create_web_socket_stream(
  websocket : WebSocket,
  options : @ffi.Js,
) -> Duplex = "createWebSocketStream"

///|
extern "js" fn ffi_worker_layer_platform() -> @ffi.Js =
  #| () => import("@effect/platform-node/NodeWorker").then((m) => m.layerPlatform)

///|
#module("@effect/platform-node/NodeWorker")
extern "js" fn ffi_worker_layer(spawn : NodeWorkerSpawn) -> @ffi.Js = "layer"

///|
extern "js" fn ffi_worker_runner_layer() -> @ffi.Js =
  #| () => import("@effect/platform-node/NodeWorkerRunner").then((m) => m.layer)

///|
extern "js" fn ffi_opts_undici_init_(
  cache : @ffi.Js,
  credentials : @ffi.Js,
  dispatcher : @ffi.Js,
  duplex : @ffi.Js,
  integrity : @ffi.Js,
  keepalive : @ffi.Js,
  method_ : @ffi.Js,
  mode : @ffi.Js,
  redirect : @ffi.Js,
  referrer : @ffi.Js,
  referrer_policy : @ffi.Js,
) -> @ffi.Js =
  #| (cache, credentials, dispatcher, duplex, integrity, keepalive, opt_method, mode, redirect, referrer, referrerPolicy) => {
  #|   const _o = {};
  #|   if (cache !== undefined) _o["cache"] = cache;
  #|   if (credentials !== undefined) _o["credentials"] = credentials;
  #|   if (dispatcher !== undefined) _o["dispatcher"] = dispatcher;
  #|   if (duplex !== undefined) _o["duplex"] = duplex;
  #|   if (integrity !== undefined) _o["integrity"] = integrity;
  #|   if (keepalive !== undefined) _o["keepalive"] = keepalive;
  #|   if (opt_method !== undefined) _o["method"] = opt_method;
  #|   if (mode !== undefined) _o["mode"] = mode;
  #|   if (redirect !== undefined) _o["redirect"] = redirect;
  #|   if (referrer !== undefined) _o["referrer"] = referrer;
  #|   if (referrerPolicy !== undefined) _o["referrerPolicy"] = referrerPolicy;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("@effect/platform-node/Undici")
extern "js" fn ffi_undici_fetch(
  input : String,
  init_ : @ffi.Js,
) -> UndiciFetchOut = "fetch"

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
#module("@effect/platform-node/Undici")
extern "js" fn ffi_undici_delete_cookie(
  headers : @ffi.Js,
  name : String,
  attributes : @ffi.Js,
) -> Unit = "deleteCookie"

///|
#module("@effect/platform-node/Undici")
extern "js" fn ffi_undici_get_cookies(headers : @ffi.Js) -> @ffi.Js = "getCookies"

///|
#module("@effect/platform-node/Undici")
extern "js" fn ffi_undici_get_set_cookies(headers : @ffi.Js) -> @ffi.Js = "getSetCookies"

///|
#module("@effect/platform-node/Undici")
extern "js" fn ffi_undici_set_cookie(
  headers : @ffi.Js,
  cookie : Cookie,
) -> Unit = "setCookie"

///|
#module("@effect/platform-node/Undici")
extern "js" fn ffi_undici_parse_cookie(cookie : String) -> @ffi.Js = "parseCookie"

///|
#module("@effect/platform-node/Undici")
extern "js" fn ffi_undici_ping(ws : WebSocket, body : @ffi.Js) -> Unit = "ping"

///|
#module("@effect/platform-node/Undici")
extern "js" fn ffi_undici_parse_mime_type(
  input : String,
) -> UndiciParseMIMETypeOut = "parseMIMEType"

///|
#module("@effect/platform-node/Undici")
extern "js" fn ffi_undici_serialize_a_mime_type(mime_type : String) -> String = "serializeAMimeType"

///|
extern "js" fn ffi_opts_undici_options(
  port : @ffi.Js,
  timeout : @ffi.Js,
  allow_h2 : @ffi.Js,
  prefer_h2 : @ffi.Js,
  max_cached_sessions : @ffi.Js,
  socket_path : @ffi.Js,
  keep_alive : @ffi.Js,
  keep_alive_initial_delay : @ffi.Js,
  type_of_service : @ffi.Js,
) -> @ffi.Js =
  #| (port, timeout, allowH2, preferH2, maxCachedSessions, socketPath, keepAlive, keepAliveInitialDelay, typeOfService) => {
  #|   const _o = {};
  #|   if (port !== undefined) _o["port"] = port;
  #|   if (timeout !== undefined) _o["timeout"] = timeout;
  #|   if (allowH2 !== undefined) _o["allowH2"] = allowH2;
  #|   if (preferH2 !== undefined) _o["preferH2"] = preferH2;
  #|   if (maxCachedSessions !== undefined) _o["maxCachedSessions"] = maxCachedSessions;
  #|   if (socketPath !== undefined) _o["socketPath"] = socketPath;
  #|   if (keepAlive !== undefined) _o["keepAlive"] = keepAlive;
  #|   if (keepAliveInitialDelay !== undefined) _o["keepAliveInitialDelay"] = keepAliveInitialDelay;
  #|   if (typeOfService !== undefined) _o["typeOfService"] = typeOfService;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("@effect/platform-node/Undici")
extern "js" fn ffi_undici_build_connector(options : @ffi.Js) -> Connector = "buildConnector"

///|
extern "js" fn ffi_opts_undici_options_2(
  dispatcher : @ffi.Js,
  body : @ffi.Js,
  query : @ffi.Js,
  idempotent : @ffi.Js,
  blocking : @ffi.Js,
  type_of_service : @ffi.Js,
  headers_timeout : @ffi.Js,
  body_timeout : @ffi.Js,
  reset : @ffi.Js,
  expect_continue : @ffi.Js,
  response_headers : @ffi.Js,
  high_water_mark : @ffi.Js,
) -> @ffi.Js =
  #| (dispatcher, body, query, idempotent, blocking, typeOfService, headersTimeout, bodyTimeout, reset, expectContinue, responseHeaders, highWaterMark) => {
  #|   const _o = {};
  #|   if (dispatcher !== undefined) _o["dispatcher"] = dispatcher;
  #|   if (body !== undefined) _o["body"] = body;
  #|   if (query !== undefined) _o["query"] = query;
  #|   if (idempotent !== undefined) _o["idempotent"] = idempotent;
  #|   if (blocking !== undefined) _o["blocking"] = blocking;
  #|   if (typeOfService !== undefined) _o["typeOfService"] = typeOfService;
  #|   if (headersTimeout !== undefined) _o["headersTimeout"] = headersTimeout;
  #|   if (bodyTimeout !== undefined) _o["bodyTimeout"] = bodyTimeout;
  #|   if (reset !== undefined) _o["reset"] = reset;
  #|   if (expectContinue !== undefined) _o["expectContinue"] = expectContinue;
  #|   if (responseHeaders !== undefined) _o["responseHeaders"] = responseHeaders;
  #|   if (highWaterMark !== undefined) _o["highWaterMark"] = highWaterMark;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("@effect/platform-node/Undici")
extern "js" fn ffi_undici_request(
  url : String,
  options : @ffi.Js,
) -> UndiciRequestOut = "request"

///|
#module("@effect/platform-node/Undici")
extern "js" fn ffi_undici_stream(
  url : String,
  options : @ffi.Js,
  factory : StreamFactory,
) -> UndiciStreamOut = "stream"

///|
#module("@effect/platform-node/Undici")
extern "js" fn ffi_undici_pipeline(
  url : String,
  options : @ffi.Js,
  handler : PipelineHandler,
) -> Duplex = "pipeline"

///|
extern "js" fn ffi_opts_undici_options_3(
  dispatcher : @ffi.Js,
  response_headers : @ffi.Js,
) -> @ffi.Js =
  #| (dispatcher, responseHeaders) => {
  #|   const _o = {};
  #|   if (dispatcher !== undefined) _o["dispatcher"] = dispatcher;
  #|   if (responseHeaders !== undefined) _o["responseHeaders"] = responseHeaders;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("@effect/platform-node/Undici")
extern "js" fn ffi_undici_connect(
  url : String,
  options : @ffi.Js,
) -> UndiciConnectOut = "connect"

///|
extern "js" fn ffi_opts_undici_options_4(
  dispatcher : @ffi.Js,
  method_ : @ffi.Js,
  protocol : @ffi.Js,
  response_headers : @ffi.Js,
) -> @ffi.Js =
  #| (dispatcher, opt_method, protocol, responseHeaders) => {
  #|   const _o = {};
  #|   if (dispatcher !== undefined) _o["dispatcher"] = dispatcher;
  #|   if (opt_method !== undefined) _o["method"] = opt_method;
  #|   if (protocol !== undefined) _o["protocol"] = protocol;
  #|   if (responseHeaders !== undefined) _o["responseHeaders"] = responseHeaders;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("@effect/platform-node/Undici")
extern "js" fn ffi_undici_upgrade(
  url : String,
  options : @ffi.Js,
) -> UndiciUpgradeOut = "upgrade"

///|
#module("@effect/platform-node/Undici")
extern "js" fn ffi_undici_set_global_dispatcher(
  dispatcher : DispatcherImplementation,
) -> Unit = "setGlobalDispatcher"

///|
#module("@effect/platform-node/Undici")
extern "js" fn ffi_undici_get_global_dispatcher() -> Dispatcher = "getGlobalDispatcher"

///|
#module("@effect/platform-node/Undici")
extern "js" fn ffi_undici_set_global_origin(origin : @ffi.Js) -> Unit = "setGlobalOrigin"

///|
#module("@effect/platform-node/Undici")
extern "js" fn ffi_undici_get_global_origin() -> @ffi.Js = "getGlobalOrigin"

///|
#module("@effect/platform-node/Undici")
extern "js" fn ffi_undici_install() -> Unit = "install"

///|
extern "js" fn ffi_get_cookie_name(self_ : Cookie) -> String =
  #| (self_) => self_.name

///|
extern "js" fn ffi_get_cookie_value(self_ : Cookie) -> String =
  #| (self_) => self_.value

///|
extern "js" fn ffi_get_cookie_max_age(self_ : Cookie) -> @ffi.Js =
  #| (self_) => self_.maxAge

///|
extern "js" fn ffi_get_cookie_domain(self_ : Cookie) -> @ffi.Js =
  #| (self_) => self_.domain

///|
extern "js" fn ffi_get_cookie_path(self_ : Cookie) -> @ffi.Js =
  #| (self_) => self_.path

///|
extern "js" fn ffi_get_cookie_secure(self_ : Cookie) -> @ffi.Js =
  #| (self_) => self_.secure

///|
extern "js" fn ffi_get_cookie_http_only(self_ : Cookie) -> @ffi.Js =
  #| (self_) => self_.httpOnly

///|
extern "js" fn ffi_get_cookie_same_site(self_ : Cookie) -> @ffi.Js =
  #| (self_) => self_.sameSite

///|
extern "js" fn ffi_get_cookie_unparsed(self_ : Cookie) -> @ffi.Js =
  #| (self_) => self_.unparsed
