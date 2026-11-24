// Generated FFI declarations by scripts/gen-effect.mjs for Cluster. Do not edit.

///|
extern "js" fn ffi_svc_current_scheduled_time_pipe(
  self_ : CurrentScheduledTime,
) -> @ffi.Js =
  #| (self_) => self_.pipe()

///|
extern "js" fn ffi_svc_current_scheduled_time_to_string(
  self_ : CurrentScheduledTime,
) -> @ffi.Js =
  #| (self_) => self_.toString()

///|
extern "js" fn ffi_svc_current_scheduled_time_to_json(
  self_ : CurrentScheduledTime,
) -> @ffi.Js =
  #| (self_) => self_.toJSON()

///|
#module("effect/cluster/ClusterCron")
extern "js" fn ffi_cron_make(options : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/cluster/ClusterSchema")
extern "js" fn ffi_schema_is_uninterruptible_for_server(
  context : @ffi.Js,
) -> Bool = "isUninterruptibleForServer"

///|
#module("effect/cluster/ClusterSchema")
extern "js" fn ffi_schema_is_uninterruptible_for_client(
  context : @ffi.Js,
) -> Bool = "isUninterruptibleForClient"

///|
extern "js" fn ffi_workflow_engine_layer() -> @ffi.Js =
  #| () => import("effect/cluster/ClusterWorkflowEngine").then((m) => m.layer)

///|
#module("effect/cluster/DeliverAt")
extern "js" fn ffi_deliver_at_is_deliver_at(value : @ffi.Js) -> Bool = "isDeliverAt"

///|
#module("effect/cluster/DeliverAt")
extern "js" fn ffi_deliver_at_to_millis(self_ : @ffi.Js) -> @ffi.Js = "toMillis"

///|
#module("effect/cluster/Entity")
extern "js" fn ffi_entity_is_entity(u : @ffi.Js) -> Bool = "isEntity"

///|
#module("effect/cluster/Entity")
extern "js" fn ffi_entity_make(type_ : String, protocol : @ffi.Js) -> Entity = "make"

///|
extern "js" fn ffi_svc_current_address_to_string(
  self_ : CurrentAddress,
) -> @ffi.Js =
  #| (self_) => self_.toString()

///|
extern "js" fn ffi_svc_current_runner_address_to_string(
  self_ : CurrentRunnerAddress,
) -> @ffi.Js =
  #| (self_) => self_.toString()

///|
#module("effect/cluster/Entity")
extern "js" fn ffi_entity_keep_alive(enabled : Bool) -> @ffi.Js = "keepAlive"

///|
extern "js" fn ffi_svc_keep_alive_latch_open_unsafe(
  self_ : KeepAliveLatch,
) -> @ffi.Js =
  #| (self_) => self_.openUnsafe()

///|
extern "js" fn ffi_svc_keep_alive_latch_close_unsafe(
  self_ : KeepAliveLatch,
) -> @ffi.Js =
  #| (self_) => self_.closeUnsafe()

///|
extern "js" fn ffi_svc_keep_alive_latch_when_open(
  self_ : KeepAliveLatch,
  effect : @ffi.Js,
) -> @ffi.Js =
  #| (self_, arg_self) => self_.whenOpen(arg_self)

///|
extern "js" fn ffi_svc_keep_alive_latch_is_open(
  self_ : KeepAliveLatch,
) -> @ffi.Js =
  #| (self_) => self_.isOpen()

///|
#module("effect/cluster/EntityAddress")
extern "js" fn ffi_entity_address_make(
  options : EntityAddressOptionsHandle,
) -> EntityAddress = "make"

///|
#module("effect/cluster/EntityId")
extern "js" fn ffi_entity_id_make(id : String) -> String = "make"

///|
#module("effect/cluster/EntityProxy")
extern "js" fn ffi_entity_proxy_to_rpc_group(entity : Entity) -> RpcGroup = "toRpcGroup"

///|
#module("effect/cluster/EntityProxy")
extern "js" fn ffi_entity_proxy_to_http_api_group(
  name : String,
  entity : Entity,
) -> HttpApiGroup = "toHttpApiGroup"

///|
#module("effect/cluster/EntityProxyServer")
extern "js" fn ffi_entity_proxy_server_layer_http_api(
  api : @ffi.Js,
  identifier : String,
  entity : Entity,
) -> @ffi.Js = "layerHttpApi"

///|
#module("effect/cluster/EntityProxyServer")
extern "js" fn ffi_entity_proxy_server_layer_rpc_handlers(
  entity : Entity,
) -> @ffi.Js = "layerRpcHandlers"

///|
#module("effect/cluster/EntityResource")
extern "js" fn ffi_entity_resource_make(options : @ffi.Js) -> @ffi.Js = "make"

///|
extern "js" fn ffi_opts_entity_resource_options(
  idle_time_to_live : @ffi.Js,
) -> @ffi.Js =
  #| (idleTimeToLive) => {
  #|   const _o = {};
  #|   if (idleTimeToLive !== undefined) _o["idleTimeToLive"] = idleTimeToLive;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/cluster/EntityResource")
extern "js" fn ffi_entity_resource_make_k8s_pod(
  spec : Pod,
  options : @ffi.Js,
) -> @ffi.Js = "makeK8sPod"

///|
#module("effect/cluster/EntityType")
extern "js" fn ffi_entity_type_make(value : String) -> String = "make"

///|
#module("effect/cluster/Envelope")
extern "js" fn ffi_envelope_is_envelope(u : @ffi.Js) -> Bool = "isEnvelope"

///|
#module("effect/cluster/Envelope")
extern "js" fn ffi_envelope_make_request(options : @ffi.Js) -> Request = "makeRequest"

///|
#module("effect/cluster/Envelope")
extern "js" fn ffi_envelope_primary_key(envelope : Envelope) -> @ffi.Js = "primaryKey"

///|
#module("effect/cluster/Envelope")
extern "js" fn ffi_envelope_primary_key_by_address(
  options : EnvelopeOptionsHandle,
) -> String = "primaryKeyByAddress"

///|
extern "js" fn ffi_opts_http_runner_options(
  path : @ffi.Js,
  https : @ffi.Js,
) -> @ffi.Js =
  #| (path, https) => {
  #|   const _o = {};
  #|   if (path !== undefined) _o["path"] = path;
  #|   if (https !== undefined) _o["https"] = https;
  #|   return _o;
  #| }

///|
#module("effect/cluster/HttpRunner")
extern "js" fn ffi_http_runner_layer_client_protocol_http(
  options : @ffi.Js,
) -> @ffi.Js = "layerClientProtocolHttp"

///|
extern "js" fn ffi_http_runner_layer_client_protocol_http_default() -> @ffi.Js =
  #| () => import("effect/cluster/HttpRunner").then((m) => m.layerClientProtocolHttpDefault)

///|
#module("effect/cluster/HttpRunner")
extern "js" fn ffi_http_runner_layer_client_protocol_websocket(
  options : @ffi.Js,
) -> @ffi.Js = "layerClientProtocolWebsocket"

///|
extern "js" fn ffi_http_runner_layer_client_protocol_websocket_default() -> @ffi.Js =
  #| () => import("effect/cluster/HttpRunner").then((m) => m.layerClientProtocolWebsocketDefault)

///|
extern "js" fn ffi_http_runner_layer_client() -> @ffi.Js =
  #| () => import("effect/cluster/HttpRunner").then((m) => m.layerClient)

///|
#module("effect/cluster/HttpRunner")
extern "js" fn ffi_http_runner_layer_http_options(
  options : HttpRunnerOptions,
) -> @ffi.Js = "layerHttpOptions"

///|
#module("effect/cluster/HttpRunner")
extern "js" fn ffi_http_runner_layer_websocket_options(
  options : HttpRunnerOptions,
) -> @ffi.Js = "layerWebsocketOptions"

///|
extern "js" fn ffi_http_runner_layer_http() -> @ffi.Js =
  #| () => import("effect/cluster/HttpRunner").then((m) => m.layerHttp)

///|
extern "js" fn ffi_http_runner_layer_http_client_only() -> @ffi.Js =
  #| () => import("effect/cluster/HttpRunner").then((m) => m.layerHttpClientOnly)

///|
extern "js" fn ffi_http_runner_layer_websocket() -> @ffi.Js =
  #| () => import("effect/cluster/HttpRunner").then((m) => m.layerWebsocket)

///|
extern "js" fn ffi_http_runner_layer_websocket_client_only() -> @ffi.Js =
  #| () => import("effect/cluster/HttpRunner").then((m) => m.layerWebsocketClientOnly)

///|
extern "js" fn ffi_svc_k8s_http_client_to_string(
  self_ : K8sHttpClient,
) -> @ffi.Js =
  #| (self_) => self_.toString()

///|
extern "js" fn ffi_svc_k8s_http_client_to_json(
  self_ : K8sHttpClient,
) -> @ffi.Js =
  #| (self_) => self_.toJSON()

///|
extern "js" fn ffi_svc_k8s_http_client_preprocess(
  self_ : K8sHttpClient,
  request : @ffi.Js,
) -> @ffi.Js =
  #| (self_, request) => self_.preprocess(request)

///|
extern "js" fn ffi_svc_k8s_http_client_postprocess(
  self_ : K8sHttpClient,
  request : @ffi.Js,
) -> @ffi.Js =
  #| (self_, request) => self_.postprocess(request)

///|
extern "js" fn ffi_svc_k8s_http_client_execute(
  self_ : K8sHttpClient,
  request : @ffi.Js,
) -> @ffi.Js =
  #| (self_, request) => self_.execute(request)

///|
extern "js" fn ffi_opts_k8s_http_client_options(
  url_params : @ffi.Js,
  hash : @ffi.Js,
  headers : @ffi.Js,
  body : @ffi.Js,
  accept : @ffi.Js,
  accept_json : @ffi.Js,
) -> @ffi.Js =
  #| (urlParams, hash, headers, body, accept, acceptJson) => {
  #|   const _o = {};
  #|   if (urlParams !== undefined) _o["urlParams"] = urlParams;
  #|   if (hash !== undefined) _o["hash"] = hash;
  #|   if (headers !== undefined) _o["headers"] = headers;
  #|   if (body !== undefined) _o["body"] = body;
  #|   if (accept !== undefined) _o["accept"] = accept;
  #|   if (acceptJson !== undefined) _o["acceptJson"] = acceptJson;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_svc_k8s_http_client_get(
  self_ : K8sHttpClient,
  url : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, url, options) => self_.get(url, options)

///|
extern "js" fn ffi_svc_k8s_http_client_query(
  self_ : K8sHttpClient,
  url : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, url, options) => self_.query(url, options)

///|
extern "js" fn ffi_svc_k8s_http_client_head(
  self_ : K8sHttpClient,
  url : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, url, options) => self_.head(url, options)

///|
extern "js" fn ffi_svc_k8s_http_client_post(
  self_ : K8sHttpClient,
  url : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, url, options) => self_.post(url, options)

///|
extern "js" fn ffi_svc_k8s_http_client_patch(
  self_ : K8sHttpClient,
  url : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, url, options) => self_.patch(url, options)

///|
extern "js" fn ffi_svc_k8s_http_client_put(
  self_ : K8sHttpClient,
  url : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, url, options) => self_.put(url, options)

///|
extern "js" fn ffi_svc_k8s_http_client_del(
  self_ : K8sHttpClient,
  url : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, url, options) => self_.del(url, options)

///|
extern "js" fn ffi_svc_k8s_http_client_options(
  self_ : K8sHttpClient,
  url : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, url, options) => self_.options(url, options)

///|
extern "js" fn ffi_svc_k8s_http_client_pipe(self_ : K8sHttpClient) -> @ffi.Js =
  #| (self_) => self_.pipe()

///|
extern "js" fn ffi_k8s_http_client_layer() -> @ffi.Js =
  #| () => import("effect/cluster/K8sHttpClient").then((m) => m.layer)

///|
#module("effect/cluster/MachineId")
extern "js" fn ffi_machine_id_make(id : Int32) -> Double = "make"

///|
#module("effect/cluster/Message")
extern "js" fn ffi_outgoing_incoming_local_from_outgoing(
  self_ : Outgoing,
) -> IncomingLocal = "incomingLocalFromOutgoing"

///|
#module("effect/cluster/Message")
extern "js" fn ffi_message_serialize(
  message : Outgoing,
  codec_for : CodecFor,
) -> @ffi.Js = "serialize"

///|
#module("effect/cluster/Message")
extern "js" fn ffi_message_serialize_envelope(message : Outgoing) -> @ffi.Js = "serializeEnvelope"

///|
#module("effect/cluster/Message")
extern "js" fn ffi_outgoing_request_serialize_request(
  self_ : OutgoingRequest,
  codec_for : CodecFor,
) -> @ffi.Js = "serializeRequest"

///|
#module("effect/cluster/Message")
extern "js" fn ffi_outgoing_deserialize_local(
  self_ : Outgoing,
  encoded : MessageEncoded,
  codec_for : CodecFor,
) -> @ffi.Js = "deserializeLocal"

///|
#module("effect/cluster/MessageRetention")
extern "js" fn ffi_message_retention_make(options : @ffi.Js) -> @ffi.Js = "make"

///|
extern "js" fn ffi_svc_message_storage_save_request(
  self_ : MessageStorage,
  envelope : OutgoingRequest,
) -> @ffi.Js =
  #| (self_, envelope) => self_.saveRequest(envelope)

///|
fn _gen_try_decode_union_none(_raw : @Effect.RawError) -> Error? {
  None
}

///|
extern "js" fn ffi_svc_message_storage_save_envelope(
  self_ : MessageStorage,
  envelope : OutgoingEnvelope,
) -> @ffi.Js =
  #| (self_, envelope) => self_.saveEnvelope(envelope)

///|
extern "js" fn ffi_svc_message_storage_save_reply(
  self_ : MessageStorage,
  reply : ReplyWithContext,
) -> @ffi.Js =
  #| (self_, reply) => self_.saveReply(reply)

///|
extern "js" fn ffi_svc_message_storage_clear_replies(
  self_ : MessageStorage,
  request_id : Snowflake,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, requestId, options) => self_.clearReplies(requestId, options)

///|
extern "js" fn ffi_svc_message_storage_replies_for(
  self_ : MessageStorage,
  requests : @ffi.Js,
) -> @ffi.Js =
  #| (self_, requests) => self_.repliesFor(requests)

///|
extern "js" fn ffi_svc_message_storage_replies_for_unfiltered(
  self_ : MessageStorage,
  request_ids : @ffi.Js,
) -> @ffi.Js =
  #| (self_, requestIds) => self_.repliesForUnfiltered(requestIds)

///|
extern "js" fn ffi_svc_message_storage_request_id_for_primary_key(
  self_ : MessageStorage,
  options : MessageStorageOptionsHandle,
) -> @ffi.Js =
  #| (self_, options) => self_.requestIdForPrimaryKey(options)

///|
extern "js" fn ffi_svc_message_storage_register_reply_handler(
  self_ : MessageStorage,
  message : IncomingRequest,
) -> @ffi.Js =
  #| (self_, message) => self_.registerReplyHandler(message)

///|
extern "js" fn ffi_opts_message_storage_options(interrupt : @ffi.Js) -> @ffi.Js =
  #| (interrupt) => {
  #|   const _o = {};
  #|   if (interrupt !== undefined) _o["interrupt"] = interrupt;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_svc_message_storage_unregister_reply_handler(
  self_ : MessageStorage,
  request_id : Snowflake,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, requestId, options) => self_.unregisterReplyHandler(requestId, options)

///|
extern "js" fn ffi_svc_message_storage_unregister_shard_reply_handlers(
  self_ : MessageStorage,
  shard_id : ShardId,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, shardId, options) => self_.unregisterShardReplyHandlers(shardId, options)

///|
extern "js" fn ffi_opts_message_storage_options_2(limit : @ffi.Js) -> @ffi.Js =
  #| (limit) => {
  #|   const _o = {};
  #|   if (limit !== undefined) _o["limit"] = limit;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_svc_message_storage_unprocessed_messages(
  self_ : MessageStorage,
  shard_ids : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, shardIds, options) => self_.unprocessedMessages(shardIds, options)

///|
extern "js" fn ffi_svc_message_storage_unprocessed_messages_by_id(
  self_ : MessageStorage,
  message_ids : @ffi.Js,
) -> @ffi.Js =
  #| (self_, messageIds) => self_.unprocessedMessagesById(messageIds)

///|
extern "js" fn ffi_svc_message_storage_reset_shards(
  self_ : MessageStorage,
  shard_ids : @ffi.Js,
) -> @ffi.Js =
  #| (self_, shardIds) => self_.resetShards(shardIds)

///|
extern "js" fn ffi_svc_message_storage_reset_address(
  self_ : MessageStorage,
  address : EntityAddress,
) -> @ffi.Js =
  #| (self_, address) => self_.resetAddress(address)

///|
extern "js" fn ffi_svc_message_storage_reset_requests(
  self_ : MessageStorage,
  request_ids : @ffi.Js,
) -> @ffi.Js =
  #| (self_, requestIds) => self_.resetRequests(requestIds)

///|
extern "js" fn ffi_svc_message_storage_reset_addresses(
  self_ : MessageStorage,
  addresses : @ffi.Js,
) -> @ffi.Js =
  #| (self_, addresses) => self_.resetAddresses(addresses)

///|
extern "js" fn ffi_svc_message_storage_clear_address(
  self_ : MessageStorage,
  address : EntityAddress,
) -> @ffi.Js =
  #| (self_, address) => self_.clearAddress(address)

///|
extern "js" fn ffi_opts_message_storage_options_3(
  entity_type : @ffi.Js,
  completed_before : @ffi.Js,
  limit : @ffi.Js,
) -> @ffi.Js =
  #| (entityType, completedBefore, limit) => {
  #|   const _o = {};
  #|   if (entityType !== undefined) _o["entityType"] = entityType;
  #|   if (completedBefore !== undefined) _o["completedBefore"] = completedBefore;
  #|   if (limit !== undefined) _o["limit"] = limit;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_svc_message_storage_delete_processed(
  self_ : MessageStorage,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.deleteProcessed(options)

///|
extern "js" fn ffi_svc_message_storage_with_transaction(
  self_ : MessageStorage,
  effect : @ffi.Js,
) -> @ffi.Js =
  #| (self_, effect) => self_.withTransaction(effect)

///|
#module("effect/cluster/MessageStorage")
extern "js" fn ffi_message_storage_make(storage : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/cluster/MessageStorage")
extern "js" fn ffi_message_storage_make_encoded(encoded : Encoded) -> @ffi.Js = "makeEncoded"

///|
extern "js" fn ffi_message_storage_layer_noop() -> @ffi.Js =
  #| () => import("effect/cluster/MessageStorage").then((m) => m.layerNoop)

///|
extern "js" fn ffi_message_storage_layer_memory() -> @ffi.Js =
  #| () => import("effect/cluster/MessageStorage").then((m) => m.layerMemory)

///|
#module("effect/cluster/Reply")
extern "js" fn ffi_reply_is_reply(u : @ffi.Js) -> Bool = "isReply"

///|
#module("effect/cluster/Reply")
extern "js" fn ffi_reply(rpc : @ffi.Js, codec_for : CodecFor) -> @ffi.Js = "Reply"

///|
#module("effect/cluster/Reply")
extern "js" fn ffi_reply_with_context_serialize(
  self_ : ReplyWithContext,
  codec_for : CodecFor,
) -> @ffi.Js = "serialize"

///|
#module("effect/cluster/Reply")
extern "js" fn ffi_reply_with_context_serialize_or_defect(
  self_ : ReplyWithContext,
  codec_for : CodecFor,
) -> @ffi.Js = "serializeOrDefect"

///|
#module("effect/cluster/Reply")
extern "js" fn ffi_reply_serialize_last_received(
  self_ : OutgoingRequest,
  codec_for : CodecFor,
) -> @ffi.Js = "serializeLastReceived"

///|
#module("effect/cluster/Runner")
extern "js" fn ffi_runner_make(props : RunnerProps) -> Runner = "make"

///|
#module("effect/cluster/RunnerAddress")
extern "js" fn ffi_runner_address_make(
  host : String,
  port : Int32,
) -> RunnerAddress = "make"

///|
extern "js" fn ffi_svc_runner_health_is_alive(
  self_ : RunnerHealth,
  address : RunnerAddress,
) -> @ffi.Js =
  #| (self_, address) => self_.isAlive(address)

///|
extern "js" fn ffi_runner_health_layer_noop() -> @ffi.Js =
  #| () => import("effect/cluster/RunnerHealth").then((m) => m.layerNoop)

///|
extern "js" fn ffi_runner_health_layer_ping() -> @ffi.Js =
  #| () => import("effect/cluster/RunnerHealth").then((m) => m.layerPing)

///|
extern "js" fn ffi_opts_runner_health_options(
  namespace_ : @ffi.Js,
  label_selector : @ffi.Js,
) -> @ffi.Js =
  #| (opt_namespace, labelSelector) => {
  #|   const _o = {};
  #|   if (opt_namespace !== undefined) _o["namespace"] = opt_namespace;
  #|   if (labelSelector !== undefined) _o["labelSelector"] = labelSelector;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/cluster/RunnerHealth")
extern "js" fn ffi_runner_health_make_k8s(options : @ffi.Js) -> @ffi.Js = "makeK8s"

///|
#module("effect/cluster/RunnerHealth")
extern "js" fn ffi_runner_health_layer_k8s(options : @ffi.Js) -> @ffi.Js = "layerK8s"

///|
extern "js" fn ffi_runner_server_layer_handlers() -> @ffi.Js =
  #| () => import("effect/cluster/RunnerServer").then((m) => m.layerHandlers)

///|
extern "js" fn ffi_runner_server_layer() -> @ffi.Js =
  #| () => import("effect/cluster/RunnerServer").then((m) => m.layer)

///|
extern "js" fn ffi_runner_server_layer_with_clients() -> @ffi.Js =
  #| () => import("effect/cluster/RunnerServer").then((m) => m.layerWithClients)

///|
extern "js" fn ffi_runner_server_layer_client_only() -> @ffi.Js =
  #| () => import("effect/cluster/RunnerServer").then((m) => m.layerClientOnly)

///|
extern "js" fn ffi_svc_runner_storage_register(
  self_ : RunnerStorage,
  runner : Runner,
  healthy : Bool,
) -> @ffi.Js =
  #| (self_, runner, healthy) => self_.register(runner, healthy)

///|
extern "js" fn ffi_svc_runner_storage_unregister(
  self_ : RunnerStorage,
  address : RunnerAddress,
) -> @ffi.Js =
  #| (self_, address) => self_.unregister(address)

///|
extern "js" fn ffi_svc_runner_storage_set_runner_health(
  self_ : RunnerStorage,
  address : RunnerAddress,
  healthy : Bool,
) -> @ffi.Js =
  #| (self_, address, healthy) => self_.setRunnerHealth(address, healthy)

///|
extern "js" fn ffi_svc_runner_storage_acquire(
  self_ : RunnerStorage,
  address : RunnerAddress,
  shard_ids : @ffi.Js,
) -> @ffi.Js =
  #| (self_, address, shardIds) => self_.acquire(address, shardIds)

///|
extern "js" fn ffi_svc_runner_storage_refresh(
  self_ : RunnerStorage,
  address : RunnerAddress,
  shard_ids : @ffi.Js,
) -> @ffi.Js =
  #| (self_, address, shardIds) => self_.refresh(address, shardIds)

///|
extern "js" fn ffi_svc_runner_storage_release(
  self_ : RunnerStorage,
  address : RunnerAddress,
  shard_id : ShardId,
) -> @ffi.Js =
  #| (self_, address, shardId) => self_.release(address, shardId)

///|
extern "js" fn ffi_svc_runner_storage_release_all(
  self_ : RunnerStorage,
  address : RunnerAddress,
) -> @ffi.Js =
  #| (self_, address) => self_.releaseAll(address)

///|
#module("effect/cluster/RunnerStorage")
extern "js" fn ffi_runner_storage_make_encoded(
  encoded : Encoded,
) -> RunnerStorageMakeEncodedOut = "makeEncoded"

///|
extern "js" fn ffi_runner_storage_layer_memory() -> @ffi.Js =
  #| () => import("effect/cluster/RunnerStorage").then((m) => m.layerMemory)

///|
extern "js" fn ffi_svc_runners_ping(
  self_ : Runners,
  address : RunnerAddress,
) -> @ffi.Js =
  #| (self_, address) => self_.ping(address)

///|
extern "js" fn ffi_svc_runners_send_local(
  self_ : Runners,
  options : RunnersOptionsHandle,
) -> @ffi.Js =
  #| (self_, options) => self_.sendLocal(options)

///|
extern "js" fn ffi_svc_runners_send(
  self_ : Runners,
  options : RunnersOptionsHandle,
) -> @ffi.Js =
  #| (self_, options) => self_.send(options)

///|
extern "js" fn ffi_svc_runners_notify(
  self_ : Runners,
  options : RunnersOptionsHandle,
) -> @ffi.Js =
  #| (self_, options) => self_.notify(options)

///|
extern "js" fn ffi_svc_runners_notify_local(
  self_ : Runners,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.notifyLocal(options)

///|
extern "js" fn ffi_svc_runners_on_runner_unavailable(
  self_ : Runners,
  address : RunnerAddress,
) -> @ffi.Js =
  #| (self_, address) => self_.onRunnerUnavailable(address)

///|
#module("effect/cluster/Runners")
extern "js" fn ffi_runners_make(options : @ffi.Js) -> @ffi.Js = "make"

///|
extern "js" fn ffi_runners_layer_noop() -> @ffi.Js =
  #| () => import("effect/cluster/Runners").then((m) => m.layerNoop)

///|
extern "js" fn ffi_runners_layer_rpc() -> @ffi.Js =
  #| () => import("effect/cluster/Runners").then((m) => m.layerRpc)

///|
extern "js" fn ffi_svc_rpc_client_protocol_make(
  self_ : RpcClientProtocol,
  address : RunnerAddress,
) -> @ffi.Js =
  #| (self_, address) => self_.make(address)

///|
extern "js" fn ffi_svc_rpc_client_protocol_codec_for(
  self_ : RpcClientProtocol,
  schema : @ffi.Js,
) -> @ffi.Js =
  #| (self_, schema) => self_.codecFor(schema)

///|
#module("effect/cluster/ShardId")
extern "js" fn ffi_shard_id_is_shard_id(u : @ffi.Js) -> Bool = "isShardId"

///|
#module("effect/cluster/ShardId")
extern "js" fn ffi_shard_id_make(group : String, id : Int32) -> ShardId = "make"

///|
extern "js" fn ffi_opts_shard_id_shard_id(
  group : @ffi.Js,
  id : @ffi.Js,
) -> @ffi.Js =
  #| (group, id) => {
  #|   const _o = {};
  #|   if (group !== undefined) _o["group"] = group;
  #|   if (id !== undefined) _o["id"] = id;
  #|   return _o;
  #| }

///|
#module("effect/cluster/ShardId")
extern "js" fn ffi_shard_id_to_string(shard_id : @ffi.Js) -> String = "toString"

///|
#module("effect/cluster/ShardId")
extern "js" fn ffi_shard_id_from_string_encoded(
  s : String,
) -> ShardIdFromStringEncodedOut = "fromStringEncoded"

///|
#module("effect/cluster/ShardId")
extern "js" fn ffi_shard_id_from_string(s : String) -> ShardId = "fromString"

///|
extern "js" fn ffi_sharding_layer() -> @ffi.Js =
  #| () => import("effect/cluster/Sharding").then((m) => m.layer)

///|
extern "js" fn ffi_sharding_config_layer_defaults() -> @ffi.Js =
  #| () => import("effect/cluster/ShardingConfig").then((m) => m.layerDefaults)

///|
extern "js" fn ffi_opts_sharding_config_options(
  runner_shard_weight : @ffi.Js,
  available_shard_groups : @ffi.Js,
  assigned_shard_groups : @ffi.Js,
  shards_per_group : @ffi.Js,
  shard_lock_refresh_interval : @ffi.Js,
  shard_lock_expiration : @ffi.Js,
  shard_lock_disable_advisory : @ffi.Js,
  preemptive_shutdown : @ffi.Js,
  entity_mailbox_metrics : @ffi.Js,
  unprocessed_message_batch_size : @ffi.Js,
  entity_max_idle_time : @ffi.Js,
  entity_registration_timeout : @ffi.Js,
  entity_termination_timeout : @ffi.Js,
  entity_message_poll_interval : @ffi.Js,
  entity_reply_poll_interval : @ffi.Js,
  refresh_assignments_interval : @ffi.Js,
  runner_join_debounce : @ffi.Js,
  send_retry_interval : @ffi.Js,
  runner_health_check_interval : @ffi.Js,
  simulate_remote_serialization : @ffi.Js,
) -> @ffi.Js =
  #| (runnerShardWeight, availableShardGroups, assignedShardGroups, shardsPerGroup, shardLockRefreshInterval, shardLockExpiration, shardLockDisableAdvisory, preemptiveShutdown, entityMailboxMetrics, unprocessedMessageBatchSize, entityMaxIdleTime, entityRegistrationTimeout, entityTerminationTimeout, entityMessagePollInterval, entityReplyPollInterval, refreshAssignmentsInterval, runnerJoinDebounce, sendRetryInterval, runnerHealthCheckInterval, simulateRemoteSerialization) => {
  #|   const _o = {};
  #|   if (runnerShardWeight !== undefined) _o["runnerShardWeight"] = runnerShardWeight;
  #|   if (availableShardGroups !== undefined) _o["availableShardGroups"] = availableShardGroups;
  #|   if (assignedShardGroups !== undefined) _o["assignedShardGroups"] = assignedShardGroups;
  #|   if (shardsPerGroup !== undefined) _o["shardsPerGroup"] = shardsPerGroup;
  #|   if (shardLockRefreshInterval !== undefined) _o["shardLockRefreshInterval"] = shardLockRefreshInterval;
  #|   if (shardLockExpiration !== undefined) _o["shardLockExpiration"] = shardLockExpiration;
  #|   if (shardLockDisableAdvisory !== undefined) _o["shardLockDisableAdvisory"] = shardLockDisableAdvisory;
  #|   if (preemptiveShutdown !== undefined) _o["preemptiveShutdown"] = preemptiveShutdown;
  #|   if (entityMailboxMetrics !== undefined) _o["entityMailboxMetrics"] = entityMailboxMetrics;
  #|   if (unprocessedMessageBatchSize !== undefined) _o["unprocessedMessageBatchSize"] = unprocessedMessageBatchSize;
  #|   if (entityMaxIdleTime !== undefined) _o["entityMaxIdleTime"] = entityMaxIdleTime;
  #|   if (entityRegistrationTimeout !== undefined) _o["entityRegistrationTimeout"] = entityRegistrationTimeout;
  #|   if (entityTerminationTimeout !== undefined) _o["entityTerminationTimeout"] = entityTerminationTimeout;
  #|   if (entityMessagePollInterval !== undefined) _o["entityMessagePollInterval"] = entityMessagePollInterval;
  #|   if (entityReplyPollInterval !== undefined) _o["entityReplyPollInterval"] = entityReplyPollInterval;
  #|   if (refreshAssignmentsInterval !== undefined) _o["refreshAssignmentsInterval"] = refreshAssignmentsInterval;
  #|   if (runnerJoinDebounce !== undefined) _o["runnerJoinDebounce"] = runnerJoinDebounce;
  #|   if (sendRetryInterval !== undefined) _o["sendRetryInterval"] = sendRetryInterval;
  #|   if (runnerHealthCheckInterval !== undefined) _o["runnerHealthCheckInterval"] = runnerHealthCheckInterval;
  #|   if (simulateRemoteSerialization !== undefined) _o["simulateRemoteSerialization"] = simulateRemoteSerialization;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/cluster/ShardingConfig")
extern "js" fn ffi_sharding_config_layer_from_env(options : @ffi.Js) -> @ffi.Js = "layerFromEnv"

///|
#module("effect/cluster/ShardingConfig")
extern "js" fn ffi_sharding_config_shard_group_config(
  config : ShardingConfigConfig,
) -> ShardingConfigShardGroupConfigOut = "shardGroupConfig"

///|
extern "js" fn ffi_opts_sharding_registration_event_args(
  entity : @ffi.Js,
) -> @ffi.Js =
  #| (entity) => {
  #|   const _o = {};
  #|   if (entity !== undefined) _o["entity"] = entity;
  #|   return _o;
  #| }

///|
#module("effect/cluster/ShardingRegistrationEvent")
extern "js" fn ffi_sharding_registration_event_entity_registered(
  args : @ffi.Js,
) -> EntityRegistered = "EntityRegistered"

///|
#module("effect/cluster/ShardingRegistrationEvent")
extern "js" fn ffi_sharding_registration_event_singleton_registered(
  args : ShardingRegistrationEventArgs,
) -> SingletonRegistered = "SingletonRegistered"

///|
#module("effect/cluster/ShardingRegistrationEvent")
extern "js" fn ffi_sharding_registration_event_match_(
  value : ShardingRegistrationEvent,
  cases : @ffi.Js,
) -> Unify = "match"

///|
extern "js" fn ffi_opts_single_runner_options(
  runner_storage : @ffi.Js,
) -> @ffi.Js =
  #| (runnerStorage) => {
  #|   const _o = {};
  #|   if (runnerStorage !== undefined) _o["runnerStorage"] = runnerStorage;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/cluster/SingleRunner")
extern "js" fn ffi_single_runner_layer(options : @ffi.Js) -> @ffi.Js = "layer"

///|
extern "js" fn ffi_opts_singleton_options(shard_group : @ffi.Js) -> @ffi.Js =
  #| (shardGroup) => {
  #|   const _o = {};
  #|   if (shardGroup !== undefined) _o["shardGroup"] = shardGroup;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/cluster/Singleton")
extern "js" fn ffi_singleton_make(
  name : String,
  run : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "make"

///|
#module("effect/cluster/Snowflake")
extern "js" fn ffi_snowflake(input : SnowflakeInput) -> Snowflake = "Snowflake"

///|
extern "js" fn ffi_opts_snowflake_options(
  machine_id : @ffi.Js,
  sequence : @ffi.Js,
  timestamp : @ffi.Js,
) -> @ffi.Js =
  #| (machineId, sequence, timestamp) => {
  #|   const _o = {};
  #|   if (machineId !== undefined) _o["machineId"] = machineId;
  #|   if (sequence !== undefined) _o["sequence"] = sequence;
  #|   if (timestamp !== undefined) _o["timestamp"] = timestamp;
  #|   return _o;
  #| }

///|
#module("effect/cluster/Snowflake")
extern "js" fn ffi_snowflake_make(options : @ffi.Js) -> Snowflake = "make"

///|
#module("effect/cluster/Snowflake")
extern "js" fn ffi_snowflake_timestamp(snowflake : Snowflake) -> Double = "timestamp"

///|
#module("effect/cluster/Snowflake")
extern "js" fn ffi_snowflake_date_time(snowflake : Snowflake) -> @ffi.Js = "dateTime"

///|
#module("effect/cluster/Snowflake")
extern "js" fn ffi_snowflake_machine_id(snowflake : Snowflake) -> Double = "machineId"

///|
#module("effect/cluster/Snowflake")
extern "js" fn ffi_snowflake_sequence(snowflake : Snowflake) -> Double = "sequence"

///|
#module("effect/cluster/Snowflake")
extern "js" fn ffi_snowflake_to_parts(snowflake : Snowflake) -> Parts = "toParts"

///|
extern "js" fn ffi_svc_generator_next_unsafe(self_ : Generator) -> @ffi.Js =
  #| (self_) => self_.nextUnsafe()

///|
extern "js" fn ffi_svc_generator_set_machine_id(
  self_ : Generator,
  machine_id : Double,
) -> @ffi.Js =
  #| (self_, machineId) => self_.setMachineId(machineId)

///|
extern "js" fn ffi_snowflake_layer_generator() -> @ffi.Js =
  #| () => import("effect/cluster/Snowflake").then((m) => m.layerGenerator)

///|
extern "js" fn ffi_socket_runner_layer() -> @ffi.Js =
  #| () => import("effect/cluster/SocketRunner").then((m) => m.layer)

///|
extern "js" fn ffi_socket_runner_layer_client_only() -> @ffi.Js =
  #| () => import("effect/cluster/SocketRunner").then((m) => m.layerClientOnly)

///|
extern "js" fn ffi_opts_sql_message_storage_options(
  prefix : @ffi.Js,
) -> @ffi.Js =
  #| (prefix) => {
  #|   const _o = {};
  #|   if (prefix !== undefined) _o["prefix"] = prefix;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/cluster/SqlMessageStorage")
extern "js" fn ffi_sql_message_storage_make_encoded(
  options : @ffi.Js,
) -> @ffi.Js = "makeEncoded"

///|
#module("effect/cluster/SqlMessageStorage")
extern "js" fn ffi_sql_message_storage_make_encoded_storage(
  options : @ffi.Js,
) -> @ffi.Js = "makeEncodedStorage"

///|
#module("effect/cluster/SqlMessageStorage")
extern "js" fn ffi_sql_message_storage_make(options : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/cluster/SqlMessageStorage")
extern "js" fn ffi_sql_message_storage_migrations(options : @ffi.Js) -> @ffi.Js = "migrations"

///|
#module("effect/cluster/SqlMessageStorage")
extern "js" fn ffi_sql_message_storage_layer_migrations(
  options : @ffi.Js,
) -> @ffi.Js = "layerMigrations"

///|
#module("effect/cluster/SqlMessageStorage")
extern "js" fn ffi_sql_message_storage_layer_storage(
  options : @ffi.Js,
) -> @ffi.Js = "layerStorage"

///|
#module("effect/cluster/SqlMessageStorage")
extern "js" fn ffi_sql_message_storage_layer_with(options : @ffi.Js) -> @ffi.Js = "layerWith"

///|
extern "js" fn ffi_sql_message_storage_layer() -> @ffi.Js =
  #| () => import("effect/cluster/SqlMessageStorage").then((m) => m.layer)

///|
#module("effect/cluster/SqlRunnerStorage")
extern "js" fn ffi_sql_runner_storage_make(options : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/cluster/SqlRunnerStorage")
extern "js" fn ffi_sql_runner_storage_migrations(options : @ffi.Js) -> @ffi.Js = "migrations"

///|
#module("effect/cluster/SqlRunnerStorage")
extern "js" fn ffi_sql_runner_storage_layer_migrations(
  options : @ffi.Js,
) -> @ffi.Js = "layerMigrations"

///|
#module("effect/cluster/SqlRunnerStorage")
extern "js" fn ffi_sql_runner_storage_layer_storage(
  options : @ffi.Js,
) -> @ffi.Js = "layerStorage"

///|
#module("effect/cluster/SqlRunnerStorage")
extern "js" fn ffi_sql_runner_storage_layer_with(options : @ffi.Js) -> @ffi.Js = "layerWith"

///|
extern "js" fn ffi_sql_runner_storage_layer() -> @ffi.Js =
  #| () => import("effect/cluster/SqlRunnerStorage").then((m) => m.layer)

///|
extern "js" fn ffi_test_runner_layer() -> @ffi.Js =
  #| () => import("effect/cluster/TestRunner").then((m) => m.layer)

///|
extern "js" fn ffi_get_entity_address_shard_id(
  self_ : EntityAddress,
) -> ShardId =
  #| (self_) => self_.shardId

///|
extern "js" fn ffi_get_entity_address_entity_type(
  self_ : EntityAddress,
) -> String =
  #| (self_) => self_.entityType

///|
extern "js" fn ffi_get_entity_address_entity_id(
  self_ : EntityAddress,
) -> String =
  #| (self_) => self_.entityId

///|
extern "js" fn ffi_get_entity_registered_tag(
  self_ : EntityRegistered,
) -> String =
  #| (self_) => self_._tag

///|
extern "js" fn ffi_get_entity_registered_entity(
  self_ : EntityRegistered,
) -> Entity =
  #| (self_) => self_.entity

///|
extern "js" fn ffi_get_partial_request_tag(self_ : PartialRequest) -> String =
  #| (self_) => self_._tag

///|
extern "js" fn ffi_get_partial_request_request_id(
  self_ : PartialRequest,
) -> Int64 =
  #| (self_) => self_.requestId

///|
extern "js" fn ffi_get_partial_request_address(
  self_ : PartialRequest,
) -> EntityAddress =
  #| (self_) => self_.address

///|
extern "js" fn ffi_get_partial_request_headers(
  self_ : PartialRequest,
) -> @ffi.Js =
  #| (self_) => self_.headers

///|
extern "js" fn ffi_get_partial_request_trace_id(
  self_ : PartialRequest,
) -> @ffi.Js =
  #| (self_) => self_.traceId

///|
extern "js" fn ffi_get_partial_request_span_id(
  self_ : PartialRequest,
) -> @ffi.Js =
  #| (self_) => self_.spanId

///|
extern "js" fn ffi_get_partial_request_sampled(
  self_ : PartialRequest,
) -> @ffi.Js =
  #| (self_) => self_.sampled

///|
extern "js" fn ffi_get_parts_timestamp(self_ : Parts) -> Double =
  #| (self_) => self_.timestamp

///|
extern "js" fn ffi_get_parts_machine_id(self_ : Parts) -> @ffi.Js =
  #| (self_) => self_.machineId

///|
extern "js" fn ffi_get_parts_sequence(self_ : Parts) -> @ffi.Js =
  #| (self_) => self_.sequence

///|
extern "js" fn ffi_get_runner_address(self_ : Runner) -> RunnerAddress =
  #| (self_) => self_.address

///|
extern "js" fn ffi_get_runner_groups(self_ : Runner) -> @ffi.Js =
  #| (self_) => self_.groups

///|
extern "js" fn ffi_get_runner_weight(self_ : Runner) -> Double =
  #| (self_) => self_.weight

///|
extern "js" fn ffi_get_runner_address_host(self_ : RunnerAddress) -> String =
  #| (self_) => self_.host

///|
extern "js" fn ffi_get_runner_address_port(self_ : RunnerAddress) -> @ffi.Js =
  #| (self_) => self_.port

///|
extern "js" fn ffi_get_shard_id_group(self_ : ShardId) -> String =
  #| (self_) => self_.group

///|
extern "js" fn ffi_get_shard_id_id(self_ : ShardId) -> @ffi.Js =
  #| (self_) => self_.id

///|
extern "js" fn ffi_get_shard_id_from_string_encoded_out_group(
  self_ : ShardIdFromStringEncodedOut,
) -> String =
  #| (self_) => self_.group

///|
extern "js" fn ffi_get_shard_id_from_string_encoded_out_id(
  self_ : ShardIdFromStringEncodedOut,
) -> Double =
  #| (self_) => self_.id

///|
extern "js" fn ffi_get_singleton_registered_tag(
  self_ : SingletonRegistered,
) -> String =
  #| (self_) => self_._tag
