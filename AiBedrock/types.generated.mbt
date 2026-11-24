// Generated auxiliary types and named string-union enums by scripts/gen-effect.mjs for AiBedrock. Do not edit.

///|
/// - **Extension**: Generated opaque handle for `AiBedrock`.
#external
pub type AmazonBedrockClientConverseResult

///|
/// - **Extension**: Generated opaque handle for `AiBedrock`.
#external
pub type AmazonBedrockClientConverseStreamElem

///|
/// - **Extension**: Generated opaque handle for `AiBedrock`.
#external
pub type AmazonBedrockClientOptions

///|
/// Construct a `AmazonBedrockClientOptions` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn AmazonBedrockClientOptions::from_json(
  json : Json,
) -> AmazonBedrockClientOptions {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `AiBedrock`.
#external
pub type AmazonBedrockClientRequest

///|
/// - **Extension**: Generated opaque handle for `AiBedrock`.
#external
pub type AmazonBedrockLanguageModelArgs0

///|
/// Construct a `AmazonBedrockLanguageModelArgs0` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn AmazonBedrockLanguageModelArgs0::from_json(
  json : Json,
) -> AmazonBedrockLanguageModelArgs0 {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `AiBedrock`.
#external
pub type AmazonBedrockLanguageModelOptions

///|
/// Construct a `AmazonBedrockLanguageModelOptions` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn AmazonBedrockLanguageModelOptions::from_json(
  json : Json,
) -> AmazonBedrockLanguageModelOptions {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `AiBedrock`.
#external
pub type Service
