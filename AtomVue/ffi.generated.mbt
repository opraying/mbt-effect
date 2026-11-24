// Generated FFI declarations by scripts/gen-effect.mjs for AtomVue. Do not edit.

///|
extern "js" fn ffi_inject_registry_run() -> @ffi.Js =
  #| () => import("@effect/atom-vue").then((m) => m.injectRegistry())

///|
extern "js" fn ffi_use_atom_run(
  atom : () -> @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (atom, options) => import("@effect/atom-vue").then((m) => m.useAtom(atom, options))

///|
extern "js" fn ffi_use_atom_value_run(atom : () -> @ffi.Js) -> @ffi.Js =
  #| (atom) => import("@effect/atom-vue").then((m) => m.useAtomValue(atom))

///|
extern "js" fn ffi_use_atom_set_run(
  atom : () -> @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (atom, options) => import("@effect/atom-vue").then((m) => m.useAtomSet(atom, options))

///|
extern "js" fn ffi_use_atom_ref_run(atom_ref : () -> @ffi.Js) -> @ffi.Js =
  #| (atomRef) => import("@effect/atom-vue").then((m) => m.useAtomRef(atomRef))
