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
extern "js" fn ffi_child_process_parse_fd_name(name : String) -> @ffi.Js = "parseFdName"

///|
#module("effect/process/ChildProcess")
extern "js" fn ffi_child_process_fd_name(fd : Int32) -> String = "fdName"

///|
#module("effect/process/ChildProcessSpawner")
extern "js" fn ffi_child_process_spawner_process_id(
  unbranded : Double,
) -> ProcessId = "ProcessId"

///|
extern "js" fn ffi_opts_command_line_options(format : @ffi.Js) -> @ffi.Js =
  #| (format) => {
  #|   const _o = {};
  #|   if (format !== undefined) _o["format"] = format;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/process/CommandLine")
extern "js" fn ffi_command_line_quote(
  word : String,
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
) -> String = "display"
