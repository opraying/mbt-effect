// Private JS FFI helpers for `FileSystem.DirectoryEntry` and `FileSystem.File`.

///|
extern "js" fn ffi_dir_entry_name(entry : DirectoryEntry) -> String =
  #| (entry) => entry.name

///|
extern "js" fn ffi_dir_entry_type(entry : DirectoryEntry) -> String =
  #| (entry) => entry.type

///|
/// `file.stat` is a JS property getter returning `Effect<File.Info, PlatformError>`.
extern "js" fn ffi_file_stat(file : File) -> @ffi.Js =
  #| (file) => file.stat

///|
/// `file.sync` is a JS property getter returning `Effect<void, PlatformError>`.
extern "js" fn ffi_file_sync(file : File) -> @ffi.Js =
  #| (file) => file.sync

///|
extern "js" fn ffi_file_seek(
  file : File,
  offset : @ffi.Js,
  from : String,
) -> @ffi.Js =
  #| (file, offset, from) => file.seek(offset, from)

///|
extern "js" fn ffi_file_read_alloc(
  file : File,
  size : Int32,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (file, size, pos) => pos === undefined ? file.readAlloc(size) : file.readAlloc(size, { position: pos })

///|
extern "js" fn ffi_alloc_uint8_array(size : Int32) -> @ffi.Js =
  #| (size) => new Uint8Array(size)

///|
extern "js" fn ffi_uint8_array_slice(buf : @ffi.Js, len : Int32) -> @ffi.Js =
  #| (buf, len) => len === buf.length ? buf : buf.slice(0, len)

///|
extern "js" fn ffi_file_read(
  file : File,
  buf : @ffi.Js,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (file, buf, pos) => pos === undefined ? file.read(buf) : file.read(buf, { position: pos })

///|
extern "js" fn ffi_file_truncate(file : File, length : @ffi.Js) -> @ffi.Js =
  #| (file, length) => length === undefined ? file.truncate() : file.truncate(Number(length))

///|
extern "js" fn ffi_file_write(file : File, data : Bytes) -> @ffi.Js =
  #| (file, data) => file.write(data)

///|
extern "js" fn ffi_file_write_slice(
  file : File,
  data : Bytes,
  offset : Int32,
  len : Int32,
) -> @ffi.Js =
  #| (file, data, offset, len) => file.write(offset === 0 && len === data.length ? data : data.subarray(offset, offset + len))

///|
extern "js" fn ffi_file_write_all(file : File, data : Bytes) -> @ffi.Js =
  #| (file, data) => file.writeAll(data)

///|
extern "js" fn ffi_file_write_all_slice(
  file : File,
  data : Bytes,
  offset : Int32,
  len : Int32,
) -> @ffi.Js =
  #| (file, data, offset, len) => file.writeAll(offset === 0 && len === data.length ? data : data.subarray(offset, offset + len))
