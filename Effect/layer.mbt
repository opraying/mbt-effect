///|
/// `Layer<ROut, E, RIn>` of Effect. `ROut` is a bundle of `Provided[S]`
/// proofs (what the layer puts into the context), `RIn` what building it
/// needs.
#external
pub type Layer[ROut, E, RIn]

///|
/// View a JavaScript value as a layer. Unchecked: how a binding states the
/// type of a `Layer` produced by TypeScript code.
///
/// - **Extension**: MoonBit JS FFI / `ServiceTag` capability bridge.
pub fn[V, ROut, E, RIn] unsafe_layer_from_js(value : V) -> Layer[ROut, E, RIn] = "%identity"

///|
/// `Layer.succeed(key, value)`.
///
/// - **Upstream**: `effect/Layer.succeed`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Layer#succeed
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Layer.ts#L1036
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
///
/// - **Upstream**: `effect/Layer.effect`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Layer#effect
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Layer.ts#L1380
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
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Effect`.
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
/// needing no proof closure (symmetric with `Effect::provide_one`).
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Effect`.
pub fn[S : ServiceTag, E, RIn] Layer::scoped_one(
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
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Effect`.
pub fn[A, ROut, E, RIn] Layer::prove(
  self : Layer[A, E, RIn],
  proof : (A) -> ROut,
) -> Layer[ROut, E, RIn] {
  ignore(proof)
  @ffi.js(self).cast()
}

///|
/// `Layer.mergeAll(a, b)`; `proof` builds the combined environment.
///
/// - **Upstream**: `effect/Layer.mergeAll`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Layer#mergeAll
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Layer.ts#L1691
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
///
/// - **Upstream**: `effect/Layer.mergeAll`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Layer#mergeAll
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Layer.ts#L1691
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
///
/// - **Upstream**: `effect/Layer.mergeAll`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Layer#mergeAll
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Layer.ts#L1691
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
///
/// - **Upstream**: `effect/Layer.mergeAll`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Layer#mergeAll
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Layer.ts#L1691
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
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Effect`.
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
///
/// - **Upstream**: `effect/Layer.provide`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Layer#provide
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Layer.ts#L2053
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
///
/// - **Extension**: MoonBit row-polymorphic capability environment combinator.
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
///
/// - **Upstream**: `effect/Layer.provideMerge`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Layer#provideMerge
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Layer.ts#L2486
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
///
/// - **Upstream**: `effect/Layer.catch`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Layer#catch
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Layer.ts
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
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Effect`.
pub fn[ROut, E : Error, RIn] Layer::widen(
  self : Layer[ROut, E, RIn],
) -> Layer[ROut, Error, RIn] = "%identity"

///|
/// `Effect.provide(self, layer)`: the layer provides everything `self`
/// needs.
///
/// - **Upstream**: `effect/Effect.provide`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#provide
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L12615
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
///
/// - **Extension**: MoonBit row-polymorphic capability environment combinator.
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
///
/// - **Extension**: MoonBit row-polymorphic capability environment combinator.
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
///
/// - **Upstream**: `effect/Layer.unwrap`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Layer#unwrap
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Layer.ts#L1621
pub fn[V, ROut, E, RIn] Layer::unsafe_from_promise(
  load : () -> V,
) -> Layer[ROut, E, RIn] {
  @ffi.ffi_layer_unwrap(@ffi.ffi_promise(fn() { @ffi.js(load()) })).cast()
}

///|
#module("effect/Effect")
extern "js" fn ffi_layer_eff_try_promise(opts : @ffi.Js) -> @ffi.Js = "tryPromise"

///|
extern "js" fn ffi_layer_try_promise_opts(load : () -> @ffi.Js) -> @ffi.Js =
  #| (load) => ({ try: () => Promise.resolve().then(load), catch: (e) => e })

///|
extern "js" fn ffi_rich_error_message(e : @ffi.Js) -> String =
  #| (e) => {
  #|   const extract = (x, depth) => {
  #|     if (!x || depth > 4) return "";
  #|     if (typeof x === "string") return x;
  #|     if (typeof x.message === "string" && x.message.length > 0) return x.message;
  #|     if (typeof x.code === "string" && x.code.length > 0) return x.code;
  #|     if (x.cause) {
  #|       const c = extract(x.cause, depth + 1);
  #|       if (c) return c;
  #|     }
  #|     if (x.originalError) {
  #|       const o = extract(x.originalError, depth + 1);
  #|       if (o) return o;
  #|     }
  #|     return "";
  #|   };
  #|   const m = extract(e, 0);
  #|   return m.length > 0 ? m : String(e ?? "Unknown error");
  #| }

///|
/// Like `Layer::unsafe_from_promise`, but catches both synchronous throws inside
/// `load`, rejected dynamic `import()` promises (e.g. missing optional peers),
/// and failures from the loaded layer into a decoded `UpstreamError` with rich
/// `cause` message extraction.
///
/// - **Extension**: Fault-tolerant lazy peer Layer loader in `opraying/effect/Effect`.
pub fn[V, ROut, RIn] Layer::unsafe_from_try_promise(
  load : () -> V,
) -> Layer[ROut, UpstreamError, RIn] {
  let eff = ffi_layer_eff_try_promise(
    ffi_layer_try_promise_opts(fn() { @ffi.js(load()) }),
  )
  let raw : Layer[ROut, RawError, RIn] = @ffi.ffi_layer_unwrap(eff).cast()
  raw.map_error(fn(e) {
    let raw_js = @ffi.js(e)
    let msg = ffi_rich_error_message(raw_js)
    UpstreamError(tag=e.tag(), reason=e.reason_tag(), message=msg, raw=e)
  })
}

// ---- Phase 6: Layer Constructors, Error Recovery, Launch, Mock & MemoMap ------

///|
/// Build service `S` from a synchronous thunk (`Layer.sync`).
///
/// - **Upstream**: `effect/Layer.sync`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Layer#sync
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Layer.ts#L1220
pub fn[S : ServiceTag, E, RIn] Layer::sync(
  f : () -> S,
) -> Layer[Provided[S], E, RIn] {
  Layer::effect(sync(f))
}

///|
/// Build service `S` using a direct-style `@Effect.gen` block (`Layer.effect(Effect.gen(...))`).
///
/// - **Extension**: MoonBit direct-style capability / binding helper (`do` / `gen` / `bind`).
pub fn[S : ServiceTag, E : Error, RIn] Layer::gen(
  body : async (Gen[E, RIn]) -> S raise E,
) -> Layer[Provided[S], E, RIn] {
  Layer::effect(gen(body))
}

///|
/// Build scoped service `S` using `@Effect.gen`, discharging `Scope` via `proof`.
///
/// - **Extension**: MoonBit direct-style capability / binding helper (`do` / `gen` / `bind`).
pub fn[S : ServiceTag, E : Error, R, RIn] Layer::scoped_gen(
  body : async (Gen[E, R]) -> S raise E,
  proof : (RIn, Provided[Scope]) -> R,
) -> Layer[Provided[S], E, RIn] {
  Layer::scoped(gen(body), proof)
}

///|
/// Build scoped service `S` using `@Effect.gen` when only `Provided[Scope]` is
/// required (symmetric with `Effect::provide_one`).
///
/// - **Extension**: MoonBit direct-style capability / binding helper (`do` / `gen` / `bind`).
pub fn[S : ServiceTag, E : Error, RIn] Layer::scoped_gen_one(
  body : async (Gen[E, Provided[Scope]]) -> S raise E,
) -> Layer[Provided[S], E, RIn] {
  Layer::scoped_one(gen(body))
}

///|
/// Empty layer providing no services (`Layer.empty`).
///
/// - **Upstream**: `effect/Layer.empty`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Layer#empty
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Layer.ts#L1183
pub fn[E, RIn] Layer::empty() -> Layer[NoEnv, E, RIn] {
  @ffi.ffi_layer_effect_discard(@ffi.ffi_succeed(@ffi.js(()))).cast()
}

///|
/// Run `effect` purely for side effects / finalizers without adding services (`Layer.effectDiscard`).
///
/// - **Upstream**: `effect/Layer.effectDiscard`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Layer#effectDiscard
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Layer.ts#L1549
pub fn[A, E, RIn] Layer::effect_discard(
  effect : Effect[A, E, RIn],
) -> Layer[NoEnv, E, RIn] {
  @ffi.ffi_layer_effect_discard(@ffi.js(effect)).cast()
}

///|
/// A layer that immediately fails with typed error `error` (`Layer.fail`).
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Effect`.
pub fn[ROut, E, RIn] Layer::fail(error : E) -> Layer[ROut, E, RIn] {
  @ffi.ffi_layer_unwrap(@ffi.ffi_fail(@ffi.js(error))).cast()
}

///|
/// A layer that fails with `cause` (`Layer.failCause`).
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Effect`.
pub fn[ROut, E, RIn] Layer::fail_cause(cause : Cause[E]) -> Layer[ROut, E, RIn] {
  @ffi.ffi_layer_unwrap(@ffi.ffi_fail_cause(encode_cause(cause))).cast()
}

///|
/// A layer that fails with a defect (`Layer.die`).
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Effect`.
pub fn[ROut, E, RIn] Layer::die(message : String) -> Layer[ROut, E, RIn] {
  @ffi.ffi_layer_unwrap(@ffi.ffi_die(@ffi.ffi_new_error(message))).cast()
}

///|
/// Build a layer dynamically from an effect returning a `Layer` (`Layer.unwrap`).
///
/// - **Upstream**: `effect/Layer.unwrap`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Layer#unwrap
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Layer.ts#L1621
pub fn[ROut, E, RIn] Layer::unwrap(
  effect : Effect[Layer[ROut, E, RIn], E, RIn],
) -> Layer[ROut, E, RIn] {
  @ffi.ffi_layer_unwrap(@ffi.js(effect)).cast()
}

///|
/// Lazily construct a layer on demand (`Layer.suspend`), useful for deferred
/// initialization or mutually referencing layers.
///
/// - **Upstream**: `effect/Layer.suspend`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Layer#suspend
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Layer.ts#L1581
pub fn[ROut, E, RIn] Layer::suspend(
  evaluate : () -> Layer[ROut, E, RIn],
) -> Layer[ROut, E, RIn] {
  ffi_core_layer_suspend(fn() { @ffi.js(evaluate()) }).cast()
}

///|
/// Chain a dependent layer from the service `S` built by `self` (`Layer.flatMap`).
///
/// - **Upstream**: `effect/Layer.flatMap`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Layer#flatMap
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Layer.ts#L2937
pub fn[S : ServiceTag, ROut2, E, RIn] Layer::flat_map(
  self : Layer[Provided[S], E, RIn],
  f : (S) -> Layer[ROut2, E, RIn],
) -> Layer[ROut2, E, RIn] {
  let key = @ffi.ffi_service_key_cached(S::service_id())
  ffi_core_layer_flat_map(@ffi.js(self), fn(ctx) {
    let svc : S = @ffi.ffi_context_get(ctx, key).cast()
    @ffi.js(f(svc))
  }).cast()
}

///|
/// Create a partial service mock layer (`Layer.mock`).
/// Missing methods throw Effect's `UnimplementedError` defect when called.
///
/// - **Upstream**: `effect/Layer.mock`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Layer#mock
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Layer.ts#L4119
pub fn[S : ServiceTag, Partial, E, RIn] Layer::mock(
  partial : Partial,
) -> Layer[Provided[S], E, RIn] {
  @ffi.ffi_layer_mock(
    @ffi.ffi_service_key_cached(S::service_id()),
    @ffi.js(partial),
  ).cast()
}

///|
/// Opt out of layer memoization so each consumer builds a distinct instance (`Layer.fresh`).
///
/// - **Upstream**: `effect/Layer.fresh`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Layer#fresh
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Layer.ts#L3972
pub fn[ROut, E, RIn] Layer::fresh(
  self : Layer[ROut, E, RIn],
) -> Layer[ROut, E, RIn] {
  @ffi.ffi_layer_fresh(@ffi.js(self)).cast()
}

///|
/// Observe the service produced by a single-service layer without changing it (`Layer.tap`).
///
/// - **Upstream**: `effect/Layer.tap`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Layer#tap
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Layer.ts#L3127
pub fn[S : ServiceTag, X, E, RIn] Layer::tap(
  self : Layer[Provided[S], E, RIn],
  f : (S) -> Effect[X, E, RIn],
) -> Layer[Provided[S], E, RIn] {
  let key = @ffi.ffi_service_key_cached(S::service_id())
  @ffi.ffi_layer_tap(@ffi.js(self), fn(ctx) {
    let svc : S = @ffi.ffi_context_get(ctx, key).cast()
    @ffi.js(f(svc))
  }).cast()
}

///|
/// Observe typed errors during layer construction (`Layer.tapError`).
///
/// - **Upstream**: `effect/Layer.tapError`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Layer#tapError
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Layer.ts#L3207
pub fn[ROut, X, E, RIn] Layer::tap_error(
  self : Layer[ROut, E, RIn],
  f : (E) -> Effect[X, E, RIn],
) -> Layer[ROut, E, RIn] {
  @ffi.ffi_layer_tap_error(@ffi.js(self), fn(e) { @ffi.js(f(e.cast())) }).cast()
}

///|
/// Observe full failure causes during layer construction (`Layer.tapCause`).
///
/// - **Upstream**: `effect/Layer.tapCause`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Layer#tapCause
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Layer.ts#L3307
pub fn[ROut, X, E, RIn] Layer::tap_cause(
  self : Layer[ROut, E, RIn],
  f : (Cause[E]) -> Effect[X, E, RIn],
) -> Layer[ROut, E, RIn] {
  @ffi.ffi_layer_tap_cause(@ffi.js(self), fn(c) { @ffi.js(f(decode_cause(c))) }).cast()
}

///|
/// Recover from typed layer construction errors by switching to another layer (`Layer.catch`).
///
/// - **Upstream**: `effect/Layer.catch`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Layer#catch
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Layer.ts
pub fn[ROut, E, E2, RIn] Layer::catch_(
  self : Layer[ROut, E, RIn],
  f : (E) -> Layer[ROut, E2, RIn],
) -> Layer[ROut, E2, RIn] {
  @ffi.ffi_layer_catch(@ffi.js(self), fn(e) { @ffi.js(f(e.cast())) }).cast()
}

///|
/// Recover from a `_tag`-discriminated layer construction error (`Layer.catchTag`).
///
/// - **Upstream**: `effect/Layer.catchTag`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Layer#catchTag
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Layer.ts#L3514
pub fn[ROut, E, RIn] Layer::catch_tag(
  self : Layer[ROut, E, RIn],
  tag : String,
  f : (E) -> Layer[ROut, E, RIn],
) -> Layer[ROut, E, RIn] {
  @ffi.ffi_layer_catch_tag(@ffi.js(self), tag, fn(e) { @ffi.js(f(e.cast())) }).cast()
}

///|
/// Recover from any `Cause[E]` during layer construction by switching to a fallback layer
/// (`Layer.catchCause`).
///
/// - **Upstream**: `effect/Layer.catchCause`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Layer#catchCause
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Layer.ts#L3691
pub fn[ROut, E, E2, RIn] Layer::catch_cause(
  self : Layer[ROut, E, RIn],
  f : (Cause[E]) -> Layer[ROut, E2, RIn],
) -> Layer[ROut, E2, RIn] {
  @ffi.ffi_layer_catch_cause(@ffi.js(self), fn(c) {
    @ffi.js(f(decode_cause(c)))
  }).cast()
}

///|
/// Switch to `fallback()` when building `self` fails (`Layer.orElse`).
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Effect`.
pub fn[ROut, E, E2, RIn] Layer::or_else(
  self : Layer[ROut, E, RIn],
  fallback : () -> Layer[ROut, E2, RIn],
) -> Layer[ROut, E2, RIn] {
  self.catch_(fn(_) { fallback() })
}

///|
/// Convert typed layer build failures into defects (`Layer.orDie`).
///
/// - **Upstream**: `effect/Layer.orDie`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Layer#orDie
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Layer.ts#L3438
pub fn[ROut, E, E2, RIn] Layer::or_die(
  self : Layer[ROut, E, RIn],
) -> Layer[ROut, E2, RIn] {
  @ffi.ffi_layer_or_die(@ffi.js(self)).cast()
}

///|
/// Build this layer and keep it alive until interrupted (`Layer.launch`).
///
/// - **Upstream**: `effect/Layer.launch`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Layer#launch
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Layer.ts#L4020
pub fn[ROut, B, E, RIn] Layer::launch(
  self : Layer[ROut, E, RIn],
) -> Effect[B, E, RIn] {
  @ffi.ffi_layer_launch(@ffi.js(self)).cast()
}

///|
/// Explicit layer memoization cache (`Layer.MemoMap`).
#external
pub type MemoMap

///|
/// Synchronously create an empty `MemoMap` (`Layer.makeMemoMapUnsafe`).
///
/// - **Upstream**: `effect/Layer.makeMemoMapUnsafe`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Layer#makeMemoMapUnsafe
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Layer.ts#L504
pub fn MemoMap::make_unsafe() -> MemoMap {
  @ffi.ffi_layer_make_memo_map_unsafe().cast()
}

///|
/// Create an empty `MemoMap` inside an `Effect` (`Layer.makeMemoMap`).
///
/// - **Upstream**: `effect/Layer.makeMemoMap`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Layer#makeMemoMap
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Layer.ts#L559
pub fn[E, R] MemoMap::make() -> Effect[MemoMap, E, R] {
  sync(MemoMap::make_unsafe)
}

///|
/// Create a child `MemoMap` inheriting already-memoized entries (`Layer.forkMemoMap`).
///
/// - **Upstream**: `effect/Layer.forkMemoMap`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Layer#forkMemoMap
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Layer.ts#L579
pub fn[E, R] MemoMap::fork(self : MemoMap) -> Effect[MemoMap, E, R] {
  @ffi.ffi_layer_fork_memo_map(@ffi.js(self)).cast()
}

///|
/// Build a single-service layer within `HasScope` using an explicit `MemoMap`
/// (`Layer.buildWithMemoMap`).
///
/// - **Upstream**: `effect/Layer.buildWithMemoMap`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Layer#buildWithMemoMap
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Layer.ts#L662
pub fn[S : ServiceTag, E, R : HasScope] Layer::build_with_memo_map(
  self : Layer[Provided[S], E, NoEnv],
  memo_map : MemoMap,
) -> Effect[S, E, R] {
  let _cap : (R) -> Provided[Scope] = HasScope::scope_cap
  ignore(_cap)
  let key = @ffi.ffi_service_key_cached(S::service_id())
  service(HasScope::scope_cap).flat_map(fn(s) {
    @ffi.ffi_map(
      @ffi.ffi_layer_build_with_memo_map(
        @ffi.js(self),
        @ffi.js(memo_map),
        @ffi.js(s),
      ),
      fn(ctx) { @ffi.ffi_context_get(ctx, key) },
    ).cast()
  })
}
