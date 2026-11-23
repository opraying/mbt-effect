// Generated FFI declarations by scripts/gen-effect.mjs for PlatformBrowser. Do not edit.

///|
extern "js" fn ffi_crypto_layer_secure_random() -> @ffi.Js =
  #| () => import("@effect/platform-browser/BrowserCrypto").then((m) => m.layerSecureRandom)

///|
extern "js" fn ffi_crypto_layer_digest() -> @ffi.Js =
  #| () => import("@effect/platform-browser/BrowserCrypto").then((m) => m.layerDigest)

///|
extern "js" fn ffi_crypto_layer_mac() -> @ffi.Js =
  #| () => import("@effect/platform-browser/BrowserCrypto").then((m) => m.layerMac)

///|
extern "js" fn ffi_crypto_layer_kdf() -> @ffi.Js =
  #| () => import("@effect/platform-browser/BrowserCrypto").then((m) => m.layerKdf)

///|
extern "js" fn ffi_crypto_layer_aead() -> @ffi.Js =
  #| () => import("@effect/platform-browser/BrowserCrypto").then((m) => m.layerAead)

///|
extern "js" fn ffi_crypto_layer_cipher() -> @ffi.Js =
  #| () => import("@effect/platform-browser/BrowserCrypto").then((m) => m.layerCipher)

///|
extern "js" fn ffi_crypto_layer_signature() -> @ffi.Js =
  #| () => import("@effect/platform-browser/BrowserCrypto").then((m) => m.layerSignature)

///|
extern "js" fn ffi_crypto_layer_key_agreement() -> @ffi.Js =
  #| () => import("@effect/platform-browser/BrowserCrypto").then((m) => m.layerKeyAgreement)

///|
extern "js" fn ffi_crypto_layer_key_wrap() -> @ffi.Js =
  #| () => import("@effect/platform-browser/BrowserCrypto").then((m) => m.layerKeyWrap)

///|
extern "js" fn ffi_crypto_layer() -> @ffi.Js =
  #| () => import("@effect/platform-browser/BrowserCrypto").then((m) => m.layer)

///|
extern "js" fn ffi_svc_current_xhr_response_type_to_string(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.toString()

///|
extern "js" fn ffi_svc_current_xhr_response_type_char_at(
  self_ : @ffi.Js,
  pos : @ffi.Js,
) -> @ffi.Js =
  #| (self_, pos) => self_.charAt(pos)

///|
extern "js" fn ffi_svc_current_xhr_response_type_char_code_at(
  self_ : @ffi.Js,
  index : @ffi.Js,
) -> @ffi.Js =
  #| (self_, index) => self_.charCodeAt(index)

///|
extern "js" fn ffi_svc_current_xhr_response_type_index_of(
  self_ : @ffi.Js,
  search_string : @ffi.Js,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.indexOf(searchString, position)

///|
extern "js" fn ffi_svc_current_xhr_response_type_last_index_of(
  self_ : @ffi.Js,
  search_string : @ffi.Js,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.lastIndexOf(searchString, position)

///|
extern "js" fn ffi_svc_current_xhr_response_type_locale_compare(
  self_ : @ffi.Js,
  that : @ffi.Js,
) -> @ffi.Js =
  #| (self_, that) => self_.localeCompare(that)

///|
extern "js" fn ffi_svc_current_xhr_response_type_match_(
  self_ : @ffi.Js,
  regexp : @ffi.Js,
) -> @ffi.Js =
  #| (self_, regexp) => self_.match(regexp)

///|
extern "js" fn ffi_svc_current_xhr_response_type_replace(
  self_ : @ffi.Js,
  search_value : @ffi.Js,
  replace_value : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchValue, replaceValue) => self_.replace(searchValue, replaceValue)

///|
extern "js" fn ffi_svc_current_xhr_response_type_search(
  self_ : @ffi.Js,
  regexp : @ffi.Js,
) -> @ffi.Js =
  #| (self_, regexp) => self_.search(regexp)

///|
extern "js" fn ffi_svc_current_xhr_response_type_slice(
  self_ : @ffi.Js,
  start : @ffi.Js,
  end : @ffi.Js,
) -> @ffi.Js =
  #| (self_, start, end) => self_.slice(start, end)

///|
extern "js" fn ffi_svc_current_xhr_response_type_split(
  self_ : @ffi.Js,
  separator : @ffi.Js,
  limit : @ffi.Js,
) -> @ffi.Js =
  #| (self_, separator, limit) => self_.split(separator, limit)

///|
extern "js" fn ffi_svc_current_xhr_response_type_substring(
  self_ : @ffi.Js,
  start : @ffi.Js,
  end : @ffi.Js,
) -> @ffi.Js =
  #| (self_, start, end) => self_.substring(start, end)

///|
extern "js" fn ffi_svc_current_xhr_response_type_to_lower_case(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.toLowerCase()

///|
extern "js" fn ffi_svc_current_xhr_response_type_to_locale_lower_case(
  self_ : @ffi.Js,
  locales : @ffi.Js,
) -> @ffi.Js =
  #| (self_, locales) => self_.toLocaleLowerCase(locales)

///|
extern "js" fn ffi_svc_current_xhr_response_type_to_upper_case(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.toUpperCase()

///|
extern "js" fn ffi_svc_current_xhr_response_type_to_locale_upper_case(
  self_ : @ffi.Js,
  locales : @ffi.Js,
) -> @ffi.Js =
  #| (self_, locales) => self_.toLocaleUpperCase(locales)

///|
extern "js" fn ffi_svc_current_xhr_response_type_trim(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.trim()

///|
extern "js" fn ffi_svc_current_xhr_response_type_substr(
  self_ : @ffi.Js,
  from : @ffi.Js,
  length : @ffi.Js,
) -> @ffi.Js =
  #| (self_, from, length) => self_.substr(from, length)

///|
extern "js" fn ffi_svc_current_xhr_response_type_value_of(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.valueOf()

///|
extern "js" fn ffi_svc_current_xhr_response_type_code_point_at(
  self_ : @ffi.Js,
  pos : @ffi.Js,
) -> @ffi.Js =
  #| (self_, pos) => self_.codePointAt(pos)

///|
extern "js" fn ffi_svc_current_xhr_response_type_includes(
  self_ : @ffi.Js,
  search_string : @ffi.Js,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.includes(searchString, position)

///|
extern "js" fn ffi_svc_current_xhr_response_type_ends_with(
  self_ : @ffi.Js,
  search_string : @ffi.Js,
  end_position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, endPosition) => self_.endsWith(searchString, endPosition)

///|
extern "js" fn ffi_svc_current_xhr_response_type_normalize(
  self_ : @ffi.Js,
  form : @ffi.Js,
) -> @ffi.Js =
  #| (self_, form) => self_.normalize(form)

///|
extern "js" fn ffi_svc_current_xhr_response_type_repeat(
  self_ : @ffi.Js,
  count : @ffi.Js,
) -> @ffi.Js =
  #| (self_, count) => self_.repeat(count)

///|
extern "js" fn ffi_svc_current_xhr_response_type_starts_with(
  self_ : @ffi.Js,
  search_string : @ffi.Js,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.startsWith(searchString, position)

///|
extern "js" fn ffi_svc_current_xhr_response_type_anchor(
  self_ : @ffi.Js,
  name : @ffi.Js,
) -> @ffi.Js =
  #| (self_, name) => self_.anchor(name)

///|
extern "js" fn ffi_svc_current_xhr_response_type_big(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.big()

///|
extern "js" fn ffi_svc_current_xhr_response_type_blink(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.blink()

///|
extern "js" fn ffi_svc_current_xhr_response_type_bold(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.bold()

///|
extern "js" fn ffi_svc_current_xhr_response_type_fixed(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.fixed()

///|
extern "js" fn ffi_svc_current_xhr_response_type_fontcolor(
  self_ : @ffi.Js,
  color : @ffi.Js,
) -> @ffi.Js =
  #| (self_, color) => self_.fontcolor(color)

///|
extern "js" fn ffi_svc_current_xhr_response_type_fontsize(
  self_ : @ffi.Js,
  size : @ffi.Js,
) -> @ffi.Js =
  #| (self_, size) => self_.fontsize(size)

///|
extern "js" fn ffi_svc_current_xhr_response_type_italics(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.italics()

///|
extern "js" fn ffi_svc_current_xhr_response_type_link(
  self_ : @ffi.Js,
  url : @ffi.Js,
) -> @ffi.Js =
  #| (self_, url) => self_.link(url)

///|
extern "js" fn ffi_svc_current_xhr_response_type_small(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.small()

///|
extern "js" fn ffi_svc_current_xhr_response_type_strike(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.strike()

///|
extern "js" fn ffi_svc_current_xhr_response_type_sub(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.sub()

///|
extern "js" fn ffi_svc_current_xhr_response_type_sup(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.sup()

///|
extern "js" fn ffi_svc_current_xhr_response_type_iterator_281474976710661(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.__@iterator@281474976710661()

///|
extern "js" fn ffi_svc_current_xhr_response_type_pad_start(
  self_ : @ffi.Js,
  target_length : @ffi.Js,
  pad_string : @ffi.Js,
) -> @ffi.Js =
  #| (self_, targetLength, padString) => self_.padStart(targetLength, padString)

///|
extern "js" fn ffi_svc_current_xhr_response_type_pad_end(
  self_ : @ffi.Js,
  target_length : @ffi.Js,
  pad_string : @ffi.Js,
) -> @ffi.Js =
  #| (self_, targetLength, padString) => self_.padEnd(targetLength, padString)

///|
extern "js" fn ffi_svc_current_xhr_response_type_trim_end(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.trimEnd()

///|
extern "js" fn ffi_svc_current_xhr_response_type_trim_start(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.trimStart()

///|
extern "js" fn ffi_svc_current_xhr_response_type_trim_left(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.trimLeft()

///|
extern "js" fn ffi_svc_current_xhr_response_type_trim_right(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.trimRight()

///|
extern "js" fn ffi_svc_current_xhr_response_type_match_all(
  self_ : @ffi.Js,
  regexp : @ffi.Js,
) -> @ffi.Js =
  #| (self_, regexp) => self_.matchAll(regexp)

///|
extern "js" fn ffi_svc_current_xhr_response_type_replace_all(
  self_ : @ffi.Js,
  search_value : @ffi.Js,
  replace_value : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchValue, replaceValue) => self_.replaceAll(searchValue, replaceValue)

///|
extern "js" fn ffi_svc_current_xhr_response_type_at(
  self_ : @ffi.Js,
  index : @ffi.Js,
) -> @ffi.Js =
  #| (self_, index) => self_.at(index)

///|
extern "js" fn ffi_svc_current_xhr_response_type_is_well_formed(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.isWellFormed()

///|
extern "js" fn ffi_svc_current_xhr_response_type_to_well_formed(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.toWellFormed()

///|
extern "js" fn ffi_http_client_with_xhr_array_buffer_run(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (arg_self) => import("@effect/platform-browser/BrowserHttpClient").then((m) => m.withXHRArrayBuffer(arg_self))

///|
extern "js" fn ffi_http_client_layer_xml_http_request() -> @ffi.Js =
  #| () => import("@effect/platform-browser/BrowserHttpClient").then((m) => m.layerXMLHttpRequest)

///|
extern "js" fn ffi_http_client_layer_fetch() -> @ffi.Js =
  #| () => import("@effect/platform-browser/BrowserHttpClient").then((m) => m.layerFetch)

///|
extern "js" fn ffi_key_value_store_layer_local_storage() -> @ffi.Js =
  #| () => import("@effect/platform-browser/BrowserKeyValueStore").then((m) => m.layerLocalStorage)

///|
extern "js" fn ffi_key_value_store_layer_session_storage() -> @ffi.Js =
  #| () => import("@effect/platform-browser/BrowserKeyValueStore").then((m) => m.layerSessionStorage)

///|
extern "js" fn ffi_key_value_store_layer_indexed_db_load(
  options : @ffi.Js,
) -> @ffi.Js =
  #| (options) => import("@effect/platform-browser/BrowserKeyValueStore").then((m) => m.layerIndexedDb(options))

///|
extern "js" fn ffi_persistence_layer_backing_indexed_db_load(
  options : @ffi.Js,
) -> @ffi.Js =
  #| (options) => import("@effect/platform-browser/BrowserPersistence").then((m) => m.layerBackingIndexedDb(options))

///|
extern "js" fn ffi_persistence_layer_indexed_db_load(
  options : @ffi.Js,
) -> @ffi.Js =
  #| (options) => import("@effect/platform-browser/BrowserPersistence").then((m) => m.layerIndexedDb(options))

///|
extern "js" fn ffi_runtime_run_main_run(
  effect : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (effect, options) => import("@effect/platform-browser/BrowserRuntime").then((m) => m.runMain(effect, options))

///|
extern "js" fn ffi_socket_layer_web_socket_load(
  url : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (url, options) => import("@effect/platform-browser/BrowserSocket").then((m) => m.layerWebSocket(url, options))

///|
extern "js" fn ffi_socket_layer_web_socket_constructor() -> @ffi.Js =
  #| () => import("@effect/platform-browser/BrowserSocket").then((m) => m.layerWebSocketConstructor)

///|
extern "js" fn ffi_stream_from_event_listener_window_run(
  type_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (arg_type, options) => import("@effect/platform-browser/BrowserStream").then((m) => m.fromEventListenerWindow(arg_type, options))

///|
extern "js" fn ffi_stream_from_event_listener_document_run(
  type_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (arg_type, options) => import("@effect/platform-browser/BrowserStream").then((m) => m.fromEventListenerDocument(arg_type, options))

///|
extern "js" fn ffi_worker_layer_load(spawn : @ffi.Js) -> @ffi.Js =
  #| (spawn) => import("@effect/platform-browser/BrowserWorker").then((m) => m.layer(spawn))

///|
extern "js" fn ffi_worker_layer_platform() -> @ffi.Js =
  #| () => import("@effect/platform-browser/BrowserWorker").then((m) => m.layerPlatform)

///|
extern "js" fn ffi_worker_runner_make_run(self_ : @ffi.Js) -> @ffi.Js =
  #| (arg_self) => import("@effect/platform-browser/BrowserWorkerRunner").then((m) => m.make(arg_self))

///|
extern "js" fn ffi_worker_runner_layer() -> @ffi.Js =
  #| () => import("@effect/platform-browser/BrowserWorkerRunner").then((m) => m.layer)

///|
extern "js" fn ffi_worker_runner_layer_message_port_load(
  port : @ffi.Js,
) -> @ffi.Js =
  #| (port) => import("@effect/platform-browser/BrowserWorkerRunner").then((m) => m.layerMessagePort(port))

///|
extern "js" fn ffi_svc_clipboard_write(
  self_ : @ffi.Js,
  items : @ffi.Js,
) -> @ffi.Js =
  #| (self_, items) => self_.write(items)

///|
extern "js" fn ffi_svc_clipboard_write_string(
  self_ : @ffi.Js,
  text : @ffi.Js,
) -> @ffi.Js =
  #| (self_, text) => self_.writeString(text)

///|
extern "js" fn ffi_svc_clipboard_write_blob(
  self_ : @ffi.Js,
  blob : @ffi.Js,
) -> @ffi.Js =
  #| (self_, blob) => self_.writeBlob(blob)

///|
extern "js" fn ffi_clipboard_make_run(impl_ : @ffi.Js) -> @ffi.Js =
  #| (arg_impl) => import("@effect/platform-browser/Clipboard").then((m) => m.make(arg_impl))

///|
extern "js" fn ffi_clipboard_layer() -> @ffi.Js =
  #| () => import("@effect/platform-browser/Clipboard").then((m) => m.layer)

///|
extern "js" fn ffi_svc_geolocation_get_current_position(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.getCurrentPosition(options)

///|
extern "js" fn ffi_svc_geolocation_watch_position(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.watchPosition(options)

///|
extern "js" fn ffi_geolocation_layer() -> @ffi.Js =
  #| () => import("@effect/platform-browser/Geolocation").then((m) => m.layer)

///|
extern "js" fn ffi_geolocation_watch_position_run(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/platform-browser/Geolocation").then((m) => m.watchPosition(options))

///|
extern "js" fn ffi_indexed_db_make_run(impl_ : @ffi.Js) -> @ffi.Js =
  #| (arg_impl) => import("@effect/platform-browser/IndexedDb").then((m) => m.make(arg_impl))

///|
extern "js" fn ffi_indexed_db_layer_window() -> @ffi.Js =
  #| () => import("@effect/platform-browser/IndexedDb").then((m) => m.layerWindow)

///|
extern "js" fn ffi_indexed_db_database_make_run(
  initial_version : @ffi.Js,
  init_ : @ffi.Js,
) -> @ffi.Js =
  #| (initialVersion, arg_init) => import("@effect/platform-browser/IndexedDbDatabase").then((m) => m.make(initialVersion, arg_init))

///|
extern "js" fn ffi_svc_indexed_db_transaction_abort(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.abort()

///|
extern "js" fn ffi_svc_indexed_db_transaction_commit(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.commit()

///|
extern "js" fn ffi_svc_indexed_db_transaction_object_store(
  self_ : @ffi.Js,
  name : @ffi.Js,
) -> @ffi.Js =
  #| (self_, name) => self_.objectStore(name)

///|
extern "js" fn ffi_svc_indexed_db_transaction_add_event_listener(
  self_ : @ffi.Js,
  type_ : @ffi.Js,
  listener : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, arg_type, listener, options) => self_.addEventListener(arg_type, listener, options)

///|
extern "js" fn ffi_svc_indexed_db_transaction_remove_event_listener(
  self_ : @ffi.Js,
  type_ : @ffi.Js,
  listener : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, arg_type, listener, options) => self_.removeEventListener(arg_type, listener, options)

///|
extern "js" fn ffi_svc_indexed_db_transaction_dispatch_event(
  self_ : @ffi.Js,
  event : @ffi.Js,
) -> @ffi.Js =
  #| (self_, event) => self_.dispatchEvent(event)

///|
extern "js" fn ffi_indexed_db_query_builder_make_run(p_0 : @ffi.Js) -> @ffi.Js =
  #| (__0) => import("@effect/platform-browser/IndexedDbQueryBuilder").then((m) => m.make(__0))

///|
extern "js" fn ffi_indexed_db_table_make_run(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/platform-browser/IndexedDbTable").then((m) => m.make(options))

///|
extern "js" fn ffi_svc_permissions_query(
  self_ : @ffi.Js,
  name : @ffi.Js,
) -> @ffi.Js =
  #| (self_, name) => self_.query(name)

///|
extern "js" fn ffi_permissions_layer() -> @ffi.Js =
  #| () => import("@effect/platform-browser/Permissions").then((m) => m.layer)
