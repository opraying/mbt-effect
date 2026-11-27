// Curated typed service layers and app bundle for @effect/platform-browser.

///|
/// Browser application bundle providing `HttpClient`, `KeyValueStore`
/// (localStorage-backed), and `CryptoServices` (WebCrypto-backed).
pub(all) struct BrowserAppServices {
  http : @Effect.Provided[@Http.HttpClient]
  kv : @Effect.Provided[@Persistence.KeyValueStore]
  crypto : @Crypto.CryptoServices
}

///|
pub impl @Http.HasHttpClient for BrowserAppServices with fn http_client_cap(
  self,
) {
  self.http
}

///|
pub extend BrowserAppServices with @Http.HasHttpClient::{http_client_cap}

///|
pub impl @Persistence.HasKeyValueStore for BrowserAppServices with fn key_value_store_cap(
  self,
) {
  self.kv
}

///|
pub extend BrowserAppServices with @Persistence.HasKeyValueStore::{
  key_value_store_cap,
}

///|
pub impl @Crypto.HasDigest for BrowserAppServices with fn digest_cap(self) {
  self.crypto.digest_cap()
}

///|
pub extend BrowserAppServices with @Crypto.HasDigest::{digest_cap}

///|
pub impl @Crypto.HasMac for BrowserAppServices with fn mac_cap(self) {
  self.crypto.mac_cap()
}

///|
pub extend BrowserAppServices with @Crypto.HasMac::{mac_cap}

///|
pub impl @Crypto.HasAead for BrowserAppServices with fn aead_cap(self) {
  self.crypto.aead_cap()
}

///|
pub extend BrowserAppServices with @Crypto.HasAead::{aead_cap}

///|
pub impl @Crypto.HasSignature for BrowserAppServices with fn signature_cap(self) {
  self.crypto.signature_cap()
}

///|
pub extend BrowserAppServices with @Crypto.HasSignature::{signature_cap}

///|
pub impl @Crypto.HasSecureRandom for BrowserAppServices with fn secure_random_cap(
  self,
) {
  self.crypto.secure_random_cap()
}

///|
pub extend BrowserAppServices with @Crypto.HasSecureRandom::{secure_random_cap}

///|
/// Default browser `HttpClient` layer (fetch-backed, wrapping
/// `http_client_layer_fetch`).
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/PlatformBrowser`.
pub fn[E, RIn] http_client_layer() -> @Effect.Layer[
  @Effect.Provided[@Http.HttpClient],
  E,
  RIn,
] {
  http_client_layer_fetch()
}

///|
/// Typed wrapper around `@effect/platform-browser/BrowserCrypto.layer`
/// providing `@Crypto.CryptoServices` (`Digest`, `Mac`, `Aead`, `Signature`,
/// and `SecureRandom`).
///
/// - **Extension**: Typed CryptoServices bundle in `opraying/effect/PlatformBrowser`.
pub fn[E, RIn] crypto_services_layer() -> @Effect.Layer[
  @Crypto.CryptoServices,
  E,
  RIn,
] {
  let layer : @Effect.Layer[BrowserCrypto, E, RIn] = crypto_layer()
  @Effect.unsafe_layer_from_js(layer)
}

///|
/// Typed `@effect/platform-browser/Clipboard.layer` providing `Clipboard`
/// (instead of `NoEnv`).
///
/// - **Extension**: Typed Clipboard service layer in `opraying/effect/PlatformBrowser`.
pub fn[E, RIn] clipboard_service_layer() -> @Effect.Layer[
  @Effect.Provided[Clipboard],
  E,
  RIn,
] {
  let layer : @Effect.Layer[@Effect.NoEnv, E, RIn] = clipboard_layer()
  @Effect.unsafe_layer_from_js(layer)
}

///|
/// Typed `@effect/platform-browser/Geolocation.layer` providing `Geolocation`
/// (instead of `NoEnv`).
///
/// - **Extension**: Typed Geolocation service layer in `opraying/effect/PlatformBrowser`.
pub fn[E, RIn] geolocation_service_layer() -> @Effect.Layer[
  @Effect.Provided[Geolocation],
  E,
  RIn,
] {
  let layer : @Effect.Layer[@Effect.NoEnv, E, RIn] = geolocation_layer()
  @Effect.unsafe_layer_from_js(layer)
}

///|
/// Typed `@effect/platform-browser/Permissions.layer` providing `Permissions`
/// (instead of `NoEnv`).
///
/// - **Extension**: Typed Permissions service layer in `opraying/effect/PlatformBrowser`.
pub fn[E, RIn] permissions_service_layer() -> @Effect.Layer[
  @Effect.Provided[Permissions],
  E,
  RIn,
] {
  let layer : @Effect.Layer[@Effect.NoEnv, E, RIn] = permissions_layer()
  @Effect.unsafe_layer_from_js(layer)
}

///|
/// Typed `@effect/platform-browser/IndexedDb.layerWindow` providing `IndexedDb`
/// (instead of `NoEnv`).
///
/// - **Extension**: Typed IndexedDb service layer in `opraying/effect/PlatformBrowser`.
pub fn[E, RIn] indexed_db_service_layer() -> @Effect.Layer[
  @Effect.Provided[IndexedDb],
  E,
  RIn,
] {
  let layer : @Effect.Layer[@Effect.NoEnv, E, RIn] = indexed_db_layer_window()
  @Effect.unsafe_layer_from_js(layer)
}

///|
/// Full browser application bundle providing `HttpClient`, `KeyValueStore`
/// (`localStorage`), and `CryptoServices`.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/PlatformBrowser`.
pub fn[E, RIn] app_services_layer() -> @Effect.Layer[BrowserAppServices, E, RIn] {
  http_client_layer()
  .merge2(key_value_store_layer_local_storage(), fn(http, kv) { (http, kv) })
  .merge2(crypto_services_layer(), fn(pair, crypto) {
    BrowserAppServices::{ http: pair.0, kv: pair.1, crypto, }
  })
}

///|
/// Schema-versioned IndexedDB migration definition (`@effect/platform-browser/IndexedDbVersion`).
#external
pub type IndexedDbVersion

///|
extern "js" fn ffi_browser_idb_version_make(
  tables : FixedArray[@ffi.Js],
) -> @ffi.Js =
  #| (tables) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   return req("@effect/platform-browser/IndexedDbVersion").make(...tables);
  #| }

///|
/// Construct an `IndexedDbVersion` descriptor from one or more `IndexedDbTable` definitions
/// (`IndexedDbVersion.make`).
///
/// - **Upstream**: `@effect/platform-browser/IndexedDbVersion.make`
pub fn indexed_db_version_make(
  tables : ArrayView[IndexedDbTable],
) -> IndexedDbVersion {
  let arr = FixedArray::makei(tables.length(), fn(i) { @ffi.js(tables[i]) })
  ffi_browser_idb_version_make(arr).cast()
}

///|
/// Tagged error raised when a browser clipboard operation fails
/// (`@effect/platform-browser/Clipboard.ClipboardError`).
#external
pub type ClipboardError

///|
/// Construct a `ClipboardError` (`@effect/platform-browser/Clipboard.ClipboardError`).
///
/// - **Upstream**: `@effect/platform-browser/Clipboard.ClipboardError`
pub fn ClipboardError::make(
  message~ : String,
  cause? : @Schema.Unknown,
) -> ClipboardError {
  let c = match cause {
    Some(v) => @ffi.js(v)
    None => @ffi.ffi_undefined()
  }
  ffi_curated_browser_clipboard_error(message, c).cast()
}

///|
/// Return the error message on a `ClipboardError`.
///
/// - **Extension**: Error message accessor in `opraying/effect/PlatformBrowser`.
pub fn ClipboardError::message(self : ClipboardError) -> String {
  ffi_curated_browser_err_message(@ffi.js(self))
}

///|
/// Downcast an `@Effect.RawError` to `ClipboardError` if its `_tag` matches.
///
/// - **Extension**: Typed error decoder for `ClipboardError` in `opraying/effect/PlatformBrowser`.
pub fn ClipboardError::from_raw(raw : @Effect.RawError) -> ClipboardError? {
  let js = @ffi.js(raw)
  if ffi_curated_browser_err_tag(js) == "ClipboardError" {
    Some(js.cast())
  } else {
    None
  }
}

///|
/// Geolocation `POSITION_UNAVAILABLE` failure reason
/// (`@effect/platform-browser/Geolocation.PositionUnavailable`).
#external
pub type PositionUnavailable

///|
/// Construct a `PositionUnavailable` geolocation error reason.
///
/// - **Upstream**: `@effect/platform-browser/Geolocation.PositionUnavailable`
pub fn PositionUnavailable::make(
  cause? : @Schema.Unknown,
) -> PositionUnavailable {
  let c = match cause {
    Some(v) => @ffi.js(v)
    None => @ffi.ffi_undefined()
  }
  ffi_curated_browser_geo_position_unavailable(c).cast()
}

///|
/// Return the error message of `PositionUnavailable`.
///
/// - **Extension**: Error message accessor in `opraying/effect/PlatformBrowser`.
pub fn PositionUnavailable::message(self : PositionUnavailable) -> String {
  ffi_curated_browser_err_message(@ffi.js(self))
}

///|
/// Geolocation `PERMISSION_DENIED` failure reason
/// (`@effect/platform-browser/Geolocation.PermissionDenied`).
#external
pub type PermissionDenied

///|
/// Construct a `PermissionDenied` geolocation error reason.
///
/// - **Upstream**: `@effect/platform-browser/Geolocation.PermissionDenied`
pub fn PermissionDenied::make(cause? : @Schema.Unknown) -> PermissionDenied {
  let c = match cause {
    Some(v) => @ffi.js(v)
    None => @ffi.ffi_undefined()
  }
  ffi_curated_browser_geo_permission_denied(c).cast()
}

///|
/// Return the error message of `PermissionDenied`.
///
/// - **Extension**: Error message accessor in `opraying/effect/PlatformBrowser`.
pub fn PermissionDenied::message(self : PermissionDenied) -> String {
  ffi_curated_browser_err_message(@ffi.js(self))
}

///|
/// Geolocation `TIMEOUT` failure reason
/// (`@effect/platform-browser/Geolocation.Timeout`).
#external
pub type Timeout

///|
/// Construct a `Timeout` geolocation error reason.
///
/// - **Upstream**: `@effect/platform-browser/Geolocation.Timeout`
pub fn Timeout::make(cause? : @Schema.Unknown) -> Timeout {
  let c = match cause {
    Some(v) => @ffi.js(v)
    None => @ffi.ffi_undefined()
  }
  ffi_curated_browser_geo_timeout(c).cast()
}

///|
/// Return the error message of `Timeout`.
///
/// - **Extension**: Error message accessor in `opraying/effect/PlatformBrowser`.
pub fn Timeout::message(self : Timeout) -> String {
  ffi_curated_browser_err_message(@ffi.js(self))
}

///|
/// Failure reasons carried by `GeolocationError`.
pub(all) enum GeolocationErrorReason {
  PositionUnavailable(PositionUnavailable)
  PermissionDenied(PermissionDenied)
  Timeout(Timeout)
}

///|
/// Tagged error wrapping a browser geolocation failure reason
/// (`@effect/platform-browser/Geolocation.GeolocationError`).
#external
pub type GeolocationError

///|
/// Construct a `GeolocationError` wrapping a `GeolocationErrorReason`.
///
/// - **Upstream**: `@effect/platform-browser/Geolocation.GeolocationError`
pub fn GeolocationError::make(
  reason : GeolocationErrorReason,
) -> GeolocationError {
  let r = match reason {
    PositionUnavailable(v) => @ffi.js(v)
    PermissionDenied(v) => @ffi.js(v)
    Timeout(v) => @ffi.js(v)
  }
  ffi_curated_browser_geo_error(r).cast()
}

///|
/// Return the message of a `GeolocationError`.
///
/// - **Extension**: Error message accessor in `opraying/effect/PlatformBrowser`.
pub fn GeolocationError::message(self : GeolocationError) -> String {
  ffi_curated_browser_err_message(@ffi.js(self))
}

///|
/// Extract the typed `GeolocationErrorReason` from a `GeolocationError`.
///
/// - **Extension**: Reason decoder in `opraying/effect/PlatformBrowser`.
pub fn GeolocationError::reason(
  self : GeolocationError,
) -> GeolocationErrorReason? {
  let r = ffi_curated_browser_err_reason(@ffi.js(self))
  if @ffi.ffi_is_nullish(r) {
    return None
  }
  match ffi_curated_browser_err_tag(r) {
    "PositionUnavailable" => Some(PositionUnavailable(r.cast()))
    "PermissionDenied" => Some(PermissionDenied(r.cast()))
    "Timeout" => Some(Timeout(r.cast()))
    _ => None
  }
}

///|
/// Downcast an `@Effect.RawError` to `GeolocationError` if its `_tag` matches.
///
/// - **Extension**: Typed error decoder for `GeolocationError` in `opraying/effect/PlatformBrowser`.
pub fn GeolocationError::from_raw(raw : @Effect.RawError) -> GeolocationError? {
  let js = @ffi.js(raw)
  if ffi_curated_browser_err_tag(js) == "GeolocationError" {
    Some(js.cast())
  } else {
    None
  }
}

///|
/// Return the `@Schema.Schema` validating valid IndexedDB keys
/// (`@effect/platform-browser/IndexedDb.IDBValidKey`).
///
/// - **Upstream**: `@effect/platform-browser/IndexedDb.IDBValidKey`
pub fn indexed_db_idb_valid_key() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Wire,
] {
  ffi_curated_browser_idb_valid_key_schema().cast()
}

///|
/// Return the `@Schema.Schema` validating auto-incremented IndexedDB integer keys
/// (`1..2^53`, `@effect/platform-browser/IndexedDb.AutoIncrement`).
///
/// - **Upstream**: `@effect/platform-browser/IndexedDb.AutoIncrement`
pub fn indexed_db_auto_increment() -> @Schema.Schema[Double, @Schema.Wire] {
  ffi_curated_browser_idb_auto_increment_schema().cast()
}

///|
/// Tagged error for IndexedDB database operations
/// (`@effect/platform-browser/IndexedDbDatabase.IndexedDbDatabaseError`).
#external
pub type IndexedDbDatabaseError

///|
/// Construct an `IndexedDbDatabaseError` with `reason` and optional `cause`.
///
/// - **Upstream**: `@effect/platform-browser/IndexedDbDatabase.IndexedDbDatabaseError`
pub fn IndexedDbDatabaseError::make(
  reason~ : String,
  cause? : @Schema.Unknown,
) -> IndexedDbDatabaseError {
  let c = match cause {
    Some(v) => @ffi.js(v)
    None => @ffi.ffi_undefined()
  }
  ffi_curated_browser_idb_database_error(reason, c).cast()
}

///|
/// Return the failure category `reason` of an `IndexedDbDatabaseError`.
///
/// - **Extension**: Field accessor on `IndexedDbDatabaseError` in `opraying/effect/PlatformBrowser`.
pub fn IndexedDbDatabaseError::reason(self : IndexedDbDatabaseError) -> String {
  ffi_curated_browser_err_reason_str(@ffi.js(self))
}

///|
/// Return the error message of an `IndexedDbDatabaseError`.
///
/// - **Extension**: Error message accessor in `opraying/effect/PlatformBrowser`.
pub fn IndexedDbDatabaseError::message(self : IndexedDbDatabaseError) -> String {
  ffi_curated_browser_err_message(@ffi.js(self))
}

///|
/// Downcast an `@Effect.RawError` to `IndexedDbDatabaseError` if its `_tag` matches.
///
/// - **Extension**: Typed error decoder for `IndexedDbDatabaseError` in `opraying/effect/PlatformBrowser`.
pub fn IndexedDbDatabaseError::from_raw(
  raw : @Effect.RawError,
) -> IndexedDbDatabaseError? {
  let js = @ffi.js(raw)
  if ffi_curated_browser_err_tag(js) == "IndexedDbDatabaseError" {
    Some(js.cast())
  } else {
    None
  }
}

///|
/// Tagged error for IndexedDB query builder operations
/// (`@effect/platform-browser/IndexedDbQueryBuilder.IndexedDbQueryError`).
#external
pub type IndexedDbQueryError

///|
/// Construct an `IndexedDbQueryError` with `reason` and optional `cause`.
///
/// - **Upstream**: `@effect/platform-browser/IndexedDbQueryBuilder.IndexedDbQueryError`
pub fn IndexedDbQueryError::make(
  reason~ : String,
  cause? : @Schema.Unknown,
) -> IndexedDbQueryError {
  let c = match cause {
    Some(v) => @ffi.js(v)
    None => @ffi.ffi_undefined()
  }
  ffi_curated_browser_idb_query_error(reason, c).cast()
}

///|
/// Return the failure category `reason` of an `IndexedDbQueryError`.
///
/// - **Extension**: Field accessor on `IndexedDbQueryError` in `opraying/effect/PlatformBrowser`.
pub fn IndexedDbQueryError::reason(self : IndexedDbQueryError) -> String {
  ffi_curated_browser_err_reason_str(@ffi.js(self))
}

///|
/// Return the error message of an `IndexedDbQueryError`.
///
/// - **Extension**: Error message accessor in `opraying/effect/PlatformBrowser`.
pub fn IndexedDbQueryError::message(self : IndexedDbQueryError) -> String {
  ffi_curated_browser_err_message(@ffi.js(self))
}

///|
/// Downcast an `@Effect.RawError` to `IndexedDbQueryError` if its `_tag` matches.
///
/// - **Extension**: Typed error decoder for `IndexedDbQueryError` in `opraying/effect/PlatformBrowser`.
pub fn IndexedDbQueryError::from_raw(
  raw : @Effect.RawError,
) -> IndexedDbQueryError? {
  let js = @ffi.js(raw)
  if ffi_curated_browser_err_tag(js) == "IndexedDbQueryError" {
    Some(js.cast())
  } else {
    None
  }
}

///|
/// Error reason for `InvalidStateError` raised by the browser Permissions API
/// (`@effect/platform-browser/Permissions.PermissionsInvalidStateError`).
#external
pub type PermissionsInvalidStateError

///|
/// Construct a `PermissionsInvalidStateError` reason.
///
/// - **Upstream**: `@effect/platform-browser/Permissions.PermissionsInvalidStateError`
pub fn PermissionsInvalidStateError::make(
  cause? : @Schema.Unknown,
) -> PermissionsInvalidStateError {
  let c = match cause {
    Some(v) => @ffi.js(v)
    None => @ffi.ffi_undefined()
  }
  ffi_curated_browser_perms_invalid_state(c).cast()
}

///|
/// Return the error message of `PermissionsInvalidStateError`.
///
/// - **Extension**: Error message accessor in `opraying/effect/PlatformBrowser`.
pub fn PermissionsInvalidStateError::message(
  self : PermissionsInvalidStateError,
) -> String {
  ffi_curated_browser_err_message(@ffi.js(self))
}

///|
/// Error reason for `TypeError` raised by the browser Permissions API
/// (`@effect/platform-browser/Permissions.PermissionsTypeError`).
#external
pub type PermissionsTypeError

///|
/// Construct a `PermissionsTypeError` reason.
///
/// - **Upstream**: `@effect/platform-browser/Permissions.PermissionsTypeError`
pub fn PermissionsTypeError::make(
  cause? : @Schema.Unknown,
) -> PermissionsTypeError {
  let c = match cause {
    Some(v) => @ffi.js(v)
    None => @ffi.ffi_undefined()
  }
  ffi_curated_browser_perms_type_error(c).cast()
}

///|
/// Return the error message of `PermissionsTypeError`.
///
/// - **Extension**: Error message accessor in `opraying/effect/PlatformBrowser`.
pub fn PermissionsTypeError::message(self : PermissionsTypeError) -> String {
  ffi_curated_browser_err_message(@ffi.js(self))
}

///|
/// Failure reasons carried by `PermissionsError`.
pub(all) enum PermissionsErrorReason {
  InvalidStateError(PermissionsInvalidStateError)
  TypeError(PermissionsTypeError)
}

///|
/// Tagged error wrapping a browser Permissions API failure reason
/// (`@effect/platform-browser/Permissions.PermissionsError`).
#external
pub type PermissionsError

///|
/// Construct a `PermissionsError` wrapping a `PermissionsErrorReason`.
///
/// - **Upstream**: `@effect/platform-browser/Permissions.PermissionsError`
pub fn PermissionsError::make(
  reason : PermissionsErrorReason,
) -> PermissionsError {
  let r = match reason {
    InvalidStateError(v) => @ffi.js(v)
    TypeError(v) => @ffi.js(v)
  }
  ffi_curated_browser_perms_error(r).cast()
}

///|
/// Return the message of a `PermissionsError`.
///
/// - **Extension**: Error message accessor in `opraying/effect/PlatformBrowser`.
pub fn PermissionsError::message(self : PermissionsError) -> String {
  ffi_curated_browser_err_message(@ffi.js(self))
}

///|
/// Extract the typed `PermissionsErrorReason` from a `PermissionsError`.
///
/// - **Extension**: Reason decoder in `opraying/effect/PlatformBrowser`.
pub fn PermissionsError::reason(
  self : PermissionsError,
) -> PermissionsErrorReason? {
  let r = ffi_curated_browser_err_reason(@ffi.js(self))
  if @ffi.ffi_is_nullish(r) {
    return None
  }
  match ffi_curated_browser_err_tag(r) {
    "InvalidStateError" => Some(InvalidStateError(r.cast()))
    "TypeError" => Some(TypeError(r.cast()))
    _ => None
  }
}

///|
/// Downcast an `@Effect.RawError` to `PermissionsError` if its `_tag` matches.
///
/// - **Extension**: Typed error decoder for `PermissionsError` in `opraying/effect/PlatformBrowser`.
pub fn PermissionsError::from_raw(raw : @Effect.RawError) -> PermissionsError? {
  let js = @ffi.js(raw)
  if ffi_curated_browser_err_tag(js) == "PermissionsError" {
    Some(js.cast())
  } else {
    None
  }
}
