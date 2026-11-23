// Generated FFI declarations by scripts/gen-effect.mjs for Atom. Do not edit.

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_is_atom(u : @ffi.Js) -> @ffi.Js = "isAtom"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_set_idle_ttl(self_ : @ffi.Js, duration : @ffi.Js) -> @ffi.Js = "setIdleTTL"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_is_writable(atom : @ffi.Js) -> @ffi.Js = "isWritable"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_context(options : @ffi.Js) -> @ffi.Js = "context"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_with_reactivity(keys : @ffi.Js) -> @ffi.Js = "withReactivity"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_subscription_ref(ref_ : @ffi.Js) -> @ffi.Js = "subscriptionRef"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_fn_sync(f : @ffi.Js) -> @ffi.Js = "fnSync"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_fn_(fn_ : @ffi.Js, options : @ffi.Js) -> @ffi.Js = "fn"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_pull(create : @ffi.Js, options : @ffi.Js) -> @ffi.Js = "pull"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_with_fallback(
  self_ : @ffi.Js,
  fallback : @ffi.Js,
) -> @ffi.Js = "withFallback"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_auto_dispose(self_ : @ffi.Js) -> @ffi.Js = "autoDispose"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_set_lazy(self_ : @ffi.Js, lazy_ : @ffi.Js) -> @ffi.Js = "setLazy"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_with_equality(self_ : @ffi.Js, equals : @ffi.Js) -> @ffi.Js = "withEquality"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_initial_value(
  self_ : @ffi.Js,
  initial_value : @ffi.Js,
) -> @ffi.Js = "initialValue"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_transform(
  self_ : @ffi.Js,
  f : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "transform"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_map_result(self_ : @ffi.Js, f : @ffi.Js) -> @ffi.Js = "mapResult"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_with_refresh(self_ : @ffi.Js, duration : @ffi.Js) -> @ffi.Js = "withRefresh"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_swr(self_ : @ffi.Js, options : @ffi.Js) -> @ffi.Js = "swr"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_optimistic(self_ : @ffi.Js) -> @ffi.Js = "optimistic"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_optimistic_fn(self_ : @ffi.Js, options : @ffi.Js) -> @ffi.Js = "optimisticFn"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_make_refresh_on_signal(signal : @ffi.Js) -> @ffi.Js = "makeRefreshOnSignal"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_refresh_on_window_focus(self_ : @ffi.Js) -> @ffi.Js = "refreshOnWindowFocus"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_kvs(options : @ffi.Js) -> @ffi.Js = "kvs"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_search_param(name : @ffi.Js, options : @ffi.Js) -> @ffi.Js = "searchParam"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_to_stream(self_ : @ffi.Js) -> @ffi.Js = "toStream"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_to_stream_result(self_ : @ffi.Js) -> @ffi.Js = "toStreamResult"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_get(self_ : @ffi.Js) -> @ffi.Js = "get"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_modify(self_ : @ffi.Js, f : @ffi.Js) -> @ffi.Js = "modify"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_set(self_ : @ffi.Js, value : @ffi.Js) -> @ffi.Js = "set"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_update(self_ : @ffi.Js, f : @ffi.Js) -> @ffi.Js = "update"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_get_result(self_ : @ffi.Js, options : @ffi.Js) -> @ffi.Js = "getResult"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_refresh(self_ : @ffi.Js) -> @ffi.Js = "refresh"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_mount(self_ : @ffi.Js) -> @ffi.Js = "mount"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_is_serializable(self_ : @ffi.Js) -> @ffi.Js = "isSerializable"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_serializable(self_ : @ffi.Js, options : @ffi.Js) -> @ffi.Js = "serializable"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_with_server_value(
  self_ : @ffi.Js,
  read : @ffi.Js,
) -> @ffi.Js = "withServerValue"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_with_server_value_initial(self_ : @ffi.Js) -> @ffi.Js = "withServerValueInitial"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_get_server_value(
  self_ : @ffi.Js,
  registry : @ffi.Js,
) -> @ffi.Js = "getServerValue"

///|
#module("effect/reactivity/AtomHttpApi")
extern "js" fn ffi_http_api_service() -> @ffi.Js = "Service"

///|
#module("effect/reactivity/AtomRef")
extern "js" fn ffi_ref_collection(items : @ffi.Js) -> @ffi.Js = "collection"

///|
#module("effect/reactivity/AtomRegistry")
extern "js" fn ffi_registry_is_atom_registry(u : @ffi.Js) -> @ffi.Js = "isAtomRegistry"

///|
extern "js" fn ffi_registry_layer_2() -> @ffi.Js =
  #| () => import("effect/reactivity/AtomRegistry").then((m) => m.layer)

///|
#module("effect/reactivity/AtomRegistry")
extern "js" fn ffi_registry_to_stream(
  self_ : @ffi.Js,
  atom : @ffi.Js,
) -> @ffi.Js = "toStream"

///|
#module("effect/reactivity/AtomRegistry")
extern "js" fn ffi_registry_to_stream_result(
  self_ : @ffi.Js,
  atom : @ffi.Js,
) -> @ffi.Js = "toStreamResult"

///|
#module("effect/reactivity/AtomRegistry")
extern "js" fn ffi_registry_get_result(
  self_ : @ffi.Js,
  atom : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "getResult"

///|
#module("effect/reactivity/AtomRegistry")
extern "js" fn ffi_registry_mount(self_ : @ffi.Js, atom : @ffi.Js) -> @ffi.Js = "mount"

///|
#module("effect/reactivity/AtomRpc")
extern "js" fn ffi_rpc_service() -> @ffi.Js = "Service"

///|
#module("effect/reactivity/Hydration")
extern "js" fn ffi_hydration_dehydrate(
  registry : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "dehydrate"

///|
#module("effect/reactivity/Hydration")
extern "js" fn ffi_hydration_to_values(state : @ffi.Js) -> @ffi.Js = "toValues"

///|
#module("effect/reactivity/Hydration")
extern "js" fn ffi_hydration_hydrate(
  registry : @ffi.Js,
  dehydrated_state : @ffi.Js,
) -> @ffi.Js = "hydrate"

///|
extern "js" fn ffi_svc_reactivity_invalidate_unsafe(
  self_ : @ffi.Js,
  keys : @ffi.Js,
) -> @ffi.Js =
  #| (self_, keys) => self_.invalidateUnsafe(keys)

///|
extern "js" fn ffi_svc_reactivity_register_unsafe(
  self_ : @ffi.Js,
  keys : @ffi.Js,
  handler : @ffi.Js,
) -> @ffi.Js =
  #| (self_, keys, handler) => self_.registerUnsafe(keys, handler)

///|
extern "js" fn ffi_svc_reactivity_invalidate(
  self_ : @ffi.Js,
  keys : @ffi.Js,
) -> @ffi.Js =
  #| (self_, keys) => self_.invalidate(keys)

///|
extern "js" fn ffi_svc_reactivity_mutation(
  self_ : @ffi.Js,
  keys : @ffi.Js,
  effect : @ffi.Js,
) -> @ffi.Js =
  #| (self_, keys, effect) => self_.mutation(keys, effect)

///|
extern "js" fn ffi_svc_reactivity_query(
  self_ : @ffi.Js,
  keys : @ffi.Js,
  effect : @ffi.Js,
) -> @ffi.Js =
  #| (self_, keys, effect) => self_.query(keys, effect)

///|
extern "js" fn ffi_svc_reactivity_stream(
  self_ : @ffi.Js,
  keys : @ffi.Js,
  effect : @ffi.Js,
) -> @ffi.Js =
  #| (self_, keys, effect) => self_.stream(keys, effect)

///|
extern "js" fn ffi_svc_reactivity_with_batch(
  self_ : @ffi.Js,
  effect : @ffi.Js,
) -> @ffi.Js =
  #| (self_, effect) => self_.withBatch(effect)

///|
#module("effect/reactivity/Reactivity")
extern "js" fn ffi_reactivity_mutation(
  effect : @ffi.Js,
  keys : @ffi.Js,
) -> @ffi.Js = "mutation"

///|
#module("effect/reactivity/Reactivity")
extern "js" fn ffi_reactivity_query(
  effect : @ffi.Js,
  keys : @ffi.Js,
) -> @ffi.Js = "query"

///|
#module("effect/reactivity/Reactivity")
extern "js" fn ffi_reactivity_stream(
  effect : @ffi.Js,
  keys : @ffi.Js,
) -> @ffi.Js = "stream"

///|
#module("effect/reactivity/Reactivity")
extern "js" fn ffi_reactivity_invalidate(keys : @ffi.Js) -> @ffi.Js = "invalidate"

///|
extern "js" fn ffi_reactivity_layer() -> @ffi.Js =
  #| () => import("effect/reactivity/Reactivity").then((m) => m.layer)
