// ---- ByteSize Input Trait -------------------------------------------------------

///|
/// Opaque converted `effect/ByteSize.Input` value accepted by `ByteSize`
/// parsing and construction helpers (`ByteSize`, `Int64`, `Int32`, `Double`,
/// or unit-suffixed `String` like `"10 KiB"` / `"4 MB"`).
#external
pub type ByteSizeInput

///|
/// Idiomatic conversion into `effect/ByteSize.Input`.
///
/// Implemented for `ByteSizeInput`, `ByteSize`, `Int64` (signed BigInt via
/// `@ffi.ffi_i64_out`), `Int32`, `Double`, and `String`.
pub(open) trait ToByteSize {
  fn to_byte_size_input(Self) -> ByteSizeInput
}

///|
/// Convert any `ToByteSize` value into a concrete `ByteSizeInput` (no-throw;
/// useful for optional `ByteSizeInput?` parameters and `byte_size_from_input`).
///
/// - **Extension**: MoonBit idiomatic input trait helper in `opraying/effect/FileSystem`.
pub fn[B : ToByteSize] ByteSizeInput::from(value : B) -> ByteSizeInput {
  value.to_byte_size_input()
}

///|
/// Parse any `ToByteSize` value into a concrete `ByteSize` via
/// `ByteSize.fromInputUnsafe` (throws on invalid syntax or negative quantities).
///
/// - **Extension**: MoonBit idiomatic input trait helper in `opraying/effect/FileSystem`.
pub fn[B : ToByteSize] ByteSize::from(value : B) -> ByteSize {
  @ffi.ffi_byte_size_from_input_unsafe(@ffi.js(value.to_byte_size_input())).cast()
}

///|
pub impl ToByteSize for ByteSizeInput with fn to_byte_size_input(self) {
  self
}

///|
pub extend ByteSizeInput with ToByteSize::{to_byte_size_input}

///|
pub impl ToByteSize for ByteSize with fn to_byte_size_input(self) {
  @ffi.js(self).cast()
}

///|
pub extend ByteSize with ToByteSize::{to_byte_size_input}

///|
pub impl ToByteSize for Int64 with fn to_byte_size_input(self) {
  @ffi.ffi_i64_out(self).cast()
}

///|
pub impl ToByteSize for Int32 with fn to_byte_size_input(self) {
  @ffi.js(self.to_double()).cast()
}

///|
pub impl ToByteSize for Double with fn to_byte_size_input(self) {
  @ffi.js(self).cast()
}

///|
pub impl ToByteSize for String with fn to_byte_size_input(self) {
  @ffi.js(self).cast()
}

///|
/// The zero byte size (`0 B`).
///
/// - **Upstream**: `effect/ByteSize.zero`
pub fn ByteSize::zero() -> ByteSize {
  ByteSize::from(0)
}

///|
/// Combine two `ByteSize` values by keeping the larger one (`ByteSize.CombinerMax`).
///
/// - **Upstream**: `effect/ByteSize.CombinerMax`
pub fn ByteSize::combine_max(self : ByteSize, that : ByteSize) -> ByteSize {
  self.max(that)
}

///|
/// Combine two `ByteSize` values by keeping the smaller one (`ByteSize.CombinerMin`).
///
/// - **Upstream**: `effect/ByteSize.CombinerMin`
pub fn ByteSize::combine_min(self : ByteSize, that : ByteSize) -> ByteSize {
  self.min(that)
}

///|
/// Sum a slice of `ByteSize` values starting from `ByteSize::zero()` (`ByteSize.ReducerSum`).
///
/// - **Upstream**: `effect/ByteSize.ReducerSum`
pub fn ByteSize::reduce_sum(sizes : ArrayView[ByteSize]) -> ByteSize {
  let mut acc = ByteSize::zero()
  for s in sizes {
    acc = acc.sum(s)
  }
  acc
}

///|
/// Return whether `self` falls within the inclusive range `[minimum, maximum]` (`ByteSize.between`).
///
/// - **Upstream**: `effect/ByteSize.between`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ByteSize#between
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ByteSize.ts#L562
pub fn[B1 : ToByteSize, B2 : ToByteSize] ByteSize::between(
  self : ByteSize,
  minimum~ : B1,
  maximum~ : B2,
) -> Bool {
  let lo = ByteSize::from(minimum)
  let hi = ByteSize::from(maximum)
  self.order(lo) >= 0 && self.order(hi) <= 0
}

///|
/// Clamp `self` to the inclusive range `[minimum, maximum]` (`ByteSize.clamp`).
///
/// - **Upstream**: `effect/ByteSize.clamp`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ByteSize#clamp
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ByteSize.ts#L597
pub fn[B1 : ToByteSize, B2 : ToByteSize] ByteSize::clamp(
  self : ByteSize,
  minimum~ : B1,
  maximum~ : B2,
) -> ByteSize {
  self.max(ByteSize::from(minimum)).min(ByteSize::from(maximum))
}

///|
pub impl Eq for ByteSize with fn equal(self, other) {
  self.order(other) == 0
}

///|
pub extend ByteSize with Eq::{equal, not_equal}

///|
pub impl Compare for ByteSize with fn compare(self, other) {
  self.order(other)
}

///|
pub extend ByteSize with Compare::{compare, op_lt, op_le, op_gt, op_ge}

///|
pub impl Show for ByteSize with fn output(self, logger) {
  logger.write_string(self.format())
}

///|
pub extend ByteSize with Show::{to_string, output}

///|
pub impl @debug.Debug for ByteSize with fn to_repr(self) {
  @debug.Repr::literal(self.format())
}

///|
pub extend ByteSize with @debug.Debug::{to_repr}
