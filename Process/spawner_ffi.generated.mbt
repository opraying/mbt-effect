// Generated FFI declarations by scripts/gen-mbt.mjs from effect/process/ChildProcessSpawner. Do not edit.

///|
extern "js" fn ffi_exit_code(service : @ffi.Js, command : Command) -> @ffi.Js =
  #| (service, command) => service.exitCode(command)

///|
extern "js" fn ffi_spawn(service : @ffi.Js, command : Command) -> @ffi.Js =
  #| (service, command) => service.spawn(command)

///|
extern "js" fn ffi_stream_string(
  service : @ffi.Js,
  command : Command,
  include_stderr : @ffi.Js,
) -> @ffi.Js =
  #| (service, command, includeStderr) => service.streamString(command, { includeStderr })

///|
extern "js" fn ffi_stream_lines(
  service : @ffi.Js,
  command : Command,
  include_stderr : @ffi.Js,
) -> @ffi.Js =
  #| (service, command, includeStderr) => service.streamLines(command, { includeStderr })

///|
extern "js" fn ffi_lines(
  service : @ffi.Js,
  command : Command,
  include_stderr : @ffi.Js,
) -> @ffi.Js =
  #| (service, command, includeStderr) => service.lines(command, { includeStderr })

///|
extern "js" fn ffi_string(
  service : @ffi.Js,
  command : Command,
  include_stderr : @ffi.Js,
) -> @ffi.Js =
  #| (service, command, includeStderr) => service.string(command, { includeStderr })
