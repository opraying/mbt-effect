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
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Effect`.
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
/// Close a `Provided[Scope]` directly without `ScopeOnly` (symmetric with
/// `Effect::provide_one`).
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Effect`.
pub fn[A, E, R0] Effect::scoped_one(
  self : Effect[A, E, Provided[Scope]],
) -> Effect[A, E, R0] {
  @ffi.ffi_scoped(@ffi.js(self)).cast()
}

///|
/// `Effect.acquireRelease`: `release` runs when the enclosing scope closes,
/// also when the fiber is interrupted. Needing `HasScope` makes a missing
/// `scoped` a compile error.
///
/// - **Upstream**: `effect/Effect.acquireRelease`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#acquireRelease
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L14099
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
///
/// - **Upstream**: `effect/Scope.addFinalizer`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Scope#addFinalizer
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Scope.ts#L475
pub fn[E, R : HasScope] add_finalizer(
  finalizer : Effect[Unit, NoError, R],
) -> Effect[Unit, E, R] {
  let _cap : (R) -> Provided[Scope] = HasScope::scope_cap
  @ffi.ffi_add_finalizer(fn(_) { @ffi.js(finalizer) }).cast()
}

///|
/// `Effect.scoped` for an effect that needs only a `Scope`.
///
/// - **Upstream**: `effect/Scope.use`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Scope#use
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Scope.ts#L652
pub fn[A, E, R0] Effect::scoped(
  self : Effect[A, E, ScopeOnly],
) -> Effect[A, E, R0] {
  @ffi.ffi_scoped(@ffi.js(self)).cast()
}

///|
/// `Effect::scoped` as a function, for pipelines and for wrapping a `gen`
/// block: `@Effect.scoped(@Effect.gen(g => ...))`.
///
/// - **Upstream**: `effect/Scope.use`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Scope#use
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Scope.ts#L652
pub fn[A, E, R0] scoped(effect : Effect[A, E, ScopeOnly]) -> Effect[A, E, R0] {
  effect.scoped()
}

///|
/// Generic environment wrapper adding an open `Scope` onto any inner capability bundle `R`.
/// Downstream capability packages (`FileSystem`, `Path`, `Process`, `Providers`) forward their
/// `Has*` traits through `WithScope[R]`, eliminating per-call-site boilerplate scope structs.
///
/// - **Extension**: MoonBit idiomatic scope-composition helper in `opraying/effect/Effect`.
pub(all) struct WithScope[R] {
  inner : R
  scope : Provided[Scope]
}

///|
pub impl[R] HasScope for WithScope[R] with fn scope_cap(self) {
  self.scope
}

///|
pub extend WithScope with HasScope::{scope_cap}

///|
/// `Effect.scoped` that keeps the other requirements: `proof` builds the
/// inner environment `R` from the remaining environment `R2` and the scope.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Effect`.
pub fn[A, E, R, R2] Effect::scoped_some(
  self : Effect[A, E, R],
  proof : (R2, Provided[Scope]) -> R,
) -> Effect[A, E, R2] {
  ignore(proof)
  @ffi.ffi_scoped(@ffi.js(self)).cast()
}

///|
/// Close the `Scope` on an `Effect[A, E, WithScope[R]]`, leaving all remaining
/// capabilities in `R` intact without needing a custom wrapper struct.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Effect`.
pub fn[A, E, R] Effect::scoped_with_env(
  self : Effect[A, E, WithScope[R]],
) -> Effect[A, E, R] {
  self.scoped_some(fn(inner, scope) { WithScope::{ inner, scope, } })
}

///|
/// Fork `self` into a fiber attached to the enclosing `Scope` (`Effect.forkScoped`).
/// When the enclosing `Scope` closes (on completion, failure, or interruption), the
/// forked fiber is automatically interrupted — guaranteeing zero leaked background fibers.
///
/// - **Upstream**: `effect/Effect.forkScoped`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#forkScoped
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L19111
pub fn[A, E, E2, R : HasScope] Effect::fork_scoped(
  self : Effect[A, E, R],
) -> Effect[Fiber[A, E], E2, R] {
  let _cap : (R) -> Provided[Scope] = HasScope::scope_cap
  @ffi.ffi_fork_scoped(@ffi.js(self)).cast()
}
