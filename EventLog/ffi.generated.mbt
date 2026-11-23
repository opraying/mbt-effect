// Generated FFI declarations by scripts/gen-effect.mjs for EventLog. Do not edit.

///|
#module("effect/eventlog/EventGroup")
extern "js" fn ffi_event_group_is_event_group(u : @ffi.Js) -> @ffi.Js = "isEventGroup"

///|
#module("effect/eventlog/EventJournal")
extern "js" fn ffi_event_journal_make_remote_id_unsafe() -> @ffi.Js = "makeRemoteIdUnsafe"

///|
#module("effect/eventlog/EventJournal")
extern "js" fn ffi_event_journal_entry_id_order(
  self_ : @ffi.Js,
  that : @ffi.Js,
) -> @ffi.Js = "EntryIdOrder"

///|
#module("effect/eventlog/EventJournal")
extern "js" fn ffi_event_journal_make_entry_id_unsafe(
  options : @ffi.Js,
) -> @ffi.Js = "makeEntryIdUnsafe"

///|
#module("effect/eventlog/EventJournal")
extern "js" fn ffi_event_journal_entry_id_millis(entry_id : @ffi.Js) -> @ffi.Js = "entryIdMillis"

///|
extern "js" fn ffi_event_journal_layer_memory() -> @ffi.Js =
  #| () => import("effect/eventlog/EventJournal").then((m) => m.layerMemory)

///|
#module("effect/eventlog/EventJournal")
extern "js" fn ffi_event_journal_make_indexed_db(options : @ffi.Js) -> @ffi.Js = "makeIndexedDb"

///|
#module("effect/eventlog/EventJournal")
extern "js" fn ffi_event_journal_layer_indexed_db(options : @ffi.Js) -> @ffi.Js = "layerIndexedDb"

///|
extern "js" fn ffi_svc_registry_register_handler_unsafe(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.registerHandlerUnsafe(options)

///|
extern "js" fn ffi_svc_registry_register_compaction(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.registerCompaction(options)

///|
extern "js" fn ffi_svc_registry_register_remote(
  self_ : @ffi.Js,
  remote : @ffi.Js,
) -> @ffi.Js =
  #| (self_, remote) => self_.registerRemote(remote)

///|
extern "js" fn ffi_svc_registry_handle_remote(
  self_ : @ffi.Js,
  handler : @ffi.Js,
) -> @ffi.Js =
  #| (self_, handler) => self_.handleRemote(handler)

///|
extern "js" fn ffi_svc_registry_register_reactivity(
  self_ : @ffi.Js,
  keys : @ffi.Js,
) -> @ffi.Js =
  #| (self_, keys) => self_.registerReactivity(keys)

///|
extern "js" fn ffi_layer_registry() -> @ffi.Js =
  #| () => import("effect/eventlog/EventLog").then((m) => m.layerRegistry)

///|
#module("effect/eventlog/EventLog")
extern "js" fn ffi_is_event_log_schema(u : @ffi.Js) -> @ffi.Js = "isEventLogSchema"

///|
extern "js" fn ffi_svc_current_store_id_to_string(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.toString()

///|
extern "js" fn ffi_svc_current_store_id_char_at(
  self_ : @ffi.Js,
  pos : @ffi.Js,
) -> @ffi.Js =
  #| (self_, pos) => self_.charAt(pos)

///|
extern "js" fn ffi_svc_current_store_id_char_code_at(
  self_ : @ffi.Js,
  index : @ffi.Js,
) -> @ffi.Js =
  #| (self_, index) => self_.charCodeAt(index)

///|
extern "js" fn ffi_svc_current_store_id_index_of(
  self_ : @ffi.Js,
  search_string : @ffi.Js,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.indexOf(searchString, position)

///|
extern "js" fn ffi_svc_current_store_id_last_index_of(
  self_ : @ffi.Js,
  search_string : @ffi.Js,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.lastIndexOf(searchString, position)

///|
extern "js" fn ffi_svc_current_store_id_locale_compare(
  self_ : @ffi.Js,
  that : @ffi.Js,
) -> @ffi.Js =
  #| (self_, that) => self_.localeCompare(that)

///|
extern "js" fn ffi_svc_current_store_id_match_(
  self_ : @ffi.Js,
  regexp : @ffi.Js,
) -> @ffi.Js =
  #| (self_, regexp) => self_.match(regexp)

///|
extern "js" fn ffi_svc_current_store_id_replace(
  self_ : @ffi.Js,
  search_value : @ffi.Js,
  replace_value : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchValue, replaceValue) => self_.replace(searchValue, replaceValue)

///|
extern "js" fn ffi_svc_current_store_id_search(
  self_ : @ffi.Js,
  regexp : @ffi.Js,
) -> @ffi.Js =
  #| (self_, regexp) => self_.search(regexp)

///|
extern "js" fn ffi_svc_current_store_id_slice(
  self_ : @ffi.Js,
  start : @ffi.Js,
  end : @ffi.Js,
) -> @ffi.Js =
  #| (self_, start, end) => self_.slice(start, end)

///|
extern "js" fn ffi_svc_current_store_id_split(
  self_ : @ffi.Js,
  separator : @ffi.Js,
  limit : @ffi.Js,
) -> @ffi.Js =
  #| (self_, separator, limit) => self_.split(separator, limit)

///|
extern "js" fn ffi_svc_current_store_id_substring(
  self_ : @ffi.Js,
  start : @ffi.Js,
  end : @ffi.Js,
) -> @ffi.Js =
  #| (self_, start, end) => self_.substring(start, end)

///|
extern "js" fn ffi_svc_current_store_id_to_lower_case(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.toLowerCase()

///|
extern "js" fn ffi_svc_current_store_id_to_locale_lower_case(
  self_ : @ffi.Js,
  locales : @ffi.Js,
) -> @ffi.Js =
  #| (self_, locales) => self_.toLocaleLowerCase(locales)

///|
extern "js" fn ffi_svc_current_store_id_to_upper_case(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.toUpperCase()

///|
extern "js" fn ffi_svc_current_store_id_to_locale_upper_case(
  self_ : @ffi.Js,
  locales : @ffi.Js,
) -> @ffi.Js =
  #| (self_, locales) => self_.toLocaleUpperCase(locales)

///|
extern "js" fn ffi_svc_current_store_id_trim(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.trim()

///|
extern "js" fn ffi_svc_current_store_id_substr(
  self_ : @ffi.Js,
  from : @ffi.Js,
  length : @ffi.Js,
) -> @ffi.Js =
  #| (self_, from, length) => self_.substr(from, length)

///|
extern "js" fn ffi_svc_current_store_id_value_of(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.valueOf()

///|
extern "js" fn ffi_svc_current_store_id_code_point_at(
  self_ : @ffi.Js,
  pos : @ffi.Js,
) -> @ffi.Js =
  #| (self_, pos) => self_.codePointAt(pos)

///|
extern "js" fn ffi_svc_current_store_id_includes(
  self_ : @ffi.Js,
  search_string : @ffi.Js,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.includes(searchString, position)

///|
extern "js" fn ffi_svc_current_store_id_ends_with(
  self_ : @ffi.Js,
  search_string : @ffi.Js,
  end_position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, endPosition) => self_.endsWith(searchString, endPosition)

///|
extern "js" fn ffi_svc_current_store_id_normalize(
  self_ : @ffi.Js,
  form : @ffi.Js,
) -> @ffi.Js =
  #| (self_, form) => self_.normalize(form)

///|
extern "js" fn ffi_svc_current_store_id_repeat(
  self_ : @ffi.Js,
  count : @ffi.Js,
) -> @ffi.Js =
  #| (self_, count) => self_.repeat(count)

///|
extern "js" fn ffi_svc_current_store_id_starts_with(
  self_ : @ffi.Js,
  search_string : @ffi.Js,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.startsWith(searchString, position)

///|
extern "js" fn ffi_svc_current_store_id_anchor(
  self_ : @ffi.Js,
  name : @ffi.Js,
) -> @ffi.Js =
  #| (self_, name) => self_.anchor(name)

///|
extern "js" fn ffi_svc_current_store_id_big(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.big()

///|
extern "js" fn ffi_svc_current_store_id_blink(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.blink()

///|
extern "js" fn ffi_svc_current_store_id_bold(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.bold()

///|
extern "js" fn ffi_svc_current_store_id_fixed(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.fixed()

///|
extern "js" fn ffi_svc_current_store_id_fontcolor(
  self_ : @ffi.Js,
  color : @ffi.Js,
) -> @ffi.Js =
  #| (self_, color) => self_.fontcolor(color)

///|
extern "js" fn ffi_svc_current_store_id_fontsize(
  self_ : @ffi.Js,
  size : @ffi.Js,
) -> @ffi.Js =
  #| (self_, size) => self_.fontsize(size)

///|
extern "js" fn ffi_svc_current_store_id_italics(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.italics()

///|
extern "js" fn ffi_svc_current_store_id_link(
  self_ : @ffi.Js,
  url : @ffi.Js,
) -> @ffi.Js =
  #| (self_, url) => self_.link(url)

///|
extern "js" fn ffi_svc_current_store_id_small(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.small()

///|
extern "js" fn ffi_svc_current_store_id_strike(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.strike()

///|
extern "js" fn ffi_svc_current_store_id_sub(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.sub()

///|
extern "js" fn ffi_svc_current_store_id_sup(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.sup()

///|
extern "js" fn ffi_svc_current_store_id_iterator_281474976710661(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.__@iterator@281474976710661()

///|
extern "js" fn ffi_svc_current_store_id_pad_start(
  self_ : @ffi.Js,
  target_length : @ffi.Js,
  pad_string : @ffi.Js,
) -> @ffi.Js =
  #| (self_, targetLength, padString) => self_.padStart(targetLength, padString)

///|
extern "js" fn ffi_svc_current_store_id_pad_end(
  self_ : @ffi.Js,
  target_length : @ffi.Js,
  pad_string : @ffi.Js,
) -> @ffi.Js =
  #| (self_, targetLength, padString) => self_.padEnd(targetLength, padString)

///|
extern "js" fn ffi_svc_current_store_id_trim_end(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.trimEnd()

///|
extern "js" fn ffi_svc_current_store_id_trim_start(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.trimStart()

///|
extern "js" fn ffi_svc_current_store_id_trim_left(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.trimLeft()

///|
extern "js" fn ffi_svc_current_store_id_trim_right(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.trimRight()

///|
extern "js" fn ffi_svc_current_store_id_match_all(
  self_ : @ffi.Js,
  regexp : @ffi.Js,
) -> @ffi.Js =
  #| (self_, regexp) => self_.matchAll(regexp)

///|
extern "js" fn ffi_svc_current_store_id_replace_all(
  self_ : @ffi.Js,
  search_value : @ffi.Js,
  replace_value : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchValue, replaceValue) => self_.replaceAll(searchValue, replaceValue)

///|
extern "js" fn ffi_svc_current_store_id_at(
  self_ : @ffi.Js,
  index : @ffi.Js,
) -> @ffi.Js =
  #| (self_, index) => self_.at(index)

///|
extern "js" fn ffi_svc_current_store_id_is_well_formed(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.isWellFormed()

///|
extern "js" fn ffi_svc_current_store_id_to_well_formed(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.toWellFormed()

///|
#module("effect/eventlog/EventLog")
extern "js" fn ffi_decode_identity_string(value : @ffi.Js) -> @ffi.Js = "decodeIdentityString"

///|
#module("effect/eventlog/EventLog")
extern "js" fn ffi_encode_identity_string(identity : @ffi.Js) -> @ffi.Js = "encodeIdentityString"

///|
#module("effect/eventlog/EventLog")
extern "js" fn ffi_group(group : @ffi.Js, f : @ffi.Js) -> @ffi.Js = "group"

///|
#module("effect/eventlog/EventLog")
extern "js" fn ffi_group_batch_compaction(
  group : @ffi.Js,
  effect : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "groupBatchCompaction"

///|
#module("effect/eventlog/EventLog")
extern "js" fn ffi_group_compaction(
  group : @ffi.Js,
  effect : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "groupCompaction"

///|
#module("effect/eventlog/EventLog")
extern "js" fn ffi_group_reactivity(group : @ffi.Js, keys : @ffi.Js) -> @ffi.Js = "groupReactivity"

///|
#module("effect/eventlog/EventLog")
extern "js" fn ffi_make_replay_from_remote(options : @ffi.Js) -> @ffi.Js = "makeReplayFromRemote"

///|
extern "js" fn ffi_layer_event_log() -> @ffi.Js =
  #| () => import("effect/eventlog/EventLog").then((m) => m.layerEventLog)

///|
#module("effect/eventlog/EventLog")
extern "js" fn ffi_layer(schema : @ffi.Js, layer : @ffi.Js) -> @ffi.Js = "layer"

///|
#module("effect/eventlog/EventLog")
extern "js" fn ffi_make_client(schema : @ffi.Js) -> @ffi.Js = "makeClient"

///|
extern "js" fn ffi_svc_event_log_encryption_encrypt(
  self_ : @ffi.Js,
  identity : @ffi.Js,
  store_id : @ffi.Js,
  entries : @ffi.Js,
) -> @ffi.Js =
  #| (self_, identity, storeId, entries) => self_.encrypt(identity, storeId, entries)

///|
extern "js" fn ffi_svc_event_log_encryption_decrypt(
  self_ : @ffi.Js,
  identity : @ffi.Js,
  store_id : @ffi.Js,
  batches : @ffi.Js,
) -> @ffi.Js =
  #| (self_, identity, storeId, batches) => self_.decrypt(identity, storeId, batches)

///|
extern "js" fn ffi_svc_event_log_encryption_sha256(
  self_ : @ffi.Js,
  data : @ffi.Js,
) -> @ffi.Js =
  #| (self_, data) => self_.sha256(data)

///|
extern "js" fn ffi_encryption_layer() -> @ffi.Js =
  #| () => import("effect/eventlog/EventLogEncryption").then((m) => m.layer)

///|
#module("effect/eventlog/EventLogEncryption")
extern "js" fn ffi_encryption_make_encryption_subtle(
  crypto : @ffi.Js,
) -> @ffi.Js = "makeEncryptionSubtle"

///|
extern "js" fn ffi_encryption_layer_subtle() -> @ffi.Js =
  #| () => import("effect/eventlog/EventLogEncryption").then((m) => m.layerSubtle)

///|
extern "js" fn ffi_svc_event_log_remote_changes(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.changes(options)

///|
extern "js" fn ffi_svc_event_log_remote_write(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.write(options)

///|
extern "js" fn ffi_svc_event_log_remote_when_authenticated(
  self_ : @ffi.Js,
  effect : @ffi.Js,
) -> @ffi.Js =
  #| (self_, effect) => self_.whenAuthenticated(effect)

///|
extern "js" fn ffi_svc_event_log_remote_client_event_log_authenticate(
  self_ : @ffi.Js,
  input : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, input, options) => self_.EventLog.Authenticate(input, options)

///|
extern "js" fn ffi_svc_event_log_remote_client_event_log_changes(
  self_ : @ffi.Js,
  input : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, input, options) => self_.EventLog.Changes(input, options)

///|
extern "js" fn ffi_svc_event_log_remote_client_event_log_hello(
  self_ : @ffi.Js,
  input : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, input, options) => self_.EventLog.Hello(input, options)

///|
extern "js" fn ffi_svc_event_log_remote_client_event_log_write_chunked(
  self_ : @ffi.Js,
  input : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, input, options) => self_.EventLog.WriteChunked(input, options)

///|
extern "js" fn ffi_svc_event_log_remote_client_event_log_write_single(
  self_ : @ffi.Js,
  input : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, input, options) => self_.EventLog.WriteSingle(input, options)

///|
#module("effect/eventlog/EventLogRemote")
extern "js" fn ffi_remote_make_with(options : @ffi.Js) -> @ffi.Js = "makeWith"

///|
#module("effect/eventlog/EventLogRemote")
extern "js" fn ffi_remote_make_encrypted_with(options : @ffi.Js) -> @ffi.Js = "makeEncryptedWith"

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
extern "js" fn ffi_svc_chunked_message_state_clear(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.clear()

///|
extern "js" fn ffi_svc_chunked_message_state_delete_(
  self_ : @ffi.Js,
  key : @ffi.Js,
) -> @ffi.Js =
  #| (self_, key) => self_.delete(key)

///|
extern "js" fn ffi_svc_chunked_message_state_for_each(
  self_ : @ffi.Js,
  callbackfn : @ffi.Js,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, callbackfn, thisArg) => self_.forEach(callbackfn, thisArg)

///|
extern "js" fn ffi_svc_chunked_message_state_get(
  self_ : @ffi.Js,
  key : @ffi.Js,
) -> @ffi.Js =
  #| (self_, key) => self_.get(key)

///|
extern "js" fn ffi_svc_chunked_message_state_has(
  self_ : @ffi.Js,
  key : @ffi.Js,
) -> @ffi.Js =
  #| (self_, key) => self_.has(key)

///|
extern "js" fn ffi_svc_chunked_message_state_set(
  self_ : @ffi.Js,
  key : @ffi.Js,
  value : @ffi.Js,
) -> @ffi.Js =
  #| (self_, key, value) => self_.set(key, value)

///|
extern "js" fn ffi_svc_chunked_message_state_iterator_281474976710661(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.__@iterator@281474976710661()

///|
extern "js" fn ffi_svc_chunked_message_state_entries(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.entries()

///|
extern "js" fn ffi_svc_chunked_message_state_keys(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.keys()

///|
extern "js" fn ffi_svc_chunked_message_state_values(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.values()

///|
extern "js" fn ffi_svc_chunked_message_state_get_or_insert(
  self_ : @ffi.Js,
  key : @ffi.Js,
  default_value : @ffi.Js,
) -> @ffi.Js =
  #| (self_, key, defaultValue) => self_.getOrInsert(key, defaultValue)

///|
extern "js" fn ffi_svc_chunked_message_state_get_or_insert_computed(
  self_ : @ffi.Js,
  key : @ffi.Js,
  callback : @ffi.Js,
) -> @ffi.Js =
  #| (self_, key, callback) => self_.getOrInsertComputed(key, callback)

///|
extern "js" fn ffi_svc_authenticated_identities_add(
  self_ : @ffi.Js,
  value : @ffi.Js,
) -> @ffi.Js =
  #| (self_, value) => self_.add(value)

///|
extern "js" fn ffi_svc_authenticated_identities_clear(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.clear()

///|
extern "js" fn ffi_svc_authenticated_identities_delete_(
  self_ : @ffi.Js,
  value : @ffi.Js,
) -> @ffi.Js =
  #| (self_, value) => self_.delete(value)

///|
extern "js" fn ffi_svc_authenticated_identities_for_each(
  self_ : @ffi.Js,
  callbackfn : @ffi.Js,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, callbackfn, thisArg) => self_.forEach(callbackfn, thisArg)

///|
extern "js" fn ffi_svc_authenticated_identities_has(
  self_ : @ffi.Js,
  value : @ffi.Js,
) -> @ffi.Js =
  #| (self_, value) => self_.has(value)

///|
extern "js" fn ffi_svc_authenticated_identities_iterator_281474976710661(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.__@iterator@281474976710661()

///|
extern "js" fn ffi_svc_authenticated_identities_entries(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.entries()

///|
extern "js" fn ffi_svc_authenticated_identities_keys(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.keys()

///|
extern "js" fn ffi_svc_authenticated_identities_values(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.values()

///|
extern "js" fn ffi_svc_authenticated_identities_union(
  self_ : @ffi.Js,
  other : @ffi.Js,
) -> @ffi.Js =
  #| (self_, other) => self_.union(other)

///|
extern "js" fn ffi_svc_authenticated_identities_intersection(
  self_ : @ffi.Js,
  other : @ffi.Js,
) -> @ffi.Js =
  #| (self_, other) => self_.intersection(other)

///|
extern "js" fn ffi_svc_authenticated_identities_difference(
  self_ : @ffi.Js,
  other : @ffi.Js,
) -> @ffi.Js =
  #| (self_, other) => self_.difference(other)

///|
extern "js" fn ffi_svc_authenticated_identities_symmetric_difference(
  self_ : @ffi.Js,
  other : @ffi.Js,
) -> @ffi.Js =
  #| (self_, other) => self_.symmetricDifference(other)

///|
extern "js" fn ffi_svc_authenticated_identities_is_subset_of(
  self_ : @ffi.Js,
  other : @ffi.Js,
) -> @ffi.Js =
  #| (self_, other) => self_.isSubsetOf(other)

///|
extern "js" fn ffi_svc_authenticated_identities_is_superset_of(
  self_ : @ffi.Js,
  other : @ffi.Js,
) -> @ffi.Js =
  #| (self_, other) => self_.isSupersetOf(other)

///|
extern "js" fn ffi_svc_authenticated_identities_is_disjoint_from(
  self_ : @ffi.Js,
  other : @ffi.Js,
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
  self_ : @ffi.Js,
  public_key : @ffi.Js,
  signing_public_key : @ffi.Js,
) -> @ffi.Js =
  #| (self_, publicKey, signingPublicKey) => self_.getOrCreateSessionAuthBinding(publicKey, signingPublicKey)

///|
extern "js" fn ffi_svc_storage_write(
  self_ : @ffi.Js,
  public_key : @ffi.Js,
  store_id : @ffi.Js,
  batches : @ffi.Js,
) -> @ffi.Js =
  #| (self_, publicKey, storeId, batches) => self_.write(publicKey, storeId, batches)

///|
extern "js" fn ffi_svc_storage_entry_sequences(
  self_ : @ffi.Js,
  public_key : @ffi.Js,
  store_id : @ffi.Js,
  entry_ids : @ffi.Js,
) -> @ffi.Js =
  #| (self_, publicKey, storeId, entryIds) => self_.entrySequences(publicKey, storeId, entryIds)

///|
extern "js" fn ffi_svc_storage_changes(
  self_ : @ffi.Js,
  public_key : @ffi.Js,
  store_id : @ffi.Js,
  start_sequence : @ffi.Js,
) -> @ffi.Js =
  #| (self_, publicKey, storeId, startSequence) => self_.changes(publicKey, storeId, startSequence)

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
  self_ : @ffi.Js,
  schema : @ffi.Js,
) -> @ffi.Js =
  #| (self_, schema) => self_.makeWrite(schema)

///|
#module("effect/eventlog/EventLogServerUnencrypted")
extern "js" fn ffi_server_unencrypted_make_write(schema : @ffi.Js) -> @ffi.Js = "makeWrite"

///|
extern "js" fn ffi_server_unencrypted_layer_rpc_handlers() -> @ffi.Js =
  #| () => import("effect/eventlog/EventLogServerUnencrypted").then((m) => m.layerRpcHandlers)

///|
extern "js" fn ffi_svc_event_log_server_authorization_authorize_write(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.authorizeWrite(options)

///|
extern "js" fn ffi_svc_event_log_server_authorization_authorize_read(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.authorizeRead(options)

///|
extern "js" fn ffi_svc_event_log_server_authorization_authorize_identity(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.authorizeIdentity(options)

///|
extern "js" fn ffi_svc_store_mapping_resolve(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.resolve(options)

///|
extern "js" fn ffi_svc_store_mapping_has_store(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.hasStore(options)

///|
#module("effect/eventlog/EventLogServerUnencrypted")
extern "js" fn ffi_server_unencrypted_layer_store_mapping_static(
  options : @ffi.Js,
) -> @ffi.Js = "layerStoreMappingStatic"

///|
#module("effect/eventlog/EventLogServerUnencrypted")
extern "js" fn ffi_server_unencrypted_compact_backlog(
  options : @ffi.Js,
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
  schema : @ffi.Js,
  layer : @ffi.Js,
) -> @ffi.Js = "layer"

///|
#module("effect/eventlog/EventLogServerUnencrypted")
extern "js" fn ffi_server_unencrypted_layer_no_rpc_server(
  schema : @ffi.Js,
  layer : @ffi.Js,
) -> @ffi.Js = "layerNoRpcServer"

///|
#module("effect/eventlog/EventLogSessionAuth")
extern "js" fn ffi_session_auth_encode_session_auth_payload(
  payload : @ffi.Js,
) -> @ffi.Js = "encodeSessionAuthPayload"

///|
#module("effect/eventlog/EventLogSessionAuth")
extern "js" fn ffi_session_auth_decode_session_auth_payload(
  payload : @ffi.Js,
) -> @ffi.Js = "decodeSessionAuthPayload"

///|
#module("effect/eventlog/EventLogSessionAuth")
extern "js" fn ffi_session_auth_sign_session_auth_payload_bytes(
  options : @ffi.Js,
) -> @ffi.Js = "signSessionAuthPayloadBytes"

///|
#module("effect/eventlog/EventLogSessionAuth")
extern "js" fn ffi_session_auth_verify_session_auth_payload_bytes(
  options : @ffi.Js,
) -> @ffi.Js = "verifySessionAuthPayloadBytes"

///|
#module("effect/eventlog/EventLogSessionAuth")
extern "js" fn ffi_session_auth_sign_session_auth_payload(
  options : @ffi.Js,
) -> @ffi.Js = "signSessionAuthPayload"

///|
#module("effect/eventlog/EventLogSessionAuth")
extern "js" fn ffi_session_auth_verify_session_auth_payload(
  options : @ffi.Js,
) -> @ffi.Js = "verifySessionAuthPayload"

///|
#module("effect/eventlog/EventLogSessionAuth")
extern "js" fn ffi_session_auth_verify_session_authenticate_request(
  options : @ffi.Js,
) -> @ffi.Js = "verifySessionAuthenticateRequest"

///|
#module("effect/eventlog/EventLogSessionAuth")
extern "js" fn ffi_session_auth_derive_signing_public_key(
  identity : @ffi.Js,
) -> @ffi.Js = "deriveSigningPublicKey"

///|
#module("effect/eventlog/SqlEventJournal")
extern "js" fn ffi_sql_event_journal_make(options : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/eventlog/SqlEventJournal")
extern "js" fn ffi_sql_event_journal_layer(options : @ffi.Js) -> @ffi.Js = "layer"

///|
#module("effect/eventlog/SqlEventLogServerEncrypted")
extern "js" fn ffi_sql_event_log_server_encrypted_make_storage(
  options : @ffi.Js,
) -> @ffi.Js = "makeStorage"

///|
#module("effect/eventlog/SqlEventLogServerEncrypted")
extern "js" fn ffi_sql_event_log_server_encrypted_layer_storage(
  options : @ffi.Js,
) -> @ffi.Js = "layerStorage"

///|
#module("effect/eventlog/SqlEventLogServerEncrypted")
extern "js" fn ffi_sql_event_log_server_encrypted_layer_storage_subtle(
  options : @ffi.Js,
) -> @ffi.Js = "layerStorageSubtle"

///|
#module("effect/eventlog/SqlEventLogServerUnencrypted")
extern "js" fn ffi_sql_event_log_server_unencrypted_make_storage(
  options : @ffi.Js,
) -> @ffi.Js = "makeStorage"

///|
#module("effect/eventlog/SqlEventLogServerUnencrypted")
extern "js" fn ffi_sql_event_log_server_unencrypted_layer_storage(
  options : @ffi.Js,
) -> @ffi.Js = "layerStorage"
