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
extern "js" fn ffi_svc_current_scheduled_time_node_inspect_symbol_281474976710706(
  self_ : CurrentScheduledTime,
) -> @ffi.Js =
  #| (self_) => self_.__@NodeInspectSymbol@281474976710706()

///|
#module("effect/cluster/ClusterCron")
extern "js" fn ffi_cron_make(options : @ffi.Js) -> @ffi.Js = "make"

///|
extern "js" fn ffi_svc_abandon_value_of(self_ : Abandon) -> @ffi.Js =
  #| (self_) => self_.valueOf()

///|
extern "js" fn ffi_svc_persisted_value_of(self_ : Persisted) -> @ffi.Js =
  #| (self_) => self_.valueOf()

///|
extern "js" fn ffi_svc_with_transaction_value_of(
  self_ : WithTransaction,
) -> @ffi.Js =
  #| (self_) => self_.valueOf()

///|
extern "js" fn ffi_svc_uninterruptible_to_string(
  self_ : Uninterruptible,
) -> @ffi.Js =
  #| (self_) => self_.toString()

///|
extern "js" fn ffi_svc_uninterruptible_value_of(
  self_ : Uninterruptible,
) -> @ffi.Js =
  #| (self_) => self_.valueOf()

///|
extern "js" fn ffi_svc_interrupt_on_termination_value_of(
  self_ : InterruptOnTermination,
) -> @ffi.Js =
  #| (self_) => self_.valueOf()

///|
#module("effect/cluster/ClusterSchema")
extern "js" fn ffi_schema_is_uninterruptible_for_server(
  context : Context,
) -> Bool = "isUninterruptibleForServer"

///|
#module("effect/cluster/ClusterSchema")
extern "js" fn ffi_schema_is_uninterruptible_for_client(
  context : Context,
) -> Bool = "isUninterruptibleForClient"

///|
extern "js" fn ffi_svc_client_tracing_enabled_value_of(
  self_ : ClientTracingEnabled,
) -> @ffi.Js =
  #| (self_) => self_.valueOf()

///|
extern "js" fn ffi_workflow_engine_layer() -> @ffi.Js =
  #| () => import("effect/cluster/ClusterWorkflowEngine").then((m) => m.layer)

///|
#module("effect/cluster/DeliverAt")
extern "js" fn ffi_deliver_at_is_deliver_at(self_ : @ffi.Js) -> Bool = "isDeliverAt"

///|
#module("effect/cluster/DeliverAt")
extern "js" fn ffi_deliver_at_to_millis(
  self_ : @ffi.Js,
) -> DeliverAtToMillisOut = "toMillis"

///|
#module("effect/cluster/Entity")
extern "js" fn ffi_entity_is_entity(u : @ffi.Js) -> Bool = "isEntity"

///|
#module("effect/cluster/Entity")
extern "js" fn ffi_entity_make(type_ : @ffi.Js, protocol : @ffi.Js) -> Entity = "make"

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
extern "js" fn ffi_svc_current_runner_address_node_inspect_symbol_281474976710706(
  self_ : CurrentRunnerAddress,
) -> @ffi.Js =
  #| (self_) => self_.__@NodeInspectSymbol@281474976710706()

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
  self_ : @ffi.Js,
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
  options : EntityAddressOptions,
) -> EntityAddress = "make"

///|
#module("effect/cluster/EntityId")
extern "js" fn ffi_entity_id_make(id : String) -> EntityIdMakeOut = "make"

///|
#module("effect/cluster/EntityProxy")
extern "js" fn ffi_entity_proxy_to_rpc_group(entity : Entity) -> RpcGroup = "toRpcGroup"

///|
#module("effect/cluster/EntityProxy")
extern "js" fn ffi_entity_proxy_to_http_api_group(
  name : @ffi.Js,
  entity : Entity,
) -> HttpApiGroup = "toHttpApiGroup"

///|
#module("effect/cluster/EntityProxyServer")
extern "js" fn ffi_entity_proxy_server_layer_http_api(
  api : ClusterHttpApi,
  identifier : Identifier,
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
extern "js" fn ffi_entity_type_make(value : String) -> EntityTypeMakeOut = "make"

///|
#module("effect/cluster/Envelope")
extern "js" fn ffi_envelope_is_envelope(u : @ffi.Js) -> Bool = "isEnvelope"

///|
#module("effect/cluster/Envelope")
extern "js" fn ffi_envelope_make_request(options : @ffi.Js) -> Request = "makeRequest"

///|
#module("effect/cluster/Envelope")
extern "js" fn ffi_envelope_primary_key(
  envelope : Envelope,
) -> EnvelopePrimaryKeyOut = "primaryKey"

///|
#module("effect/cluster/Envelope")
extern "js" fn ffi_envelope_primary_key_by_address(
  options : EnvelopeOptions,
) -> String = "primaryKeyByAddress"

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
extern "js" fn ffi_svc_k8s_http_client_node_inspect_symbol_281474976710706(
  self_ : K8sHttpClient,
) -> @ffi.Js =
  #| (self_) => self_.__@NodeInspectSymbol@281474976710706()

///|
extern "js" fn ffi_svc_k8s_http_client_preprocess(
  self_ : K8sHttpClient,
  request : HttpClientRequest,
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
  request : HttpClientRequest,
) -> @ffi.Js =
  #| (self_, request) => self_.execute(request)

///|
extern "js" fn ffi_opts_k8s_http_client_get_options(
  url_params : @ffi.Js,
  hash : @ffi.Js,
  headers : @ffi.Js,
  accept : @ffi.Js,
  accept_json : @ffi.Js,
) -> @ffi.Js =
  #| (urlParams, hash, headers, accept, acceptJson) => {
  #|   const _o = {};
  #|   if (urlParams !== undefined) _o["urlParams"] = urlParams;
  #|   if (hash !== undefined) _o["hash"] = hash;
  #|   if (headers !== undefined) _o["headers"] = headers;
  #|   if (accept !== undefined) _o["accept"] = accept;
  #|   if (acceptJson !== undefined) _o["acceptJson"] = acceptJson;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_svc_k8s_http_client_get(
  self_ : K8sHttpClient,
  url : K8sHttpClientGetUrl,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, url, options) => self_.get(url, options)

///|
extern "js" fn ffi_opts_k8s_http_client_query_options(
  url_params : @ffi.Js,
  hash : @ffi.Js,
  headers : @ffi.Js,
  accept : @ffi.Js,
  accept_json : @ffi.Js,
) -> @ffi.Js =
  #| (urlParams, hash, headers, accept, acceptJson) => {
  #|   const _o = {};
  #|   if (urlParams !== undefined) _o["urlParams"] = urlParams;
  #|   if (hash !== undefined) _o["hash"] = hash;
  #|   if (headers !== undefined) _o["headers"] = headers;
  #|   if (accept !== undefined) _o["accept"] = accept;
  #|   if (acceptJson !== undefined) _o["acceptJson"] = acceptJson;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_svc_k8s_http_client_query(
  self_ : K8sHttpClient,
  url : K8sHttpClientQueryUrl,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, url, options) => self_.query(url, options)

///|
extern "js" fn ffi_opts_k8s_http_client_head_options(
  url_params : @ffi.Js,
  hash : @ffi.Js,
  headers : @ffi.Js,
  accept : @ffi.Js,
  accept_json : @ffi.Js,
) -> @ffi.Js =
  #| (urlParams, hash, headers, accept, acceptJson) => {
  #|   const _o = {};
  #|   if (urlParams !== undefined) _o["urlParams"] = urlParams;
  #|   if (hash !== undefined) _o["hash"] = hash;
  #|   if (headers !== undefined) _o["headers"] = headers;
  #|   if (accept !== undefined) _o["accept"] = accept;
  #|   if (acceptJson !== undefined) _o["acceptJson"] = acceptJson;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_svc_k8s_http_client_head(
  self_ : K8sHttpClient,
  url : K8sHttpClientHeadUrl,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, url, options) => self_.head(url, options)

///|
extern "js" fn ffi_opts_k8s_http_client_post_options(
  url_params : @ffi.Js,
  hash : @ffi.Js,
  headers : @ffi.Js,
  accept : @ffi.Js,
  accept_json : @ffi.Js,
) -> @ffi.Js =
  #| (urlParams, hash, headers, accept, acceptJson) => {
  #|   const _o = {};
  #|   if (urlParams !== undefined) _o["urlParams"] = urlParams;
  #|   if (hash !== undefined) _o["hash"] = hash;
  #|   if (headers !== undefined) _o["headers"] = headers;
  #|   if (accept !== undefined) _o["accept"] = accept;
  #|   if (acceptJson !== undefined) _o["acceptJson"] = acceptJson;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_svc_k8s_http_client_post(
  self_ : K8sHttpClient,
  url : K8sHttpClientPostUrl,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, url, options) => self_.post(url, options)

///|
extern "js" fn ffi_opts_k8s_http_client_patch_options(
  url_params : @ffi.Js,
  hash : @ffi.Js,
  headers : @ffi.Js,
  accept : @ffi.Js,
  accept_json : @ffi.Js,
) -> @ffi.Js =
  #| (urlParams, hash, headers, accept, acceptJson) => {
  #|   const _o = {};
  #|   if (urlParams !== undefined) _o["urlParams"] = urlParams;
  #|   if (hash !== undefined) _o["hash"] = hash;
  #|   if (headers !== undefined) _o["headers"] = headers;
  #|   if (accept !== undefined) _o["accept"] = accept;
  #|   if (acceptJson !== undefined) _o["acceptJson"] = acceptJson;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_svc_k8s_http_client_patch(
  self_ : K8sHttpClient,
  url : K8sHttpClientPatchUrl,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, url, options) => self_.patch(url, options)

///|
extern "js" fn ffi_opts_k8s_http_client_put_options(
  url_params : @ffi.Js,
  hash : @ffi.Js,
  headers : @ffi.Js,
  accept : @ffi.Js,
  accept_json : @ffi.Js,
) -> @ffi.Js =
  #| (urlParams, hash, headers, accept, acceptJson) => {
  #|   const _o = {};
  #|   if (urlParams !== undefined) _o["urlParams"] = urlParams;
  #|   if (hash !== undefined) _o["hash"] = hash;
  #|   if (headers !== undefined) _o["headers"] = headers;
  #|   if (accept !== undefined) _o["accept"] = accept;
  #|   if (acceptJson !== undefined) _o["acceptJson"] = acceptJson;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_svc_k8s_http_client_put(
  self_ : K8sHttpClient,
  url : K8sHttpClientPutUrl,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, url, options) => self_.put(url, options)

///|
extern "js" fn ffi_opts_k8s_http_client_del_options(
  url_params : @ffi.Js,
  hash : @ffi.Js,
  headers : @ffi.Js,
  accept : @ffi.Js,
  accept_json : @ffi.Js,
) -> @ffi.Js =
  #| (urlParams, hash, headers, accept, acceptJson) => {
  #|   const _o = {};
  #|   if (urlParams !== undefined) _o["urlParams"] = urlParams;
  #|   if (hash !== undefined) _o["hash"] = hash;
  #|   if (headers !== undefined) _o["headers"] = headers;
  #|   if (accept !== undefined) _o["accept"] = accept;
  #|   if (acceptJson !== undefined) _o["acceptJson"] = acceptJson;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_svc_k8s_http_client_del(
  self_ : K8sHttpClient,
  url : K8sHttpClientDelUrl,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, url, options) => self_.del(url, options)

///|
extern "js" fn ffi_opts_k8s_http_client_options_options(
  url_params : @ffi.Js,
  hash : @ffi.Js,
  headers : @ffi.Js,
  accept : @ffi.Js,
  accept_json : @ffi.Js,
) -> @ffi.Js =
  #| (urlParams, hash, headers, accept, acceptJson) => {
  #|   const _o = {};
  #|   if (urlParams !== undefined) _o["urlParams"] = urlParams;
  #|   if (hash !== undefined) _o["hash"] = hash;
  #|   if (headers !== undefined) _o["headers"] = headers;
  #|   if (accept !== undefined) _o["accept"] = accept;
  #|   if (acceptJson !== undefined) _o["acceptJson"] = acceptJson;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_svc_k8s_http_client_options(
  self_ : K8sHttpClient,
  url : K8sHttpClientOptionsUrl,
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
extern "js" fn ffi_opts_k8s_http_client_options(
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
#module("effect/cluster/K8sHttpClient")
extern "js" fn ffi_k8s_http_client_make_get_pods(options : @ffi.Js) -> @ffi.Js = "makeGetPods"

///|
#module("effect/cluster/MachineId")
extern "js" fn ffi_machine_id_make(id : Int32) -> MachineIdMakeOut = "make"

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
  requests : FixedArray[@ffi.Js],
) -> @ffi.Js =
  #| (self_, requests) => self_.repliesFor(requests)

///|
extern "js" fn ffi_svc_message_storage_replies_for_unfiltered(
  self_ : MessageStorage,
  request_ids : FixedArray[@ffi.Js],
) -> @ffi.Js =
  #| (self_, requestIds) => self_.repliesForUnfiltered(requestIds)

///|
extern "js" fn ffi_svc_message_storage_request_id_for_primary_key(
  self_ : MessageStorage,
  options : MessageStorageRequestIdForPrimaryKeyOptions,
) -> @ffi.Js =
  #| (self_, options) => self_.requestIdForPrimaryKey(options)

///|
extern "js" fn ffi_svc_message_storage_register_reply_handler(
  self_ : MessageStorage,
  message : IncomingRequest,
) -> @ffi.Js =
  #| (self_, message) => self_.registerReplyHandler(message)

///|
extern "js" fn ffi_opts_message_storage_unregister_reply_handler_options(
  interrupt : @ffi.Js,
) -> @ffi.Js =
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
extern "js" fn ffi_opts_message_storage_unregister_shard_reply_handlers_options(
  interrupt : @ffi.Js,
) -> @ffi.Js =
  #| (interrupt) => {
  #|   const _o = {};
  #|   if (interrupt !== undefined) _o["interrupt"] = interrupt;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_svc_message_storage_unregister_shard_reply_handlers(
  self_ : MessageStorage,
  shard_id : ShardId,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, shardId, options) => self_.unregisterShardReplyHandlers(shardId, options)

///|
extern "js" fn ffi_opts_message_storage_unprocessed_messages_options(
  limit : @ffi.Js,
) -> @ffi.Js =
  #| (limit) => {
  #|   const _o = {};
  #|   if (limit !== undefined) _o["limit"] = limit;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_svc_message_storage_unprocessed_messages(
  self_ : MessageStorage,
  shard_ids : FixedArray[@ffi.Js],
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, shardIds, options) => self_.unprocessedMessages(shardIds, options)

///|
extern "js" fn ffi_svc_message_storage_unprocessed_messages_by_id(
  self_ : MessageStorage,
  message_ids : FixedArray[@ffi.Js],
) -> @ffi.Js =
  #| (self_, messageIds) => self_.unprocessedMessagesById(messageIds)

///|
extern "js" fn ffi_svc_message_storage_reset_shards(
  self_ : MessageStorage,
  shard_ids : FixedArray[@ffi.Js],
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
  request_ids : FixedArray[@ffi.Js],
) -> @ffi.Js =
  #| (self_, requestIds) => self_.resetRequests(requestIds)

///|
extern "js" fn ffi_svc_message_storage_reset_addresses(
  self_ : MessageStorage,
  addresses : FixedArray[@ffi.Js],
) -> @ffi.Js =
  #| (self_, addresses) => self_.resetAddresses(addresses)

///|
extern "js" fn ffi_svc_message_storage_clear_address(
  self_ : MessageStorage,
  address : EntityAddress,
) -> @ffi.Js =
  #| (self_, address) => self_.clearAddress(address)

///|
extern "js" fn ffi_svc_message_storage_delete_processed(
  self_ : MessageStorage,
  options : MessageStorageDeleteProcessedOptions,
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
extern "js" fn ffi_message_storage_make(
  storage : MessageStorageStorage,
) -> @ffi.Js = "make"

///|
#module("effect/cluster/MessageStorage")
extern "js" fn ffi_message_storage_make_encoded(encoded : Encoded) -> @ffi.Js = "makeEncoded"

///|
extern "js" fn ffi_svc_memory_transaction_value_of(
  self_ : MemoryTransaction,
) -> @ffi.Js =
  #| (self_) => self_.valueOf()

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
extern "js" fn ffi_reply(rpc : @ffi.Js, codec_for : CodecFor) -> Codec = "Reply"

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
extern "js" fn ffi_outgoing_request_serialize_last_received(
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
extern "js" fn ffi_opts_runner_health_options_2(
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
  shard_ids : FixedArray[@ffi.Js],
) -> @ffi.Js =
  #| (self_, address, shardIds) => self_.acquire(address, shardIds)

///|
extern "js" fn ffi_svc_runner_storage_refresh(
  self_ : RunnerStorage,
  address : RunnerAddress,
  shard_ids : FixedArray[@ffi.Js],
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
  options : RunnersSendLocalOptions,
) -> @ffi.Js =
  #| (self_, options) => self_.sendLocal(options)

///|
extern "js" fn ffi_svc_runners_send(
  self_ : Runners,
  options : RunnersSendOptions,
) -> @ffi.Js =
  #| (self_, options) => self_.send(options)

///|
extern "js" fn ffi_svc_runners_notify(
  self_ : Runners,
  options : RunnersNotifyOptions,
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
extern "js" fn ffi_runners_make(options : RunnersOptions) -> @ffi.Js = "make"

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
#module("effect/cluster/ShardId")
extern "js" fn ffi_shard_id_to_string(shard_id : ShardIdShardId) -> String = "toString"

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
#module("effect/cluster/ShardingConfig")
extern "js" fn ffi_sharding_config_layer_from_env(options : @ffi.Js) -> @ffi.Js = "layerFromEnv"

///|
#module("effect/cluster/ShardingConfig")
extern "js" fn ffi_sharding_config_shard_group_config(
  config : ShardingConfigConfig,
) -> ShardingConfigShardGroupConfigOut = "shardGroupConfig"

///|
#module("effect/cluster/ShardingRegistrationEvent")
extern "js" fn ffi_sharding_registration_event_entity_registered(
  args : ShardingRegistrationEventArgs,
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
#module("effect/cluster/Snowflake")
extern "js" fn ffi_snowflake_make(options : SnowflakeOptions) -> Snowflake = "make"

///|
#module("effect/cluster/Snowflake")
extern "js" fn ffi_snowflake_timestamp(snowflake : Snowflake) -> Double = "timestamp"

///|
#module("effect/cluster/Snowflake")
extern "js" fn ffi_snowflake_date_time(snowflake : Snowflake) -> Utc = "dateTime"

///|
#module("effect/cluster/Snowflake")
extern "js" fn ffi_snowflake_machine_id(
  snowflake : Snowflake,
) -> SnowflakeMachineIdOut = "machineId"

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
  machine_id : GeneratorSetMachineIdMachineId,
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
extern "js" fn ffi_opts_sql_message_storage_options_2(
  prefix : @ffi.Js,
) -> @ffi.Js =
  #| (prefix) => {
  #|   const _o = {};
  #|   if (prefix !== undefined) _o["prefix"] = prefix;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/cluster/SqlMessageStorage")
extern "js" fn ffi_sql_message_storage_make_encoded_storage(
  options : @ffi.Js,
) -> @ffi.Js = "makeEncodedStorage"

///|
extern "js" fn ffi_opts_sql_message_storage_options_3(
  prefix : @ffi.Js,
) -> @ffi.Js =
  #| (prefix) => {
  #|   const _o = {};
  #|   if (prefix !== undefined) _o["prefix"] = prefix;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/cluster/SqlMessageStorage")
extern "js" fn ffi_sql_message_storage_make(options : @ffi.Js) -> @ffi.Js = "make"

///|
extern "js" fn ffi_opts_sql_message_storage_options_4(
  prefix : @ffi.Js,
) -> @ffi.Js =
  #| (prefix) => {
  #|   const _o = {};
  #|   if (prefix !== undefined) _o["prefix"] = prefix;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/cluster/SqlMessageStorage")
extern "js" fn ffi_sql_message_storage_migrations(options : @ffi.Js) -> @ffi.Js = "migrations"

///|
extern "js" fn ffi_opts_sql_message_storage_options_5(
  prefix : @ffi.Js,
) -> @ffi.Js =
  #| (prefix) => {
  #|   const _o = {};
  #|   if (prefix !== undefined) _o["prefix"] = prefix;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/cluster/SqlMessageStorage")
extern "js" fn ffi_sql_message_storage_layer_migrations(
  options : @ffi.Js,
) -> @ffi.Js = "layerMigrations"

///|
extern "js" fn ffi_opts_sql_message_storage_options_6(
  prefix : @ffi.Js,
) -> @ffi.Js =
  #| (prefix) => {
  #|   const _o = {};
  #|   if (prefix !== undefined) _o["prefix"] = prefix;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/cluster/SqlMessageStorage")
extern "js" fn ffi_sql_message_storage_layer_storage(
  options : @ffi.Js,
) -> @ffi.Js = "layerStorage"

///|
extern "js" fn ffi_opts_sql_message_storage_options_7(
  prefix : @ffi.Js,
) -> @ffi.Js =
  #| (prefix) => {
  #|   const _o = {};
  #|   if (prefix !== undefined) _o["prefix"] = prefix;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/cluster/SqlMessageStorage")
extern "js" fn ffi_sql_message_storage_layer_with(options : @ffi.Js) -> @ffi.Js = "layerWith"

///|
extern "js" fn ffi_sql_message_storage_layer() -> @ffi.Js =
  #| () => import("effect/cluster/SqlMessageStorage").then((m) => m.layer)

///|
extern "js" fn ffi_opts_sql_runner_storage_options(prefix : @ffi.Js) -> @ffi.Js =
  #| (prefix) => {
  #|   const _o = {};
  #|   if (prefix !== undefined) _o["prefix"] = prefix;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/cluster/SqlRunnerStorage")
extern "js" fn ffi_sql_runner_storage_make(options : @ffi.Js) -> @ffi.Js = "make"

///|
extern "js" fn ffi_opts_sql_runner_storage_options_2(
  prefix : @ffi.Js,
) -> @ffi.Js =
  #| (prefix) => {
  #|   const _o = {};
  #|   if (prefix !== undefined) _o["prefix"] = prefix;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/cluster/SqlRunnerStorage")
extern "js" fn ffi_sql_runner_storage_migrations(options : @ffi.Js) -> @ffi.Js = "migrations"

///|
extern "js" fn ffi_opts_sql_runner_storage_options_3(
  prefix : @ffi.Js,
) -> @ffi.Js =
  #| (prefix) => {
  #|   const _o = {};
  #|   if (prefix !== undefined) _o["prefix"] = prefix;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/cluster/SqlRunnerStorage")
extern "js" fn ffi_sql_runner_storage_layer_migrations(
  options : @ffi.Js,
) -> @ffi.Js = "layerMigrations"

///|
extern "js" fn ffi_opts_sql_runner_storage_options_4(
  prefix : @ffi.Js,
) -> @ffi.Js =
  #| (prefix) => {
  #|   const _o = {};
  #|   if (prefix !== undefined) _o["prefix"] = prefix;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/cluster/SqlRunnerStorage")
extern "js" fn ffi_sql_runner_storage_layer_storage(
  options : @ffi.Js,
) -> @ffi.Js = "layerStorage"

///|
extern "js" fn ffi_opts_sql_runner_storage_options_5(
  prefix : @ffi.Js,
) -> @ffi.Js =
  #| (prefix) => {
  #|   const _o = {};
  #|   if (prefix !== undefined) _o["prefix"] = prefix;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/cluster/SqlRunnerStorage")
extern "js" fn ffi_sql_runner_storage_layer_with(options : @ffi.Js) -> @ffi.Js = "layerWith"

///|
extern "js" fn ffi_sql_runner_storage_layer() -> @ffi.Js =
  #| () => import("effect/cluster/SqlRunnerStorage").then((m) => m.layer)

///|
extern "js" fn ffi_test_runner_layer() -> @ffi.Js =
  #| () => import("effect/cluster/TestRunner").then((m) => m.layer)
