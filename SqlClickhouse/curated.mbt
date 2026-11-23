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
  @Effect.Layer::unsafe_from_promise(ffi_curated_clickhouse_layer(@ffi.js(cfg)))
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
