// Generated FFI declarations by scripts/gen-effect.mjs for PlatformBun. Do not edit.

///|
extern "js" fn ffi_address_resolver_layer() -> @ffi.Js =
  #| () => import("@effect/platform-bun/BunAddressResolver").then((m) => m.layer)

///|
extern "js" fn ffi_child_process_spawner_layer() -> @ffi.Js =
  #| () => import("@effect/platform-bun/BunChildProcessSpawner").then((m) => m.layer)

///|
extern "js" fn ffi_child_process_spawner_flatten_command_run(
  command : @ffi.Js,
) -> @ffi.Js =
  #| (command) => import("@effect/platform-bun/BunChildProcessSpawner").then((m) => m.flattenCommand(command))

///|
extern "js" fn ffi_cluster_http_layer_http_server() -> @ffi.Js =
  #| () => import("@effect/platform-bun/BunClusterHttp").then((m) => m.layerHttpServer)

///|
extern "js" fn ffi_cluster_http_layer_load(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/platform-bun/BunClusterHttp").then((m) => m.layer(options))

///|
extern "js" fn ffi_cluster_http_layer_k8s_http_client() -> @ffi.Js =
  #| () => import("@effect/platform-bun/BunClusterHttp").then((m) => m.layerK8sHttpClient)

///|
extern "js" fn ffi_cluster_socket_layer_load(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/platform-bun/BunClusterSocket").then((m) => m.layer(options))

///|
extern "js" fn ffi_cluster_socket_layer_k8s_http_client() -> @ffi.Js =
  #| () => import("@effect/platform-bun/BunClusterSocket").then((m) => m.layerK8sHttpClient)

///|
extern "js" fn ffi_cluster_socket_layer_client_protocol() -> @ffi.Js =
  #| () => import("@effect/platform-bun/BunClusterSocket").then((m) => m.layerClientProtocol)

///|
extern "js" fn ffi_cluster_socket_layer_socket_server() -> @ffi.Js =
  #| () => import("@effect/platform-bun/BunClusterSocket").then((m) => m.layerSocketServer)

///|
extern "js" fn ffi_crypto_layer_secure_random() -> @ffi.Js =
  #| () => import("@effect/platform-bun/BunCrypto").then((m) => m.layerSecureRandom)

///|
extern "js" fn ffi_crypto_layer_digest() -> @ffi.Js =
  #| () => import("@effect/platform-bun/BunCrypto").then((m) => m.layerDigest)

///|
extern "js" fn ffi_crypto_layer_mac() -> @ffi.Js =
  #| () => import("@effect/platform-bun/BunCrypto").then((m) => m.layerMac)

///|
extern "js" fn ffi_crypto_layer_kdf() -> @ffi.Js =
  #| () => import("@effect/platform-bun/BunCrypto").then((m) => m.layerKdf)

///|
extern "js" fn ffi_crypto_layer_aead() -> @ffi.Js =
  #| () => import("@effect/platform-bun/BunCrypto").then((m) => m.layerAead)

///|
extern "js" fn ffi_crypto_layer_cipher() -> @ffi.Js =
  #| () => import("@effect/platform-bun/BunCrypto").then((m) => m.layerCipher)

///|
extern "js" fn ffi_crypto_layer_signature() -> @ffi.Js =
  #| () => import("@effect/platform-bun/BunCrypto").then((m) => m.layerSignature)

///|
extern "js" fn ffi_crypto_layer_key_agreement() -> @ffi.Js =
  #| () => import("@effect/platform-bun/BunCrypto").then((m) => m.layerKeyAgreement)

///|
extern "js" fn ffi_crypto_layer_key_wrap() -> @ffi.Js =
  #| () => import("@effect/platform-bun/BunCrypto").then((m) => m.layerKeyWrap)

///|
extern "js" fn ffi_crypto_layer() -> @ffi.Js =
  #| () => import("@effect/platform-bun/BunCrypto").then((m) => m.layer)

///|
extern "js" fn ffi_datagram_socket_make_run(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/platform-bun/BunDatagramSocket").then((m) => m.make(options))

///|
extern "js" fn ffi_datagram_socket_from_udp_socket_run(
  acquire : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (acquire, options) => import("@effect/platform-bun/BunDatagramSocket").then((m) => m.fromUdpSocket(acquire, options))

///|
extern "js" fn ffi_datagram_socket_layer_load(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/platform-bun/BunDatagramSocket").then((m) => m.layer(options))

///|
extern "js" fn ffi_dns_make_run(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/platform-bun/BunDns").then((m) => m.make(options))

///|
extern "js" fn ffi_dns_layer() -> @ffi.Js =
  #| () => import("@effect/platform-bun/BunDns").then((m) => m.layer)

///|
extern "js" fn ffi_dns_layer_config_load(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/platform-bun/BunDns").then((m) => m.layerConfig(options))

///|
extern "js" fn ffi_file_system_layer() -> @ffi.Js =
  #| () => import("@effect/platform-bun/BunFileSystem").then((m) => m.layer)

///|
extern "js" fn ffi_http_client_layer_options_load(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/platform-bun/BunHttpClient").then((m) => m.layerOptions(options))

///|
extern "js" fn ffi_svc_stream_body_fallback_to_string(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.toString()

///|
extern "js" fn ffi_svc_stream_body_fallback_char_at(
  self_ : @ffi.Js,
  pos : @ffi.Js,
) -> @ffi.Js =
  #| (self_, pos) => self_.charAt(pos)

///|
extern "js" fn ffi_svc_stream_body_fallback_char_code_at(
  self_ : @ffi.Js,
  index : @ffi.Js,
) -> @ffi.Js =
  #| (self_, index) => self_.charCodeAt(index)

///|
extern "js" fn ffi_svc_stream_body_fallback_index_of(
  self_ : @ffi.Js,
  search_string : @ffi.Js,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.indexOf(searchString, position)

///|
extern "js" fn ffi_svc_stream_body_fallback_last_index_of(
  self_ : @ffi.Js,
  search_string : @ffi.Js,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.lastIndexOf(searchString, position)

///|
extern "js" fn ffi_svc_stream_body_fallback_locale_compare(
  self_ : @ffi.Js,
  that : @ffi.Js,
) -> @ffi.Js =
  #| (self_, that) => self_.localeCompare(that)

///|
extern "js" fn ffi_svc_stream_body_fallback_match_(
  self_ : @ffi.Js,
  regexp : @ffi.Js,
) -> @ffi.Js =
  #| (self_, regexp) => self_.match(regexp)

///|
extern "js" fn ffi_svc_stream_body_fallback_replace(
  self_ : @ffi.Js,
  search_value : @ffi.Js,
  replace_value : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchValue, replaceValue) => self_.replace(searchValue, replaceValue)

///|
extern "js" fn ffi_svc_stream_body_fallback_search(
  self_ : @ffi.Js,
  regexp : @ffi.Js,
) -> @ffi.Js =
  #| (self_, regexp) => self_.search(regexp)

///|
extern "js" fn ffi_svc_stream_body_fallback_slice(
  self_ : @ffi.Js,
  start : @ffi.Js,
  end : @ffi.Js,
) -> @ffi.Js =
  #| (self_, start, end) => self_.slice(start, end)

///|
extern "js" fn ffi_svc_stream_body_fallback_split(
  self_ : @ffi.Js,
  separator : @ffi.Js,
  limit : @ffi.Js,
) -> @ffi.Js =
  #| (self_, separator, limit) => self_.split(separator, limit)

///|
extern "js" fn ffi_svc_stream_body_fallback_substring(
  self_ : @ffi.Js,
  start : @ffi.Js,
  end : @ffi.Js,
) -> @ffi.Js =
  #| (self_, start, end) => self_.substring(start, end)

///|
extern "js" fn ffi_svc_stream_body_fallback_to_lower_case(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.toLowerCase()

///|
extern "js" fn ffi_svc_stream_body_fallback_to_locale_lower_case(
  self_ : @ffi.Js,
  locales : @ffi.Js,
) -> @ffi.Js =
  #| (self_, locales) => self_.toLocaleLowerCase(locales)

///|
extern "js" fn ffi_svc_stream_body_fallback_to_upper_case(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.toUpperCase()

///|
extern "js" fn ffi_svc_stream_body_fallback_to_locale_upper_case(
  self_ : @ffi.Js,
  locales : @ffi.Js,
) -> @ffi.Js =
  #| (self_, locales) => self_.toLocaleUpperCase(locales)

///|
extern "js" fn ffi_svc_stream_body_fallback_trim(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.trim()

///|
extern "js" fn ffi_svc_stream_body_fallback_substr(
  self_ : @ffi.Js,
  from : @ffi.Js,
  length : @ffi.Js,
) -> @ffi.Js =
  #| (self_, from, length) => self_.substr(from, length)

///|
extern "js" fn ffi_svc_stream_body_fallback_value_of(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.valueOf()

///|
extern "js" fn ffi_svc_stream_body_fallback_code_point_at(
  self_ : @ffi.Js,
  pos : @ffi.Js,
) -> @ffi.Js =
  #| (self_, pos) => self_.codePointAt(pos)

///|
extern "js" fn ffi_svc_stream_body_fallback_includes(
  self_ : @ffi.Js,
  search_string : @ffi.Js,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.includes(searchString, position)

///|
extern "js" fn ffi_svc_stream_body_fallback_ends_with(
  self_ : @ffi.Js,
  search_string : @ffi.Js,
  end_position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, endPosition) => self_.endsWith(searchString, endPosition)

///|
extern "js" fn ffi_svc_stream_body_fallback_normalize(
  self_ : @ffi.Js,
  form : @ffi.Js,
) -> @ffi.Js =
  #| (self_, form) => self_.normalize(form)

///|
extern "js" fn ffi_svc_stream_body_fallback_repeat(
  self_ : @ffi.Js,
  count : @ffi.Js,
) -> @ffi.Js =
  #| (self_, count) => self_.repeat(count)

///|
extern "js" fn ffi_svc_stream_body_fallback_starts_with(
  self_ : @ffi.Js,
  search_string : @ffi.Js,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.startsWith(searchString, position)

///|
extern "js" fn ffi_svc_stream_body_fallback_anchor(
  self_ : @ffi.Js,
  name : @ffi.Js,
) -> @ffi.Js =
  #| (self_, name) => self_.anchor(name)

///|
extern "js" fn ffi_svc_stream_body_fallback_big(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.big()

///|
extern "js" fn ffi_svc_stream_body_fallback_blink(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.blink()

///|
extern "js" fn ffi_svc_stream_body_fallback_bold(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.bold()

///|
extern "js" fn ffi_svc_stream_body_fallback_fixed(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.fixed()

///|
extern "js" fn ffi_svc_stream_body_fallback_fontcolor(
  self_ : @ffi.Js,
  color : @ffi.Js,
) -> @ffi.Js =
  #| (self_, color) => self_.fontcolor(color)

///|
extern "js" fn ffi_svc_stream_body_fallback_fontsize(
  self_ : @ffi.Js,
  size : @ffi.Js,
) -> @ffi.Js =
  #| (self_, size) => self_.fontsize(size)

///|
extern "js" fn ffi_svc_stream_body_fallback_italics(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.italics()

///|
extern "js" fn ffi_svc_stream_body_fallback_link(
  self_ : @ffi.Js,
  url : @ffi.Js,
) -> @ffi.Js =
  #| (self_, url) => self_.link(url)

///|
extern "js" fn ffi_svc_stream_body_fallback_small(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.small()

///|
extern "js" fn ffi_svc_stream_body_fallback_strike(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.strike()

///|
extern "js" fn ffi_svc_stream_body_fallback_sub(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.sub()

///|
extern "js" fn ffi_svc_stream_body_fallback_sup(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.sup()

///|
extern "js" fn ffi_svc_stream_body_fallback_iterator_281474976710661(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.__@iterator@281474976710661()

///|
extern "js" fn ffi_svc_stream_body_fallback_pad_start(
  self_ : @ffi.Js,
  target_length : @ffi.Js,
  pad_string : @ffi.Js,
) -> @ffi.Js =
  #| (self_, targetLength, padString) => self_.padStart(targetLength, padString)

///|
extern "js" fn ffi_svc_stream_body_fallback_pad_end(
  self_ : @ffi.Js,
  target_length : @ffi.Js,
  pad_string : @ffi.Js,
) -> @ffi.Js =
  #| (self_, targetLength, padString) => self_.padEnd(targetLength, padString)

///|
extern "js" fn ffi_svc_stream_body_fallback_trim_end(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.trimEnd()

///|
extern "js" fn ffi_svc_stream_body_fallback_trim_start(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.trimStart()

///|
extern "js" fn ffi_svc_stream_body_fallback_trim_left(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.trimLeft()

///|
extern "js" fn ffi_svc_stream_body_fallback_trim_right(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.trimRight()

///|
extern "js" fn ffi_svc_stream_body_fallback_match_all(
  self_ : @ffi.Js,
  regexp : @ffi.Js,
) -> @ffi.Js =
  #| (self_, regexp) => self_.matchAll(regexp)

///|
extern "js" fn ffi_svc_stream_body_fallback_replace_all(
  self_ : @ffi.Js,
  search_value : @ffi.Js,
  replace_value : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchValue, replaceValue) => self_.replaceAll(searchValue, replaceValue)

///|
extern "js" fn ffi_svc_stream_body_fallback_at(
  self_ : @ffi.Js,
  index : @ffi.Js,
) -> @ffi.Js =
  #| (self_, index) => self_.at(index)

///|
extern "js" fn ffi_svc_stream_body_fallback_is_well_formed(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.isWellFormed()

///|
extern "js" fn ffi_svc_stream_body_fallback_to_well_formed(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.toWellFormed()

///|
extern "js" fn ffi_http_client_layer() -> @ffi.Js =
  #| () => import("@effect/platform-bun/BunHttpClient").then((m) => m.layer)

///|
extern "js" fn ffi_http_platform_layer() -> @ffi.Js =
  #| () => import("@effect/platform-bun/BunHttpPlatform").then((m) => m.layer)

///|
extern "js" fn ffi_http_server_make_run(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/platform-bun/BunHttpServer").then((m) => m.make(options))

///|
extern "js" fn ffi_http_server_layer_server_load(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/platform-bun/BunHttpServer").then((m) => m.layerServer(options))

///|
extern "js" fn ffi_http_server_layer_http_services() -> @ffi.Js =
  #| () => import("@effect/platform-bun/BunHttpServer").then((m) => m.layerHttpServices)

///|
extern "js" fn ffi_http_server_layer_load(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/platform-bun/BunHttpServer").then((m) => m.layer(options))

///|
extern "js" fn ffi_http_server_layer_test() -> @ffi.Js =
  #| () => import("@effect/platform-bun/BunHttpServer").then((m) => m.layerTest)

///|
extern "js" fn ffi_http_server_layer_config_load(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/platform-bun/BunHttpServer").then((m) => m.layerConfig(options))

///|
extern "js" fn ffi_http_server_request_to_bun_server_request_run(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (arg_self) => import("@effect/platform-bun/BunHttpServerRequest").then((m) => m.toBunServerRequest(arg_self))

///|
extern "js" fn ffi_multipart_stream_run(source : @ffi.Js) -> @ffi.Js =
  #| (source) => import("@effect/platform-bun/BunMultipart").then((m) => m.stream(source))

///|
extern "js" fn ffi_multipart_persisted_run(source : @ffi.Js) -> @ffi.Js =
  #| (source) => import("@effect/platform-bun/BunMultipart").then((m) => m.persisted(source))

///|
extern "js" fn ffi_path_layer() -> @ffi.Js =
  #| () => import("@effect/platform-bun/BunPath").then((m) => m.layer)

///|
extern "js" fn ffi_path_layer_posix() -> @ffi.Js =
  #| () => import("@effect/platform-bun/BunPath").then((m) => m.layerPosix)

///|
extern "js" fn ffi_path_layer_win32() -> @ffi.Js =
  #| () => import("@effect/platform-bun/BunPath").then((m) => m.layerWin32)

///|
extern "js" fn ffi_svc_bun_redis_use_(self_ : @ffi.Js, f : @ffi.Js) -> @ffi.Js =
  #| (self_, f) => self_.use(f)

///|
extern "js" fn ffi_redis_layer_load(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/platform-bun/BunRedis").then((m) => m.layer(options))

///|
extern "js" fn ffi_redis_layer_config_load(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/platform-bun/BunRedis").then((m) => m.layerConfig(options))

///|
extern "js" fn ffi_runtime_run_main_run(
  effect : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (effect, options) => import("@effect/platform-bun/BunRuntime").then((m) => m.runMain(effect, options))

///|
extern "js" fn ffi_services_layer() -> @ffi.Js =
  #| () => import("@effect/platform-bun/BunServices").then((m) => m.layer)

///|
extern "js" fn ffi_sink_from_writable_run(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/platform-bun/BunSink").then((m) => m.fromWritable(options))

///|
extern "js" fn ffi_sink_from_writable_channel_run(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/platform-bun/BunSink").then((m) => m.fromWritableChannel(options))

///|
extern "js" fn ffi_sink_pull_into_writable_run(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/platform-bun/BunSink").then((m) => m.pullIntoWritable(options))

///|
extern "js" fn ffi_socket_layer_web_socket_constructor() -> @ffi.Js =
  #| () => import("@effect/platform-bun/BunSocket").then((m) => m.layerWebSocketConstructor)

///|
extern "js" fn ffi_socket_layer_web_socket_load(
  url : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (url, options) => import("@effect/platform-bun/BunSocket").then((m) => m.layerWebSocket(url, options))

///|
extern "js" fn ffi_svc_net_socket_event_names(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.eventNames()

///|
extern "js" fn ffi_svc_net_socket_get_max_listeners(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.getMaxListeners()

///|
extern "js" fn ffi_svc_net_socket_set_max_listeners(
  self_ : @ffi.Js,
  n : @ffi.Js,
) -> @ffi.Js =
  #| (self_, n) => self_.setMaxListeners(n)

///|
extern "js" fn ffi_svc_net_socket_destroy_soon(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.destroySoon()

///|
extern "js" fn ffi_svc_net_socket_write(
  self_ : @ffi.Js,
  buffer : @ffi.Js,
  cb : @ffi.Js,
) -> @ffi.Js =
  #| (self_, buffer, cb) => self_.write(buffer, cb)

///|
extern "js" fn ffi_svc_net_socket_connect(
  self_ : @ffi.Js,
  options : @ffi.Js,
  connection_listener : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options, connectionListener) => self_.connect(options, connectionListener)

///|
extern "js" fn ffi_svc_net_socket_set_encoding(
  self_ : @ffi.Js,
  encoding : @ffi.Js,
) -> @ffi.Js =
  #| (self_, encoding) => self_.setEncoding(encoding)

///|
extern "js" fn ffi_svc_net_socket_pause(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.pause()

///|
extern "js" fn ffi_svc_net_socket_reset_and_destroy(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.resetAndDestroy()

///|
extern "js" fn ffi_svc_net_socket_resume_(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.resume()

///|
extern "js" fn ffi_svc_net_socket_set_timeout(
  self_ : @ffi.Js,
  timeout : @ffi.Js,
  callback : @ffi.Js,
) -> @ffi.Js =
  #| (self_, timeout, callback) => self_.setTimeout(timeout, callback)

///|
extern "js" fn ffi_svc_net_socket_set_no_delay(
  self_ : @ffi.Js,
  no_delay : @ffi.Js,
) -> @ffi.Js =
  #| (self_, noDelay) => self_.setNoDelay(noDelay)

///|
extern "js" fn ffi_svc_net_socket_set_keep_alive(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.setKeepAlive(options)

///|
extern "js" fn ffi_svc_net_socket_get_type_of_service(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.getTypeOfService()

///|
extern "js" fn ffi_svc_net_socket_set_type_of_service(
  self_ : @ffi.Js,
  tos : @ffi.Js,
) -> @ffi.Js =
  #| (self_, tos) => self_.setTypeOfService(tos)

///|
extern "js" fn ffi_svc_net_socket_address(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.address()

///|
extern "js" fn ffi_svc_net_socket_unref(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.unref()

///|
extern "js" fn ffi_svc_net_socket_ref_(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.ref()

///|
extern "js" fn ffi_svc_net_socket_end(
  self_ : @ffi.Js,
  callback : @ffi.Js,
) -> @ffi.Js =
  #| (self_, callback) => self_.end(callback)

///|
extern "js" fn ffi_svc_net_socket_add_listener(
  self_ : @ffi.Js,
  event_name : @ffi.Js,
  listener : @ffi.Js,
) -> @ffi.Js =
  #| (self_, eventName, listener) => self_.addListener(eventName, listener)

///|
extern "js" fn ffi_svc_net_socket_listener_count(
  self_ : @ffi.Js,
  event_name : @ffi.Js,
  listener : @ffi.Js,
) -> @ffi.Js =
  #| (self_, eventName, listener) => self_.listenerCount(eventName, listener)

///|
extern "js" fn ffi_svc_net_socket_listeners(
  self_ : @ffi.Js,
  event_name : @ffi.Js,
) -> @ffi.Js =
  #| (self_, eventName) => self_.listeners(eventName)

///|
extern "js" fn ffi_svc_net_socket_off(
  self_ : @ffi.Js,
  event_name : @ffi.Js,
  listener : @ffi.Js,
) -> @ffi.Js =
  #| (self_, eventName, listener) => self_.off(eventName, listener)

///|
extern "js" fn ffi_svc_net_socket_on(
  self_ : @ffi.Js,
  event_name : @ffi.Js,
  listener : @ffi.Js,
) -> @ffi.Js =
  #| (self_, eventName, listener) => self_.on(eventName, listener)

///|
extern "js" fn ffi_svc_net_socket_once(
  self_ : @ffi.Js,
  event_name : @ffi.Js,
  listener : @ffi.Js,
) -> @ffi.Js =
  #| (self_, eventName, listener) => self_.once(eventName, listener)

///|
extern "js" fn ffi_svc_net_socket_prepend_listener(
  self_ : @ffi.Js,
  event_name : @ffi.Js,
  listener : @ffi.Js,
) -> @ffi.Js =
  #| (self_, eventName, listener) => self_.prependListener(eventName, listener)

///|
extern "js" fn ffi_svc_net_socket_prepend_once_listener(
  self_ : @ffi.Js,
  event_name : @ffi.Js,
  listener : @ffi.Js,
) -> @ffi.Js =
  #| (self_, eventName, listener) => self_.prependOnceListener(eventName, listener)

///|
extern "js" fn ffi_svc_net_socket_raw_listeners(
  self_ : @ffi.Js,
  event_name : @ffi.Js,
) -> @ffi.Js =
  #| (self_, eventName) => self_.rawListeners(eventName)

///|
extern "js" fn ffi_svc_net_socket_remove_all_listeners(
  self_ : @ffi.Js,
  event_name : @ffi.Js,
) -> @ffi.Js =
  #| (self_, eventName) => self_.removeAllListeners(eventName)

///|
extern "js" fn ffi_svc_net_socket_remove_listener(
  self_ : @ffi.Js,
  event_name : @ffi.Js,
  listener : @ffi.Js,
) -> @ffi.Js =
  #| (self_, eventName, listener) => self_.removeListener(eventName, listener)

///|
extern "js" fn ffi_svc_net_socket_read(
  self_ : @ffi.Js,
  size : @ffi.Js,
) -> @ffi.Js =
  #| (self_, size) => self_._read(size)

///|
extern "js" fn ffi_svc_net_socket_is_paused(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.isPaused()

///|
extern "js" fn ffi_svc_net_socket_unpipe(
  self_ : @ffi.Js,
  destination : @ffi.Js,
) -> @ffi.Js =
  #| (self_, destination) => self_.unpipe(destination)

///|
extern "js" fn ffi_svc_net_socket_unshift(
  self_ : @ffi.Js,
  chunk : @ffi.Js,
  encoding : @ffi.Js,
) -> @ffi.Js =
  #| (self_, chunk, encoding) => self_.unshift(chunk, encoding)

///|
extern "js" fn ffi_svc_net_socket_wrap(
  self_ : @ffi.Js,
  stream : @ffi.Js,
) -> @ffi.Js =
  #| (self_, stream) => self_.wrap(stream)

///|
extern "js" fn ffi_svc_net_socket_push(
  self_ : @ffi.Js,
  chunk : @ffi.Js,
  encoding : @ffi.Js,
) -> @ffi.Js =
  #| (self_, chunk, encoding) => self_.push(chunk, encoding)

///|
extern "js" fn ffi_svc_net_socket_pipe(
  self_ : @ffi.Js,
  destination : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, destination, options) => self_.pipe(destination, options)

///|
extern "js" fn ffi_svc_net_socket_compose(
  self_ : @ffi.Js,
  stream : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, stream, options) => self_.compose(stream, options)

///|
extern "js" fn ffi_svc_net_socket_iterator(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.iterator(options)

///|
extern "js" fn ffi_svc_net_socket_map(
  self_ : @ffi.Js,
  fn_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, arg_fn, options) => self_.map(arg_fn, options)

///|
extern "js" fn ffi_svc_net_socket_filter(
  self_ : @ffi.Js,
  fn_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, arg_fn, options) => self_.filter(arg_fn, options)

///|
extern "js" fn ffi_svc_net_socket_for_each(
  self_ : @ffi.Js,
  fn_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, arg_fn, options) => self_.forEach(arg_fn, options)

///|
extern "js" fn ffi_svc_net_socket_to_array(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.toArray(options)

///|
extern "js" fn ffi_svc_net_socket_some(
  self_ : @ffi.Js,
  fn_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, arg_fn, options) => self_.some(arg_fn, options)

///|
extern "js" fn ffi_svc_net_socket_find(
  self_ : @ffi.Js,
  fn_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, arg_fn, options) => self_.find(arg_fn, options)

///|
extern "js" fn ffi_svc_net_socket_every(
  self_ : @ffi.Js,
  fn_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, arg_fn, options) => self_.every(arg_fn, options)

///|
extern "js" fn ffi_svc_net_socket_flat_map(
  self_ : @ffi.Js,
  fn_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, arg_fn, options) => self_.flatMap(arg_fn, options)

///|
extern "js" fn ffi_svc_net_socket_drop(
  self_ : @ffi.Js,
  limit : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, limit, options) => self_.drop(limit, options)

///|
extern "js" fn ffi_svc_net_socket_take(
  self_ : @ffi.Js,
  limit : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, limit, options) => self_.take(limit, options)

///|
extern "js" fn ffi_svc_net_socket_reduce(
  self_ : @ffi.Js,
  fn_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_, arg_fn) => self_.reduce(arg_fn)

///|
extern "js" fn ffi_svc_net_socket_destroy(
  self_ : @ffi.Js,
  error : @ffi.Js,
  callback : @ffi.Js,
) -> @ffi.Js =
  #| (self_, error, callback) => self_._destroy(error, callback)

///|
extern "js" fn ffi_svc_net_socket_async_iterator_281474976787226(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.__@asyncIterator@281474976787226()

///|
extern "js" fn ffi_svc_net_socket_to_async_streamable_281474979404566(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.__@toAsyncStreamable@281474979404566()

///|
extern "js" fn ffi_svc_net_socket_async_dispose_281474976727354(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.__@asyncDispose@281474976727354()

///|
extern "js" fn ffi_svc_net_socket_final_(
  self_ : @ffi.Js,
  callback : @ffi.Js,
) -> @ffi.Js =
  #| (self_, callback) => self_._final(callback)

///|
extern "js" fn ffi_svc_net_socket_set_default_encoding(
  self_ : @ffi.Js,
  encoding : @ffi.Js,
) -> @ffi.Js =
  #| (self_, encoding) => self_.setDefaultEncoding(encoding)

///|
extern "js" fn ffi_svc_net_socket_cork(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.cork()

///|
extern "js" fn ffi_svc_net_socket_uncork(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.uncork()

///|
extern "js" fn ffi_socket_make_net_run(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/platform-bun/BunSocket").then((m) => m.makeNet(options))

///|
extern "js" fn ffi_socket_from_duplex_run(
  open_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (arg_open, options) => import("@effect/platform-bun/BunSocket").then((m) => m.fromDuplex(arg_open, options))

///|
extern "js" fn ffi_socket_make_net_channel_run(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/platform-bun/BunSocket").then((m) => m.makeNetChannel(options))

///|
extern "js" fn ffi_socket_layer_net_load(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/platform-bun/BunSocket").then((m) => m.layerNet(options))

///|
extern "js" fn ffi_socket_make_tls_run(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/platform-bun/BunSocket").then((m) => m.makeTls(options))

///|
extern "js" fn ffi_socket_make_tls_channel_run(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/platform-bun/BunSocket").then((m) => m.makeTlsChannel(options))

///|
extern "js" fn ffi_socket_layer_tls_load(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/platform-bun/BunSocket").then((m) => m.layerTls(options))

///|
extern "js" fn ffi_svc_incoming_message_set_timeout(
  self_ : @ffi.Js,
  msecs : @ffi.Js,
  callback : @ffi.Js,
) -> @ffi.Js =
  #| (self_, msecs, callback) => self_.setTimeout(msecs, callback)

///|
extern "js" fn ffi_svc_incoming_message_destroy(
  self_ : @ffi.Js,
  error : @ffi.Js,
) -> @ffi.Js =
  #| (self_, error) => self_.destroy(error)

///|
extern "js" fn ffi_svc_incoming_message_add_listener(
  self_ : @ffi.Js,
  event_name : @ffi.Js,
  listener : @ffi.Js,
) -> @ffi.Js =
  #| (self_, eventName, listener) => self_.addListener(eventName, listener)

///|
extern "js" fn ffi_svc_incoming_message_listener_count(
  self_ : @ffi.Js,
  event_name : @ffi.Js,
  listener : @ffi.Js,
) -> @ffi.Js =
  #| (self_, eventName, listener) => self_.listenerCount(eventName, listener)

///|
extern "js" fn ffi_svc_incoming_message_listeners(
  self_ : @ffi.Js,
  event_name : @ffi.Js,
) -> @ffi.Js =
  #| (self_, eventName) => self_.listeners(eventName)

///|
extern "js" fn ffi_svc_incoming_message_off(
  self_ : @ffi.Js,
  event_name : @ffi.Js,
  listener : @ffi.Js,
) -> @ffi.Js =
  #| (self_, eventName, listener) => self_.off(eventName, listener)

///|
extern "js" fn ffi_svc_incoming_message_on(
  self_ : @ffi.Js,
  event_name : @ffi.Js,
  listener : @ffi.Js,
) -> @ffi.Js =
  #| (self_, eventName, listener) => self_.on(eventName, listener)

///|
extern "js" fn ffi_svc_incoming_message_once(
  self_ : @ffi.Js,
  event_name : @ffi.Js,
  listener : @ffi.Js,
) -> @ffi.Js =
  #| (self_, eventName, listener) => self_.once(eventName, listener)

///|
extern "js" fn ffi_svc_incoming_message_prepend_listener(
  self_ : @ffi.Js,
  event_name : @ffi.Js,
  listener : @ffi.Js,
) -> @ffi.Js =
  #| (self_, eventName, listener) => self_.prependListener(eventName, listener)

///|
extern "js" fn ffi_svc_incoming_message_prepend_once_listener(
  self_ : @ffi.Js,
  event_name : @ffi.Js,
  listener : @ffi.Js,
) -> @ffi.Js =
  #| (self_, eventName, listener) => self_.prependOnceListener(eventName, listener)

///|
extern "js" fn ffi_svc_incoming_message_raw_listeners(
  self_ : @ffi.Js,
  event_name : @ffi.Js,
) -> @ffi.Js =
  #| (self_, eventName) => self_.rawListeners(eventName)

///|
extern "js" fn ffi_svc_incoming_message_remove_all_listeners(
  self_ : @ffi.Js,
  event_name : @ffi.Js,
) -> @ffi.Js =
  #| (self_, eventName) => self_.removeAllListeners(eventName)

///|
extern "js" fn ffi_svc_incoming_message_remove_listener(
  self_ : @ffi.Js,
  event_name : @ffi.Js,
  listener : @ffi.Js,
) -> @ffi.Js =
  #| (self_, eventName, listener) => self_.removeListener(eventName, listener)

///|
extern "js" fn ffi_svc_incoming_message_event_names(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.eventNames()

///|
extern "js" fn ffi_svc_incoming_message_get_max_listeners(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.getMaxListeners()

///|
extern "js" fn ffi_svc_incoming_message_set_max_listeners(
  self_ : @ffi.Js,
  n : @ffi.Js,
) -> @ffi.Js =
  #| (self_, n) => self_.setMaxListeners(n)

///|
extern "js" fn ffi_svc_incoming_message_pipe(
  self_ : @ffi.Js,
  destination : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, destination, options) => self_.pipe(destination, options)

///|
extern "js" fn ffi_svc_incoming_message_read(
  self_ : @ffi.Js,
  size : @ffi.Js,
) -> @ffi.Js =
  #| (self_, size) => self_._read(size)

///|
extern "js" fn ffi_svc_incoming_message_set_encoding(
  self_ : @ffi.Js,
  encoding : @ffi.Js,
) -> @ffi.Js =
  #| (self_, encoding) => self_.setEncoding(encoding)

///|
extern "js" fn ffi_svc_incoming_message_pause(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.pause()

///|
extern "js" fn ffi_svc_incoming_message_resume_(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.resume()

///|
extern "js" fn ffi_svc_incoming_message_is_paused(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.isPaused()

///|
extern "js" fn ffi_svc_incoming_message_unpipe(
  self_ : @ffi.Js,
  destination : @ffi.Js,
) -> @ffi.Js =
  #| (self_, destination) => self_.unpipe(destination)

///|
extern "js" fn ffi_svc_incoming_message_unshift(
  self_ : @ffi.Js,
  chunk : @ffi.Js,
  encoding : @ffi.Js,
) -> @ffi.Js =
  #| (self_, chunk, encoding) => self_.unshift(chunk, encoding)

///|
extern "js" fn ffi_svc_incoming_message_wrap(
  self_ : @ffi.Js,
  stream : @ffi.Js,
) -> @ffi.Js =
  #| (self_, stream) => self_.wrap(stream)

///|
extern "js" fn ffi_svc_incoming_message_push(
  self_ : @ffi.Js,
  chunk : @ffi.Js,
  encoding : @ffi.Js,
) -> @ffi.Js =
  #| (self_, chunk, encoding) => self_.push(chunk, encoding)

///|
extern "js" fn ffi_svc_incoming_message_compose(
  self_ : @ffi.Js,
  stream : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, stream, options) => self_.compose(stream, options)

///|
extern "js" fn ffi_svc_incoming_message_iterator(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.iterator(options)

///|
extern "js" fn ffi_svc_incoming_message_map(
  self_ : @ffi.Js,
  fn_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, arg_fn, options) => self_.map(arg_fn, options)

///|
extern "js" fn ffi_svc_incoming_message_filter(
  self_ : @ffi.Js,
  fn_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, arg_fn, options) => self_.filter(arg_fn, options)

///|
extern "js" fn ffi_svc_incoming_message_for_each(
  self_ : @ffi.Js,
  fn_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, arg_fn, options) => self_.forEach(arg_fn, options)

///|
extern "js" fn ffi_svc_incoming_message_to_array(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.toArray(options)

///|
extern "js" fn ffi_svc_incoming_message_some(
  self_ : @ffi.Js,
  fn_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, arg_fn, options) => self_.some(arg_fn, options)

///|
extern "js" fn ffi_svc_incoming_message_find(
  self_ : @ffi.Js,
  fn_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, arg_fn, options) => self_.find(arg_fn, options)

///|
extern "js" fn ffi_svc_incoming_message_every(
  self_ : @ffi.Js,
  fn_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, arg_fn, options) => self_.every(arg_fn, options)

///|
extern "js" fn ffi_svc_incoming_message_flat_map(
  self_ : @ffi.Js,
  fn_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, arg_fn, options) => self_.flatMap(arg_fn, options)

///|
extern "js" fn ffi_svc_incoming_message_drop(
  self_ : @ffi.Js,
  limit : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, limit, options) => self_.drop(limit, options)

///|
extern "js" fn ffi_svc_incoming_message_take(
  self_ : @ffi.Js,
  limit : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, limit, options) => self_.take(limit, options)

///|
extern "js" fn ffi_svc_incoming_message_reduce(
  self_ : @ffi.Js,
  fn_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_, arg_fn) => self_.reduce(arg_fn)

///|
extern "js" fn ffi_svc_incoming_message_async_iterator_281474976787226(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.__@asyncIterator@281474976787226()

///|
extern "js" fn ffi_svc_incoming_message_to_async_streamable_281474979404566(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.__@toAsyncStreamable@281474979404566()

///|
extern "js" fn ffi_svc_incoming_message_async_dispose_281474976727354(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.__@asyncDispose@281474976727354()

///|
extern "js" fn ffi_socket_server_make_run(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/platform-bun/BunSocketServer").then((m) => m.make(options))

///|
extern "js" fn ffi_socket_server_layer_load(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/platform-bun/BunSocketServer").then((m) => m.layer(options))

///|
extern "js" fn ffi_socket_server_make_tls_run(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/platform-bun/BunSocketServer").then((m) => m.makeTls(options))

///|
extern "js" fn ffi_socket_server_layer_tls_load(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/platform-bun/BunSocketServer").then((m) => m.layerTls(options))

///|
extern "js" fn ffi_socket_server_make_web_socket_run(
  options : @ffi.Js,
) -> @ffi.Js =
  #| (options) => import("@effect/platform-bun/BunSocketServer").then((m) => m.makeWebSocket(options))

///|
extern "js" fn ffi_socket_server_layer_web_socket_load(
  options : @ffi.Js,
) -> @ffi.Js =
  #| (options) => import("@effect/platform-bun/BunSocketServer").then((m) => m.layerWebSocket(options))

///|
extern "js" fn ffi_stdio_layer() -> @ffi.Js =
  #| () => import("@effect/platform-bun/BunStdio").then((m) => m.layer)

///|
extern "js" fn ffi_stream_from_readable_stream_run(
  options : @ffi.Js,
) -> @ffi.Js =
  #| (options) => import("@effect/platform-bun/BunStream").then((m) => m.fromReadableStream(options))

///|
extern "js" fn ffi_stream_from_readable_run(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/platform-bun/BunStream").then((m) => m.fromReadable(options))

///|
extern "js" fn ffi_stream_from_readable_channel_run(
  options : @ffi.Js,
) -> @ffi.Js =
  #| (options) => import("@effect/platform-bun/BunStream").then((m) => m.fromReadableChannel(options))

///|
extern "js" fn ffi_stream_from_duplex_run(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/platform-bun/BunStream").then((m) => m.fromDuplex(options))

///|
extern "js" fn ffi_stream_pipe_through_duplex_run(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (arg_self, options) => import("@effect/platform-bun/BunStream").then((m) => m.pipeThroughDuplex(arg_self, options))

///|
extern "js" fn ffi_stream_pipe_through_simple_run(
  self_ : @ffi.Js,
  duplex : @ffi.Js,
) -> @ffi.Js =
  #| (arg_self, duplex) => import("@effect/platform-bun/BunStream").then((m) => m.pipeThroughSimple(arg_self, duplex))

///|
extern "js" fn ffi_stream_to_readable_run(stream : @ffi.Js) -> @ffi.Js =
  #| (stream) => import("@effect/platform-bun/BunStream").then((m) => m.toReadable(stream))

///|
extern "js" fn ffi_stream_to_readable_never_run(stream : @ffi.Js) -> @ffi.Js =
  #| (stream) => import("@effect/platform-bun/BunStream").then((m) => m.toReadableNever(stream))

///|
extern "js" fn ffi_stream_to_string_run(
  readable : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (readable, options) => import("@effect/platform-bun/BunStream").then((m) => m.toString(readable, options))

///|
extern "js" fn ffi_stream_to_array_buffer_run(
  readable : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (readable, options) => import("@effect/platform-bun/BunStream").then((m) => m.toArrayBuffer(readable, options))

///|
extern "js" fn ffi_stream_to_uint8_array_run(
  readable : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (readable, options) => import("@effect/platform-bun/BunStream").then((m) => m.toUint8Array(readable, options))

///|
extern "js" fn ffi_terminal_make_run(should_quit : @ffi.Js) -> @ffi.Js =
  #| (shouldQuit) => import("@effect/platform-bun/BunTerminal").then((m) => m.make(shouldQuit))

///|
extern "js" fn ffi_terminal_layer() -> @ffi.Js =
  #| () => import("@effect/platform-bun/BunTerminal").then((m) => m.layer)

///|
extern "js" fn ffi_worker_layer_load(spawn : @ffi.Js) -> @ffi.Js =
  #| (spawn) => import("@effect/platform-bun/BunWorker").then((m) => m.layer(spawn))

///|
extern "js" fn ffi_worker_layer_platform() -> @ffi.Js =
  #| () => import("@effect/platform-bun/BunWorker").then((m) => m.layerPlatform)

///|
extern "js" fn ffi_worker_runner_layer() -> @ffi.Js =
  #| () => import("@effect/platform-bun/BunWorkerRunner").then((m) => m.layer)
