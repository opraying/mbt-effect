// Generated FFI declarations by scripts/gen-effect.mjs for Protobuf. Do not edit.

///|
#module("effect/protobuf/ProtobufMessage")
extern "js" fn ffi_message_get_extension(
  message : ProtobufObject,
  extension : ExtensionDescriptor,
) -> @ffi.Js = "getExtension"

///|
#module("effect/protobuf/ProtobufMessage")
extern "js" fn ffi_message_set_extension(
  message : @ffi.Js,
  extension : ExtensionDescriptor,
  value : @ffi.Js,
) -> @ffi.Js = "setExtension"
