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
  let raw : @Effect.Layer[
    @Effect.Provided[@Sql.SqlClient],
    @Effect.RawError,
    RIn,
  ] = @Effect.Layer::unsafe_from_promise(ffi_curated_libsql_layer(@ffi.js(cfg)))
  raw.map_error(fn(e) { @Sql.SqlError::from_raw(e) })
}

///|
/// Build `MigratorOptions` from a `loader` effect and optional `schema_directory` / `table`.
///
/// - **Extension**: Typed options constructor in `opraying/effect/SqlLibsql`.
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
  ffi_libsql_migrator_options(js_loader, schema_directory, table).cast()
}

///|
/// Construct a `MigrationError` wrapped as `@Effect.UpstreamError`
/// (`@effect/sql-libsql/LibsqlMigrator.MigrationError`).
///
/// - **Upstream**: `@effect/sql-libsql/LibsqlMigrator.MigrationError`
pub fn libsql_migrator_migration_error(
  message : String,
  kind~ : String = "Failed",
) -> @Effect.UpstreamError {
  let cls = ffi_libsql_module_prop(
    @ffi.js(fn(opts : MigratorOptions) { ffi_libsql_migrator_run(opts) }),
    "@effect/sql-libsql/LibsqlMigrator",
    "MigrationError",
  )
  @Effect.upstream_error_from_js(
    ffi_libsql_new_migration_error(cls, kind, message),
  )
}

///|
/// Create a libSQL migrator runner (`@effect/sql-libsql/LibsqlMigrator.make`).
///
/// - **Upstream**: `@effect/sql-libsql/LibsqlMigrator.make`
pub fn[R : @Sql.HasSqlClient] libsql_migrator_make(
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
  let runner = ffi_libsql_migrator_make(
    ffi_libsql_migrator_init_opts(tw_js, ds_js),
  )
  fn(options : MigratorOptions) {
    let _cap_sql_client : (R) -> @Effect.Provided[@Sql.SqlClient] = @Sql.HasSqlClient::sql_client_cap
    ignore(_cap_sql_client)
    @Effect.Effect::decode_error_or_upstream_raw(
      @Effect.unsafe_from_js(
        @ffi.ffi_map(ffi_libsql_migrator_call_runner(runner, options), fn(_ev) {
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
/// (`@effect/sql-libsql/LibsqlMigrator.fromGlob`).
///
/// - **Upstream**: `@effect/sql-libsql/LibsqlMigrator.fromGlob`
pub fn[V, R] libsql_migrator_from_glob(
  migrations : Map[String, () -> V],
) -> @Effect.Effect[Array[@Sql.ResolvedMigration], @Effect.UpstreamError, R] {
  @Effect.Effect::decode_upstream(
    @Effect.unsafe_from_js(
      @ffi.ffi_map(
        ffi_libsql_migrator_from_glob(
          @ffi.ffi_map_to_record(migrations, fn(loader) {
            ffi_libsql_migrator_wrap_glob_loader(fn() { @ffi.js(loader()) })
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
