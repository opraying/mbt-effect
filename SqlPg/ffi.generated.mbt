// Generated FFI declarations by scripts/gen-effect.mjs for SqlPg. Do not edit.

///|
extern "js" fn ffi_opts_pg_auth_options(
  user : @ffi.Js,
  password : @ffi.Js,
  salt : @ffi.Js,
) -> @ffi.Js =
  #| (user, password, salt) => {
  #|   const _o = {};
  #|   if (user !== undefined) _o["user"] = user;
  #|   if (password !== undefined) _o["password"] = password;
  #|   if (salt !== undefined) _o["salt"] = salt;
  #|   return _o;
  #| }

///|
#module("@effect/sql-pg/PgAuth")
extern "js" fn ffi_pg_auth_md5_password(options : @ffi.Js) -> @ffi.Js = "md5Password"

///|
extern "js" fn ffi_opts_pg_auth_options_2(
  password : @ffi.Js,
  nonce : @ffi.Js,
) -> @ffi.Js =
  #| (password, nonce) => {
  #|   const _o = {};
  #|   if (password !== undefined) _o["password"] = password;
  #|   if (nonce !== undefined) _o["nonce"] = nonce;
  #|   return _o;
  #| }

///|
#module("@effect/sql-pg/PgAuth")
extern "js" fn ffi_pg_auth_scram_init(options : @ffi.Js) -> @ffi.Js = "scramInit"

///|
#module("@effect/sql-pg/PgAuth")
extern "js" fn ffi_pg_auth_scram_continue(
  state : ScramFirst,
  challenge : Bytes,
) -> @ffi.Js = "scramContinue"

///|
#module("@effect/sql-pg/PgAuth")
extern "js" fn ffi_pg_auth_scram_finish(
  state : ScramFinal,
  challenge : Bytes,
) -> @ffi.Js = "scramFinish"

///|
extern "js" fn ffi_svc_pg_client_json(
  self_ : PgClient,
  arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, _) => self_.json(_)

///|
extern "js" fn ffi_svc_pg_client_listen(
  self_ : PgClient,
  channel : String,
) -> @ffi.Js =
  #| (self_, channel) => self_.listen(channel)

///|
extern "js" fn ffi_svc_pg_client_notify(
  self_ : PgClient,
  channel : String,
  payload : String,
) -> @ffi.Js =
  #| (self_, channel, payload) => self_.notify(channel, payload)

///|
extern "js" fn ffi_svc_pg_client_without_transforms(
  self_ : PgClient,
) -> @ffi.Js =
  #| (self_) => self_.withoutTransforms()

///|
extern "js" fn ffi_svc_pg_client_unsafe_(
  self_ : PgClient,
  sql : String,
  params : @ffi.Js,
) -> @ffi.Js =
  #| (self_, sql, params) => self_.unsafe(sql, params)

///|
extern "js" fn ffi_svc_pg_client_literal(
  self_ : PgClient,
  sql : String,
) -> @ffi.Js =
  #| (self_, sql) => self_.literal(sql)

///|
extern "js" fn ffi_svc_pg_client_in_(
  self_ : PgClient,
  value : @ffi.Js,
) -> @ffi.Js =
  #| (self_, value) => self_.in(value)

///|
extern "js" fn ffi_svc_pg_client_insert(
  self_ : PgClient,
  value : @ffi.Js,
) -> @ffi.Js =
  #| (self_, value) => self_.insert(value)

///|
extern "js" fn ffi_svc_pg_client_update(
  self_ : PgClient,
  value : @ffi.Js,
  omit : @ffi.Js,
) -> @ffi.Js =
  #| (self_, value, omit) => self_.update(value, omit)

///|
extern "js" fn ffi_svc_pg_client_update_values(
  self_ : PgClient,
  value : @ffi.Js,
  alias_ : String,
) -> @ffi.Js =
  #| (self_, value, arg_alias) => self_.updateValues(value, arg_alias)

///|
extern "js" fn ffi_svc_pg_client_and_(
  self_ : PgClient,
  clauses : @ffi.Js,
) -> @ffi.Js =
  #| (self_, clauses) => self_.and(clauses)

///|
extern "js" fn ffi_svc_pg_client_or_(
  self_ : PgClient,
  clauses : @ffi.Js,
) -> @ffi.Js =
  #| (self_, clauses) => self_.or(clauses)

///|
extern "js" fn ffi_svc_pg_client_csv(
  self_ : PgClient,
  values : @ffi.Js,
) -> @ffi.Js =
  #| (self_, values) => self_.csv(values)

///|
extern "js" fn ffi_svc_pg_client_join(
  self_ : PgClient,
  literal : String,
  add_parens : @ffi.Js,
  fallback : @ffi.Js,
) -> @ffi.Js =
  #| (self_, literal, addParens, fallback) => self_.join(literal, addParens, fallback)

///|
extern "js" fn ffi_opts_pg_client_options(
  sqlite : () -> @ffi.Js,
  pg : () -> @ffi.Js,
  mysql : () -> @ffi.Js,
  mssql : () -> @ffi.Js,
  clickhouse : () -> @ffi.Js,
) -> @ffi.Js =
  #| (sqlite, pg, mysql, mssql, clickhouse) => {
  #|   const _o = {};
  #|   if (sqlite !== undefined) _o["sqlite"] = sqlite;
  #|   if (pg !== undefined) _o["pg"] = pg;
  #|   if (mysql !== undefined) _o["mysql"] = mysql;
  #|   if (mssql !== undefined) _o["mssql"] = mssql;
  #|   if (clickhouse !== undefined) _o["clickhouse"] = clickhouse;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_svc_pg_client_on_dialect(
  self_ : PgClient,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.onDialect(options)

///|
extern "js" fn ffi_opts_pg_client_options_2(
  or_else : () -> @ffi.Js,
  sqlite : @ffi.Js,
  pg : @ffi.Js,
  mysql : @ffi.Js,
  mssql : @ffi.Js,
  clickhouse : @ffi.Js,
) -> @ffi.Js =
  #| (orElse, sqlite, pg, mysql, mssql, clickhouse) => {
  #|   const _o = {};
  #|   if (orElse !== undefined) _o["orElse"] = orElse;
  #|   if (sqlite !== undefined) _o["sqlite"] = sqlite;
  #|   if (pg !== undefined) _o["pg"] = pg;
  #|   if (mysql !== undefined) _o["mysql"] = mysql;
  #|   if (mssql !== undefined) _o["mssql"] = mssql;
  #|   if (clickhouse !== undefined) _o["clickhouse"] = clickhouse;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_svc_pg_client_on_dialect_or_else(
  self_ : PgClient,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.onDialectOrElse(options)

///|
extern "js" fn ffi_svc_pg_client_with_transaction(
  self_ : PgClient,
  effect : @ffi.Js,
) -> @ffi.Js =
  #| (self_, arg_self) => self_.withTransaction(arg_self)

///|
fn _gen_try_decode_union_965f2c2a(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "SqlError" => {
      let _e : Error = @Sql.SqlError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_svc_pg_client_after_commit(
  self_ : PgClient,
  effect : @ffi.Js,
) -> @ffi.Js =
  #| (self_, effect) => self_.afterCommit(effect)

///|
extern "js" fn ffi_svc_pg_client_reactive(
  self_ : PgClient,
  keys : @ffi.Js,
  effect : @ffi.Js,
) -> @ffi.Js =
  #| (self_, keys, effect) => self_.reactive(keys, effect)

///|
extern "js" fn ffi_svc_pg_client_reactive_mailbox(
  self_ : PgClient,
  keys : @ffi.Js,
  effect : @ffi.Js,
) -> @ffi.Js =
  #| (self_, keys, effect) => self_.reactiveMailbox(keys, effect)

///|
#module("@effect/sql-pg/PgClient")
extern "js" fn ffi_pg_client_make(options : PgPoolConfig) -> @ffi.Js = "make"

///|
extern "js" fn ffi_opts_pg_client_options_3(
  url : @ffi.Js,
  host : @ffi.Js,
  port : @ffi.Js,
  path : @ffi.Js,
  database : @ffi.Js,
  username : @ffi.Js,
  connect_timeout : @ffi.Js,
  keep_alive : @ffi.Js,
  application_name : @ffi.Js,
  startup_options : @ffi.Js,
  span_attributes : @ffi.Js,
  transform_result_names : @ffi.Js,
  transform_query_names : @ffi.Js,
  transform_json : @ffi.Js,
  multiplex : @ffi.Js,
  multiplex_concurrency : @ffi.Js,
  prepare : @ffi.Js,
  prepared_statement_cache_size : @ffi.Js,
  max_message_size : @ffi.Js,
  on_acquire : @ffi.Js,
  acquire_for_stream : @ffi.Js,
) -> @ffi.Js =
  #| (url, host, port, path, database, username, connectTimeout, keepAlive, applicationName, startupOptions, spanAttributes, transformResultNames, transformQueryNames, transformJson, multiplex, multiplexConcurrency, prepare, preparedStatementCacheSize, maxMessageSize, onAcquire, acquireForStream) => {
  #|   const _o = {};
  #|   if (url !== undefined) _o["url"] = url;
  #|   if (host !== undefined) _o["host"] = host;
  #|   if (port !== undefined) _o["port"] = port;
  #|   if (path !== undefined) _o["path"] = path;
  #|   if (database !== undefined) _o["database"] = database;
  #|   if (username !== undefined) _o["username"] = username;
  #|   if (connectTimeout !== undefined) _o["connectTimeout"] = connectTimeout;
  #|   if (keepAlive !== undefined) _o["keepAlive"] = keepAlive;
  #|   if (applicationName !== undefined) _o["applicationName"] = applicationName;
  #|   if (startupOptions !== undefined) _o["startupOptions"] = startupOptions;
  #|   if (spanAttributes !== undefined) _o["spanAttributes"] = spanAttributes;
  #|   if (transformResultNames !== undefined) _o["transformResultNames"] = transformResultNames;
  #|   if (transformQueryNames !== undefined) _o["transformQueryNames"] = transformQueryNames;
  #|   if (transformJson !== undefined) _o["transformJson"] = transformJson;
  #|   if (multiplex !== undefined) _o["multiplex"] = multiplex;
  #|   if (multiplexConcurrency !== undefined) _o["multiplexConcurrency"] = multiplexConcurrency;
  #|   if (prepare !== undefined) _o["prepare"] = prepare;
  #|   if (preparedStatementCacheSize !== undefined) _o["preparedStatementCacheSize"] = preparedStatementCacheSize;
  #|   if (maxMessageSize !== undefined) _o["maxMessageSize"] = maxMessageSize;
  #|   if (onAcquire !== undefined) _o["onAcquire"] = onAcquire;
  #|   if (acquireForStream !== undefined) _o["acquireForStream"] = acquireForStream;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("@effect/sql-pg/PgClient")
extern "js" fn ffi_pg_client_make_client(options : @ffi.Js) -> @ffi.Js = "makeClient"

///|
#module("@effect/sql-pg/PgClient")
extern "js" fn ffi_pg_client_layer_from(acquire : @ffi.Js) -> @ffi.Js = "layerFrom"

///|
#module("@effect/sql-pg/PgClient")
extern "js" fn ffi_pg_client_layer_config(config : @ffi.Js) -> @ffi.Js = "layerConfig"

///|
fn _gen_try_decode_union_1fa1cd19(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "ConfigError" => {
      let _e : Error = @Config.ConfigError::from_raw(_raw)
      Some(_e)
    }
    "SqlError" => {
      let _e : Error = @Sql.SqlError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
#module("@effect/sql-pg/PgClient")
extern "js" fn ffi_pg_client_layer(config : PgPoolConfig) -> @ffi.Js = "layer"

///|
#module("@effect/sql-pg/PgClient")
extern "js" fn ffi_pg_client_make_compiler(
  transform : @ffi.Js,
  transform_json : @ffi.Js,
) -> Compiler = "makeCompiler"

///|
extern "js" fn ffi_svc_pg_connection_stream(
  self_ : PgConnection,
  sql : String,
  params : @ffi.Js,
) -> @ffi.Js =
  #| (self_, sql, params) => self_.stream(sql, params)

///|
fn _gen_decode_err_sql_error(e : @ffi.Js) -> @ffi.Js {
  if @ffi.ffi_is_mbt_error(e) {
    e
  } else {
    @ffi.js(@Sql.SqlError::from_raw(e.cast()))
  }
}

///|
extern "js" fn ffi_svc_pg_connection_query(
  self_ : PgConnection,
  sql : String,
  params : @ffi.Js,
  prepare : @ffi.Js,
) -> @ffi.Js =
  #| (self_, sql, params, prepare) => self_.query(sql, params, prepare)

///|
extern "js" fn ffi_svc_pg_connection_query_values(
  self_ : PgConnection,
  sql : String,
  params : @ffi.Js,
  prepare : @ffi.Js,
) -> @ffi.Js =
  #| (self_, sql, params, prepare) => self_.queryValues(sql, params, prepare)

///|
extern "js" fn ffi_svc_pg_connection_listen(
  self_ : PgConnection,
  channel : String,
) -> @ffi.Js =
  #| (self_, channel) => self_.listen(channel)

///|
#module("@effect/sql-pg/PgConnection")
extern "js" fn ffi_pg_connection_make(options : SqlPgConfig) -> @ffi.Js = "make"

///|
#module("@effect/sql-pg/PgMigrator")
extern "js" fn ffi_pg_migrator_run(options : MigratorOptions) -> @ffi.Js = "run"

///|
#module("@effect/sql-pg/PgMigrator")
extern "js" fn ffi_pg_migrator_layer(options : MigratorOptions) -> @ffi.Js = "layer"

///|
#module("@effect/sql-pg/PgMigrator")
extern "js" fn ffi_pg_migrator_from_babel_glob(migrations : @ffi.Js) -> @ffi.Js = "fromBabelGlob"

///|
#module("@effect/sql-pg/PgMigrator")
extern "js" fn ffi_pg_migrator_from_record(migrations : @ffi.Js) -> @ffi.Js = "fromRecord"

///|
#module("@effect/sql-pg/PgMigrator")
extern "js" fn ffi_pg_migrator_from_file_system(directory : String) -> @ffi.Js = "fromFileSystem"

///|
extern "js" fn ffi_svc_pg_pool_use_(
  self_ : PgPool,
  f : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js =
  #| (self_, f) => self_.use(f)

///|
extern "js" fn ffi_svc_pg_pool_invalidate(
  self_ : PgPool,
  connection : PgConnection,
) -> @ffi.Js =
  #| (self_, connection) => self_.invalidate(connection)

///|
#module("@effect/sql-pg/PgPool")
extern "js" fn ffi_pg_pool_make(options : SqlPgConfig) -> @ffi.Js = "make"

///|
extern "js" fn ffi_opts_pg_protocol_options(
  max_message_size : @ffi.Js,
) -> @ffi.Js =
  #| (maxMessageSize) => {
  #|   const _o = {};
  #|   if (maxMessageSize !== undefined) _o["maxMessageSize"] = maxMessageSize;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("@effect/sql-pg/PgProtocol")
extern "js" fn ffi_pg_protocol_make_parser(options : @ffi.Js) -> Parser = "makeParser"

///|
#module("@effect/sql-pg/PgProtocol")
extern "js" fn ffi_pg_protocol_encode_parse(
  options : PgProtocolOptions,
) -> @ffi.Js = "encodeParse"

///|
#module("@effect/sql-pg/PgProtocol")
extern "js" fn ffi_pg_protocol_encode_bind(
  options : PgProtocolOptionsHandle,
) -> @ffi.Js = "encodeBind"

///|
#module("@effect/sql-pg/PgProtocol")
extern "js" fn ffi_pg_protocol_make_bind_encoder(
  write_parameter : (@ffi.Js, @ffi.Js) -> @ffi.Js,
  text_format : @ffi.Js,
) -> PgProtocolMakeBindEncoderOut = "makeBindEncoder"

///|
#module("@effect/sql-pg/PgProtocol")
extern "js" fn ffi_pg_protocol_encode_execute(
  options : PgProtocolOptions,
) -> Bytes = "encodeExecute"

///|
#module("@effect/sql-pg/PgProtocol")
extern "js" fn ffi_pg_protocol_encode_describe(
  options : PgProtocolOptions,
) -> Bytes = "encodeDescribe"

///|
#module("@effect/sql-pg/PgProtocol")
extern "js" fn ffi_pg_protocol_encode_close(
  options : PgProtocolOptions,
) -> Bytes = "encodeClose"

///|
#module("@effect/sql-pg/PgProtocol")
extern "js" fn ffi_pg_protocol_encode_sync() -> Bytes = "encodeSync"

///|
#module("@effect/sql-pg/PgProtocol")
extern "js" fn ffi_pg_protocol_encode_flush() -> Bytes = "encodeFlush"

///|
#module("@effect/sql-pg/PgProtocol")
extern "js" fn ffi_pg_protocol_encode_terminate() -> Bytes = "encodeTerminate"

///|
#module("@effect/sql-pg/PgProtocol")
extern "js" fn ffi_pg_protocol_encode_password_message(
  options : PgProtocolOptions,
) -> Bytes = "encodePasswordMessage"

///|
#module("@effect/sql-pg/PgProtocol")
extern "js" fn ffi_pg_protocol_encode_sasl_initial_response(
  options : PgProtocolOptionsHandle,
) -> Bytes = "encodeSASLInitialResponse"

///|
#module("@effect/sql-pg/PgProtocol")
extern "js" fn ffi_pg_protocol_encode_sasl_response(
  options : PgProtocolOptionsHandle,
) -> Bytes = "encodeSASLResponse"

///|
#module("@effect/sql-pg/PgProtocol")
extern "js" fn ffi_pg_protocol_encode(message : FrontendMessage) -> @ffi.Js = "encode"

///|
#module("@effect/sql-pg/PgProtocol")
extern "js" fn ffi_pg_protocol_encode_ssl_request() -> Bytes = "encodeSslRequest"

///|
#module("@effect/sql-pg/PgProtocol")
extern "js" fn ffi_pg_protocol_decode_ssl_response(byte : Int32) -> @ffi.Js = "decodeSslResponse"

///|
#module("@effect/sql-pg/PgProtocol")
extern "js" fn ffi_pg_protocol_encode_startup_message(
  parameters : StartupParameters,
) -> Bytes = "encodeStartupMessage"

///|
extern "js" fn ffi_opts_pg_protocol_options_2(
  pid : @ffi.Js,
  secret : @ffi.Js,
) -> @ffi.Js =
  #| (pid, secret) => {
  #|   const _o = {};
  #|   if (pid !== undefined) _o["pid"] = pid;
  #|   if (secret !== undefined) _o["secret"] = secret;
  #|   return _o;
  #| }

///|
#module("@effect/sql-pg/PgProtocol")
extern "js" fn ffi_pg_protocol_encode_cancel_request(
  options : @ffi.Js,
) -> Bytes = "encodeCancelRequest"

///|
#module("@effect/sql-pg/PgTypes")
extern "js" fn ffi_pg_types_array_oid_for(
  element_oid : Int32,
  registry : @ffi.Js,
) -> @ffi.Js = "arrayOidFor"

///|
#module("@effect/sql-pg/PgTypes")
extern "js" fn ffi_pg_types_make_registry() -> Registry = "makeRegistry"

///|
#module("@effect/sql-pg/PgTypes")
extern "js" fn ffi_pg_types_register(oid : Int32, codec : @ffi.Js) -> Unit = "register"

///|
#module("@effect/sql-pg/PgTypes")
extern "js" fn ffi_pg_types_unregister(oid : Int32) -> Unit = "unregister"

///|
#module("@effect/sql-pg/PgTypes")
extern "js" fn ffi_pg_types_make_field_reader(
  columns : @ffi.Js,
  registry : @ffi.Js,
) -> @ffi.Js = "makeFieldReader"

///|
#module("@effect/sql-pg/PgTypes")
extern "js" fn ffi_pg_types_encode(
  value : @ffi.Js,
  oid : Int32,
  registry : @ffi.Js,
) -> @ffi.Js = "encode"

///|
#module("@effect/sql-pg/PgTypes")
extern "js" fn ffi_pg_types_decode(
  bytes : Bytes,
  oid : Int32,
  format : Int32,
  registry : @ffi.Js,
) -> @ffi.Js = "decode"

///|
#module("@effect/sql-pg/PgTypes")
extern "js" fn ffi_pg_types_is_parameter(value : @ffi.Js) -> Bool = "isParameter"

///|
#module("@effect/sql-pg/PgTypes")
extern "js" fn ffi_pg_types_encode_parameter(
  parameter : Parameter,
  registry : @ffi.Js,
) -> @ffi.Js = "encodeParameter"

///|
#module("@effect/sql-pg/PgTypes")
extern "js" fn ffi_pg_types_is_text_format(parameter : Parameter) -> Bool = "isTextFormat"

///|
#module("@effect/sql-pg/PgTypes")
extern "js" fn ffi_pg_types_write_parameter(
  sink : ValueSink,
  parameter : Parameter,
  registry : @ffi.Js,
) -> @ffi.Js = "writeParameter"

///|
#module("@effect/sql-pg/PgTypes")
extern "js" fn ffi_pg_types_bool(value : @ffi.Js) -> Parameter = "bool"

///|
#module("@effect/sql-pg/PgTypes")
extern "js" fn ffi_pg_types_int2(value : @ffi.Js) -> Parameter = "int2"

///|
#module("@effect/sql-pg/PgTypes")
extern "js" fn ffi_pg_types_int4(value : @ffi.Js) -> Parameter = "int4"

///|
#module("@effect/sql-pg/PgTypes")
extern "js" fn ffi_pg_types_int8(value : @ffi.Js) -> Parameter = "int8"

///|
#module("@effect/sql-pg/PgTypes")
extern "js" fn ffi_pg_types_oid(value : @ffi.Js) -> Parameter = "oid"

///|
#module("@effect/sql-pg/PgTypes")
extern "js" fn ffi_pg_types_float4(value : @ffi.Js) -> Parameter = "float4"

///|
#module("@effect/sql-pg/PgTypes")
extern "js" fn ffi_pg_types_float8(value : @ffi.Js) -> Parameter = "float8"

///|
#module("@effect/sql-pg/PgTypes")
extern "js" fn ffi_pg_types_numeric(value : @ffi.Js) -> Parameter = "numeric"

///|
#module("@effect/sql-pg/PgTypes")
extern "js" fn ffi_pg_types_text(value : @ffi.Js) -> Parameter = "text"

///|
#module("@effect/sql-pg/PgTypes")
extern "js" fn ffi_pg_types_varchar(value : @ffi.Js) -> Parameter = "varchar"

///|
#module("@effect/sql-pg/PgTypes")
extern "js" fn ffi_pg_types_bpchar(value : @ffi.Js) -> Parameter = "bpchar"

///|
#module("@effect/sql-pg/PgTypes")
extern "js" fn ffi_pg_types_name(value : @ffi.Js) -> Parameter = "name"

///|
#module("@effect/sql-pg/PgTypes")
extern "js" fn ffi_pg_types_bytea(value : @ffi.Js) -> Parameter = "bytea"

///|
#module("@effect/sql-pg/PgTypes")
extern "js" fn ffi_pg_types_json(value : @ffi.Js) -> Parameter = "json"

///|
#module("@effect/sql-pg/PgTypes")
extern "js" fn ffi_pg_types_jsonb(value : @ffi.Js) -> Parameter = "jsonb"

///|
#module("@effect/sql-pg/PgTypes")
extern "js" fn ffi_pg_types_uuid(value : @ffi.Js) -> Parameter = "uuid"

///|
#module("@effect/sql-pg/PgTypes")
extern "js" fn ffi_pg_types_inet(value : @ffi.Js) -> Parameter = "inet"

///|
#module("@effect/sql-pg/PgTypes")
extern "js" fn ffi_pg_types_cidr(value : @ffi.Js) -> Parameter = "cidr"

///|
#module("@effect/sql-pg/PgTypes")
extern "js" fn ffi_pg_types_date(value : @ffi.Js) -> Parameter = "date"

///|
#module("@effect/sql-pg/PgTypes")
extern "js" fn ffi_pg_types_time(value : @ffi.Js) -> Parameter = "time"

///|
#module("@effect/sql-pg/PgTypes")
extern "js" fn ffi_pg_types_timetz(value : @ffi.Js) -> Parameter = "timetz"

///|
#module("@effect/sql-pg/PgTypes")
extern "js" fn ffi_pg_types_timestamp(value : @ffi.Js) -> Parameter = "timestamp"

///|
#module("@effect/sql-pg/PgTypes")
extern "js" fn ffi_pg_types_timestamptz(value : @ffi.Js) -> Parameter = "timestamptz"

///|
#module("@effect/sql-pg/PgTypes")
extern "js" fn ffi_pg_types_interval(value : @ffi.Js) -> Parameter = "interval"

///|
#module("@effect/sql-pg/PgTypes")
extern "js" fn ffi_pg_types_array(
  values : @ffi.Js,
  element_oid : Int32,
  registry : @ffi.Js,
) -> @ffi.Js = "array"

///|
extern "js" fn ffi_get_array_helper_tag(self_ : ArrayHelper) -> String =
  #| (self_) => self_._tag

///|
extern "js" fn ffi_get_dequeue_strategy(self_ : Dequeue) -> @ffi.Js =
  #| (self_) => self_.strategy

///|
extern "js" fn ffi_get_dequeue_capacity(self_ : Dequeue) -> Double =
  #| (self_) => self_.capacity

///|
extern "js" fn ffi_get_dequeue_schedule_running(self_ : Dequeue) -> @ffi.Js =
  #| (self_) => self_.scheduleRunning

///|
extern "js" fn ffi_get_parameter_oid(self_ : Parameter) -> Double =
  #| (self_) => self_.oid

///|
extern "js" fn ffi_get_sql_pg_result_command(self_ : SqlPgResult) -> String =
  #| (self_) => self_.command

///|
extern "js" fn ffi_get_sql_pg_result_row_count(self_ : SqlPgResult) -> @ffi.Js =
  #| (self_) => self_.rowCount

///|
extern "js" fn ffi_get_sql_pg_result_oid(self_ : SqlPgResult) -> @ffi.Js =
  #| (self_) => self_.oid

///|
extern "js" fn ffi_get_sql_pg_result_rows(self_ : SqlPgResult) -> @ffi.Js =
  #| (self_) => self_.rows
