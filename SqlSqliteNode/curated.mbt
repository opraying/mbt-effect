// Curated MoonBit typed config and layer builders for @effect/sql-sqlite-node.

///|
fn opt_dur_js(v : @Effect.Duration?) -> @ffi.Js {
  match v {
    Some(d) => @ffi.js(d)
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
extern "js" fn ffi_curated_sqlite_config(
  filename : String,
  read_only : @ffi.Js,
  disable_wal : @ffi.Js,
  prepare_cache_size : Int32?,
  prepare_cache_ttl : @ffi.Js,
  busy_timeout : @ffi.Js,
) -> @ffi.Js =
  #| (filename, readonly, disableWAL, prepareCacheSize, prepareCacheTTL, busyTimeout) => {
  #|   const cfg = { filename };
  #|   if (readonly !== undefined) cfg.readonly = readonly;
  #|   if (disableWAL !== undefined) cfg.disableWAL = disableWAL;
  #|   if (prepareCacheSize !== undefined) cfg.prepareCacheSize = prepareCacheSize;
  #|   if (prepareCacheTTL !== undefined) cfg.prepareCacheTTL = prepareCacheTTL;
  #|   if (busyTimeout !== undefined) cfg.busyTimeout = busyTimeout;
  #|   return cfg;
  #| }

///|
extern "js" fn ffi_curated_sqlite_layer(config : @ffi.Js) -> () -> @ffi.Js =
  #| (config) => () => import("@effect/sql-sqlite-node/SqliteClient").then((m) => m.layer(config))

///|
/// Build a typed `SqliteClientConfig` for `@effect/sql-sqlite-node`.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/SqlSqliteNode`.
pub fn sqlite_config(
  filename : String,
  read_only? : Bool,
  disable_wal? : Bool,
  prepare_cache_size? : Int32,
  prepare_cache_ttl? : @Effect.Duration,
  busy_timeout? : @Effect.Duration,
) -> SqliteClientConfig {
  ffi_curated_sqlite_config(
    filename,
    opt_bool_js(read_only),
    opt_bool_js(disable_wal),
    prepare_cache_size,
    opt_dur_js(prepare_cache_ttl),
    opt_dur_js(busy_timeout),
  ).cast()
}

///|
/// Build a lazy `@effect/sql-sqlite-node/SqliteClient.layer` for `filename`.
///
/// - **Upstream**: `@effect/sql-sqlite-node/SqliteClient.layer`
/// - **API Docs**: https://effect.website/docs/v4/api/sql-sqlite-node/SqliteClient#layer
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/sql/sqlite-node/src/SqliteClient.ts#L405
pub fn[RIn] layer_filename(
  filename : String,
  read_only? : Bool,
  disable_wal? : Bool,
  prepare_cache_size? : Int32,
  prepare_cache_ttl? : @Effect.Duration,
  busy_timeout? : @Effect.Duration,
) -> @Effect.Layer[@Effect.Provided[@Sql.SqlClient], @Sql.SqlError, RIn] {
  let cfg = sqlite_config(
    filename,
    read_only?,
    disable_wal?,
    prepare_cache_size?,
    prepare_cache_ttl?,
    busy_timeout?,
  )
  @Effect.Layer::unsafe_from_promise(ffi_curated_sqlite_layer(@ffi.js(cfg)))
}

///|
/// Build an in-memory `@effect/sql-sqlite-node/SqliteClient.layer` (`:memory:`).
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/SqlSqliteNode`.
pub fn[RIn] layer_memory(
  disable_wal? : Bool,
  prepare_cache_size? : Int32,
  busy_timeout? : @Effect.Duration,
) -> @Effect.Layer[@Effect.Provided[@Sql.SqlClient], @Sql.SqlError, RIn] {
  layer_filename(":memory:", disable_wal?, prepare_cache_size?, busy_timeout?)
}
