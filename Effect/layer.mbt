///|
/// `Layer<ROut, E, RIn>` of Effect. `ROut` is a bundle of `Provided[S]`
/// proofs (what the layer puts into the context), `RIn` what building it
/// needs.
#external
pub type Layer[ROut, E, RIn]

///|
/// View a JavaScript value as a layer. Unchecked: how a binding states the
/// type of a `Layer` produced by TypeScript code.
pub fn[V, ROut, E, RIn] unsafe_layer_from_js(value : V) -> Layer[ROut, E, RIn] = "%identity"

///|
/// `Layer.succeed(key, value)`.
pub fn[S : ServiceTag, E, RIn] Layer::succeed(
  value : S,
) -> Layer[Provided[S], E, RIn] {
  @ffi.ffi_layer_succeed(
    @ffi.ffi_service_key_cached(S::service_id()),
    @ffi.js(value),
  ).cast()
}

///|
/// `Layer.effect(key, build)`: the service is built once per layer build.
pub fn[S : ServiceTag, E, RIn] Layer::effect(
  build : Effect[S, E, RIn],
) -> Layer[Provided[S], E, RIn] {
  @ffi.ffi_layer_effect(
    @ffi.ffi_service_key_cached(S::service_id()),
    @ffi.js(build),
  ).cast()
}

///|
/// `Layer.effect` for a build that acquires resources: the layer owns the
/// `Scope`, so `proof` discharges it from the build's environment `R`.
pub fn[S : ServiceTag, E, R, RIn] Layer::scoped(
  build : Effect[S, E, R],
  proof : (RIn, Provided[Scope]) -> R,
) -> Layer[Provided[S], E, RIn] {
  ignore(proof)
  @ffi.ffi_layer_effect(
    @ffi.ffi_service_key_cached(S::service_id()),
    @ffi.js(build),
  ).cast()
}

///|
/// `Layer::scoped` when `build` requires only `Scope` (`Provided[Scope]`),
/// needing no proof closure.
pub fn[S : ServiceTag, E, RIn] Layer::scoped_1(
  build : Effect[S, E, Provided[Scope]],
) -> Layer[Provided[S], E, RIn] {
  @ffi.ffi_layer_effect(
    @ffi.ffi_service_key_cached(S::service_id()),
    @ffi.js(build),
  ).cast()
}

///|
/// Re-type what a layer provides: `proof` builds the environment `ROut`
/// from the proofs the layer really provides. Identity at run time.
pub fn[A, ROut, E, RIn] Layer::prove(
  self : Layer[A, E, RIn],
  proof : (A) -> ROut,
) -> Layer[ROut, E, RIn] {
  ignore(proof)
  @ffi.js(self).cast()
}

///|
/// `Layer.mergeAll(a, b)`; `proof` builds the combined environment.
pub fn[A, B, ROut, E, RIn] Layer::merge2(
  a : Layer[A, E, RIn],
  b : Layer[B, E, RIn],
  proof : (A, B) -> ROut,
) -> Layer[ROut, E, RIn] {
  ignore(proof)
  @ffi.ffi_layer_merge2(@ffi.js(a), @ffi.js(b)).cast()
}

///|
/// `Layer.mergeAll(a, b, c)`.
pub fn[A, B, C, ROut, E, RIn] Layer::merge3(
  a : Layer[A, E, RIn],
  b : Layer[B, E, RIn],
  c : Layer[C, E, RIn],
  proof : (A, B, C) -> ROut,
) -> Layer[ROut, E, RIn] {
  ignore(proof)
  @ffi.ffi_layer_merge3(@ffi.js(a), @ffi.js(b), @ffi.js(c)).cast()
}

///|
/// `Layer.mergeAll(a, b, c, d)`.
pub fn[A, B, C, D, ROut, E, RIn] Layer::merge4(
  a : Layer[A, E, RIn],
  b : Layer[B, E, RIn],
  c : Layer[C, E, RIn],
  d : Layer[D, E, RIn],
  proof : (A, B, C, D) -> ROut,
) -> Layer[ROut, E, RIn] {
  ignore(proof)
  @ffi.ffi_layer_merge4(@ffi.js(a), @ffi.js(b), @ffi.js(c), @ffi.js(d)).cast()
}

///|
/// `Layer.mergeAll(a, b, c, d, e)`.
pub fn[A, B, C, D, F, ROut, E, RIn] Layer::merge5(
  a : Layer[A, E, RIn],
  b : Layer[B, E, RIn],
  c : Layer[C, E, RIn],
  d : Layer[D, E, RIn],
  f : Layer[F, E, RIn],
  proof : (A, B, C, D, F) -> ROut,
) -> Layer[ROut, E, RIn] {
  ignore(proof)
  @ffi.ffi_layer_merge5(
    @ffi.js(a),
    @ffi.js(b),
    @ffi.js(c),
    @ffi.js(d),
    @ffi.js(f),
  ).cast()
}

///|
/// A layer that overrides a `Context.Reference` without adding a required
/// service proof (`ROut` is `NoEnv`).
pub fn[S : ReferenceTag, E, RIn] Layer::reference(
  value : S,
) -> Layer[NoEnv, E, RIn] {
  @ffi.ffi_layer_succeed(
    @ffi.ffi_reference_key_cached(S::reference_id(), fn() {
      @ffi.js(S::default_value())
    }),
    @ffi.js(value),
  ).cast()
}

///|
/// `Layer.provide(self, dep)`: feed `dep` into the requirements of `self`.
pub fn[ROut, E, RMid, RIn] Layer::provide(
  self : Layer[ROut, E, RMid],
  dep : Layer[RMid, E, RIn],
) -> Layer[ROut, E, RIn] {
  @ffi.ffi_layer_provide(@ffi.js(self), @ffi.js(dep)).cast()
}

///|
/// `Layer.provide(self, dep)` for a `dep` that provides part of what `self`
/// needs: `proof` builds the requirements `RMid` of `self` from what is
/// still required (`RIn`) and what `dep` provides.
pub fn[ROut, E, RMid, P, RIn] Layer::provide_some(
  self : Layer[ROut, E, RMid],
  dep : Layer[P, E, RIn],
  proof : (RIn, P) -> RMid,
) -> Layer[ROut, E, RIn] {
  ignore(proof)
  @ffi.ffi_layer_provide(@ffi.js(self), @ffi.js(dep)).cast()
}

///|
/// `Layer.provideMerge(self, dep)`: feed `dep` into `self` AND expose both
/// `self`'s and `dep`'s outputs from the same shared build.
pub fn[A, B, ROut, E, RIn] Layer::provide_merge(
  self : Layer[A, E, B],
  dep : Layer[B, E, RIn],
  proof : (A, B) -> ROut,
) -> Layer[ROut, E, RIn] {
  ignore(proof)
  @ffi.ffi_layer_provide_merge(@ffi.js(self), @ffi.js(dep)).cast()
}

///|
/// Change the error of a failing layer build. (`effect/Layer` 4.1.5 has no
/// `mapError`: this is `Layer.catch` + `Layer.unwrap(Effect.fail(...))`.)
pub fn[ROut, E, E2, RIn] Layer::map_error(
  self : Layer[ROut, E, RIn],
  f : (E) -> E2,
) -> Layer[ROut, E2, RIn] {
  @ffi.ffi_layer_catch(@ffi.js(self), fn(e) {
    @ffi.ffi_layer_unwrap(@ffi.ffi_fail(@ffi.js(f(e.cast()))))
  }).cast()
}

///|
/// Widen the error type of a layer to the open `Error` type, to merge or
/// provide layers that fail differently. Identity.
pub fn[ROut, E : Error, RIn] Layer::widen(
  self : Layer[ROut, E, RIn],
) -> Layer[ROut, Error, RIn] = "%identity"

///|
/// `Effect.provide(self, layer)`: the layer provides everything `self`
/// needs.
pub fn[A, E, R, RIn] Effect::provide_layer(
  self : Effect[A, E, R],
  layer : Layer[R, E, RIn],
) -> Effect[A, E, RIn] {
  @ffi.ffi_provide_layer(@ffi.js(self), @ffi.js(layer)).cast()
}

///|
/// `Effect.provide(self, layer)` for a layer that provides part of what
/// `self` needs: `proof` builds the inner environment `R` from the
/// remaining environment `R2` and what the layer provides.
pub fn[A, E, R, P, R2] Effect::provide_layer_some(
  self : Effect[A, E, R],
  layer : Layer[P, E, R2],
  proof : (R2, P) -> R,
) -> Effect[A, E, R2] {
  ignore(proof)
  @ffi.ffi_provide_layer(@ffi.js(self), @ffi.js(layer)).cast()
}

///|
/// A layer that needs nothing can be built in any environment. Identity.
pub fn[ROut, E, RIn] Layer::relax(
  self : Layer[ROut, E, NoEnv],
) -> Layer[ROut, E, RIn] = "%identity"

///|
/// A layer that is a *constant* of a JavaScript module (`NodeFileSystem.layer`),
/// which MoonBit cannot import: `load` returns a Promise of it, from a
/// dynamic import written in an inline extern. The module is loaded when the
/// layer is first built. This is `Layer.unwrap(Effect.promise(load))`.
///
/// ```mbt nocheck
/// extern "js" fn node_file_system() -> Loaded =
///   #| () => import("@effect/platform-node/NodeFileSystem").then((m) => m.layer)
/// ```
///
/// Unchecked: the caller states what the layer provides. A bundler turns a
/// literal `import()` into part of the bundle.
pub fn[V, ROut, E, RIn] Layer::unsafe_from_promise(
  load : () -> V,
) -> Layer[ROut, E, RIn] {
  @ffi.ffi_layer_unwrap(@ffi.ffi_promise(fn() { @ffi.js(load()) })).cast()
}
