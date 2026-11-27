// Curated synchronous, properly typed React hooks for @effect/atom-react.
// Avoids wrapping synchronous render-time hooks in Effect, avoids the
// R-parameter collision, safely wraps function-valued atom writes via
// `setter(() => w)`, and preserves referential stability for setters and
// subscribe callbacks across React renders.

///|
/// Preloaded handle to `@effect/atom-react/Hooks`.
#external
pub type ReactHooks

///|
extern "js" fn ffi_react_hooks_load() -> @ffi.Js =
  #| () => import("@effect/atom-react/Hooks")

///|
#module("effect/Effect")
extern "js" fn ffi_react_try_promise_opts(opts : @ffi.Js) -> @ffi.Js = "tryPromise"

///|
extern "js" fn ffi_react_try_opts(load : () -> @ffi.Js) -> @ffi.Js =
  #| (load) => ({ try: () => Promise.resolve().then(load), catch: (e) => e })

///|
extern "js" fn ffi_react_use_atom_value(
  hooks : @ffi.Js,
  atom : @ffi.Js,
) -> @ffi.Js =
  #| (h, atom) => h.useAtomValue(atom)

///|
extern "js" fn ffi_react_use_atom(hooks : @ffi.Js, atom : @ffi.Js) -> @ffi.Js =
  #| (h, atom) => h.useAtom(atom)

///|
extern "js" fn ffi_react_pair_0(p : @ffi.Js) -> @ffi.Js =
  #| (p) => p[0]

///|
extern "js" fn ffi_react_pair_1_safe(p : @ffi.Js) -> (@ffi.Js) -> Unit =
  #| (p) => {
  #|   const raw = p[1];
  #|   const sym = Symbol.for("opraying.effect.atomSetterCache");
  #|   const cache = (globalThis[sym] ||= new WeakMap());
  #|   let wrapped = cache.get(raw);
  #|   if (!wrapped) {
  #|     wrapped = (w) => raw(typeof w === "function" ? () => w : w);
  #|     cache.set(raw, wrapped);
  #|   }
  #|   return wrapped;
  #| }

///|
extern "js" fn ffi_react_use_atom_set_safe(
  hooks : @ffi.Js,
  atom : @ffi.Js,
) -> (@ffi.Js) -> Unit =
  #| (h, atom) => {
  #|   const raw = h.useAtomSet(atom);
  #|   const sym = Symbol.for("opraying.effect.atomSetterCache");
  #|   const cache = (globalThis[sym] ||= new WeakMap());
  #|   let wrapped = cache.get(raw);
  #|   if (!wrapped) {
  #|     wrapped = (w) => raw(typeof w === "function" ? () => w : w);
  #|     cache.set(raw, wrapped);
  #|   }
  #|   return wrapped;
  #| }

///|
extern "js" fn ffi_react_use_atom_mount(
  hooks : @ffi.Js,
  atom : @ffi.Js,
) -> Unit =
  #| (h, atom) => { h.useAtomMount(atom); }

///|
extern "js" fn ffi_react_use_atom_refresh(
  hooks : @ffi.Js,
  atom : @ffi.Js,
) -> () -> Unit =
  #| (h, atom) => h.useAtomRefresh(atom)

///|
extern "js" fn ffi_react_use_atom_subscribe(
  hooks : @ffi.Js,
  atom : @ffi.Js,
  on_change : @ffi.Js,
  immediate : @ffi.Js,
) -> Unit =
  #| (h, atom, f, immediate) => { h.useAtomSubscribe(atom, f, immediate === undefined ? undefined : { immediate }); }

///|
extern "js" fn ffi_react_use_atom_ref(
  hooks : @ffi.Js,
  ref_ : @ffi.Js,
) -> @ffi.Js =
  #| (h, r) => h.useAtomRef(r)

///|
/// Dynamically load `@effect/atom-react/Hooks` once at startup so React
/// components can call hooks synchronously during render.
///
/// - **Extension**: Lazy peer loader for synchronous React hooks in `opraying/effect/AtomReact`.
pub fn[R] load_hooks() -> @Effect.Effect[ReactHooks, @Effect.UpstreamError, R] {
  let raw : @Effect.Effect[ReactHooks, @Effect.RawError, R] = @Effect.unsafe_from_js(
    ffi_react_try_promise_opts(ffi_react_try_opts(ffi_react_hooks_load)),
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
/// Synchronously subscribe to an `@Atom.Atom[A, W]` and return its current value `A`.
///
/// - **Extension**: Synchronous React hook in `opraying/effect/AtomReact`.
pub fn[A, W] ReactHooks::use_atom_value(
  self : ReactHooks,
  atom : @Atom.Atom[A, W],
) -> A {
  ffi_react_use_atom_value(@ffi.js(self), @ffi.js(atom)).cast()
}

///|
/// Synchronously read and obtain a referentially stable, function-value-safe
/// setter `(W) -> Unit` for a writable atom.
///
/// - **Extension**: Synchronous React hook in `opraying/effect/AtomReact`.
pub fn[A, W] ReactHooks::use_atom(
  self : ReactHooks,
  atom : @Atom.Atom[A, W],
) -> (A, (W) -> Unit) {
  let pair = ffi_react_use_atom(@ffi.js(self), @ffi.js(atom))
  let setter : (W) -> Unit = @ffi.js(ffi_react_pair_1_safe(pair)).cast()
  (ffi_react_pair_0(pair).cast(), setter)
}

///|
/// Synchronously obtain a referentially stable, function-value-safe setter
/// `(W) -> Unit` for a writable atom.
///
/// - **Extension**: Synchronous React hook in `opraying/effect/AtomReact`.
pub fn[A, W] ReactHooks::use_atom_set(
  self : ReactHooks,
  atom : @Atom.Atom[A, W],
) -> (W) -> Unit {
  @ffi.js(ffi_react_use_atom_set_safe(@ffi.js(self), @ffi.js(atom))).cast()
}

///|
/// Synchronously mount an atom for the lifetime of the React component.
///
/// - **Extension**: Synchronous React hook in `opraying/effect/AtomReact`.
pub fn[A, W] ReactHooks::use_atom_mount(
  self : ReactHooks,
  atom : @Atom.Atom[A, W],
) -> Unit {
  ffi_react_use_atom_mount(@ffi.js(self), @ffi.js(atom))
}

///|
/// Synchronously obtain a refresh trigger `() -> Unit` for `atom`.
///
/// - **Extension**: Synchronous React hook in `opraying/effect/AtomReact`.
pub fn[A, W] ReactHooks::use_atom_refresh(
  self : ReactHooks,
  atom : @Atom.Atom[A, W],
) -> () -> Unit {
  ffi_react_use_atom_refresh(@ffi.js(self), @ffi.js(atom))
}

///|
/// Synchronously subscribe a callback to changes of `atom` without allocating a
/// wrapper closure (preserving callback referential identity across renders).
///
/// - **Extension**: Synchronous React hook in `opraying/effect/AtomReact`.
pub fn[A, W] ReactHooks::use_atom_subscribe(
  self : ReactHooks,
  atom : @Atom.Atom[A, W],
  on_change : (A) -> Unit,
  immediate? : Bool,
) -> Unit {
  let imm = match immediate {
    Some(b) => @ffi.js(b)
    None => @ffi.ffi_undefined()
  }
  ffi_react_use_atom_subscribe(
    @ffi.js(self),
    @ffi.js(atom),
    @ffi.js(on_change),
    imm,
  )
}

///|
/// Synchronously read the current value of an `@Atom.AtomRef[A]`.
///
/// - **Extension**: Synchronous React hook in `opraying/effect/AtomReact`.
pub fn[A] ReactHooks::use_atom_ref(
  self : ReactHooks,
  ref_ : @Atom.AtomRef[A],
) -> A {
  ffi_react_use_atom_ref(@ffi.js(self), @ffi.js(ref_)).cast()
}

///|
/// React `Context<AtomRegistry>` handle exported by `@effect/atom-react/RegistryContext.RegistryContext`.
#external
pub type ReactRegistryContext

///|
/// Dynamically load `@effect/atom-react/RegistryContext.RegistryContext`.
///
/// - **Upstream**: `@effect/atom-react/RegistryContext.RegistryContext`
pub fn[R] registry_context() -> @Effect.Effect[
  ReactRegistryContext,
  @Effect.UpstreamError,
  R,
] {
  let raw : @Effect.Effect[ReactRegistryContext, @Effect.RawError, R] = @Effect.unsafe_from_js(
    ffi_react_try_promise_opts(
      ffi_react_try_opts(ffi_curated_react_import_registry_context),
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
/// Return the `Provider` component of a `ReactRegistryContext`.
///
/// - **Extension**: React Context `Provider` accessor in `opraying/effect/AtomReact`.
pub fn ReactRegistryContext::provider(
  self : ReactRegistryContext,
) -> @Schema.Unknown {
  ffi_curated_react_ctx_provider(@ffi.js(self)).cast()
}

///|
/// Return the default `@Atom.Registry` associated with `ReactRegistryContext` if present.
///
/// - **Extension**: React Context default registry accessor in `opraying/effect/AtomReact`.
pub fn ReactRegistryContext::default_value(
  self : ReactRegistryContext,
) -> @Atom.Registry? {
  let val = ffi_curated_react_ctx_default_value(@ffi.js(self))
  if @ffi.ffi_is_nullish(val) {
    None
  } else {
    Some(val.cast())
  }
}

///|
/// Create a React `HydrationBoundary` element that hydrates dehydrated atom
/// state into the nearest `RegistryContext` (`@effect/atom-react/ReactHydration.HydrationBoundary`).
///
/// - **Upstream**: `@effect/atom-react/ReactHydration.HydrationBoundary`
pub fn[R] react_hydration_hydration_boundary(
  state? : ArrayView[@Atom.DehydratedAtom],
  children? : @Schema.Unknown,
) -> @Effect.Effect[FunctionComponentElement, @Effect.UpstreamError, R] {
  let state_js = match state {
    Some(items) => {
      let arr = FixedArray::makei(items.length(), fn(i) { @ffi.js(items[i]) })
      @ffi.js(arr)
    }
    None => @ffi.ffi_undefined()
  }
  let children_js = match children {
    Some(c) => @ffi.js(c)
    None => @ffi.ffi_undefined()
  }
  let raw : @Effect.Effect[FunctionComponentElement, @Effect.RawError, R] = @Effect.unsafe_from_js(
    ffi_react_try_promise_opts(
      ffi_react_try_opts(
        ffi_curated_react_hydration_boundary(state_js, children_js),
      ),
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
