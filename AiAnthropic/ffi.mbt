// Hand-written JS FFI stubs for AiAnthropic curated bindings.

///|
fn ffi_anthropic_module_prop(module_id : String, name : String) -> @ffi.Js {
  @ffi.ffi_module_export(module_id, name)
}
