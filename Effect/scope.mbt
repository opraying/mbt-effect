///|
/// The `Scope` service of Effect: finalizers registered in it run when the
/// scope closes (success, failure or interruption).
#external
pub type Scope

///|
pub impl ServiceTag for Scope with fn service_id() {
  "effect/Scope"
}

///|
pub extend Scope with ServiceTag::{service_id}

///|
/// The capability of an environment that has an open `Scope`.
pub(open) trait HasScope {
  fn scope_cap(Self) -> Provided[Scope]
}

///|
/// An environment with nothing but a `Scope`: `Effect<_, _, Scope>`.
pub struct ScopeOnly {
  scope : Provided[Scope]
}

///|
/// The proof for `provide`-style functions: `(Provided[Scope]) -> ScopeOnly`.
pub fn ScopeOnly::new(scope : Provided[Scope]) -> ScopeOnly {
  { scope, }
}

///|
pub impl HasScope for ScopeOnly with fn scope_cap(self) {
  self.scope
}

///|
pub extend ScopeOnly with HasScope::{scope_cap}

///|
pub impl HasScope for Provided[Scope] with fn scope_cap(self) {
  self
}

///|
pub extend Provided with HasScope::{scope_cap}

///|
/// Close a `Provided[Scope]` directly without `ScopeOnly`.
pub fn[A, E, R0] Effect::scoped_1(
  self : Effect[A, E, Provided[Scope]],
) -> Effect[A, E, R0] {
  @ffi.ffi_scoped(@ffi.js(self)).cast()
}

///|
/// `Effect.acquireRelease`: `release` runs when the enclosing scope closes,
/// also when the fiber is interrupted. Needing `HasScope` makes a missing
/// `scoped` a compile error.
pub fn[A, E, R : HasScope] acquire_release(
  acquire : Effect[A, E, R],
  release : (A) -> Effect[Unit, NoError, R],
) -> Effect[A, E, R] {
  let _cap : (R) -> Provided[Scope] = HasScope::scope_cap
  @ffi.ffi_acquire_release(@ffi.js(acquire), fn(a) {
    @ffi.js(release(a.cast()))
  }).cast()
}

///|
/// `Effect.addFinalizer`: run `finalizer` when the enclosing scope closes.
pub fn[E, R : HasScope] add_finalizer(
  finalizer : Effect[Unit, NoError, R],
) -> Effect[Unit, E, R] {
  let _cap : (R) -> Provided[Scope] = HasScope::scope_cap
  @ffi.ffi_add_finalizer(fn(_) { @ffi.js(finalizer) }).cast()
}

///|
/// `Effect.scoped` for an effect that needs only a `Scope`.
pub fn[A, E, R0] Effect::scoped(
  self : Effect[A, E, ScopeOnly],
) -> Effect[A, E, R0] {
  @ffi.ffi_scoped(@ffi.js(self)).cast()
}

///|
/// `Effect::scoped` as a function, for pipelines and for wrapping a `gen`
/// block: `@Effect.scoped(@Effect.gen(g => ...))`.
pub fn[A, E, R0] scoped(effect : Effect[A, E, ScopeOnly]) -> Effect[A, E, R0] {
  effect.scoped()
}

///|
/// `Effect.scoped` that keeps the other requirements: `proof` builds the
/// inner environment `R` from the remaining environment `R2` and the scope.
pub fn[A, E, R, R2] Effect::scoped_some(
  self : Effect[A, E, R],
  proof : (R2, Provided[Scope]) -> R,
) -> Effect[A, E, R2] {
  ignore(proof)
  @ffi.ffi_scoped(@ffi.js(self)).cast()
}
