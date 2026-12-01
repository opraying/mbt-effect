// Typed constructors for `effect/PathFilter` (`Input`, `PathFilterRules`, `Rule`, `PathFilter::empty`).
// - **Overlay**: builder-values — generated `Input`, `PathFilterRules`, and `Rule` are opaque JS unions; these constructors allow MoonBit callers to pass glob patterns, rule arrays, and `PathFilter` values without raw JS handles.

///|
/// Build a `PathFilter` `Input` from a single glob pattern string.
///
/// - **Extension**: MoonBit idiomatic input constructor for `effect/PathFilter.Input`.
pub fn Input::from_pattern(pattern : String) -> Input {
  @ffi.js(pattern).cast()
}

///|
/// Build a `PathFilter` `Input` from a slice of glob pattern strings.
///
/// - **Extension**: MoonBit idiomatic input constructor for `effect/PathFilter.Input`.
pub fn Input::from_patterns(patterns : ArrayView[String]) -> Input {
  @ffi.js(FixedArray::from_array(patterns)).cast()
}

///|
/// Lift an existing `PathFilter` into a `PathFilter` `Input`.
///
/// - **Extension**: MoonBit idiomatic input constructor for `effect/PathFilter.Input`.
pub fn Input::from_filter(filter : PathFilter) -> Input {
  @ffi.js(filter).cast()
}

///|
/// Build a `PathFilter` `Input` from a slice of `Rule` values.
///
/// - **Extension**: MoonBit idiomatic input constructor for `effect/PathFilter.Input`.
pub fn Input::from_rules(rules : ArrayView[Rule]) -> Input {
  @ffi.js(FixedArray::from_array(rules)).cast()
}

///|
/// Build `PathFilterRules` from a single glob pattern string.
///
/// - **Extension**: MoonBit idiomatic input constructor for `effect/PathFilter.select`.
pub fn PathFilterRules::from_pattern(pattern : String) -> PathFilterRules {
  @ffi.js(pattern).cast()
}

///|
/// Build `PathFilterRules` from a slice of glob pattern strings.
///
/// - **Extension**: MoonBit idiomatic input constructor for `effect/PathFilter.select`.
pub fn PathFilterRules::from_patterns(
  patterns : ArrayView[String],
) -> PathFilterRules {
  @ffi.js(FixedArray::from_array(patterns)).cast()
}

///|
/// Build `PathFilterRules` from a slice of `Rule` values.
///
/// - **Extension**: MoonBit idiomatic input constructor for `effect/PathFilter.select`.
pub fn PathFilterRules::from_rules(rules : ArrayView[Rule]) -> PathFilterRules {
  @ffi.js(FixedArray::from_array(rules)).cast()
}

///|
/// Upcast an `ExcludeRule` into a `Rule`.
///
/// - **Extension**: MoonBit union constructor for `effect/PathFilter.Rule`.
pub fn Rule::from_exclude(rule : ExcludeRule) -> Rule {
  @ffi.js(rule).cast()
}

///|
/// Upcast an `IncludeRule` into a `Rule`.
///
/// - **Extension**: MoonBit union constructor for `effect/PathFilter.Rule`.
pub fn Rule::from_include(rule : IncludeRule) -> Rule {
  @ffi.js(rule).cast()
}

///|
/// A filter without rules, which keeps every path (`PathFilter.empty`).
///
/// - **Upstream**: `effect/PathFilter.empty`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/PathFilter#empty
pub fn PathFilter::empty() -> PathFilter {
  PathFilter::make([])
}
