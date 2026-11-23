// Curated MoonBit typed config and layer builders for @effect/sql-sqlite-do.

///|
/// Cloudflare Durable Object `SqlStorage` binding handle.
#external
pub type SqlStorage

///|
/// Cloudflare Durable Object `DurableObjectStorage` binding handle.
#external
pub type DurableObjectStorage

///|
extern "js" fn ffi_curated_sqlite_do_config_db(db : @ffi.Js) -> @ffi.Js =
  #| (db) => ({ db })

///|
extern "js" fn ffi_curated_sqlite_do_config_storage(
  storage : @ffi.Js,
) -> @ffi.Js =
  #| (storage) => ({ storage })

///|
extern "js" fn ffi_curated_sqlite_do_layer(config : @ffi.Js) -> () -> @ffi.Js =
  #| (config) => () => import("@effect/sql-sqlite-do/SqliteClient").then((m) => m.layer(config))

///|
/// Build a typed `SqliteClientConfig` from a Durable Object `SqlStorage` handle.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/SqlSqliteDo`.
pub fn sqlite_config_db(db : SqlStorage) -> SqliteClientConfig {
  ffi_curated_sqlite_do_config_db(@ffi.js(db)).cast()
}

///|
/// Build a typed `SqliteClientConfig` from a `DurableObjectStorage` handle.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/SqlSqliteDo`.
pub fn sqlite_config_storage(
  storage : DurableObjectStorage,
) -> SqliteClientConfig {
  ffi_curated_sqlite_do_config_storage(@ffi.js(storage)).cast()
}

///|
/// Build a lazy `@effect/sql-sqlite-do/SqliteClient.layer` from `SqlStorage`.
///
/// - **Upstream**: `@effect/sql-sqlite-do/SqliteClient.layer`
/// - **API Docs**: https://effect.website/docs/v4/api/sql-sqlite-do/SqliteClient#layer
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/sql/sqlite-do/src/SqliteClient.ts#L372
pub fn[RIn] layer_db(
  db : SqlStorage,
) -> @Effect.Layer[@Effect.Provided[@Sql.SqlClient], @Sql.SqlError, RIn] {
  let cfg = sqlite_config_db(db)
  @Effect.Layer::unsafe_from_promise(ffi_curated_sqlite_do_layer(@ffi.js(cfg)))
}

///|
/// Build a lazy `@effect/sql-sqlite-do/SqliteClient.layer` from `DurableObjectStorage`.
///
/// - **Upstream**: `@effect/sql-sqlite-do/SqliteClient.layer`
/// - **API Docs**: https://effect.website/docs/v4/api/sql-sqlite-do/SqliteClient#layer
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/sql/sqlite-do/src/SqliteClient.ts#L372
pub fn[RIn] layer_storage(
  storage : DurableObjectStorage,
) -> @Effect.Layer[@Effect.Provided[@Sql.SqlClient], @Sql.SqlError, RIn] {
  let cfg = sqlite_config_storage(storage)
  @Effect.Layer::unsafe_from_promise(ffi_curated_sqlite_do_layer(@ffi.js(cfg)))
}
