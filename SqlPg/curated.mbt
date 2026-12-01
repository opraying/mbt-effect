// Curated MoonBit typed config and layer builders for @effect/sql-pg.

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
extern "js" fn ffi_curated_pg_config_url(
  url : @ffi.Js,
  ssl : @ffi.Js,
  application_name : String?,
  max_connections : Int32?,
  min_connections : Int32?,
  connect_timeout : @ffi.Js,
  idle_timeout : @ffi.Js,
  acquire_timeout : @ffi.Js,
  transform_json : @ffi.Js,
  prepare : @ffi.Js,
) -> @ffi.Js =
  #| (url, ssl, applicationName, maxConnections, minConnections, connectTimeout, idleTimeout, acquireTimeout, transformJson, prepare) => {
  #|   const cfg = { url };
  #|   if (ssl !== undefined) cfg.ssl = ssl;
  #|   if (applicationName !== undefined) cfg.applicationName = applicationName;
  #|   if (maxConnections !== undefined) cfg.maxConnections = maxConnections;
  #|   if (minConnections !== undefined) cfg.minConnections = minConnections;
  #|   if (connectTimeout !== undefined) cfg.connectTimeout = connectTimeout;
  #|   if (idleTimeout !== undefined) cfg.idleTimeout = idleTimeout;
  #|   if (acquireTimeout !== undefined) cfg.acquireTimeout = acquireTimeout;
  #|   if (transformJson !== undefined) cfg.transformJson = transformJson;
  #|   if (prepare !== undefined) cfg.prepare = prepare;
  #|   return cfg;
  #| }

///|
extern "js" fn ffi_curated_pg_config_host(
  host : String,
  port : Int32,
  database : String?,
  username : String?,
  password : @ffi.Js,
  ssl : @ffi.Js,
  application_name : String?,
  max_connections : Int32?,
  min_connections : Int32?,
  connect_timeout : @ffi.Js,
  idle_timeout : @ffi.Js,
  acquire_timeout : @ffi.Js,
  transform_json : @ffi.Js,
  prepare : @ffi.Js,
) -> @ffi.Js =
  #| (host, port, database, username, password, ssl, applicationName, maxConnections, minConnections, connectTimeout, idleTimeout, acquireTimeout, transformJson, prepare) => {
  #|   const cfg = { host, port };
  #|   if (database !== undefined) cfg.database = database;
  #|   if (username !== undefined) cfg.username = username;
  #|   if (password !== undefined) cfg.password = password;
  #|   if (ssl !== undefined) cfg.ssl = ssl;
  #|   if (applicationName !== undefined) cfg.applicationName = applicationName;
  #|   if (maxConnections !== undefined) cfg.maxConnections = maxConnections;
  #|   if (minConnections !== undefined) cfg.minConnections = minConnections;
  #|   if (connectTimeout !== undefined) cfg.connectTimeout = connectTimeout;
  #|   if (idleTimeout !== undefined) cfg.idleTimeout = idleTimeout;
  #|   if (acquireTimeout !== undefined) cfg.acquireTimeout = acquireTimeout;
  #|   if (transformJson !== undefined) cfg.transformJson = transformJson;
  #|   if (prepare !== undefined) cfg.prepare = prepare;
  #|   return cfg;
  #| }

///|
extern "js" fn ffi_curated_pg_layer(config : @ffi.Js) -> () -> @ffi.Js =
  #| (config) => () => import("@effect/sql-pg/PgClient").then((m) => m.layer(config))

///|
/// Build a typed `PgPoolConfig` from a redacted connection URL.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/SqlPg`.
pub fn pg_config_url(
  url : @Providers.Redacted[String],
  ssl? : Bool,
  application_name? : String,
  max_connections? : Int32,
  min_connections? : Int32,
  connect_timeout? : @Effect.Duration,
  idle_timeout? : @Effect.Duration,
  acquire_timeout? : @Effect.Duration,
  transform_json? : Bool,
  prepare? : Bool,
) -> PgPoolConfig {
  ffi_curated_pg_config_url(
    @ffi.js(url),
    opt_bool_js(ssl),
    application_name,
    max_connections,
    min_connections,
    opt_dur_js(connect_timeout),
    opt_dur_js(idle_timeout),
    opt_dur_js(acquire_timeout),
    opt_bool_js(transform_json),
    opt_bool_js(prepare),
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
/// Build a lazy `@effect/sql-pg/PgClient.layer` from a redacted PostgreSQL URL.
///
/// - **Upstream**: `@effect/sql-pg/PgClient.layer`
/// - **API Docs**: https://effect.website/docs/v4/api/sql-pg/PgClient#layer
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/sql/pg/src/PgClient.ts#L496
pub fn[RIn] layer_url(
  url : @Providers.Redacted[String],
  ssl? : Bool,
  application_name? : String,
  max_connections? : Int32,
  min_connections? : Int32,
  connect_timeout? : @Effect.Duration,
  idle_timeout? : @Effect.Duration,
  acquire_timeout? : @Effect.Duration,
  transform_json? : Bool,
  prepare? : Bool,
) -> @Effect.Layer[@Effect.Provided[@Sql.SqlClient], @Sql.SqlError, RIn] {
  let cfg = pg_config_url(
    url,
    ssl?,
    application_name?,
    max_connections?,
    min_connections?,
    connect_timeout?,
    idle_timeout?,
    acquire_timeout?,
    transform_json?,
    prepare?,
  )
  decode_sql_layer(ffi_curated_pg_layer(@ffi.js(cfg)))
}

///|
/// Build a lazy `@effect/sql-pg/PgClient.layer` from host/port/credentials.
///
/// - **Upstream**: `@effect/sql-pg/PgClient.layer`
/// - **API Docs**: https://effect.website/docs/v4/api/sql-pg/PgClient#layer
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/sql/pg/src/PgClient.ts#L496
pub fn[RIn] layer_host(
  host~ : String = "localhost",
  port~ : Int32 = 5432,
  database? : String,
  username? : String,
  password? : @Providers.Redacted[String],
  ssl? : Bool,
  application_name? : String,
  max_connections? : Int32,
  min_connections? : Int32,
  connect_timeout? : @Effect.Duration,
  idle_timeout? : @Effect.Duration,
  acquire_timeout? : @Effect.Duration,
  transform_json? : Bool,
  prepare? : Bool,
) -> @Effect.Layer[@Effect.Provided[@Sql.SqlClient], @Sql.SqlError, RIn] {
  let cfg = ffi_curated_pg_config_host(
    host,
    port,
    database,
    username,
    opt_redacted_js(password),
    opt_bool_js(ssl),
    application_name,
    max_connections,
    min_connections,
    opt_dur_js(connect_timeout),
    opt_dur_js(idle_timeout),
    opt_dur_js(acquire_timeout),
    opt_bool_js(transform_json),
    opt_bool_js(prepare),
  )
  decode_sql_layer(ffi_curated_pg_layer(cfg))
}

///|
/// Return the SASL mechanism name implemented by `PgAuth` (`"SCRAM-SHA-256"`).
///
/// - **Upstream**: `@effect/sql-pg/PgAuth.SCRAM_SHA_256`
pub fn pg_auth_scram_sha_256() -> String {
  ffi_pg_module_prop(
    @ffi.js(fn(opts : @ffi.Js) { ffi_pg_auth_md5_password(opts) }),
    "@effect/sql-pg/PgAuth",
    "SCRAM_SHA_256",
  ).cast()
}

///|
/// Return the default `maxMessageSize` for `PgProtocol.makeParser` (16 MiB).
///
/// - **Upstream**: `@effect/sql-pg/PgProtocol.defaultMaxMessageSize`
pub fn pg_protocol_default_max_message_size() -> Double {
  ffi_pg_module_prop(
    @ffi.js(fn(opts : @ffi.Js) { ffi_pg_protocol_make_parser(opts) }),
    "@effect/sql-pg/PgProtocol",
    "defaultMaxMessageSize",
  ).cast()
}

///|
/// Build `MigratorOptions` from a `loader` effect and optional `schema_directory` / `table`.
///
/// - **Extension**: Typed options constructor in `opraying/effect/SqlPg`.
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
  ffi_pg_migrator_options(js_loader, schema_directory, table).cast()
}

///|
/// Construct a `MigrationError` wrapped as `@Effect.UpstreamError`
/// (`@effect/sql-pg/PgMigrator.MigrationError`).
///
/// - **Upstream**: `@effect/sql-pg/PgMigrator.MigrationError`
pub fn pg_migrator_migration_error(
  message : String,
  kind~ : String = "Failed",
) -> @Effect.UpstreamError {
  let cls = ffi_pg_module_prop(
    @ffi.js(fn(opts : MigratorOptions) { ffi_pg_migrator_run(opts) }),
    "@effect/sql-pg/PgMigrator",
    "MigrationError",
  )
  @Effect.upstream_error_from_js(ffi_pg_new_migration_error(cls, kind, message))
}

///|
/// Create a PostgreSQL migrator runner (`@effect/sql-pg/PgMigrator.make`).
///
/// - **Upstream**: `@effect/sql-pg/PgMigrator.make`
pub fn[R : @Sql.HasSqlClient] pg_migrator_make(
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
        @ffi.js(f(@Effect.from_js_error(eff)))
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
  let runner = ffi_pg_migrator_make(ffi_pg_migrator_init_opts(tw_js, ds_js))
  fn(options : MigratorOptions) {
    let _cap_sql_client : (R) -> @Effect.Provided[@Sql.SqlClient] = @Sql.HasSqlClient::sql_client_cap
    ignore(_cap_sql_client)
    @Effect.Effect::decode_error_or_upstream_raw(
      @Effect.unsafe_from_js(
        @ffi.ffi_map(ffi_pg_migrator_call_runner(runner, options), fn(_ev) {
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
/// (`@effect/sql-pg/PgMigrator.fromGlob`).
///
/// - **Upstream**: `@effect/sql-pg/PgMigrator.fromGlob`
pub fn[V, R] pg_migrator_from_glob(
  migrations : Map[String, () -> V],
) -> @Effect.Effect[Array[@Sql.ResolvedMigration], @Effect.UpstreamError, R] {
  @Effect.Effect::decode_upstream(
    @Effect.unsafe_from_js(
      @ffi.ffi_map(
        ffi_pg_migrator_from_glob(
          @ffi.ffi_map_to_record(migrations, fn(loader) {
            ffi_pg_migrator_wrap_glob_loader(fn() { @ffi.js(loader()) })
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

///|
extern "js" fn ffi_pg_batch_statement(
  sql : String,
  params : @ffi.Js,
) -> BatchStatement =
  #| (sql, params) => params === undefined ? { sql } : { sql, params }

///|
/// Construct a PostgreSQL `BatchStatement` (`{ sql, params? }`) for `PgConnection::batch`.
///
/// - **Extension**: Typed options constructor in `opraying/effect/SqlPg`.
pub fn BatchStatement::make(
  sql : String,
  params? : ArrayView[Json],
) -> BatchStatement {
  let p = match params {
    Some(xs) => {
      let fa : FixedArray[@ffi.Js] = FixedArray::makei(xs.length(), fn(i) {
        @ffi.ffi_json_to_js(xs[i])
      })
      @ffi.js(fa)
    }
    None => @ffi.ffi_undefined()
  }
  ffi_pg_batch_statement(sql, p)
}
