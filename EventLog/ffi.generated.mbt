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
#module("effect/eventlog/EventJournal")
extern "js" fn ffi_event_journal_layer_indexed_db(options : @ffi.Js) -> @ffi.Js = "layerIndexedDb"

///|
extern "js" fn ffi_svc_registry_register_handler_unsafe(
  self_ : Registry,
  options : RegistryOptionsHandle,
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
extern "js" fn ffi_group(
  group : EventGroupRaw,
  f : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "group"

///|
fn _gen_try_decode_union_none(_raw : @Effect.RawError) -> Error? {
  None
}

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
  group : EventGroupRaw,
  effect : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "groupBatchCompaction"

///|
#module("effect/eventlog/EventLog")
extern "js" fn ffi_group_compaction(
  group : EventGroupRaw,
  effect : EventLogEffect,
  options : @ffi.Js,
) -> @ffi.Js = "groupCompaction"

///|
#module("effect/eventlog/EventLog")
extern "js" fn ffi_group_reactivity(
  group : EventGroupRaw,
  keys : @ffi.Js,
) -> @ffi.Js = "groupReactivity"

///|
#module("effect/eventlog/EventLog")
extern "js" fn ffi_make_replay_from_remote(
  options : EventLogOptionsHandle,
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
  identity : EventLogEncryptionIdentity,
  store_id : String,
  entries : @ffi.Js,
) -> @ffi.Js =
  #| (self_, identity, storeId, entries) => self_.encrypt(identity, storeId, entries)

///|
extern "js" fn ffi_svc_event_log_encryption_decrypt(
  self_ : EventLogEncryption,
  identity : EventLogEncryptionIdentity,
  store_id : String,
  batches : @ffi.Js,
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
  options : EventLogRemoteOptionsHandle,
) -> @ffi.Js =
  #| (self_, options) => self_.write(options)

///|
extern "js" fn ffi_svc_event_log_remote_when_authenticated(
  self_ : EventLogRemote,
  effect : @ffi.Js,
) -> @ffi.Js =
  #| (self_, effect) => self_.whenAuthenticated(effect)

///|
extern "js" fn ffi_opts_event_log_remote_client_input(
  public_key : @ffi.Js,
  signing_public_key : @ffi.Js,
  signature : @ffi.Js,
  algorithm : @ffi.Js,
) -> @ffi.Js =
  #| (publicKey, signingPublicKey, signature, algorithm) => {
  #|   const _o = {};
  #|   if (publicKey !== undefined) _o["publicKey"] = publicKey;
  #|   if (signingPublicKey !== undefined) _o["signingPublicKey"] = signingPublicKey;
  #|   if (signature !== undefined) _o["signature"] = signature;
  #|   if (algorithm !== undefined) _o["algorithm"] = algorithm;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_opts_event_log_remote_client_options(
  context : @ffi.Js,
) -> @ffi.Js =
  #| (context) => {
  #|   const _o = {};
  #|   if (context !== undefined) _o["context"] = context;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_svc_event_log_remote_client_event_log_authenticate(
  self_ : EventLogRemoteClient,
  input : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, input, options) => self_.EventLog.Authenticate(input, options)

///|
extern "js" fn ffi_opts_event_log_remote_client_input_2(
  public_key : @ffi.Js,
  store_id : @ffi.Js,
  start_sequence : @ffi.Js,
) -> @ffi.Js =
  #| (publicKey, storeId, startSequence) => {
  #|   const _o = {};
  #|   if (publicKey !== undefined) _o["publicKey"] = publicKey;
  #|   if (storeId !== undefined) _o["storeId"] = storeId;
  #|   if (startSequence !== undefined) _o["startSequence"] = startSequence;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_opts_event_log_remote_client_options_2(
  stream_buffer_size : @ffi.Js,
  context : @ffi.Js,
) -> @ffi.Js =
  #| (streamBufferSize, context) => {
  #|   const _o = {};
  #|   if (streamBufferSize !== undefined) _o["streamBufferSize"] = streamBufferSize;
  #|   if (context !== undefined) _o["context"] = context;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_svc_event_log_remote_client_event_log_changes(
  self_ : EventLogRemoteClient,
  input : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, input, options) => self_.EventLog.Changes(input, options)

///|
extern "js" fn ffi_svc_event_log_remote_client_event_log_hello(
  self_ : EventLogRemoteClient,
  input : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, input, options) => self_.EventLog.Hello(input, options)

///|
extern "js" fn ffi_opts_event_log_remote_client_input_3(
  tag : @ffi.Js,
  id : @ffi.Js,
  part : @ffi.Js,
  data : @ffi.Js,
) -> @ffi.Js =
  #| (_tag, id, part, data) => {
  #|   const _o = {};
  #|   if (_tag !== undefined) _o["_tag"] = _tag;
  #|   if (id !== undefined) _o["id"] = id;
  #|   if (part !== undefined) _o["part"] = part;
  #|   if (data !== undefined) _o["data"] = data;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_svc_event_log_remote_client_event_log_write_chunked(
  self_ : EventLogRemoteClient,
  input : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, input, options) => self_.EventLog.WriteChunked(input, options)

///|
extern "js" fn ffi_opts_event_log_remote_client_input_4(
  data : @ffi.Js,
) -> @ffi.Js =
  #| (data) => {
  #|   const _o = {};
  #|   if (data !== undefined) _o["data"] = data;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_svc_event_log_remote_client_event_log_write_single(
  self_ : EventLogRemoteClient,
  input : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, input, options) => self_.EventLog.WriteSingle(input, options)

///|
#module("effect/eventlog/EventLogRemote")
extern "js" fn ffi_remote_make_with(options : @ffi.Js) -> @ffi.Js = "makeWith"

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
  batches : @ffi.Js,
) -> @ffi.Js =
  #| (self_, publicKey, storeId, batches) => self_.write(publicKey, storeId, batches)

///|
extern "js" fn ffi_svc_storage_entry_sequences(
  self_ : Storage,
  public_key : String,
  store_id : StoreId,
  entry_ids : @ffi.Js,
) -> @ffi.Js =
  #| (self_, publicKey, storeId, entryIds) => self_.entrySequences(publicKey, storeId, entryIds)

///|
extern "js" fn ffi_svc_storage_changes(
  self_ : Storage,
  public_key : String,
  store_id : StoreId,
  start_sequence : Double,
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
  options : EventLogServerAuthorizationOptionsHandle,
) -> @ffi.Js =
  #| (self_, options) => self_.authorizeWrite(options)

///|
extern "js" fn ffi_svc_event_log_server_authorization_authorize_read(
  self_ : EventLogServerAuthorization,
  options : EventLogServerAuthorizationOptions,
) -> @ffi.Js =
  #| (self_, options) => self_.authorizeRead(options)

///|
extern "js" fn ffi_opts_event_log_server_authorization_options(
  public_key : @ffi.Js,
  signing_public_key : @ffi.Js,
) -> @ffi.Js =
  #| (publicKey, signingPublicKey) => {
  #|   const _o = {};
  #|   if (publicKey !== undefined) _o["publicKey"] = publicKey;
  #|   if (signingPublicKey !== undefined) _o["signingPublicKey"] = signingPublicKey;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_svc_event_log_server_authorization_authorize_identity(
  self_ : EventLogServerAuthorization,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.authorizeIdentity(options)

///|
extern "js" fn ffi_svc_store_mapping_resolve(
  self_ : StoreMapping,
  options : StoreMappingOptions,
) -> @ffi.Js =
  #| (self_, options) => self_.resolve(options)

///|
extern "js" fn ffi_svc_store_mapping_has_store(
  self_ : StoreMapping,
  options : StoreMappingOptions,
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
  options : EventLogServerUnencryptedOptionsHandle,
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
extern "js" fn ffi_opts_event_log_session_auth_options(
  payload : @ffi.Js,
  signing_private_key : @ffi.Js,
) -> @ffi.Js =
  #| (payload, signingPrivateKey) => {
  #|   const _o = {};
  #|   if (payload !== undefined) _o["payload"] = payload;
  #|   if (signingPrivateKey !== undefined) _o["signingPrivateKey"] = signingPrivateKey;
  #|   return _o;
  #| }

///|
#module("effect/eventlog/EventLogSessionAuth")
extern "js" fn ffi_session_auth_sign_session_auth_payload_bytes(
  options : @ffi.Js,
) -> @ffi.Js = "signSessionAuthPayloadBytes"

///|
extern "js" fn ffi_opts_event_log_session_auth_options_2(
  payload : @ffi.Js,
  signing_public_key : @ffi.Js,
  signature : @ffi.Js,
) -> @ffi.Js =
  #| (payload, signingPublicKey, signature) => {
  #|   const _o = {};
  #|   if (payload !== undefined) _o["payload"] = payload;
  #|   if (signingPublicKey !== undefined) _o["signingPublicKey"] = signingPublicKey;
  #|   if (signature !== undefined) _o["signature"] = signature;
  #|   return _o;
  #| }

///|
#module("effect/eventlog/EventLogSessionAuth")
extern "js" fn ffi_session_auth_verify_session_auth_payload_bytes(
  options : @ffi.Js,
) -> @ffi.Js = "verifySessionAuthPayloadBytes"

///|
#module("effect/eventlog/EventLogSessionAuth")
extern "js" fn ffi_session_auth_sign_session_auth_payload(
  options : EventLogSessionAuthOptionsHandle,
) -> @ffi.Js = "signSessionAuthPayload"

///|
#module("effect/eventlog/EventLogSessionAuth")
extern "js" fn ffi_session_auth_verify_session_auth_payload(
  options : EventLogSessionAuthOptionsHandle,
) -> @ffi.Js = "verifySessionAuthPayload"

///|
extern "js" fn ffi_opts_event_log_session_auth_options_3(
  remote_id : @ffi.Js,
  challenge : @ffi.Js,
  public_key : @ffi.Js,
  signing_public_key : @ffi.Js,
  signature : @ffi.Js,
  algorithm : @ffi.Js,
) -> @ffi.Js =
  #| (remoteId, challenge, publicKey, signingPublicKey, signature, algorithm) => {
  #|   const _o = {};
  #|   if (remoteId !== undefined) _o["remoteId"] = remoteId;
  #|   if (challenge !== undefined) _o["challenge"] = challenge;
  #|   if (publicKey !== undefined) _o["publicKey"] = publicKey;
  #|   if (signingPublicKey !== undefined) _o["signingPublicKey"] = signingPublicKey;
  #|   if (signature !== undefined) _o["signature"] = signature;
  #|   if (algorithm !== undefined) _o["algorithm"] = algorithm;
  #|   return _o;
  #| }

///|
#module("effect/eventlog/EventLogSessionAuth")
extern "js" fn ffi_session_auth_verify_session_authenticate_request(
  options : @ffi.Js,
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
#module("effect/eventlog/SqlEventLogServerUnencrypted")
extern "js" fn ffi_sql_event_log_server_unencrypted_layer_storage(
  options : @ffi.Js,
) -> @ffi.Js = "layerStorage"

///|
extern "js" fn ffi_get_compaction_config_grace(
  self_ : CompactionConfig,
) -> @ffi.Js =
  #| (self_) => self_.grace

///|
extern "js" fn ffi_get_compaction_config_lag(
  self_ : CompactionConfig,
) -> @ffi.Js =
  #| (self_) => self_.lag

///|
extern "js" fn ffi_get_compaction_config_stage_ttl(
  self_ : CompactionConfig,
) -> @ffi.Js =
  #| (self_) => self_.stageTtl

///|
extern "js" fn ffi_get_compaction_config_threshold_floor(
  self_ : CompactionConfig,
) -> Double =
  #| (self_) => self_.thresholdFloor

///|
extern "js" fn ffi_get_compaction_config_sweep_interval(
  self_ : CompactionConfig,
) -> @ffi.Js =
  #| (self_) => self_.sweepInterval

///|
extern "js" fn ffi_get_dequeue_strategy(self_ : Dequeue) -> @ffi.Js =
  #| (self_) => self_.strategy

///|
extern "js" fn ffi_get_dequeue_capacity(self_ : Dequeue) -> Double =
  #| (self_) => self_.capacity

///|
extern "js" fn ffi_get_dequeue_schedule_running(self_ : Dequeue) -> @ffi.Js =
  #| (self_) => self_.scheduleRunning

///|
extern "js" fn ffi_get_encrypted_batch_iv(self_ : EncryptedBatch) -> Bytes =
  #| (self_) => self_.iv

///|
extern "js" fn ffi_get_encrypted_batch_encrypted_batch(
  self_ : EncryptedBatch,
) -> Bytes =
  #| (self_) => self_.encryptedBatch

///|
extern "js" fn ffi_get_encrypted_remote_batch_iv(
  self_ : EncryptedRemoteBatch,
) -> Bytes =
  #| (self_) => self_.iv

///|
extern "js" fn ffi_get_encrypted_remote_batch_encrypted_batch(
  self_ : EncryptedRemoteBatch,
) -> Bytes =
  #| (self_) => self_.encryptedBatch

///|
extern "js" fn ffi_get_encrypted_remote_batch_sequence(
  self_ : EncryptedRemoteBatch,
) -> Double =
  #| (self_) => self_.sequence

///|
extern "js" fn ffi_get_event_log_decode_identity_string_out_public_key(
  self_ : EventLogDecodeIdentityStringOut,
) -> String =
  #| (self_) => self_.publicKey

///|
extern "js" fn ffi_get_remote_entry_remote_sequence(
  self_ : RemoteEntry,
) -> Double =
  #| (self_) => self_.remoteSequence

///|
extern "js" fn ffi_get_remote_entry_entry(self_ : RemoteEntry) -> Entry =
  #| (self_) => self_.entry

///|
extern "js" fn ffi_get_session_auth_payload_challenge(
  self_ : SessionAuthPayload,
) -> Bytes =
  #| (self_) => self_.challenge

///|
extern "js" fn ffi_get_session_auth_payload_public_key(
  self_ : SessionAuthPayload,
) -> String =
  #| (self_) => self_.publicKey

///|
extern "js" fn ffi_get_session_auth_payload_signing_public_key(
  self_ : SessionAuthPayload,
) -> Bytes =
  #| (self_) => self_.signingPublicKey

///|
extern "js" fn ffi_get_storage_entry_sequences_result_item_sequence(
  self_ : StorageEntrySequencesResultItem,
) -> Double =
  #| (self_) => self_.sequence
