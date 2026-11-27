// Curated synchronous, properly typed Vue 3 composables for @effect/atom-vue.

///|
/// Read-only Vue `Ref<A>` handle exposing `.value()`.
#external
pub type VueRef[A]

///|
/// Preloaded handle to `@effect/atom-vue`.
#external
pub type VueHooks

///|
extern "js" fn ffi_vue_hooks_load() -> @ffi.Js =
  #| () => import("@effect/atom-vue")

///|
#module("effect/Effect")
extern "js" fn ffi_vue_try_promise_opts(opts : @ffi.Js) -> @ffi.Js = "tryPromise"

///|
extern "js" fn ffi_vue_try_opts(load : () -> @ffi.Js) -> @ffi.Js =
  #| (load) => ({ try: () => Promise.resolve().then(load), catch: (e) => e })

///|
extern "js" fn ffi_vue_ref_value(r : @ffi.Js) -> @ffi.Js =
  #| (r) => r.value

///|
extern "js" fn ffi_vue_inject_registry(hooks : @ffi.Js) -> @ffi.Js =
  #| (h) => h.injectRegistry()

///|
extern "js" fn ffi_vue_use_atom_value(
  hooks : @ffi.Js,
  atom : () -> @ffi.Js,
) -> @ffi.Js =
  #| (h, atom) => h.useAtomValue(atom)

///|
extern "js" fn ffi_vue_use_atom(
  hooks : @ffi.Js,
  atom : () -> @ffi.Js,
) -> @ffi.Js =
  #| (h, atom) => h.useAtom(atom)

///|
extern "js" fn ffi_vue_pair_0(p : @ffi.Js) -> @ffi.Js =
  #| (p) => p[0]

///|
extern "js" fn ffi_vue_pair_1_safe(p : @ffi.Js) -> (@ffi.Js) -> Unit =
  #| (p) => {
  #|   const raw = p[1];
  #|   return (w) => raw(typeof w === "function" ? () => w : w);
  #| }

///|
extern "js" fn ffi_vue_use_atom_set_safe(
  hooks : @ffi.Js,
  atom : () -> @ffi.Js,
) -> (@ffi.Js) -> Unit =
  #| (h, atom) => {
  #|   const raw = h.useAtomSet(atom);
  #|   return (w) => raw(typeof w === "function" ? () => w : w);
  #| }

///|
extern "js" fn ffi_vue_use_atom_ref(
  hooks : @ffi.Js,
  ref_ : () -> @ffi.Js,
) -> @ffi.Js =
  #| (h, r) => h.useAtomRef(r)

///|
/// Read the current reactive value `.value` from a `VueRef[A]`.
///
/// - **Extension**: Typed Vue `Ref` reader in `opraying/effect/AtomVue`.
pub fn[A] VueRef::value(self : VueRef[A]) -> A {
  ffi_vue_ref_value(@ffi.js(self)).cast()
}

///|
/// Dynamically load `@effect/atom-vue` once at startup so Vue `setup()`
/// functions can call composables synchronously.
///
/// - **Extension**: Lazy peer loader for synchronous Vue composables in `opraying/effect/AtomVue`.
pub fn[R] load_hooks() -> @Effect.Effect[VueHooks, @Effect.UpstreamError, R] {
  let raw : @Effect.Effect[VueHooks, @Effect.RawError, R] = @Effect.unsafe_from_js(
    ffi_vue_try_promise_opts(ffi_vue_try_opts(ffi_vue_hooks_load)),
  )
  raw.map_error(fn(e) {
    @Effect.UpstreamError(
      tag=e.tag(),
      reason=e.reason_tag(),
      message=e.message(),
      raw=e,
    )
  })
}

///|
/// Synchronously inject the active `@Atom.Registry` in Vue `setup()`, returning
/// `None` when called outside a Vue `setup()` context.
///
/// - **Extension**: Synchronous Vue composable in `opraying/effect/AtomVue`.
pub fn VueHooks::inject_registry(self : VueHooks) -> @Atom.Registry? {
  let reg = ffi_vue_inject_registry(@ffi.js(self))
  if @ffi.ffi_is_nullish(reg) {
    None
  } else {
    Some(reg.cast())
  }
}

///|
/// Synchronously subscribe to an atom getter and return a read-only `VueRef[A]`.
///
/// - **Extension**: Synchronous Vue composable in `opraying/effect/AtomVue`.
pub fn[A, W] VueHooks::use_atom_value(
  self : VueHooks,
  atom : () -> @Atom.Atom[A, W],
) -> VueRef[A] {
  ffi_vue_use_atom_value(@ffi.js(self), fn() { @ffi.js(atom()) }).cast()
}

///|
/// Synchronously return `(VueRef[A], setter)` for a writable atom getter
/// (function-value safe).
///
/// - **Extension**: Synchronous Vue composable in `opraying/effect/AtomVue`.
pub fn[A, W] VueHooks::use_atom(
  self : VueHooks,
  atom : () -> @Atom.Atom[A, W],
) -> (VueRef[A], (W) -> Unit) {
  let pair = ffi_vue_use_atom(@ffi.js(self), fn() { @ffi.js(atom()) })
  let setter : (W) -> Unit = @ffi.js(ffi_vue_pair_1_safe(pair)).cast()
  (ffi_vue_pair_0(pair).cast(), setter)
}

///|
/// Synchronously obtain a function-value-safe setter `(W) -> Unit` for a
/// writable atom getter.
///
/// - **Extension**: Synchronous Vue composable in `opraying/effect/AtomVue`.
pub fn[A, W] VueHooks::use_atom_set(
  self : VueHooks,
  atom : () -> @Atom.Atom[A, W],
) -> (W) -> Unit {
  @ffi.js(ffi_vue_use_atom_set_safe(@ffi.js(self), fn() { @ffi.js(atom()) })).cast()
}

///|
/// Synchronously subscribe to an `@Atom.AtomRef[A]` getter as a `VueRef[A]`.
///
/// - **Extension**: Synchronous Vue composable in `opraying/effect/AtomVue`.
pub fn[A] VueHooks::use_atom_ref(
  self : VueHooks,
  ref_ : () -> @Atom.AtomRef[A],
) -> VueRef[A] {
  ffi_vue_use_atom_ref(@ffi.js(self), fn() { @ffi.js(ref_()) }).cast()
}

///|
/// Opaque Vue `InjectionKey<AtomRegistry>` exported by `@effect/atom-vue.registryKey`.
#external
pub type RegistryInjectionKey

///|
extern "js" fn ffi_vue_registry_key(hooks : @ffi.Js) -> @ffi.Js =
  #| (h) => h.registryKey

///|
extern "js" fn ffi_vue_default_registry(hooks : @ffi.Js) -> @ffi.Js =
  #| (h) => h.defaultRegistry

///|
/// Return the Vue `InjectionKey` used for `provide`/`inject` of `@Atom.Registry`
/// (`@effect/atom-vue.registryKey`).
///
/// - **Upstream**: `@effect/atom-vue.registryKey`
pub fn VueHooks::registry_key(self : VueHooks) -> RegistryInjectionKey {
  ffi_vue_registry_key(@ffi.js(self)).cast()
}

///|
/// Return the shared fallback `@Atom.Registry` used when no registry was provided
/// in Vue context (`@effect/atom-vue.defaultRegistry`).
///
/// - **Upstream**: `@effect/atom-vue.defaultRegistry`
pub fn VueHooks::default_registry(self : VueHooks) -> @Atom.Registry {
  ffi_vue_default_registry(@ffi.js(self)).cast()
}

///|
/// Re-exported `effect/reactivity/AtomRegistry` namespace module handle.
#external
pub type AtomRegistryNamespace

///|
/// Re-exported `effect/reactivity/AsyncResult` namespace module handle.
#external
pub type AsyncResultNamespace

///|
/// Re-exported `effect/reactivity/Atom` namespace module handle.
#external
pub type AtomNamespace

///|
/// Re-exported `effect/reactivity/AtomRef` namespace module handle.
#external
pub type AtomRefNamespace

///|
/// Re-exported `effect/reactivity/AtomHttpApi` namespace module handle.
#external
pub type AtomHttpApiNamespace

///|
/// Re-exported `effect/reactivity/AtomRpc` namespace module handle.
#external
pub type AtomRpcNamespace

///|
/// Return the re-exported `AtomRegistry` module namespace from `@effect/atom-vue`.
///
/// - **Upstream**: `@effect/atom-vue.AtomRegistry`
pub fn VueHooks::atom_registry(self : VueHooks) -> AtomRegistryNamespace {
  ffi_curated_vue_atom_registry(@ffi.js(self)).cast()
}

///|
/// Return the re-exported `AsyncResult` module namespace from `@effect/atom-vue`.
///
/// - **Upstream**: `@effect/atom-vue.AsyncResult`
pub fn VueHooks::async_result(self : VueHooks) -> AsyncResultNamespace {
  ffi_curated_vue_async_result(@ffi.js(self)).cast()
}

///|
/// Return the re-exported `Atom` module namespace from `@effect/atom-vue`.
///
/// - **Upstream**: `@effect/atom-vue.Atom`
pub fn VueHooks::atom(self : VueHooks) -> AtomNamespace {
  ffi_curated_vue_atom(@ffi.js(self)).cast()
}

///|
/// Return the re-exported `AtomRef` module namespace from `@effect/atom-vue`.
///
/// - **Upstream**: `@effect/atom-vue.AtomRef`
pub fn VueHooks::atom_ref(self : VueHooks) -> AtomRefNamespace {
  ffi_curated_vue_atom_ref(@ffi.js(self)).cast()
}

///|
/// Return the re-exported `AtomHttpApi` module namespace from `@effect/atom-vue`.
///
/// - **Upstream**: `@effect/atom-vue.AtomHttpApi`
pub fn VueHooks::atom_http_api(self : VueHooks) -> AtomHttpApiNamespace {
  ffi_curated_vue_atom_http_api(@ffi.js(self)).cast()
}

///|
/// Return the re-exported `AtomRpc` module namespace from `@effect/atom-vue`.
///
/// - **Upstream**: `@effect/atom-vue.AtomRpc`
pub fn VueHooks::atom_rpc(self : VueHooks) -> AtomRpcNamespace {
  ffi_curated_vue_atom_rpc(@ffi.js(self)).cast()
}

///|
/// Create a new `@Atom.Registry` via the re-exported `AtomRegistry.make()`.
///
/// - **Extension**: Re-exported namespace helper in `opraying/effect/AtomVue`.
pub fn AtomRegistryNamespace::make(
  self : AtomRegistryNamespace,
) -> @Atom.Registry {
  ffi_curated_vue_ns_atom_registry_make(@ffi.js(self)).cast()
}

///|
/// Construct a succeeded `@Atom.AsyncResult[A, E]` via the re-exported `AsyncResult.success`.
///
/// - **Extension**: Re-exported namespace helper in `opraying/effect/AtomVue`.
pub fn[A, E] AsyncResultNamespace::success(
  self : AsyncResultNamespace,
  value : A,
) -> @Atom.AsyncResult[A, E] {
  ffi_curated_vue_ns_async_result_success(@ffi.js(self), @ffi.js(value)).cast()
}

///|
/// Create a writable `@Atom.Atom[A, A]` via the re-exported `Atom.make`.
///
/// - **Extension**: Re-exported namespace helper in `opraying/effect/AtomVue`.
pub fn[A] AtomNamespace::make(
  self : AtomNamespace,
  initial : A,
) -> @Atom.Atom[A, A] {
  ffi_curated_vue_ns_atom_make(@ffi.js(self), @ffi.js(initial)).cast()
}

///|
/// Create a mutable `@Atom.AtomRef[A]` via the re-exported `AtomRef.make`.
///
/// - **Extension**: Re-exported namespace helper in `opraying/effect/AtomVue`.
pub fn[A] AtomRefNamespace::make(
  self : AtomRefNamespace,
  initial : A,
) -> @Atom.AtomRef[A] {
  ffi_curated_vue_ns_atom_ref_make(@ffi.js(self), @ffi.js(initial)).cast()
}

///|
/// Check whether the re-exported `AtomHttpApi` module provides `.Service`.
///
/// - **Extension**: Re-exported namespace helper in `opraying/effect/AtomVue`.
pub fn AtomHttpApiNamespace::has_service(self : AtomHttpApiNamespace) -> Bool {
  ffi_curated_vue_ns_has_service(@ffi.js(self))
}

///|
/// Check whether the re-exported `AtomRpc` module provides `.Service`.
///
/// - **Extension**: Re-exported namespace helper in `opraying/effect/AtomVue`.
pub fn AtomRpcNamespace::has_service(self : AtomRpcNamespace) -> Bool {
  ffi_curated_vue_ns_has_service(@ffi.js(self))
}
