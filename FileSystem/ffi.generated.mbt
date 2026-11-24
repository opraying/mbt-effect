// Generated FFI declarations by scripts/gen-effect.mjs for FileSystem. Do not edit.

///|
#module("effect/ByteSize")
extern "js" fn ffi_byte_size_from_string_unsafe(input : String) -> ByteSize = "fromStringUnsafe"

///|
#module("effect/ByteSize")
extern "js" fn ffi_byte_size_from_string(input : String) -> @ffi.Js = "fromString"

///|
#module("effect/ByteSize")
extern "js" fn ffi_byte_size_from_input_unsafe(input : @ffi.Js) -> ByteSize = "fromInputUnsafe"

///|
#module("effect/ByteSize")
extern "js" fn ffi_byte_size_from_input(input : @ffi.Js) -> @ffi.Js = "fromInput"

///|
#module("effect/ByteSize")
extern "js" fn ffi_byte_size_kilobytes(value : @ffi.Js) -> ByteSize = "kilobytes"

///|
#module("effect/ByteSize")
extern "js" fn ffi_byte_size_megabytes(value : @ffi.Js) -> ByteSize = "megabytes"

///|
#module("effect/ByteSize")
extern "js" fn ffi_byte_size_gigabytes(value : @ffi.Js) -> ByteSize = "gigabytes"

///|
#module("effect/ByteSize")
extern "js" fn ffi_byte_size_terabytes(value : @ffi.Js) -> ByteSize = "terabytes"

///|
#module("effect/ByteSize")
extern "js" fn ffi_byte_size_petabytes(value : @ffi.Js) -> ByteSize = "petabytes"

///|
#module("effect/ByteSize")
extern "js" fn ffi_byte_size_exabytes(value : @ffi.Js) -> ByteSize = "exabytes"

///|
#module("effect/ByteSize")
extern "js" fn ffi_byte_size_zettabytes(value : @ffi.Js) -> ByteSize = "zettabytes"

///|
#module("effect/ByteSize")
extern "js" fn ffi_byte_size_yottabytes(value : @ffi.Js) -> ByteSize = "yottabytes"

///|
#module("effect/ByteSize")
extern "js" fn ffi_byte_size_ronnabytes(value : @ffi.Js) -> ByteSize = "ronnabytes"

///|
#module("effect/ByteSize")
extern "js" fn ffi_byte_size_quettabytes(value : @ffi.Js) -> ByteSize = "quettabytes"

///|
#module("effect/ByteSize")
extern "js" fn ffi_byte_size_kibibytes(value : @ffi.Js) -> ByteSize = "kibibytes"

///|
#module("effect/ByteSize")
extern "js" fn ffi_byte_size_mebibytes(value : @ffi.Js) -> ByteSize = "mebibytes"

///|
#module("effect/ByteSize")
extern "js" fn ffi_byte_size_gibibytes(value : @ffi.Js) -> ByteSize = "gibibytes"

///|
#module("effect/ByteSize")
extern "js" fn ffi_byte_size_tebibytes(value : @ffi.Js) -> ByteSize = "tebibytes"

///|
#module("effect/ByteSize")
extern "js" fn ffi_byte_size_pebibytes(value : @ffi.Js) -> ByteSize = "pebibytes"

///|
#module("effect/ByteSize")
extern "js" fn ffi_byte_size_exbibytes(value : @ffi.Js) -> ByteSize = "exbibytes"

///|
#module("effect/ByteSize")
extern "js" fn ffi_byte_size_zebibytes(value : @ffi.Js) -> ByteSize = "zebibytes"

///|
#module("effect/ByteSize")
extern "js" fn ffi_byte_size_yobibytes(value : @ffi.Js) -> ByteSize = "yobibytes"

///|
#module("effect/ByteSize")
extern "js" fn ffi_byte_size_is_byte_size(input : @ffi.Js) -> Bool = "isByteSize"

///|
#module("effect/ByteSize")
extern "js" fn ffi_byte_size_is_zero(self_ : ByteSize) -> Bool = "isZero"

///|
#module("effect/ByteSize")
extern "js" fn ffi_byte_size_to_number(self_ : ByteSize) -> @ffi.Js = "toNumber"

///|
#module("effect/ByteSize")
extern "js" fn ffi_byte_size_to_number_unsafe(self_ : ByteSize) -> Double = "toNumberUnsafe"

///|
#module("effect/ByteSize")
extern "js" fn ffi_byte_size_to_unit(self_ : ByteSize, unit : String) -> Double = "toUnit"

///|
#module("effect/ByteSize")
extern "js" fn ffi_byte_size_order(
  self_ : ByteSize,
  that : ByteSize,
) -> Ordering = "Order"

///|
#module("effect/ByteSize")
extern "js" fn ffi_byte_size_equivalence(
  self_ : ByteSize,
  that : ByteSize,
) -> Bool = "Equivalence"

///|
#module("effect/ByteSize")
extern "js" fn ffi_byte_size_between(
  self_ : ByteSize,
  options : ByteSizeOptionsHandle,
) -> Bool = "between"

///|
#module("effect/ByteSize")
extern "js" fn ffi_byte_size_min(self_ : ByteSize, that : ByteSize) -> ByteSize = "min"

///|
#module("effect/ByteSize")
extern "js" fn ffi_byte_size_max(self_ : ByteSize, that : ByteSize) -> ByteSize = "max"

///|
#module("effect/ByteSize")
extern "js" fn ffi_byte_size_clamp(
  self_ : ByteSize,
  options : ByteSizeOptionsHandle,
) -> ByteSize = "clamp"

///|
#module("effect/ByteSize")
extern "js" fn ffi_byte_size_is_less_than(
  self_ : ByteSize,
  that : ByteSize,
) -> Bool = "isLessThan"

///|
#module("effect/ByteSize")
extern "js" fn ffi_byte_size_is_less_than_or_equal_to(
  self_ : ByteSize,
  that : ByteSize,
) -> Bool = "isLessThanOrEqualTo"

///|
#module("effect/ByteSize")
extern "js" fn ffi_byte_size_is_greater_than(
  self_ : ByteSize,
  that : ByteSize,
) -> Bool = "isGreaterThan"

///|
#module("effect/ByteSize")
extern "js" fn ffi_byte_size_is_greater_than_or_equal_to(
  self_ : ByteSize,
  that : ByteSize,
) -> Bool = "isGreaterThanOrEqualTo"

///|
#module("effect/ByteSize")
extern "js" fn ffi_byte_size_equals(self_ : ByteSize, that : ByteSize) -> Bool = "equals"

///|
#module("effect/ByteSize")
extern "js" fn ffi_byte_size_sum(self_ : ByteSize, that : ByteSize) -> ByteSize = "sum"

///|
#module("effect/ByteSize")
extern "js" fn ffi_byte_size_subtract(
  self_ : ByteSize,
  that : ByteSize,
) -> @ffi.Js = "subtract"

///|
#module("effect/ByteSize")
extern "js" fn ffi_byte_size_subtract_unsafe(
  self_ : ByteSize,
  that : ByteSize,
) -> ByteSize = "subtractUnsafe"

///|
#module("effect/ByteSize")
extern "js" fn ffi_byte_size_times(
  self_ : ByteSize,
  multiplier : @ffi.Js,
) -> @ffi.Js = "times"

///|
#module("effect/ByteSize")
extern "js" fn ffi_byte_size_divide(
  self_ : ByteSize,
  divisor : @ffi.Js,
) -> @ffi.Js = "divide"

///|
extern "js" fn ffi_opts_byte_size_options(
  precision : @ffi.Js,
  trailing_zeros : @ffi.Js,
  system : @ffi.Js,
  unit : @ffi.Js,
) -> @ffi.Js =
  #| (precision, trailingZeros, system, unit) => {
  #|   const _o = {};
  #|   if (precision !== undefined) _o["precision"] = precision;
  #|   if (trailingZeros !== undefined) _o["trailingZeros"] = trailingZeros;
  #|   if (system !== undefined) _o["system"] = system;
  #|   if (unit !== undefined) _o["unit"] = unit;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/ByteSize")
extern "js" fn ffi_byte_size_format(
  self_ : ByteSize,
  options : @ffi.Js,
) -> String = "format"

///|
extern "js" fn ffi_opts_file_system_options(
  ok : @ffi.Js,
  readable : @ffi.Js,
  writable : @ffi.Js,
) -> @ffi.Js =
  #| (ok, readable, writable) => {
  #|   const _o = {};
  #|   if (ok !== undefined) _o["ok"] = ok;
  #|   if (readable !== undefined) _o["readable"] = readable;
  #|   if (writable !== undefined) _o["writable"] = writable;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_svc_file_system_access(
  self_ : FileSystem,
  path : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, path, options) => self_.access(path, options)

///|
extern "js" fn ffi_opts_file_system_options_2(
  overwrite : @ffi.Js,
  preserve_timestamps : @ffi.Js,
) -> @ffi.Js =
  #| (overwrite, preserveTimestamps) => {
  #|   const _o = {};
  #|   if (overwrite !== undefined) _o["overwrite"] = overwrite;
  #|   if (preserveTimestamps !== undefined) _o["preserveTimestamps"] = preserveTimestamps;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_svc_file_system_copy(
  self_ : FileSystem,
  from_path : String,
  to_path : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, fromPath, toPath, options) => self_.copy(fromPath, toPath, options)

///|
extern "js" fn ffi_svc_file_system_copy_file(
  self_ : FileSystem,
  from_path : String,
  to_path : String,
) -> @ffi.Js =
  #| (self_, fromPath, toPath) => self_.copyFile(fromPath, toPath)

///|
extern "js" fn ffi_svc_file_system_chmod(
  self_ : FileSystem,
  path : String,
  mode : Int32,
) -> @ffi.Js =
  #| (self_, path, mode) => self_.chmod(path, mode)

///|
extern "js" fn ffi_svc_file_system_chown(
  self_ : FileSystem,
  path : String,
  uid : Int32,
  gid : Int32,
) -> @ffi.Js =
  #| (self_, path, uid, gid) => self_.chown(path, uid, gid)

///|
extern "js" fn ffi_opts_file_system_options_3(
  root : @ffi.Js,
  exclude : @ffi.Js,
  dot : @ffi.Js,
) -> @ffi.Js =
  #| (root, exclude, dot) => {
  #|   const _o = {};
  #|   if (root !== undefined) _o["root"] = root;
  #|   if (exclude !== undefined) _o["exclude"] = exclude;
  #|   if (dot !== undefined) _o["dot"] = dot;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_svc_file_system_glob(
  self_ : FileSystem,
  pattern : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, pattern, options) => self_.glob(pattern, options)

///|
extern "js" fn ffi_svc_file_system_exists(
  self_ : FileSystem,
  path : String,
) -> @ffi.Js =
  #| (self_, path) => self_.exists(path)

///|
extern "js" fn ffi_svc_file_system_link(
  self_ : FileSystem,
  from_path : String,
  to_path : String,
) -> @ffi.Js =
  #| (self_, fromPath, toPath) => self_.link(fromPath, toPath)

///|
extern "js" fn ffi_svc_file_system_lstat(
  self_ : FileSystem,
  path : String,
) -> @ffi.Js =
  #| (self_, path) => self_.lstat(path)

///|
extern "js" fn ffi_opts_file_system_options_4(
  recursive : @ffi.Js,
  mode : @ffi.Js,
) -> @ffi.Js =
  #| (recursive, mode) => {
  #|   const _o = {};
  #|   if (recursive !== undefined) _o["recursive"] = recursive;
  #|   if (mode !== undefined) _o["mode"] = mode;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_svc_file_system_make_directory(
  self_ : FileSystem,
  path : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, path, options) => self_.makeDirectory(path, options)

///|
extern "js" fn ffi_opts_file_system_options_5(
  directory : @ffi.Js,
  prefix : @ffi.Js,
) -> @ffi.Js =
  #| (directory, prefix) => {
  #|   const _o = {};
  #|   if (directory !== undefined) _o["directory"] = directory;
  #|   if (prefix !== undefined) _o["prefix"] = prefix;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_svc_file_system_make_temp_directory(
  self_ : FileSystem,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.makeTempDirectory(options)

///|
extern "js" fn ffi_svc_file_system_make_temp_directory_scoped(
  self_ : FileSystem,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.makeTempDirectoryScoped(options)

///|
extern "js" fn ffi_opts_file_system_options_6(
  directory : @ffi.Js,
  prefix : @ffi.Js,
  suffix : @ffi.Js,
) -> @ffi.Js =
  #| (directory, prefix, suffix) => {
  #|   const _o = {};
  #|   if (directory !== undefined) _o["directory"] = directory;
  #|   if (prefix !== undefined) _o["prefix"] = prefix;
  #|   if (suffix !== undefined) _o["suffix"] = suffix;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_svc_file_system_make_temp_file(
  self_ : FileSystem,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.makeTempFile(options)

///|
extern "js" fn ffi_svc_file_system_make_temp_file_scoped(
  self_ : FileSystem,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.makeTempFileScoped(options)

///|
extern "js" fn ffi_opts_file_system_options_7(
  flag : @ffi.Js,
  mode : @ffi.Js,
  no_follow : @ffi.Js,
) -> @ffi.Js =
  #| (flag, mode, noFollow) => {
  #|   const _o = {};
  #|   if (flag !== undefined) _o["flag"] = flag;
  #|   if (mode !== undefined) _o["mode"] = mode;
  #|   if (noFollow !== undefined) _o["noFollow"] = noFollow;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_svc_file_system_open_(
  self_ : FileSystem,
  path : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, path, options) => self_.open(path, options)

///|
extern "js" fn ffi_opts_file_system_options_8(recursive : @ffi.Js) -> @ffi.Js =
  #| (recursive) => {
  #|   const _o = {};
  #|   if (recursive !== undefined) _o["recursive"] = recursive;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_svc_file_system_read_directory(
  self_ : FileSystem,
  path : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, path, options) => self_.readDirectory(path, options)

///|
extern "js" fn ffi_svc_file_system_read_directory_entries(
  self_ : FileSystem,
  path : String,
) -> @ffi.Js =
  #| (self_, path) => self_.readDirectoryEntries(path)

///|
extern "js" fn ffi_svc_file_system_read_file(
  self_ : FileSystem,
  path : String,
) -> @ffi.Js =
  #| (self_, path) => self_.readFile(path)

///|
extern "js" fn ffi_svc_file_system_read_file_string(
  self_ : FileSystem,
  path : String,
  encoding : @ffi.Js,
) -> @ffi.Js =
  #| (self_, path, encoding) => self_.readFileString(path, encoding)

///|
extern "js" fn ffi_svc_file_system_read_link(
  self_ : FileSystem,
  path : String,
) -> @ffi.Js =
  #| (self_, path) => self_.readLink(path)

///|
extern "js" fn ffi_svc_file_system_real_path(
  self_ : FileSystem,
  path : String,
) -> @ffi.Js =
  #| (self_, path) => self_.realPath(path)

///|
extern "js" fn ffi_opts_file_system_options_9(
  recursive : @ffi.Js,
  force : @ffi.Js,
) -> @ffi.Js =
  #| (recursive, force) => {
  #|   const _o = {};
  #|   if (recursive !== undefined) _o["recursive"] = recursive;
  #|   if (force !== undefined) _o["force"] = force;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_svc_file_system_remove(
  self_ : FileSystem,
  path : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, path, options) => self_.remove(path, options)

///|
extern "js" fn ffi_svc_file_system_rename(
  self_ : FileSystem,
  old_path : String,
  new_path : String,
) -> @ffi.Js =
  #| (self_, oldPath, newPath) => self_.rename(oldPath, newPath)

///|
extern "js" fn ffi_opts_file_system_options_10(
  flag : @ffi.Js,
  mode : @ffi.Js,
) -> @ffi.Js =
  #| (flag, mode) => {
  #|   const _o = {};
  #|   if (flag !== undefined) _o["flag"] = flag;
  #|   if (mode !== undefined) _o["mode"] = mode;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_svc_file_system_sink(
  self_ : FileSystem,
  path : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, path, options) => self_.sink(path, options)

///|
fn _gen_decode_err_platform_error(e : @ffi.Js) -> @ffi.Js {
  if @ffi.ffi_is_mbt_error(e) {
    e
  } else {
    @ffi.js(PlatformError::from_raw(e.cast()))
  }
}

///|
extern "js" fn ffi_svc_file_system_stat(
  self_ : FileSystem,
  path : String,
) -> @ffi.Js =
  #| (self_, path) => self_.stat(path)

///|
extern "js" fn ffi_opts_file_system_options_11(
  bytes_to_read : @ffi.Js,
  chunk_size : @ffi.Js,
  offset : @ffi.Js,
) -> @ffi.Js =
  #| (bytesToRead, chunkSize, offset) => {
  #|   const _o = {};
  #|   if (bytesToRead !== undefined) _o["bytesToRead"] = bytesToRead;
  #|   if (chunkSize !== undefined) _o["chunkSize"] = chunkSize;
  #|   if (offset !== undefined) _o["offset"] = offset;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_svc_file_system_stream(
  self_ : FileSystem,
  path : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, path, options) => self_.stream(path, options)

///|
extern "js" fn ffi_svc_file_system_symlink(
  self_ : FileSystem,
  from_path : String,
  to_path : String,
) -> @ffi.Js =
  #| (self_, fromPath, toPath) => self_.symlink(fromPath, toPath)

///|
extern "js" fn ffi_svc_file_system_truncate(
  self_ : FileSystem,
  path : String,
  length : @ffi.Js,
) -> @ffi.Js =
  #| (self_, path, length) => self_.truncate(path, length)

///|
extern "js" fn ffi_svc_file_system_utimes(
  self_ : FileSystem,
  path : String,
  atime : Double,
  mtime : Double,
) -> @ffi.Js =
  #| (self_, path, atime, mtime) => self_.utimes(path, atime, mtime)

///|
extern "js" fn ffi_opts_file_system_options_12(
  recursive : @ffi.Js,
  on_ready : @ffi.Js,
) -> @ffi.Js =
  #| (recursive, onReady) => {
  #|   const _o = {};
  #|   if (recursive !== undefined) _o["recursive"] = recursive;
  #|   if (onReady !== undefined) _o["onReady"] = onReady;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_svc_file_system_watch(
  self_ : FileSystem,
  path : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, path, options) => self_.watch(path, options)

///|
extern "js" fn ffi_svc_file_system_write_file(
  self_ : FileSystem,
  path : String,
  data : Bytes,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, path, data, options) => self_.writeFile(path, data, options)

///|
extern "js" fn ffi_svc_file_system_write_file_string(
  self_ : FileSystem,
  path : String,
  data : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, path, data, options) => self_.writeFileString(path, data, options)

///|
#module("effect/FileSystem")
extern "js" fn ffi_make(impl_ : FileSystemImpl) -> FileSystem = "make"

///|
#module("effect/FileSystem")
extern "js" fn ffi_layer_noop(file_system : FileSystemFileSystem) -> @ffi.Js = "layerNoop"

///|
extern "js" fn ffi_svc_watch_backend_register(
  self_ : WatchBackend,
  path : String,
  stat : FileInfo,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, path, stat, options) => self_.register(path, stat, options)

///|
#module("effect/PlatformError")
extern "js" fn ffi_platform_error_is_platform_error(u : @ffi.Js) -> Bool = "isPlatformError"

///|
#module("effect/PlatformError")
extern "js" fn ffi_platform_error_bad_argument(options : @ffi.Js) -> @ffi.Js = "badArgument"

///|
extern "js" fn ffi_get_file_info_type_(self_ : FileInfo) -> @ffi.Js =
  #| (self_) => self_.type

///|
extern "js" fn ffi_get_file_info_mtime(self_ : FileInfo) -> @ffi.Js =
  #| (self_) => self_.mtime

///|
extern "js" fn ffi_gen_date_to_ms(d : @ffi.Js) -> Double =
  #| (d) => d.getTime()

///|
extern "js" fn ffi_get_file_info_atime(self_ : FileInfo) -> @ffi.Js =
  #| (self_) => self_.atime

///|
extern "js" fn ffi_get_file_info_birthtime(self_ : FileInfo) -> @ffi.Js =
  #| (self_) => self_.birthtime

///|
extern "js" fn ffi_get_file_info_dev(self_ : FileInfo) -> Int64 =
  #| (self_) => self_.dev

///|
extern "js" fn ffi_get_file_info_ino(self_ : FileInfo) -> @ffi.Js =
  #| (self_) => self_.ino

///|
extern "js" fn ffi_get_file_info_mode(self_ : FileInfo) -> @ffi.Js =
  #| (self_) => self_.mode

///|
extern "js" fn ffi_get_file_info_nlink(self_ : FileInfo) -> @ffi.Js =
  #| (self_) => self_.nlink

///|
extern "js" fn ffi_get_file_info_uid(self_ : FileInfo) -> @ffi.Js =
  #| (self_) => self_.uid

///|
extern "js" fn ffi_get_file_info_gid(self_ : FileInfo) -> @ffi.Js =
  #| (self_) => self_.gid

///|
extern "js" fn ffi_get_file_info_rdev(self_ : FileInfo) -> @ffi.Js =
  #| (self_) => self_.rdev

///|
extern "js" fn ffi_get_file_info_blksize(self_ : FileInfo) -> @ffi.Js =
  #| (self_) => self_.blksize

///|
extern "js" fn ffi_get_file_info_blocks(self_ : FileInfo) -> @ffi.Js =
  #| (self_) => self_.blocks
