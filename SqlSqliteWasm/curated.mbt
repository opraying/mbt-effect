// Curated MoonBit typed config and layer builders for @effect/sql-sqlite-wasm.

///|
fn opt_bool_js(v : Bool?) -> @ffi.Js {
  match v {
    Some(b) => @ffi.js(b)
    None => @ffi.ffi_undefined()
  }
}

///|
extern "js" fn ffi_curated_sqlite_memory_config(
  install_reactivity_hooks : @ffi.Js,
) -> @ffi.Js =
  #| (installReactivityHooks) => {
  #|   const cfg = {};
  #|   if (installReactivityHooks !== undefined) cfg.installReactivityHooks = installReactivityHooks;
  #|   return cfg;
  #| }

///|
extern "js" fn ffi_curated_sqlite_memory_layer(
  config : @ffi.Js,
) -> () -> @ffi.Js =
  #| (config) => () => import("@effect/sql-sqlite-wasm/SqliteClient").then((m) => m.layerMemory(config))

///|
/// Build a typed `SqliteClientMemoryConfig` for `@effect/sql-sqlite-wasm`.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/SqlSqliteWasm`.
pub fn sqlite_memory_config(
  install_reactivity_hooks? : Bool,
) -> SqliteClientMemoryConfig {
  ffi_curated_sqlite_memory_config(opt_bool_js(install_reactivity_hooks)).cast()
}

///|
/// Build a lazy in-memory `@effect/sql-sqlite-wasm/SqliteClient.layerMemory`.
///
/// - **Upstream**: `@effect/sql-sqlite-wasm/SqliteClient.layerMemory`
/// - **API Docs**: https://effect.website/docs/v4/api/sql-sqlite-wasm/SqliteClient#layerMemory
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/sql/sqlite-wasm/src/SqliteClient.ts#L539
pub fn[RIn] layer_memory(
  install_reactivity_hooks? : Bool,
) -> @Effect.Layer[@Effect.Provided[@Sql.SqlClient], @Sql.SqlError, RIn] {
  let cfg = sqlite_memory_config(install_reactivity_hooks?)
  @Effect.Layer::unsafe_from_promise(
    ffi_curated_sqlite_memory_layer(@ffi.js(cfg)),
  )
}
