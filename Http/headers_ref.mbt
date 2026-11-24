///|
/// Construct a `CurrentRedactedNames` list (`readonly (string | RegExp)[]`) from
/// header names for overriding `Headers.CurrentRedactedNames`.
///
/// - **Extension**: MoonBit upstream `Context.Reference` constructor in `opraying/effect/Http`.
pub fn CurrentRedactedNames::from_strings(
  names : ArrayView[String],
) -> CurrentRedactedNames {
  @ffi.js(FixedArray::from_array(names)).cast()
}
