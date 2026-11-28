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
/// Memory configuration object for `@effect/sql-sqlite-wasm/SqliteClient`.
///
/// - **Upstream**: `@effect/sql-sqlite-wasm/SqliteClient.SqliteClientMemoryConfig`
#external
pub type SqliteClientMemoryConfig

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
  let raw : @Effect.Layer[
    @Effect.Provided[@Sql.SqlClient],
    @Effect.RawError,
    RIn,
  ] = @Effect.Layer::unsafe_from_promise(
    ffi_curated_sqlite_memory_layer(@ffi.js(cfg)),
  )
  raw.map_error(fn(e) { @Sql.SqlError::from_raw(e) })
}

///|
/// Build `MigratorOptions` from a `loader` effect and optional `schema_directory` / `table`.
///
/// - **Extension**: Typed options constructor in `opraying/effect/SqlSqliteWasm`.
pub fn[R] MigratorOptions::make(
  loader : @Effect.Effect[
    Array[@Sql.ResolvedMigration],
    @Effect.UpstreamError,
    R,
  ],
  schema_directory? : String,
  table? : String,
) -> MigratorOptions {
  let js_loader = @ffi.ffi_map(@ffi.js(loader), fn(xs) {
    let arr : Array[@Sql.ResolvedMigration] = xs.cast()
    @ffi.js(FixedArray::from_array(arr))
  })
  ffi_sqlite_migrator_options(js_loader, schema_directory, table).cast()
}

///|
/// Construct a `MigrationError` wrapped as `@Effect.UpstreamError`
/// (`@effect/sql-sqlite-wasm/SqliteMigrator.MigrationError`).
///
/// - **Upstream**: `@effect/sql-sqlite-wasm/SqliteMigrator.MigrationError`
pub fn sqlite_migrator_migration_error(
  message : String,
  kind~ : String = "Failed",
) -> @Effect.UpstreamError {
  let cls = ffi_sqlite_module_prop(
    @ffi.js(fn(opts : MigratorOptions) { ffi_sqlite_migrator_run(opts) }),
    "@effect/sql-sqlite-wasm/SqliteMigrator",
    "MigrationError",
  )
  @Effect.upstream_error_from_js(
    ffi_sqlite_new_migration_error(cls, kind, message),
  )
}

///|
/// Create a SQLite (Wasm) migrator runner (`@effect/sql-sqlite-wasm/SqliteMigrator.make`).
///
/// - **Upstream**: `@effect/sql-sqlite-wasm/SqliteMigrator.make`
pub fn[R : @Sql.HasSqlClient] sqlite_migrator_make(
  transform_writes? : (@Effect.Effect[@Schema.Unknown, Error, R]) -> @Effect.Effect[
    @Schema.Unknown,
    Error,
    R,
  ],
  dump_schema? : (String, String) -> @Effect.Effect[Unit, Error, R],
) -> (MigratorOptions) -> @Effect.Effect[Array[(Double, String)], Error, R] {
  let tw_js = match transform_writes {
    Some(f) =>
      @ffi.js(fn(eff : @ffi.Js) -> @ffi.Js {
        @ffi.js(f(@Effect.unsafe_from_js(eff)))
      })
    None => @ffi.ffi_undefined()
  }
  let ds_js = match dump_schema {
    Some(f) =>
      @ffi.js(fn(path : String, table : String) -> @ffi.Js {
        @ffi.js(f(path, table))
      })
    None => @ffi.ffi_undefined()
  }
  let runner = ffi_sqlite_migrator_make(
    ffi_sqlite_migrator_init_opts(tw_js, ds_js),
  )
  fn(options : MigratorOptions) {
    let _cap_sql_client : (R) -> @Effect.Provided[@Sql.SqlClient] = @Sql.HasSqlClient::sql_client_cap
    ignore(_cap_sql_client)
    @Effect.Effect::decode_error_or_upstream_raw(
      @Effect.unsafe_from_js(
        @ffi.ffi_map(ffi_sqlite_migrator_call_runner(runner, options), fn(_ev) {
          let _ec : Array[(Double, String)] = {
            let _ja0 : FixedArray[@ffi.Js] = _ev.cast()
            Array::makei(_ja0.length(), fn(_ji0) {
              let _jt1 = _ja0[_ji0]
              (
                @ffi.ffi_tuple_at(_jt1, 0).cast(),
                @ffi.ffi_tuple_at(_jt1, 1).cast(),
              )
            })
          }
          @ffi.js(_ec)
        }),
      ),
      fn(raw) { Some((@Sql.SqlError::from_raw(raw) : Error)) },
    )
  }
}

///|
/// Create a migration loader from a glob record of async migration loaders
/// (`@effect/sql-sqlite-wasm/SqliteMigrator.fromGlob`).
///
/// - **Upstream**: `@effect/sql-sqlite-wasm/SqliteMigrator.fromGlob`
pub fn[V, R] sqlite_migrator_from_glob(
  migrations : Map[String, () -> V],
) -> @Effect.Effect[Array[@Sql.ResolvedMigration], @Effect.UpstreamError, R] {
  @Effect.Effect::decode_upstream(
    @Effect.unsafe_from_js(
      @ffi.ffi_map(
        ffi_sqlite_migrator_from_glob(
          @ffi.ffi_map_to_record(migrations, fn(loader) {
            ffi_sqlite_migrator_wrap_glob_loader(fn() { @ffi.js(loader()) })
          }),
        ),
        fn(_ev) {
          let _ec : Array[@Sql.ResolvedMigration] = {
            let _ja0 : FixedArray[@Sql.ResolvedMigration] = _ev.cast()
            Array::from_fixed_array(_ja0)
          }
          @ffi.js(_ec)
        },
      ),
    ),
  )
}
