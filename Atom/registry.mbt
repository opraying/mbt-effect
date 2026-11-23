///|
/// `AtomRegistry`: where the values of atoms live. One per application (or
/// per window, per test).
#external
pub type Registry

///|
/// `schedule_task` is how the registry defers work (removing unobserved
/// atoms, batching): pass the host's frame or task queue. Without it the
/// registry uses the scheduler of Effect.
///
/// - **Upstream**: `effect/reactivity/AtomRegistry.make`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/reactivity/AtomRegistry#make
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/reactivity/AtomRegistry.ts#L133
pub fn Registry::make(schedule_task? : (() -> Unit) -> Unit) -> Registry {
  let options = match schedule_task {
    Some(schedule) => ffi_schedule_options(schedule)
    None => ffi_no_options()
  }
  ffi_registry_make(options).cast()
}

///|
/// - **Upstream**: `effect/reactivity/AtomRegistry.AtomRegistry.get`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/reactivity/AtomRegistry#AtomRegistry
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/reactivity/AtomRegistry.ts#L77
pub fn[A, W] Registry::get(self : Registry, atom : Atom[A, W]) -> A {
  ffi_reg_get(@ffi.js(self), @ffi.js(atom)).cast()
}

///|
/// - **Upstream**: `effect/reactivity/AtomRegistry.AtomRegistry.set`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/reactivity/AtomRegistry#AtomRegistry
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/reactivity/AtomRegistry.ts#L80
pub fn[A, W] Registry::set(
  self : Registry,
  atom : Atom[A, W],
  value : W,
) -> Unit {
  ffi_reg_set(@ffi.js(self), @ffi.js(atom), @ffi.js(value))
}

///|
/// - **Upstream**: `effect/reactivity/AtomRegistry.AtomRegistry.update`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/reactivity/AtomRegistry#AtomRegistry
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/reactivity/AtomRegistry.ts#L84
pub fn[A] Registry::update(
  self : Registry,
  atom : Atom[A, A],
  f : (A) -> A,
) -> Unit {
  ffi_reg_update(@ffi.js(self), @ffi.js(atom), fn(a) { @ffi.js(f(a.cast())) })
}

///|
/// `Atom.batch`: the writes made by `f` are seen together. Subscribers
/// and derived atoms run once, after `f`, with every new value.
///
/// Use it also for one write when a derived atom reads the written atom
/// along two paths (`summary` reads `notes` and `visible`, `visible`
/// reads `notes`): outside a batch the registry recomputes dependents one
/// by one, and `summary` would run once with the old `visible`.
///
/// - **Upstream**: `effect/reactivity/Atom.batch`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/reactivity/Atom#batch
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/reactivity/Atom.ts#L2755
pub fn batch(f : () -> Unit) -> Unit {
  ffi_batch(f)
}

///|
/// Call `f` on every change (with `immediate`, also now). Returns the
/// function that ends the subscription.
///
/// - **Upstream**: `effect/reactivity/AtomRegistry.AtomRegistry.subscribe`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/reactivity/AtomRegistry#AtomRegistry
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/reactivity/AtomRegistry.ts#L85
pub fn[A, W] Registry::subscribe(
  self : Registry,
  atom : Atom[A, W],
  f : (A) -> Unit,
  immediate~ : Bool = false,
) -> () -> Unit {
  ffi_reg_subscribe(
    @ffi.js(self),
    @ffi.js(atom),
    fn(a) { f(a.cast()) },
    immediate,
  )
}

///|
/// Keep an atom alive (and its effect running) until the returned function
/// is called.
///
/// - **Upstream**: `effect/reactivity/AtomRegistry.AtomRegistry.mount`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/reactivity/AtomRegistry#AtomRegistry
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/reactivity/AtomRegistry.ts#L78
pub fn[A, W] Registry::mount(self : Registry, atom : Atom[A, W]) -> () -> Unit {
  ffi_reg_mount(@ffi.js(self), @ffi.js(atom))
}

///|
/// Recompute an atom (re-run its effect).
///
/// - **Upstream**: `effect/reactivity/AtomRegistry.AtomRegistry.refresh`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/reactivity/AtomRegistry#AtomRegistry
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/reactivity/AtomRegistry.ts#L79
pub fn[A, W] Registry::refresh(self : Registry, atom : Atom[A, W]) -> Unit {
  ffi_reg_refresh(@ffi.js(self), @ffi.js(atom))
}

///|
/// Drop every value.
///
/// - **Upstream**: `effect/reactivity/AtomRegistry.AtomRegistry.reset`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/reactivity/AtomRegistry#AtomRegistry
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/reactivity/AtomRegistry.ts#L88
pub fn Registry::reset(self : Registry) -> Unit {
  ffi_reg_reset(@ffi.js(self))
}

///|
/// Drop every value and interrupt what runs. The registry is unusable after.
///
/// - **Upstream**: `effect/reactivity/AtomRegistry.AtomRegistry.dispose`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/reactivity/AtomRegistry#AtomRegistry
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/reactivity/AtomRegistry.ts#L89
pub fn Registry::dispose(self : Registry) -> Unit {
  ffi_reg_dispose(@ffi.js(self))
}

///|
/// The registry is the Effect service `AtomRegistry`: its key is found by
/// its id, so no constant of the module is read.
pub impl @Effect.ServiceTag for Registry with fn service_id() {
  "~effect/reactivity/AtomRegistry"
}

///|
pub extend Registry with @Effect.ServiceTag::{service_id}

///|
pub(open) trait HasRegistry {
  fn registry_cap(Self) -> @Effect.Provided[Registry]
}

///|
pub impl HasRegistry for @Effect.Provided[Registry] with fn registry_cap(self) {
  self
}

///|
/// The registry of the surrounding environment.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Atom`.
pub fn[E, R : HasRegistry] registry() -> @Effect.Effect[Registry, E, R] {
  @Effect.service(HasRegistry::registry_cap)
}

///|
/// `AtomRegistry.layer`: a fresh registry, disposed with the layer.
///
/// - **Upstream**: `effect/reactivity/AtomRegistry.layerOptions`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/reactivity/AtomRegistry#layerOptions
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/reactivity/AtomRegistry.ts#L174
pub fn[E, RIn] registry_layer() -> @Effect.Layer[
  @Effect.Provided[Registry],
  E,
  RIn,
] {
  @Effect.unsafe_layer_from_js(ffi_registry_layer_options(ffi_no_options()))
}
