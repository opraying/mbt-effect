// Generated auxiliary types and named string-union enums by scripts/gen-effect.mjs for Cluster. Do not edit.

///|
/// - **Extension**: Generated opaque handle for `Cluster`.
#external
pub type ClusterCronOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `Cluster`.
#external
pub type CodecFor

///|
/// - **Extension**: Generated opaque handle for `Cluster`.
#external
pub type Encoded

///|
/// - **Extension**: Generated opaque handle for `Cluster`.
#external
pub type EntityAddress

///|
/// Read the `shardId` field of `EntityAddress`.
///
/// - **Upstream**: `effect/cluster/EntityAddress.EntityAddress.shardId`
/// - **TS Signature**: `shardId: ShardId`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/cluster/EntityAddress#EntityAddress
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/cluster/EntityAddress.ts
pub fn EntityAddress::shard_id(self : EntityAddress) -> ShardId {
  ffi_get_entity_address_shard_id(self)
}

///|
/// Read the `entityType` field of `EntityAddress`.
///
/// - **Upstream**: `effect/cluster/EntityAddress.EntityAddress.entityType`
/// - **TS Signature**: `entityType: string & Brand<"~effect/cluster/EntityType">`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/cluster/EntityAddress#EntityAddress
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/cluster/EntityAddress.ts
pub fn EntityAddress::entity_type(self : EntityAddress) -> String {
  ffi_get_entity_address_entity_type(self)
}

///|
/// Read the `entityId` field of `EntityAddress`.
///
/// - **Upstream**: `effect/cluster/EntityAddress.EntityAddress.entityId`
/// - **TS Signature**: `entityId: string & Brand<"~effect/cluster/EntityId">`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/cluster/EntityAddress#EntityAddress
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/cluster/EntityAddress.ts
pub fn EntityAddress::entity_id(self : EntityAddress) -> String {
  ffi_get_entity_address_entity_id(self)
}

///|
/// - **Extension**: Generated opaque handle for `Cluster`.
#external
pub type EntityAddressOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `Cluster`.
#external
pub type EntityRegistered

///|
/// Read the `_tag` field of `EntityRegistered`.
///
/// - **Upstream**: `effect/cluster/ShardingRegistrationEvent.EntityRegistered._tag`
/// - **TS Signature**: `_tag: "EntityRegistered"`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/cluster/ShardingRegistrationEvent#EntityRegistered
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/cluster/ShardingRegistrationEvent.ts#L34
pub fn EntityRegistered::tag(self : EntityRegistered) -> String {
  ffi_get_entity_registered_tag(self)
}

///|
/// Read the `entity` field of `EntityRegistered`.
///
/// - **Upstream**: `effect/cluster/ShardingRegistrationEvent.EntityRegistered.entity`
/// - **TS Signature**: `entity: Entity<any, any>`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/cluster/ShardingRegistrationEvent#EntityRegistered
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/cluster/ShardingRegistrationEvent.ts#L35
pub fn EntityRegistered::entity(self : EntityRegistered) -> Entity {
  ffi_get_entity_registered_entity(self)
}

///|
/// - **Extension**: Generated opaque handle for `Cluster`.
#external
pub type EntityResource

///|
/// - **Extension**: Generated opaque handle for `Cluster`.
#external
pub type EntityResourceOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `Cluster`.
#external
pub type Envelope

///|
/// - **Extension**: Generated opaque handle for `Cluster`.
#external
pub type EnvelopeOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `Cluster`.
#external
pub type HttpApiGroup

///|
/// - **Extension**: Generated opaque handle for `Cluster`.
#external
pub type HttpRunnerOptions

///|
/// Construct a `HttpRunnerOptions` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn HttpRunnerOptions::from_json(json : Json) -> HttpRunnerOptions {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Cluster`.
#external
pub type Incoming

///|
/// - **Extension**: Generated opaque handle for `Cluster`.
#external
pub type IncomingLocal

///|
/// - **Extension**: Generated opaque handle for `Cluster`.
#external
pub type IncomingRequest

///|
/// - **Extension**: Generated opaque handle for `Cluster`.
#external
pub type MessageEncoded

///|
/// - **Extension**: Generated opaque handle for `Cluster`.
#external
pub type MessageRetentionOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `Cluster`.
#external
pub type MessageSerializeResult

///|
/// - **Extension**: Generated opaque handle for `Cluster`.
#external
pub type MessageStorageMakeEncodedResult

///|
/// - **Extension**: Generated opaque handle for `Cluster`.
#external
pub type MessageStorageMakeResult

///|
/// - **Extension**: Generated opaque handle for `Cluster`.
#external
pub type MessageStorageOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `Cluster`.
#external
pub type MessageStorageStorage

///|
/// - **Extension**: Generated opaque handle for `Cluster`.
#external
pub type Outgoing

///|
/// - **Extension**: Generated opaque handle for `Cluster`.
#external
pub type OutgoingEnvelope

///|
/// - **Extension**: Generated opaque handle for `Cluster`.
#external
pub type OutgoingRequest

///|
/// - **Extension**: Generated opaque handle for `Cluster`.
#external
pub type PartialRequest

///|
/// Read the `_tag` field of `PartialRequest`.
///
/// - **Extension**: Generated data-record field getter for `effect/cluster/Message.serializeRequest` (`_tag: "Request"`).
pub fn PartialRequest::tag(self : PartialRequest) -> String {
  ffi_get_partial_request_tag(self)
}

///|
/// Read the `requestId` field of `PartialRequest`.
///
/// - **Extension**: Generated data-record field getter for `effect/cluster/Message.serializeRequest` (`requestId: bigint & Brand<"~effect/cluster/Snowflake">`).
pub fn PartialRequest::request_id(self : PartialRequest) -> Int64 {
  ffi_get_partial_request_request_id(self)
}

///|
/// Read the `address` field of `PartialRequest`.
///
/// - **Extension**: Generated data-record field getter for `effect/cluster/Message.serializeRequest` (`address: EntityAddress`).
pub fn PartialRequest::address(self : PartialRequest) -> EntityAddress {
  ffi_get_partial_request_address(self)
}

///|
/// Read the `headers` field of `PartialRequest`.
///
/// - **Extension**: Generated data-record field getter for `effect/cluster/Message.serializeRequest` (`headers: Headers`).
pub fn PartialRequest::headers(self : PartialRequest) -> @Http.Headers {
  ffi_get_partial_request_headers(self).cast()
}

///|
/// Read the `traceId` field of `PartialRequest`.
///
/// - **Extension**: Generated data-record field getter for `effect/cluster/Message.serializeRequest` (`traceId?: string | undefined`).
pub fn PartialRequest::trace_id(self : PartialRequest) -> String? {
  let _jo0 = ffi_get_partial_request_trace_id(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `spanId` field of `PartialRequest`.
///
/// - **Extension**: Generated data-record field getter for `effect/cluster/Message.serializeRequest` (`spanId?: string | undefined`).
pub fn PartialRequest::span_id(self : PartialRequest) -> String? {
  let _jo0 = ffi_get_partial_request_span_id(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `sampled` field of `PartialRequest`.
///
/// - **Extension**: Generated data-record field getter for `effect/cluster/Message.serializeRequest` (`sampled?: boolean | undefined`).
pub fn PartialRequest::sampled(self : PartialRequest) -> Bool? {
  let _jb0 = ffi_get_partial_request_sampled(self)
  if @ffi.ffi_is_nullish(_jb0) {
    None
  } else {
    Some(@ffi.ffi_to_bool(_jb0))
  }
}

///|
/// - **Extension**: Generated opaque handle for `Cluster`.
#external
pub type Parts

///|
/// Read the `timestamp` field of `Parts`.
///
/// - **Extension**: Generated data-record field getter for `effect/cluster/Snowflake.toParts` (`timestamp: number`).
pub fn Parts::timestamp(self : Parts) -> Double {
  ffi_get_parts_timestamp(self)
}

///|
/// Read the `machineId` field of `Parts`.
///
/// - **Extension**: Generated data-record field getter for `effect/cluster/Snowflake.toParts` (`machineId: number & Brand<"~effect/cluster/MachineId">`).
pub fn Parts::machine_id(self : Parts) -> Int32 {
  @ffi.ffi_to_int32(ffi_get_parts_machine_id(self))
}

///|
/// Read the `sequence` field of `Parts`.
///
/// - **Extension**: Generated data-record field getter for `effect/cluster/Snowflake.toParts` (`sequence: number`).
pub fn Parts::sequence(self : Parts) -> Int32 {
  @ffi.ffi_to_int32(ffi_get_parts_sequence(self))
}

///|
/// - **Extension**: Generated opaque handle for `Cluster`.
#external
pub type Pod

///|
/// Construct a `Pod` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn Pod::from_json(json : Json) -> Pod {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Cluster`.
#external
pub type Reply

///|
/// - **Extension**: Generated opaque handle for `Cluster`.
#external
pub type ReplyWithContext

///|
/// - **Extension**: Generated opaque handle for `Cluster`.
#external
pub type Request

///|
/// - **Extension**: Generated opaque handle for `Cluster`.
#external
pub type RpcClientProtocolCodecForOut

///|
/// - **Extension**: Generated opaque handle for `Cluster`.
#external
pub type RpcClientProtocolMakeResult

///|
/// - **Extension**: Generated opaque handle for `Cluster`.
#external
pub type RpcGroup

///|
/// - **Extension**: Generated opaque handle for `Cluster`.
#external
pub type Runner

///|
/// Read the `address` field of `Runner`.
///
/// - **Upstream**: `effect/cluster/Runner.Runner.address`
/// - **TS Signature**: `address: RunnerAddress`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/cluster/Runner#Runner
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/cluster/Runner.ts
pub fn Runner::address(self : Runner) -> RunnerAddress {
  ffi_get_runner_address(self)
}

///|
/// Read the `groups` field of `Runner`.
///
/// - **Upstream**: `effect/cluster/Runner.Runner.groups`
/// - **TS Signature**: `groups: readonly string[]`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/cluster/Runner#Runner
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/cluster/Runner.ts
pub fn Runner::groups(self : Runner) -> Array[String] {
  let _ja0 : FixedArray[String] = ffi_get_runner_groups(self).cast()
  Array::from_fixed_array(_ja0)
}

///|
/// Read the `weight` field of `Runner`.
///
/// - **Upstream**: `effect/cluster/Runner.Runner.weight`
/// - **TS Signature**: `weight: number`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/cluster/Runner#Runner
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/cluster/Runner.ts
pub fn Runner::weight(self : Runner) -> Double {
  ffi_get_runner_weight(self)
}

///|
/// - **Extension**: Generated opaque handle for `Cluster`.
#external
pub type RunnerAddress

///|
/// Read the `host` field of `RunnerAddress`.
///
/// - **Upstream**: `effect/cluster/RunnerAddress.RunnerAddress.host`
/// - **TS Signature**: `host: string`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/cluster/RunnerAddress#RunnerAddress
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/cluster/RunnerAddress.ts
pub fn RunnerAddress::host(self : RunnerAddress) -> String {
  ffi_get_runner_address_host(self)
}

///|
/// Read the `port` field of `RunnerAddress`.
///
/// - **Upstream**: `effect/cluster/RunnerAddress.RunnerAddress.port`
/// - **TS Signature**: `port: number`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/cluster/RunnerAddress#RunnerAddress
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/cluster/RunnerAddress.ts
pub fn RunnerAddress::port(self : RunnerAddress) -> Int32 {
  @ffi.ffi_to_int32(ffi_get_runner_address_port(self))
}

///|
/// - **Extension**: Generated opaque handle for `Cluster`.
#external
pub type RunnerHealthMakeK8sResult

///|
/// - **Extension**: Generated opaque handle for `Cluster`.
#external
pub type RunnerProps

///|
/// - **Extension**: Generated opaque handle for `Cluster`.
#external
pub type RunnersMakeResult

///|
/// - **Extension**: Generated opaque handle for `Cluster`.
#external
pub type RunnersOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `Cluster`.
#external
pub type RunnerStorageMakeEncodedOut

///|
/// - **Extension**: Generated opaque handle for `Cluster`.
#external
pub type SaveResult

///|
/// - **Extension**: Generated opaque handle for `Cluster`.
#external
pub type ShardId

///|
/// Read the `group` field of `ShardId`.
///
/// - **Upstream**: `effect/cluster/ShardId.ShardId.group`
/// - **TS Signature**: `group: string`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/cluster/ShardId#ShardId
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/cluster/ShardId.ts#L30
pub fn ShardId::group(self : ShardId) -> String {
  ffi_get_shard_id_group(self)
}

///|
/// Read the `id` field of `ShardId`.
///
/// - **Upstream**: `effect/cluster/ShardId.ShardId.id`
/// - **TS Signature**: `id: number`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/cluster/ShardId#ShardId
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/cluster/ShardId.ts#L31
pub fn ShardId::id(self : ShardId) -> Int32 {
  @ffi.ffi_to_int32(ffi_get_shard_id_id(self))
}

///|
/// - **Extension**: Generated opaque handle for `Cluster`.
#external
pub type ShardIdFromStringEncodedOut

///|
/// Read the `group` field of `ShardIdFromStringEncodedOut`.
///
/// - **Extension**: Generated data-record field getter for `effect/cluster/ShardId.fromStringEncoded` (`group: string`).
pub fn ShardIdFromStringEncodedOut::group(
  self : ShardIdFromStringEncodedOut,
) -> String {
  ffi_get_shard_id_from_string_encoded_out_group(self)
}

///|
/// Read the `id` field of `ShardIdFromStringEncodedOut`.
///
/// - **Extension**: Generated data-record field getter for `effect/cluster/ShardId.fromStringEncoded` (`id: number`).
pub fn ShardIdFromStringEncodedOut::id(
  self : ShardIdFromStringEncodedOut,
) -> Double {
  ffi_get_shard_id_from_string_encoded_out_id(self)
}

///|
/// - **Extension**: Generated opaque handle for `Cluster`.
#external
pub type ShardingConfigConfig

///|
/// - **Extension**: Generated opaque handle for `Cluster`.
#external
pub type ShardingConfigShardGroupConfigOut

///|
/// - **Extension**: Generated opaque handle for `Cluster`.
#external
pub type ShardingRegistrationEvent

///|
/// - **Extension**: Generated opaque handle for `Cluster`.
#external
pub type ShardingRegistrationEventArgs

///|
/// - **Extension**: Generated opaque handle for `Cluster`.
#external
pub type SingletonRegistered

///|
/// Read the `_tag` field of `SingletonRegistered`.
///
/// - **Upstream**: `effect/cluster/ShardingRegistrationEvent.SingletonRegistered._tag`
/// - **TS Signature**: `_tag: "SingletonRegistered"`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/cluster/ShardingRegistrationEvent#SingletonRegistered
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/cluster/ShardingRegistrationEvent.ts#L34
pub fn SingletonRegistered::tag(self : SingletonRegistered) -> String {
  ffi_get_singleton_registered_tag(self)
}

///|
/// - **Extension**: Generated opaque handle for `Cluster`.
#external
pub type Snowflake

///|
/// - **Extension**: Generated opaque handle for `Cluster`.
#external
pub type SnowflakeInput

///|
/// - **Extension**: Generated opaque handle for `Cluster`.
#external
pub type SqlMessageStorageMakeResult

///|
/// - **Extension**: Generated opaque handle for `Cluster`.
#external
pub type SqlRunnerStorageMakeResult

///|
/// - **Extension**: Generated opaque handle for `Cluster`.
#external
pub type Unify
