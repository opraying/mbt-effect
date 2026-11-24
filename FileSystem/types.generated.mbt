// Generated auxiliary types and named string-union enums by scripts/gen-effect.mjs for FileSystem. Do not edit.

///|
/// - **Extension**: Generated opaque handle for `FileSystem`.
#external
pub type ByteSize

///|
/// - **Extension**: Generated opaque handle for `FileSystem`.
#external
pub type ByteSizeOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `FileSystem`.
#external
pub type DirectoryEntry

///|
/// - **Extension**: Generated opaque handle for `FileSystem`.
#external
pub type File

///|
/// - **Extension**: Generated opaque handle for `FileSystem`.
#external
pub type FileInfo

///|
/// Read the `type` field of `FileInfo`.
///
/// - **Extension**: Generated data-record field getter for `effect/FileSystem.FileSystem.lstat` (`type: Type`).
pub fn FileInfo::type_(self : FileInfo) -> Type {
  Type::from_string(ffi_get_file_info_type_(self).cast()).unwrap_or(
    Type::Unknown,
  )
}

///|
/// Read the `mtime` field of `FileInfo`.
///
/// - **Extension**: Generated data-record field getter for `effect/FileSystem.FileSystem.lstat` (`mtime: Option<Date>`).
pub fn FileInfo::mtime(self : FileInfo) -> Double? {
  let _jo0 = ffi_get_file_info_mtime(self)
  if @ffi.ffi_option_is_some(_jo0) {
    Some(ffi_gen_date_to_ms(@ffi.ffi_option_value(_jo0)))
  } else {
    None
  }
}

///|
/// Read the `atime` field of `FileInfo`.
///
/// - **Extension**: Generated data-record field getter for `effect/FileSystem.FileSystem.lstat` (`atime: Option<Date>`).
pub fn FileInfo::atime(self : FileInfo) -> Double? {
  let _jo0 = ffi_get_file_info_atime(self)
  if @ffi.ffi_option_is_some(_jo0) {
    Some(ffi_gen_date_to_ms(@ffi.ffi_option_value(_jo0)))
  } else {
    None
  }
}

///|
/// Read the `birthtime` field of `FileInfo`.
///
/// - **Extension**: Generated data-record field getter for `effect/FileSystem.FileSystem.lstat` (`birthtime: Option<Date>`).
pub fn FileInfo::birthtime(self : FileInfo) -> Double? {
  let _jo0 = ffi_get_file_info_birthtime(self)
  if @ffi.ffi_option_is_some(_jo0) {
    Some(ffi_gen_date_to_ms(@ffi.ffi_option_value(_jo0)))
  } else {
    None
  }
}

///|
/// Read the `dev` field of `FileInfo`.
///
/// - **Extension**: Generated data-record field getter for `effect/FileSystem.FileSystem.lstat` (`dev: bigint`).
pub fn FileInfo::dev(self : FileInfo) -> Int64 {
  ffi_get_file_info_dev(self)
}

///|
/// Read the `ino` field of `FileInfo`.
///
/// - **Extension**: Generated data-record field getter for `effect/FileSystem.FileSystem.lstat` (`ino: Option<bigint>`).
pub fn FileInfo::ino(self : FileInfo) -> Int64? {
  let _jo0 = ffi_get_file_info_ino(self)
  if @ffi.ffi_option_is_some(_jo0) {
    Some(@ffi.ffi_option_value(_jo0).cast())
  } else {
    None
  }
}

///|
/// Read the `mode` field of `FileInfo`.
///
/// - **Extension**: Generated data-record field getter for `effect/FileSystem.FileSystem.lstat` (`mode: number`).
pub fn FileInfo::mode(self : FileInfo) -> Int32 {
  @ffi.ffi_to_int32(ffi_get_file_info_mode(self))
}

///|
/// Read the `nlink` field of `FileInfo`.
///
/// - **Extension**: Generated data-record field getter for `effect/FileSystem.FileSystem.lstat` (`nlink: Option<bigint>`).
pub fn FileInfo::nlink(self : FileInfo) -> Int64? {
  let _jo0 = ffi_get_file_info_nlink(self)
  if @ffi.ffi_option_is_some(_jo0) {
    Some(@ffi.ffi_option_value(_jo0).cast())
  } else {
    None
  }
}

///|
/// Read the `uid` field of `FileInfo`.
///
/// - **Extension**: Generated data-record field getter for `effect/FileSystem.FileSystem.lstat` (`uid: Option<number>`).
pub fn FileInfo::uid(self : FileInfo) -> Double? {
  let _jo0 = ffi_get_file_info_uid(self)
  if @ffi.ffi_option_is_some(_jo0) {
    Some(@ffi.ffi_option_value(_jo0).cast())
  } else {
    None
  }
}

///|
/// Read the `gid` field of `FileInfo`.
///
/// - **Extension**: Generated data-record field getter for `effect/FileSystem.FileSystem.lstat` (`gid: Option<number>`).
pub fn FileInfo::gid(self : FileInfo) -> Double? {
  let _jo0 = ffi_get_file_info_gid(self)
  if @ffi.ffi_option_is_some(_jo0) {
    Some(@ffi.ffi_option_value(_jo0).cast())
  } else {
    None
  }
}

///|
/// Read the `rdev` field of `FileInfo`.
///
/// - **Extension**: Generated data-record field getter for `effect/FileSystem.FileSystem.lstat` (`rdev: Option<bigint>`).
pub fn FileInfo::rdev(self : FileInfo) -> Int64? {
  let _jo0 = ffi_get_file_info_rdev(self)
  if @ffi.ffi_option_is_some(_jo0) {
    Some(@ffi.ffi_option_value(_jo0).cast())
  } else {
    None
  }
}

///|
/// Read the `blksize` field of `FileInfo`.
///
/// - **Extension**: Generated data-record field getter for `effect/FileSystem.FileSystem.lstat` (`blksize: Option<ByteSize>`).
pub fn FileInfo::blksize(self : FileInfo) -> ByteSize? {
  let _jo0 = ffi_get_file_info_blksize(self)
  if @ffi.ffi_option_is_some(_jo0) {
    Some(@ffi.ffi_option_value(_jo0).cast())
  } else {
    None
  }
}

///|
/// Read the `blocks` field of `FileInfo`.
///
/// - **Extension**: Generated data-record field getter for `effect/FileSystem.FileSystem.lstat` (`blocks: Option<bigint>`).
pub fn FileInfo::blocks(self : FileInfo) -> Int64? {
  let _jo0 = ffi_get_file_info_blocks(self)
  if @ffi.ffi_option_is_some(_jo0) {
    Some(@ffi.ffi_option_value(_jo0).cast())
  } else {
    None
  }
}

///|
/// - **Extension**: Generated opaque handle for `FileSystem`.
#external
pub type FileSystemFileSystem

///|
/// - **Extension**: Generated opaque handle for `FileSystem`.
#external
pub type FileSystemImpl

///|
/// - **Extension**: Generated opaque handle for `FileSystem`.
#external
pub type Ordering

///|
/// - **Extension**: Generated opaque handle for `FileSystem`.
#external
pub type PlatformErrorOptions

///|
/// Construct a `PlatformErrorOptions` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn PlatformErrorOptions::from_json(json : Json) -> PlatformErrorOptions {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `FileSystem`.
#external
pub type WatchEvent

///|
/// String-literal union `Type` from `effect/FileSystem`.
///
/// - **Extension**: Generated named string-union enum for `FileSystem`.
#derive(Eq)
pub(all) enum Type {
  BlockDevice
  CharacterDevice
  Directory
  FIFO
  File
  Socket
  SymbolicLink
  Unknown
}

///|
pub extend Type with Eq::{equal, not_equal}

///|
pub impl Show for Type with fn output(self, logger) {
  let s = match self {
    BlockDevice => "BlockDevice"
    CharacterDevice => "CharacterDevice"
    Directory => "Directory"
    FIFO => "FIFO"
    File => "File"
    Socket => "Socket"
    SymbolicLink => "SymbolicLink"
    Unknown => "Unknown"
  }
  logger.write_string(s)
}

///|
pub extend Type with Show::{to_string, output}

///|
/// Parse an upstream string literal into `Type`.
///
/// - **Extension**: Generated enum string parser.
pub fn Type::from_string(s : String) -> Type? {
  match s {
    "BlockDevice" => Some(BlockDevice)
    "CharacterDevice" => Some(CharacterDevice)
    "Directory" => Some(Directory)
    "FIFO" => Some(FIFO)
    "File" => Some(File)
    "Socket" => Some(Socket)
    "SymbolicLink" => Some(SymbolicLink)
    "Unknown" => Some(Unknown)
    _ => None
  }
}
