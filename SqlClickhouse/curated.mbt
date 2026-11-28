// Curated MoonBit typed config and layer builders for @effect/sql-clickhouse.

///|
fn opt_bool_js(v : Bool?) -> @ffi.Js {
  match v {
    Some(b) => @ffi.js(b)
    None => @ffi.ffi_undefined()
  }
}

///|
extern "js" fn ffi_curated_clickhouse_config(
  url : String,
  database : String?,
  username : String?,
  password : String?,
  access_token : String?,
  application : String?,
  request_timeout_ms : Int32?,
  max_open_connections : Int32?,
  disable_initial_ping : @ffi.Js,
) -> @ffi.Js =
  #| (url, database, username, password, accessToken, application, requestTimeout, maxOpenConnections, disableInitialPing) => {
  #|   const cfg = { url };
  #|   if (database !== undefined) cfg.database = database;
  #|   if (username !== undefined) cfg.username = username;
  #|   if (password !== undefined) cfg.password = password;
  #|   if (accessToken !== undefined) cfg.access_token = accessToken;
  #|   if (application !== undefined) cfg.application = application;
  #|   if (requestTimeout !== undefined) cfg.request_timeout = requestTimeout;
  #|   if (maxOpenConnections !== undefined) cfg.max_open_connections = maxOpenConnections;
  #|   if (disableInitialPing !== undefined) cfg.disableInitialPing = disableInitialPing;
  #|   return cfg;
  #| }

///|
extern "js" fn ffi_curated_clickhouse_layer(config : @ffi.Js) -> () -> @ffi.Js =
  #| (config) => () => import("@effect/sql-clickhouse/ClickhouseClient").then((m) => m.layer(config))

///|
fn unwrap_opt_redacted(v : @Providers.Redacted[String]?) -> String? {
  match v {
    Some(r) => Some(r.value())
    None => None
  }
}

///|
/// Build a typed `ClickhouseClientConfig`.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/SqlClickhouse`.
pub fn clickhouse_config(
  url : String,
  database? : String,
  username? : String,
  password? : @Providers.Redacted[String],
  access_token? : @Providers.Redacted[String],
  application? : String,
  request_timeout_ms? : Int32,
  max_open_connections? : Int32,
  disable_initial_ping? : Bool,
) -> ClickhouseClientConfig {
  ffi_curated_clickhouse_config(
    url,
    database,
    username,
    unwrap_opt_redacted(password),
    unwrap_opt_redacted(access_token),
    application,
    request_timeout_ms,
    max_open_connections,
    opt_bool_js(disable_initial_ping),
  ).cast()
}

///|
/// Build a lazy `@effect/sql-clickhouse/ClickhouseClient.layer` from a ClickHouse URL.
///
/// - **Upstream**: `@effect/sql-clickhouse/ClickhouseClient.layer`
/// - **API Docs**: https://effect.website/docs/v4/api/sql-clickhouse/ClickhouseClient#layer
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/sql/clickhouse/src/ClickhouseClient.ts#L529
pub fn[RIn] layer_url(
  url : String,
  database? : String,
  username? : String,
  password? : @Providers.Redacted[String],
  access_token? : @Providers.Redacted[String],
  application? : String,
  request_timeout_ms? : Int32,
  max_open_connections? : Int32,
  disable_initial_ping? : Bool,
) -> @Effect.Layer[@Effect.Provided[@Sql.SqlClient], @Sql.SqlError, RIn] {
  let cfg = clickhouse_config(
    url,
    database?,
    username?,
    password?,
    access_token?,
    application?,
    request_timeout_ms?,
    max_open_connections?,
    disable_initial_ping?,
  )
  let raw : @Effect.Layer[
    @Effect.Provided[@Sql.SqlClient],
    @Effect.RawError,
    RIn,
  ] = @Effect.Layer::unsafe_from_promise(
    ffi_curated_clickhouse_layer(@ffi.js(cfg)),
  )
  raw.map_error(fn(e) { @Sql.SqlError::from_raw(e) })
}

///|
/// Build a lazy `@effect/sql-clickhouse/ClickhouseClient.layer` with a `ToDuration` request timeout.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/SqlClickhouse`.
pub fn[D : @Effect.ToDuration, RIn] layer_url_timeout(
  url : String,
  request_timeout : D,
  database? : String,
  username? : String,
  password? : @Providers.Redacted[String],
  disable_initial_ping? : Bool,
) -> @Effect.Layer[@Effect.Provided[@Sql.SqlClient], @Sql.SqlError, RIn] {
  let ms = request_timeout.to_duration().to_millis_int()
  layer_url(
    url,
    database?,
    username?,
    password?,
    request_timeout_ms=ms,
    disable_initial_ping?,
  )
}

///|
/// Build `MigratorOptions` from a `loader` effect and optional `schema_directory` / `table`.
///
/// - **Extension**: Typed options constructor in `opraying/effect/SqlClickhouse`.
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
  ffi_clickhouse_migrator_options(js_loader, schema_directory, table).cast()
}

///|
/// Construct a `MigrationError` wrapped as `@Effect.UpstreamError`
/// (`@effect/sql-clickhouse/ClickhouseMigrator.MigrationError`).
///
/// - **Upstream**: `@effect/sql-clickhouse/ClickhouseMigrator.MigrationError`
pub fn clickhouse_migrator_migration_error(
  message : String,
  kind~ : String = "Failed",
) -> @Effect.UpstreamError {
  @Effect.upstream_error_from_js(
    ffi_clickhouse_new_migration_error(kind, message),
  )
}

///|
/// Create a lazy ClickHouse migrator runner
/// (`@effect/sql-clickhouse/ClickhouseMigrator.make`).
///
/// - **Upstream**: `@effect/sql-clickhouse/ClickhouseMigrator.make`
pub fn[R : @Sql.HasSqlClient] clickhouse_migrator_make(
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
  fn(options : MigratorOptions) {
    let _cap_sql_client : (R) -> @Effect.Provided[@Sql.SqlClient] = @Sql.HasSqlClient::sql_client_cap
    ignore(_cap_sql_client)
    @Effect.Effect::decode_error_or_upstream_raw(
      @Effect.unsafe_from_js(
        @ffi.ffi_map(
          @ffi.ffi_flat_map(
            @ffi.ffi_promise(fn() {
              ffi_clickhouse_migrator_make_run(tw_js, ds_js, options)
            }),
            fn(eff) { eff },
          ),
          fn(_ev) {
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
          },
        ),
      ),
      fn(raw) { Some((@Sql.SqlError::from_raw(raw) : Error)) },
    )
  }
}

///|
/// Create a lazy migration loader from a glob record of async migration loaders
/// (`@effect/sql-clickhouse/ClickhouseMigrator.fromGlob`).
///
/// - **Upstream**: `@effect/sql-clickhouse/ClickhouseMigrator.fromGlob`
pub fn[V, R] clickhouse_migrator_from_glob(
  migrations : Map[String, () -> V],
) -> @Effect.Effect[Array[@Sql.ResolvedMigration], @Effect.UpstreamError, R] {
  let rec = @ffi.ffi_map_to_record(migrations, fn(loader) {
    ffi_clickhouse_migrator_wrap_glob_loader(fn() { @ffi.js(loader()) })
  })
  @Effect.Effect::decode_upstream(
    @Effect.unsafe_from_js(
      @ffi.ffi_map(
        @ffi.ffi_flat_map(
          @ffi.ffi_promise(fn() { ffi_clickhouse_migrator_from_glob_run(rec) }),
          fn(eff) { eff },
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
