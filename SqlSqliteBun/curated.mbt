// Curated MoonBit typed config and layer builders for @effect/sql-sqlite-bun.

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
  create : @ffi.Js,
  read_only : @ffi.Js,
  read_write : @ffi.Js,
  disable_wal : @ffi.Js,
  busy_timeout : @ffi.Js,
) -> @ffi.Js =
  #| (filename, create, readonly, readwrite, disableWAL, busyTimeout) => {
  #|   const cfg = { filename };
  #|   if (create !== undefined) cfg.create = create;
  #|   if (readonly !== undefined) cfg.readonly = readonly;
  #|   if (readwrite !== undefined) cfg.readwrite = readwrite;
  #|   if (disableWAL !== undefined) cfg.disableWAL = disableWAL;
  #|   if (busyTimeout !== undefined) cfg.busyTimeout = busyTimeout;
  #|   return cfg;
  #| }

///|
extern "js" fn ffi_curated_sqlite_layer(config : @ffi.Js) -> () -> @ffi.Js =
  #| (config) => () => import("@effect/sql-sqlite-bun/SqliteClient").then((m) => m.layer(config))

///|
/// Build a typed `SqliteClientConfig` for `@effect/sql-sqlite-bun`.
pub fn sqlite_config(
  filename : String,
  create? : Bool,
  read_only? : Bool,
  read_write? : Bool,
  disable_wal? : Bool,
  busy_timeout? : @Effect.Duration,
) -> SqliteClientConfig {
  ffi_curated_sqlite_config(
    filename,
    opt_bool_js(create),
    opt_bool_js(read_only),
    opt_bool_js(read_write),
    opt_bool_js(disable_wal),
    opt_dur_js(busy_timeout),
  ).cast()
}

///|
/// Build a lazy `@effect/sql-sqlite-bun/SqliteClient.layer` for `filename`.
pub fn[RIn] layer_filename(
  filename : String,
  create? : Bool,
  read_only? : Bool,
  read_write? : Bool,
  disable_wal? : Bool,
  busy_timeout? : @Effect.Duration,
) -> @Effect.Layer[@Effect.Provided[@Sql.SqlClient], @Sql.SqlError, RIn] {
  let cfg = sqlite_config(
    filename,
    create?,
    read_only?,
    read_write?,
    disable_wal?,
    busy_timeout?,
  )
  @Effect.Layer::unsafe_from_promise(ffi_curated_sqlite_layer(@ffi.js(cfg)))
}

///|
/// Build an in-memory `@effect/sql-sqlite-bun/SqliteClient.layer` (`:memory:`).
pub fn[RIn] layer_memory(
  disable_wal? : Bool,
  busy_timeout? : @Effect.Duration,
) -> @Effect.Layer[@Effect.Provided[@Sql.SqlClient], @Sql.SqlError, RIn] {
  layer_filename(":memory:", disable_wal?, busy_timeout?)
}
