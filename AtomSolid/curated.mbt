// Curated synchronous, properly typed SolidJS hooks for @effect/atom-solid.

///|
/// Preloaded handle to `@effect/atom-solid/Hooks`.
#external
pub type SolidHooks

///|
extern "js" fn ffi_solid_hooks_load() -> @ffi.Js =
  #| () => import("@effect/atom-solid/Hooks")

///|
#module("effect/Effect")
extern "js" fn ffi_solid_try_promise_opts(opts : @ffi.Js) -> @ffi.Js = "tryPromise"

///|
extern "js" fn ffi_solid_try_opts(load : () -> @ffi.Js) -> @ffi.Js =
  #| (load) => ({ try: () => Promise.resolve().then(load), catch: (e) => e })

///|
extern "js" fn ffi_solid_use_atom_value(
  hooks : @ffi.Js,
  atom : () -> @ffi.Js,
) -> () -> @ffi.Js =
  #| (h, atom) => h.useAtomValue(atom)

///|
extern "js" fn ffi_solid_use_atom(
  hooks : @ffi.Js,
  atom : () -> @ffi.Js,
) -> @ffi.Js =
  #| (h, atom) => h.useAtom(atom)

///|
extern "js" fn ffi_solid_pair_0(p : @ffi.Js) -> () -> @ffi.Js =
  #| (p) => p[0]

///|
extern "js" fn ffi_solid_pair_1_safe(p : @ffi.Js) -> (@ffi.Js) -> Unit =
  #| (p) => {
  #|   const raw = p[1];
  #|   return (w) => raw(typeof w === "function" ? () => w : w);
  #| }

///|
extern "js" fn ffi_solid_use_atom_set_safe(
  hooks : @ffi.Js,
  atom : () -> @ffi.Js,
) -> (@ffi.Js) -> Unit =
  #| (h, atom) => {
  #|   const raw = h.useAtomSet(atom);
  #|   return (w) => raw(typeof w === "function" ? () => w : w);
  #| }

///|
extern "js" fn ffi_solid_use_atom_mount(
  hooks : @ffi.Js,
  atom : () -> @ffi.Js,
) -> Unit =
  #| (h, atom) => { h.useAtomMount(atom); }

///|
extern "js" fn ffi_solid_use_atom_refresh(
  hooks : @ffi.Js,
  atom : () -> @ffi.Js,
) -> () -> Unit =
  #| (h, atom) => h.useAtomRefresh(atom)

///|
extern "js" fn ffi_solid_use_atom_subscribe(
  hooks : @ffi.Js,
  atom : () -> @ffi.Js,
  on_change : @ffi.Js,
  immediate : @ffi.Js,
) -> Unit =
  #| (h, atom, f, immediate) => { h.useAtomSubscribe(atom, f, immediate === undefined ? undefined : { immediate }); }

///|
extern "js" fn ffi_solid_use_atom_ref(
  hooks : @ffi.Js,
  ref_ : () -> @ffi.Js,
) -> () -> @ffi.Js =
  #| (h, r) => h.useAtomRef(r)

///|
/// Dynamically load `@effect/atom-solid/Hooks` once at startup so Solid
/// components can call hooks synchronously.
///
/// - **Extension**: Lazy peer loader for synchronous Solid hooks in `opraying/effect/AtomSolid`.
pub fn[R] load_hooks() -> @Effect.Effect[SolidHooks, @Effect.UpstreamError, R] {
  let raw : @Effect.Effect[SolidHooks, @Effect.RawError, R] = @Effect.unsafe_from_js(
    ffi_solid_try_promise_opts(ffi_solid_try_opts(ffi_solid_hooks_load)),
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
/// Synchronously subscribe to an atom accessor and return a reactive getter `() -> A`.
///
/// - **Extension**: Synchronous Solid hook in `opraying/effect/AtomSolid`.
pub fn[A, W] SolidHooks::use_atom_value(
  self : SolidHooks,
  atom : () -> @Atom.Atom[A, W],
) -> () -> A {
  let getter = ffi_solid_use_atom_value(@ffi.js(self), fn() { @ffi.js(atom()) })
  fn() { getter().cast() }
}

///|
/// Synchronously return `(getter, setter)` for a writable atom accessor
/// (function-value safe).
///
/// - **Extension**: Synchronous Solid hook in `opraying/effect/AtomSolid`.
pub fn[A, W] SolidHooks::use_atom(
  self : SolidHooks,
  atom : () -> @Atom.Atom[A, W],
) -> (() -> A, (W) -> Unit) {
  let pair = ffi_solid_use_atom(@ffi.js(self), fn() { @ffi.js(atom()) })
  let getter = ffi_solid_pair_0(pair)
  let setter : (W) -> Unit = @ffi.js(ffi_solid_pair_1_safe(pair)).cast()
  (fn() { getter().cast() }, setter)
}

///|
/// Synchronously obtain a function-value-safe setter `(W) -> Unit` for a
/// writable atom accessor.
///
/// - **Extension**: Synchronous Solid hook in `opraying/effect/AtomSolid`.
pub fn[A, W] SolidHooks::use_atom_set(
  self : SolidHooks,
  atom : () -> @Atom.Atom[A, W],
) -> (W) -> Unit {
  @ffi.js(ffi_solid_use_atom_set_safe(@ffi.js(self), fn() { @ffi.js(atom()) })).cast()
}

///|
/// Synchronously mount an atom for the lifetime of the Solid owner.
///
/// - **Extension**: Synchronous Solid hook in `opraying/effect/AtomSolid`.
pub fn[A, W] SolidHooks::use_atom_mount(
  self : SolidHooks,
  atom : () -> @Atom.Atom[A, W],
) -> Unit {
  ffi_solid_use_atom_mount(@ffi.js(self), fn() { @ffi.js(atom()) })
}

///|
/// Synchronously obtain a refresh trigger `() -> Unit` for `atom`.
///
/// - **Extension**: Synchronous Solid hook in `opraying/effect/AtomSolid`.
pub fn[A, W] SolidHooks::use_atom_refresh(
  self : SolidHooks,
  atom : () -> @Atom.Atom[A, W],
) -> () -> Unit {
  ffi_solid_use_atom_refresh(@ffi.js(self), fn() { @ffi.js(atom()) })
}

///|
/// Synchronously subscribe a callback to changes of `atom`.
///
/// - **Extension**: Synchronous Solid hook in `opraying/effect/AtomSolid`.
pub fn[A, W] SolidHooks::use_atom_subscribe(
  self : SolidHooks,
  atom : () -> @Atom.Atom[A, W],
  on_change : (A) -> Unit,
  immediate? : Bool,
) -> Unit {
  let imm = match immediate {
    Some(b) => @ffi.js(b)
    None => @ffi.ffi_undefined()
  }
  ffi_solid_use_atom_subscribe(
    @ffi.js(self),
    fn() { @ffi.js(atom()) },
    @ffi.js(on_change),
    imm,
  )
}

///|
/// Synchronously obtain a reactive getter `() -> A` for an `@Atom.AtomRef[A]`.
///
/// - **Extension**: Synchronous Solid hook in `opraying/effect/AtomSolid`.
pub fn[A] SolidHooks::use_atom_ref(
  self : SolidHooks,
  ref_ : () -> @Atom.AtomRef[A],
) -> () -> A {
  let getter = ffi_solid_use_atom_ref(@ffi.js(self), fn() { @ffi.js(ref_()) })
  fn() { getter().cast() }
}

///|
/// Solid `Context<AtomRegistry>` handle exported by `@effect/atom-solid/RegistryContext.RegistryContext`.
#external
pub type SolidRegistryContext

///|
/// Solid `Provider` component for `SolidRegistryContext`.
#external
pub type SolidContextProvider

///|
/// Dynamically load `@effect/atom-solid/RegistryContext.RegistryContext`.
///
/// - **Upstream**: `@effect/atom-solid/RegistryContext.RegistryContext`
pub fn[R] registry_context() -> @Effect.Effect[
  SolidRegistryContext,
  @Effect.UpstreamError,
  R,
] {
  let raw : @Effect.Effect[SolidRegistryContext, @Effect.RawError, R] = @Effect.unsafe_from_js(
    ffi_solid_try_promise_opts(
      ffi_solid_try_opts(ffi_curated_solid_import_registry_context),
    ),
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
/// Return the default `@Atom.Registry` stored in `SolidRegistryContext`.
///
/// - **Extension**: Solid Context default registry accessor in `opraying/effect/AtomSolid`.
pub fn SolidRegistryContext::default_value(
  self : SolidRegistryContext,
) -> @Atom.Registry {
  ffi_curated_solid_ctx_default_value(@ffi.js(self)).cast()
}

///|
/// Return the `Provider` component of `SolidRegistryContext`.
///
/// - **Extension**: Solid Context `Provider` accessor in `opraying/effect/AtomSolid`.
pub fn SolidRegistryContext::provider(
  self : SolidRegistryContext,
) -> SolidContextProvider {
  ffi_curated_solid_ctx_provider(@ffi.js(self)).cast()
}
