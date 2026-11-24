// Generated FFI declarations by scripts/gen-effect.mjs for AtomSolid. Do not edit.

///|
extern "js" fn ffi_hooks_use_atom_initial_values_run(
  initial_values : @ffi.Js,
) -> @ffi.Js =
  #| (initialValues) => import("@effect/atom-solid/Hooks").then((m) => m.useAtomInitialValues(initialValues))

///|
extern "js" fn ffi_hooks_use_atom_value_run(
  atom : () -> @ffi.Js,
  f : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js =
  #| (atom, f) => import("@effect/atom-solid/Hooks").then((m) => m.useAtomValue(atom, f))

///|
extern "js" fn ffi_hooks_use_atom_mount_run(atom : () -> @ffi.Js) -> @ffi.Js =
  #| (atom) => import("@effect/atom-solid/Hooks").then((m) => m.useAtomMount(atom))

///|
extern "js" fn ffi_hooks_use_atom_set_run(
  atom : () -> @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (atom, options) => import("@effect/atom-solid/Hooks").then((m) => m.useAtomSet(atom, options))

///|
extern "js" fn ffi_hooks_use_atom_refresh_run(atom : () -> @ffi.Js) -> @ffi.Js =
  #| (atom) => import("@effect/atom-solid/Hooks").then((m) => m.useAtomRefresh(atom))

///|
extern "js" fn ffi_hooks_use_atom_run(
  atom : () -> @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (atom, options) => import("@effect/atom-solid/Hooks").then((m) => m.useAtom(atom, options))

///|
extern "js" fn ffi_opts_hooks_options(immediate : @ffi.Js) -> @ffi.Js =
  #| (immediate) => {
  #|   const _o = {};
  #|   if (immediate !== undefined) _o["immediate"] = immediate;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_hooks_use_atom_subscribe_run(
  atom : () -> @ffi.Js,
  f : (@ffi.Js) -> @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (atom, f, options) => import("@effect/atom-solid/Hooks").then((m) => m.useAtomSubscribe(atom, f, options))

///|
extern "js" fn ffi_opts_hooks_options_2(
  initial_value : @ffi.Js,
  name : @ffi.Js,
  defer_stream : @ffi.Js,
  ssr_load_from : @ffi.Js,
  suspend_on_waiting : @ffi.Js,
) -> @ffi.Js =
  #| (initialValue, name, deferStream, ssrLoadFrom, suspendOnWaiting) => {
  #|   const _o = {};
  #|   if (initialValue !== undefined) _o["initialValue"] = initialValue;
  #|   if (name !== undefined) _o["name"] = name;
  #|   if (deferStream !== undefined) _o["deferStream"] = deferStream;
  #|   if (ssrLoadFrom !== undefined) _o["ssrLoadFrom"] = ssrLoadFrom;
  #|   if (suspendOnWaiting !== undefined) _o["suspendOnWaiting"] = suspendOnWaiting;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_hooks_use_atom_resource_run(
  atom : () -> @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (atom, options) => import("@effect/atom-solid/Hooks").then((m) => m.useAtomResource(atom, options))

///|
extern "js" fn ffi_hooks_use_atom_ref_run(ref_ : () -> @ffi.Js) -> @ffi.Js =
  #| (arg_ref) => import("@effect/atom-solid/Hooks").then((m) => m.useAtomRef(arg_ref))

///|
extern "js" fn ffi_hooks_use_atom_ref_prop_run(
  ref_ : () -> @ffi.Js,
  prop : @ffi.Js,
) -> @ffi.Js =
  #| (arg_ref, prop) => import("@effect/atom-solid/Hooks").then((m) => m.useAtomRefProp(arg_ref, prop))

///|
extern "js" fn ffi_hooks_use_atom_ref_prop_value_run(
  ref_ : () -> @ffi.Js,
  prop : @ffi.Js,
) -> @ffi.Js =
  #| (arg_ref, prop) => import("@effect/atom-solid/Hooks").then((m) => m.useAtomRefPropValue(arg_ref, prop))

///|
extern "js" fn ffi_opts_registry_context_options(
  schedule_task : @ffi.Js,
  timeout_resolution : @ffi.Js,
  default_idle_ttl : @ffi.Js,
) -> @ffi.Js =
  #| (scheduleTask, timeoutResolution, defaultIdleTTL) => {
  #|   const _o = {};
  #|   if (scheduleTask !== undefined) _o["scheduleTask"] = scheduleTask;
  #|   if (timeoutResolution !== undefined) _o["timeoutResolution"] = timeoutResolution;
  #|   if (defaultIdleTTL !== undefined) _o["defaultIdleTTL"] = defaultIdleTTL;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_registry_context_registry_provider_run(
  options : @ffi.Js,
) -> @ffi.Js =
  #| (options) => import("@effect/atom-solid/RegistryContext").then((m) => m.RegistryProvider(options))
