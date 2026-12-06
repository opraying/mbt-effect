///|
#module("effect/cluster/Entity")
extern "js" fn ffi_entity_from_rpc_group(
  entity_type : String,
  group : @ffi.Js,
) -> @ffi.Js = "fromRpcGroup"

///|
extern "js" fn ffi_entity_to_layer(
  entity : @ffi.Js,
  build_effect : @ffi.Js,
) -> @ffi.Js =
  #| (entity, buildEffect) => entity.toLayer(buildEffect)

///|
extern "js" fn ffi_entity_handlers_obj(
  tags : FixedArray[String],
  fns : FixedArray[@ffi.Js],
) -> @ffi.Js =
  #| (tags, fns) => {
  #|   const out = {}
  #|   for (let i = 0; i < tags.length; i++) {
  #|     const f = fns[i]
  #|     out[tags[i]] = (envelope) => f(envelope.address.entityId, envelope.payload)
  #|   }
  #|   return out
  #| }

///|
#module("effect/cluster/Entity")
extern "js" fn ffi_entity_make_test_client(
  entity : @ffi.Js,
  entity_layer : @ffi.Js,
) -> @ffi.Js = "makeTestClient"

///|
extern "js" fn ffi_entity_client_for_id(
  factory : @ffi.Js,
  entity_id : String,
) -> @ffi.Js =
  #| (factory, entityId) => factory(entityId)

///|
extern "js" fn ffi_entity_client_call(
  client : @ffi.Js,
  tag : String,
  payload : @ffi.Js,
) -> @ffi.Js =
  #| (client, tag, payload) => client[tag](payload)

///|
extern "js" fn ffi_cluster_is_transport_error(e : @ffi.Js) -> Bool =
  #| (e) => Boolean(e && typeof e === "object" && (e._tag === "MailboxFull" || e._tag === "AlreadyProcessingMessage" || e._tag === "PersistenceError" || e._tag === "EntityNotAssignedToRunner" || e._tag === "RunnerUnavailable" || e._tag === "RpcClientError"))

///|
extern "js" fn ffi_cluster_rpc_matches_error(
  rpc : @ffi.Js,
  e : @ffi.Js,
  check_schema : (@ffi.Js, @ffi.Js) -> Bool,
) -> Bool =
  #| (rpc, e, checkSchema) => {
  #|   if (rpc && rpc.errorSchema && checkSchema(rpc.errorSchema, e)) return true;
  #|   if (rpc && rpc.middlewares) {
  #|     for (const mw of rpc.middlewares) {
  #|       if (mw && mw.error && checkSchema(mw.error, e)) return true;
  #|     }
  #|   }
  #|   return false;
  #| }

///|
#module("effect/Layer")
extern "js" fn ffi_cluster_layer_provide_merge(
  layer : @ffi.Js,
  that : @ffi.Js,
) -> @ffi.Js = "provideMerge"

///|
extern "js" fn ffi_cluster_import_test_runner_raw(
  provide_merge : (@ffi.Js, @ffi.Js) -> @ffi.Js,
) -> @ffi.Js =
  #| (provideMerge) => Promise.all([import("effect/cluster/TestRunner"), import("effect/cluster/ShardingConfig")]).then(([TR, SC]) => provideMerge(TR.layer, SC.layer()))

///|
fn ffi_cluster_import_test_runner() -> @ffi.Js {
  ffi_cluster_import_test_runner_raw(fn(a, b) {
    ffi_cluster_layer_provide_merge(a, b)
  })
}

///|
extern "js" fn ffi_entity_type(entity : @ffi.Js) -> String =
  #| (e) => String(e.type ?? "")

///|
extern "js" fn ffi_entity_protocol(entity : @ffi.Js) -> @ffi.Js =
  #| (e) => e.protocol

///|
extern "js" fn ffi_entity_get_shard_group(
  entity : @ffi.Js,
  entity_id : String,
) -> String =
  #| (e, id) => String(e.getShardGroup(id))

///|
extern "js" fn ffi_entity_get_shard_id(
  entity : @ffi.Js,
  entity_id : String,
) -> @ffi.Js =
  #| (e, id) => e.getShardId(id)

///|
extern "js" fn ffi_sharding_active_entity_count(sharding : @ffi.Js) -> @ffi.Js =
  #| (s) => s.activeEntityCount

///|
extern "js" fn ffi_sharding_get_shard_id(
  sharding : @ffi.Js,
  entity_id : String,
  group : String,
) -> @ffi.Js =
  #| (s, id, group) => s.getShardId(id, group)

///|
extern "js" fn ffi_sharding_has_shard_id(
  sharding : @ffi.Js,
  shard_id : @ffi.Js,
) -> Bool =
  #| (s, sid) => Boolean(s.hasShardId(sid))

///|
extern "js" fn ffi_sharding_poll_storage(sharding : @ffi.Js) -> @ffi.Js =
  #| (s) => s.pollStorage

///|
extern "js" fn ffi_sharding_get_snowflake(sharding : @ffi.Js) -> @ffi.Js =
  #| (s) => s.getSnowflake

// -----------------------------------------------------------------------------
// Cluster Parity FFI (ClusterCron, ClusterError, ClusterMetrics, Workflow, ...)
// -----------------------------------------------------------------------------

///|
extern "js" fn ffi_cl_new_obj() -> @ffi.Js =
  #| () => ({})

///|
extern "js" fn ffi_cl_set_prop(
  obj : @ffi.Js,
  key : String,
  val : @ffi.Js,
) -> Unit =
  #| (o, k, v) => { o[k] = v; }

///|
extern "js" fn ffi_cl_get_prop(obj : @ffi.Js, key : String) -> @ffi.Js =
  #| (o, k) => o[k]

///|
extern "js" fn ffi_cl_call1(f : @ffi.Js, a : @ffi.Js) -> @ffi.Js =
  #| (f, a) => f(a)

///|
extern "js" fn ffi_cl_call2(f : @ffi.Js, a : @ffi.Js, b : @ffi.Js) -> @ffi.Js =
  #| (f, a, b) => f(a, b)

///|
extern "js" fn ffi_cl_bigint_hi(b : @ffi.Js) -> Double =
  #| (b) => Number(BigInt.asIntN(32, b >> 32n))

///|
extern "js" fn ffi_cl_bigint_lo(b : @ffi.Js) -> Double =
  #| (b) => Number(BigInt.asUintN(32, b))

///|
extern "js" fn ffi_cl_bigint_from_halves(hi : Int32, lo : Double) -> @ffi.Js =
  #| (hi, lo) => (BigInt(hi) << 32n) | BigInt(lo)

///|
extern "js" fn ffi_cl_str_to_bigint(s : String) -> @ffi.Js =
  #| (s) => BigInt(s)

///|
extern "js" fn ffi_cl_bigint_to_str(b : @ffi.Js) -> String =
  #| (b) => String(b)

///|
extern "js" fn ffi_cl_js_map_entries(m : @ffi.Js) -> FixedArray[@ffi.Js] =
  #| (m) => Array.from(m.entries())

///|
extern "js" fn ffi_cl_pair_first(pair : @ffi.Js) -> @ffi.Js =
  #| (p) => p[0]

///|
extern "js" fn ffi_cl_pair_second(pair : @ffi.Js) -> @ffi.Js =
  #| (p) => p[1]

///|
extern "js" fn ffi_cl_is_unbounded(v : @ffi.Js) -> Bool =
  #| (v) => v === "unbounded"

///|
extern "js" fn ffi_cl_is_null_or_undef(v : @ffi.Js) -> Bool =
  #| (v) => v == null

///|
#module("effect/Metric")
extern "js" fn ffi_cl_metric_gauge(
  name : String,
  opts : @ffi.Js,
) -> @Observe.Gauge = "gauge"

///|
#module("effect/Metric")
extern "js" fn ffi_cl_metric_timer(
  name : String,
  opts : @ffi.Js,
) -> @Observe.Histogram = "timer"

///|
#module("effect/Metric")
extern "js" fn ffi_cl_metric_value(metric : @ffi.Js) -> @ffi.Js = "value"

///|
#module("effect/Metric")
extern "js" fn ffi_cl_metric_update(
  metric : @ffi.Js,
  value : @ffi.Js,
) -> @ffi.Js = "update"

///|
extern "js" fn ffi_cl_metric_gauge_bigint_opts() -> @ffi.Js =
  #| () => ({ bigint: true })

///|
extern "js" fn ffi_cl_metric_timer_opts(desc : String) -> @ffi.Js =
  #| (description) => ({ description })

///|
#module("effect/Schema")
extern "js" fn ffi_cl_schema_brand(identifier : String) -> @ffi.Js = "brand"

///|
#module("effect/Schema")
extern "js" fn ffi_cl_schema_struct(fields : @ffi.Js) -> @ffi.Js = "Struct"

///|
#module("effect/Schema")
extern "js" fn ffi_cl_schema_tag(value : String) -> @ffi.Js = "tag"

///|
#module("effect/Schema")
extern "js" fn ffi_cl_schema_optional(schema : @ffi.Js) -> @ffi.Js = "optional"

///|
#module("effect/Schema")
extern "js" fn ffi_cl_schema_null_or(schema : @ffi.Js) -> @ffi.Js = "NullOr"

///|
#module("effect/Schema")
extern "js" fn ffi_cl_schema_array(schema : @ffi.Js) -> @ffi.Js = "Array"

///|
#module("effect/Schema")
extern "js" fn ffi_cl_schema_union(members : FixedArray[@ffi.Js]) -> @ffi.Js = "Union"

///|
#module("effect/Schema")
extern "js" fn ffi_cl_schema_mutable(schema : @ffi.Js) -> @ffi.Js = "mutable"

///|
#module("effect/Schema")
extern "js" fn ffi_cl_schema_to_codec_json(schema : @ffi.Js) -> @ffi.Js = "toCodecJson"

///|
#module("effect/Schema")
extern "js" fn ffi_cl_schema_decode_to(
  target : @ffi.Js,
  transformation : @ffi.Js,
) -> @ffi.Js = "decodeTo"

///|
#module("effect/Schema")
extern "js" fn ffi_cl_schema_declare(
  pred : (@ffi.Js) -> Bool,
  annotations : @ffi.Js,
) -> @ffi.Js = "declare"

///|
#module("effect/Schema")
extern "js" fn ffi_cl_schema_link() -> @ffi.Js = "link"

///|
#module("effect/Schema")
extern "js" fn ffi_cl_schema_class(id : String) -> @ffi.Js = "Class"

///|
#module("effect/Schema")
extern "js" fn ffi_cl_schema_error(id : String) -> @ffi.Js = "Error"

///|
#module("effect/Schema")
extern "js" fn ffi_cl_schema_defect() -> @ffi.Js = "Defect"

///|
#module("effect/Schema")
extern "js" fn ffi_cl_schema_is_greater_than(n : Double) -> @ffi.Js = "isGreaterThan"

///|
#module("effect/SchemaTransformation")
extern "js" fn ffi_cl_st_transform(opts : @ffi.Js) -> @ffi.Js = "transform"

///|
#module("effect/SchemaTransformation")
extern "js" fn ffi_cl_st_passthrough() -> @ffi.Js = "passthrough"

///|
#module("effect/Config")
extern "js" fn ffi_cl_config_all(fields : @ffi.Js) -> @ffi.Js = "all"

///|
#module("effect/Config")
extern "js" fn ffi_cl_config_string(name : String) -> @ffi.Js = "String"

///|
#module("effect/Config")
extern "js" fn ffi_cl_config_int(name : String) -> @ffi.Js = "Int"

///|
#module("effect/Config")
extern "js" fn ffi_cl_config_boolean(name : String) -> @ffi.Js = "Boolean"

///|
#module("effect/Config")
extern "js" fn ffi_cl_config_duration(name : String) -> @ffi.Js = "Duration"

///|
#module("effect/Config")
extern "js" fn ffi_cl_config_array(schema : @ffi.Js, name : String) -> @ffi.Js = "Array"

///|
#module("effect/Config")
extern "js" fn ffi_cl_config_schema(schema : @ffi.Js, name : String) -> @ffi.Js = "schema"

///|
#module("effect/Config")
extern "js" fn ffi_cl_config_with_default(val : @ffi.Js) -> @ffi.Js = "withDefault"

///|
#module("effect/Config")
extern "js" fn ffi_cl_config_map(f : (@ffi.Js) -> @ffi.Js) -> @ffi.Js = "map"

///|
#module("effect/Config")
extern "js" fn ffi_cl_config_option(cfg : @ffi.Js) -> @ffi.Js = "option"

///|
#module("effect/Data")
extern "js" fn ffi_cl_data_tagged_class(tag : String) -> @ffi.Js = "TaggedClass"

///|
#module("effect/Data")
extern "js" fn ffi_cl_data_tagged_enum() -> @ffi.Js = "taggedEnum"

///|
#module("effect/Option")
extern "js" fn ffi_cl_option_some(v : @ffi.Js) -> @ffi.Js = "some"

///|
#module("effect/Option")
extern "js" fn ffi_cl_option_none() -> @ffi.Js = "none"

///|
#module("effect/Effect")
extern "js" fn ffi_cl_effect_run_sync(eff : @ffi.Js) -> @ffi.Js = "runSync"

///|
#module("effect/Effect")
extern "js" fn ffi_cl_effect_succeed(v : @ffi.Js) -> @ffi.Js = "succeed"

///|
#module("effect/Effect")
extern "js" fn ffi_cl_effect_fail(e : @ffi.Js) -> @ffi.Js = "fail"

///|
#module("effect/Exit")
extern "js" fn ffi_cl_exit_succeed(v : @ffi.Js) -> @Effect.ExitRaw = "succeed"

///|
#module("effect/Exit")
extern "js" fn ffi_cl_exit_fail_cause(c : @Effect.CauseRaw) -> @Effect.ExitRaw = "failCause"

///|
#module("effect/Duration")
extern "js" fn ffi_cl_duration_from_input_unsafe(
  d : @ffi.Js,
) -> @Effect.Duration = "fromInputUnsafe"

///|
#module("effect/rpc/Rpc")
extern "js" fn ffi_cl_rpc_make(tag : String, opts : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/rpc/RpcGroup")
extern "js" fn ffi_cl_rpc_group_make(
  r1 : @ffi.Js,
  r2 : @ffi.Js,
  r3 : @ffi.Js,
  r4 : @ffi.Js,
  r5 : @ffi.Js,
) -> @Rpc.RpcGroup = "make"

///|
extern "js" fn ffi_cl_pipe(x : @ffi.Js, op : @ffi.Js) -> @ffi.Js =
  #| (x, op) => x.pipe(op)

///|
extern "js" fn ffi_cl_schema_check(s : @ffi.Js, chk : @ffi.Js) -> @ffi.Js =
  #| (s, chk) => s.check(chk)

///|
extern "js" fn ffi_cl_new1(cls : @ffi.Js, arg : @ffi.Js) -> @ffi.Js =
  #| (Cls, arg) => new Cls(arg)

///|
extern "js" fn ffi_cl_with_type_id(
  obj : @ffi.Js,
  type_id_key : String,
) -> @ffi.Js =
  #| (obj, typeId) => {
  #|   obj[typeId] = typeId;
  #|   return obj;
  #| }

///|
extern "js" fn ffi_cl_envelope_subclass(
  base_cls : @ffi.Js,
  type_id_key : String,
) -> @ffi.Js =
  #| (Base, typeId) => class extends Base {
  #|   constructor(props, dv) {
  #|     super(props, dv);
  #|     this[typeId] = typeId;
  #|   }
  #|   withRequestId(requestId) {
  #|     return new this.constructor({ ...this, requestId });
  #|   }
  #| }

///|
extern "js" fn ffi_cl_type_id_subclass(
  base_cls : @ffi.Js,
  type_id_key : String,
) -> @ffi.Js =
  #| (Base, typeId) => class extends Base {
  #|   constructor(props, dv) {
  #|     super(props, dv);
  #|     this[typeId] = typeId;
  #|   }
  #| }

///|
extern "js" fn ffi_cl_opaque_hole_opts(linked : @ffi.Js) -> @ffi.Js =
  #| (linked) => ({
  #|   expected: "an already-encoded value",
  #|   toCodecJson: () => undefined,
  #|   toCodec: () => linked
  #| })

///|
extern "js" fn ffi_cl_declare_id_opts(identifier : String) -> @ffi.Js =
  #| (identifier) => ({ identifier })

///|
extern "js" fn ffi_cl_st_transform_opts(
  decode : (@ffi.Js) -> @ffi.Js,
  encode : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js =
  #| (decode, encode) => ({ decode, encode })

///|
extern "js" fn ffi_cl_tagged_enum_call(
  te : @ffi.Js,
  variant : String,
  args : @ffi.Js,
) -> @ffi.Js =
  #| (te, variant, args) => args === undefined ? te[variant]() : te[variant](args)

///|
extern "js" fn ffi_cl_noop_storage_obj_fixed(
  eff_void : @ffi.Js,
  eff_zero : @ffi.Js,
  eff_none : @ffi.Js,
  eff_empty : @ffi.Js,
  eff_success : @ffi.Js,
  eff_succeed : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js =
  #| (effVoid, effZero, effNone, effEmpty, effSuccess, effSucceed) => ({
  #|   saveRequest: () => effSuccess,
  #|   saveEnvelope: () => effVoid,
  #|   saveReply: (reply) => effSucceed(reply),
  #|   clearReplies: () => effVoid,
  #|   repliesFor: () => effEmpty,
  #|   repliesForUnfiltered: () => effEmpty,
  #|   requestIdForPrimaryKey: () => effNone,
  #|   requestsForAddress: () => effEmpty,
  #|   unprocessedMessages: () => effEmpty,
  #|   unprocessedMessagesById: () => effEmpty,
  #|   resetAddress: () => effVoid,
  #|   resetRequests: () => effVoid,
  #|   resetAddresses: () => effVoid,
  #|   clearAddress: () => effVoid,
  #|   deleteProcessed: () => effZero,
  #|   resetShards: () => effVoid,
  #|   withTransaction: (e) => e
  #| })

///|
extern "js" fn ffi_cl_rpc_opts(
  payload : @ffi.Js,
  success : @ffi.Js,
  error : @ffi.Js,
  stream : Bool,
) -> @ffi.Js =
  #| (payload, success, error, stream) => {
  #|   const o = {};
  #|   if (payload !== undefined) o.payload = payload;
  #|   if (success !== undefined) o.success = success;
  #|   if (error !== undefined) o.error = error;
  #|   if (stream) o.stream = true;
  #|   return o;
  #| }

///|
extern "js" fn ffi_cl_rpc_make_ping() -> @ffi.Js =
  #| () => ({})

///|
extern "js" fn ffi_cl_entity_annotate(
  entity : Entity,
  key : @Effect.Key,
  val : @ffi.Js,
) -> Entity =
  #| (e, k, v) => e.annotate(k, v)

///|
extern "js" fn ffi_cl_entity_annotate_merge(
  entity : Entity,
  ctx : @Effect.Context,
) -> Entity =
  #| (e, c) => e.annotateMerge(c)

///|
extern "js" fn ffi_cl_entity_annotate_rpcs(
  entity : Entity,
  key : @Effect.Key,
  val : @ffi.Js,
) -> Entity =
  #| (e, k, v) => e.annotateRpcs(k, v)

///|
extern "js" fn ffi_cl_entity_annotate_rpcs_merge(
  entity : Entity,
  ctx : @Effect.Context,
) -> Entity =
  #| (e, c) => e.annotateRpcsMerge(c)

///|
extern "js" fn ffi_cl_entity_client(entity : Entity) -> @ffi.Js =
  #| (e) => e.client

///|
extern "js" fn ffi_cl_entity_of(entity : Entity, handlers : @ffi.Js) -> @ffi.Js =
  #| (e, h) => e.of(h)

///|
extern "js" fn ffi_cl_entity_to_layer_queue(
  entity : Entity,
  build : @ffi.Js,
  opts : @ffi.Js,
) -> @ffi.Js =
  #| (e, build, opts) => opts === undefined ? e.toLayerQueue(build) : e.toLayerQueue(build, opts)

///|
extern "js" fn ffi_cl_entity_queue_opts(
  max_idle_time : @ffi.Js,
  concurrency : @ffi.Js,
  mailbox_capacity : @ffi.Js,
  mailbox_metrics : @ffi.Js,
  disable_fatal_defects : @ffi.Js,
  defect_retry_policy : @ffi.Js,
  span_attributes : @ffi.Js,
) -> @ffi.Js =
  #| (maxIdleTime, concurrency, mailboxCapacity, mailboxMetrics, disableFatalDefects, defectRetryPolicy, spanAttributes) => {
  #|   const o = {};
  #|   if (maxIdleTime !== undefined) o.maxIdleTime = maxIdleTime;
  #|   if (concurrency !== undefined) o.concurrency = concurrency;
  #|   if (mailboxCapacity !== undefined) o.mailboxCapacity = mailboxCapacity;
  #|   if (mailboxMetrics !== undefined) o.mailboxMetrics = mailboxMetrics;
  #|   if (disableFatalDefects !== undefined) o.disableFatalDefects = disableFatalDefects;
  #|   if (defectRetryPolicy !== undefined) o.defectRetryPolicy = defectRetryPolicy;
  #|   if (spanAttributes !== undefined) o.spanAttributes = spanAttributes;
  #|   return Object.keys(o).length ? o : undefined;
  #| }

///|
extern "js" fn ffi_cl_replier_succeed(
  r : @ffi.Js,
  req : Request,
  val : @ffi.Js,
) -> @ffi.Js =
  #| (r, req, val) => r.succeed(req, val)

///|
extern "js" fn ffi_cl_replier_fail(
  r : @ffi.Js,
  req : Request,
  err : @ffi.Js,
) -> @ffi.Js =
  #| (r, req, err) => r.fail(req, err)

///|
extern "js" fn ffi_cl_replier_fail_cause(
  r : @ffi.Js,
  req : Request,
  cause : @Effect.CauseRaw,
) -> @ffi.Js =
  #| (r, req, cause) => r.failCause(req, cause)

///|
extern "js" fn ffi_cl_replier_complete(
  r : @ffi.Js,
  req : Request,
  exit : @Effect.ExitRaw,
) -> @ffi.Js =
  #| (r, req, exit) => r.complete(req, exit)

///|
extern "js" fn ffi_cl_entity_resource_get(res : EntityResource) -> @ffi.Js =
  #| (r) => r.get

///|
extern "js" fn ffi_cl_entity_resource_close(res : EntityResource) -> @ffi.Js =
  #| (r) => r.close

///|
extern "js" fn ffi_cl_runner_storage_get_runners(rs : RunnerStorage) -> @ffi.Js =
  #| (rs) => rs.getRunners

///|
extern "js" fn ffi_cl_sharding_get_registration_events(s : Sharding) -> @ffi.Js =
  #| (s) => s.getRegistrationEvents

///|
extern "js" fn ffi_cl_sharding_make_client(
  s : Sharding,
  entity : Entity,
) -> @ffi.Js =
  #| (s, entity) => s.makeClient(entity)

///|
extern "js" fn ffi_cl_sharding_register_entity(
  s : Sharding,
  entity : Entity,
  handlers : @ffi.Js,
  opts : @ffi.Js,
) -> @ffi.Js =
  #| (s, entity, handlers, opts) => opts === undefined ? s.registerEntity(entity, handlers) : s.registerEntity(entity, handlers, opts)

///|
extern "js" fn ffi_cl_sharding_register_singleton(
  s : Sharding,
  name : String,
  run : @ffi.Js,
  shard_group : @ffi.Js,
) -> @ffi.Js =
  #| (s, name, run, shardGroup) => shardGroup === undefined ? s.registerSingleton(name, run) : s.registerSingleton(name, run, { shardGroup })

///|
extern "js" fn ffi_cl_sharding_send(s : Sharding, msg : Incoming) -> @ffi.Js =
  #| (s, msg) => s.send(msg)

///|
extern "js" fn ffi_cl_sharding_send_outgoing(
  s : Sharding,
  msg : Outgoing,
  discard : Bool,
) -> @ffi.Js =
  #| (s, msg, discard) => s.sendOutgoing(msg, discard)

///|
extern "js" fn ffi_cl_sharding_notify(
  s : Sharding,
  msg : Incoming,
  wait_until_read : @ffi.Js,
) -> @ffi.Js =
  #| (s, msg, w) => w === undefined ? s.notify(msg) : s.notify(msg, { waitUntilRead: w })

///|
extern "js" fn ffi_cl_sharding_reset(
  s : Sharding,
  req_id : Snowflake,
  expected_reply_id : @ffi.Js,
) -> @ffi.Js =
  #| (s, reqId, exp) => exp === undefined ? s.reset(reqId) : s.reset(reqId, { expectedReplyId: exp })

///|
extern "js" fn ffi_cl_k8s_get_pods_opts(
  ns : @ffi.Js,
  label : @ffi.Js,
) -> @ffi.Js =
  #| (namespace, labelSelector) => {
  #|   const o = {};
  #|   if (namespace !== undefined) o.namespace = namespace;
  #|   if (labelSelector !== undefined) o.labelSelector = labelSelector;
  #|   return Object.keys(o).length ? o : undefined;
  #| }

///|
extern "js" fn ffi_cl_import_cwe_make() -> @ffi.Js =
  #| () => import("effect/cluster/ClusterWorkflowEngine").then((m) => m.make)

///|
extern "js" fn ffi_cl_import_http_runner_to_http_effect() -> @ffi.Js =
  #| () => import("effect/cluster/HttpRunner").then((m) => m.toHttpEffect)

///|
extern "js" fn ffi_cl_import_http_runner_to_http_effect_ws() -> @ffi.Js =
  #| () => import("effect/cluster/HttpRunner").then((m) => m.toHttpEffectWebsocket)

///|
extern "js" fn ffi_cl_import_k8s_make_create_pod() -> @ffi.Js =
  #| () => import("effect/cluster/K8sHttpClient").then((m) => m.makeCreatePod)

///|
extern "js" fn ffi_cl_import_k8s_make_get_pods(opts : @ffi.Js) -> @ffi.Js =
  #| (opts) => import("effect/cluster/K8sHttpClient").then((m) => opts === undefined ? m.makeGetPods() : m.makeGetPods(opts))

///|
extern "js" fn ffi_cl_import_runner_health_make_ping() -> @ffi.Js =
  #| () => import("effect/cluster/RunnerHealth").then((m) => m.makePing)

///|
extern "js" fn ffi_cl_import_runner_storage_make_memory() -> @ffi.Js =
  #| () => import("effect/cluster/RunnerStorage").then((m) => m.makeMemory)

///|
extern "js" fn ffi_cl_import_runners_make_noop() -> @ffi.Js =
  #| () => import("effect/cluster/Runners").then((m) => m.makeNoop)

///|
extern "js" fn ffi_cl_import_runners_make_rpc() -> @ffi.Js =
  #| () => import("effect/cluster/Runners").then((m) => m.makeRpc)

///|
extern "js" fn ffi_cl_import_runners_make_rpc_client() -> @ffi.Js =
  #| () => import("effect/cluster/Runners").then((m) => m.makeRpcClient)

///|
extern "js" fn ffi_cl_import_sharding_config_from_env() -> @ffi.Js =
  #| () => import("effect/cluster/ShardingConfig").then((m) => m.configFromEnv)

///|
extern "js" fn ffi_cl_import_snowflake_make_generator() -> @ffi.Js =
  #| () => import("effect/cluster/Snowflake").then((m) => m.makeGenerator)

///|
extern "js" fn ffi_cl_respond_wrap(
  f : (@ffi.Js) -> @ffi.Js,
) -> (@ffi.Js) -> @ffi.Js =
  #| (f) => (reply) => f(reply)

///|
extern "js" fn ffi_cl_queue_build_wrap(
  f : (@ffi.Js, @ffi.Js) -> @ffi.Js,
) -> (@ffi.Js, @ffi.Js) -> @ffi.Js =
  #| (f) => (q, r) => f(q, r)
