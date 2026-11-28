// Hand-written JS FFI stubs for AiOpenrouter curated bindings.

///|
fn ffi_openrouter_module_prop(module_id : String, name : String) -> @ffi.Js {
  @ffi.ffi_module_export(module_id, name)
}
