///|
/// A type that names a service of the Effect `Context`.
///
/// `service_id` is the id of the `Context.Service` key; TypeScript reaches
/// the same service with `Context.Service<S>("<id>")`. There are no key
/// values in this API: a type has at most one impl of a trait, so a service
/// type has exactly one id, and a proof `Provided[S]` can only be about
/// that slot of the context.
///
/// ```mbt nocheck
/// pub impl @Effect.ServiceTag for UserRepo with fn service_id() {
///   "app/UserRepo"
/// }
///
/// // Two services of one shape: zero-cost newtypes (the bare value in JS).
///
/// pub struct PrimaryDb(Db)
///
/// pub struct ReplicaDb(Db)
///
/// pub impl @Effect.ServiceTag for PrimaryDb with fn service_id() {
///   "app/PrimaryDb"
/// }
/// ```
///
/// Do not implement it for a generic type (`impl[K] ServiceTag for Cache[K]`):
/// every instantiation would share one id.
pub(open) trait ServiceTag {
  fn service_id() -> String
}

///|
/// Compile-time proof that the service `S` is in the context.
///
/// There is no way to make a `Provided[S]` value and none ever exists at
/// run time: proofs are functions that are type-checked and never called.
/// An environment type `R` is a bundle of proofs, and a requirement is a
/// trait whose method extracts one:
///
/// ```mbt nocheck
/// pub(open) trait HasUserRepo {
///   fn user_repo_cap(Self) -> @Effect.Provided[UserRepo]
/// }
///
/// pub fn[R : HasUserRepo, E] user_repo() -> @Effect.Effect[UserRepo, E, R] {
///   @Effect.service(HasUserRepo::user_repo_cap)
/// }
///
/// pub struct AppDeps { // Effect<_, _, UserRepo | Greeting>
///   repo : @Effect.Provided[UserRepo]
///   greeting : @Effect.Provided[Greeting]
/// }
/// ```
#external
pub type Provided[S]

///|
/// Read the service `S` from the fiber context (`Effect.service(key)`).
/// `cap` shows that the environment `R` contains `S`; it is not called.
///
/// - **Upstream**: `effect/Effect.service`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#service
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L13159
pub fn[S : ServiceTag, E, R] service(
  cap : (R) -> Provided[S],
) -> Effect[S, E, R] {
  ignore(cap)
  @ffi.ffi_service(@ffi.ffi_service_key_cached(S::service_id())).cast()
}

///|
/// State that an effect made elsewhere (TypeScript) needs the service `S`.
/// Identity at run time.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Effect`.
pub fn[A, E, R, S] Effect::requiring(
  self : Effect[A, E, R],
  cap : (R) -> Provided[S],
) -> Effect[A, E, R] {
  ignore(cap)
  self
}

///|
/// Provide the sole service an effect requires when its environment is
/// `Provided[S]` directly (no wrapper struct or proof closure needed).
///
/// - **Upstream**: `effect/Effect.provide`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#provide
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L12615
pub fn[A, E, R0, S : ServiceTag] Effect::provide_one(
  self : Effect[A, E, Provided[S]],
  value : S,
) -> Effect[A, E, R0] {
  @ffi.ffi_provide_service(
    @ffi.js(self),
    @ffi.ffi_service_key_cached(S::service_id()),
    @ffi.js(value),
  ).cast()
}

///|
/// Pipeline form of `Effect::provide_one`.
///
/// - **Extension**: MoonBit row-polymorphic capability environment combinator.
pub fn[A, E, R0, S : ServiceTag] provide_one(
  effect : Effect[A, E, Provided[S]],
  value : S,
) -> Effect[A, E, R0] {
  effect.provide_one(value)
}

///|
/// Provide the only service an effect needs. `proof` builds the inner
/// environment `R` from the proof of `S`; it is type-checked and never
/// called.
///
/// - **Upstream**: `effect/Effect.provideService`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#provideService
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L13578
pub fn[A, E, R, R0, S : ServiceTag] Effect::provide_service(
  self : Effect[A, E, R],
  value : S,
  proof : (Provided[S]) -> R,
) -> Effect[A, E, R0] {
  ignore(proof)
  @ffi.ffi_provide_service(
    @ffi.js(self),
    @ffi.ffi_service_key_cached(S::service_id()),
    @ffi.js(value),
  ).cast()
}

///|
/// Provide one service and keep the rest of the requirements (the
/// replacement of `Exclude<R, S>`): `proof` shows that the inner
/// environment `R` follows from the remaining environment `R2` plus `S`.
///
/// ```mbt nocheck
/// // R2 still needs a Greeting, UserRepo is provided here.
/// fn[R2 : HasGreeting] with_repo(
///   repo : UserRepo,
/// ) -> @Effect.Effect[String, UserError, R2] {
///   greet(1).provide_service_some(repo, fn(rest : R2, p) -> AppDeps {
///     { repo: p, greeting: rest.greeting_cap(), }
///   })
/// }
/// ```
///
/// - **Extension**: MoonBit row-polymorphic capability environment combinator.
pub fn[A, E, R, R2, S : ServiceTag] Effect::provide_service_some(
  self : Effect[A, E, R],
  value : S,
  proof : (R2, Provided[S]) -> R,
) -> Effect[A, E, R2] {
  ignore(proof)
  @ffi.ffi_provide_service(
    @ffi.js(self),
    @ffi.ffi_service_key_cached(S::service_id()),
    @ffi.js(value),
  ).cast()
}

///|
/// A type that names a `Context.Reference` of the Effect `Context`: a context
/// slot with a `default_value()`, readable in any environment `R` without a
/// `Provided[S]` capability proof, and overridable locally via
/// `Effect::provide_reference` or `Layer::reference`.
pub(open) trait ReferenceTag {
  fn reference_id() -> String
  fn default_value() -> Self
}

///|
/// Read a `Context.Reference` from the current fiber context (falling back to
/// `S::default_value()` when not overridden). Needs no environment proof.
///
/// - **Upstream**: `effect/Context.Reference`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Context#Reference
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Context.ts#L497
pub fn[S : ReferenceTag, E, R] reference() -> Effect[S, E, R] {
  @ffi.ffi_service(
    @ffi.ffi_reference_key_cached(S::reference_id(), fn() {
      @ffi.js(S::default_value())
    }),
  ).cast()
}

///|
/// Locally override a `Context.Reference` for `self` and any fibers it forks.
/// Leaves the environment type `R` unchanged.
///
/// - **Extension**: MoonBit row-polymorphic capability environment combinator.
pub fn[A, E, R, S : ReferenceTag] Effect::provide_reference(
  self : Effect[A, E, R],
  value : S,
) -> Effect[A, E, R] {
  @ffi.ffi_provide_service(
    @ffi.js(self),
    @ffi.ffi_reference_key_cached(S::reference_id(), fn() {
      @ffi.js(S::default_value())
    }),
    @ffi.js(value),
  ).cast()
}

///|
/// Pipeline form of `Effect::provide_reference`.
///
/// - **Extension**: MoonBit row-polymorphic capability environment combinator.
pub fn[A, E, R, S : ReferenceTag] provide_reference(
  effect : Effect[A, E, R],
  value : S,
) -> Effect[A, E, R] {
  effect.provide_reference(value)
}

///|
/// Opaque handle to the raw JavaScript value stored inside an Effect `Context`
/// for an `UpstreamReference`. Never leaks `@ffi.Js` into public signatures.
#external
pub type RawRefValue

///|
extern "js" fn ffi_raw_ref_to_string(v : @ffi.Js) -> String? =
  #| (v) => typeof v === "string" ? v : undefined

///|
/// Convert a MoonBit `String` to a `RawRefValue` (used by enum-backed
/// `UpstreamReference`s such as `MinimumLogLevel`).
///
/// - **Extension**: MoonBit upstream `Context.Reference` ABI codec in `opraying/effect/Effect`.
pub fn RawRefValue::from_string(value : String) -> RawRefValue {
  @ffi.js(value).cast()
}

///|
/// Decode a `RawRefValue` as a `String` when the stored JS value is a string,
/// otherwise `None`.
///
/// - **Extension**: MoonBit upstream `Context.Reference` ABI codec in `opraying/effect/Effect`.
pub fn RawRefValue::to_string(self : RawRefValue) -> String? {
  ffi_raw_ref_to_string(@ffi.js(self))
}

///|
extern "js" fn ffi_raw_ref_is_int32(v : @ffi.Js) -> Bool =
  #| (v) => typeof v === "number" && Number.isInteger(v) && v >= -2147483648 && v <= 2147483647

///|
/// Convert a MoonBit `Int32` to a `RawRefValue` (used by numeric / union
/// `UpstreamReference`s such as `@Ai.PreliminaryBuffer`).
///
/// - **Extension**: MoonBit upstream `Context.Reference` ABI codec in `opraying/effect/Effect`.
pub fn RawRefValue::from_int32(value : Int32) -> RawRefValue {
  @ffi.js(value).cast()
}

///|
/// Decode a `RawRefValue` as an `Int32` when the stored JS value is a 32-bit
/// signed integer, otherwise `None`.
///
/// - **Extension**: MoonBit upstream `Context.Reference` ABI codec in `opraying/effect/Effect`.
pub fn RawRefValue::to_int32(self : RawRefValue) -> Int32? {
  let raw = @ffi.js(self)
  if ffi_raw_ref_is_int32(raw) {
    Some(@ffi.ffi_to_int32(raw))
  } else {
    None
  }
}

///|
/// A type that names an upstream Effect `Context.Reference` whose default value
/// is owned by TypeScript/Effect rather than MoonBit.
///
/// Overrides use the plain `Context.Service` key for `reference_id()`, which
/// interoperates directly with Effect's own `Context.Reference` key by string
/// id without duplicating or diverging from Effect's default value.
///
/// Types whose MoonBit JS ABI differs from Effect's JS representation (such as
/// enum-backed newtypes over `LogLevel`) override `to_raw_ref_value` and
/// `from_raw_ref_value` so `provide_upstream_reference`,
/// `Layer::upstream_reference`, `upstream_reference_override`, and
/// `upstream_reference_get` marshal cleanly.
pub(open) trait UpstreamReference {
  fn reference_id() -> String
  fn to_raw_ref_value(Self) -> RawRefValue = _
  fn from_raw_ref_value(RawRefValue) -> Self? = _
}

///|
impl UpstreamReference with fn to_raw_ref_value(self) {
  @ffi.js(self).cast()
}

///|
impl UpstreamReference with fn from_raw_ref_value(raw) {
  if @ffi.ffi_is_nullish(@ffi.js(raw)) {
    None
  } else {
    Some(@ffi.js(raw).cast())
  }
}

///|
/// Read the current fiber's override for an upstream `Context.Reference`,
/// returning `Some(value)` if overridden in context or `None` when Effect's
/// upstream default applies. Needs no environment proof.
///
/// - **Extension**: MoonBit upstream `Context.Reference` override reader in `opraying/effect/Effect`.
pub fn[S : UpstreamReference, E, R] upstream_reference_override() -> Effect[
  S?,
  E,
  R,
] {
  let key = @ffi.ffi_service_key_cached(S::reference_id())
  @ffi.ffi_map(@ffi.ffi_effect_context(), fn(ctx) {
    let opt = @ffi.ffi_context_get_option(ctx, key)
    let res : S? = if @ffi.ffi_option_is_some(opt) {
      let val = @ffi.ffi_option_value(opt)
      if @ffi.ffi_is_nullish(val) {
        None
      } else {
        S::from_raw_ref_value(val.cast())
      }
    } else {
      None
    }
    @ffi.js(res)
  }).cast()
}

///|
/// Read an upstream `Context.Reference` from the current fiber context,
/// falling back to `default_value` when no override is installed.
///
/// - **Extension**: MoonBit upstream `Context.Reference` reader in `opraying/effect/Effect`.
pub fn[S : UpstreamReference, E, R] upstream_reference_get(
  default_value : S,
) -> Effect[S, E, R] {
  let ov : Effect[S?, E, R] = upstream_reference_override()
  ov.map(fn(v) { v.unwrap_or(default_value) })
}

///|
/// Locally override an upstream `Context.Reference` for `self` and any fibers
/// it forks. Leaves the environment type `R` unchanged.
///
/// - **Extension**: MoonBit upstream `Context.Reference` override combinator in `opraying/effect/Effect`.
pub fn[S : UpstreamReference, A, E, R] Effect::provide_upstream_reference(
  self : Effect[A, E, R],
  value : S,
) -> Effect[A, E, R] {
  @ffi.ffi_provide_service(
    @ffi.js(self),
    @ffi.ffi_service_key_cached(S::reference_id()),
    @ffi.js(value.to_raw_ref_value()),
  ).cast()
}

///|
/// Pipeline form of `Effect::provide_upstream_reference`.
///
/// - **Extension**: MoonBit upstream `Context.Reference` override combinator in `opraying/effect/Effect`.
pub fn[S : UpstreamReference, A, E, R] provide_upstream_reference(
  effect : Effect[A, E, R],
  value : S,
) -> Effect[A, E, R] {
  effect.provide_upstream_reference(value)
}

///|
/// A layer that overrides an upstream `Context.Reference` without adding a
/// required service proof (`ROut` is `NoEnv`).
///
/// - **Extension**: MoonBit upstream `Context.Reference` layer helper in `opraying/effect/Effect`.
pub fn[S : UpstreamReference, E, RIn] Layer::upstream_reference(
  value : S,
) -> Layer[NoEnv, E, RIn] {
  @ffi.ffi_layer_succeed(
    @ffi.ffi_service_key_cached(S::reference_id()),
    @ffi.js(value.to_raw_ref_value()),
  ).cast()
}
