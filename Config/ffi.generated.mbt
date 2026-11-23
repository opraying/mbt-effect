// Generated FFI declarations by scripts/gen-effect.mjs for Config. Do not edit.

///|
#module("effect/Config")
extern "js" fn ffi_is_config(u : @ffi.Js) -> @ffi.Js = "isConfig"

///|
#module("effect/Config")
extern "js" fn ffi_map_effect(self_ : @ffi.Js, f : @ffi.Js) -> @ffi.Js = "mapEffect"

///|
#module("effect/Config")
extern "js" fn ffi_unwrap(wrapped : @ffi.Js) -> @ffi.Js = "unwrap"

///|
#module("effect/Config")
extern "js" fn ffi_array(value : @ffi.Js, options : @ffi.Js) -> @ffi.Js = "Array"

///|
#module("effect/Config")
extern "js" fn ffi_record(
  key : @ffi.Js,
  value : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "Record"

///|
#module("effect/Config")
extern "js" fn ffi_byte_size(name : @ffi.Js) -> @ffi.Js = "ByteSize"

///|
#module("effect/Config")
extern "js" fn ffi_log_level(name : @ffi.Js) -> @ffi.Js = "LogLevel"

///|
#module("effect/Config")
extern "js" fn ffi_redacted(name : @ffi.Js) -> @ffi.Js = "Redacted"

///|
#module("effect/Config")
extern "js" fn ffi_url(name : @ffi.Js) -> @ffi.Js = "URL"

///|
#module("effect/Config")
extern "js" fn ffi_date(name : @ffi.Js) -> @ffi.Js = "Date"

///|
#module("effect/ConfigProvider")
extern "js" fn ffi_provider_make_value(value : @ffi.Js) -> @ffi.Js = "makeValue"

///|
#module("effect/ConfigProvider")
extern "js" fn ffi_provider_make_record(
  keys : @ffi.Js,
  value : @ffi.Js,
) -> @ffi.Js = "makeRecord"

///|
#module("effect/ConfigProvider")
extern "js" fn ffi_provider_make_array(
  length : @ffi.Js,
  value : @ffi.Js,
) -> @ffi.Js = "makeArray"

///|
#module("effect/ConfigProvider")
extern "js" fn ffi_provider_make(get : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/ConfigProvider")
extern "js" fn ffi_provider_map_input(self_ : @ffi.Js, f : @ffi.Js) -> @ffi.Js = "mapInput"

///|
#module("effect/ConfigProvider")
extern "js" fn ffi_provider_from_dot_env(options : @ffi.Js) -> @ffi.Js = "fromDotEnv"

///|
#module("effect/ConfigProvider")
extern "js" fn ffi_provider_from_dir(options : @ffi.Js) -> @ffi.Js = "fromDir"
