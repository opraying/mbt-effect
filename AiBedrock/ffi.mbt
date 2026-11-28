// Hand-written JS FFI stubs for AiBedrock curated bindings.

///|
fn ffi_bedrock_module_prop(module_id : String, name : String) -> @ffi.Js {
  @ffi.ffi_module_export(module_id, name)
}
