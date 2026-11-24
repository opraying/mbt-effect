// Generated FFI declarations by scripts/gen-effect.mjs for Providers. Do not edit.

///|
#module("effect/Redacted")
extern "js" fn ffi_redacted_is_redacted(u : @ffi.Js) -> Bool = "isRedacted"

///|
#module("effect/Redacted")
extern "js" fn ffi_redacted_wipe_unsafe(self_ : @ffi.Js) -> Bool = "wipeUnsafe"

///|
#module("effect/Redacted")
extern "js" fn ffi_redacted_make_equivalence(
  is_equivalent : Equivalence,
) -> Equivalence = "makeEquivalence"

///|
#module("effect/Stdio")
extern "js" fn ffi_stdio_make(options : StdioOptionsHandle) -> Stdio = "make"

///|
#module("effect/Terminal")
extern "js" fn ffi_terminal_is_quit_error(u : @ffi.Js) -> Bool = "isQuitError"

///|
#module("effect/Terminal")
extern "js" fn ffi_terminal_make(impl_ : TerminalImpl) -> Terminal = "make"
