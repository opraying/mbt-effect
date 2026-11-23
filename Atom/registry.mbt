///|
/// `AtomRegistry`: where the values of atoms live. One per application (or
/// per window, per test).
#external
pub type Registry

///|
/// `schedule_task` is how the registry defers work (removing unobserved
/// atoms, batching): pass the host's frame or task queue. Without it the
/// registry uses the scheduler of Effect.
pub fn Registry::make(schedule_task? : (() -> Unit) -> Unit) -> Registry {
  let options = match schedule_task {
    Some(schedule) => ffi_schedule_options(schedule)
    None => ffi_no_options()
  }
  ffi_registry_make(options).cast()
}

///|
pub fn[A, W] Registry::get(self : Registry, atom : Atom[A, W]) -> A {
  ffi_reg_get(@ffi.js(self), @ffi.js(atom)).cast()
}

///|
pub fn[A, W] Registry::set(
  self : Registry,
  atom : Atom[A, W],
  value : W,
) -> Unit {
  ffi_reg_set(@ffi.js(self), @ffi.js(atom), @ffi.js(value))
}

///|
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
pub fn batch(f : () -> Unit) -> Unit {
  ffi_batch(f)
}

///|
/// Call `f` on every change (with `immediate`, also now). Returns the
/// function that ends the subscription.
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
pub fn[A, W] Registry::mount(self : Registry, atom : Atom[A, W]) -> () -> Unit {
  ffi_reg_mount(@ffi.js(self), @ffi.js(atom))
}

///|
/// Recompute an atom (re-run its effect).
pub fn[A, W] Registry::refresh(self : Registry, atom : Atom[A, W]) -> Unit {
  ffi_reg_refresh(@ffi.js(self), @ffi.js(atom))
}

///|
/// Drop every value.
pub fn Registry::reset(self : Registry) -> Unit {
  ffi_reg_reset(@ffi.js(self))
}

///|
/// Drop every value and interrupt what runs. The registry is unusable after.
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
pub fn[E, R : HasRegistry] registry() -> @Effect.Effect[Registry, E, R] {
  @Effect.service(HasRegistry::registry_cap)
}

///|
/// `AtomRegistry.layer`: a fresh registry, disposed with the layer.
pub fn[E, RIn] registry_layer() -> @Effect.Layer[
  @Effect.Provided[Registry],
  E,
  RIn,
] {
  @Effect.unsafe_layer_from_js(ffi_registry_layer_options(ffi_no_options()))
}
