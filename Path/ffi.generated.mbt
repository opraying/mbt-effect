// Generated FFI declarations by scripts/gen-effect.mjs for Path. Do not edit.

///|
extern "js" fn ffi_svc_path_sep(self_ : Path) -> @ffi.Js =
  #| (self_) => self_.sep

///|
extern "js" fn ffi_svc_path_basename(
  self_ : Path,
  path : String,
  suffix : @ffi.Js,
) -> @ffi.Js =
  #| (self_, path, suffix) => self_.basename(path, suffix)

///|
extern "js" fn ffi_svc_path_dirname(self_ : Path, path : String) -> @ffi.Js =
  #| (self_, path) => self_.dirname(path)

///|
extern "js" fn ffi_svc_path_extname(self_ : Path, path : String) -> @ffi.Js =
  #| (self_, path) => self_.extname(path)

///|
extern "js" fn ffi_svc_path_from_file_url(
  self_ : Path,
  url : FileUrl,
) -> @ffi.Js =
  #| (self_, url) => self_.fromFileUrl(url)

///|
extern "js" fn ffi_svc_path_is_absolute(self_ : Path, path : String) -> @ffi.Js =
  #| (self_, path) => self_.isAbsolute(path)

///|
extern "js" fn ffi_svc_path_join(self_ : Path, paths : @ffi.Js) -> @ffi.Js =
  #| (self_, paths) => self_.join(...paths)

///|
extern "js" fn ffi_svc_path_normalize(self_ : Path, path : String) -> @ffi.Js =
  #| (self_, path) => self_.normalize(path)

///|
extern "js" fn ffi_svc_path_parse(self_ : Path, path : String) -> @ffi.Js =
  #| (self_, path) => self_.parse(path)

///|
extern "js" fn ffi_svc_path_relative(
  self_ : Path,
  from : String,
  to : String,
) -> @ffi.Js =
  #| (self_, from, to) => self_.relative(from, to)

///|
extern "js" fn ffi_svc_path_resolve(
  self_ : Path,
  path_segments : @ffi.Js,
) -> @ffi.Js =
  #| (self_, pathSegments) => self_.resolve(...pathSegments)

///|
extern "js" fn ffi_svc_path_resolve_within(
  self_ : Path,
  root : String,
  input : String,
) -> @ffi.Js =
  #| (self_, root, input) => self_.resolveWithin(root, input)

///|
extern "js" fn ffi_svc_path_to_file_url(self_ : Path, path : String) -> @ffi.Js =
  #| (self_, path) => self_.toFileUrl(path)

///|
extern "js" fn ffi_svc_path_to_namespaced_path(
  self_ : Path,
  path : String,
) -> @ffi.Js =
  #| (self_, path) => self_.toNamespacedPath(path)

///|
extern "js" fn ffi_layer() -> @ffi.Js =
  #| () => import("effect/Path").then((m) => m.layer)
