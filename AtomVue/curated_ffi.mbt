// Hand-written JS FFI declarations for AtomVue.

///|
extern "js" fn ffi_curated_vue_atom_registry(hooks : @ffi.Js) -> @ffi.Js =
  #| (h) => h.AtomRegistry

///|
extern "js" fn ffi_curated_vue_async_result(hooks : @ffi.Js) -> @ffi.Js =
  #| (h) => h.AsyncResult

///|
extern "js" fn ffi_curated_vue_atom(hooks : @ffi.Js) -> @ffi.Js =
  #| (h) => h.Atom

///|
extern "js" fn ffi_curated_vue_atom_ref(hooks : @ffi.Js) -> @ffi.Js =
  #| (h) => h.AtomRef

///|
extern "js" fn ffi_curated_vue_atom_http_api(hooks : @ffi.Js) -> @ffi.Js =
  #| (h) => h.AtomHttpApi

///|
extern "js" fn ffi_curated_vue_atom_rpc(hooks : @ffi.Js) -> @ffi.Js =
  #| (h) => h.AtomRpc

///|
extern "js" fn ffi_curated_vue_ns_atom_registry_make(ns : @ffi.Js) -> @ffi.Js =
  #| (ns) => ns.make()

///|
extern "js" fn ffi_curated_vue_ns_async_result_success(
  ns : @ffi.Js,
  value : @ffi.Js,
) -> @ffi.Js =
  #| (ns, value) => ns.success(value)

///|
extern "js" fn ffi_curated_vue_ns_atom_make(
  ns : @ffi.Js,
  initial : @ffi.Js,
) -> @ffi.Js =
  #| (ns, initial) => ns.make(initial)

///|
extern "js" fn ffi_curated_vue_ns_atom_ref_make(
  ns : @ffi.Js,
  initial : @ffi.Js,
) -> @ffi.Js =
  #| (ns, initial) => ns.make(initial)

///|
extern "js" fn ffi_curated_vue_ns_has_service(ns : @ffi.Js) -> Bool =
  #| (ns) => typeof ns === "object" && ns !== null && typeof ns.Service === "function"
