// Generated FFI declarations by scripts/gen-mbt.mjs from effect/FileSystem. Do not edit.

///|
extern "js" fn ffi_access(
  service : @ffi.Js,
  path : String,
  ok : @ffi.Js,
  readable : @ffi.Js,
  writable : @ffi.Js,
) -> @ffi.Js =
  #| (service, path, ok, readable, writable) => service.access(path, { ok, readable, writable })

///|
extern "js" fn ffi_copy(
  service : @ffi.Js,
  from_path : String,
  to_path : String,
  overwrite : @ffi.Js,
  preserve_timestamps : @ffi.Js,
) -> @ffi.Js =
  #| (service, fromPath, toPath, overwrite, preserveTimestamps) => service.copy(fromPath, toPath, { overwrite, preserveTimestamps })

///|
extern "js" fn ffi_copy_file(
  service : @ffi.Js,
  from_path : String,
  to_path : String,
) -> @ffi.Js =
  #| (service, fromPath, toPath) => service.copyFile(fromPath, toPath)

///|
extern "js" fn ffi_chmod(
  service : @ffi.Js,
  path : String,
  mode : Int32,
) -> @ffi.Js =
  #| (service, path, mode) => service.chmod(path, mode)

///|
extern "js" fn ffi_chown(
  service : @ffi.Js,
  path : String,
  uid : Int32,
  gid : Int32,
) -> @ffi.Js =
  #| (service, path, uid, gid) => service.chown(path, uid, gid)

///|
extern "js" fn ffi_glob(
  service : @ffi.Js,
  pattern : String,
  root : String?,
  dot : @ffi.Js,
) -> @ffi.Js =
  #| (service, pattern, root, dot) => service.glob(pattern, { root, dot })

///|
extern "js" fn ffi_exists(service : @ffi.Js, path : String) -> @ffi.Js =
  #| (service, path) => service.exists(path)

///|
extern "js" fn ffi_link(
  service : @ffi.Js,
  from_path : String,
  to_path : String,
) -> @ffi.Js =
  #| (service, fromPath, toPath) => service.link(fromPath, toPath)

///|
extern "js" fn ffi_lstat(service : @ffi.Js, path : String) -> @ffi.Js =
  #| (service, path) => service.lstat(path)

///|
extern "js" fn ffi_make_directory(
  service : @ffi.Js,
  path : String,
  recursive : @ffi.Js,
  mode : Int32?,
) -> @ffi.Js =
  #| (service, path, recursive, mode) => service.makeDirectory(path, { recursive, mode })

///|
extern "js" fn ffi_make_temp_directory(
  service : @ffi.Js,
  directory : String?,
  prefix : String?,
) -> @ffi.Js =
  #| (service, directory, prefix) => service.makeTempDirectory({ directory, prefix })

///|
extern "js" fn ffi_make_temp_directory_scoped(
  service : @ffi.Js,
  directory : String?,
  prefix : String?,
) -> @ffi.Js =
  #| (service, directory, prefix) => service.makeTempDirectoryScoped({ directory, prefix })

///|
extern "js" fn ffi_make_temp_file(
  service : @ffi.Js,
  directory : String?,
  prefix : String?,
  suffix : String?,
) -> @ffi.Js =
  #| (service, directory, prefix, suffix) => service.makeTempFile({ directory, prefix, suffix })

///|
extern "js" fn ffi_make_temp_file_scoped(
  service : @ffi.Js,
  directory : String?,
  prefix : String?,
  suffix : String?,
) -> @ffi.Js =
  #| (service, directory, prefix, suffix) => service.makeTempFileScoped({ directory, prefix, suffix })

///|
extern "js" fn ffi_read_directory(
  service : @ffi.Js,
  path : String,
  recursive : @ffi.Js,
) -> @ffi.Js =
  #| (service, path, recursive) => service.readDirectory(path, { recursive })

///|
extern "js" fn ffi_read_file(service : @ffi.Js, path : String) -> @ffi.Js =
  #| (service, path) => service.readFile(path)

///|
extern "js" fn ffi_read_file_string(
  service : @ffi.Js,
  path : String,
  encoding : String?,
) -> @ffi.Js =
  #| (service, path, encoding) => service.readFileString(path, encoding)

///|
extern "js" fn ffi_read_link(service : @ffi.Js, path : String) -> @ffi.Js =
  #| (service, path) => service.readLink(path)

///|
extern "js" fn ffi_real_path(service : @ffi.Js, path : String) -> @ffi.Js =
  #| (service, path) => service.realPath(path)

///|
extern "js" fn ffi_remove(
  service : @ffi.Js,
  path : String,
  recursive : @ffi.Js,
  force : @ffi.Js,
) -> @ffi.Js =
  #| (service, path, recursive, force) => service.remove(path, { recursive, force })

///|
extern "js" fn ffi_rename(
  service : @ffi.Js,
  old_path : String,
  new_path : String,
) -> @ffi.Js =
  #| (service, oldPath, newPath) => service.rename(oldPath, newPath)

///|
extern "js" fn ffi_sink(
  service : @ffi.Js,
  path : String,
  flag : String?,
  mode : Int32?,
) -> @ffi.Js =
  #| (service, path, flag, mode) => service.sink(path, { flag, mode })

///|
extern "js" fn ffi_stat(service : @ffi.Js, path : String) -> @ffi.Js =
  #| (service, path) => service.stat(path)

///|
extern "js" fn ffi_stream(
  service : @ffi.Js,
  path : String,
  bytes_to_read : Int32?,
  chunk_size : Int32?,
  offset : Int32?,
) -> @ffi.Js =
  #| (service, path, bytesToRead, chunkSize, offset) => service.stream(path, { bytesToRead, chunkSize, offset })

///|
extern "js" fn ffi_symlink(
  service : @ffi.Js,
  from_path : String,
  to_path : String,
) -> @ffi.Js =
  #| (service, fromPath, toPath) => service.symlink(fromPath, toPath)

///|
extern "js" fn ffi_truncate(
  service : @ffi.Js,
  path : String,
  length : Int32?,
) -> @ffi.Js =
  #| (service, path, length) => service.truncate(path, length)

///|
extern "js" fn ffi_utimes(
  service : @ffi.Js,
  path : String,
  atime : Double,
  mtime : Double,
) -> @ffi.Js =
  #| (service, path, atime, mtime) => service.utimes(path, atime, mtime)

///|
extern "js" fn ffi_watch(
  service : @ffi.Js,
  path : String,
  recursive : @ffi.Js,
) -> @ffi.Js =
  #| (service, path, recursive) => service.watch(path, { recursive })

///|
extern "js" fn ffi_write_file(
  service : @ffi.Js,
  path : String,
  data : Bytes,
  flag : String?,
  mode : Int32?,
) -> @ffi.Js =
  #| (service, path, data, flag, mode) => service.writeFile(path, data, { flag, mode })

///|
extern "js" fn ffi_write_file_string(
  service : @ffi.Js,
  path : String,
  data : String,
  flag : String?,
  mode : Int32?,
) -> @ffi.Js =
  #| (service, path, data, flag, mode) => service.writeFileString(path, data, { flag, mode })
