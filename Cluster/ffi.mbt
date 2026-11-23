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
extern "js" fn ffi_cluster_import_test_runner() -> @ffi.Js =
  #| () => Promise.all([import("effect/Layer"), import("effect/cluster/TestRunner"), import("effect/cluster/ShardingConfig")]).then(([L, TR, SC]) => L.provideMerge(TR.layer, SC.layer()))
