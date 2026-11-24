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
