// ---- Ai.PreliminaryBuffer (`number | "unbounded"` Context.Reference) ------------

///|
/// Limits how many preliminary results `Toolkit.handle` buffers per tool call
/// (`"unbounded"` or a positive integer bound).
///
/// Defaults to `Unbounded` (`"unbounded"`). Provide `Bounded(n)` with a
/// positive `Int32` around `Toolkit.handle` to bound buffered preliminary
/// results per tool call.
///
/// Note: constructing `Bounded(n)` with `n <= 0` compiles, but triggers a
/// defect inside upstream `Toolkit.handle` (`PreliminaryBuffer must be a
/// positive integer`). Prefer `PreliminaryBuffer::bounded(n)` when `n` is not
/// statically known to be positive.
///
/// - **Upstream**: `effect/ai/Toolkit.PreliminaryBuffer`
/// - **TS Signature**: `PreliminaryBuffer: Reference<number | "unbounded">`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ai/Toolkit#PreliminaryBuffer
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ai/Toolkit.ts#L346
#derive(Eq, Debug)
pub(all) enum PreliminaryBuffer {
  Unbounded
  Bounded(Int32)
}

///|
pub extend PreliminaryBuffer with Eq::{equal, not_equal}

///|
pub extend PreliminaryBuffer with Debug::{to_repr}

///|
pub impl Show for PreliminaryBuffer with fn output(self, logger) {
  match self {
    Unbounded => logger.write_string("unbounded")
    Bounded(n) => logger.write_string(n.to_string())
  }
}

///|
pub extend PreliminaryBuffer with Show::{to_string, output}

///|
pub impl @Effect.UpstreamReference for PreliminaryBuffer with fn reference_id() {
  "effect/ai/Toolkit/PreliminaryBuffer"
}

///|
pub impl @Effect.UpstreamReference for PreliminaryBuffer with fn to_raw_ref_value(
  self,
) {
  match self {
    Unbounded => @Effect.RawRefValue::from_string("unbounded")
    Bounded(n) => @Effect.RawRefValue::from_int32(n)
  }
}

///|
pub impl @Effect.UpstreamReference for PreliminaryBuffer with fn from_raw_ref_value(
  raw,
) {
  match raw.to_string() {
    Some("unbounded") => Some(Unbounded)
    _ =>
      match raw.to_int32() {
        Some(n) => Some(Bounded(n))
        None => None
      }
  }
}

///|
pub extend PreliminaryBuffer with @Effect.UpstreamReference::{
  reference_id,
  to_raw_ref_value,
  from_raw_ref_value,
}

///|
/// Upstream default value for `effect/ai/Toolkit.PreliminaryBuffer` (`Unbounded`).
///
/// - **Extension**: MoonBit `Context.Reference` default helper in `opraying/effect/Ai`.
pub fn PreliminaryBuffer::default_value() -> PreliminaryBuffer {
  Unbounded
}

///|
/// Smart constructor for a positive bounded `PreliminaryBuffer` (`n > 0`).
///
/// Returns `Some(Bounded(n))` when `n > 0`, or `None` when `n <= 0` (upstream
/// `Toolkit.handle` dies with a defect if given a non-positive bound).
///
/// - **Extension**: MoonBit smart constructor for `effect/ai/Toolkit.PreliminaryBuffer` in `opraying/effect/Ai`.
pub fn PreliminaryBuffer::bounded(n : Int32) -> PreliminaryBuffer? {
  if n > 0 {
    Some(Bounded(n))
  } else {
    None
  }
}

///|
/// Read `PreliminaryBuffer` from the current Effect context (or its upstream
/// default `Unbounded` when not overridden).
///
/// - **Upstream**: `effect/ai/Toolkit.PreliminaryBuffer`
/// - **TS Signature**: `PreliminaryBuffer: Reference<number | "unbounded">`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ai/Toolkit#PreliminaryBuffer
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ai/Toolkit.ts#L346
pub fn[E, R] PreliminaryBuffer::get() -> @Effect.Effect[
  PreliminaryBuffer,
  E,
  R,
] {
  @Effect.upstream_reference_get(PreliminaryBuffer::default_value())
}

///|
/// Read `PreliminaryBuffer` from the current Effect context (or its upstream
/// default `Unbounded` when not overridden).
///
/// - **Extension**: Package-level alias for `PreliminaryBuffer::get` in `opraying/effect/Ai`.
pub fn[E, R] preliminary_buffer() -> @Effect.Effect[PreliminaryBuffer, E, R] {
  PreliminaryBuffer::get()
}

///|
/// Locally override `effect/ai/Toolkit.PreliminaryBuffer` for `eff`.
///
/// - **Extension**: MoonBit `UpstreamReference` override helper in `opraying/effect/Ai`.
pub fn[A, E, R] PreliminaryBuffer::provide(
  eff : @Effect.Effect[A, E, R],
  value : PreliminaryBuffer,
) -> @Effect.Effect[A, E, R] {
  eff.provide_upstream_reference(value)
}

///|
/// Build a `Layer` overriding `effect/ai/Toolkit.PreliminaryBuffer` (marshaling
/// `Unbounded` to `"unbounded"` and `Bounded(n)` to a JS integer).
///
/// - **Extension**: MoonBit `UpstreamReference` layer helper in `opraying/effect/Ai`.
pub fn[E, RIn] PreliminaryBuffer::layer(
  value : PreliminaryBuffer,
) -> @Effect.Layer[@Effect.NoEnv, E, RIn] {
  @Effect.Layer::upstream_reference(value)
}
