// Generated auxiliary types and named string-union enums by scripts/gen-effect.mjs for Protobuf. Do not edit.

///|
/// - **Extension**: Generated opaque handle for `Protobuf`.
#external
pub type ExtensionDescriptor

///|
/// Construct a `ExtensionDescriptor` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn ExtensionDescriptor::from_json(json : Json) -> ExtensionDescriptor {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Protobuf`.
#external
pub type ProtobufMessageError

///|
/// - **Extension**: Generated opaque handle for `Protobuf`.
#external
pub type ProtobufMessageSetExtensionOutOk

///|
/// - **Extension**: Generated opaque handle for `Protobuf`.
#external
pub type ProtobufObject
