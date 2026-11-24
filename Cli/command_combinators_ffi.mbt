// Package-local FFI bindings for WS-2 hand-written Cli Command combinators.
// All signatures strictly adhere to MoonBit v0.10.20 --target js ABI rules.

///|
#module("effect/cli/Command")
extern "js" fn ffi_cli_cmd_make_spec(
  name : String,
  config : @ffi.Js,
) -> @ffi.Js = "make"

///|
#module("effect/cli/Command")
extern "js" fn ffi_cli_cmd_with_handler(
  cmd : @ffi.Js,
  handler : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "withHandler"

///|
#module("effect/cli/Command")
extern "js" fn ffi_cli_cmd_with_alias(
  cmd : @ffi.Js,
  alias_ : String,
) -> @ffi.Js = "withAlias"
