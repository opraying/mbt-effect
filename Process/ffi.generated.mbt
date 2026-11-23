// Generated FFI declarations by scripts/gen-effect.mjs for Process. Do not edit.

///|
#module("effect/process/ChildProcess")
extern "js" fn ffi_child_process_is_command(u : @ffi.Js) -> Bool = "isCommand"

///|
#module("effect/process/ChildProcess")
extern "js" fn ffi_child_process_is_standard_command(command : Command) -> Bool = "isStandardCommand"

///|
#module("effect/process/ChildProcess")
extern "js" fn ffi_child_process_is_piped_command(command : Command) -> Bool = "isPipedCommand"

///|
#module("effect/process/ChildProcess")
extern "js" fn ffi_command_prefix(
  self_ : Command,
  command : String,
  args : @ffi.Js,
) -> @ffi.Js = "prefix"

///|
#module("effect/process/ChildProcess")
extern "js" fn ffi_child_process_parse_fd_name(name : String) -> Double = "parseFdName"

///|
#module("effect/process/ChildProcess")
extern "js" fn ffi_child_process_fd_name(fd : Int32) -> String = "fdName"

///|
#module("effect/process/ChildProcessSpawner")
extern "js" fn ffi_child_process_spawner_process_id(
  unbranded : Int32,
) -> ProcessId = "ProcessId"

///|
#module("effect/process/CommandLine")
extern "js" fn ffi_command_line_quote(
  word : Word,
  options : @ffi.Js,
) -> @ffi.Js = "quote"

///|
#module("effect/process/CommandLine")
extern "js" fn ffi_command_line_join(
  words : FixedArray[@ffi.Js],
  options : @ffi.Js,
) -> @ffi.Js = "join"

///|
#module("effect/process/CommandLine")
extern "js" fn ffi_command_line_display(
  words : FixedArray[@ffi.Js],
  options : @ffi.Js,
) -> String = "display"
