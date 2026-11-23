// Generated FFI declarations by scripts/gen-effect.mjs for Cluster. Do not edit.

///|
extern "js" fn ffi_svc_current_scheduled_time_pipe(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.pipe()

///|
extern "js" fn ffi_svc_current_scheduled_time_to_string(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.toString()

///|
extern "js" fn ffi_svc_current_scheduled_time_to_json(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.toJSON()

///|
extern "js" fn ffi_svc_current_scheduled_time_node_inspect_symbol_281474976710704(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.__@NodeInspectSymbol@281474976710704()

///|
#module("effect/cluster/ClusterCron")
extern "js" fn ffi_cron_make(options : @ffi.Js) -> @ffi.Js = "make"

///|
extern "js" fn ffi_svc_abandon_value_of(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.valueOf()

///|
extern "js" fn ffi_svc_persisted_value_of(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.valueOf()

///|
extern "js" fn ffi_svc_with_transaction_value_of(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.valueOf()

///|
extern "js" fn ffi_svc_uninterruptible_to_string(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.toString()

///|
extern "js" fn ffi_svc_uninterruptible_value_of(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.valueOf()

///|
extern "js" fn ffi_svc_interrupt_on_termination_value_of(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.valueOf()

///|
#module("effect/cluster/ClusterSchema")
extern "js" fn ffi_schema_is_uninterruptible_for_server(
  context : @ffi.Js,
) -> @ffi.Js = "isUninterruptibleForServer"

///|
#module("effect/cluster/ClusterSchema")
extern "js" fn ffi_schema_is_uninterruptible_for_client(
  context : @ffi.Js,
) -> @ffi.Js = "isUninterruptibleForClient"

///|
extern "js" fn ffi_svc_client_tracing_enabled_value_of(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.valueOf()

///|
extern "js" fn ffi_workflow_engine_layer() -> @ffi.Js =
  #| () => import("effect/cluster/ClusterWorkflowEngine").then((m) => m.layer)

///|
#module("effect/cluster/DeliverAt")
extern "js" fn ffi_deliver_at_is_deliver_at(self_ : @ffi.Js) -> @ffi.Js = "isDeliverAt"

///|
#module("effect/cluster/DeliverAt")
extern "js" fn ffi_deliver_at_to_millis(self_ : @ffi.Js) -> @ffi.Js = "toMillis"

///|
#module("effect/cluster/Entity")
extern "js" fn ffi_entity_is_entity(u : @ffi.Js) -> @ffi.Js = "isEntity"

///|
#module("effect/cluster/Entity")
extern "js" fn ffi_entity_make(type_ : @ffi.Js, protocol : @ffi.Js) -> @ffi.Js = "make"

///|
extern "js" fn ffi_svc_current_address_to_string(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.toString()

///|
extern "js" fn ffi_svc_current_runner_address_to_string(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.toString()

///|
extern "js" fn ffi_svc_current_runner_address_node_inspect_symbol_281474976710704(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.__@NodeInspectSymbol@281474976710704()

///|
#module("effect/cluster/Entity")
extern "js" fn ffi_entity_keep_alive(enabled : @ffi.Js) -> @ffi.Js = "keepAlive"

///|
extern "js" fn ffi_svc_keep_alive_latch_open_unsafe(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.openUnsafe()

///|
extern "js" fn ffi_svc_keep_alive_latch_close_unsafe(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.closeUnsafe()

///|
extern "js" fn ffi_svc_keep_alive_latch_when_open(
  self_ : @ffi.Js,
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_, arg_self) => self_.whenOpen(arg_self)

///|
extern "js" fn ffi_svc_keep_alive_latch_is_open(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.isOpen()

///|
#module("effect/cluster/EntityAddress")
extern "js" fn ffi_entity_address_make(options : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/cluster/EntityId")
extern "js" fn ffi_entity_id_make(id : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/cluster/EntityProxy")
extern "js" fn ffi_entity_proxy_to_rpc_group(entity : @ffi.Js) -> @ffi.Js = "toRpcGroup"

///|
#module("effect/cluster/EntityProxy")
extern "js" fn ffi_entity_proxy_to_http_api_group(
  name : @ffi.Js,
  entity : @ffi.Js,
) -> @ffi.Js = "toHttpApiGroup"

///|
#module("effect/cluster/EntityProxyServer")
extern "js" fn ffi_entity_proxy_server_layer_http_api(
  api : @ffi.Js,
  identifier : @ffi.Js,
  entity : @ffi.Js,
) -> @ffi.Js = "layerHttpApi"

///|
#module("effect/cluster/EntityProxyServer")
extern "js" fn ffi_entity_proxy_server_layer_rpc_handlers(
  entity : @ffi.Js,
) -> @ffi.Js = "layerRpcHandlers"

///|
#module("effect/cluster/EntityResource")
extern "js" fn ffi_entity_resource_make(options : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/cluster/EntityResource")
extern "js" fn ffi_entity_resource_make_k8s_pod(
  spec : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "makeK8sPod"

///|
#module("effect/cluster/EntityType")
extern "js" fn ffi_entity_type_make(value : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/cluster/Envelope")
extern "js" fn ffi_envelope_is_envelope(u : @ffi.Js) -> @ffi.Js = "isEnvelope"

///|
#module("effect/cluster/Envelope")
extern "js" fn ffi_envelope_make_request(options : @ffi.Js) -> @ffi.Js = "makeRequest"

///|
#module("effect/cluster/Envelope")
extern "js" fn ffi_envelope_primary_key(envelope : @ffi.Js) -> @ffi.Js = "primaryKey"

///|
#module("effect/cluster/Envelope")
extern "js" fn ffi_envelope_primary_key_by_address(
  options : @ffi.Js,
) -> @ffi.Js = "primaryKeyByAddress"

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
extern "js" fn ffi_http_runner_layer_http_options(options : @ffi.Js) -> @ffi.Js = "layerHttpOptions"

///|
#module("effect/cluster/HttpRunner")
extern "js" fn ffi_http_runner_layer_websocket_options(
  options : @ffi.Js,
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
extern "js" fn ffi_svc_k8s_http_client_to_string(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.toString()

///|
extern "js" fn ffi_svc_k8s_http_client_to_json(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.toJSON()

///|
extern "js" fn ffi_svc_k8s_http_client_node_inspect_symbol_281474976710704(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.__@NodeInspectSymbol@281474976710704()

///|
extern "js" fn ffi_svc_k8s_http_client_preprocess(
  self_ : @ffi.Js,
  request : @ffi.Js,
) -> @ffi.Js =
  #| (self_, request) => self_.preprocess(request)

///|
extern "js" fn ffi_svc_k8s_http_client_postprocess(
  self_ : @ffi.Js,
  request : @ffi.Js,
) -> @ffi.Js =
  #| (self_, request) => self_.postprocess(request)

///|
extern "js" fn ffi_svc_k8s_http_client_execute(
  self_ : @ffi.Js,
  request : @ffi.Js,
) -> @ffi.Js =
  #| (self_, request) => self_.execute(request)

///|
extern "js" fn ffi_svc_k8s_http_client_get(
  self_ : @ffi.Js,
  url : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, url, options) => self_.get(url, options)

///|
extern "js" fn ffi_svc_k8s_http_client_query(
  self_ : @ffi.Js,
  url : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, url, options) => self_.query(url, options)

///|
extern "js" fn ffi_svc_k8s_http_client_head(
  self_ : @ffi.Js,
  url : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, url, options) => self_.head(url, options)

///|
extern "js" fn ffi_svc_k8s_http_client_post(
  self_ : @ffi.Js,
  url : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, url, options) => self_.post(url, options)

///|
extern "js" fn ffi_svc_k8s_http_client_patch(
  self_ : @ffi.Js,
  url : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, url, options) => self_.patch(url, options)

///|
extern "js" fn ffi_svc_k8s_http_client_put(
  self_ : @ffi.Js,
  url : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, url, options) => self_.put(url, options)

///|
extern "js" fn ffi_svc_k8s_http_client_del(
  self_ : @ffi.Js,
  url : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, url, options) => self_.del(url, options)

///|
extern "js" fn ffi_svc_k8s_http_client_options(
  self_ : @ffi.Js,
  url : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, url, options) => self_.options(url, options)

///|
extern "js" fn ffi_svc_k8s_http_client_pipe(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.pipe()

///|
extern "js" fn ffi_k8s_http_client_layer() -> @ffi.Js =
  #| () => import("effect/cluster/K8sHttpClient").then((m) => m.layer)

///|
#module("effect/cluster/K8sHttpClient")
extern "js" fn ffi_k8s_http_client_make_get_pods(options : @ffi.Js) -> @ffi.Js = "makeGetPods"

///|
#module("effect/cluster/MachineId")
extern "js" fn ffi_machine_id_make(id : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/cluster/Message")
extern "js" fn ffi_message_incoming_local_from_outgoing(
  self_ : @ffi.Js,
) -> @ffi.Js = "incomingLocalFromOutgoing"

///|
#module("effect/cluster/Message")
extern "js" fn ffi_message_serialize(
  message : @ffi.Js,
  codec_for : @ffi.Js,
) -> @ffi.Js = "serialize"

///|
#module("effect/cluster/Message")
extern "js" fn ffi_message_serialize_envelope(message : @ffi.Js) -> @ffi.Js = "serializeEnvelope"

///|
#module("effect/cluster/Message")
extern "js" fn ffi_message_serialize_request(
  self_ : @ffi.Js,
  codec_for : @ffi.Js,
) -> @ffi.Js = "serializeRequest"

///|
#module("effect/cluster/Message")
extern "js" fn ffi_message_deserialize_local(
  self_ : @ffi.Js,
  encoded : @ffi.Js,
  codec_for : @ffi.Js,
) -> @ffi.Js = "deserializeLocal"

///|
#module("effect/cluster/MessageRetention")
extern "js" fn ffi_message_retention_make(options : @ffi.Js) -> @ffi.Js = "make"

///|
extern "js" fn ffi_svc_message_storage_save_request(
  self_ : @ffi.Js,
  envelope : @ffi.Js,
) -> @ffi.Js =
  #| (self_, envelope) => self_.saveRequest(envelope)

///|
extern "js" fn ffi_svc_message_storage_save_envelope(
  self_ : @ffi.Js,
  envelope : @ffi.Js,
) -> @ffi.Js =
  #| (self_, envelope) => self_.saveEnvelope(envelope)

///|
extern "js" fn ffi_svc_message_storage_save_reply(
  self_ : @ffi.Js,
  reply : @ffi.Js,
) -> @ffi.Js =
  #| (self_, reply) => self_.saveReply(reply)

///|
extern "js" fn ffi_svc_message_storage_clear_replies(
  self_ : @ffi.Js,
  request_id : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, requestId, options) => self_.clearReplies(requestId, options)

///|
extern "js" fn ffi_svc_message_storage_replies_for(
  self_ : @ffi.Js,
  requests : @ffi.Js,
) -> @ffi.Js =
  #| (self_, requests) => self_.repliesFor(requests)

///|
extern "js" fn ffi_svc_message_storage_replies_for_unfiltered(
  self_ : @ffi.Js,
  request_ids : @ffi.Js,
) -> @ffi.Js =
  #| (self_, requestIds) => self_.repliesForUnfiltered(requestIds)

///|
extern "js" fn ffi_svc_message_storage_request_id_for_primary_key(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.requestIdForPrimaryKey(options)

///|
extern "js" fn ffi_svc_message_storage_register_reply_handler(
  self_ : @ffi.Js,
  message : @ffi.Js,
) -> @ffi.Js =
  #| (self_, message) => self_.registerReplyHandler(message)

///|
extern "js" fn ffi_svc_message_storage_unregister_reply_handler(
  self_ : @ffi.Js,
  request_id : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, requestId, options) => self_.unregisterReplyHandler(requestId, options)

///|
extern "js" fn ffi_svc_message_storage_unregister_shard_reply_handlers(
  self_ : @ffi.Js,
  shard_id : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, shardId, options) => self_.unregisterShardReplyHandlers(shardId, options)

///|
extern "js" fn ffi_svc_message_storage_unprocessed_messages(
  self_ : @ffi.Js,
  shard_ids : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, shardIds, options) => self_.unprocessedMessages(shardIds, options)

///|
extern "js" fn ffi_svc_message_storage_unprocessed_messages_by_id(
  self_ : @ffi.Js,
  message_ids : @ffi.Js,
) -> @ffi.Js =
  #| (self_, messageIds) => self_.unprocessedMessagesById(messageIds)

///|
extern "js" fn ffi_svc_message_storage_reset_shards(
  self_ : @ffi.Js,
  shard_ids : @ffi.Js,
) -> @ffi.Js =
  #| (self_, shardIds) => self_.resetShards(shardIds)

///|
extern "js" fn ffi_svc_message_storage_reset_address(
  self_ : @ffi.Js,
  address : @ffi.Js,
) -> @ffi.Js =
  #| (self_, address) => self_.resetAddress(address)

///|
extern "js" fn ffi_svc_message_storage_reset_requests(
  self_ : @ffi.Js,
  request_ids : @ffi.Js,
) -> @ffi.Js =
  #| (self_, requestIds) => self_.resetRequests(requestIds)

///|
extern "js" fn ffi_svc_message_storage_reset_addresses(
  self_ : @ffi.Js,
  addresses : @ffi.Js,
) -> @ffi.Js =
  #| (self_, addresses) => self_.resetAddresses(addresses)

///|
extern "js" fn ffi_svc_message_storage_clear_address(
  self_ : @ffi.Js,
  address : @ffi.Js,
) -> @ffi.Js =
  #| (self_, address) => self_.clearAddress(address)

///|
extern "js" fn ffi_svc_message_storage_delete_processed(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.deleteProcessed(options)

///|
extern "js" fn ffi_svc_message_storage_with_transaction(
  self_ : @ffi.Js,
  effect : @ffi.Js,
) -> @ffi.Js =
  #| (self_, effect) => self_.withTransaction(effect)

///|
#module("effect/cluster/MessageStorage")
extern "js" fn ffi_message_storage_make(storage : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/cluster/MessageStorage")
extern "js" fn ffi_message_storage_make_encoded(encoded : @ffi.Js) -> @ffi.Js = "makeEncoded"

///|
extern "js" fn ffi_svc_memory_transaction_value_of(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.valueOf()

///|
extern "js" fn ffi_message_storage_layer_noop() -> @ffi.Js =
  #| () => import("effect/cluster/MessageStorage").then((m) => m.layerNoop)

///|
extern "js" fn ffi_message_storage_layer_memory() -> @ffi.Js =
  #| () => import("effect/cluster/MessageStorage").then((m) => m.layerMemory)

///|
#module("effect/cluster/Reply")
extern "js" fn ffi_reply_is_reply(u : @ffi.Js) -> @ffi.Js = "isReply"

///|
#module("effect/cluster/Reply")
extern "js" fn ffi_reply(rpc : @ffi.Js, codec_for : @ffi.Js) -> @ffi.Js = "Reply"

///|
#module("effect/cluster/Reply")
extern "js" fn ffi_reply_serialize(
  self_ : @ffi.Js,
  codec_for : @ffi.Js,
) -> @ffi.Js = "serialize"

///|
#module("effect/cluster/Reply")
extern "js" fn ffi_reply_serialize_or_defect(
  self_ : @ffi.Js,
  codec_for : @ffi.Js,
) -> @ffi.Js = "serializeOrDefect"

///|
#module("effect/cluster/Reply")
extern "js" fn ffi_reply_serialize_last_received(
  self_ : @ffi.Js,
  codec_for : @ffi.Js,
) -> @ffi.Js = "serializeLastReceived"

///|
#module("effect/cluster/Runner")
extern "js" fn ffi_runner_make(props : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/cluster/RunnerAddress")
extern "js" fn ffi_runner_address_make(
  host : @ffi.Js,
  port : @ffi.Js,
) -> @ffi.Js = "make"

///|
extern "js" fn ffi_svc_runner_health_is_alive(
  self_ : @ffi.Js,
  address : @ffi.Js,
) -> @ffi.Js =
  #| (self_, address) => self_.isAlive(address)

///|
extern "js" fn ffi_runner_health_layer_noop() -> @ffi.Js =
  #| () => import("effect/cluster/RunnerHealth").then((m) => m.layerNoop)

///|
extern "js" fn ffi_runner_health_layer_ping() -> @ffi.Js =
  #| () => import("effect/cluster/RunnerHealth").then((m) => m.layerPing)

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
  self_ : @ffi.Js,
  runner : @ffi.Js,
  healthy : @ffi.Js,
) -> @ffi.Js =
  #| (self_, runner, healthy) => self_.register(runner, healthy)

///|
extern "js" fn ffi_svc_runner_storage_unregister(
  self_ : @ffi.Js,
  address : @ffi.Js,
) -> @ffi.Js =
  #| (self_, address) => self_.unregister(address)

///|
extern "js" fn ffi_svc_runner_storage_set_runner_health(
  self_ : @ffi.Js,
  address : @ffi.Js,
  healthy : @ffi.Js,
) -> @ffi.Js =
  #| (self_, address, healthy) => self_.setRunnerHealth(address, healthy)

///|
extern "js" fn ffi_svc_runner_storage_acquire(
  self_ : @ffi.Js,
  address : @ffi.Js,
  shard_ids : @ffi.Js,
) -> @ffi.Js =
  #| (self_, address, shardIds) => self_.acquire(address, shardIds)

///|
extern "js" fn ffi_svc_runner_storage_refresh(
  self_ : @ffi.Js,
  address : @ffi.Js,
  shard_ids : @ffi.Js,
) -> @ffi.Js =
  #| (self_, address, shardIds) => self_.refresh(address, shardIds)

///|
extern "js" fn ffi_svc_runner_storage_release(
  self_ : @ffi.Js,
  address : @ffi.Js,
  shard_id : @ffi.Js,
) -> @ffi.Js =
  #| (self_, address, shardId) => self_.release(address, shardId)

///|
extern "js" fn ffi_svc_runner_storage_release_all(
  self_ : @ffi.Js,
  address : @ffi.Js,
) -> @ffi.Js =
  #| (self_, address) => self_.releaseAll(address)

///|
#module("effect/cluster/RunnerStorage")
extern "js" fn ffi_runner_storage_make_encoded(encoded : @ffi.Js) -> @ffi.Js = "makeEncoded"

///|
extern "js" fn ffi_runner_storage_layer_memory() -> @ffi.Js =
  #| () => import("effect/cluster/RunnerStorage").then((m) => m.layerMemory)

///|
extern "js" fn ffi_svc_runners_ping(
  self_ : @ffi.Js,
  address : @ffi.Js,
) -> @ffi.Js =
  #| (self_, address) => self_.ping(address)

///|
extern "js" fn ffi_svc_runners_send_local(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.sendLocal(options)

///|
extern "js" fn ffi_svc_runners_send(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.send(options)

///|
extern "js" fn ffi_svc_runners_notify(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.notify(options)

///|
extern "js" fn ffi_svc_runners_notify_local(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.notifyLocal(options)

///|
extern "js" fn ffi_svc_runners_on_runner_unavailable(
  self_ : @ffi.Js,
  address : @ffi.Js,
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
  self_ : @ffi.Js,
  address : @ffi.Js,
) -> @ffi.Js =
  #| (self_, address) => self_.make(address)

///|
extern "js" fn ffi_svc_rpc_client_protocol_codec_for(
  self_ : @ffi.Js,
  schema : @ffi.Js,
) -> @ffi.Js =
  #| (self_, schema) => self_.codecFor(schema)

///|
#module("effect/cluster/ShardId")
extern "js" fn ffi_shard_id_is_shard_id(u : @ffi.Js) -> @ffi.Js = "isShardId"

///|
#module("effect/cluster/ShardId")
extern "js" fn ffi_shard_id_make(group : @ffi.Js, id : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/cluster/ShardId")
extern "js" fn ffi_shard_id_to_string(shard_id : @ffi.Js) -> @ffi.Js = "toString"

///|
#module("effect/cluster/ShardId")
extern "js" fn ffi_shard_id_from_string_encoded(s : @ffi.Js) -> @ffi.Js = "fromStringEncoded"

///|
#module("effect/cluster/ShardId")
extern "js" fn ffi_shard_id_from_string(s : @ffi.Js) -> @ffi.Js = "fromString"

///|
extern "js" fn ffi_sharding_layer() -> @ffi.Js =
  #| () => import("effect/cluster/Sharding").then((m) => m.layer)

///|
extern "js" fn ffi_sharding_config_layer_defaults() -> @ffi.Js =
  #| () => import("effect/cluster/ShardingConfig").then((m) => m.layerDefaults)

///|
#module("effect/cluster/ShardingConfig")
extern "js" fn ffi_sharding_config_layer_from_env(options : @ffi.Js) -> @ffi.Js = "layerFromEnv"

///|
#module("effect/cluster/ShardingConfig")
extern "js" fn ffi_sharding_config_shard_group_config(
  config : @ffi.Js,
) -> @ffi.Js = "shardGroupConfig"

///|
#module("effect/cluster/ShardingRegistrationEvent")
extern "js" fn ffi_sharding_registration_event_entity_registered(
  args : @ffi.Js,
) -> @ffi.Js = "EntityRegistered"

///|
#module("effect/cluster/ShardingRegistrationEvent")
extern "js" fn ffi_sharding_registration_event_singleton_registered(
  args : @ffi.Js,
) -> @ffi.Js = "SingletonRegistered"

///|
#module("effect/cluster/ShardingRegistrationEvent")
extern "js" fn ffi_sharding_registration_event_match_(
  value : @ffi.Js,
  cases : @ffi.Js,
) -> @ffi.Js = "match"

///|
#module("effect/cluster/SingleRunner")
extern "js" fn ffi_single_runner_layer(options : @ffi.Js) -> @ffi.Js = "layer"

///|
#module("effect/cluster/Singleton")
extern "js" fn ffi_singleton_make(
  name : @ffi.Js,
  run : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "make"

///|
#module("effect/cluster/Snowflake")
extern "js" fn ffi_snowflake(input : @ffi.Js) -> @ffi.Js = "Snowflake"

///|
#module("effect/cluster/Snowflake")
extern "js" fn ffi_snowflake_make(options : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/cluster/Snowflake")
extern "js" fn ffi_snowflake_timestamp(snowflake : @ffi.Js) -> @ffi.Js = "timestamp"

///|
#module("effect/cluster/Snowflake")
extern "js" fn ffi_snowflake_date_time(snowflake : @ffi.Js) -> @ffi.Js = "dateTime"

///|
#module("effect/cluster/Snowflake")
extern "js" fn ffi_snowflake_machine_id(snowflake : @ffi.Js) -> @ffi.Js = "machineId"

///|
#module("effect/cluster/Snowflake")
extern "js" fn ffi_snowflake_sequence(snowflake : @ffi.Js) -> @ffi.Js = "sequence"

///|
#module("effect/cluster/Snowflake")
extern "js" fn ffi_snowflake_to_parts(snowflake : @ffi.Js) -> @ffi.Js = "toParts"

///|
extern "js" fn ffi_svc_generator_next_unsafe(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.nextUnsafe()

///|
extern "js" fn ffi_svc_generator_set_machine_id(
  self_ : @ffi.Js,
  machine_id : @ffi.Js,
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
