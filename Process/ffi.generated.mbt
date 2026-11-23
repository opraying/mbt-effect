// Generated FFI declarations by scripts/gen-effect.mjs for Process. Do not edit.

///|
#module("effect/process/ChildProcess")
extern "js" fn ffi_child_process_is_command(u : @ffi.Js) -> @ffi.Js = "isCommand"

///|
#module("effect/process/ChildProcess")
extern "js" fn ffi_child_process_is_standard_command(
  command : @ffi.Js,
) -> @ffi.Js = "isStandardCommand"

///|
#module("effect/process/ChildProcess")
extern "js" fn ffi_child_process_is_piped_command(command : @ffi.Js) -> @ffi.Js = "isPipedCommand"

///|
#module("effect/process/ChildProcess")
extern "js" fn ffi_child_process_prefix(
  self_ : @ffi.Js,
  command : @ffi.Js,
  args : @ffi.Js,
) -> @ffi.Js = "prefix"

///|
#module("effect/process/ChildProcess")
extern "js" fn ffi_child_process_parse_fd_name(name : @ffi.Js) -> @ffi.Js = "parseFdName"

///|
#module("effect/process/ChildProcess")
extern "js" fn ffi_child_process_fd_name(fd : @ffi.Js) -> @ffi.Js = "fdName"

///|
#module("effect/process/ChildProcessSpawner")
extern "js" fn ffi_child_process_spawner_process_id(
  unbranded : @ffi.Js,
) -> @ffi.Js = "ProcessId"

///|
#module("effect/process/CommandLine")
extern "js" fn ffi_command_line_quote(
  word : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "quote"

///|
#module("effect/process/CommandLine")
extern "js" fn ffi_command_line_join(
  words : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "join"

///|
#module("effect/process/CommandLine")
extern "js" fn ffi_command_line_display(
  words : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "display"
