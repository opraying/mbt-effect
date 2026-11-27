// Hand-written JS FFI declarations for PlatformBrowser.

///|
extern "js" fn ffi_curated_browser_clipboard_error(
  message : String,
  cause : @ffi.Js,
) -> @ffi.Js =
  #| (message, cause) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   const { ClipboardError } = req("@effect/platform-browser/Clipboard");
  #|   return new ClipboardError({ message, cause });
  #| }

///|
extern "js" fn ffi_curated_browser_geo_position_unavailable(
  cause : @ffi.Js,
) -> @ffi.Js =
  #| (cause) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   const { PositionUnavailable } = req("@effect/platform-browser/Geolocation");
  #|   return new PositionUnavailable({ cause });
  #| }

///|
extern "js" fn ffi_curated_browser_geo_permission_denied(
  cause : @ffi.Js,
) -> @ffi.Js =
  #| (cause) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   const { PermissionDenied } = req("@effect/platform-browser/Geolocation");
  #|   return new PermissionDenied({ cause });
  #| }

///|
extern "js" fn ffi_curated_browser_geo_timeout(cause : @ffi.Js) -> @ffi.Js =
  #| (cause) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   const { Timeout } = req("@effect/platform-browser/Geolocation");
  #|   return new Timeout({ cause });
  #| }

///|
extern "js" fn ffi_curated_browser_geo_error(reason : @ffi.Js) -> @ffi.Js =
  #| (reason) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   const { GeolocationError } = req("@effect/platform-browser/Geolocation");
  #|   return new GeolocationError({ reason });
  #| }

///|
extern "js" fn ffi_curated_browser_idb_valid_key_schema() -> @ffi.Js =
  #| () => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   return req("@effect/platform-browser/IndexedDb").IDBValidKey;
  #| }

///|
extern "js" fn ffi_curated_browser_idb_auto_increment_schema() -> @ffi.Js =
  #| () => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   return req("@effect/platform-browser/IndexedDb").AutoIncrement;
  #| }

///|
extern "js" fn ffi_curated_browser_idb_database_error(
  reason : String,
  cause : @ffi.Js,
) -> @ffi.Js =
  #| (reason, cause) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   const { IndexedDbDatabaseError } = req("@effect/platform-browser/IndexedDbDatabase");
  #|   return new IndexedDbDatabaseError({ reason, cause });
  #| }

///|
extern "js" fn ffi_curated_browser_idb_query_error(
  reason : String,
  cause : @ffi.Js,
) -> @ffi.Js =
  #| (reason, cause) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   const { IndexedDbQueryError } = req("@effect/platform-browser/IndexedDbQueryBuilder");
  #|   return new IndexedDbQueryError({ reason, cause });
  #| }

///|
extern "js" fn ffi_curated_browser_perms_invalid_state(
  cause : @ffi.Js,
) -> @ffi.Js =
  #| (cause) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   const { PermissionsInvalidStateError } = req("@effect/platform-browser/Permissions");
  #|   return new PermissionsInvalidStateError({ cause });
  #| }

///|
extern "js" fn ffi_curated_browser_perms_type_error(cause : @ffi.Js) -> @ffi.Js =
  #| (cause) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   const { PermissionsTypeError } = req("@effect/platform-browser/Permissions");
  #|   return new PermissionsTypeError({ cause });
  #| }

///|
extern "js" fn ffi_curated_browser_perms_error(reason : @ffi.Js) -> @ffi.Js =
  #| (reason) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   const { PermissionsError } = req("@effect/platform-browser/Permissions");
  #|   return new PermissionsError({ reason });
  #| }

///|
extern "js" fn ffi_curated_browser_err_tag(err : @ffi.Js) -> String =
  #| (e) => (e && typeof e === "object" && typeof e._tag === "string") ? e._tag : ""

///|
extern "js" fn ffi_curated_browser_err_message(err : @ffi.Js) -> String =
  #| (e) => (e && typeof e === "object") ? String(e.message ?? "") : ""

///|
extern "js" fn ffi_curated_browser_err_reason(err : @ffi.Js) -> @ffi.Js =
  #| (e) => (e && typeof e === "object") ? e.reason : undefined

///|
extern "js" fn ffi_curated_browser_err_reason_str(err : @ffi.Js) -> String =
  #| (e) => (e && typeof e === "object" && typeof e.reason === "string") ? e.reason : ""
