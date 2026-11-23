// Generated FFI declarations by scripts/gen-effect.mjs for EventLog. Do not edit.

///|
#module("effect/eventlog/EventGroup")
extern "js" fn ffi_event_group_is_event_group(u : @ffi.Js) -> Bool = "isEventGroup"

///|
#module("effect/eventlog/EventJournal")
extern "js" fn ffi_event_journal_make_remote_id_unsafe() -> RemoteId = "makeRemoteIdUnsafe"

///|
#module("effect/eventlog/EventJournal")
extern "js" fn ffi_entry_id_entry_id_order(
  self_ : EntryId,
  that : EntryId,
) -> Ordering = "EntryIdOrder"

///|
extern "js" fn ffi_opts_event_journal_options(msecs : @ffi.Js) -> @ffi.Js =
  #| (msecs) => {
  #|   const _o = {};
  #|   if (msecs !== undefined) _o["msecs"] = msecs;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/eventlog/EventJournal")
extern "js" fn ffi_event_journal_make_entry_id_unsafe(
  options : @ffi.Js,
) -> EntryId = "makeEntryIdUnsafe"

///|
#module("effect/eventlog/EventJournal")
extern "js" fn ffi_event_journal_entry_id_millis(entry_id : EntryId) -> Double = "entryIdMillis"

///|
extern "js" fn ffi_event_journal_layer_memory() -> @ffi.Js =
  #| () => import("effect/eventlog/EventJournal").then((m) => m.layerMemory)

///|
extern "js" fn ffi_opts_event_journal_options_2(database : @ffi.Js) -> @ffi.Js =
  #| (database) => {
  #|   const _o = {};
  #|   if (database !== undefined) _o["database"] = database;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/eventlog/EventJournal")
extern "js" fn ffi_event_journal_make_indexed_db(options : @ffi.Js) -> @ffi.Js = "makeIndexedDb"

///|
extern "js" fn ffi_opts_event_journal_options_3(database : @ffi.Js) -> @ffi.Js =
  #| (database) => {
  #|   const _o = {};
  #|   if (database !== undefined) _o["database"] = database;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/eventlog/EventJournal")
extern "js" fn ffi_event_journal_layer_indexed_db(options : @ffi.Js) -> @ffi.Js = "layerIndexedDb"

///|
extern "js" fn ffi_svc_registry_register_handler_unsafe(
  self_ : Registry,
  options : RegistryRegisterHandlerUnsafeOptions,
) -> @ffi.Js =
  #| (self_, options) => self_.registerHandlerUnsafe(options)

///|
extern "js" fn ffi_svc_registry_register_compaction(
  self_ : Registry,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.registerCompaction(options)

///|
extern "js" fn ffi_svc_registry_register_remote(
  self_ : Registry,
  remote : @ffi.Js,
) -> @ffi.Js =
  #| (self_, remote) => self_.registerRemote(remote)

///|
extern "js" fn ffi_svc_registry_handle_remote(
  self_ : Registry,
  handler : @ffi.Js,
) -> @ffi.Js =
  #| (self_, handler) => self_.handleRemote(handler)

///|
extern "js" fn ffi_svc_registry_register_reactivity(
  self_ : Registry,
  keys : @ffi.Js,
) -> @ffi.Js =
  #| (self_, keys) => self_.registerReactivity(keys)

///|
extern "js" fn ffi_layer_registry() -> @ffi.Js =
  #| () => import("effect/eventlog/EventLog").then((m) => m.layerRegistry)

///|
#module("effect/eventlog/EventLog")
extern "js" fn ffi_is_event_log_schema(u : @ffi.Js) -> Bool = "isEventLogSchema"

///|
extern "js" fn ffi_svc_current_store_id_to_string(
  self_ : CurrentStoreId,
) -> @ffi.Js =
  #| (self_) => self_.toString()

///|
extern "js" fn ffi_svc_current_store_id_char_at(
  self_ : CurrentStoreId,
  pos : Int32,
) -> @ffi.Js =
  #| (self_, pos) => self_.charAt(pos)

///|
extern "js" fn ffi_svc_current_store_id_char_code_at(
  self_ : CurrentStoreId,
  index : Int32,
) -> @ffi.Js =
  #| (self_, index) => self_.charCodeAt(index)

///|
extern "js" fn ffi_svc_current_store_id_index_of(
  self_ : CurrentStoreId,
  search_string : String,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.indexOf(searchString, position)

///|
extern "js" fn ffi_svc_current_store_id_last_index_of(
  self_ : CurrentStoreId,
  search_string : String,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.lastIndexOf(searchString, position)

///|
extern "js" fn ffi_svc_current_store_id_locale_compare(
  self_ : CurrentStoreId,
  that : String,
) -> @ffi.Js =
  #| (self_, that) => self_.localeCompare(that)

///|
extern "js" fn ffi_svc_current_store_id_match_(
  self_ : CurrentStoreId,
  regexp : CurrentStoreIdMatchRegexp,
) -> @ffi.Js =
  #| (self_, regexp) => self_.match(regexp)

///|
extern "js" fn ffi_svc_current_store_id_replace(
  self_ : CurrentStoreId,
  search_value : CurrentStoreIdReplaceSearchValue,
  replace_value : String,
) -> @ffi.Js =
  #| (self_, searchValue, replaceValue) => self_.replace(searchValue, replaceValue)

///|
extern "js" fn ffi_svc_current_store_id_search(
  self_ : CurrentStoreId,
  regexp : CurrentStoreIdSearchRegexp,
) -> @ffi.Js =
  #| (self_, regexp) => self_.search(regexp)

///|
extern "js" fn ffi_svc_current_store_id_slice(
  self_ : CurrentStoreId,
  start : @ffi.Js,
  end : @ffi.Js,
) -> @ffi.Js =
  #| (self_, start, end) => self_.slice(start, end)

///|
extern "js" fn ffi_svc_current_store_id_split(
  self_ : CurrentStoreId,
  separator : CurrentStoreIdSplitSeparator,
  limit : @ffi.Js,
) -> @ffi.Js =
  #| (self_, separator, limit) => self_.split(separator, limit)

///|
extern "js" fn ffi_svc_current_store_id_substring(
  self_ : CurrentStoreId,
  start : Int32,
  end : @ffi.Js,
) -> @ffi.Js =
  #| (self_, start, end) => self_.substring(start, end)

///|
extern "js" fn ffi_svc_current_store_id_to_lower_case(
  self_ : CurrentStoreId,
) -> @ffi.Js =
  #| (self_) => self_.toLowerCase()

///|
extern "js" fn ffi_svc_current_store_id_to_locale_lower_case(
  self_ : CurrentStoreId,
  locales : @ffi.Js,
) -> @ffi.Js =
  #| (self_, locales) => self_.toLocaleLowerCase(locales)

///|
extern "js" fn ffi_svc_current_store_id_to_upper_case(
  self_ : CurrentStoreId,
) -> @ffi.Js =
  #| (self_) => self_.toUpperCase()

///|
extern "js" fn ffi_svc_current_store_id_to_locale_upper_case(
  self_ : CurrentStoreId,
  locales : @ffi.Js,
) -> @ffi.Js =
  #| (self_, locales) => self_.toLocaleUpperCase(locales)

///|
extern "js" fn ffi_svc_current_store_id_trim(self_ : CurrentStoreId) -> @ffi.Js =
  #| (self_) => self_.trim()

///|
extern "js" fn ffi_svc_current_store_id_substr(
  self_ : CurrentStoreId,
  from : Int32,
  length : @ffi.Js,
) -> @ffi.Js =
  #| (self_, from, length) => self_.substr(from, length)

///|
extern "js" fn ffi_svc_current_store_id_value_of(
  self_ : CurrentStoreId,
) -> @ffi.Js =
  #| (self_) => self_.valueOf()

///|
extern "js" fn ffi_svc_current_store_id_code_point_at(
  self_ : CurrentStoreId,
  pos : Int32,
) -> @ffi.Js =
  #| (self_, pos) => self_.codePointAt(pos)

///|
extern "js" fn ffi_svc_current_store_id_includes(
  self_ : CurrentStoreId,
  search_string : String,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.includes(searchString, position)

///|
extern "js" fn ffi_svc_current_store_id_ends_with(
  self_ : CurrentStoreId,
  search_string : String,
  end_position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, endPosition) => self_.endsWith(searchString, endPosition)

///|
extern "js" fn ffi_svc_current_store_id_normalize(
  self_ : CurrentStoreId,
  form : String,
) -> @ffi.Js =
  #| (self_, form) => self_.normalize(form)

///|
extern "js" fn ffi_svc_current_store_id_repeat(
  self_ : CurrentStoreId,
  count : Int32,
) -> @ffi.Js =
  #| (self_, count) => self_.repeat(count)

///|
extern "js" fn ffi_svc_current_store_id_starts_with(
  self_ : CurrentStoreId,
  search_string : String,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.startsWith(searchString, position)

///|
extern "js" fn ffi_svc_current_store_id_anchor(
  self_ : CurrentStoreId,
  name : String,
) -> @ffi.Js =
  #| (self_, name) => self_.anchor(name)

///|
extern "js" fn ffi_svc_current_store_id_big(self_ : CurrentStoreId) -> @ffi.Js =
  #| (self_) => self_.big()

///|
extern "js" fn ffi_svc_current_store_id_blink(
  self_ : CurrentStoreId,
) -> @ffi.Js =
  #| (self_) => self_.blink()

///|
extern "js" fn ffi_svc_current_store_id_bold(self_ : CurrentStoreId) -> @ffi.Js =
  #| (self_) => self_.bold()

///|
extern "js" fn ffi_svc_current_store_id_fixed(
  self_ : CurrentStoreId,
) -> @ffi.Js =
  #| (self_) => self_.fixed()

///|
extern "js" fn ffi_svc_current_store_id_fontcolor(
  self_ : CurrentStoreId,
  color : String,
) -> @ffi.Js =
  #| (self_, color) => self_.fontcolor(color)

///|
extern "js" fn ffi_svc_current_store_id_fontsize(
  self_ : CurrentStoreId,
  size : Int32,
) -> @ffi.Js =
  #| (self_, size) => self_.fontsize(size)

///|
extern "js" fn ffi_svc_current_store_id_italics(
  self_ : CurrentStoreId,
) -> @ffi.Js =
  #| (self_) => self_.italics()

///|
extern "js" fn ffi_svc_current_store_id_link(
  self_ : CurrentStoreId,
  url : String,
) -> @ffi.Js =
  #| (self_, url) => self_.link(url)

///|
extern "js" fn ffi_svc_current_store_id_small(
  self_ : CurrentStoreId,
) -> @ffi.Js =
  #| (self_) => self_.small()

///|
extern "js" fn ffi_svc_current_store_id_strike(
  self_ : CurrentStoreId,
) -> @ffi.Js =
  #| (self_) => self_.strike()

///|
extern "js" fn ffi_svc_current_store_id_sub(self_ : CurrentStoreId) -> @ffi.Js =
  #| (self_) => self_.sub()

///|
extern "js" fn ffi_svc_current_store_id_sup(self_ : CurrentStoreId) -> @ffi.Js =
  #| (self_) => self_.sup()

///|
extern "js" fn ffi_svc_current_store_id_iterator_281474976710661(
  self_ : CurrentStoreId,
) -> @ffi.Js =
  #| (self_) => self_.__@iterator@281474976710661()

///|
extern "js" fn ffi_svc_current_store_id_pad_start(
  self_ : CurrentStoreId,
  target_length : Int32,
  pad_string : @ffi.Js,
) -> @ffi.Js =
  #| (self_, targetLength, padString) => self_.padStart(targetLength, padString)

///|
extern "js" fn ffi_svc_current_store_id_pad_end(
  self_ : CurrentStoreId,
  target_length : Int32,
  pad_string : @ffi.Js,
) -> @ffi.Js =
  #| (self_, targetLength, padString) => self_.padEnd(targetLength, padString)

///|
extern "js" fn ffi_svc_current_store_id_trim_end(
  self_ : CurrentStoreId,
) -> @ffi.Js =
  #| (self_) => self_.trimEnd()

///|
extern "js" fn ffi_svc_current_store_id_trim_start(
  self_ : CurrentStoreId,
) -> @ffi.Js =
  #| (self_) => self_.trimStart()

///|
extern "js" fn ffi_svc_current_store_id_trim_left(
  self_ : CurrentStoreId,
) -> @ffi.Js =
  #| (self_) => self_.trimLeft()

///|
extern "js" fn ffi_svc_current_store_id_trim_right(
  self_ : CurrentStoreId,
) -> @ffi.Js =
  #| (self_) => self_.trimRight()

///|
extern "js" fn ffi_svc_current_store_id_match_all(
  self_ : CurrentStoreId,
  regexp : RegExp,
) -> @ffi.Js =
  #| (self_, regexp) => self_.matchAll(regexp)

///|
extern "js" fn ffi_svc_current_store_id_replace_all(
  self_ : CurrentStoreId,
  search_value : CurrentStoreIdReplaceAllSearchValue,
  replace_value : String,
) -> @ffi.Js =
  #| (self_, searchValue, replaceValue) => self_.replaceAll(searchValue, replaceValue)

///|
extern "js" fn ffi_svc_current_store_id_at(
  self_ : CurrentStoreId,
  index : Int32,
) -> @ffi.Js =
  #| (self_, index) => self_.at(index)

///|
extern "js" fn ffi_svc_current_store_id_is_well_formed(
  self_ : CurrentStoreId,
) -> @ffi.Js =
  #| (self_) => self_.isWellFormed()

///|
extern "js" fn ffi_svc_current_store_id_to_well_formed(
  self_ : CurrentStoreId,
) -> @ffi.Js =
  #| (self_) => self_.toWellFormed()

///|
#module("effect/eventlog/EventLog")
extern "js" fn ffi_decode_identity_string(
  value : String,
) -> EventLogDecodeIdentityStringOut = "decodeIdentityString"

///|
#module("effect/eventlog/EventLog")
extern "js" fn ffi_encode_identity_string(
  identity : EventLogIdentity,
) -> String = "encodeIdentityString"

///|
#module("effect/eventlog/EventLog")
extern "js" fn ffi_group(group : @ffi.Js, f : EventLogF) -> @ffi.Js = "group"

///|
extern "js" fn ffi_opts_event_log_options(remote : @ffi.Js) -> @ffi.Js =
  #| (remote) => {
  #|   const _o = {};
  #|   if (remote !== undefined) _o["remote"] = remote;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/eventlog/EventLog")
extern "js" fn ffi_group_batch_compaction(
  group : @ffi.Js,
  effect : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "groupBatchCompaction"

///|
extern "js" fn ffi_opts_event_log_options_2(remote : @ffi.Js) -> @ffi.Js =
  #| (remote) => {
  #|   const _o = {};
  #|   if (remote !== undefined) _o["remote"] = remote;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/eventlog/EventLog")
extern "js" fn ffi_group_compaction(
  group : @ffi.Js,
  effect : EventLogEffect,
  options : @ffi.Js,
) -> @ffi.Js = "groupCompaction"

///|
#module("effect/eventlog/EventLog")
extern "js" fn ffi_group_reactivity(group : @ffi.Js, keys : @ffi.Js) -> @ffi.Js = "groupReactivity"

///|
#module("effect/eventlog/EventLog")
extern "js" fn ffi_make_replay_from_remote(
  options : EventLogOptions,
) -> EventLogMakeReplayFromRemoteOut = "makeReplayFromRemote"

///|
extern "js" fn ffi_layer_event_log() -> @ffi.Js =
  #| () => import("effect/eventlog/EventLog").then((m) => m.layerEventLog)

///|
#module("effect/eventlog/EventLog")
extern "js" fn ffi_layer(schema : EventLogSchema, layer : @ffi.Js) -> @ffi.Js = "layer"

///|
#module("effect/eventlog/EventLog")
extern "js" fn ffi_make_client(schema : EventLogSchema) -> @ffi.Js = "makeClient"

///|
extern "js" fn ffi_svc_event_log_encryption_encrypt(
  self_ : EventLogEncryption,
  identity : EventLogEncryptionEncryptIdentity,
  store_id : String,
  entries : FixedArray[@ffi.Js],
) -> @ffi.Js =
  #| (self_, identity, storeId, entries) => self_.encrypt(identity, storeId, entries)

///|
extern "js" fn ffi_svc_event_log_encryption_decrypt(
  self_ : EventLogEncryption,
  identity : EventLogEncryptionDecryptIdentity,
  store_id : String,
  batches : FixedArray[@ffi.Js],
) -> @ffi.Js =
  #| (self_, identity, storeId, batches) => self_.decrypt(identity, storeId, batches)

///|
extern "js" fn ffi_svc_event_log_encryption_sha256(
  self_ : EventLogEncryption,
  data : Bytes,
) -> @ffi.Js =
  #| (self_, data) => self_.sha256(data)

///|
extern "js" fn ffi_encryption_layer() -> @ffi.Js =
  #| () => import("effect/eventlog/EventLogEncryption").then((m) => m.layer)

///|
#module("effect/eventlog/EventLogEncryption")
extern "js" fn ffi_encryption_make_encryption_subtle(
  crypto : EventLogCrypto,
) -> @ffi.Js = "makeEncryptionSubtle"

///|
extern "js" fn ffi_encryption_layer_subtle() -> @ffi.Js =
  #| () => import("effect/eventlog/EventLogEncryption").then((m) => m.layerSubtle)

///|
extern "js" fn ffi_svc_event_log_remote_changes(
  self_ : EventLogRemote,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.changes(options)

///|
extern "js" fn ffi_svc_event_log_remote_write(
  self_ : EventLogRemote,
  options : EventLogRemoteWriteOptions,
) -> @ffi.Js =
  #| (self_, options) => self_.write(options)

///|
extern "js" fn ffi_svc_event_log_remote_when_authenticated(
  self_ : EventLogRemote,
  effect : @ffi.Js,
) -> @ffi.Js =
  #| (self_, effect) => self_.whenAuthenticated(effect)

///|
extern "js" fn ffi_opts_event_log_remote_client_event_log_authenticate_options(
  headers : @ffi.Js,
) -> @ffi.Js =
  #| (headers) => {
  #|   const _o = {};
  #|   if (headers !== undefined) _o["headers"] = headers;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_svc_event_log_remote_client_event_log_authenticate(
  self_ : EventLogRemoteClient,
  input : EventLogRemoteClientEventLogAuthenticateInput,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, input, options) => self_.EventLog.Authenticate(input, options)

///|
extern "js" fn ffi_opts_event_log_remote_client_event_log_changes_options(
  stream_buffer_size : @ffi.Js,
  headers : @ffi.Js,
) -> @ffi.Js =
  #| (streamBufferSize, headers) => {
  #|   const _o = {};
  #|   if (streamBufferSize !== undefined) _o["streamBufferSize"] = streamBufferSize;
  #|   if (headers !== undefined) _o["headers"] = headers;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_svc_event_log_remote_client_event_log_changes(
  self_ : EventLogRemoteClient,
  input : EventLogRemoteClientEventLogChangesInput,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, input, options) => self_.EventLog.Changes(input, options)

///|
extern "js" fn ffi_opts_event_log_remote_client_event_log_hello_options(
  headers : @ffi.Js,
) -> @ffi.Js =
  #| (headers) => {
  #|   const _o = {};
  #|   if (headers !== undefined) _o["headers"] = headers;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_svc_event_log_remote_client_event_log_hello(
  self_ : EventLogRemoteClient,
  input : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, input, options) => self_.EventLog.Hello(input, options)

///|
extern "js" fn ffi_opts_event_log_remote_client_event_log_write_chunked_options(
  headers : @ffi.Js,
) -> @ffi.Js =
  #| (headers) => {
  #|   const _o = {};
  #|   if (headers !== undefined) _o["headers"] = headers;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_svc_event_log_remote_client_event_log_write_chunked(
  self_ : EventLogRemoteClient,
  input : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, input, options) => self_.EventLog.WriteChunked(input, options)

///|
extern "js" fn ffi_opts_event_log_remote_client_event_log_write_single_options(
  headers : @ffi.Js,
) -> @ffi.Js =
  #| (headers) => {
  #|   const _o = {};
  #|   if (headers !== undefined) _o["headers"] = headers;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_svc_event_log_remote_client_event_log_write_single(
  self_ : EventLogRemoteClient,
  input : EventLogRemoteClientEventLogWriteSingleInput,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, input, options) => self_.EventLog.WriteSingle(input, options)

///|
#module("effect/eventlog/EventLogRemote")
extern "js" fn ffi_remote_make_with(options : EventLogRemoteOptions) -> @ffi.Js = "makeWith"

///|
extern "js" fn ffi_opts_event_log_remote_options(
  compaction : @ffi.Js,
) -> @ffi.Js =
  #| (compaction) => {
  #|   const _o = {};
  #|   if (compaction !== undefined) _o["compaction"] = compaction;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/eventlog/EventLogRemote")
extern "js" fn ffi_remote_make_encrypted_with(options : @ffi.Js) -> @ffi.Js = "makeEncryptedWith"

///|
extern "js" fn ffi_opts_event_log_remote_options_2(
  compaction : @ffi.Js,
) -> @ffi.Js =
  #| (compaction) => {
  #|   const _o = {};
  #|   if (compaction !== undefined) _o["compaction"] = compaction;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/eventlog/EventLogRemote")
extern "js" fn ffi_remote_layer_encrypted_with(options : @ffi.Js) -> @ffi.Js = "layerEncryptedWith"

///|
extern "js" fn ffi_remote_layer_encrypted() -> @ffi.Js =
  #| () => import("effect/eventlog/EventLogRemote").then((m) => m.layerEncrypted)

///|
extern "js" fn ffi_remote_layer_unencrypted() -> @ffi.Js =
  #| () => import("effect/eventlog/EventLogRemote").then((m) => m.layerUnencrypted)

///|
extern "js" fn ffi_server_layer_auth_middleware() -> @ffi.Js =
  #| () => import("effect/eventlog/EventLogServer").then((m) => m.layerAuthMiddleware)

///|
#module("effect/eventlog/EventLogServer")
extern "js" fn ffi_server_layer_rpc_handlers(options : @ffi.Js) -> @ffi.Js = "layerRpcHandlers"

///|
extern "js" fn ffi_svc_chunked_message_state_clear(
  self_ : ChunkedMessageState,
) -> @ffi.Js =
  #| (self_) => self_.clear()

///|
extern "js" fn ffi_svc_chunked_message_state_delete_(
  self_ : ChunkedMessageState,
  key : Int32,
) -> @ffi.Js =
  #| (self_, key) => self_.delete(key)

///|
extern "js" fn ffi_svc_chunked_message_state_for_each(
  self_ : ChunkedMessageState,
  callbackfn : ChunkedMessageStateForEachCallbackfn,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, callbackfn, thisArg) => self_.forEach(callbackfn, thisArg)

///|
extern "js" fn ffi_svc_chunked_message_state_get(
  self_ : ChunkedMessageState,
  key : Int32,
) -> @ffi.Js =
  #| (self_, key) => self_.get(key)

///|
extern "js" fn ffi_svc_chunked_message_state_has(
  self_ : ChunkedMessageState,
  key : Int32,
) -> @ffi.Js =
  #| (self_, key) => self_.has(key)

///|
extern "js" fn ffi_svc_chunked_message_state_set(
  self_ : ChunkedMessageState,
  key : Int32,
  value : ChunkedMessageStateSetValue,
) -> @ffi.Js =
  #| (self_, key, value) => self_.set(key, value)

///|
extern "js" fn ffi_svc_chunked_message_state_iterator_281474976710661(
  self_ : ChunkedMessageState,
) -> @ffi.Js =
  #| (self_) => self_.__@iterator@281474976710661()

///|
extern "js" fn ffi_svc_chunked_message_state_entries(
  self_ : ChunkedMessageState,
) -> @ffi.Js =
  #| (self_) => self_.entries()

///|
extern "js" fn ffi_svc_chunked_message_state_keys(
  self_ : ChunkedMessageState,
) -> @ffi.Js =
  #| (self_) => self_.keys()

///|
extern "js" fn ffi_svc_chunked_message_state_values(
  self_ : ChunkedMessageState,
) -> @ffi.Js =
  #| (self_) => self_.values()

///|
extern "js" fn ffi_svc_chunked_message_state_get_or_insert(
  self_ : ChunkedMessageState,
  key : Int32,
  default_value : ChunkedMessageStateGetOrInsertDefaultValue,
) -> @ffi.Js =
  #| (self_, key, defaultValue) => self_.getOrInsert(key, defaultValue)

///|
extern "js" fn ffi_svc_chunked_message_state_get_or_insert_computed(
  self_ : ChunkedMessageState,
  key : Int32,
  callback : ChunkedMessageStateGetOrInsertComputedCallback,
) -> @ffi.Js =
  #| (self_, key, callback) => self_.getOrInsertComputed(key, callback)

///|
extern "js" fn ffi_svc_authenticated_identities_add(
  self_ : AuthenticatedIdentities,
  value : String,
) -> @ffi.Js =
  #| (self_, value) => self_.add(value)

///|
extern "js" fn ffi_svc_authenticated_identities_clear(
  self_ : AuthenticatedIdentities,
) -> @ffi.Js =
  #| (self_) => self_.clear()

///|
extern "js" fn ffi_svc_authenticated_identities_delete_(
  self_ : AuthenticatedIdentities,
  value : String,
) -> @ffi.Js =
  #| (self_, value) => self_.delete(value)

///|
extern "js" fn ffi_svc_authenticated_identities_for_each(
  self_ : AuthenticatedIdentities,
  callbackfn : AuthenticatedIdentitiesForEachCallbackfn,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, callbackfn, thisArg) => self_.forEach(callbackfn, thisArg)

///|
extern "js" fn ffi_svc_authenticated_identities_has(
  self_ : AuthenticatedIdentities,
  value : String,
) -> @ffi.Js =
  #| (self_, value) => self_.has(value)

///|
extern "js" fn ffi_svc_authenticated_identities_iterator_281474976710661(
  self_ : AuthenticatedIdentities,
) -> @ffi.Js =
  #| (self_) => self_.__@iterator@281474976710661()

///|
extern "js" fn ffi_svc_authenticated_identities_entries(
  self_ : AuthenticatedIdentities,
) -> @ffi.Js =
  #| (self_) => self_.entries()

///|
extern "js" fn ffi_svc_authenticated_identities_keys(
  self_ : AuthenticatedIdentities,
) -> @ffi.Js =
  #| (self_) => self_.keys()

///|
extern "js" fn ffi_svc_authenticated_identities_values(
  self_ : AuthenticatedIdentities,
) -> @ffi.Js =
  #| (self_) => self_.values()

///|
extern "js" fn ffi_svc_authenticated_identities_union(
  self_ : AuthenticatedIdentities,
  other : ReadonlySetLike,
) -> @ffi.Js =
  #| (self_, other) => self_.union(other)

///|
extern "js" fn ffi_svc_authenticated_identities_intersection(
  self_ : AuthenticatedIdentities,
  other : ReadonlySetLike,
) -> @ffi.Js =
  #| (self_, other) => self_.intersection(other)

///|
extern "js" fn ffi_svc_authenticated_identities_difference(
  self_ : AuthenticatedIdentities,
  other : ReadonlySetLike,
) -> @ffi.Js =
  #| (self_, other) => self_.difference(other)

///|
extern "js" fn ffi_svc_authenticated_identities_symmetric_difference(
  self_ : AuthenticatedIdentities,
  other : ReadonlySetLike,
) -> @ffi.Js =
  #| (self_, other) => self_.symmetricDifference(other)

///|
extern "js" fn ffi_svc_authenticated_identities_is_subset_of(
  self_ : AuthenticatedIdentities,
  other : ReadonlySetLike,
) -> @ffi.Js =
  #| (self_, other) => self_.isSubsetOf(other)

///|
extern "js" fn ffi_svc_authenticated_identities_is_superset_of(
  self_ : AuthenticatedIdentities,
  other : ReadonlySetLike,
) -> @ffi.Js =
  #| (self_, other) => self_.isSupersetOf(other)

///|
extern "js" fn ffi_svc_authenticated_identities_is_disjoint_from(
  self_ : AuthenticatedIdentities,
  other : ReadonlySetLike,
) -> @ffi.Js =
  #| (self_, other) => self_.isDisjointFrom(other)

///|
extern "js" fn ffi_server_encrypted_layer_rpc_handlers() -> @ffi.Js =
  #| () => import("effect/eventlog/EventLogServerEncrypted").then((m) => m.layerRpcHandlers)

///|
extern "js" fn ffi_server_encrypted_layer() -> @ffi.Js =
  #| () => import("effect/eventlog/EventLogServerEncrypted").then((m) => m.layer)

///|
extern "js" fn ffi_svc_storage_get_or_create_session_auth_binding(
  self_ : Storage,
  public_key : String,
  signing_public_key : Bytes,
) -> @ffi.Js =
  #| (self_, publicKey, signingPublicKey) => self_.getOrCreateSessionAuthBinding(publicKey, signingPublicKey)

///|
extern "js" fn ffi_svc_storage_write(
  self_ : Storage,
  public_key : String,
  store_id : StoreId,
  batches : FixedArray[@ffi.Js],
) -> @ffi.Js =
  #| (self_, publicKey, storeId, batches) => self_.write(publicKey, storeId, batches)

///|
extern "js" fn ffi_svc_storage_entry_sequences(
  self_ : Storage,
  public_key : String,
  store_id : StoreId,
  entry_ids : FixedArray[@ffi.Js],
) -> @ffi.Js =
  #| (self_, publicKey, storeId, entryIds) => self_.entrySequences(publicKey, storeId, entryIds)

///|
extern "js" fn ffi_svc_storage_changes(
  self_ : Storage,
  public_key : String,
  store_id : StoreId,
  start_sequence : Int32,
) -> @ffi.Js =
  #| (self_, publicKey, storeId, startSequence) => self_.changes(publicKey, storeId, startSequence)

///|
extern "js" fn ffi_opts_event_log_server_encrypted_options(
  grace : @ffi.Js,
  lag : @ffi.Js,
  stage_ttl : @ffi.Js,
  threshold_floor : @ffi.Js,
  sweep_interval : @ffi.Js,
) -> @ffi.Js =
  #| (grace, lag, stageTtl, thresholdFloor, sweepInterval) => {
  #|   const _o = {};
  #|   if (grace !== undefined) _o["grace"] = grace;
  #|   if (lag !== undefined) _o["lag"] = lag;
  #|   if (stageTtl !== undefined) _o["stageTtl"] = stageTtl;
  #|   if (thresholdFloor !== undefined) _o["thresholdFloor"] = thresholdFloor;
  #|   if (sweepInterval !== undefined) _o["sweepInterval"] = sweepInterval;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/eventlog/EventLogServerEncrypted")
extern "js" fn ffi_server_encrypted_make_compaction_config(
  options : @ffi.Js,
) -> @ffi.Js = "makeCompactionConfig"

///|
#module("effect/eventlog/EventLogServerEncrypted")
extern "js" fn ffi_server_encrypted_make_storage_memory_with(
  options : @ffi.Js,
) -> @ffi.Js = "makeStorageMemoryWith"

///|
extern "js" fn ffi_server_encrypted_layer_storage_memory() -> @ffi.Js =
  #| () => import("effect/eventlog/EventLogServerEncrypted").then((m) => m.layerStorageMemory)

///|
#module("effect/eventlog/EventLogServerEncrypted")
extern "js" fn ffi_server_encrypted_layer_storage_memory_with(
  options : @ffi.Js,
) -> @ffi.Js = "layerStorageMemoryWith"

///|
extern "js" fn ffi_svc_event_log_server_unencrypted_make_write(
  self_ : EventLogServerUnencrypted,
  schema : EventLogSchema,
) -> @ffi.Js =
  #| (self_, schema) => self_.makeWrite(schema)

///|
#module("effect/eventlog/EventLogServerUnencrypted")
extern "js" fn ffi_server_unencrypted_make_write(
  schema : EventLogSchema,
) -> @ffi.Js = "makeWrite"

///|
extern "js" fn ffi_server_unencrypted_layer_rpc_handlers() -> @ffi.Js =
  #| () => import("effect/eventlog/EventLogServerUnencrypted").then((m) => m.layerRpcHandlers)

///|
extern "js" fn ffi_svc_event_log_server_authorization_authorize_write(
  self_ : EventLogServerAuthorization,
  options : EventLogServerAuthorizationAuthorizeWriteOptions,
) -> @ffi.Js =
  #| (self_, options) => self_.authorizeWrite(options)

///|
extern "js" fn ffi_svc_event_log_server_authorization_authorize_read(
  self_ : EventLogServerAuthorization,
  options : EventLogServerAuthorizationAuthorizeReadOptions,
) -> @ffi.Js =
  #| (self_, options) => self_.authorizeRead(options)

///|
extern "js" fn ffi_svc_event_log_server_authorization_authorize_identity(
  self_ : EventLogServerAuthorization,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.authorizeIdentity(options)

///|
extern "js" fn ffi_svc_store_mapping_resolve(
  self_ : StoreMapping,
  options : StoreMappingResolveOptions,
) -> @ffi.Js =
  #| (self_, options) => self_.resolve(options)

///|
extern "js" fn ffi_svc_store_mapping_has_store(
  self_ : StoreMapping,
  options : StoreMappingHasStoreOptions,
) -> @ffi.Js =
  #| (self_, options) => self_.hasStore(options)

///|
#module("effect/eventlog/EventLogServerUnencrypted")
extern "js" fn ffi_server_unencrypted_layer_store_mapping_static(
  options : EventLogServerUnencryptedOptions,
) -> @ffi.Js = "layerStoreMappingStatic"

///|
#module("effect/eventlog/EventLogServerUnencrypted")
extern "js" fn ffi_server_unencrypted_compact_backlog(
  options : EventLogServerUnencryptedOptions,
) -> @ffi.Js = "compactBacklog"

///|
extern "js" fn ffi_server_unencrypted_layer_storage_memory() -> @ffi.Js =
  #| () => import("effect/eventlog/EventLogServerUnencrypted").then((m) => m.layerStorageMemory)

///|
extern "js" fn ffi_server_unencrypted_layer_server() -> @ffi.Js =
  #| () => import("effect/eventlog/EventLogServerUnencrypted").then((m) => m.layerServer)

///|
#module("effect/eventlog/EventLogServerUnencrypted")
extern "js" fn ffi_server_unencrypted_layer(
  schema : EventLogSchema,
  layer : @ffi.Js,
) -> @ffi.Js = "layer"

///|
#module("effect/eventlog/EventLogServerUnencrypted")
extern "js" fn ffi_server_unencrypted_layer_no_rpc_server(
  schema : EventLogSchema,
  layer : @ffi.Js,
) -> @ffi.Js = "layerNoRpcServer"

///|
#module("effect/eventlog/EventLogSessionAuth")
extern "js" fn ffi_session_auth_encode_session_auth_payload(
  payload : SessionAuthPayload,
) -> @ffi.Js = "encodeSessionAuthPayload"

///|
#module("effect/eventlog/EventLogSessionAuth")
extern "js" fn ffi_session_auth_decode_session_auth_payload(
  payload : Bytes,
) -> @ffi.Js = "decodeSessionAuthPayload"

///|
#module("effect/eventlog/EventLogSessionAuth")
extern "js" fn ffi_session_auth_sign_session_auth_payload_bytes(
  options : EventLogSessionAuthOptions,
) -> @ffi.Js = "signSessionAuthPayloadBytes"

///|
#module("effect/eventlog/EventLogSessionAuth")
extern "js" fn ffi_session_auth_verify_session_auth_payload_bytes(
  options : EventLogSessionAuthOptions,
) -> @ffi.Js = "verifySessionAuthPayloadBytes"

///|
#module("effect/eventlog/EventLogSessionAuth")
extern "js" fn ffi_session_auth_sign_session_auth_payload(
  options : EventLogSessionAuthOptions,
) -> @ffi.Js = "signSessionAuthPayload"

///|
#module("effect/eventlog/EventLogSessionAuth")
extern "js" fn ffi_session_auth_verify_session_auth_payload(
  options : EventLogSessionAuthOptions,
) -> @ffi.Js = "verifySessionAuthPayload"

///|
#module("effect/eventlog/EventLogSessionAuth")
extern "js" fn ffi_session_auth_verify_session_authenticate_request(
  options : EventLogSessionAuthOptions,
) -> @ffi.Js = "verifySessionAuthenticateRequest"

///|
#module("effect/eventlog/EventLogSessionAuth")
extern "js" fn ffi_session_auth_derive_signing_public_key(
  identity : EventLogSessionAuthIdentity,
) -> @ffi.Js = "deriveSigningPublicKey"

///|
extern "js" fn ffi_opts_sql_event_journal_options(
  entry_table : @ffi.Js,
  remotes_table : @ffi.Js,
  remote_cursors_table : @ffi.Js,
) -> @ffi.Js =
  #| (entryTable, remotesTable, remoteCursorsTable) => {
  #|   const _o = {};
  #|   if (entryTable !== undefined) _o["entryTable"] = entryTable;
  #|   if (remotesTable !== undefined) _o["remotesTable"] = remotesTable;
  #|   if (remoteCursorsTable !== undefined) _o["remoteCursorsTable"] = remoteCursorsTable;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/eventlog/SqlEventJournal")
extern "js" fn ffi_sql_event_journal_make(options : @ffi.Js) -> @ffi.Js = "make"

///|
extern "js" fn ffi_opts_sql_event_journal_options_2(
  entry_table : @ffi.Js,
  remotes_table : @ffi.Js,
  remote_cursors_table : @ffi.Js,
) -> @ffi.Js =
  #| (entryTable, remotesTable, remoteCursorsTable) => {
  #|   const _o = {};
  #|   if (entryTable !== undefined) _o["entryTable"] = entryTable;
  #|   if (remotesTable !== undefined) _o["remotesTable"] = remotesTable;
  #|   if (remoteCursorsTable !== undefined) _o["remoteCursorsTable"] = remoteCursorsTable;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/eventlog/SqlEventJournal")
extern "js" fn ffi_sql_event_journal_layer(options : @ffi.Js) -> @ffi.Js = "layer"

///|
extern "js" fn ffi_opts_sql_event_log_server_encrypted_options(
  entry_table_prefix : @ffi.Js,
  remote_id_table : @ffi.Js,
) -> @ffi.Js =
  #| (entryTablePrefix, remoteIdTable) => {
  #|   const _o = {};
  #|   if (entryTablePrefix !== undefined) _o["entryTablePrefix"] = entryTablePrefix;
  #|   if (remoteIdTable !== undefined) _o["remoteIdTable"] = remoteIdTable;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/eventlog/SqlEventLogServerEncrypted")
extern "js" fn ffi_sql_event_log_server_encrypted_make_storage(
  options : @ffi.Js,
) -> @ffi.Js = "makeStorage"

///|
extern "js" fn ffi_opts_sql_event_log_server_encrypted_options_2(
  entry_table_prefix : @ffi.Js,
  remote_id_table : @ffi.Js,
) -> @ffi.Js =
  #| (entryTablePrefix, remoteIdTable) => {
  #|   const _o = {};
  #|   if (entryTablePrefix !== undefined) _o["entryTablePrefix"] = entryTablePrefix;
  #|   if (remoteIdTable !== undefined) _o["remoteIdTable"] = remoteIdTable;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/eventlog/SqlEventLogServerEncrypted")
extern "js" fn ffi_sql_event_log_server_encrypted_layer_storage(
  options : @ffi.Js,
) -> @ffi.Js = "layerStorage"

///|
extern "js" fn ffi_opts_sql_event_log_server_encrypted_options_3(
  entry_table_prefix : @ffi.Js,
  remote_id_table : @ffi.Js,
) -> @ffi.Js =
  #| (entryTablePrefix, remoteIdTable) => {
  #|   const _o = {};
  #|   if (entryTablePrefix !== undefined) _o["entryTablePrefix"] = entryTablePrefix;
  #|   if (remoteIdTable !== undefined) _o["remoteIdTable"] = remoteIdTable;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/eventlog/SqlEventLogServerEncrypted")
extern "js" fn ffi_sql_event_log_server_encrypted_layer_storage_subtle(
  options : @ffi.Js,
) -> @ffi.Js = "layerStorageSubtle"

///|
extern "js" fn ffi_opts_sql_event_log_server_unencrypted_options(
  entry_table_prefix : @ffi.Js,
  remote_id_table : @ffi.Js,
  insert_batch_size : @ffi.Js,
) -> @ffi.Js =
  #| (entryTablePrefix, remoteIdTable, insertBatchSize) => {
  #|   const _o = {};
  #|   if (entryTablePrefix !== undefined) _o["entryTablePrefix"] = entryTablePrefix;
  #|   if (remoteIdTable !== undefined) _o["remoteIdTable"] = remoteIdTable;
  #|   if (insertBatchSize !== undefined) _o["insertBatchSize"] = insertBatchSize;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/eventlog/SqlEventLogServerUnencrypted")
extern "js" fn ffi_sql_event_log_server_unencrypted_make_storage(
  options : @ffi.Js,
) -> @ffi.Js = "makeStorage"

///|
extern "js" fn ffi_opts_sql_event_log_server_unencrypted_options_2(
  entry_table_prefix : @ffi.Js,
  remote_id_table : @ffi.Js,
  insert_batch_size : @ffi.Js,
) -> @ffi.Js =
  #| (entryTablePrefix, remoteIdTable, insertBatchSize) => {
  #|   const _o = {};
  #|   if (entryTablePrefix !== undefined) _o["entryTablePrefix"] = entryTablePrefix;
  #|   if (remoteIdTable !== undefined) _o["remoteIdTable"] = remoteIdTable;
  #|   if (insertBatchSize !== undefined) _o["insertBatchSize"] = insertBatchSize;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/eventlog/SqlEventLogServerUnencrypted")
extern "js" fn ffi_sql_event_log_server_unencrypted_layer_storage(
  options : @ffi.Js,
) -> @ffi.Js = "layerStorage"
