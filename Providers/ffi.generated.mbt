// Generated FFI declarations by scripts/gen-effect.mjs for Providers. Do not edit.

///|
#module("effect/Redacted")
extern "js" fn ffi_redacted_is_redacted(u : @ffi.Js) -> @ffi.Js = "isRedacted"

///|
#module("effect/Redacted")
extern "js" fn ffi_redacted_wipe_unsafe(self_ : @ffi.Js) -> @ffi.Js = "wipeUnsafe"

///|
#module("effect/Redacted")
extern "js" fn ffi_redacted_make_equivalence(
  is_equivalent : @ffi.Js,
) -> @ffi.Js = "makeEquivalence"

///|
#module("effect/Stdio")
extern "js" fn ffi_stdio_make(options : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/Terminal")
extern "js" fn ffi_terminal_is_quit_error(u : @ffi.Js) -> @ffi.Js = "isQuitError"

///|
#module("effect/Terminal")
extern "js" fn ffi_terminal_make(impl_ : @ffi.Js) -> @ffi.Js = "make"
