///|
/// `Sharding` service (`effect/cluster/Sharding`).
#external
pub type Sharding

///|
pub impl @Effect.ServiceTag for Sharding with fn service_id() {
  "effect/cluster/Sharding"
}

///|
pub extend Sharding with @Effect.ServiceTag::{service_id}

///|
pub(open) trait HasSharding {
  fn sharding_cap(Self) -> @Effect.Provided[Sharding]
}

///|
pub impl HasSharding for @Effect.Provided[Sharding] with fn sharding_cap(self) {
  self
}

///|
/// - **Upstream**: `effect/cluster/Sharding.Sharding`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/cluster/Sharding#Sharding
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/cluster/Sharding.ts#L92
pub fn[E, R : HasSharding] sharding() -> @Effect.Effect[Sharding, E, R] {
  @Effect.service(HasSharding::sharding_cap)
}

///|
/// In-memory `TestRunner` + `ShardingConfig` layer providing `Sharding`.
///
/// - **Upstream**: `effect/cluster/ShardingConfig.layer`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/cluster/ShardingConfig#layer
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/cluster/ShardingConfig.ts#L299
pub fn[E, RIn] test_runner_layer_async() -> @Effect.Layer[
  @Effect.Provided[Sharding],
  E,
  RIn,
] {
  @Effect.Layer::unsafe_from_promise(ffi_cluster_import_test_runner)
}

// ---- Virtual Actor Entity -------------------------------------------------------

///|
/// Virtual actor type backed by an `@Rpc.RpcGroup` (`effect/cluster/Entity`).

///|
#external
pub type Entity

///|
/// - **Upstream**: `effect/cluster/Entity.fromRpcGroup`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/cluster/Entity#fromRpcGroup
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/cluster/Entity.ts#L473
pub fn Entity::from_rpc_group(
  entity_type : String,
  group : @Rpc.RpcGroup,
) -> Entity {
  ffi_entity_from_rpc_group(entity_type, @ffi.js(group)).cast()
}

///|
/// Typed RPC handler entry for an `Entity` actor: receives `(entity_id, request)`.
pub struct EntityHandlerEntry {
  priv tag : String
  priv fn_js : @ffi.Js
}

///|
/// Service-ful RPC handler entry for an `Entity` actor whose execution requires `R`.
pub struct EntityHandlerEntryIn[R] {
  priv tag : String
  priv fn_js : @ffi.Js
  priv _phantom : R?
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Cluster`.
pub fn[Req, Res, Err] entity_handler(
  rpc : @Rpc.Rpc[Req, Res, Err],
  f : (String, Req) -> @Effect.Effect[Res, Err, @Effect.NoEnv],
) -> EntityHandlerEntry {
  {
    tag: rpc.tag(),
    fn_js: @ffi.js(fn(entity_id : String, raw_req : @ffi.Js) -> @ffi.Js {
      @ffi.js(f(entity_id, raw_req.cast()))
    }),
  }
}

///|
/// Build a service-ful `Entity` RPC handler requiring service environment `R`.
///
/// - **Extension**: Service-ful cluster entity handler constructor in `opraying/effect/Cluster`.
pub fn[Req, Res, Err, R] entity_handler_in(
  rpc : @Rpc.Rpc[Req, Res, Err],
  f : (String, Req) -> @Effect.Effect[Res, Err, R],
) -> EntityHandlerEntryIn[R] {
  {
    tag: rpc.tag(),
    fn_js: @ffi.js(fn(entity_id : String, raw_req : @ffi.Js) -> @ffi.Js {
      @ffi.js(f(entity_id, raw_req.cast()))
    }),
    _phantom: None,
  }
}

///|
/// Lift a `NoEnv` `EntityHandlerEntry` into any service environment `R`.
///
/// - **Extension**: Entity handler lifting combinator in `opraying/effect/Cluster`.
pub fn[R] EntityHandlerEntry::lift(
  self : EntityHandlerEntry,
) -> EntityHandlerEntryIn[R] {
  { tag: self.tag, fn_js: self.fn_js, _phantom: None, }
}

///|
/// Register a stateless entity implementation on `Sharding`.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Cluster`.
pub fn[E, RIn : HasSharding] Entity::stateless_layer(
  self : Entity,
  handlers : ArrayView[EntityHandlerEntry],
) -> @Effect.Layer[@Effect.NoEnv, E, RIn] {
  let _cap : (RIn) -> @Effect.Provided[Sharding] = HasSharding::sharding_cap
  let tags = FixedArray::makei(handlers.length(), fn(i) { handlers[i].tag })
  let fns = FixedArray::makei(handlers.length(), fn(i) { handlers[i].fn_js })
  let obj = ffi_entity_handlers_obj(tags, fns)
  @Effect.unsafe_layer_from_js(
    ffi_entity_to_layer(@ffi.js(self), @ffi.ffi_succeed(obj)),
  )
}

///|
/// Register a service-ful stateless entity implementation on `Sharding`,
/// tracking every handler service requirement in `RIn`.
///
/// - **Extension**: Service-ful stateless entity layer builder in `opraying/effect/Cluster`.
pub fn[E, RIn : HasSharding] Entity::stateless_layer_in(
  self : Entity,
  handlers : ArrayView[EntityHandlerEntryIn[RIn]],
) -> @Effect.Layer[@Effect.NoEnv, E, RIn] {
  let _cap : (RIn) -> @Effect.Provided[Sharding] = HasSharding::sharding_cap
  let tags = FixedArray::makei(handlers.length(), fn(i) { handlers[i].tag })
  let fns = FixedArray::makei(handlers.length(), fn(i) { handlers[i].fn_js })
  let obj = ffi_entity_handlers_obj(tags, fns)
  @Effect.unsafe_layer_from_js(
    ffi_entity_to_layer(@ffi.js(self), @ffi.ffi_succeed(obj)),
  )
}

///|
/// Register a stateful entity implementation: `init` runs once per spawned
/// entity instance so each `entity_id` holds isolated per-actor state.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Cluster`.
pub fn[E, RIn : HasSharding] Entity::stateful_layer(
  self : Entity,
  init : () -> @Effect.Effect[Array[EntityHandlerEntry], E, @Effect.NoEnv],
) -> @Effect.Layer[@Effect.NoEnv, E, RIn] {
  let _cap : (RIn) -> @Effect.Provided[Sharding] = HasSharding::sharding_cap
  let build = @Effect.defer_(init).map(fn(handlers) {
    let tags = FixedArray::makei(handlers.length(), fn(i) { handlers[i].tag })
    let fns = FixedArray::makei(handlers.length(), fn(i) { handlers[i].fn_js })
    ffi_entity_handlers_obj(tags, fns)
  })
  @Effect.unsafe_layer_from_js(
    ffi_entity_to_layer(@ffi.js(self), @ffi.js(build)),
  )
}

///|
/// Register a service-ful stateful entity implementation: `init` runs once per
/// spawned `entity_id` and both `init` and its returned handlers may use `RIn`.
///
/// - **Extension**: Service-ful stateful entity layer builder in `opraying/effect/Cluster`.
pub fn[E, RIn : HasSharding] Entity::stateful_layer_in(
  self : Entity,
  init : () -> @Effect.Effect[Array[EntityHandlerEntryIn[RIn]], E, RIn],
) -> @Effect.Layer[@Effect.NoEnv, E, RIn] {
  let _cap : (RIn) -> @Effect.Provided[Sharding] = HasSharding::sharding_cap
  let build = @Effect.defer_(init).map(fn(handlers) {
    let tags = FixedArray::makei(handlers.length(), fn(i) { handlers[i].tag })
    let fns = FixedArray::makei(handlers.length(), fn(i) { handlers[i].fn_js })
    ffi_entity_handlers_obj(tags, fns)
  })
  @Effect.unsafe_layer_from_js(
    ffi_entity_to_layer(@ffi.js(self), @ffi.js(build)),
  )
}

///|
/// Handle to send typed RPC messages to one `entity_id` instance.
#external
pub type EntityClient

///|
/// Spawn an in-memory test client factory (`Entity.makeTestClient`) in the
/// surrounding `Scope` and `Sharding` environment.
///
/// - **Upstream**: `effect/cluster/Entity.makeTestClient`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/cluster/Entity#makeTestClient
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/cluster/Entity.ts#L675
pub fn[E, R : @Effect.HasScope + HasSharding] Entity::make_test_client(
  self : Entity,
  entity_layer : @Effect.Layer[@Effect.NoEnv, E, R],
) -> @Effect.Effect[(String) -> @Effect.Effect[EntityClient, E, R], E, R] {
  let _scope : (R) -> @Effect.Provided[@Effect.Scope] = @Effect.HasScope::scope_cap
  let _shard : (R) -> @Effect.Provided[Sharding] = HasSharding::sharding_cap
  @Effect.unsafe_from_js(
    @ffi.ffi_map(
      ffi_entity_make_test_client(@ffi.js(self), @ffi.js(entity_layer)),
      fn(factory) {
        @ffi.js(fn(entity_id : String) -> @Effect.Effect[EntityClient, E, R] {
          @Effect.unsafe_from_js(ffi_entity_client_for_id(factory, entity_id))
        })
      },
    ),
  )
}

///|
fn[Req, Res, Err, R] EntityClient::call_raw(
  self : EntityClient,
  rpc : @Rpc.Rpc[Req, Res, Err],
  req : Req,
) -> @Effect.Effect[Res, Error, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map_error(
      ffi_entity_client_call(@ffi.js(self), rpc.tag(), @ffi.js(req)),
      fn(e) {
        let err = @Effect.error_or_upstream_from_js(e, fn(_, _, _) { None })
        @ffi.js(err)
      },
    ),
  )
}

///|
/// Type-safe entity RPC call when `Err : Error` (a MoonBit `suberror`), decoding
/// raw JS cluster errors into `UpstreamError` while passing `Err` through unchanged.
/// For arbitrary non-`Error` domain errors, use `EntityClient::call_result`.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Cluster`.
pub fn[Req, Res, Err : Error, R] EntityClient::call(
  self : EntityClient,
  rpc : @Rpc.Rpc[Req, Res, Err],
  req : Req,
) -> @Effect.Effect[Res, Error, R] {
  let _err_witness : (@Effect.Effect[Unit, Err, @Effect.NoEnv]) -> @Effect.Effect[
    Unit,
    Error,
    @Effect.NoEnv,
  ] = @Effect.Effect::widen
  ignore(_err_witness)
  self.call_raw(rpc, req)
}

///|
/// Type-safe entity RPC call returning `Result[Res, @Rpc.RpcFailure[Err]]`,
/// preserving arbitrary schema-decoded domain errors (`Domain(Err)`) separately
/// from cluster transport/routing errors (`Transport(String)`).
///
/// - **Extension**: Typed domain-error-preserving entity call in `opraying/effect/Cluster`.
pub fn[Req, Res, Err, E2, R] EntityClient::call_result(
  self : EntityClient,
  rpc : @Rpc.Rpc[Req, Res, Err],
  req : Req,
) -> @Effect.Effect[Result[Res, @Rpc.RpcFailure[Err]], E2, R] {
  let raw = ffi_entity_client_call(@ffi.js(self), rpc.tag(), @ffi.js(req))
  @Effect.unsafe_from_js(
    @ffi.ffi_match_effect(
      raw,
      @ffi.ffi_match_handlers(
        fn(e) {
          let fail_val : Result[Res, @Rpc.RpcFailure[Err]] = if ffi_cluster_is_transport_error(
              e,
            ) {
            Err(@Rpc.Transport(@ffi.ffi_error_message(e)))
          } else if ffi_cluster_rpc_matches_error(
              @ffi.js(rpc),
              e,
              @ffi.ffi_schema_matches_value,
            ) {
            Err(@Rpc.Domain(e.cast()))
          } else {
            Err(@Rpc.Unexpected(@ffi.ffi_error_message(e)))
          }
          @ffi.ffi_succeed(@ffi.js(fail_val))
        },
        fn(a) {
          let ok_val : Result[Res, @Rpc.RpcFailure[Err]] = Ok(a.cast())
          @ffi.ffi_succeed(@ffi.js(ok_val))
        },
      ),
    ),
  )
}

///|
/// Invoke an infallible (`NoError`) entity RPC. Because the contract cannot
/// fail with a domain error, any runtime failure is wrapped into `UpstreamError`
/// without unwrapping raw values through `ffi_is_mbt_error`.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Cluster`.
pub fn[Req, Res, R] EntityClient::call_infallible(
  self : EntityClient,
  rpc : @Rpc.Rpc[Req, Res, @Effect.NoError],
  req : Req,
) -> @Effect.Effect[Res, Error, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map_error(
      ffi_entity_client_call(@ffi.js(self), rpc.tag(), @ffi.js(req)),
      fn(e) {
        let err : Error = @Effect.UpstreamError(
          tag=@ffi.ffi_error_tag(e).unwrap_or("ClusterError"),
          reason=@ffi.ffi_reason_tag(e),
          message=@ffi.ffi_error_message(e),
          raw=e.cast(),
        )
        @ffi.js(err)
      },
    ),
  )
}

///|
/// Return the entity type identifier string.
///
/// - **Upstream**: `effect/cluster/Entity.Entity.type`
pub fn Entity::entity_type(self : Entity) -> String {
  ffi_entity_type(@ffi.js(self))
}

///|
/// Return the `@Rpc.RpcGroup` protocol backing this `Entity`.
///
/// - **Upstream**: `effect/cluster/Entity.Entity.protocol`
pub fn Entity::protocol(self : Entity) -> @Rpc.RpcGroup {
  ffi_entity_protocol(@ffi.js(self)).cast()
}

///|
/// Compute the shard group name assigned to `entity_id`.
///
/// - **Upstream**: `effect/cluster/Entity.Entity.getShardGroup`
pub fn Entity::get_shard_group(self : Entity, entity_id : String) -> String {
  ffi_entity_get_shard_group(@ffi.js(self), entity_id)
}

///|
/// Compute the `ShardId` for `entity_id` using the active `Sharding` service.
///
/// - **Upstream**: `effect/cluster/Entity.Entity.getShardId`
pub fn[E, R : HasSharding] Entity::get_shard_id(
  self : Entity,
  entity_id : String,
) -> @Effect.Effect[ShardId, E, R] {
  let _cap : (R) -> @Effect.Provided[Sharding] = HasSharding::sharding_cap
  ignore(_cap)
  @Effect.unsafe_from_js(ffi_entity_get_shard_id(@ffi.js(self), entity_id))
}

///|
/// Return the number of active entities hosted on this runner.
///
/// - **Upstream**: `effect/cluster/Sharding.Sharding.activeEntityCount`
pub fn[E, R] Sharding::active_entity_count(
  self : Sharding,
) -> @Effect.Effect[Int32, E, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(ffi_sharding_active_entity_count(@ffi.js(self)), fn(n) {
      @ffi.js(@ffi.ffi_to_int32(n))
    }),
  )
}

///|
/// Compute the `ShardId` for `entity_id` within shard `group`.
///
/// - **Upstream**: `effect/cluster/Sharding.Sharding.getShardId`
pub fn Sharding::get_shard_id(
  self : Sharding,
  entity_id : String,
  group : String,
) -> ShardId {
  ffi_sharding_get_shard_id(@ffi.js(self), entity_id, group).cast()
}

///|
/// Return `true` if `shard_id` is currently assigned to this runner.
///
/// - **Upstream**: `effect/cluster/Sharding.Sharding.hasShardId`
pub fn Sharding::has_shard_id(self : Sharding, shard_id : ShardId) -> Bool {
  ffi_sharding_has_shard_id(@ffi.js(self), @ffi.js(shard_id))
}

///|
/// Poll cluster storage once for shard assignment updates.
///
/// - **Upstream**: `effect/cluster/Sharding.Sharding.pollStorage`
pub fn[E, R] Sharding::poll_storage(
  self : Sharding,
) -> @Effect.Effect[Unit, E, R] {
  @Effect.unsafe_from_js(ffi_sharding_poll_storage(@ffi.js(self)))
}

///|
/// Generate a fresh cluster `Snowflake` ID.
///
/// - **Upstream**: `effect/cluster/Sharding.Sharding.getSnowflake`
pub fn[E, R] Sharding::get_snowflake(
  self : Sharding,
) -> @Effect.Effect[Snowflake, E, R] {
  @Effect.unsafe_from_js(ffi_sharding_get_snowflake(@ffi.js(self)))
}

// =============================================================================
// Cluster Parity Additions
// =============================================================================

///|
fn cl_bigint_to_int64(b : @ffi.Js) -> Int64 {
  let hi = ffi_cl_bigint_hi(b).to_int().to_int64() << 32
  let lo = ffi_cl_bigint_lo(b).to_int64()
  hi | lo
}

///|
fn cl_int64_to_bigint(v : Int64) -> @ffi.Js {
  let hi = (v >> 32).to_int()
  let lo = (v & 0xffffffffL).to_double()
  ffi_cl_bigint_from_halves(hi, lo)
}

///|
fn cl_opt_str(v : String?) -> @ffi.Js {
  match v {
    Some(s) => @ffi.js(s)
    None => @ffi.ffi_undefined()
  }
}

///|
fn cl_opt_bool(v : Bool?) -> @ffi.Js {
  match v {
    Some(b) => @ffi.js(b)
    None => @ffi.ffi_undefined()
  }
}

///|
fn cl_opt_dur(v : @Effect.Duration?) -> @ffi.Js {
  match v {
    Some(d) => @ffi.js(d)
    None => @ffi.ffi_undefined()
  }
}

// -----------------------------------------------------------------------------
// ClusterCron
// -----------------------------------------------------------------------------

///|
/// Returns the underlying `Cron.Cron` schedule expression for this scheduled run.
///
/// - **Upstream**: `effect/cluster/ClusterCron.CronSchedule.cron`
pub fn CronSchedule::cron(self : CronSchedule) -> @Data.Cron {
  ffi_cl_get_prop(@ffi.js(self), "cron").cast()
}

///|
/// Returns whether the next run is computed from the previous scheduled time.
///
/// - **Upstream**: `effect/cluster/ClusterCron.CronSchedule.calculateNextRunFromPrevious`
pub fn CronSchedule::calculate_next_run_from_previous(
  self : CronSchedule,
) -> Bool {
  @ffi.ffi_to_bool(
    ffi_cl_get_prop(@ffi.js(self), "calculateNextRunFromPrevious"),
  )
}

///|
/// Returns the maximum lateness duration after which a missed run is skipped.
///
/// - **Upstream**: `effect/cluster/ClusterCron.CronSchedule.skipIfOlderThan`
pub fn CronSchedule::skip_if_older_than(
  self : CronSchedule,
) -> @Effect.Duration {
  ffi_cl_get_prop(@ffi.js(self), "skipIfOlderThan").cast()
}

///|
/// Options object for `cron_make`.
#external
pub type ClusterCronOptionsHandle

///|
/// Construct a `ClusterCronOptionsHandle` for `cron_make`.
///
/// - **Extension**: Constructor helper for `ClusterCronOptionsHandle`.
pub fn[E, R] ClusterCronOptionsHandle::make(
  name~ : String,
  cron~ : @Data.Cron,
  execute~ : @Effect.Effect[Unit, E, R],
  shard_group? : String,
  calculate_next_run_from_previous? : Bool,
  skip_if_older_than? : @Effect.Duration,
) -> ClusterCronOptionsHandle {
  let obj = ffi_cl_new_obj()
  ffi_cl_set_prop(obj, "name", @ffi.js(name))
  ffi_cl_set_prop(obj, "cron", @ffi.js(cron))
  ffi_cl_set_prop(obj, "execute", @ffi.js(execute))
  match shard_group {
    Some(sg) => ffi_cl_set_prop(obj, "shardGroup", @ffi.js(sg))
    None => ()
  }
  match calculate_next_run_from_previous {
    Some(b) => ffi_cl_set_prop(obj, "calculateNextRunFromPrevious", @ffi.js(b))
    None => ()
  }
  match skip_if_older_than {
    Some(d) => ffi_cl_set_prop(obj, "skipIfOlderThan", @ffi.js(d))
    None => ()
  }
  obj.cast()
}

// -----------------------------------------------------------------------------
// DeliverAt & Snowflake schemas/constants
// -----------------------------------------------------------------------------

///|
/// Symbol key used to attach custom delivery timestamps to cluster payloads.
///
/// - **Upstream**: `effect/cluster/DeliverAt.symbol`
pub fn deliver_at_symbol() -> String {
  "~effect/cluster/DeliverAt"
}

///|
/// Custom epoch in Unix milliseconds (`2025-01-01T00:00:00Z`) used by cluster snowflakes.
///
/// - **Upstream**: `effect/cluster/Snowflake.constEpochMillis`
pub fn snowflake_const_epoch_millis() -> Double {
  1735689600000.0
}

///|
/// Schema for `Snowflake` ids backed by branded `BigInt` values.
///
/// - **Upstream**: `effect/cluster/Snowflake.SnowflakeFromBigInt`
pub fn snowflake_from_big_int() -> @Schema.Schema[Snowflake, @Schema.Unknown] {
  ffi_cl_pipe(
    @ffi.js(@Schema.big_int()),
    ffi_cl_schema_brand("~effect/cluster/Snowflake"),
  ).cast()
}

///|
/// Schema that decodes `Snowflake` ids from decimal strings and encodes back to strings.
///
/// - **Upstream**: `effect/cluster/Snowflake.SnowflakeFromString`
pub fn snowflake_from_string() -> @Schema.Schema[Snowflake, String] {
  let sf_big = @ffi.js(snowflake_from_big_int())
  let xform = ffi_cl_st_transform(
    ffi_cl_st_transform_opts(fn(s) { ffi_cl_str_to_bigint(s.cast()) }, fn(b) {
      @ffi.js(ffi_cl_bigint_to_str(b))
    }),
  )
  ffi_cl_pipe(@ffi.js(@Schema.string()), ffi_cl_schema_decode_to(sf_big, xform)).cast()
}

///|
/// Effect constructing a `Snowflake.Generator` backed by the ambient `Clock`.
///
/// - **Upstream**: `effect/cluster/Snowflake.makeGenerator`
pub fn[E, R] snowflake_make_generator() -> @Effect.Effect[Generator, E, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_flat_map(
      @ffi.ffi_promise(fn() { ffi_cl_import_snowflake_make_generator() }),
      fn(eff) { eff },
    ),
  )
}

///|
/// Build a `SnowflakeInput` from a decimal snowflake string.
///
/// - **Extension**: Safe constructor for `SnowflakeInput` from `String`.
pub fn SnowflakeInput::from_string(value : String) -> SnowflakeInput {
  @ffi.js(value).cast()
}

///|
/// Build a `SnowflakeInput` from an `Int64`.
///
/// - **Extension**: Safe constructor for `SnowflakeInput` from `Int64`.
pub fn SnowflakeInput::from_int64(value : Int64) -> SnowflakeInput {
  cl_int64_to_bigint(value).cast()
}

// -----------------------------------------------------------------------------
// EntityId, EntityType, MachineId schemas
// -----------------------------------------------------------------------------

///|
/// Branded string schema for `EntityId`.
///
/// - **Upstream**: `effect/cluster/EntityId.EntityId`
pub fn entity_id_schema() -> @Schema.Schema[String, String] {
  ffi_cl_pipe(
    @ffi.js(@Schema.string()),
    ffi_cl_schema_brand("~effect/cluster/EntityId"),
  ).cast()
}

///|
/// Branded string schema for `EntityType`.
///
/// - **Upstream**: `effect/cluster/EntityType.EntityType`
pub fn entity_type_schema() -> @Schema.Schema[String, String] {
  ffi_cl_pipe(
    @ffi.js(@Schema.string()),
    ffi_cl_schema_brand("~effect/cluster/EntityType"),
  ).cast()
}

///|
/// Branded integer schema for `MachineId`.
///
/// - **Upstream**: `effect/cluster/MachineId.MachineId`
pub fn machine_id_schema() -> @Schema.Schema[Int32, Int32] {
  ffi_cl_pipe(
    @ffi.js(@Schema.int()),
    ffi_cl_schema_brand("~effect/cluster/MachineId"),
  ).cast()
}

///|
/// Construct `EntityAddressOptionsHandle` from `shard_id`, `entity_type`, and `entity_id`.
///
/// - **Extension**: Constructor helper for `EntityAddressOptionsHandle`.
pub fn EntityAddressOptionsHandle::make(
  shard_id~ : ShardId,
  entity_type~ : String,
  entity_id~ : String,
) -> EntityAddressOptionsHandle {
  let obj = ffi_cl_new_obj()
  ffi_cl_set_prop(obj, "shardId", @ffi.js(shard_id))
  ffi_cl_set_prop(obj, "entityType", @ffi.js(entity_type))
  ffi_cl_set_prop(obj, "entityId", @ffi.js(entity_id))
  obj.cast()
}

// -----------------------------------------------------------------------------
// ClusterError
// -----------------------------------------------------------------------------

///|
/// Typed error union representing Effect Cluster runtime errors.
///
/// - **Extension**: MoonBit `suberror` representation of `effect/cluster/ClusterError`.
pub(all) suberror ClusterError {
  AlreadyProcessingMessage(envelope_id~ : Snowflake, address~ : EntityAddress)
  EntityNotAssignedToRunner(address~ : EntityAddress)
  MailboxFull(address~ : EntityAddress)
  MalformedMessage(cause~ : @Effect.RawError)
  PersistenceError(cause~ : @Effect.RawError)
  RunnerNotRegistered(address~ : RunnerAddress)
  RunnerUnavailable(address~ : RunnerAddress)
  Other(tag~ : String, message~ : String, raw~ : @Effect.RawError)
}

///|
pub impl Show for ClusterError with fn output(self, logger) {
  logger.write_string(self.to_string())
}

///|

///|
/// Format a human-readable string representation of `ClusterError`.
///
/// - **Extension**: `Show` formatting helper for `ClusterError`.
pub fn ClusterError::to_string(self : ClusterError) -> String {
  match self {
    AlreadyProcessingMessage(envelope_id~, address~) =>
      "AlreadyProcessingMessage(envelopeId=" +
      ffi_cl_bigint_to_str(@ffi.js(envelope_id)) +
      ", address=" +
      address.entity_type() +
      "/" +
      address.entity_id() +
      ")"
    EntityNotAssignedToRunner(address~) =>
      "EntityNotAssignedToRunner(address=" +
      address.entity_type() +
      "/" +
      address.entity_id() +
      ")"
    MailboxFull(address~) =>
      "MailboxFull(address=" +
      address.entity_type() +
      "/" +
      address.entity_id() +
      ")"
    MalformedMessage(cause~) => {
      let msg = @ffi.ffi_error_message(@ffi.js(cause))
      "MalformedMessage(" +
      (if msg == "" { "malformed message" } else { msg }) +
      ")"
    }
    PersistenceError(cause~) => {
      let msg = @ffi.ffi_error_message(@ffi.js(cause))
      "PersistenceError(" +
      (if msg == "" { "persistence error" } else { msg }) +
      ")"
    }
    RunnerNotRegistered(address~) =>
      "RunnerNotRegistered(address=" +
      address.host() +
      ":" +
      address.port().to_string() +
      ")"
    RunnerUnavailable(address~) =>
      "RunnerUnavailable(address=" +
      address.host() +
      ":" +
      address.port().to_string() +
      ")"
    Other(tag~, message~, ..) => tag + ": " + message
  }
}

///|
fn cl_shard_id_schema_js() -> @ffi.Js {
  let fields = ffi_cl_new_obj()
  ffi_cl_set_prop(fields, "group", @ffi.js(@Schema.string()))
  ffi_cl_set_prop(fields, "id", @ffi.js(@Schema.int()))
  let wire = ffi_cl_schema_struct(fields)
  let decl = ffi_cl_schema_declare(
    fn(u) { ffi_shard_id_is_shard_id(u) },
    ffi_cl_declare_id_opts("ShardId"),
  )
  let xform = ffi_cl_st_transform(
    ffi_cl_st_transform_opts(
      fn(v) {
        let g : String = ffi_cl_get_prop(v, "group").cast()
        let id = @ffi.ffi_to_int32(ffi_cl_get_prop(v, "id"))
        @ffi.js(ffi_shard_id_make(g, id))
      },
      fn(sid) {
        let s : ShardId = sid.cast()
        let o = ffi_cl_new_obj()
        ffi_cl_set_prop(o, "group", @ffi.js(s.group()))
        ffi_cl_set_prop(o, "id", @ffi.js(s.id()))
        o
      },
    ),
  )
  ffi_cl_pipe(wire, ffi_cl_schema_decode_to(decl, xform))
}

///|
fn cl_entity_address_schema_js() -> @ffi.Js {
  let fields = ffi_cl_new_obj()
  ffi_cl_set_prop(fields, "shardId", cl_shard_id_schema_js())
  ffi_cl_set_prop(fields, "entityType", @ffi.js(entity_type_schema()))
  ffi_cl_set_prop(fields, "entityId", @ffi.js(entity_id_schema()))
  let wire = ffi_cl_schema_struct(fields)
  let cls = ffi_cl_call1(
    ffi_cl_schema_class("~effect/cluster/EntityAddress"),
    fields,
  )
  let xform = ffi_cl_st_transform(
    ffi_cl_st_transform_opts(
      fn(v) { @ffi.js(ffi_entity_address_make(v.cast())) },
      fn(ea) {
        let addr : EntityAddress = ea.cast()
        let o = ffi_cl_new_obj()
        ffi_cl_set_prop(o, "shardId", @ffi.js(addr.shard_id()))
        ffi_cl_set_prop(o, "entityType", @ffi.js(addr.entity_type()))
        ffi_cl_set_prop(o, "entityId", @ffi.js(addr.entity_id()))
        o
      },
    ),
  )
  ignore(cls)
  ffi_cl_pipe(
    wire,
    ffi_cl_schema_decode_to(
      ffi_cl_schema_declare(
        fn(u) { !ffi_cl_is_null_or_undef(ffi_cl_get_prop(u, "entityId")) },
        ffi_cl_declare_id_opts("EntityAddress"),
      ),
      xform,
    ),
  )
}

///|
fn cl_runner_address_schema_js() -> @ffi.Js {
  let fields = ffi_cl_new_obj()
  ffi_cl_set_prop(fields, "host", @ffi.js(@Schema.string()))
  ffi_cl_set_prop(fields, "port", @ffi.js(@Schema.int()))
  let wire = ffi_cl_schema_struct(fields)
  let xform = ffi_cl_st_transform(
    ffi_cl_st_transform_opts(
      fn(v) {
        let host : String = ffi_cl_get_prop(v, "host").cast()
        let port = @ffi.ffi_to_int32(ffi_cl_get_prop(v, "port"))
        @ffi.js(ffi_runner_address_make(host, port))
      },
      fn(ra) {
        let addr : RunnerAddress = ra.cast()
        let o = ffi_cl_new_obj()
        ffi_cl_set_prop(o, "host", @ffi.js(addr.host()))
        ffi_cl_set_prop(o, "port", @ffi.js(addr.port()))
        o
      },
    ),
  )
  ffi_cl_pipe(
    wire,
    ffi_cl_schema_decode_to(
      ffi_cl_schema_declare(
        fn(u) { !ffi_cl_is_null_or_undef(ffi_cl_get_prop(u, "host")) },
        ffi_cl_declare_id_opts("RunnerAddress"),
      ),
      xform,
    ),
  )
}

///|
fn cl_make_cluster_error_js(
  tag : String,
  fields_schema : @ffi.Js,
  args : @ffi.Js,
) -> @Effect.RawError {
  ffi_cl_set_prop(fields_schema, "_tag", ffi_cl_schema_tag(tag))
  let cls = ffi_cl_call1(
    ffi_cl_schema_error("~effect/cluster/ClusterError/" + tag),
    fields_schema,
  )
  let inst = ffi_cl_new1(cls, args)
  ffi_cl_with_type_id(inst, "~effect/cluster/ClusterError").cast()
}

///|
/// Convert a `ClusterError` value into a JS `RawError` compatible with upstream `Schema.Error`.
///
/// - **Extension**: Converts `ClusterError` to upstream JS error value.
pub fn ClusterError::to_raw(self : ClusterError) -> @Effect.RawError {
  match self {
    AlreadyProcessingMessage(envelope_id~, address~) => {
      let fs = ffi_cl_new_obj()
      ffi_cl_set_prop(fs, "envelopeId", @ffi.js(snowflake_from_string()))
      ffi_cl_set_prop(fs, "address", cl_entity_address_schema_js())
      let args = ffi_cl_new_obj()
      ffi_cl_set_prop(args, "envelopeId", @ffi.js(envelope_id))
      ffi_cl_set_prop(args, "address", @ffi.js(address))
      cl_make_cluster_error_js("AlreadyProcessingMessage", fs, args)
    }
    EntityNotAssignedToRunner(address~) => {
      let fs = ffi_cl_new_obj()
      ffi_cl_set_prop(fs, "address", cl_entity_address_schema_js())
      let args = ffi_cl_new_obj()
      ffi_cl_set_prop(args, "address", @ffi.js(address))
      cl_make_cluster_error_js("EntityNotAssignedToRunner", fs, args)
    }
    MailboxFull(address~) => {
      let fs = ffi_cl_new_obj()
      ffi_cl_set_prop(fs, "address", cl_entity_address_schema_js())
      let args = ffi_cl_new_obj()
      ffi_cl_set_prop(args, "address", @ffi.js(address))
      cl_make_cluster_error_js("MailboxFull", fs, args)
    }
    MalformedMessage(cause~) => {
      let fs = ffi_cl_new_obj()
      ffi_cl_set_prop(fs, "cause", ffi_cl_schema_defect())
      let args = ffi_cl_new_obj()
      ffi_cl_set_prop(args, "cause", @ffi.js(cause))
      cl_make_cluster_error_js("MalformedMessage", fs, args)
    }
    PersistenceError(cause~) => {
      let fs = ffi_cl_new_obj()
      ffi_cl_set_prop(fs, "cause", ffi_cl_schema_defect())
      let args = ffi_cl_new_obj()
      ffi_cl_set_prop(args, "cause", @ffi.js(cause))
      cl_make_cluster_error_js("PersistenceError", fs, args)
    }
    RunnerNotRegistered(address~) => {
      let fs = ffi_cl_new_obj()
      ffi_cl_set_prop(fs, "address", cl_runner_address_schema_js())
      let args = ffi_cl_new_obj()
      ffi_cl_set_prop(args, "address", @ffi.js(address))
      cl_make_cluster_error_js("RunnerNotRegistered", fs, args)
    }
    RunnerUnavailable(address~) => {
      let fs = ffi_cl_new_obj()
      ffi_cl_set_prop(fs, "address", cl_runner_address_schema_js())
      let args = ffi_cl_new_obj()
      ffi_cl_set_prop(args, "address", @ffi.js(address))
      cl_make_cluster_error_js("RunnerUnavailable", fs, args)
    }
    Other(raw~, ..) => raw
  }
}

///|
/// Return `true` when `raw` carries the `~effect/cluster/ClusterError` marker.
///
/// - **Extension**: Runtime type guard for upstream `ClusterError` values.
pub fn ClusterError::is_cluster_error(raw : @Effect.RawError) -> Bool {
  !ffi_cl_is_null_or_undef(
    ffi_cl_get_prop(@ffi.js(raw), "~effect/cluster/ClusterError"),
  )
}

///|
/// Attempt to decode an upstream `RawError` into `ClusterError`.
///
/// - **Extension**: Partial raw error decoder for `ClusterError`.
pub fn ClusterError::try_from_raw(raw : @Effect.RawError) -> ClusterError? {
  let js = @ffi.js(raw)
  match @ffi.ffi_error_tag(js) {
    Some("AlreadyProcessingMessage") =>
      Some(
        AlreadyProcessingMessage(
          envelope_id=ffi_cl_get_prop(js, "envelopeId").cast(),
          address=ffi_cl_get_prop(js, "address").cast(),
        ),
      )
    Some("EntityNotAssignedToRunner") =>
      Some(
        EntityNotAssignedToRunner(address=ffi_cl_get_prop(js, "address").cast()),
      )
    Some("MailboxFull") =>
      Some(MailboxFull(address=ffi_cl_get_prop(js, "address").cast()))
    Some("MalformedMessage") =>
      Some(MalformedMessage(cause=ffi_cl_get_prop(js, "cause").cast()))
    Some("PersistenceError") =>
      Some(PersistenceError(cause=ffi_cl_get_prop(js, "cause").cast()))
    Some("RunnerNotRegistered") =>
      Some(RunnerNotRegistered(address=ffi_cl_get_prop(js, "address").cast()))
    Some("RunnerUnavailable") =>
      Some(RunnerUnavailable(address=ffi_cl_get_prop(js, "address").cast()))
    _ =>
      if ClusterError::is_cluster_error(raw) {
        let msg = @ffi.ffi_error_message(js)
        Some(
          Other(
            tag=@ffi.ffi_error_tag(js).unwrap_or("ClusterError"),
            message=if msg == "" { "ClusterError" } else { msg },
            raw~,
          ),
        )
      } else {
        None
      }
  }
}

///|
/// Decode an upstream `RawError` into `ClusterError`.
///
/// - **Extension**: Total raw error decoder for `ClusterError`.
pub fn ClusterError::from_raw(raw : @Effect.RawError) -> ClusterError {
  match ClusterError::try_from_raw(raw) {
    Some(err) => err
    None => {
      let msg = @ffi.ffi_error_message(@ffi.js(raw))
      Other(
        tag=@ffi.ffi_error_tag(@ffi.js(raw)).unwrap_or("ClusterError"),
        message=if msg == "" { "ClusterError" } else { msg },
        raw~,
      )
    }
  }
}

///|
fn cl_decode_error_or_upstream(raw : @Effect.RawError) -> Error? {
  match ClusterError::try_from_raw(raw) {
    Some(ce) => Some(ce)
    None => None
  }
}

///|
/// Construct `AlreadyProcessingMessage` cluster error.
///
/// - **Upstream**: `effect/cluster/ClusterError.AlreadyProcessingMessage`
pub fn already_processing_message(
  envelope_id~ : Snowflake,
  address~ : EntityAddress,
) -> ClusterError {
  AlreadyProcessingMessage(envelope_id~, address~)
}

///|
/// Construct `EntityNotAssignedToRunner` cluster error.
///
/// - **Upstream**: `effect/cluster/ClusterError.EntityNotAssignedToRunner`
pub fn entity_not_assigned_to_runner(address~ : EntityAddress) -> ClusterError {
  EntityNotAssignedToRunner(address~)
}

///|
/// Construct `MailboxFull` cluster error.
///
/// - **Upstream**: `effect/cluster/ClusterError.MailboxFull`
pub fn mailbox_full(address~ : EntityAddress) -> ClusterError {
  MailboxFull(address~)
}

///|
/// Construct `MalformedMessage` cluster error.
///
/// - **Upstream**: `effect/cluster/ClusterError.MalformedMessage`
pub fn malformed_message(cause~ : @Effect.RawError) -> ClusterError {
  MalformedMessage(cause~)
}

///|
/// Construct `MalformedMessage` from a string message.
///
/// - **Extension**: Convenience string constructor for `MalformedMessage`.
pub fn malformed_message_text(message : String) -> ClusterError {
  MalformedMessage(cause=@ffi.js(message).cast())
}

///|
/// Construct `PersistenceError` cluster error.
///
/// - **Upstream**: `effect/cluster/ClusterError.PersistenceError`
pub fn persistence_error(cause~ : @Effect.RawError) -> ClusterError {
  PersistenceError(cause~)
}

///|
/// Construct `RunnerNotRegistered` cluster error.
///
/// - **Upstream**: `effect/cluster/ClusterError.RunnerNotRegistered`
pub fn runner_not_registered(address~ : RunnerAddress) -> ClusterError {
  RunnerNotRegistered(address~)
}

///|
/// Construct `RunnerUnavailable` cluster error.
///
/// - **Upstream**: `effect/cluster/ClusterError.RunnerUnavailable`
pub fn runner_unavailable(address~ : RunnerAddress) -> ClusterError {
  RunnerUnavailable(address~)
}

///|
/// Convert a `ClusterError` into a failing `Effect`.
///
/// - **Extension**: Convenience helper to lift `ClusterError` into an `Effect` failure.
pub fn[A, R] ClusterError::to_effect(
  self : ClusterError,
) -> @Effect.Effect[A, Error, R] {
  @Effect.unsafe_from_js(ffi_cl_effect_fail(@ffi.js(self.to_raw()))).decode_error_or_upstream_raw(
    cl_decode_error_or_upstream,
  )
}

// -----------------------------------------------------------------------------
// ClusterMetrics
// -----------------------------------------------------------------------------

///|
/// BigInt gauge tracking the number of active entities on the current runner.
///
/// - **Upstream**: `effect/cluster/ClusterMetrics.entities`
pub fn cluster_metric_entities() -> @Observe.Gauge {
  ffi_cl_metric_gauge(
    "effect_cluster_entities",
    ffi_cl_metric_gauge_bigint_opts(),
  )
}

///|
/// BigInt gauge tracking the mailbox size of each resident entity.
///
/// - **Upstream**: `effect/cluster/ClusterMetrics.entityMailboxSize`
pub fn cluster_metric_entity_mailbox_size() -> @Observe.Gauge {
  ffi_cl_metric_gauge(
    "effect_cluster_entity_mailbox_size",
    ffi_cl_metric_gauge_bigint_opts(),
  )
}

///|
/// BigInt gauge tracking the maximum entity mailbox size per entity type.
///
/// - **Upstream**: `effect/cluster/ClusterMetrics.entityMailboxSizeMax`
pub fn cluster_metric_entity_mailbox_size_max() -> @Observe.Gauge {
  ffi_cl_metric_gauge(
    "effect_cluster_entity_mailbox_size_max",
    ffi_cl_metric_gauge_bigint_opts(),
  )
}

///|
/// BigInt gauge tracking the number of registered cluster runners.
///
/// - **Upstream**: `effect/cluster/ClusterMetrics.runners`
pub fn cluster_metric_runners() -> @Observe.Gauge {
  ffi_cl_metric_gauge(
    "effect_cluster_runners",
    ffi_cl_metric_gauge_bigint_opts(),
  )
}

///|
/// BigInt gauge tracking the number of cluster runners currently healthy.
///
/// - **Upstream**: `effect/cluster/ClusterMetrics.runnersHealthy`
pub fn cluster_metric_runners_healthy() -> @Observe.Gauge {
  ffi_cl_metric_gauge(
    "effect_cluster_runners_healthy",
    ffi_cl_metric_gauge_bigint_opts(),
  )
}

///|
/// BigInt gauge tracking the number of shards currently acquired by the runner.
///
/// - **Upstream**: `effect/cluster/ClusterMetrics.shards`
pub fn cluster_metric_shards() -> @Observe.Gauge {
  ffi_cl_metric_gauge(
    "effect_cluster_shards",
    ffi_cl_metric_gauge_bigint_opts(),
  )
}

///|
/// BigInt gauge tracking the number of shards currently being released.
///
/// - **Upstream**: `effect/cluster/ClusterMetrics.shardsReleasing`
pub fn cluster_metric_shards_releasing() -> @Observe.Gauge {
  ffi_cl_metric_gauge(
    "effect_cluster_shards_releasing",
    ffi_cl_metric_gauge_bigint_opts(),
  )
}

///|
/// BigInt gauge tracking the number of running cluster singletons.
///
/// - **Upstream**: `effect/cluster/ClusterMetrics.singletons`
pub fn cluster_metric_singletons() -> @Observe.Gauge {
  ffi_cl_metric_gauge(
    "effect_cluster_singletons",
    ffi_cl_metric_gauge_bigint_opts(),
  )
}

///|
/// Histogram timer tracking shard release duration in milliseconds.
///
/// - **Upstream**: `effect/cluster/ClusterMetrics.shardReleaseDuration`
pub fn cluster_metric_shard_release_duration() -> @Observe.Histogram {
  ffi_cl_metric_timer(
    "effect_cluster_shard_release",
    ffi_cl_metric_timer_opts(
      "Time taken to release a shard, including entity teardown, retries and lock storage recovery",
    ),
  )
}

///|
/// Read the current `Int64` value of a BigInt `ClusterMetrics` gauge.
///
/// - **Extension**: BigInt-safe gauge reader for `ClusterMetrics`.
pub fn[E, R] cluster_gauge_value(
  gauge : @Observe.Gauge,
) -> @Effect.Effect[Int64, E, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(ffi_cl_metric_value(@ffi.js(gauge)), fn(st) {
      @ffi.js(cl_bigint_to_int64(ffi_cl_get_prop(st, "value")))
    }),
  )
}

///|
/// Update a BigInt `ClusterMetrics` gauge with an `Int64` value.
///
/// - **Extension**: BigInt-safe gauge updater for `ClusterMetrics`.
pub fn[E, R] cluster_gauge_update(
  gauge : @Observe.Gauge,
  value : Int64,
) -> @Effect.Effect[Unit, E, R] {
  @Effect.unsafe_from_js(
    ffi_cl_metric_update(@ffi.js(gauge), cl_int64_to_bigint(value)),
  )
}

// -----------------------------------------------------------------------------
// ClusterWorkflowEngine
// -----------------------------------------------------------------------------

///|
/// Create a `WorkflowEngine` backed by cluster `Sharding` and `MessageStorage`.
///
/// - **Upstream**: `effect/cluster/ClusterWorkflowEngine.make`
pub fn[E, R : HasSharding + HasMessageStorage] cluster_workflow_engine_make() -> @Effect.Effect[
  @Workflow.WorkflowEngine,
  E,
  R,
] {
  let _cap_sharding : (R) -> @Effect.Provided[Sharding] = HasSharding::sharding_cap
  let _cap_ms : (R) -> @Effect.Provided[MessageStorage] = HasMessageStorage::message_storage_cap
  ignore(_cap_sharding)
  ignore(_cap_ms)
  @Effect.unsafe_from_js(
    @ffi.ffi_flat_map(@ffi.ffi_promise(fn() { ffi_cl_import_cwe_make() }), fn(
      eff,
    ) {
      eff
    }),
  )
}

// -----------------------------------------------------------------------------
// Envelope: AckChunk, Interrupt, OpaqueHole, Partial, PartialJson, PartialArray, RequestTransform
// -----------------------------------------------------------------------------

///|
/// Envelope acknowledgement sent after consuming a stream reply chunk.
///
/// - **Extension**: Opaque handle for `effect/cluster/Envelope.AckChunk`.
#external
pub type AckChunk

///|
/// Envelope signal requesting cancellation of an in-flight entity request.
///
/// - **Extension**: Opaque handle for `effect/cluster/Envelope.Interrupt`.
#external
pub type Interrupt

///|
/// Options handle or typed wrapper for `EntityHandlers` created by `Entity::of`.
///
/// - **Extension**: Opaque handle for `Entity` handler maps.
#external
pub type EntityHandlers

///|
/// Opaque handler queue replier passed to `Entity::to_layer_queue`.
///
/// - **Extension**: Opaque handle for `effect/cluster/Entity.Replier`.
#external
pub type Replier

///|
fn cl_ack_chunk_cls() -> @ffi.Js {
  let fields = ffi_cl_new_obj()
  ffi_cl_set_prop(fields, "_tag", ffi_cl_schema_tag("AckChunk"))
  ffi_cl_set_prop(fields, "id", @ffi.js(snowflake_from_big_int()))
  ffi_cl_set_prop(fields, "address", cl_entity_address_schema_js())
  ffi_cl_set_prop(fields, "requestId", @ffi.js(snowflake_from_big_int()))
  ffi_cl_set_prop(fields, "replyId", @ffi.js(snowflake_from_big_int()))
  let base = ffi_cl_call1(
    ffi_cl_schema_class("effect/cluster/Envelope/AckChunk"),
    fields,
  )
  ffi_cl_envelope_subclass(base, "~effect/cluster/Envelope")
}

///|
fn cl_interrupt_cls() -> @ffi.Js {
  let fields = ffi_cl_new_obj()
  ffi_cl_set_prop(fields, "_tag", ffi_cl_schema_tag("Interrupt"))
  ffi_cl_set_prop(fields, "id", @ffi.js(snowflake_from_big_int()))
  ffi_cl_set_prop(fields, "address", cl_entity_address_schema_js())
  ffi_cl_set_prop(fields, "requestId", @ffi.js(snowflake_from_big_int()))
  let base = ffi_cl_call1(
    ffi_cl_schema_class("effect/cluster/Envelope/Interrupt"),
    fields,
  )
  ffi_cl_envelope_subclass(base, "~effect/cluster/Envelope")
}

///|
/// Construct an `AckChunk` envelope.
///
/// - **Upstream**: `effect/cluster/Envelope.AckChunk`
pub fn ack_chunk(
  id~ : Snowflake,
  address~ : EntityAddress,
  request_id~ : Snowflake,
  reply_id~ : Snowflake,
) -> AckChunk {
  let cls = cl_ack_chunk_cls()
  let args = ffi_cl_new_obj()
  ffi_cl_set_prop(args, "id", @ffi.js(id))
  ffi_cl_set_prop(args, "address", @ffi.js(address))
  ffi_cl_set_prop(args, "requestId", @ffi.js(request_id))
  ffi_cl_set_prop(args, "replyId", @ffi.js(reply_id))
  ffi_cl_new1(cls, args).cast()
}

///|
/// Return the `AckChunk` envelope identifier.
///
/// - **Extension**: Getter for `AckChunk.id`.
pub fn AckChunk::id(self : AckChunk) -> Snowflake {
  ffi_cl_get_prop(@ffi.js(self), "id").cast()
}

///|
/// Return the target `EntityAddress` of an `AckChunk`.
///
/// - **Extension**: Getter for `AckChunk.address`.
pub fn AckChunk::address(self : AckChunk) -> EntityAddress {
  ffi_cl_get_prop(@ffi.js(self), "address").cast()
}

///|
/// Return the `requestId` of an `AckChunk`.
///
/// - **Extension**: Getter for `AckChunk.requestId`.
pub fn AckChunk::request_id(self : AckChunk) -> Snowflake {
  ffi_cl_get_prop(@ffi.js(self), "requestId").cast()
}

///|
/// Return the acknowledged `replyId` of an `AckChunk`.
///
/// - **Extension**: Getter for `AckChunk.replyId`.
pub fn AckChunk::reply_id(self : AckChunk) -> Snowflake {
  ffi_cl_get_prop(@ffi.js(self), "replyId").cast()
}

///|
/// Return a copy of this `AckChunk` with a new `requestId`.
///
/// - **Extension**: Wrapper for `AckChunk.withRequestId`.
pub fn AckChunk::with_request_id(
  self : AckChunk,
  request_id : Snowflake,
) -> AckChunk {
  ack_chunk(
    id=self.id(),
    address=self.address(),
    request_id~,
    reply_id=self.reply_id(),
  )
}

///|
/// Upcast `AckChunk` to `Envelope`.
///
/// - **Extension**: Subtype conversion from `AckChunk` to `Envelope`.
pub fn AckChunk::as_envelope(self : AckChunk) -> Envelope {
  @ffi.js(self).cast()
}

///|
/// Construct an `Interrupt` envelope.
///
/// - **Upstream**: `effect/cluster/Envelope.Interrupt`
pub fn interrupt(
  id~ : Snowflake,
  address~ : EntityAddress,
  request_id~ : Snowflake,
) -> Interrupt {
  let cls = cl_interrupt_cls()
  let args = ffi_cl_new_obj()
  ffi_cl_set_prop(args, "id", @ffi.js(id))
  ffi_cl_set_prop(args, "address", @ffi.js(address))
  ffi_cl_set_prop(args, "requestId", @ffi.js(request_id))
  ffi_cl_new1(cls, args).cast()
}

///|
/// Return the `Interrupt` envelope identifier.
///
/// - **Extension**: Getter for `Interrupt.id`.
pub fn Interrupt::id(self : Interrupt) -> Snowflake {
  ffi_cl_get_prop(@ffi.js(self), "id").cast()
}

///|
/// Return the target `EntityAddress` of an `Interrupt`.
///
/// - **Extension**: Getter for `Interrupt.address`.
pub fn Interrupt::address(self : Interrupt) -> EntityAddress {
  ffi_cl_get_prop(@ffi.js(self), "address").cast()
}

///|
/// Return the `requestId` of an `Interrupt`.
///
/// - **Extension**: Getter for `Interrupt.requestId`.
pub fn Interrupt::request_id(self : Interrupt) -> Snowflake {
  ffi_cl_get_prop(@ffi.js(self), "requestId").cast()
}

///|
/// Return a copy of this `Interrupt` with a new `requestId`.
///
/// - **Extension**: Wrapper for `Interrupt.withRequestId`.
pub fn Interrupt::with_request_id(
  self : Interrupt,
  request_id : Snowflake,
) -> Interrupt {
  interrupt(id=self.id(), address=self.address(), request_id~)
}

///|
/// Upcast `Interrupt` to `Envelope`.
///
/// - **Extension**: Subtype conversion from `Interrupt` to `Envelope`.
pub fn Interrupt::as_envelope(self : Interrupt) -> Envelope {
  @ffi.js(self).cast()
}

///|
/// Pass-through declaration schema representing an already-encoded envelope payload hole.
///
/// - **Upstream**: `effect/cluster/Envelope.OpaqueHole`
pub fn envelope_opaque_hole() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  let linked = ffi_cl_call2(
    ffi_cl_schema_link(),
    @ffi.js(@Schema.uint8_array()),
    ffi_cl_st_passthrough(),
  )
  ffi_cl_schema_declare(fn(_) { true }, ffi_cl_opaque_hole_opts(linked)).cast()
}

///|
fn cl_partial_request_schema_js() -> @ffi.Js {
  let fields = ffi_cl_new_obj()
  ffi_cl_set_prop(fields, "_tag", ffi_cl_schema_tag("Request"))
  ffi_cl_set_prop(fields, "requestId", @ffi.js(snowflake_from_big_int()))
  ffi_cl_set_prop(fields, "address", cl_entity_address_schema_js())
  ffi_cl_set_prop(fields, "tag", @ffi.js(@Schema.string()))
  ffi_cl_set_prop(fields, "payload", @ffi.js(envelope_opaque_hole()))
  ffi_cl_set_prop(fields, "headers", @ffi.js(@Schema.headers()))
  ffi_cl_set_prop(
    fields,
    "traceId",
    ffi_cl_schema_optional(@ffi.js(@Schema.string())),
  )
  ffi_cl_set_prop(
    fields,
    "spanId",
    ffi_cl_schema_optional(@ffi.js(@Schema.string())),
  )
  ffi_cl_set_prop(
    fields,
    "sampled",
    ffi_cl_schema_optional(@ffi.js(@Schema.bool())),
  )
  ffi_cl_schema_struct(fields)
}

///|
/// Union schema matching `PartialRequest | AckChunk | Interrupt`.
///
/// - **Upstream**: `effect/cluster/Envelope.Partial`
pub fn envelope_partial() -> @Schema.Schema[Envelope, Encoded] {
  let members : FixedArray[@ffi.Js] = [
    cl_partial_request_schema_js(),
    cl_ack_chunk_cls(),
    cl_interrupt_cls(),
  ]
  ffi_cl_schema_union(members).cast()
}

///|
/// JSON codec schema for `Envelope.Partial`.
///
/// - **Upstream**: `effect/cluster/Envelope.PartialJson`
pub fn envelope_partial_json() -> @Schema.Schema[Envelope, Encoded] {
  ffi_cl_schema_to_codec_json(@ffi.js(envelope_partial())).cast()
}

///|
/// Mutable array schema over `Envelope.PartialJson`.
///
/// - **Upstream**: `effect/cluster/Envelope.PartialArray`
pub fn envelope_partial_array() -> @Schema.Schema[Array[Envelope], Encoded] {
  ffi_cl_schema_mutable(ffi_cl_schema_array(@ffi.js(envelope_partial_json()))).cast()
}

///|
/// Transformation converting raw request records into tagged `Envelope.Request` objects.
///
/// - **Upstream**: `effect/cluster/Envelope.RequestTransform`
pub fn envelope_request_transform() -> @Schema.Transformation[
  Request,
  @Schema.Unknown,
  @Effect.NoEnv,
  @Effect.NoEnv,
] {
  ffi_cl_st_transform(
    ffi_cl_st_transform_opts(
      fn(u) { @ffi.js(ffi_envelope_make_request(u.cast())) },
      fn(u) { u },
    ),
  ).cast()
}

///|
/// Construct an `EnvelopeOptionsHandle` for `envelope_make_request` or `envelope_primary_key_by_address`.
///
/// - **Extension**: Constructor helper for `EnvelopeOptionsHandle`.
pub fn EnvelopeOptionsHandle::make(
  address~ : EntityAddress,
  tag~ : String,
  request_id? : Snowflake,
  payload? : @Schema.Unknown,
  headers? : @Http.Headers,
  id? : String,
  trace_id? : String,
  span_id? : String,
  sampled? : Bool,
) -> EnvelopeOptionsHandle {
  let o = ffi_cl_new_obj()
  ffi_cl_set_prop(o, "address", @ffi.js(address))
  ffi_cl_set_prop(o, "tag", @ffi.js(tag))
  match request_id {
    Some(r) => ffi_cl_set_prop(o, "requestId", @ffi.js(r))
    None => ()
  }
  match payload {
    Some(p) => ffi_cl_set_prop(o, "payload", @ffi.js(p))
    None => ()
  }
  match headers {
    Some(h) => ffi_cl_set_prop(o, "headers", @ffi.js(h))
    None => ()
  }
  match id {
    Some(i) => ffi_cl_set_prop(o, "id", @ffi.js(i))
    None => ()
  }
  match trace_id {
    Some(t) => ffi_cl_set_prop(o, "traceId", @ffi.js(t))
    None => ()
  }
  match span_id {
    Some(s) => ffi_cl_set_prop(o, "spanId", @ffi.js(s))
    None => ()
  }
  match sampled {
    Some(b) => ffi_cl_set_prop(o, "sampled", @ffi.js(b))
    None => ()
  }
  o.cast()
}

///|
/// Return the RPC tag of an envelope `Request`.
///
/// - **Extension**: Getter for `Envelope.Request.tag`.
pub fn Request::tag(self : Request) -> String {
  ffi_cl_get_prop(@ffi.js(self), "tag").cast()
}

///|
/// Return the `requestId` snowflake of an envelope `Request`.
///
/// - **Extension**: Getter for `Envelope.Request.requestId`.
pub fn Request::request_id(self : Request) -> Snowflake {
  ffi_cl_get_prop(@ffi.js(self), "requestId").cast()
}

///|
/// Return the target `EntityAddress` of an envelope `Request`.
///
/// - **Extension**: Getter for `Envelope.Request.address`.
pub fn Request::address(self : Request) -> EntityAddress {
  ffi_cl_get_prop(@ffi.js(self), "address").cast()
}

///|
/// Return the payload of an envelope `Request`.
///
/// - **Extension**: Getter for `Envelope.Request.payload`.
pub fn Request::payload(self : Request) -> @Schema.Unknown {
  ffi_cl_get_prop(@ffi.js(self), "payload").cast()
}

///|
/// Upcast a `Request` to `Envelope`.
///
/// - **Extension**: Subtype conversion from `Request` to `Envelope`.
pub fn Request::as_envelope(self : Request) -> Envelope {
  @ffi.js(self).cast()
}

// -----------------------------------------------------------------------------
// Entity additions
// -----------------------------------------------------------------------------

///|
/// Internal persisted and uninterruptible RPC used to keep entities alive while a resource is held.
///
/// - **Upstream**: `effect/cluster/Entity.KeepAliveRpc`
pub fn keep_alive_rpc() -> @Rpc.Rpc[Unit, Unit, @Effect.NoError] {
  @Rpc.Rpc::infallible(
    "Cluster/Entity/keepAlive",
    payload=@Schema.void_(),
    success=@Schema.void_(),
  )
  .annotate("effect/cluster/ClusterSchema/Persisted", true)
  .annotate("effect/cluster/ClusterSchema/Uninterruptible", true)
}

///|
/// Attach an annotation key/value pair to an `Entity`.
///
/// - **Upstream**: `effect/cluster/Entity.Entity.annotate`
pub fn[S] Entity::annotate(
  self : Entity,
  key : @Effect.Key,
  value : S,
) -> Entity {
  ffi_cl_entity_annotate(self, key, @ffi.js(value))
}

///|
/// Merge a `Context` of annotations into an `Entity`.
///
/// - **Upstream**: `effect/cluster/Entity.Entity.annotateMerge`
pub fn Entity::annotate_merge(
  self : Entity,
  annotations : @Effect.Context,
) -> Entity {
  ffi_cl_entity_annotate_merge(self, annotations)
}

///|
/// Attach an annotation key/value pair to every RPC in this `Entity`'s protocol.
///
/// - **Upstream**: `effect/cluster/Entity.Entity.annotateRpcs`
pub fn[S] Entity::annotate_rpcs(
  self : Entity,
  key : @Effect.Key,
  value : S,
) -> Entity {
  ffi_cl_entity_annotate_rpcs(self, key, @ffi.js(value))
}

///|
/// Merge a `Context` of annotations into every RPC in this `Entity`'s protocol.
///
/// - **Upstream**: `effect/cluster/Entity.Entity.annotateRpcsMerge`
pub fn Entity::annotate_rpcs_merge(
  self : Entity,
  context : @Effect.Context,
) -> Entity {
  ffi_cl_entity_annotate_rpcs_merge(self, context)
}

///|
/// Effect resolving an entity client factory `(entityId) -> EntityClient` using `Sharding`.
///
/// - **Upstream**: `effect/cluster/Entity.Entity.client`
pub fn[E, R : HasSharding] Entity::client(
  self : Entity,
) -> @Effect.Effect[(String) -> EntityClient, E, R] {
  let _cap_sharding : (R) -> @Effect.Provided[Sharding] = HasSharding::sharding_cap
  ignore(_cap_sharding)
  @Effect.unsafe_from_js(
    @ffi.ffi_map(ffi_cl_entity_client(self), fn(make_fn) {
      @ffi.js(fn(entity_id : String) -> EntityClient {
        ffi_cl_call1(make_fn, @ffi.js(entity_id)).cast()
      })
    }),
  )
}

///|
/// Construct a typed `EntityHandlers` object for this `Entity` from handler entries.
///
/// - **Upstream**: `effect/cluster/Entity.Entity.of`
pub fn Entity::of(
  self : Entity,
  handlers : ArrayView[EntityHandlerEntry],
) -> EntityHandlers {
  let len = handlers.length()
  let tags = FixedArray::make(len, "")
  let fns : FixedArray[@ffi.Js] = FixedArray::make(len, @ffi.ffi_undefined())
  for i = 0; i < len; i = i + 1 {
    tags[i] = handlers[i].tag
    fns[i] = handlers[i].fn_js
  }
  ffi_cl_entity_of(self, ffi_entity_handlers_obj(tags, fns)).cast()
}

///|
/// Succeed a queued request via `Replier`.
///
/// - **Extension**: Method wrapper for `Replier.succeed`.
pub fn[A, E, R] Replier::succeed(
  self : Replier,
  request : Request,
  value : A,
) -> @Effect.Effect[Unit, E, R] {
  @Effect.unsafe_from_js(
    ffi_cl_replier_succeed(@ffi.js(self), request, @ffi.js(value)),
  )
}

///|
/// Fail a queued request with a typed error via `Replier`.
///
/// - **Extension**: Method wrapper for `Replier.fail`.
pub fn[Err, E, R] Replier::fail(
  self : Replier,
  request : Request,
  error : Err,
) -> @Effect.Effect[Unit, E, R] {
  @Effect.unsafe_from_js(
    ffi_cl_replier_fail(@ffi.js(self), request, @ffi.js(error)),
  )
}

///|
/// Fail a queued request with a `Cause` via `Replier`.
///
/// - **Extension**: Method wrapper for `Replier.failCause`.
pub fn[E, R] Replier::fail_cause(
  self : Replier,
  request : Request,
  cause : @Effect.CauseRaw,
) -> @Effect.Effect[Unit, E, R] {
  @Effect.unsafe_from_js(
    ffi_cl_replier_fail_cause(@ffi.js(self), request, cause),
  )
}

///|
/// Complete a queued request with an `ExitRaw` via `Replier`.
///
/// - **Extension**: Method wrapper for `Replier.complete`.
pub fn[E, R] Replier::complete(
  self : Replier,
  request : Request,
  exit : @Effect.ExitRaw,
) -> @Effect.Effect[Unit, E, R] {
  @Effect.unsafe_from_js(ffi_cl_replier_complete(@ffi.js(self), request, exit))
}

///|
fn cl_build_entity_queue_opts(
  max_idle_time : @Effect.Duration?,
  mailbox_capacity : Int32?,
  mailbox_metrics : Bool?,
  disable_fatal_defects : Bool?,
  defect_retry_policy : @Schedule.Schedule[
    @Schema.Unknown,
    @Schema.Unknown,
    @Effect.NoError,
    @Effect.NoEnv,
  ]?,
  span_attributes : Map[String, String]?,
) -> @ffi.Js {
  let cap_js = match mailbox_capacity {
    Some(n) => @ffi.js(n)
    None => @ffi.ffi_undefined()
  }
  let policy_js = match defect_retry_policy {
    Some(p) => @ffi.js(p)
    None => @ffi.ffi_undefined()
  }
  let attrs_js = match span_attributes {
    Some(m) => {
      let o = ffi_cl_new_obj()
      m.each(fn(k, v) { ffi_cl_set_prop(o, k, @ffi.js(v)) })
      o
    }
    None => @ffi.ffi_undefined()
  }
  ffi_cl_entity_queue_opts(
    cl_opt_dur(max_idle_time),
    @ffi.ffi_undefined(),
    cap_js,
    cl_opt_bool(mailbox_metrics),
    cl_opt_bool(disable_fatal_defects),
    policy_js,
    attrs_js,
  )
}

///|
/// Register a queue-based entity handler `Layer` receiving a mailbox `Queue[Request]` and `Replier`.
///
/// - **Upstream**: `effect/cluster/Entity.Entity.toLayerQueue`
pub fn[E, RIn : HasSharding] Entity::to_layer_queue(
  self : Entity,
  build : (@State.Queue[Request], Replier) -> @Effect.Effect[Unit, E, RIn],
  max_idle_time? : @Effect.Duration,
  mailbox_capacity? : Int32,
  mailbox_metrics? : Bool,
  disable_fatal_defects? : Bool,
  defect_retry_policy? : @Schedule.Schedule[
    @Schema.Unknown,
    @Schema.Unknown,
    @Effect.NoError,
    @Effect.NoEnv,
  ],
  span_attributes? : Map[String, String],
) -> @Effect.Layer[@Effect.NoEnv, E, RIn] {
  let _cap_sharding : (RIn) -> @Effect.Provided[Sharding] = HasSharding::sharding_cap
  ignore(_cap_sharding)
  let opts = cl_build_entity_queue_opts(
    max_idle_time, mailbox_capacity, mailbox_metrics, disable_fatal_defects, defect_retry_policy,
    span_attributes,
  )
  let wrapped = ffi_cl_queue_build_wrap(fn(q, r) {
    @ffi.js(build(q.cast(), r.cast()))
  })
  ffi_cl_entity_to_layer_queue(self, @ffi.js(wrapped), opts).cast()
}

///|
/// Options object for `entity_resource_make`.
#external
pub type EntityResourceOptionsHandle

///|
/// Construct `EntityResourceOptionsHandle` for `entity_resource_make`.
///
/// - **Extension**: Constructor helper for `EntityResourceOptionsHandle`.
pub fn[A, E, R] EntityResourceOptionsHandle::make(
  acquire~ : @Effect.Effect[A, E, R],
  idle_time_to_live? : @Effect.Duration,
) -> EntityResourceOptionsHandle {
  let o = ffi_cl_new_obj()
  ffi_cl_set_prop(o, "acquire", @ffi.js(acquire))
  match idle_time_to_live {
    Some(d) => ffi_cl_set_prop(o, "idleTimeToLive", @ffi.js(d))
    None => ()
  }
  o.cast()
}

///|
/// Close the underlying `EntityResource` immediately.
///
/// - **Upstream**: `effect/cluster/EntityResource.EntityResource.close`
pub fn[E, R] EntityResource::close(
  self : EntityResource,
) -> @Effect.Effect[Unit, E, R] {
  @Effect.unsafe_from_js(ffi_cl_entity_resource_close(self))
}

///|
/// Acquire a scoped handle to the resource managed by `EntityResource`.
///
/// - **Upstream**: `effect/cluster/EntityResource.EntityResource.get`
pub fn[R : @Effect.HasScope] EntityResource::get(
  self : EntityResource,
) -> @Effect.Effect[@Schema.Unknown, Error, R] {
  let _cap_scope : (R) -> @Effect.Provided[@Effect.Scope] = @Effect.HasScope::scope_cap
  ignore(_cap_scope)
  @Effect.unsafe_from_js(ffi_cl_entity_resource_get(self)).decode_error_or_upstream_raw(
    cl_decode_error_or_upstream,
  )
}

// -----------------------------------------------------------------------------
// HttpRunner
// -----------------------------------------------------------------------------

///|
/// Build an Effect returning the cluster runner HTTP handler effect.
///
/// - **Upstream**: `effect/cluster/HttpRunner.toHttpEffect`
pub fn[
  R : @Effect.HasScope + @Rpc.HasRpcSerialization + HasSharding + HasMessageStorage,
  RHttp : @Effect.HasScope + @Http.HasHttpServerRequest,
] http_runner_to_http_effect() -> @Effect.Effect[
  @Effect.Effect[@Http.HttpServerResponse, @Effect.NoError, RHttp],
  @Effect.NoError,
  R,
] {
  let _cap_scope : (R) -> @Effect.Provided[@Effect.Scope] = @Effect.HasScope::scope_cap
  let _cap_rpc : (R) -> @Effect.Provided[@Rpc.RpcSerialization] = @Rpc.HasRpcSerialization::rpc_serialization_cap
  let _cap_sharding : (R) -> @Effect.Provided[Sharding] = HasSharding::sharding_cap
  let _cap_ms : (R) -> @Effect.Provided[MessageStorage] = HasMessageStorage::message_storage_cap
  let _cap_hscope : (RHttp) -> @Effect.Provided[@Effect.Scope] = @Effect.HasScope::scope_cap
  let _cap_hreq : (RHttp) -> @Effect.Provided[@Http.HttpServerRequest] = @Http.HasHttpServerRequest::http_server_request_cap
  ignore(_cap_scope)
  ignore(_cap_rpc)
  ignore(_cap_sharding)
  ignore(_cap_ms)
  ignore(_cap_hscope)
  ignore(_cap_hreq)
  @Effect.unsafe_from_js(
    @ffi.ffi_flat_map(
      @ffi.ffi_promise(fn() { ffi_cl_import_http_runner_to_http_effect() }),
      fn(eff) { eff },
    ),
  )
}

///|
/// Build an Effect returning the cluster runner WebSocket HTTP handler effect.
///
/// - **Upstream**: `effect/cluster/HttpRunner.toHttpEffectWebsocket`
pub fn[
  R : @Effect.HasScope + @Rpc.HasRpcSerialization + HasSharding + HasMessageStorage,
  RHttp : @Effect.HasScope + @Http.HasHttpServerRequest,
] http_runner_to_http_effect_websocket() -> @Effect.Effect[
  @Effect.Effect[@Http.HttpServerResponse, @Effect.NoError, RHttp],
  @Effect.NoError,
  R,
] {
  let _cap_scope : (R) -> @Effect.Provided[@Effect.Scope] = @Effect.HasScope::scope_cap
  let _cap_rpc : (R) -> @Effect.Provided[@Rpc.RpcSerialization] = @Rpc.HasRpcSerialization::rpc_serialization_cap
  let _cap_sharding : (R) -> @Effect.Provided[Sharding] = HasSharding::sharding_cap
  let _cap_ms : (R) -> @Effect.Provided[MessageStorage] = HasMessageStorage::message_storage_cap
  let _cap_hscope : (RHttp) -> @Effect.Provided[@Effect.Scope] = @Effect.HasScope::scope_cap
  let _cap_hreq : (RHttp) -> @Effect.Provided[@Http.HttpServerRequest] = @Http.HasHttpServerRequest::http_server_request_cap
  ignore(_cap_scope)
  ignore(_cap_rpc)
  ignore(_cap_sharding)
  ignore(_cap_ms)
  ignore(_cap_hscope)
  ignore(_cap_hreq)
  @Effect.unsafe_from_js(
    @ffi.ffi_flat_map(
      @ffi.ffi_promise(fn() { ffi_cl_import_http_runner_to_http_effect_ws() }),
      fn(eff) { eff },
    ),
  )
}

// -----------------------------------------------------------------------------
// K8sHttpClient
// -----------------------------------------------------------------------------

///|
/// Kubernetes pod readiness condition record (`type`, `status`, `lastTransitionTime`).
///
/// - **Extension**: MoonBit struct representing a Kubernetes pod condition entry.
pub(all) struct PodCondition {
  type_ : String
  status : String
  last_transition_time : String?
}

///|
/// Kubernetes pod status handle (`phase`, `conditions`, `podIP`, `hostIP`).
///
/// - **Extension**: Opaque handle for `effect/cluster/K8sHttpClient.PodStatus`.
#external
pub type PodStatus

///|
/// Construct a `PodStatus` handle.
///
/// - **Upstream**: `effect/cluster/K8sHttpClient.PodStatus`
pub fn pod_status(
  phase~ : String,
  pod_ip~ : String,
  host_ip~ : String,
  conditions~ : ArrayView[PodCondition] = [],
) -> PodStatus {
  let cond_schema = {
    let cf = ffi_cl_new_obj()
    ffi_cl_set_prop(cf, "type", @ffi.js(@Schema.string()))
    ffi_cl_set_prop(cf, "status", @ffi.js(@Schema.string()))
    ffi_cl_set_prop(
      cf,
      "lastTransitionTime",
      ffi_cl_schema_null_or(@ffi.js(@Schema.string())),
    )
    ffi_cl_schema_struct(cf)
  }
  let pf = ffi_cl_new_obj()
  ffi_cl_set_prop(pf, "phase", @ffi.js(@Schema.string()))
  ffi_cl_set_prop(pf, "conditions", ffi_cl_schema_array(cond_schema))
  ffi_cl_set_prop(pf, "podIP", @ffi.js(@Schema.string()))
  ffi_cl_set_prop(pf, "hostIP", @ffi.js(@Schema.string()))
  let cls = ffi_cl_call1(
    ffi_cl_schema_class("@effect/cluster/K8sHttpClient/PodStatus"),
    pf,
  )
  let conds_arr = FixedArray::makei(conditions.length(), fn(i) {
    let c = conditions[i]
    let co = ffi_cl_new_obj()
    ffi_cl_set_prop(co, "type", @ffi.js(c.type_))
    ffi_cl_set_prop(co, "status", @ffi.js(c.status))
    match c.last_transition_time {
      Some(t) => ffi_cl_set_prop(co, "lastTransitionTime", @ffi.js(t))
      None => ffi_cl_set_prop(co, "lastTransitionTime", @ffi.ffi_null())
    }
    co
  })
  let args = ffi_cl_new_obj()
  ffi_cl_set_prop(args, "phase", @ffi.js(phase))
  ffi_cl_set_prop(args, "conditions", @ffi.js(conds_arr))
  ffi_cl_set_prop(args, "podIP", @ffi.js(pod_ip))
  ffi_cl_set_prop(args, "hostIP", @ffi.js(host_ip))
  ffi_cl_new1(cls, args).cast()
}

///|
/// Return the pod lifecycle phase string.
///
/// - **Extension**: Getter for `PodStatus.phase`.
pub fn PodStatus::phase(self : PodStatus) -> String {
  ffi_cl_get_prop(@ffi.js(self), "phase").cast()
}

///|
/// Return the pod IP address string.
///
/// - **Extension**: Getter for `PodStatus.podIP`.
pub fn PodStatus::pod_ip(self : PodStatus) -> String {
  ffi_cl_get_prop(@ffi.js(self), "podIP").cast()
}

///|
/// Return the host node IP address string.
///
/// - **Extension**: Getter for `PodStatus.hostIP`.
pub fn PodStatus::host_ip(self : PodStatus) -> String {
  ffi_cl_get_prop(@ffi.js(self), "hostIP").cast()
}

///|
/// Return the pod condition entries.
///
/// - **Extension**: Getter for `PodStatus.conditions`.
pub fn PodStatus::conditions(self : PodStatus) -> Array[PodCondition] {
  let raw : FixedArray[@ffi.Js] = ffi_cl_get_prop(@ffi.js(self), "conditions").cast()
  let out : Array[PodCondition] = []
  for i = 0; i < raw.length(); i = i + 1 {
    let c = raw[i]
    let ltt = ffi_cl_get_prop(c, "lastTransitionTime")
    let ltt_opt = if ffi_cl_is_null_or_undef(ltt) {
      None
    } else {
      Some((ltt.cast() : String))
    }
    out.push({
      type_: ffi_cl_get_prop(c, "type").cast(),
      status: ffi_cl_get_prop(c, "status").cast(),
      last_transition_time: ltt_opt,
    })
  }
  out
}

///|
/// Kubernetes Pod specification handle (`effect/cluster/K8sHttpClient.Pod`).
///
/// - **Upstream**: `effect/cluster/K8sHttpClient.Pod`
#external
pub type Pod

///|
/// Effect creating a Kubernetes pod creation runner `(Pod) -> Effect[PodStatus, NoError, RPod]`.
///
/// - **Upstream**: `effect/cluster/K8sHttpClient.makeCreatePod`
pub fn[R : HasK8sHttpClient, RPod : @Effect.HasScope] k8s_http_client_make_create_pod() -> @Effect.Effect[
  (Pod) -> @Effect.Effect[PodStatus, @Effect.NoError, RPod],
  @Effect.NoError,
  R,
] {
  let _cap_k8s : (R) -> @Effect.Provided[K8sHttpClient] = HasK8sHttpClient::k8s_http_client_cap
  let _cap_pod : (RPod) -> @Effect.Provided[@Effect.Scope] = @Effect.HasScope::scope_cap
  ignore(_cap_k8s)
  ignore(_cap_pod)
  @Effect.unsafe_from_js(
    @ffi.ffi_map(
      @ffi.ffi_flat_map(
        @ffi.ffi_promise(fn() { ffi_cl_import_k8s_make_create_pod() }),
        fn(eff) { eff },
      ),
      fn(create_fn) {
        @ffi.js(fn(
          spec : Pod,
        ) -> @Effect.Effect[PodStatus, @Effect.NoError, RPod] {
          @Effect.unsafe_from_js(ffi_cl_call1(create_fn, @ffi.js(spec)))
        })
      },
    ),
  )
}

///|
fn cl_decode_k8s_error(raw : @Effect.RawError) -> Error? {
  match @ffi.ffi_error_tag(@ffi.js(raw)) {
    Some("SchemaError") => {
      let msg = @ffi.ffi_error_message(@ffi.js(raw))
      Some(
        @Schema.SchemaError(message=if msg == "" { "SchemaError" } else { msg }),
      )
    }
    _ => Some(@Http.HttpClientError::from_raw(raw))
  }
}

///|
/// Effect returning a cached TTL-backed effect to fetch running Kubernetes `Pod`s keyed by IP.
///
/// - **Upstream**: `effect/cluster/K8sHttpClient.makeGetPods`
pub fn[R : HasK8sHttpClient] k8s_http_client_make_get_pods(
  namespace_? : String,
  label_selector? : String,
) -> @Effect.Effect[
  @Effect.Effect[Map[String, Pod], Error, @Effect.NoEnv],
  @Effect.NoError,
  R,
] {
  let _cap_k8s : (R) -> @Effect.Provided[K8sHttpClient] = HasK8sHttpClient::k8s_http_client_cap
  ignore(_cap_k8s)
  let opts = ffi_cl_k8s_get_pods_opts(
    cl_opt_str(namespace_),
    cl_opt_str(label_selector),
  )
  @Effect.unsafe_from_js(
    @ffi.ffi_map(
      @ffi.ffi_flat_map(
        @ffi.ffi_promise(fn() { ffi_cl_import_k8s_make_get_pods(opts) }),
        fn(eff) { eff },
      ),
      fn(inner_eff) {
        let converted : @Effect.Effect[Map[String, Pod], Error, @Effect.NoEnv] = @Effect.unsafe_from_js(
          @ffi.ffi_map(inner_eff, fn(js_map) {
            let entries = ffi_cl_js_map_entries(js_map)
            let m : Map[String, Pod] = Map([])
            for i = 0; i < entries.length(); i = i + 1 {
              let k : String = ffi_cl_pair_first(entries[i]).cast()
              let v : Pod = ffi_cl_pair_second(entries[i]).cast()
              m[k] = v
            }
            @ffi.js(m)
          }),
        ).decode_error_or_upstream_raw(cl_decode_k8s_error)
        @ffi.js(converted)
      },
    ),
  )
}

// -----------------------------------------------------------------------------
// Message: IncomingEnvelope, IncomingRequestLocal
// -----------------------------------------------------------------------------

///|
/// Incoming non-request envelope (`AckChunk` or `Interrupt`).
///
/// - **Extension**: Opaque handle for `effect/cluster/Message.IncomingEnvelope`.
#external
pub type IncomingEnvelope

///|
/// Local in-process request message paired with direct reply callback and annotations.
///
/// - **Extension**: Opaque handle for `effect/cluster/Message.IncomingRequestLocal`.
#external
pub type IncomingRequestLocal

///|
/// Construct an `IncomingEnvelope` wrapping an `AckChunk` or `Interrupt` `Envelope`.
///
/// - **Upstream**: `effect/cluster/Message.IncomingEnvelope`
pub fn message_incoming_envelope(envelope : Envelope) -> IncomingEnvelope {
  let cls = ffi_cl_data_tagged_class("IncomingEnvelope")
  let args = ffi_cl_new_obj()
  ffi_cl_set_prop(args, "envelope", @ffi.js(envelope))
  ffi_cl_new1(cls, args).cast()
}

///|
/// Extract the underlying `Envelope` from `IncomingEnvelope`.
///
/// - **Extension**: Getter for `IncomingEnvelope.envelope`.
pub fn IncomingEnvelope::envelope(self : IncomingEnvelope) -> Envelope {
  ffi_cl_get_prop(@ffi.js(self), "envelope").cast()
}

///|
/// Upcast `IncomingEnvelope` to `Incoming`.
///
/// - **Extension**: Subtype conversion from `IncomingEnvelope` to `Incoming`.
pub fn IncomingEnvelope::as_incoming(self : IncomingEnvelope) -> Incoming {
  @ffi.js(self).cast()
}

///|
/// Upcast `IncomingEnvelope` to `IncomingLocal`.
///
/// - **Extension**: Subtype conversion from `IncomingEnvelope` to `IncomingLocal`.
pub fn IncomingEnvelope::as_incoming_local(
  self : IncomingEnvelope,
) -> IncomingLocal {
  @ffi.js(self).cast()
}

///|
/// Construct an `IncomingRequestLocal` message.
///
/// - **Upstream**: `effect/cluster/Message.IncomingRequestLocal`
pub fn message_incoming_request_local(
  envelope~ : Request,
  respond~ : (Reply) -> @Effect.Effect[Unit, @Effect.NoError, @Effect.NoEnv],
  annotations~ : @Effect.Context,
  last_sent_reply? : Reply,
  caller_scope? : @Effect.Scope,
) -> IncomingRequestLocal {
  let cls = ffi_cl_data_tagged_class("IncomingRequestLocal")
  let args = ffi_cl_new_obj()
  ffi_cl_set_prop(args, "envelope", @ffi.js(envelope))
  let lsr = match last_sent_reply {
    Some(r) => ffi_cl_option_some(@ffi.js(r))
    None => ffi_cl_option_none()
  }
  ffi_cl_set_prop(args, "lastSentReply", lsr)
  let wrapped_respond = ffi_cl_respond_wrap(fn(r) { @ffi.js(respond(r.cast())) })
  ffi_cl_set_prop(args, "respond", @ffi.js(wrapped_respond))
  ffi_cl_set_prop(args, "annotations", @ffi.js(annotations))
  match caller_scope {
    Some(sc) => ffi_cl_set_prop(args, "callerScope", @ffi.js(sc))
    None => ()
  }
  ffi_cl_new1(cls, args).cast()
}

///|
/// Extract the `Request` envelope of `IncomingRequestLocal`.
///
/// - **Extension**: Getter for `IncomingRequestLocal.envelope`.
pub fn IncomingRequestLocal::envelope(self : IncomingRequestLocal) -> Request {
  ffi_cl_get_prop(@ffi.js(self), "envelope").cast()
}

///|
/// Extract the annotations `Context` of `IncomingRequestLocal`.
///
/// - **Extension**: Getter for `IncomingRequestLocal.annotations`.
pub fn IncomingRequestLocal::annotations(
  self : IncomingRequestLocal,
) -> @Effect.Context {
  ffi_cl_get_prop(@ffi.js(self), "annotations").cast()
}

///|
/// Extract the optional `lastSentReply` of `IncomingRequestLocal`.
///
/// - **Extension**: Getter for `IncomingRequestLocal.lastSentReply`.
pub fn IncomingRequestLocal::last_sent_reply(
  self : IncomingRequestLocal,
) -> Reply? {
  let opt = ffi_cl_get_prop(@ffi.js(self), "lastSentReply")
  if @ffi.ffi_option_is_some(opt) {
    Some(@ffi.ffi_option_value(opt).cast())
  } else {
    None
  }
}

///|
/// Upcast `IncomingRequestLocal` to `IncomingLocal`.
///
/// - **Extension**: Subtype conversion from `IncomingRequestLocal` to `IncomingLocal`.
pub fn IncomingRequestLocal::as_incoming_local(
  self : IncomingRequestLocal,
) -> IncomingLocal {
  @ffi.js(self).cast()
}

// -----------------------------------------------------------------------------
// MessageStorage: SaveResultEncoded, noop, options helpers
// -----------------------------------------------------------------------------

///|
/// Encoded variant selector for `message_storage_save_result_encoded`.
///
/// - **Extension**: MoonBit enum modelling `MessageStorage.SaveResultEncoded` variants.
pub(all) enum SaveResultEncodedInput {
  Success
  Duplicate(original_id~ : Snowflake, last_received_reply~ : Encoded?)
}

///|
/// Construct an encoded `SaveResult` via `SaveResultEncoded`.
///
/// - **Upstream**: `effect/cluster/MessageStorage.SaveResultEncoded`
pub fn message_storage_save_result_encoded(
  input : SaveResultEncodedInput,
) -> SaveResult {
  let te = ffi_cl_data_tagged_enum()
  match input {
    Success =>
      ffi_cl_tagged_enum_call(te, "Success", @ffi.ffi_undefined()).cast()
    Duplicate(original_id~, last_received_reply~) => {
      let args = ffi_cl_new_obj()
      ffi_cl_set_prop(args, "originalId", @ffi.js(original_id))
      let opt = match last_received_reply {
        Some(r) => ffi_cl_option_some(@ffi.js(r))
        None => ffi_cl_option_none()
      }
      ffi_cl_set_prop(args, "lastReceivedReply", opt)
      ffi_cl_tagged_enum_call(te, "Duplicate", args).cast()
    }
  }
}

///|
/// Return the `_tag` of a `SaveResult` (`"Success"` or `"Duplicate"`).
///
/// - **Extension**: Tag accessor for `SaveResult`.
pub fn SaveResult::tag(self : SaveResult) -> String {
  ffi_cl_get_prop(@ffi.js(self), "_tag").cast()
}

///|
/// Construct a `MessageStorage` no-op service discarding all requests, envelopes, and replies.
///
/// - **Upstream**: `effect/cluster/MessageStorage.noop`
pub fn message_storage_noop() -> MessageStorage {
  let eff_void = ffi_cl_effect_succeed(@ffi.ffi_undefined())
  let eff_zero = ffi_cl_effect_succeed(@ffi.js(0.0))
  let eff_none = ffi_cl_effect_succeed(ffi_cl_option_none())
  let empty_arr : FixedArray[@ffi.Js] = []
  let eff_empty = ffi_cl_effect_succeed(@ffi.js(empty_arr))
  let eff_success = ffi_cl_effect_succeed(
    @ffi.js(message_storage_save_result_encoded(Success)),
  )
  let obj = ffi_cl_noop_storage_obj_fixed(
    eff_void,
    eff_zero,
    eff_none,
    eff_empty,
    eff_success,
    fn(v) { ffi_cl_effect_succeed(v) },
  )
  ffi_cl_effect_run_sync(ffi_message_storage_make(obj.cast())).cast()
}

// -----------------------------------------------------------------------------
// Reply: Chunk, WithExit
// -----------------------------------------------------------------------------

///|
/// Streaming reply chunk carrying one or more emitted RPC values.
///
/// - **Extension**: Opaque handle for `effect/cluster/Reply.Chunk`.
#external
pub type Chunk

///|
/// Terminal reply carrying an `Exit` value for a cluster RPC request.
///
/// - **Extension**: Opaque handle for `effect/cluster/Reply.WithExit`.
#external
pub type WithExit

///|
/// Construct a streaming `Chunk` reply.
///
/// - **Upstream**: `effect/cluster/Reply.Chunk`
pub fn reply_chunk(
  id~ : Snowflake,
  request_id~ : Snowflake,
  sequence~ : Int32,
  values~ : ArrayView[@Schema.Unknown],
) -> Chunk {
  let cls = ffi_cl_data_tagged_class("Chunk")
  let args = ffi_cl_new_obj()
  ffi_cl_set_prop(args, "id", @ffi.js(id))
  ffi_cl_set_prop(args, "requestId", @ffi.js(request_id))
  ffi_cl_set_prop(args, "sequence", @ffi.js(sequence))
  let js_vals = FixedArray::makei(values.length(), fn(i) { @ffi.js(values[i]) })
  ffi_cl_set_prop(args, "values", @ffi.js(js_vals))
  ffi_cl_with_type_id(ffi_cl_new1(cls, args), "~effect/cluster/Reply").cast()
}

///|
/// Return the reply `Snowflake` id of a `Chunk`.
///
/// - **Extension**: Getter for `Chunk.id`.
pub fn Chunk::id(self : Chunk) -> Snowflake {
  ffi_cl_get_prop(@ffi.js(self), "id").cast()
}

///|
/// Return the `requestId` associated with this `Chunk`.
///
/// - **Extension**: Getter for `Chunk.requestId`.
pub fn Chunk::request_id(self : Chunk) -> Snowflake {
  ffi_cl_get_prop(@ffi.js(self), "requestId").cast()
}

///|
/// Return the 0-based sequence index of this `Chunk`.
///
/// - **Extension**: Getter for `Chunk.sequence`.
pub fn Chunk::sequence(self : Chunk) -> Int32 {
  @ffi.ffi_to_int32(ffi_cl_get_prop(@ffi.js(self), "sequence"))
}

///|
/// Return the values emitted in this `Chunk`.
///
/// - **Extension**: Getter for `Chunk.values`.
pub fn Chunk::values(self : Chunk) -> Array[@Schema.Unknown] {
  let arr : FixedArray[@Schema.Unknown] = ffi_cl_get_prop(
    @ffi.js(self),
    "values",
  ).cast()
  Array::from_fixed_array(arr)
}

///|
/// Upcast `Chunk` to `Reply`.
///
/// - **Extension**: Subtype conversion from `Chunk` to `Reply`.
pub fn Chunk::as_reply(self : Chunk) -> Reply {
  @ffi.js(self).cast()
}

///|
/// Construct a terminal `WithExit` reply from an `ExitRaw`.
///
/// - **Upstream**: `effect/cluster/Reply.WithExit`
pub fn reply_with_exit(
  id~ : Snowflake,
  request_id~ : Snowflake,
  exit~ : @Effect.ExitRaw,
) -> WithExit {
  let cls = ffi_cl_data_tagged_class("WithExit")
  let args = ffi_cl_new_obj()
  ffi_cl_set_prop(args, "id", @ffi.js(id))
  ffi_cl_set_prop(args, "requestId", @ffi.js(request_id))
  ffi_cl_set_prop(args, "exit", @ffi.js(exit))
  ffi_cl_with_type_id(ffi_cl_new1(cls, args), "~effect/cluster/Reply").cast()
}

///|
/// Construct a successful `ExitRaw` value for `reply_with_exit` or `Replier::complete`.
///
/// - **Extension**: Construct a JS `Exit.succeed` `ExitRaw` handle.
pub fn[A] cluster_exit_succeed(value : A) -> @Effect.ExitRaw {
  ffi_cl_exit_succeed(@ffi.js(value))
}

///|
/// Construct a failed `ExitRaw` value from a `CauseRaw`.
///
/// - **Extension**: Construct a JS `Exit.failCause` `ExitRaw` handle.
pub fn cluster_exit_fail_cause(cause : @Effect.CauseRaw) -> @Effect.ExitRaw {
  ffi_cl_exit_fail_cause(cause)
}

///|
/// Return the reply `Snowflake` id of a `WithExit`.
///
/// - **Extension**: Getter for `WithExit.id`.
pub fn WithExit::id(self : WithExit) -> Snowflake {
  ffi_cl_get_prop(@ffi.js(self), "id").cast()
}

///|
/// Return the `requestId` associated with this `WithExit`.
///
/// - **Extension**: Getter for `WithExit.requestId`.
pub fn WithExit::request_id(self : WithExit) -> Snowflake {
  ffi_cl_get_prop(@ffi.js(self), "requestId").cast()
}

///|
/// Return the `ExitRaw` carried by this `WithExit`.
///
/// - **Extension**: Getter for `WithExit.exit`.
pub fn WithExit::exit(self : WithExit) -> @Effect.ExitRaw {
  ffi_cl_get_prop(@ffi.js(self), "exit").cast()
}

///|
/// Upcast `WithExit` to `Reply`.
///
/// - **Extension**: Subtype conversion from `WithExit` to `Reply`.
pub fn WithExit::as_reply(self : WithExit) -> Reply {
  @ffi.js(self).cast()
}

// -----------------------------------------------------------------------------
// RunnerHealth, RunnerStorage, Runners
// -----------------------------------------------------------------------------

///|
/// Construct a `RunnerHealth` service that checks runner liveness via `Runners.ping`.
///
/// - **Upstream**: `effect/cluster/RunnerHealth.makePing`
pub fn[E, R : HasRunners + @Effect.HasScope] runner_health_make_ping() -> @Effect.Effect[
  RunnerHealth,
  E,
  R,
] {
  let _cap_runners : (R) -> @Effect.Provided[Runners] = HasRunners::runners_cap
  let _cap_scope : (R) -> @Effect.Provided[@Effect.Scope] = @Effect.HasScope::scope_cap
  ignore(_cap_runners)
  ignore(_cap_scope)
  @Effect.unsafe_from_js(
    @ffi.ffi_flat_map(
      @ffi.ffi_promise(fn() { ffi_cl_import_runner_health_make_ping() }),
      fn(eff) { eff },
    ),
  )
}

///|
/// Retrieve all registered runners and their current health status.
///
/// - **Upstream**: `effect/cluster/RunnerStorage.RunnerStorage.getRunners`
pub fn[R] RunnerStorage::get_runners(
  self : RunnerStorage,
) -> @Effect.Effect[Array[(Runner, Bool)], Error, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(ffi_cl_runner_storage_get_runners(self), fn(arr) {
      let raw : FixedArray[@ffi.Js] = arr.cast()
      let out : Array[(Runner, Bool)] = []
      for i = 0; i < raw.length(); i = i + 1 {
        let r : Runner = ffi_cl_pair_first(raw[i]).cast()
        let h = @ffi.ffi_to_bool(ffi_cl_pair_second(raw[i]))
        out.push((r, h))
      }
      @ffi.js(out)
    }),
  ).decode_error_or_upstream_raw(cl_decode_error_or_upstream)
}

///|
/// Construct an in-memory `RunnerStorage` implementation.
///
/// - **Upstream**: `effect/cluster/RunnerStorage.makeMemory`
pub fn[E, R] runner_storage_make_memory() -> @Effect.Effect[RunnerStorage, E, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_flat_map(
      @ffi.ffi_promise(fn() { ffi_cl_import_runner_storage_make_memory() }),
      fn(eff) { eff },
    ),
  )
}

///|
fn cl_cluster_error_schema_js(
  tag : String,
  id_field : String,
  id_schema : @ffi.Js,
) -> @ffi.Js {
  let fs = ffi_cl_new_obj()
  ffi_cl_set_prop(fs, "_tag", ffi_cl_schema_tag(tag))
  ffi_cl_set_prop(fs, id_field, id_schema)
  ffi_cl_call1(ffi_cl_schema_error("~effect/cluster/ClusterError/" + tag), fs)
}

///|
/// RPC group used for inter-runner cluster communication (`Ping`, `Notify`, `Effect`, `Stream`, `Envelope`).
///
/// - **Upstream**: `effect/cluster/Runners.Rpcs`
pub fn runners_rpcs() -> @Rpc.RpcGroup {
  let e_not_assigned = cl_cluster_error_schema_js(
    "EntityNotAssignedToRunner",
    "address",
    cl_entity_address_schema_js(),
  )
  let e_mailbox_full = cl_cluster_error_schema_js(
    "MailboxFull",
    "address",
    cl_entity_address_schema_js(),
  )
  let e_already = {
    let fs = ffi_cl_new_obj()
    ffi_cl_set_prop(fs, "_tag", ffi_cl_schema_tag("AlreadyProcessingMessage"))
    ffi_cl_set_prop(fs, "envelopeId", @ffi.js(snowflake_from_string()))
    ffi_cl_set_prop(fs, "address", cl_entity_address_schema_js())
    ffi_cl_call1(
      ffi_cl_schema_error(
        "~effect/cluster/ClusterError/AlreadyProcessingMessage",
      ),
      fs,
    )
  }
  let err_members : FixedArray[@ffi.Js] = [
    e_not_assigned, e_mailbox_full, e_already,
  ]
  let rpc_errors = ffi_cl_schema_union(err_members)
  let reply_encoded = @ffi.js(envelope_opaque_hole())

  let rpc_ping = ffi_cl_rpc_make("Ping", ffi_cl_make_ping_opts())

  let notify_payload = ffi_cl_new_obj()
  ffi_cl_set_prop(notify_payload, "envelope", @ffi.js(envelope_partial()))
  ffi_cl_set_prop(notify_payload, "persisted", @ffi.js(@Schema.bool()))
  let rpc_notify = ffi_cl_rpc_make(
    "Notify",
    ffi_cl_rpc_opts(notify_payload, @ffi.js(@Schema.void_()), rpc_errors, false),
  )

  let req_payload = ffi_cl_new_obj()
  ffi_cl_set_prop(req_payload, "request", cl_partial_request_schema_js())
  ffi_cl_set_prop(req_payload, "persisted", @ffi.js(@Schema.bool()))
  let rpc_effect = ffi_cl_rpc_make(
    "Effect",
    ffi_cl_rpc_opts(req_payload, reply_encoded, rpc_errors, false),
  )
  let rpc_stream = ffi_cl_rpc_make(
    "Stream",
    ffi_cl_rpc_opts(req_payload, reply_encoded, rpc_errors, true),
  )

  let env_members : FixedArray[@ffi.Js] = [
    cl_ack_chunk_cls(),
    cl_interrupt_cls(),
  ]
  let env_payload = ffi_cl_new_obj()
  ffi_cl_set_prop(env_payload, "envelope", ffi_cl_schema_union(env_members))
  ffi_cl_set_prop(env_payload, "persisted", @ffi.js(@Schema.bool()))
  let rpc_envelope = ffi_cl_rpc_make(
    "Envelope",
    ffi_cl_rpc_opts(env_payload, @ffi.ffi_undefined(), rpc_errors, false),
  )
  ffi_cl_rpc_group_make(
    rpc_ping, rpc_notify, rpc_effect, rpc_stream, rpc_envelope,
  )
}

///|
fn ffi_cl_make_ping_opts() -> @ffi.Js {
  ffi_cl_rpc_make_ping()
}

///|
/// Construct a no-op `Runners` service.
///
/// - **Upstream**: `effect/cluster/Runners.makeNoop`
pub fn[E, R : HasMessageStorage + HasGenerator + HasShardingConfig] runners_make_noop() -> @Effect.Effect[
  Runners,
  E,
  R,
] {
  let _cap_ms : (R) -> @Effect.Provided[MessageStorage] = HasMessageStorage::message_storage_cap
  let _cap_gen : (R) -> @Effect.Provided[Generator] = HasGenerator::generator_cap
  let _cap_cfg : (R) -> @Effect.Provided[ShardingConfig] = HasShardingConfig::sharding_config_cap
  ignore(_cap_ms)
  ignore(_cap_gen)
  ignore(_cap_cfg)
  @Effect.unsafe_from_js(
    @ffi.ffi_flat_map(
      @ffi.ffi_promise(fn() { ffi_cl_import_runners_make_noop() }),
      fn(eff) { eff },
    ),
  )
}

///|
/// Construct an RPC-backed `Runners` service.
///
/// - **Upstream**: `effect/cluster/Runners.makeRpc`
pub fn[
  E,
  R : @Effect.HasScope + HasRpcClientProtocol + HasMessageStorage + HasGenerator + HasShardingConfig,
] runners_make_rpc() -> @Effect.Effect[Runners, E, R] {
  let _cap_scope : (R) -> @Effect.Provided[@Effect.Scope] = @Effect.HasScope::scope_cap
  let _cap_proto : (R) -> @Effect.Provided[RpcClientProtocol] = HasRpcClientProtocol::rpc_client_protocol_cap
  let _cap_ms : (R) -> @Effect.Provided[MessageStorage] = HasMessageStorage::message_storage_cap
  let _cap_gen : (R) -> @Effect.Provided[Generator] = HasGenerator::generator_cap
  let _cap_cfg : (R) -> @Effect.Provided[ShardingConfig] = HasShardingConfig::sharding_config_cap
  ignore(_cap_scope)
  ignore(_cap_proto)
  ignore(_cap_ms)
  ignore(_cap_gen)
  ignore(_cap_cfg)
  @Effect.unsafe_from_js(
    @ffi.ffi_flat_map(
      @ffi.ffi_promise(fn() { ffi_cl_import_runners_make_rpc() }),
      fn(eff) { eff },
    ),
  )
}

///|
/// Construct an `RpcClient` targeting `Runners.Rpcs`.
///
/// - **Upstream**: `effect/cluster/Runners.makeRpcClient`
pub fn[E, R : @Rpc.HasProtocol + @Effect.HasScope] runners_make_rpc_client() -> @Effect.Effect[
  @Rpc.RpcClient,
  E,
  R,
] {
  let _cap_proto : (R) -> @Effect.Provided[@Rpc.Protocol] = @Rpc.HasProtocol::protocol_cap
  let _cap_scope : (R) -> @Effect.Provided[@Effect.Scope] = @Effect.HasScope::scope_cap
  ignore(_cap_proto)
  ignore(_cap_scope)
  @Effect.unsafe_from_js(
    @ffi.ffi_flat_map(
      @ffi.ffi_promise(fn() { ffi_cl_import_runners_make_rpc_client() }),
      fn(eff) { eff },
    ),
  )
}

// -----------------------------------------------------------------------------
// Sharding methods
// -----------------------------------------------------------------------------

///|
/// Entity/singleton registration event emitted by `Sharding.getRegistrationEvents`.
///
/// - **Upstream**: `effect/cluster/ShardingRegistrationEvent.ShardingRegistrationEvent`
#external
pub type ShardingRegistrationEvent

///|
/// Return a `Stream` of entity and singleton registration events emitted by this runner.
///
/// - **Upstream**: `effect/cluster/Sharding.Sharding.getRegistrationEvents`
pub fn[E, R] Sharding::get_registration_events(
  self : Sharding,
) -> @Stream.Stream[ShardingRegistrationEvent, E, R] {
  ffi_cl_sharding_get_registration_events(self).cast()
}

///|
/// Create a client factory `(entityId) -> EntityClient` for `entity` on this `Sharding` instance.
///
/// - **Upstream**: `effect/cluster/Sharding.Sharding.makeClient`
pub fn[E, R] Sharding::make_client(
  self : Sharding,
  entity : Entity,
) -> @Effect.Effect[(String) -> EntityClient, E, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(ffi_cl_sharding_make_client(self, entity), fn(make_fn) {
      @ffi.js(fn(entity_id : String) -> EntityClient {
        ffi_cl_call1(make_fn, @ffi.js(entity_id)).cast()
      })
    }),
  )
}

///|
/// Register an entity implementation with `Sharding`.
///
/// - **Upstream**: `effect/cluster/Sharding.Sharding.registerEntity`
pub fn[E, R : @Effect.HasScope] Sharding::register_entity(
  self : Sharding,
  entity : Entity,
  handlers : @Effect.Effect[EntityHandlers, E, @Effect.NoEnv],
  max_idle_time? : @Effect.Duration,
  concurrency? : Int32,
  mailbox_capacity? : Int32,
  mailbox_metrics? : Bool,
  disable_fatal_defects? : Bool,
  defect_retry_policy? : @Schedule.Schedule[
    @Schema.Unknown,
    @Schema.Unknown,
    @Effect.NoError,
    @Effect.NoEnv,
  ],
  span_attributes? : Map[String, String],
) -> @Effect.Effect[Unit, E, R] {
  let _cap_scope : (R) -> @Effect.Provided[@Effect.Scope] = @Effect.HasScope::scope_cap
  ignore(_cap_scope)
  let opts = ffi_cl_entity_queue_opts(
    cl_opt_dur(max_idle_time),
    match concurrency {
      Some(c) => @ffi.js(c)
      None => @ffi.ffi_undefined()
    },
    match mailbox_capacity {
      Some(m) => @ffi.js(m)
      None => @ffi.ffi_undefined()
    },
    cl_opt_bool(mailbox_metrics),
    cl_opt_bool(disable_fatal_defects),
    match defect_retry_policy {
      Some(p) => @ffi.js(p)
      None => @ffi.ffi_undefined()
    },
    match span_attributes {
      Some(m) => {
        let o = ffi_cl_new_obj()
        m.each(fn(k, v) { ffi_cl_set_prop(o, k, @ffi.js(v)) })
        o
      }
      None => @ffi.ffi_undefined()
    },
  )
  @Effect.unsafe_from_js(
    ffi_cl_sharding_register_entity(self, entity, @ffi.js(handlers), opts),
  )
}

///|
/// Register a singleton task on `Sharding`.
///
/// - **Upstream**: `effect/cluster/Sharding.Sharding.registerSingleton`
pub fn[E, R : @Effect.HasScope] Sharding::register_singleton(
  self : Sharding,
  name : String,
  run : @Effect.Effect[Unit, E, R],
  shard_group? : String,
) -> @Effect.Effect[Unit, E, R] {
  let _cap_scope : (R) -> @Effect.Provided[@Effect.Scope] = @Effect.HasScope::scope_cap
  ignore(_cap_scope)
  @Effect.unsafe_from_js(
    ffi_cl_sharding_register_singleton(
      self,
      name,
      @ffi.js(run),
      cl_opt_str(shard_group),
    ),
  )
}

///|
/// Deliver an incoming message directly to a resident entity on this runner.
///
/// - **Upstream**: `effect/cluster/Sharding.Sharding.send`
pub fn[R] Sharding::send(
  self : Sharding,
  message : Incoming,
) -> @Effect.Effect[Unit, Error, R] {
  @Effect.unsafe_from_js(ffi_cl_sharding_send(self, message)).decode_error_or_upstream_raw(
    cl_decode_error_or_upstream,
  )
}

///|
/// Send an outgoing message through cluster routing (or discard replies when `discard` is true).
///
/// - **Upstream**: `effect/cluster/Sharding.Sharding.sendOutgoing`
pub fn[R] Sharding::send_outgoing(
  self : Sharding,
  message : Outgoing,
  discard~ : Bool,
) -> @Effect.Effect[Unit, Error, R] {
  @Effect.unsafe_from_js(ffi_cl_sharding_send_outgoing(self, message, discard)).decode_error_or_upstream_raw(
    cl_decode_error_or_upstream,
  )
}

///|
/// Notify a local entity about an incoming persisted message.
///
/// - **Upstream**: `effect/cluster/Sharding.Sharding.notify`
pub fn[R] Sharding::notify(
  self : Sharding,
  message : Incoming,
  wait_until_read? : Bool,
) -> @Effect.Effect[Unit, Error, R] {
  @Effect.unsafe_from_js(
    ffi_cl_sharding_notify(self, message, cl_opt_bool(wait_until_read)),
  ).decode_error_or_upstream_raw(cl_decode_error_or_upstream)
}

///|
/// Reset processing state for a persisted request id so it may be re-evaluated.
///
/// - **Upstream**: `effect/cluster/Sharding.Sharding.reset`
pub fn[E, R] Sharding::reset(
  self : Sharding,
  request_id : Snowflake,
  expected_reply_id? : Snowflake,
) -> @Effect.Effect[Bool, E, R] {
  let exp = match expected_reply_id {
    Some(id) => @ffi.js(id)
    None => @ffi.ffi_undefined()
  }
  @Effect.unsafe_from_js(ffi_cl_sharding_reset(self, request_id, exp))
}

// -----------------------------------------------------------------------------
// ShardingConfig
// -----------------------------------------------------------------------------

///|
/// Default `ShardingConfig` service configuration.
///
/// - **Upstream**: `effect/cluster/ShardingConfig.defaults`
pub fn sharding_config_defaults() -> ShardingConfig {
  let o = ffi_cl_new_obj()
  let def_addr = ffi_runner_address_make("localhost", 34431)
  ffi_cl_set_prop(o, "runnerAddress", ffi_cl_option_some(@ffi.js(def_addr)))
  ffi_cl_set_prop(o, "runnerListenAddress", ffi_cl_option_none())
  ffi_cl_set_prop(o, "runnerShardWeight", @ffi.js(1.0))
  ffi_cl_set_prop(o, "shardsPerGroup", @ffi.js(300.0))
  let def_groups : FixedArray[String] = ["default"]
  ffi_cl_set_prop(o, "availableShardGroups", @ffi.js(def_groups))
  ffi_cl_set_prop(o, "assignedShardGroups", @ffi.js(def_groups))
  ffi_cl_set_prop(o, "preemptiveShutdown", @ffi.js(true))
  ffi_cl_set_prop(
    o,
    "shardLockRefreshInterval",
    @ffi.js(@Effect.Duration::seconds(10)),
  )
  ffi_cl_set_prop(
    o,
    "shardLockExpiration",
    @ffi.js(@Effect.Duration::seconds(35)),
  )
  ffi_cl_set_prop(o, "shardLockDisableAdvisory", @ffi.js(false))
  ffi_cl_set_prop(o, "entityMailboxCapacity", @ffi.js(4096.0))
  ffi_cl_set_prop(o, "entityMailboxMetrics", @ffi.js(false))
  ffi_cl_set_prop(o, "maxResidentEntities", @ffi.js(10000.0))
  ffi_cl_set_prop(o, "unprocessedMessageBatchSize", @ffi.js(1024.0))
  ffi_cl_set_prop(o, "entityMaxIdleTime", @ffi.js(@Effect.Duration::minutes(1)))
  ffi_cl_set_prop(
    o,
    "entityRegistrationTimeout",
    @ffi.js(@Effect.Duration::minutes(1)),
  )
  ffi_cl_set_prop(
    o,
    "entityTerminationTimeout",
    @ffi.js(@Effect.Duration::seconds(15)),
  )
  ffi_cl_set_prop(
    o,
    "entityMessagePollInterval",
    @ffi.js(@Effect.Duration::seconds(10)),
  )
  ffi_cl_set_prop(
    o,
    "entityReplyPollInterval",
    @ffi.js(@Effect.Duration::millis(200)),
  )
  ffi_cl_set_prop(
    o,
    "sendRetryInterval",
    @ffi.js(@Effect.Duration::millis(100)),
  )
  ffi_cl_set_prop(
    o,
    "refreshAssignmentsInterval",
    @ffi.js(@Effect.Duration::seconds(3)),
  )
  ffi_cl_set_prop(o, "runnerJoinDebounce", @ffi.js(@Effect.Duration::zero()))
  ffi_cl_set_prop(
    o,
    "runnerHealthCheckInterval",
    @ffi.js(@Effect.Duration::minutes(1)),
  )
  ffi_cl_set_prop(o, "simulateRemoteSerialization", @ffi.js(true))
  o.cast()
}

///|
/// Convert a `ShardingConfig` service value to `ShardingConfigConfig` for `sharding_config_shard_group_config`.
///
/// - **Extension**: Upcast from `ShardingConfig` to `ShardingConfigConfig`.
pub fn ShardingConfig::as_config(self : ShardingConfig) -> ShardingConfigConfig {
  @ffi.js(self).cast()
}

///|
fn cl_cfg_default(cfg : @ffi.Js, d : @ffi.Js) -> @ffi.Js {
  ffi_cl_pipe(cfg, ffi_cl_config_with_default(d))
}

///|
/// Effect `Config` parser for `ShardingConfig`.
///
/// - **Upstream**: `effect/cluster/ShardingConfig.config`
pub fn sharding_config_config() -> @Config.Config[ShardingConfig] {
  let defs = @ffi.js(sharding_config_defaults())
  let addr_fields = ffi_cl_new_obj()
  ffi_cl_set_prop(
    addr_fields,
    "host",
    cl_cfg_default(ffi_cl_config_string("host"), @ffi.js("localhost")),
  )
  ffi_cl_set_prop(
    addr_fields,
    "port",
    cl_cfg_default(ffi_cl_config_int("port"), @ffi.js(34431.0)),
  )
  let map_runner_addr = ffi_cl_config_map(fn(o) {
    let h : String = ffi_cl_get_prop(o, "host").cast()
    let p = @ffi.ffi_to_int32(ffi_cl_get_prop(o, "port"))
    @ffi.js(ffi_runner_address_make(h, p))
  })
  let runner_addr_cfg = ffi_cl_config_option(
    ffi_cl_pipe(ffi_cl_config_all(addr_fields), map_runner_addr),
  )

  let listen_fields = ffi_cl_new_obj()
  ffi_cl_set_prop(listen_fields, "host", ffi_cl_config_string("listenHost"))
  ffi_cl_set_prop(
    listen_fields,
    "port",
    cl_cfg_default(ffi_cl_config_int("listenPort"), @ffi.js(34431.0)),
  )
  let runner_listen_cfg = ffi_cl_config_option(
    ffi_cl_pipe(ffi_cl_config_all(listen_fields), map_runner_addr),
  )

  let def_groups : FixedArray[String] = ["default"]
  let pos_int_schema = ffi_cl_schema_check(
    @ffi.js(@Schema.int()),
    ffi_cl_schema_is_greater_than(0.0),
  )

  let all_fields = ffi_cl_new_obj()
  ffi_cl_set_prop(all_fields, "runnerAddress", runner_addr_cfg)
  ffi_cl_set_prop(all_fields, "runnerListenAddress", runner_listen_cfg)
  ffi_cl_set_prop(
    all_fields,
    "runnerShardWeight",
    cl_cfg_default(
      ffi_cl_config_int("runnerShardWeight"),
      ffi_cl_get_prop(defs, "runnerShardWeight"),
    ),
  )
  ffi_cl_set_prop(
    all_fields,
    "availableShardGroups",
    cl_cfg_default(
      ffi_cl_config_array(@ffi.js(@Schema.string()), "availableShardGroups"),
      @ffi.js(def_groups),
    ),
  )
  ffi_cl_set_prop(
    all_fields,
    "assignedShardGroups",
    cl_cfg_default(
      ffi_cl_config_array(@ffi.js(@Schema.string()), "shardGroups"),
      @ffi.js(def_groups),
    ),
  )
  ffi_cl_set_prop(
    all_fields,
    "shardsPerGroup",
    cl_cfg_default(
      ffi_cl_config_int("shardsPerGroup"),
      ffi_cl_get_prop(defs, "shardsPerGroup"),
    ),
  )
  ffi_cl_set_prop(
    all_fields,
    "shardLockRefreshInterval",
    cl_cfg_default(
      ffi_cl_config_duration("shardLockRefreshInterval"),
      ffi_cl_get_prop(defs, "shardLockRefreshInterval"),
    ),
  )
  ffi_cl_set_prop(
    all_fields,
    "shardLockExpiration",
    cl_cfg_default(
      ffi_cl_config_duration("shardLockExpiration"),
      ffi_cl_get_prop(defs, "shardLockExpiration"),
    ),
  )
  ffi_cl_set_prop(
    all_fields,
    "shardLockDisableAdvisory",
    cl_cfg_default(
      ffi_cl_config_boolean("shardLockDisableAdvisory"),
      ffi_cl_get_prop(defs, "shardLockDisableAdvisory"),
    ),
  )
  ffi_cl_set_prop(
    all_fields,
    "preemptiveShutdown",
    cl_cfg_default(
      ffi_cl_config_boolean("preemptiveShutdown"),
      ffi_cl_get_prop(defs, "preemptiveShutdown"),
    ),
  )
  ffi_cl_set_prop(
    all_fields,
    "entityMailboxCapacity",
    cl_cfg_default(
      ffi_cl_config_int("entityMailboxCapacity"),
      ffi_cl_get_prop(defs, "entityMailboxCapacity"),
    ),
  )
  ffi_cl_set_prop(
    all_fields,
    "entityMailboxMetrics",
    cl_cfg_default(
      ffi_cl_config_boolean("entityMailboxMetrics"),
      ffi_cl_get_prop(defs, "entityMailboxMetrics"),
    ),
  )
  ffi_cl_set_prop(
    all_fields,
    "maxResidentEntities",
    cl_cfg_default(
      ffi_cl_config_schema(pos_int_schema, "maxResidentEntities"),
      ffi_cl_get_prop(defs, "maxResidentEntities"),
    ),
  )
  ffi_cl_set_prop(
    all_fields,
    "unprocessedMessageBatchSize",
    cl_cfg_default(
      ffi_cl_config_schema(pos_int_schema, "unprocessedMessageBatchSize"),
      ffi_cl_get_prop(defs, "unprocessedMessageBatchSize"),
    ),
  )
  ffi_cl_set_prop(
    all_fields,
    "entityMaxIdleTime",
    cl_cfg_default(
      ffi_cl_config_duration("entityMaxIdleTime"),
      ffi_cl_get_prop(defs, "entityMaxIdleTime"),
    ),
  )
  ffi_cl_set_prop(
    all_fields,
    "entityRegistrationTimeout",
    cl_cfg_default(
      ffi_cl_config_duration("entityRegistrationTimeout"),
      ffi_cl_get_prop(defs, "entityRegistrationTimeout"),
    ),
  )
  ffi_cl_set_prop(
    all_fields,
    "entityTerminationTimeout",
    cl_cfg_default(
      ffi_cl_config_duration("entityTerminationTimeout"),
      ffi_cl_get_prop(defs, "entityTerminationTimeout"),
    ),
  )
  ffi_cl_set_prop(
    all_fields,
    "entityMessagePollInterval",
    cl_cfg_default(
      ffi_cl_config_duration("entityMessagePollInterval"),
      ffi_cl_get_prop(defs, "entityMessagePollInterval"),
    ),
  )
  ffi_cl_set_prop(
    all_fields,
    "entityReplyPollInterval",
    cl_cfg_default(
      ffi_cl_config_duration("entityReplyPollInterval"),
      ffi_cl_get_prop(defs, "entityReplyPollInterval"),
    ),
  )
  ffi_cl_set_prop(
    all_fields,
    "sendRetryInterval",
    cl_cfg_default(
      ffi_cl_config_duration("sendRetryInterval"),
      ffi_cl_get_prop(defs, "sendRetryInterval"),
    ),
  )
  ffi_cl_set_prop(
    all_fields,
    "refreshAssignmentsInterval",
    cl_cfg_default(
      ffi_cl_config_duration("refreshAssignmentsInterval"),
      ffi_cl_get_prop(defs, "refreshAssignmentsInterval"),
    ),
  )
  ffi_cl_set_prop(
    all_fields,
    "runnerJoinDebounce",
    cl_cfg_default(
      ffi_cl_config_duration("runnerJoinDebounce"),
      ffi_cl_get_prop(defs, "runnerJoinDebounce"),
    ),
  )
  ffi_cl_set_prop(
    all_fields,
    "runnerHealthCheckInterval",
    cl_cfg_default(
      ffi_cl_config_duration("runnerHealthCheckInterval"),
      ffi_cl_get_prop(defs, "runnerHealthCheckInterval"),
    ),
  )
  ffi_cl_set_prop(
    all_fields,
    "simulateRemoteSerialization",
    cl_cfg_default(
      ffi_cl_config_boolean("simulateRemoteSerialization"),
      ffi_cl_get_prop(defs, "simulateRemoteSerialization"),
    ),
  )
  ffi_cl_config_all(all_fields).cast()
}

///|
/// Effect loading `ShardingConfig` from constant-case environment variables.
///
/// - **Upstream**: `effect/cluster/ShardingConfig.configFromEnv`
pub fn[R] sharding_config_config_from_env() -> @Effect.Effect[
  ShardingConfig,
  @Config.ConfigError,
  R,
] {
  @Effect.unsafe_from_js(
    @ffi.ffi_flat_map(
      @ffi.ffi_promise(fn() { ffi_cl_import_sharding_config_from_env() }),
      fn(eff) { eff },
    ),
  ).decode_error_raw(@Config.ConfigError::from_raw)
}

///|
/// Runner address advertised to other runners (`None` for client-only mode).
///
/// - **Upstream**: `effect/cluster/ShardingConfig.ShardingConfig.runnerAddress`
pub fn ShardingConfig::runner_address(self : ShardingConfig) -> RunnerAddress? {
  let opt = ffi_cl_get_prop(@ffi.js(self), "runnerAddress")
  if @ffi.ffi_option_is_some(opt) {
    Some(@ffi.ffi_option_value(opt).cast())
  } else {
    None
  }
}

///|
/// Optional listen address override for the runner HTTP/socket server.
///
/// - **Upstream**: `effect/cluster/ShardingConfig.ShardingConfig.runnerListenAddress`
pub fn ShardingConfig::runner_listen_address(
  self : ShardingConfig,
) -> RunnerAddress? {
  let opt = ffi_cl_get_prop(@ffi.js(self), "runnerListenAddress")
  if @ffi.ffi_option_is_some(opt) {
    Some(@ffi.ffi_option_value(opt).cast())
  } else {
    None
  }
}

///|
/// Weight controlling proportional shard assignment to this runner.
///
/// - **Upstream**: `effect/cluster/ShardingConfig.ShardingConfig.runnerShardWeight`
pub fn ShardingConfig::runner_shard_weight(self : ShardingConfig) -> Double {
  ffi_cl_get_prop(@ffi.js(self), "runnerShardWeight").cast()
}

///|
/// All shard groups available across runners.
///
/// - **Upstream**: `effect/cluster/ShardingConfig.ShardingConfig.availableShardGroups`
pub fn ShardingConfig::available_shard_groups(
  self : ShardingConfig,
) -> Array[String] {
  let arr : FixedArray[String] = ffi_cl_get_prop(
    @ffi.js(self),
    "availableShardGroups",
  ).cast()
  Array::from_fixed_array(arr)
}

///|
/// Shard groups assigned to this runner.
///
/// - **Upstream**: `effect/cluster/ShardingConfig.ShardingConfig.assignedShardGroups`
pub fn ShardingConfig::assigned_shard_groups(
  self : ShardingConfig,
) -> Array[String] {
  let arr : FixedArray[String] = ffi_cl_get_prop(
    @ffi.js(self),
    "assignedShardGroups",
  ).cast()
  Array::from_fixed_array(arr)
}

///|
/// Number of shards per shard group.
///
/// - **Upstream**: `effect/cluster/ShardingConfig.ShardingConfig.shardsPerGroup`
pub fn ShardingConfig::shards_per_group(self : ShardingConfig) -> Int32 {
  @ffi.ffi_to_int32(ffi_cl_get_prop(@ffi.js(self), "shardsPerGroup"))
}

///|
/// Interval at which shard locks are refreshed.
///
/// - **Upstream**: `effect/cluster/ShardingConfig.ShardingConfig.shardLockRefreshInterval`
pub fn ShardingConfig::shard_lock_refresh_interval(
  self : ShardingConfig,
) -> @Effect.Duration {
  ffi_cl_duration_from_input_unsafe(
    ffi_cl_get_prop(@ffi.js(self), "shardLockRefreshInterval"),
  )
}

///|
/// Duration before an unrefreshed shard lock expires.
///
/// - **Upstream**: `effect/cluster/ShardingConfig.ShardingConfig.shardLockExpiration`
pub fn ShardingConfig::shard_lock_expiration(
  self : ShardingConfig,
) -> @Effect.Duration {
  ffi_cl_duration_from_input_unsafe(
    ffi_cl_get_prop(@ffi.js(self), "shardLockExpiration"),
  )
}

///|
/// Whether advisory locks are disabled during shard locking.
///
/// - **Upstream**: `effect/cluster/ShardingConfig.ShardingConfig.shardLockDisableAdvisory`
pub fn ShardingConfig::shard_lock_disable_advisory(
  self : ShardingConfig,
) -> Bool {
  @ffi.ffi_to_bool(ffi_cl_get_prop(@ffi.js(self), "shardLockDisableAdvisory"))
}

///|
/// Whether preemptive shutdown is enabled when an entity begins shutting down.
///
/// - **Upstream**: `effect/cluster/ShardingConfig.ShardingConfig.preemptiveShutdown`
pub fn ShardingConfig::preemptive_shutdown(self : ShardingConfig) -> Bool {
  @ffi.ffi_to_bool(ffi_cl_get_prop(@ffi.js(self), "preemptiveShutdown"))
}

///|
/// Default entity mailbox capacity (`None` represents `"unbounded"`).
///
/// - **Upstream**: `effect/cluster/ShardingConfig.ShardingConfig.entityMailboxCapacity`
pub fn ShardingConfig::entity_mailbox_capacity(self : ShardingConfig) -> Int32? {
  let v = ffi_cl_get_prop(@ffi.js(self), "entityMailboxCapacity")
  if ffi_cl_is_unbounded(v) {
    None
  } else {
    Some(@ffi.ffi_to_int32(v))
  }
}

///|
/// Whether per-entity mailbox size metrics are reported.
///
/// - **Upstream**: `effect/cluster/ShardingConfig.ShardingConfig.entityMailboxMetrics`
pub fn ShardingConfig::entity_mailbox_metrics(self : ShardingConfig) -> Bool {
  @ffi.ffi_to_bool(ffi_cl_get_prop(@ffi.js(self), "entityMailboxMetrics"))
}

///|
/// Maximum resident entities on a runner (`None` represents `"unbounded"`).
///
/// - **Upstream**: `effect/cluster/ShardingConfig.ShardingConfig.maxResidentEntities`
pub fn ShardingConfig::max_resident_entities(self : ShardingConfig) -> Int32? {
  let v = ffi_cl_get_prop(@ffi.js(self), "maxResidentEntities")
  if ffi_cl_is_unbounded(v) {
    None
  } else {
    Some(@ffi.ffi_to_int32(v))
  }
}

///|
/// Maximum unprocessed messages read per storage poll.
///
/// - **Upstream**: `effect/cluster/ShardingConfig.ShardingConfig.unprocessedMessageBatchSize`
pub fn ShardingConfig::unprocessed_message_batch_size(
  self : ShardingConfig,
) -> Int32 {
  @ffi.ffi_to_int32(
    ffi_cl_get_prop(@ffi.js(self), "unprocessedMessageBatchSize"),
  )
}

///|
/// Maximum inactivity duration before an entity is evicted/interrupted.
///
/// - **Upstream**: `effect/cluster/ShardingConfig.ShardingConfig.entityMaxIdleTime`
pub fn ShardingConfig::entity_max_idle_time(
  self : ShardingConfig,
) -> @Effect.Duration {
  ffi_cl_duration_from_input_unsafe(
    ffi_cl_get_prop(@ffi.js(self), "entityMaxIdleTime"),
  )
}

///|
/// Timeout waiting for an entity type to register before failing messages.
///
/// - **Upstream**: `effect/cluster/ShardingConfig.ShardingConfig.entityRegistrationTimeout`
pub fn ShardingConfig::entity_registration_timeout(
  self : ShardingConfig,
) -> @Effect.Duration {
  ffi_cl_duration_from_input_unsafe(
    ffi_cl_get_prop(@ffi.js(self), "entityRegistrationTimeout"),
  )
}

///|
/// Maximum duration to wait for an entity to terminate gracefully.
///
/// - **Upstream**: `effect/cluster/ShardingConfig.ShardingConfig.entityTerminationTimeout`
pub fn ShardingConfig::entity_termination_timeout(
  self : ShardingConfig,
) -> @Effect.Duration {
  ffi_cl_duration_from_input_unsafe(
    ffi_cl_get_prop(@ffi.js(self), "entityTerminationTimeout"),
  )
}

///|
/// Interval between polls for unprocessed messages from storage.
///
/// - **Upstream**: `effect/cluster/ShardingConfig.ShardingConfig.entityMessagePollInterval`
pub fn ShardingConfig::entity_message_poll_interval(
  self : ShardingConfig,
) -> @Effect.Duration {
  ffi_cl_duration_from_input_unsafe(
    ffi_cl_get_prop(@ffi.js(self), "entityMessagePollInterval"),
  )
}

///|
/// Interval between polls for client replies from storage.
///
/// - **Upstream**: `effect/cluster/ShardingConfig.ShardingConfig.entityReplyPollInterval`
pub fn ShardingConfig::entity_reply_poll_interval(
  self : ShardingConfig,
) -> @Effect.Duration {
  ffi_cl_duration_from_input_unsafe(
    ffi_cl_get_prop(@ffi.js(self), "entityReplyPollInterval"),
  )
}

///|
/// Retry interval when a send encounters `EntityNotAssignedToRunner`.
///
/// - **Upstream**: `effect/cluster/ShardingConfig.ShardingConfig.sendRetryInterval`
pub fn ShardingConfig::send_retry_interval(
  self : ShardingConfig,
) -> @Effect.Duration {
  ffi_cl_duration_from_input_unsafe(
    ffi_cl_get_prop(@ffi.js(self), "sendRetryInterval"),
  )
}

///|
/// Interval between shard assignment refreshes.
///
/// - **Upstream**: `effect/cluster/ShardingConfig.ShardingConfig.refreshAssignmentsInterval`
pub fn ShardingConfig::refresh_assignments_interval(
  self : ShardingConfig,
) -> @Effect.Duration {
  ffi_cl_duration_from_input_unsafe(
    ffi_cl_get_prop(@ffi.js(self), "refreshAssignmentsInterval"),
  )
}

///|
/// Debounce window for healthy runners before assigning shards to newly joined runners.
///
/// - **Upstream**: `effect/cluster/ShardingConfig.ShardingConfig.runnerJoinDebounce`
pub fn ShardingConfig::runner_join_debounce(
  self : ShardingConfig,
) -> @Effect.Duration {
  ffi_cl_duration_from_input_unsafe(
    ffi_cl_get_prop(@ffi.js(self), "runnerJoinDebounce"),
  )
}

///|
/// Interval between runner health checks.
///
/// - **Upstream**: `effect/cluster/ShardingConfig.ShardingConfig.runnerHealthCheckInterval`
pub fn ShardingConfig::runner_health_check_interval(
  self : ShardingConfig,
) -> @Effect.Duration {
  ffi_cl_duration_from_input_unsafe(
    ffi_cl_get_prop(@ffi.js(self), "runnerHealthCheckInterval"),
  )
}

///|
/// Whether local entity communication simulates remote serialization/deserialization.
///
/// - **Upstream**: `effect/cluster/ShardingConfig.ShardingConfig.simulateRemoteSerialization`
pub fn ShardingConfig::simulate_remote_serialization(
  self : ShardingConfig,
) -> Bool {
  @ffi.ffi_to_bool(
    ffi_cl_get_prop(@ffi.js(self), "simulateRemoteSerialization"),
  )
}

// -----------------------------------------------------------------------------
// SingletonAddress
// -----------------------------------------------------------------------------

///|
/// Address identifying a cluster singleton (`shardId` + `name`).
///
/// - **Extension**: Opaque handle for `effect/cluster/SingletonAddress.SingletonAddress`.
#external
pub type SingletonAddress

///|
/// Construct a `SingletonAddress`.
///
/// - **Upstream**: `effect/cluster/SingletonAddress.SingletonAddress`
pub fn singleton_address(
  shard_id~ : ShardId,
  name~ : String,
) -> SingletonAddress {
  let fs = ffi_cl_new_obj()
  ffi_cl_set_prop(fs, "shardId", cl_shard_id_schema_js())
  ffi_cl_set_prop(fs, "name", @ffi.js(@Schema.string()))
  let base = ffi_cl_call1(
    ffi_cl_schema_class("~effect/cluster/SingletonAddress"),
    fs,
  )
  let cls = ffi_cl_type_id_subclass(base, "~effect/cluster/SingletonAddress")
  let args = ffi_cl_new_obj()
  ffi_cl_set_prop(args, "shardId", @ffi.js(shard_id))
  ffi_cl_set_prop(args, "name", @ffi.js(name))
  ffi_cl_new1(cls, args).cast()
}

///|
/// Return the `ShardId` assigned to this singleton.
///
/// - **Extension**: Getter for `SingletonAddress.shardId`.
pub fn SingletonAddress::shard_id(self : SingletonAddress) -> ShardId {
  ffi_cl_get_prop(@ffi.js(self), "shardId").cast()
}

///|
/// Return the singleton name.
///
/// - **Extension**: Getter for `SingletonAddress.name`.
pub fn SingletonAddress::name(self : SingletonAddress) -> String {
  ffi_cl_get_prop(@ffi.js(self), "name").cast()
}

// -----------------------------------------------------------------------------
// MessageStorageOptionsHandle constructors
// -----------------------------------------------------------------------------

///|
/// Build options for `MessageStorage::request_id_for_primary_key`.
///
/// - **Extension**: Typed options builder for `MessageStorage.requestIdForPrimaryKey`.
pub fn MessageStorageOptionsHandle::for_primary_key(
  address~ : EntityAddress,
  tag~ : String,
  id~ : String,
) -> MessageStorageOptionsHandle {
  let obj = ffi_cl_new_obj()
  ffi_cl_set_prop(obj, "address", @ffi.js(address))
  ffi_cl_set_prop(obj, "tag", @ffi.js(tag))
  ffi_cl_set_prop(obj, "id", @ffi.js(id))
  obj.cast()
}

///|
/// Build options for `MessageStorage::requests_for_address`.
///
/// - **Extension**: Typed options builder for `MessageStorage.requestsForAddress`.
pub fn MessageStorageOptionsHandle::for_address(
  address~ : EntityAddress,
  tag~ : String,
) -> MessageStorageOptionsHandle {
  let obj = ffi_cl_new_obj()
  ffi_cl_set_prop(obj, "address", @ffi.js(address))
  ffi_cl_set_prop(obj, "tag", @ffi.js(tag))
  obj.cast()
}

///|
/// Build options for `MessageStorage::clear_replies`.
///
/// - **Extension**: Typed options builder for `MessageStorage.clearReplies`.
pub fn MessageStorageOptionsHandle::clear_replies(
  expected_reply_id? : Snowflake,
) -> MessageStorageOptionsHandle {
  let obj = ffi_cl_new_obj()
  match expected_reply_id {
    Some(id) => ffi_cl_set_prop(obj, "expectedReplyId", @ffi.js(id))
    None => ()
  }
  obj.cast()
}
