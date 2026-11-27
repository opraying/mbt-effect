// Hand-written JS FFI declarations for AtomSolid.

///|
extern "js" fn ffi_curated_solid_import_registry_context() -> @ffi.Js =
  #| () => import("@effect/atom-solid/RegistryContext").then((m) => m.RegistryContext)

///|
extern "js" fn ffi_curated_solid_ctx_default_value(ctx : @ffi.Js) -> @ffi.Js =
  #| (ctx) => ctx.defaultValue

///|
extern "js" fn ffi_curated_solid_ctx_provider(ctx : @ffi.Js) -> @ffi.Js =
  #| (ctx) => ctx.Provider
