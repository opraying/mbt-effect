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
/// Register a stateless entity implementation on `Sharding`.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Cluster`.
pub fn[E, RIn : HasSharding] Entity::stateless_layer(
  self : Entity,
  handlers : Array[EntityHandlerEntry],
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
  let build = init().map(fn(handlers) {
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
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Cluster`.
pub fn[Req, Res, Err, R] EntityClient::call(
  self : EntityClient,
  rpc : @Rpc.Rpc[Req, Res, Err],
  req : Req,
) -> @Effect.Effect[Res, Error, R] {
  @Effect.unsafe_from_js(
    ffi_entity_client_call(@ffi.js(self), rpc.tag(), @ffi.js(req)),
  )
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Cluster`.
pub fn[Req, Res, R] EntityClient::call_infallible(
  self : EntityClient,
  rpc : @Rpc.Rpc[Req, Res, @Effect.NoError],
  req : Req,
) -> @Effect.Effect[Res, Error, R] {
  @Effect.unsafe_from_js(
    ffi_entity_client_call(@ffi.js(self), rpc.tag(), @ffi.js(req)),
  )
}
