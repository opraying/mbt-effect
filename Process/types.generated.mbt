// Generated auxiliary types and named string-union enums by scripts/gen-effect.mjs for Process. Do not edit.

///|
/// - **Extension**: Generated opaque handle for `Process`.
#external
pub type ChildProcessHandle

///|
/// - **Extension**: Generated opaque handle for `Process`.
#external
pub type Command

///|
/// - **Extension**: Generated opaque handle for `Process`.
#external
pub type CommandLineError

///|
/// - **Extension**: Generated opaque handle for `Process`.
#external
pub type ProcessId

///|
/// String-literal union `Format` from `effect/process/CommandLine`.
///
/// - **Extension**: Generated named string-union enum for `Process`.
#derive(Eq)
pub(all) enum Format {
  Posix
  Powershell
  Windows
}

///|
pub extend Format with Eq::{equal, not_equal}

///|
pub impl Show for Format with fn output(self, logger) {
  let s = match self {
    Posix => "posix"
    Powershell => "powershell"
    Windows => "windows"
  }
  logger.write_string(s)
}

///|
pub extend Format with Show::{to_string, output}

///|
/// Parse an upstream string literal into `Format`.
///
/// - **Extension**: Generated enum string parser.
pub fn Format::from_string(s : String) -> Format? {
  match s {
    "posix" => Some(Posix)
    "powershell" => Some(Powershell)
    "windows" => Some(Windows)
    _ => None
  }
}
