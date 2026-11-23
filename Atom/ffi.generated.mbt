// Generated FFI declarations by scripts/gen-effect.mjs for Atom. Do not edit.

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_is_atom(u : AtomU) -> Bool = "isAtom"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_set_idle_ttl(self_ : @ffi.Js, duration : @ffi.Js) -> @ffi.Js = "setIdleTTL"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_is_writable(atom : AtomHandle) -> Bool = "isWritable"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_context(options : AtomOptions) -> SharedRuntimeFactory = "context"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_with_reactivity(keys : AtomKeys) -> AtomWithReactivityOut = "withReactivity"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_subscription_ref(ref_ : AtomAtomRef) -> Writable = "subscriptionRef"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_fn_sync(f : AtomF) -> Writable = "fnSync"

///|
extern "js" fn ffi_opts_atom_options(concurrent : @ffi.Js) -> @ffi.Js =
  #| (concurrent) => {
  #|   const _o = {};
  #|   if (concurrent !== undefined) _o["concurrent"] = concurrent;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_fn_(fn_ : AtomFn, options : @ffi.Js) -> AtomResultFn = "fn"

///|
extern "js" fn ffi_opts_atom_options_2(
  disable_accumulation : @ffi.Js,
) -> @ffi.Js =
  #| (disableAccumulation) => {
  #|   const _o = {};
  #|   if (disableAccumulation !== undefined) _o["disableAccumulation"] = disableAccumulation;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_pull(create : AtomCreate, options : @ffi.Js) -> Writable = "pull"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_with_fallback(
  self_ : @ffi.Js,
  fallback : AtomHandle,
) -> AtomWithFallbackOut = "withFallback"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_auto_dispose(self_ : @ffi.Js) -> @ffi.Js = "autoDispose"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_set_lazy(self_ : @ffi.Js, lazy_ : Bool) -> @ffi.Js = "setLazy"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_with_equality(
  self_ : @ffi.Js,
  equals : AtomEquals,
) -> @ffi.Js = "withEquality"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_atom_handle_initial_value(
  self_ : AtomHandle,
  initial_value : @ffi.Js,
) -> AtomInitialValueOut = "initialValue"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_transform(
  self_ : @ffi.Js,
  f : AtomF,
  options : @ffi.Js,
) -> AtomTransformOut = "transform"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_map_result(self_ : @ffi.Js, f : AtomF) -> AtomMapResultOut = "mapResult"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_with_refresh(
  self_ : @ffi.Js,
  duration : @ffi.Js,
) -> WithoutSerializable = "withRefresh"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_swr(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> WithoutSerializable = "swr"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_atom_handle_optimistic(self_ : AtomHandle) -> Writable = "optimistic"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_writable_optimistic_fn(
  self_ : Writable,
  options : AtomOptions,
) -> AtomResultFn = "optimisticFn"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_make_refresh_on_signal(
  signal : AtomHandle,
) -> AtomMakeRefreshOnSignalOut = "makeRefreshOnSignal"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_refresh_on_window_focus(
  self_ : @ffi.Js,
) -> WithoutSerializable = "refreshOnWindowFocus"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_kvs(options : @ffi.Js) -> Writable = "kvs"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_search_param(name : String, options : @ffi.Js) -> Writable = "searchParam"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_atom_handle_to_stream(self_ : AtomHandle) -> AtomStream = "toStream"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_atom_handle_to_stream_result(
  self_ : AtomHandle,
) -> AtomStream = "toStreamResult"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_atom_handle_get(self_ : AtomHandle) -> @ffi.Js = "get"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_writable_modify(self_ : Writable, f : AtomF) -> @ffi.Js = "modify"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_writable_set(self_ : Writable, value : @ffi.Js) -> @ffi.Js = "set"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_writable_update(self_ : Writable, f : AtomF) -> @ffi.Js = "update"

///|
extern "js" fn ffi_opts_atom_options_3(suspend_on_waiting : @ffi.Js) -> @ffi.Js =
  #| (suspendOnWaiting) => {
  #|   const _o = {};
  #|   if (suspendOnWaiting !== undefined) _o["suspendOnWaiting"] = suspendOnWaiting;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_atom_handle_get_result(
  self_ : AtomHandle,
  options : @ffi.Js,
) -> @ffi.Js = "getResult"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_atom_handle_refresh(self_ : AtomHandle) -> @ffi.Js = "refresh"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_atom_handle_mount(self_ : AtomHandle) -> @ffi.Js = "mount"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_atom_handle_is_serializable(self_ : AtomHandle) -> Bool = "isSerializable"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_serializable(
  self_ : @ffi.Js,
  options : AtomOptions,
) -> AtomSerializableOut = "serializable"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_with_server_value(
  self_ : @ffi.Js,
  read : AtomRead,
) -> @ffi.Js = "withServerValue"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_with_server_value_initial(self_ : @ffi.Js) -> @ffi.Js = "withServerValueInitial"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_atom_handle_get_server_value(
  self_ : AtomHandle,
  registry : Registry,
) -> AtomGetServerValueOut = "getServerValue"

///|
#module("effect/reactivity/AtomHttpApi")
extern "js" fn ffi_http_api_service() -> AtomHttpApiServiceOut = "Service"

///|
#module("effect/reactivity/AtomRef")
extern "js" fn ffi_ref_collection(items : FixedArray[@ffi.Js]) -> Collection = "collection"

///|
#module("effect/reactivity/AtomRegistry")
extern "js" fn ffi_registry_is_atom_registry(u : AtomRegistryU) -> Bool = "isAtomRegistry"

///|
extern "js" fn ffi_registry_layer_2() -> @ffi.Js =
  #| () => import("effect/reactivity/AtomRegistry").then((m) => m.layer)

///|
#module("effect/reactivity/AtomRegistry")
extern "js" fn ffi_registry_to_stream(
  self_ : Registry,
  atom : AtomHandle,
) -> AtomStream = "toStream"

///|
#module("effect/reactivity/AtomRegistry")
extern "js" fn ffi_registry_to_stream_result(
  self_ : Registry,
  atom : AtomHandle,
) -> AtomStream = "toStreamResult"

///|
extern "js" fn ffi_opts_atom_registry_options(
  suspend_on_waiting : @ffi.Js,
) -> @ffi.Js =
  #| (suspendOnWaiting) => {
  #|   const _o = {};
  #|   if (suspendOnWaiting !== undefined) _o["suspendOnWaiting"] = suspendOnWaiting;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/reactivity/AtomRegistry")
extern "js" fn ffi_registry_get_result(
  self_ : Registry,
  atom : AtomHandle,
  options : @ffi.Js,
) -> @ffi.Js = "getResult"

///|
#module("effect/reactivity/AtomRegistry")
extern "js" fn ffi_registry_mount(
  self_ : Registry,
  atom : AtomHandle,
) -> @ffi.Js = "mount"

///|
#module("effect/reactivity/AtomRpc")
extern "js" fn ffi_rpc_service() -> AtomRpcServiceOut = "Service"

///|
#module("effect/reactivity/Hydration")
extern "js" fn ffi_hydration_dehydrate(
  registry : Registry,
  options : @ffi.Js,
) -> @ffi.Js = "dehydrate"

///|
#module("effect/reactivity/Hydration")
extern "js" fn ffi_hydration_to_values(state : FixedArray[@ffi.Js]) -> @ffi.Js = "toValues"

///|
#module("effect/reactivity/Hydration")
extern "js" fn ffi_hydration_hydrate(
  registry : Registry,
  dehydrated_state : FixedArray[@ffi.Js],
) -> Unit = "hydrate"

///|
extern "js" fn ffi_svc_reactivity_invalidate_unsafe(
  self_ : Reactivity,
  keys : ReactivityInvalidateUnsafeKeys,
) -> @ffi.Js =
  #| (self_, keys) => self_.invalidateUnsafe(keys)

///|
extern "js" fn ffi_svc_reactivity_register_unsafe(
  self_ : Reactivity,
  keys : ReactivityRegisterUnsafeKeys,
  handler : () -> @ffi.Js,
) -> @ffi.Js =
  #| (self_, keys, handler) => self_.registerUnsafe(keys, handler)

///|
extern "js" fn ffi_svc_reactivity_invalidate(
  self_ : Reactivity,
  keys : ReactivityInvalidateKeys,
) -> @ffi.Js =
  #| (self_, keys) => self_.invalidate(keys)

///|
extern "js" fn ffi_svc_reactivity_mutation(
  self_ : Reactivity,
  keys : ReactivityMutationKeys,
  effect : @ffi.Js,
) -> @ffi.Js =
  #| (self_, keys, effect) => self_.mutation(keys, effect)

///|
extern "js" fn ffi_svc_reactivity_query(
  self_ : Reactivity,
  keys : ReactivityQueryKeys,
  effect : @ffi.Js,
) -> @ffi.Js =
  #| (self_, keys, effect) => self_.query(keys, effect)

///|
extern "js" fn ffi_svc_reactivity_stream(
  self_ : Reactivity,
  keys : ReactivityStreamKeys,
  effect : @ffi.Js,
) -> @ffi.Js =
  #| (self_, keys, effect) => self_.stream(keys, effect)

///|
extern "js" fn ffi_svc_reactivity_with_batch(
  self_ : Reactivity,
  effect : @ffi.Js,
) -> @ffi.Js =
  #| (self_, effect) => self_.withBatch(effect)

///|
#module("effect/reactivity/Reactivity")
extern "js" fn ffi_reactivity_mutation(
  effect : @ffi.Js,
  keys : ReactivityKeys,
) -> @ffi.Js = "mutation"

///|
#module("effect/reactivity/Reactivity")
extern "js" fn ffi_reactivity_query(
  effect : @ffi.Js,
  keys : ReactivityKeys,
) -> @ffi.Js = "query"

///|
#module("effect/reactivity/Reactivity")
extern "js" fn ffi_reactivity_stream(
  effect : @ffi.Js,
  keys : ReactivityKeys,
) -> AtomStream = "stream"

///|
#module("effect/reactivity/Reactivity")
extern "js" fn ffi_reactivity_invalidate(keys : ReactivityKeys) -> @ffi.Js = "invalidate"

///|
extern "js" fn ffi_reactivity_layer() -> @ffi.Js =
  #| () => import("effect/reactivity/Reactivity").then((m) => m.layer)
