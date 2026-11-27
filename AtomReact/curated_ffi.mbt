// Hand-written JS FFI declarations for AtomReact.

///|
extern "js" fn ffi_curated_react_import_registry_context() -> @ffi.Js =
  #| () => import("@effect/atom-react/RegistryContext").then((m) => m.RegistryContext)

///|
extern "js" fn ffi_curated_react_hydration_boundary(
  state : @ffi.Js,
  children : @ffi.Js,
) -> () -> @ffi.Js =
  #| (state, children) => () =>
  #|   Promise.all([
  #|     import("react"),
  #|     import("@effect/atom-react/ReactHydration"),
  #|   ]).then(([React, rh]) => {
  #|     const R = React.default ?? React;
  #|     const props = {};
  #|     if (state !== undefined) props.state = state;
  #|     if (children !== undefined) props.children = children;
  #|     return R.createElement(rh.HydrationBoundary, props);
  #|   })

///|
extern "js" fn ffi_curated_react_ctx_provider(ctx : @ffi.Js) -> @ffi.Js =
  #| (ctx) => ctx.Provider ?? ctx

///|
extern "js" fn ffi_curated_react_ctx_default_value(ctx : @ffi.Js) -> @ffi.Js =
  #| (ctx) => ctx._currentValue
