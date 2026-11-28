// Curated MoonBit typed config and layer builders for @effect/sql-mssql.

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
extern "js" fn ffi_curated_mssql_config(
  server : String,
  port : Int32?,
  database : String?,
  username : String?,
  password : @ffi.Js,
  domain : String?,
  instance_name : String?,
  encrypt : @ffi.Js,
  trust_server : @ffi.Js,
  connect_timeout : @ffi.Js,
  min_connections : Int32?,
  max_connections : Int32?,
) -> @ffi.Js =
  #| (server, port, database, username, password, domain, instanceName, encrypt, trustServer, connectTimeout, minConnections, maxConnections) => {
  #|   const cfg = { server };
  #|   if (port !== undefined) cfg.port = port;
  #|   if (database !== undefined) cfg.database = database;
  #|   if (username !== undefined) cfg.username = username;
  #|   if (password !== undefined) cfg.password = password;
  #|   if (domain !== undefined) cfg.domain = domain;
  #|   if (instanceName !== undefined) cfg.instanceName = instanceName;
  #|   if (encrypt !== undefined) cfg.encrypt = encrypt;
  #|   if (trustServer !== undefined) cfg.trustServer = trustServer;
  #|   if (connectTimeout !== undefined) cfg.connectTimeout = connectTimeout;
  #|   if (minConnections !== undefined) cfg.minConnections = minConnections;
  #|   if (maxConnections !== undefined) cfg.maxConnections = maxConnections;
  #|   return cfg;
  #| }

///|
extern "js" fn ffi_curated_mssql_layer(config : @ffi.Js) -> () -> @ffi.Js =
  #| (config) => () => import("@effect/sql-mssql/MssqlClient").then((m) => m.layer(config))

///|
/// Build a typed `MssqlClientConfig`.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/SqlMssql`.
pub fn mssql_config(
  server : String,
  port? : Int32,
  database? : String,
  username? : String,
  password? : @Providers.Redacted[String],
  domain? : String,
  instance_name? : String,
  encrypt? : Bool,
  trust_server? : Bool,
  connect_timeout? : @Effect.Duration,
  min_connections? : Int32,
  max_connections? : Int32,
) -> MssqlClientConfig {
  ffi_curated_mssql_config(
    server,
    port,
    database,
    username,
    opt_redacted_js(password),
    domain,
    instance_name,
    opt_bool_js(encrypt),
    opt_bool_js(trust_server),
    opt_dur_js(connect_timeout),
    min_connections,
    max_connections,
  ).cast()
}

///|
/// Build a lazy `@effect/sql-mssql/MssqlClient.layer` from server/credentials.
///
/// - **Upstream**: `@effect/sql-mssql/MssqlClient.layer`
/// - **API Docs**: https://effect.website/docs/v4/api/sql-mssql/MssqlClient#layer
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/sql/mssql/src/MssqlClient.ts#L738
pub fn[RIn] layer_server(
  server : String,
  port? : Int32,
  database? : String,
  username? : String,
  password? : @Providers.Redacted[String],
  domain? : String,
  instance_name? : String,
  encrypt? : Bool,
  trust_server? : Bool,
  connect_timeout? : @Effect.Duration,
  min_connections? : Int32,
  max_connections? : Int32,
) -> @Effect.Layer[@Effect.Provided[@Sql.SqlClient], @Sql.SqlError, RIn] {
  let cfg = mssql_config(
    server,
    port?,
    database?,
    username?,
    password?,
    domain?,
    instance_name?,
    encrypt?,
    trust_server?,
    connect_timeout?,
    min_connections?,
    max_connections?,
  )
  let raw : @Effect.Layer[
    @Effect.Provided[@Sql.SqlClient],
    @Effect.RawError,
    RIn,
  ] = @Effect.Layer::unsafe_from_promise(ffi_curated_mssql_layer(@ffi.js(cfg)))
  raw.map_error(fn(e) { @Sql.SqlError::from_raw(e) })
}

///|
/// Return the default mapping from Effect SQL primitive kind names (`"string"`,
/// `"number"`, `"bigint"`, `"boolean"`, `"Date"`, `"Uint8Array"`, `"Int8Array"`,
/// `"null"`) to Tedious `DataType` descriptors
/// (`@effect/sql-mssql/MssqlClient.defaultParameterTypes`).
///
/// - **Upstream**: `@effect/sql-mssql/MssqlClient.defaultParameterTypes`
pub fn mssql_client_default_parameter_types() -> Map[String, DataType] {
  let raw = ffi_mssql_module_prop(
    @ffi.js(fn(opts : MssqlClientConfig) { ffi_mssql_client_make(opts) }),
    "@effect/sql-mssql/MssqlClient",
    "defaultParameterTypes",
  )
  let out : Map[String, DataType] = Map([])
  for k in ffi_mssql_obj_keys(raw) {
    out[k] = ffi_mssql_obj_get(raw, k)
  }
  out
}

///|
/// Build `MigratorOptions` from a `loader` effect and optional `schema_directory` / `table`.
///
/// - **Extension**: Typed options constructor in `opraying/effect/SqlMssql`.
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
  ffi_mssql_migrator_options(js_loader, schema_directory, table).cast()
}

///|
/// Construct a `MigrationError` wrapped as `@Effect.UpstreamError`
/// (`@effect/sql-mssql/MssqlMigrator.MigrationError`).
///
/// - **Upstream**: `@effect/sql-mssql/MssqlMigrator.MigrationError`
pub fn mssql_migrator_migration_error(
  message : String,
  kind~ : String = "Failed",
) -> @Effect.UpstreamError {
  let cls = ffi_mssql_module_prop(
    @ffi.js(fn(opts : MigratorOptions) { ffi_mssql_migrator_run(opts) }),
    "@effect/sql-mssql/MssqlMigrator",
    "MigrationError",
  )
  @Effect.upstream_error_from_js(
    ffi_mssql_new_migration_error(cls, kind, message),
  )
}

///|
/// Create an MSSQL migrator runner (`@effect/sql-mssql/MssqlMigrator.make`).
///
/// - **Upstream**: `@effect/sql-mssql/MssqlMigrator.make`
pub fn[R : @Sql.HasSqlClient] mssql_migrator_make(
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
  let runner = ffi_mssql_migrator_make(
    ffi_mssql_migrator_init_opts(tw_js, ds_js),
  )
  fn(options : MigratorOptions) {
    let _cap_sql_client : (R) -> @Effect.Provided[@Sql.SqlClient] = @Sql.HasSqlClient::sql_client_cap
    ignore(_cap_sql_client)
    @Effect.Effect::decode_error_or_upstream_raw(
      @Effect.unsafe_from_js(
        @ffi.ffi_map(ffi_mssql_migrator_call_runner(runner, options), fn(_ev) {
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
/// (`@effect/sql-mssql/MssqlMigrator.fromGlob`).
///
/// - **Upstream**: `@effect/sql-mssql/MssqlMigrator.fromGlob`
pub fn[V, R] mssql_migrator_from_glob(
  migrations : Map[String, () -> V],
) -> @Effect.Effect[Array[@Sql.ResolvedMigration], @Effect.UpstreamError, R] {
  @Effect.Effect::decode_upstream(
    @Effect.unsafe_from_js(
      @ffi.ffi_map(
        ffi_mssql_migrator_from_glob(
          @ffi.ffi_map_to_record(migrations, fn(loader) {
            ffi_mssql_migrator_wrap_glob_loader(fn() { @ffi.js(loader()) })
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
