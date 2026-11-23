// Curated MoonBit typed config and layer builders for @effect/sql-sqlite-react-native.

///|
fn unwrap_opt_redacted(v : @Providers.Redacted[String]?) -> String? {
  match v {
    Some(r) => Some(r.value())
    None => None
  }
}

///|
extern "js" fn ffi_curated_sqlite_rn_config(
  filename : String,
  location : String?,
  encryption_key : String?,
) -> @ffi.Js =
  #| (filename, location, encryptionKey) => {
  #|   const cfg = { filename };
  #|   if (location !== undefined) cfg.location = location;
  #|   if (encryptionKey !== undefined) cfg.encryptionKey = encryptionKey;
  #|   return cfg;
  #| }

///|
extern "js" fn ffi_curated_sqlite_rn_layer(config : @ffi.Js) -> () -> @ffi.Js =
  #| (config) => () => import("@effect/sql-sqlite-react-native/SqliteClient").then((m) => m.layer(config))

///|
/// Build a typed `SqliteClientConfig` for `@effect/sql-sqlite-react-native`.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/SqlSqliteRn`.
pub fn sqlite_config(
  filename : String,
  location? : String,
  encryption_key? : @Providers.Redacted[String],
) -> SqliteClientConfig {
  ffi_curated_sqlite_rn_config(
    filename,
    location,
    unwrap_opt_redacted(encryption_key),
  ).cast()
}

///|
/// Build a lazy `@effect/sql-sqlite-react-native/SqliteClient.layer` for `filename`.
///
/// - **Upstream**: `@effect/sql-sqlite-react-native/SqliteClient.layer`
/// - **API Docs**: https://effect.website/docs/v4/api/sql-sqlite-react-native/SqliteClient#layer
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/sql/sqlite-react-native/src/SqliteClient.ts#L287
pub fn[RIn] layer_filename(
  filename : String,
  location? : String,
  encryption_key? : @Providers.Redacted[String],
) -> @Effect.Layer[@Effect.Provided[@Sql.SqlClient], @Sql.SqlError, RIn] {
  let cfg = sqlite_config(filename, location?, encryption_key?)
  @Effect.Layer::unsafe_from_promise(ffi_curated_sqlite_rn_layer(@ffi.js(cfg)))
}
