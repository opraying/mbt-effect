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
  @Effect.Layer::unsafe_from_promise(ffi_curated_mssql_layer(@ffi.js(cfg)))
}
