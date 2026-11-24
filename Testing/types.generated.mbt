// Generated auxiliary types and named string-union enums by scripts/gen-effect.mjs for Testing. Do not edit.

///|
/// - **Extension**: Generated opaque handle for `Testing`.
#external
pub type Filter

///|
/// - **Extension**: Generated opaque handle for `Testing`.
#external
pub type GlobalOptions

///|
/// Construct a `GlobalOptions` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn GlobalOptions::from_json(json : Json) -> GlobalOptions {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Testing`.
#external
pub type TestClock

///|
/// - **Extension**: Generated opaque handle for `Testing`.
#external
pub type TestingArbitrary
