// Generated FFI declarations by scripts/gen-effect.mjs for Atom. Do not edit.

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_is_atom(u : @ffi.Js) -> Bool = "isAtom"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_set_idle_ttl(self_ : @ffi.Js, duration : @ffi.Js) -> @ffi.Js = "setIdleTTL"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_is_writable(atom : @ffi.Js) -> Bool = "isWritable"

///|
extern "js" fn ffi_opts_atom_options(memo_map : @ffi.Js) -> @ffi.Js =
  #| (memoMap) => {
  #|   const _o = {};
  #|   if (memoMap !== undefined) _o["memoMap"] = memoMap;
  #|   return _o;
  #| }

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_context(options : @ffi.Js) -> SharedRuntimeFactory = "context"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_with_reactivity(keys : @ffi.Js) -> AtomWithReactivityOut = "withReactivity"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_subscription_ref(ref_ : AtomAtomRef) -> @ffi.Js = "subscriptionRef"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_fn_sync(f : (@ffi.Js, @ffi.Js) -> @ffi.Js) -> @ffi.Js = "fnSync"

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
extern "js" fn ffi_pull(create : AtomCreate, options : @ffi.Js) -> @ffi.Js = "pull"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_with_fallback(
  self_ : @ffi.Js,
  fallback : @ffi.Js,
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
  equals : (@ffi.Js, @ffi.Js) -> Bool,
) -> @ffi.Js = "withEquality"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_atom_initial_value(
  self_ : @ffi.Js,
  initial_value : @ffi.Js,
) -> @ffi.Js = "initialValue"

///|
extern "js" fn ffi_opts_atom_options_3(
  initial_value_target : @ffi.Js,
) -> @ffi.Js =
  #| (initialValueTarget) => {
  #|   const _o = {};
  #|   if (initialValueTarget !== undefined) _o["initialValueTarget"] = initialValueTarget;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_transform(
  self_ : @ffi.Js,
  f : (@ffi.Js, @ffi.Js) -> @ffi.Js,
  options : @ffi.Js,
) -> AtomTransformOut = "transform"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_map_result(
  self_ : @ffi.Js,
  f : (@ffi.Js) -> @ffi.Js,
) -> AtomMapResultOut = "mapResult"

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
extern "js" fn ffi_atom_optimistic_fn(
  self_ : @ffi.Js,
  options : AtomOptionsHandle,
) -> AtomResultFn = "optimisticFn"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_make_refresh_on_signal(
  signal : @ffi.Js,
) -> AtomMakeRefreshOnSignalOut = "makeRefreshOnSignal"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_refresh_on_window_focus(
  self_ : @ffi.Js,
) -> WithoutSerializable = "refreshOnWindowFocus"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_kvs(options : @ffi.Js) -> @ffi.Js = "kvs"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_search_param(name : String, options : @ffi.Js) -> @ffi.Js = "searchParam"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_atom_to_stream(self_ : @ffi.Js) -> @ffi.Js = "toStream"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_atom_to_stream_result(self_ : @ffi.Js) -> @ffi.Js = "toStreamResult"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_atom_get(self_ : @ffi.Js) -> @ffi.Js = "get"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_atom_modify(
  self_ : @ffi.Js,
  f : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "modify"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_atom_set(self_ : @ffi.Js, value : @ffi.Js) -> @ffi.Js = "set"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_atom_update(
  self_ : @ffi.Js,
  f : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "update"

///|
extern "js" fn ffi_opts_atom_options_4(suspend_on_waiting : @ffi.Js) -> @ffi.Js =
  #| (suspendOnWaiting) => {
  #|   const _o = {};
  #|   if (suspendOnWaiting !== undefined) _o["suspendOnWaiting"] = suspendOnWaiting;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_atom_get_result(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "getResult"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_atom_refresh(self_ : @ffi.Js) -> @ffi.Js = "refresh"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_atom_mount(self_ : @ffi.Js) -> @ffi.Js = "mount"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_atom_handle_is_serializable(self_ : AtomHandle) -> Bool = "isSerializable"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_serializable(
  self_ : @ffi.Js,
  options : AtomOptionsHandle,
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
extern "js" fn ffi_atom_get_server_value(
  self_ : @ffi.Js,
  registry : Registry,
) -> @ffi.Js = "getServerValue"

///|
#module("effect/reactivity/AtomHttpApi")
extern "js" fn ffi_http_api_service() -> AtomHttpApiServiceOut = "Service"

///|
#module("effect/reactivity/AtomRef")
extern "js" fn ffi_ref_collection(items : @ffi.Js) -> Collection = "collection"

///|
#module("effect/reactivity/AtomRegistry")
extern "js" fn ffi_registry_is_atom_registry(u : @ffi.Js) -> Bool = "isAtomRegistry"

///|
#module("effect/reactivity/AtomRegistry")
extern "js" fn ffi_registry_to_stream(
  self_ : Registry,
  atom : @ffi.Js,
) -> @ffi.Js = "toStream"

///|
#module("effect/reactivity/AtomRegistry")
extern "js" fn ffi_registry_to_stream_result(
  self_ : Registry,
  atom : @ffi.Js,
) -> @ffi.Js = "toStreamResult"

///|
#module("effect/reactivity/AtomRegistry")
extern "js" fn ffi_registry_get_result(
  self_ : Registry,
  atom : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "getResult"

///|
#module("effect/reactivity/AtomRegistry")
extern "js" fn ffi_registry_mount(self_ : Registry, atom : @ffi.Js) -> @ffi.Js = "mount"

///|
#module("effect/reactivity/AtomRpc")
extern "js" fn ffi_rpc_service() -> AtomRpcServiceOut = "Service"

///|
extern "js" fn ffi_opts_hydration_options(
  encode_initial_as : @ffi.Js,
) -> @ffi.Js =
  #| (encodeInitialAs) => {
  #|   const _o = {};
  #|   if (encodeInitialAs !== undefined) _o["encodeInitialAs"] = encodeInitialAs;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/reactivity/Hydration")
extern "js" fn ffi_hydration_dehydrate(
  registry : Registry,
  options : @ffi.Js,
) -> @ffi.Js = "dehydrate"

///|
#module("effect/reactivity/Hydration")
extern "js" fn ffi_hydration_to_values(state : @ffi.Js) -> @ffi.Js = "toValues"

///|
#module("effect/reactivity/Hydration")
extern "js" fn ffi_hydration_hydrate(
  registry : Registry,
  dehydrated_state : @ffi.Js,
) -> Unit = "hydrate"

///|
extern "js" fn ffi_svc_reactivity_invalidate_unsafe(
  self_ : Reactivity,
  keys : @ffi.Js,
) -> @ffi.Js =
  #| (self_, keys) => self_.invalidateUnsafe(keys)

///|
extern "js" fn ffi_svc_reactivity_register_unsafe(
  self_ : Reactivity,
  keys : @ffi.Js,
  handler : () -> @ffi.Js,
) -> @ffi.Js =
  #| (self_, keys, handler) => self_.registerUnsafe(keys, handler)

///|
extern "js" fn ffi_svc_reactivity_invalidate(
  self_ : Reactivity,
  keys : @ffi.Js,
) -> @ffi.Js =
  #| (self_, keys) => self_.invalidate(keys)

///|
extern "js" fn ffi_svc_reactivity_mutation(
  self_ : Reactivity,
  keys : @ffi.Js,
  effect : @ffi.Js,
) -> @ffi.Js =
  #| (self_, keys, effect) => self_.mutation(keys, effect)

///|
extern "js" fn ffi_svc_reactivity_query(
  self_ : Reactivity,
  keys : @ffi.Js,
  effect : @ffi.Js,
) -> @ffi.Js =
  #| (self_, keys, effect) => self_.query(keys, effect)

///|
extern "js" fn ffi_svc_reactivity_stream(
  self_ : Reactivity,
  keys : @ffi.Js,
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

///|
extern "js" fn ffi_get_dehydrated_atom_value_key(
  self_ : DehydratedAtomValue,
) -> String =
  #| (self_) => self_.key

///|
extern "js" fn ffi_get_dehydrated_atom_value_dehydrated_at(
  self_ : DehydratedAtomValue,
) -> Double =
  #| (self_) => self_.dehydratedAt

///|
extern "js" fn ffi_get_dequeue_strategy(self_ : Dequeue) -> @ffi.Js =
  #| (self_) => self_.strategy

///|
extern "js" fn ffi_get_dequeue_capacity(self_ : Dequeue) -> Double =
  #| (self_) => self_.capacity

///|
extern "js" fn ffi_get_dequeue_schedule_running(self_ : Dequeue) -> @ffi.Js =
  #| (self_) => self_.scheduleRunning
