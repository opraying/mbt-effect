// Curated MoonBit typed config and layer builders for @effect/sql-mysql2.

///|
fn[T] opt_redacted_js(v : @Providers.Redacted[T]?) -> @ffi.Js {
  match v {
    Some(r) => @ffi.js(r)
    None => @ffi.ffi_undefined()
  }
}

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
extern "js" fn ffi_curated_mysql_config_url(
  url : @ffi.Js,
  max_connections : Int32?,
  connection_ttl : @ffi.Js,
  disable_prepared_statements : @ffi.Js,
) -> @ffi.Js =
  #| (url, maxConnections, connectionTTL, disablePreparedStatements) => {
  #|   const cfg = { url };
  #|   if (maxConnections !== undefined) cfg.maxConnections = maxConnections;
  #|   if (connectionTTL !== undefined) cfg.connectionTTL = connectionTTL;
  #|   if (disablePreparedStatements !== undefined) cfg.disablePreparedStatements = disablePreparedStatements;
  #|   return cfg;
  #| }

///|
extern "js" fn ffi_curated_mysql_config_host(
  host : String,
  port : Int32,
  database : String?,
  username : String?,
  password : @ffi.Js,
  max_connections : Int32?,
  connection_ttl : @ffi.Js,
  disable_prepared_statements : @ffi.Js,
) -> @ffi.Js =
  #| (host, port, database, username, password, maxConnections, connectionTTL, disablePreparedStatements) => {
  #|   const cfg = { host, port };
  #|   if (database !== undefined) cfg.database = database;
  #|   if (username !== undefined) cfg.username = username;
  #|   if (password !== undefined) cfg.password = password;
  #|   if (maxConnections !== undefined) cfg.maxConnections = maxConnections;
  #|   if (connectionTTL !== undefined) cfg.connectionTTL = connectionTTL;
  #|   if (disablePreparedStatements !== undefined) cfg.disablePreparedStatements = disablePreparedStatements;
  #|   return cfg;
  #| }

///|
extern "js" fn ffi_curated_mysql_layer(config : @ffi.Js) -> () -> @ffi.Js =
  #| (config) => () => import("@effect/sql-mysql2/MysqlClient").then((m) => m.layer(config))

///|
/// Build a typed `MysqlClientConfig` from a redacted MySQL connection URI.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/SqlMysql2`.
pub fn mysql_config_url(
  url : @Providers.Redacted[String],
  max_connections? : Int32,
  connection_ttl? : @Effect.Duration,
  disable_prepared_statements? : Bool,
) -> MysqlClientConfig {
  ffi_curated_mysql_config_url(
    @ffi.js(url),
    max_connections,
    opt_dur_js(connection_ttl),
    opt_bool_js(disable_prepared_statements),
  ).cast()
}

///|
fn[RIn] decode_sql_layer(
  load : () -> @ffi.Js,
) -> @Effect.Layer[@Effect.Provided[@Sql.SqlClient], @Sql.SqlError, RIn] {
  let raw : @Effect.Layer[
    @Effect.Provided[@Sql.SqlClient],
    @Effect.RawError,
    RIn,
  ] = @Effect.Layer::unsafe_from_promise(load)
  raw.map_error(fn(e) { @Sql.SqlError::from_raw(e) })
}

///|
/// Build a lazy `@effect/sql-mysql2/MysqlClient.layer` from a redacted connection URI.
///
/// - **Upstream**: `@effect/sql-mysql2/MysqlClient.layer`
/// - **API Docs**: https://effect.website/docs/v4/api/sql-mysql2/MysqlClient#layer
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/sql/mysql2/src/MysqlClient.ts#L501
pub fn[RIn] layer_url(
  url : @Providers.Redacted[String],
  max_connections? : Int32,
  connection_ttl? : @Effect.Duration,
  disable_prepared_statements? : Bool,
) -> @Effect.Layer[@Effect.Provided[@Sql.SqlClient], @Sql.SqlError, RIn] {
  let cfg = mysql_config_url(
    url,
    max_connections?,
    connection_ttl?,
    disable_prepared_statements?,
  )
  decode_sql_layer(ffi_curated_mysql_layer(@ffi.js(cfg)))
}

///|
/// Build a lazy `@effect/sql-mysql2/MysqlClient.layer` from host/port/credentials.
///
/// - **Upstream**: `@effect/sql-mysql2/MysqlClient.layer`
/// - **API Docs**: https://effect.website/docs/v4/api/sql-mysql2/MysqlClient#layer
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/sql/mysql2/src/MysqlClient.ts#L501
pub fn[RIn] layer_host(
  host~ : String = "localhost",
  port~ : Int32 = 3306,
  database? : String,
  username? : String,
  password? : @Providers.Redacted[String],
  max_connections? : Int32,
  connection_ttl? : @Effect.Duration,
  disable_prepared_statements? : Bool,
) -> @Effect.Layer[@Effect.Provided[@Sql.SqlClient], @Sql.SqlError, RIn] {
  let cfg = ffi_curated_mysql_config_host(
    host,
    port,
    database,
    username,
    opt_redacted_js(password),
    max_connections,
    opt_dur_js(connection_ttl),
    opt_bool_js(disable_prepared_statements),
  )
  decode_sql_layer(ffi_curated_mysql_layer(cfg))
}

///|
/// Build `MigratorOptions` from a `loader` effect and optional `schema_directory` / `table`.
///
/// - **Extension**: Typed options constructor in `opraying/effect/SqlMysql2`.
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
  ffi_mysql_migrator_options(js_loader, schema_directory, table).cast()
}

///|
/// Construct a `MigrationError` wrapped as `@Effect.UpstreamError`
/// (`@effect/sql-mysql2/MysqlMigrator.MigrationError`).
///
/// - **Upstream**: `@effect/sql-mysql2/MysqlMigrator.MigrationError`
pub fn mysql_migrator_migration_error(
  message : String,
  kind~ : String = "Failed",
) -> @Effect.UpstreamError {
  let cls = ffi_mysql_module_prop(
    @ffi.js(fn(opts : MigratorOptions) { ffi_mysql_migrator_run(opts) }),
    "@effect/sql-mysql2/MysqlMigrator",
    "MigrationError",
  )
  @Effect.upstream_error_from_js(
    ffi_mysql_new_migration_error(cls, kind, message),
  )
}

///|
/// Create a MySQL migrator runner (`@effect/sql-mysql2/MysqlMigrator.make`).
///
/// - **Upstream**: `@effect/sql-mysql2/MysqlMigrator.make`
pub fn[R : @Sql.HasSqlClient] mysql_migrator_make(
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
  let runner = ffi_mysql_migrator_make(
    ffi_mysql_migrator_init_opts(tw_js, ds_js),
  )
  fn(options : MigratorOptions) {
    let _cap_sql_client : (R) -> @Effect.Provided[@Sql.SqlClient] = @Sql.HasSqlClient::sql_client_cap
    ignore(_cap_sql_client)
    @Effect.Effect::decode_error_or_upstream_raw(
      @Effect.unsafe_from_js(
        @ffi.ffi_map(ffi_mysql_migrator_call_runner(runner, options), fn(_ev) {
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
/// (`@effect/sql-mysql2/MysqlMigrator.fromGlob`).
///
/// - **Upstream**: `@effect/sql-mysql2/MysqlMigrator.fromGlob`
pub fn[V, R] mysql_migrator_from_glob(
  migrations : Map[String, () -> V],
) -> @Effect.Effect[Array[@Sql.ResolvedMigration], @Effect.UpstreamError, R] {
  @Effect.Effect::decode_upstream(
    @Effect.unsafe_from_js(
      @ffi.ffi_map(
        ffi_mysql_migrator_from_glob(
          @ffi.ffi_map_to_record(migrations, fn(loader) {
            ffi_mysql_migrator_wrap_glob_loader(fn() { @ffi.js(loader()) })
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
