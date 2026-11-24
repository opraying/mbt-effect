// Generated FFI declarations by scripts/gen-effect.mjs for FileSystem. Do not edit.

///|
#module("effect/ByteSize")
extern "js" fn ffi_byte_size_from_string_unsafe(input : String) -> ByteSize = "fromStringUnsafe"

///|
#module("effect/ByteSize")
extern "js" fn ffi_byte_size_from_string(input : String) -> @ffi.Js = "fromString"

///|
#module("effect/ByteSize")
extern "js" fn ffi_byte_size_from_input_unsafe(input : Input) -> ByteSize = "fromInputUnsafe"

///|
#module("effect/ByteSize")
extern "js" fn ffi_byte_size_from_input(input : Input) -> @ffi.Js = "fromInput"

///|
#module("effect/ByteSize")
extern "js" fn ffi_byte_size_kilobytes(value : ByteSizeValue) -> ByteSize = "kilobytes"

///|
#module("effect/ByteSize")
extern "js" fn ffi_byte_size_megabytes(value : ByteSizeValue) -> ByteSize = "megabytes"

///|
#module("effect/ByteSize")
extern "js" fn ffi_byte_size_gigabytes(value : ByteSizeValue) -> ByteSize = "gigabytes"

///|
#module("effect/ByteSize")
extern "js" fn ffi_byte_size_terabytes(value : ByteSizeValue) -> ByteSize = "terabytes"

///|
#module("effect/ByteSize")
extern "js" fn ffi_byte_size_petabytes(value : ByteSizeValue) -> ByteSize = "petabytes"

///|
#module("effect/ByteSize")
extern "js" fn ffi_byte_size_exabytes(value : ByteSizeValue) -> ByteSize = "exabytes"

///|
#module("effect/ByteSize")
extern "js" fn ffi_byte_size_zettabytes(value : ByteSizeValue) -> ByteSize = "zettabytes"

///|
#module("effect/ByteSize")
extern "js" fn ffi_byte_size_yottabytes(value : ByteSizeValue) -> ByteSize = "yottabytes"

///|
#module("effect/ByteSize")
extern "js" fn ffi_byte_size_ronnabytes(value : ByteSizeValue) -> ByteSize = "ronnabytes"

///|
#module("effect/ByteSize")
extern "js" fn ffi_byte_size_quettabytes(value : ByteSizeValue) -> ByteSize = "quettabytes"

///|
#module("effect/ByteSize")
extern "js" fn ffi_byte_size_kibibytes(value : ByteSizeValue) -> ByteSize = "kibibytes"

///|
#module("effect/ByteSize")
extern "js" fn ffi_byte_size_mebibytes(value : ByteSizeValue) -> ByteSize = "mebibytes"

///|
#module("effect/ByteSize")
extern "js" fn ffi_byte_size_gibibytes(value : ByteSizeValue) -> ByteSize = "gibibytes"

///|
#module("effect/ByteSize")
extern "js" fn ffi_byte_size_tebibytes(value : ByteSizeValue) -> ByteSize = "tebibytes"

///|
#module("effect/ByteSize")
extern "js" fn ffi_byte_size_pebibytes(value : ByteSizeValue) -> ByteSize = "pebibytes"

///|
#module("effect/ByteSize")
extern "js" fn ffi_byte_size_exbibytes(value : ByteSizeValue) -> ByteSize = "exbibytes"

///|
#module("effect/ByteSize")
extern "js" fn ffi_byte_size_zebibytes(value : ByteSizeValue) -> ByteSize = "zebibytes"

///|
#module("effect/ByteSize")
extern "js" fn ffi_byte_size_yobibytes(value : ByteSizeValue) -> ByteSize = "yobibytes"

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
  options : ByteSizeOptions,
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
  options : ByteSizeOptions,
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
  multiplier : ByteSizeMultiplier,
) -> @ffi.Js = "times"

///|
#module("effect/ByteSize")
extern "js" fn ffi_byte_size_divide(
  self_ : ByteSize,
  divisor : ByteSizeDivisor,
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
#module("effect/FileSystem")
extern "js" fn ffi_make(impl_ : FileSystemImpl) -> FileSystem = "make"

///|
#module("effect/FileSystem")
extern "js" fn ffi_layer_noop(file_system : FileSystemFileSystem) -> @ffi.Js = "layerNoop"

///|
extern "js" fn ffi_opts_watch_backend_options(recursive : @ffi.Js) -> @ffi.Js =
  #| (recursive) => {
  #|   const _o = {};
  #|   if (recursive !== undefined) _o["recursive"] = recursive;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_svc_watch_backend_register(
  self_ : WatchBackend,
  path : String,
  stat : Info,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, path, stat, options) => self_.register(path, stat, options)

///|
#module("effect/PlatformError")
extern "js" fn ffi_platform_error_is_platform_error(u : @ffi.Js) -> Bool = "isPlatformError"

///|
#module("effect/PlatformError")
extern "js" fn ffi_platform_error_bad_argument(options : @ffi.Js) -> @ffi.Js = "badArgument"
