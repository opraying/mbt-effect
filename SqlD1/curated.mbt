// Curated MoonBit typed config and layer builders for @effect/sql-d1.

///|
/// Cloudflare D1 database binding handle.
#external
pub type D1Database

///|
fn opt_dur_js(v : @Effect.Duration?) -> @ffi.Js {
  match v {
    Some(d) => @ffi.js(d)
    None => @ffi.ffi_undefined()
  }
}

///|
extern "js" fn ffi_curated_d1_config(
  db : @ffi.Js,
  prepare_cache_size : Int32?,
  prepare_cache_ttl : @ffi.Js,
) -> @ffi.Js =
  #| (db, prepareCacheSize, prepareCacheTTL) => {
  #|   const cfg = { db };
  #|   if (prepareCacheSize !== undefined) cfg.prepareCacheSize = prepareCacheSize;
  #|   if (prepareCacheTTL !== undefined) cfg.prepareCacheTTL = prepareCacheTTL;
  #|   return cfg;
  #| }

///|
extern "js" fn ffi_curated_d1_layer(config : @ffi.Js) -> () -> @ffi.Js =
  #| (config) => () => import("@effect/sql-d1/D1Client").then((m) => m.layer(config))

///|
/// Build a typed `D1ClientConfig` from a `D1Database` binding.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/SqlD1`.
pub fn d1_config(
  db : D1Database,
  prepare_cache_size? : Int32,
  prepare_cache_ttl? : @Effect.Duration,
) -> D1ClientConfig {
  ffi_curated_d1_config(
    @ffi.js(db),
    prepare_cache_size,
    opt_dur_js(prepare_cache_ttl),
  ).cast()
}

///|
/// Build a lazy `@effect/sql-d1/D1Client.layer` from a `D1Database` binding.
///
/// - **Upstream**: `@effect/sql-d1/D1Client.layer`
/// - **API Docs**: https://effect.website/docs/v4/api/sql-d1/D1Client#layer
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/sql/d1/src/D1Client.ts#L421
pub fn[RIn] layer_db(
  db : D1Database,
  prepare_cache_size? : Int32,
  prepare_cache_ttl? : @Effect.Duration,
) -> @Effect.Layer[@Effect.Provided[@Sql.SqlClient], @Sql.SqlError, RIn] {
  let cfg = d1_config(db, prepare_cache_size?, prepare_cache_ttl?)
  let raw : @Effect.Layer[
    @Effect.Provided[@Sql.SqlClient],
    @Effect.RawError,
    RIn,
  ] = @Effect.Layer::unsafe_from_promise(ffi_curated_d1_layer(@ffi.js(cfg)))
  raw.map_error(fn(e) { @Sql.SqlError::from_raw(e) })
}
