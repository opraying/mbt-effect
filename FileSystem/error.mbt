///|
/// Why a platform operation failed: the `SystemErrorTag` of
/// `effect/PlatformError`, plus `BadArgument`.
#derive(Eq, @debug.Debug)
pub(all) enum Reason {
  AlreadyExists
  BadResource
  Busy
  DirectoryNotEmpty
  InvalidData
  NotFound
  PermissionDenied
  TimedOut
  UnexpectedEof
  Unknown
  WouldBlock
  WriteZero
  BadArgument
}

///|
pub extend Reason with Eq::{equal, not_equal}

///|
pub extend Reason with @debug.Debug::{to_repr}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/FileSystem`.
pub fn Reason::name(self : Reason) -> String {
  match self {
    AlreadyExists => "AlreadyExists"
    BadResource => "BadResource"
    Busy => "Busy"
    DirectoryNotEmpty => "DirectoryNotEmpty"
    InvalidData => "InvalidData"
    NotFound => "NotFound"
    PermissionDenied => "PermissionDenied"
    TimedOut => "TimedOut"
    UnexpectedEof => "UnexpectedEof"
    Unknown => "Unknown"
    WouldBlock => "WouldBlock"
    WriteZero => "WriteZero"
    BadArgument => "BadArgument"
  }
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/FileSystem`.
pub fn Reason::from_name(name : String) -> Reason {
  match name {
    "AlreadyExists" => AlreadyExists
    "BadResource" => BadResource
    "Busy" => Busy
    "DirectoryNotEmpty" => DirectoryNotEmpty
    "InvalidData" => InvalidData
    "NotFound" => NotFound
    "PermissionDenied" => PermissionDenied
    "TimedOut" => TimedOut
    "UnexpectedEof" => UnexpectedEof
    "WouldBlock" => WouldBlock
    "WriteZero" => WriteZero
    "BadArgument" => BadArgument
    _ => Unknown
  }
}

///|
/// `PlatformError` of Effect, decoded: match on `reason`.
/// `operation` is "Module.method", `message` the message of the original.
#derive(Eq, @debug.Debug)
pub(all) suberror PlatformError {
  PlatformError(
    reason~ : Reason,
    operation~ : String,
    path~ : String?,
    message~ : String,
  )
}

///|
pub extend PlatformError with Eq::{equal, not_equal}

///|
pub extend PlatformError with @debug.Debug::{to_repr}

///|
pub impl Show for PlatformError with fn output(self, logger) {
  let PlatformError(message~, ..) = self
  logger.write_string(message)
}

///|
pub extend PlatformError with Show::{to_string, output}

///|
/// - **Extension**: MoonBit `suberror` / standard trait accessor helper.
pub fn PlatformError::reason(self : PlatformError) -> Reason {
  let PlatformError(reason~, ..) = self
  reason
}

///|
/// - **Extension**: MoonBit `suberror` / standard trait accessor helper.
pub fn PlatformError::operation(self : PlatformError) -> String {
  let PlatformError(operation~, ..) = self
  operation
}

///|
/// - **Extension**: MoonBit `suberror` / standard trait accessor helper.
pub fn PlatformError::path(self : PlatformError) -> String? {
  let PlatformError(path~, ..) = self
  path
}

///|
/// - **Upstream**: `effect/PlatformError.systemError`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/PlatformError#systemError
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/PlatformError.ts#L230
pub fn PlatformError::message(self : PlatformError) -> String {
  let PlatformError(message~, ..) = self
  message
}

///|
extern "js" fn ffi_error_reason(error : @ffi.Js) -> String =
  #| (error) => (error && error.reason && typeof error.reason._tag === "string") ? error.reason._tag : (error && error._tag === "BadArgument") ? "BadArgument" : "Unknown"

///|
extern "js" fn ffi_error_operation(error : @ffi.Js) -> String =
  #| (error) => (error && error.reason && error.reason.module) ? error.reason.module + "." + error.reason.method : (error && error.module) ? error.module + "." + error.method : ""

///|
/// A path, or undefined (a file descriptor is not a path).
extern "js" fn ffi_error_path(error : @ffi.Js) -> String? =
  #| (error) => (error && error.reason && typeof error.reason.pathOrDescriptor === "string") ? error.reason.pathOrDescriptor : undefined

///|
let sample_platform_error : PlatformError = PlatformError(
  reason=Unknown,
  operation="",
  path=None,
  message="",
)

///|
fn decode_platform_error_val(error : @ffi.Js) -> PlatformError {
  if @ffi.ffi_same_proto(error, @ffi.js(sample_platform_error)) {
    error.cast()
  } else {
    PlatformError(
      reason=Reason::from_name(ffi_error_reason(error)),
      operation=ffi_error_operation(error),
      path=ffi_error_path(error),
      message=@ffi.ffi_error_message(error),
    )
  }
}

///|
/// Full-fidelity decoder from a raw upstream `PlatformError` into MoonBit
/// `PlatformError` (preserving `reason`, `operation`, `path`, and `message`).
///
/// - **Extension**: MoonBit `suberror` raw error decoder in `opraying/effect/FileSystem`.
pub fn PlatformError::from_raw(raw : @Effect.RawError) -> PlatformError {
  decode_platform_error_val(@ffi.js(raw))
}

///|
/// Construct a `BadArgument` `PlatformError` (`PlatformError.BadArgument`).
///
/// - **Upstream**: `effect/PlatformError.BadArgument`
pub fn PlatformError::bad_argument(
  operation~ : String,
  message~ : String,
  path? : String,
) -> PlatformError {
  PlatformError(reason=BadArgument, operation~, path~, message~)
}

///|
/// Construct a `SystemError` `PlatformError` (`PlatformError.SystemError`).
///
/// - **Upstream**: `effect/PlatformError.SystemError`
pub fn PlatformError::system_error(
  reason~ : Reason,
  operation~ : String,
  message~ : String,
  path? : String,
) -> PlatformError {
  PlatformError(reason~, operation~, path~, message~)
}

///|
#module("effect/PlatformError")
extern "js" fn ffi_system_error(options : @ffi.Js) -> @ffi.Js = "systemError"

///|
extern "js" fn ffi_system_error_options(
  reason : String,
  operation : String,
  path : String,
  description : String,
) -> @ffi.Js =
  #| (reason, operation, path, description) => ({ _tag: reason, module: "FileSystem", method: operation, pathOrDescriptor: path, description })

///|
/// A failing effect with a real `PlatformError` (so TypeScript code using a
/// FileSystem written in MoonBit sees what it expects).
fn failure(
  reason : Reason,
  operation : String,
  path : String,
  description : String,
) -> @ffi.Js {
  @ffi.ffi_fail(
    ffi_system_error(
      ffi_system_error_options(reason.name(), operation, path, description),
    ),
  )
}

// ---- File.Info -------------------------------------------------------------------

///|
extern "js" fn ffi_info_type(info : @ffi.Js) -> String =
  #| (info) => info.type

///|
#module("effect/ByteSize")
extern "js" fn ffi_byte_size_to_bigint(size : @ffi.Js) -> @ffi.Js = "toBigInt"

///|
extern "js" fn ffi_info_size(info : @ffi.Js) -> @ffi.Js =
  #| (info) => info.size

///|
extern "js" fn ffi_number(value : @ffi.Js) -> Double =
  #| (value) => Number(value)

///|
/// "File", "Directory", "SymbolicLink", ...
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/FileSystem`.
pub fn FileInfo::kind(self : FileInfo) -> String {
  ffi_info_type(@ffi.js(self))
}

///|
/// - **Upstream**: `effect/FileSystem.isFile`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/FileSystem#isFile
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/FileSystem.ts#L890
pub fn FileInfo::is_file(self : FileInfo) -> Bool {
  self.kind() == "File"
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/FileSystem`.
pub fn FileInfo::is_directory(self : FileInfo) -> Bool {
  self.kind() == "Directory"
}

///|
/// Whether this file info describes a symbolic link (`type_() is Type::SymbolicLink`).
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/FileSystem`.
pub fn FileInfo::is_symlink(self : FileInfo) -> Bool {
  self.kind() == "SymbolicLink"
}

///|
/// Size in bytes.
///
/// - **Upstream**: `effect/ByteSize.toBigInt`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ByteSize#toBigInt
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ByteSize.ts#L490
pub fn FileInfo::size(self : FileInfo) -> Double {
  ffi_number(ffi_byte_size_to_bigint(ffi_info_size(@ffi.js(self))))
}

// ---- WatchEvent ------------------------------------------------------------------

///|
extern "js" fn ffi_watch_tag(ev : @ffi.Js) -> String =
  #| (ev) => ev._tag

///|
extern "js" fn ffi_watch_path(ev : @ffi.Js) -> String =
  #| (ev) => ev.path

///|
/// Structured kind of a `FileSystem::watch` event (`"Create"`, `"Update"`, `"Remove"`).
///
/// - **Extension**: MoonBit idiomatic enum over `WatchEvent._tag` in `opraying/effect/FileSystem`.
#derive(Eq)
pub(all) enum WatchEventKind {
  Create
  Update
  Remove
  Unknown(String)
}

///|
pub extend WatchEventKind with Eq::{equal, not_equal}

///|
pub impl Show for WatchEventKind with fn output(self, logger) {
  match self {
    Create => logger.write_string("Create")
    Update => logger.write_string("Update")
    Remove => logger.write_string("Remove")
    Unknown(raw) => logger.write_string("Unknown(\{raw})")
  }
}

///|
pub extend WatchEventKind with Show::{to_string, output}

///|
/// `"Create"`, `"Update"`, or `"Remove"`.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/FileSystem`.
pub fn WatchEvent::kind(self : WatchEvent) -> String {
  ffi_watch_tag(@ffi.js(self))
}

///|
/// Pattern-matchable `WatchEventKind` for this event.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/FileSystem`.
pub fn WatchEvent::event_kind(self : WatchEvent) -> WatchEventKind {
  match self.kind() {
    "Create" => Create
    "Update" => Update
    "Remove" => Remove
    other => Unknown(other)
  }
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/FileSystem`.
pub fn WatchEvent::path(self : WatchEvent) -> String {
  ffi_watch_path(@ffi.js(self))
}

///|
pub impl[R : HasFileSystem] HasFileSystem for @Effect.WithScope[R] with fn file_system_cap(
  self,
) {
  self.inner.file_system_cap()
}
