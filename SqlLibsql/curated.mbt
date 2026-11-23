// Curated MoonBit typed config and layer builders for @effect/sql-libsql.

///|
fn[T] opt_redacted_js(v : @Providers.Redacted[T]?) -> @ffi.Js {
  match v {
    Some(r) => @ffi.js(r)
    None => @ffi.ffi_undefined()
  }
}

///|
fn opt_bool_js(v : Bool?) -> @ffi.Js {
  match v {
    Some(b) => @ffi.js(b)
    None => @ffi.ffi_undefined()
  }
}

///|
extern "js" fn ffi_curated_libsql_config(
  url : String,
  auth_token : @ffi.Js,
  encryption_key : @ffi.Js,
  sync_url : String?,
  sync_interval : Int32?,
  tls : @ffi.Js,
  int_mode : String?,
  concurrency : Int32?,
) -> @ffi.Js =
  #| (url, authToken, encryptionKey, syncUrl, syncInterval, tls, intMode, concurrency) => {
  #|   const cfg = { url };
  #|   if (authToken !== undefined) cfg.authToken = authToken;
  #|   if (encryptionKey !== undefined) cfg.encryptionKey = encryptionKey;
  #|   if (syncUrl !== undefined) cfg.syncUrl = syncUrl;
  #|   if (syncInterval !== undefined) cfg.syncInterval = syncInterval;
  #|   if (tls !== undefined) cfg.tls = tls;
  #|   if (intMode !== undefined) cfg.intMode = intMode;
  #|   if (concurrency !== undefined) cfg.concurrency = concurrency;
  #|   return cfg;
  #| }

///|
extern "js" fn ffi_curated_libsql_layer(config : @ffi.Js) -> () -> @ffi.Js =
  #| (config) => () => import("@effect/sql-libsql/LibsqlClient").then((m) => m.layer(config))

///|
/// Build a typed `LibsqlClientConfig` from a libSQL URL and optional auth/sync settings.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/SqlLibsql`.
pub fn libsql_config(
  url : String,
  auth_token? : @Providers.Redacted[String],
  encryption_key? : @Providers.Redacted[String],
  sync_url? : String,
  sync_interval? : Int32,
  tls? : Bool,
  int_mode? : String,
  concurrency? : Int32,
) -> LibsqlClientConfig {
  ffi_curated_libsql_config(
    url,
    opt_redacted_js(auth_token),
    opt_redacted_js(encryption_key),
    sync_url,
    sync_interval,
    opt_bool_js(tls),
    int_mode,
    concurrency,
  ).cast()
}

///|
/// Build a lazy `@effect/sql-libsql/LibsqlClient.layer` from a libSQL URL.
///
/// - **Upstream**: `@effect/sql-libsql/LibsqlClient.layer`
/// - **API Docs**: https://effect.website/docs/v4/api/sql-libsql/LibsqlClient#layer
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/sql/libsql/src/LibsqlClient.ts#L396
pub fn[RIn] layer_url(
  url : String,
  auth_token? : @Providers.Redacted[String],
  encryption_key? : @Providers.Redacted[String],
  sync_url? : String,
  sync_interval? : Int32,
  tls? : Bool,
  int_mode? : String,
  concurrency? : Int32,
) -> @Effect.Layer[@Effect.Provided[@Sql.SqlClient], @Sql.SqlError, RIn] {
  let cfg = libsql_config(
    url,
    auth_token?,
    encryption_key?,
    sync_url?,
    sync_interval?,
    tls?,
    int_mode?,
    concurrency?,
  )
  @Effect.Layer::unsafe_from_promise(ffi_curated_libsql_layer(@ffi.js(cfg)))
}
