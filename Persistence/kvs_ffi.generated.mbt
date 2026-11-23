// Generated FFI declarations by scripts/gen-mbt.mjs from effect/persistence/KeyValueStore. Do not edit.

///|
extern "js" fn ffi_get(service : @ffi.Js, key : String) -> @ffi.Js =
  #| (service, key) => service.get(key)

///|
extern "js" fn ffi_get_uint8_array(service : @ffi.Js, key : String) -> @ffi.Js =
  #| (service, key) => service.getUint8Array(key)

///|
extern "js" fn ffi_remove(service : @ffi.Js, key : String) -> @ffi.Js =
  #| (service, key) => service.remove(key)

///|
extern "js" fn ffi_clear(service : @ffi.Js) -> @ffi.Js =
  #| (service) => service.clear

///|
extern "js" fn ffi_clear_prefix(service : @ffi.Js, prefix : String) -> @ffi.Js =
  #| (service, prefix) => service.clearPrefix(prefix)

///|
extern "js" fn ffi_size(service : @ffi.Js) -> @ffi.Js =
  #| (service) => service.size

///|
extern "js" fn ffi_keys(service : @ffi.Js) -> @ffi.Js =
  #| (service) => service.keys

///|
extern "js" fn ffi_has(service : @ffi.Js, key : String) -> @ffi.Js =
  #| (service, key) => service.has(key)

///|
extern "js" fn ffi_is_empty(service : @ffi.Js) -> @ffi.Js =
  #| (service) => service.isEmpty
