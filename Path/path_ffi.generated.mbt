// Generated FFI declarations by scripts/gen-mbt.mjs from effect/Path. Do not edit.

///|
extern "js" fn ffi_sep(service : @ffi.Js) -> @ffi.Js =
  #| (service) => service.sep

///|
extern "js" fn ffi_basename(
  service : @ffi.Js,
  path : String,
  suffix : String?,
) -> @ffi.Js =
  #| (service, path, suffix) => service.basename(path, suffix)

///|
extern "js" fn ffi_dirname(service : @ffi.Js, path : String) -> @ffi.Js =
  #| (service, path) => service.dirname(path)

///|
extern "js" fn ffi_extname(service : @ffi.Js, path : String) -> @ffi.Js =
  #| (service, path) => service.extname(path)

///|
extern "js" fn ffi_from_file_url(service : @ffi.Js, url : FileUrl) -> @ffi.Js =
  #| (service, url) => service.fromFileUrl(url)

///|
extern "js" fn ffi_is_absolute(service : @ffi.Js, path : String) -> @ffi.Js =
  #| (service, path) => service.isAbsolute(path)

///|
extern "js" fn ffi_join(
  service : @ffi.Js,
  paths : FixedArray[String],
) -> @ffi.Js =
  #| (service, paths) => service.join(...paths)

///|
extern "js" fn ffi_normalize(service : @ffi.Js, path : String) -> @ffi.Js =
  #| (service, path) => service.normalize(path)

///|
extern "js" fn ffi_parse(service : @ffi.Js, path : String) -> @ffi.Js =
  #| (service, path) => service.parse(path)

///|
extern "js" fn ffi_relative(
  service : @ffi.Js,
  from : String,
  to : String,
) -> @ffi.Js =
  #| (service, from, to) => service.relative(from, to)

///|
extern "js" fn ffi_resolve(
  service : @ffi.Js,
  path_segments : FixedArray[String],
) -> @ffi.Js =
  #| (service, pathSegments) => service.resolve(...pathSegments)

///|
extern "js" fn ffi_resolve_within(
  service : @ffi.Js,
  root : String,
  input : String,
) -> @ffi.Js =
  #| (service, root, input) => service.resolveWithin(root, input)

///|
extern "js" fn ffi_to_file_url(service : @ffi.Js, path : String) -> @ffi.Js =
  #| (service, path) => service.toFileUrl(path)

///|
extern "js" fn ffi_to_namespaced_path(
  service : @ffi.Js,
  path : String,
) -> @ffi.Js =
  #| (service, path) => service.toNamespacedPath(path)
