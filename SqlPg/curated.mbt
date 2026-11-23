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
  @Effect.Layer::unsafe_from_promise(ffi_curated_pg_layer(@ffi.js(cfg)))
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
  @Effect.Layer::unsafe_from_promise(ffi_curated_pg_layer(cfg))
}
