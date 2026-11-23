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
  @Effect.Layer::unsafe_from_promise(ffi_curated_mysql_layer(@ffi.js(cfg)))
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
  @Effect.Layer::unsafe_from_promise(ffi_curated_mysql_layer(cfg))
}
