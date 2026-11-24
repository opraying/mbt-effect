// Generated FFI declarations by scripts/gen-effect.mjs for SqlPg. Do not edit.

///|
extern "js" fn ffi_pg_auth_md5_password_run(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/sql-pg/PgAuth").then((m) => m.md5Password(options))

///|
extern "js" fn ffi_pg_auth_scram_init_run(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/sql-pg/PgAuth").then((m) => m.scramInit(options))

///|
extern "js" fn ffi_pg_auth_scram_continue_run(
  state : @ffi.Js,
  challenge : @ffi.Js,
) -> @ffi.Js =
  #| (state, challenge) => import("@effect/sql-pg/PgAuth").then((m) => m.scramContinue(state, challenge))

///|
extern "js" fn ffi_pg_auth_scram_finish_run(
  state : @ffi.Js,
  challenge : @ffi.Js,
) -> @ffi.Js =
  #| (state, challenge) => import("@effect/sql-pg/PgAuth").then((m) => m.scramFinish(state, challenge))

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
  value : PgClientValue,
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
  value : PgClientValue,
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
extern "js" fn ffi_svc_pg_client_on_dialect(
  self_ : PgClient,
  options : PgClientOptions,
) -> @ffi.Js =
  #| (self_, options) => self_.onDialect(options)

///|
extern "js" fn ffi_svc_pg_client_on_dialect_or_else(
  self_ : PgClient,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.onDialectOrElse(options)

///|
extern "js" fn ffi_svc_pg_client_with_transaction(
  recv_ : PgClient,
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (recv_, arg_self) => recv_.withTransaction(arg_self)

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
  keys : PgClientKeys,
  effect : @ffi.Js,
) -> @ffi.Js =
  #| (self_, keys, effect) => self_.reactive(keys, effect)

///|
extern "js" fn ffi_svc_pg_client_reactive_mailbox(
  self_ : PgClient,
  keys : PgClientKeys,
  effect : @ffi.Js,
) -> @ffi.Js =
  #| (self_, keys, effect) => self_.reactiveMailbox(keys, effect)

///|
extern "js" fn ffi_pg_client_make_run(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/sql-pg/PgClient").then((m) => m.make(options))

///|
extern "js" fn ffi_pg_client_make_client_run(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/sql-pg/PgClient").then((m) => m.makeClient(options))

///|
extern "js" fn ffi_pg_client_layer_from_load(acquire : @ffi.Js) -> @ffi.Js =
  #| (acquire) => import("@effect/sql-pg/PgClient").then((m) => m.layerFrom(acquire))

///|
extern "js" fn ffi_pg_client_layer_config_load(config : @ffi.Js) -> @ffi.Js =
  #| (config) => import("@effect/sql-pg/PgClient").then((m) => m.layerConfig(config))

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
extern "js" fn ffi_pg_client_layer_load(config : @ffi.Js) -> @ffi.Js =
  #| (config) => import("@effect/sql-pg/PgClient").then((m) => m.layer(config))

///|
extern "js" fn ffi_pg_client_make_compiler_run(
  transform : @ffi.Js,
  transform_json : @ffi.Js,
) -> @ffi.Js =
  #| (transform, transformJson) => import("@effect/sql-pg/PgClient").then((m) => m.makeCompiler(transform, transformJson))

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
extern "js" fn ffi_pg_connection_make_run(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/sql-pg/PgConnection").then((m) => m.make(options))

///|
extern "js" fn ffi_pg_migrator_run_run(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/sql-pg/PgMigrator").then((m) => m.run(options))

///|
extern "js" fn ffi_pg_migrator_layer_load(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/sql-pg/PgMigrator").then((m) => m.layer(options))

///|
extern "js" fn ffi_pg_migrator_make_run(p_0 : @ffi.Js) -> @ffi.Js =
  #| (__0) => import("@effect/sql-pg/PgMigrator").then((m) => m.make(__0))

///|
extern "js" fn ffi_pg_migrator_from_glob_run(migrations : @ffi.Js) -> @ffi.Js =
  #| (migrations) => import("@effect/sql-pg/PgMigrator").then((m) => m.fromGlob(migrations))

///|
extern "js" fn ffi_pg_migrator_from_babel_glob_run(
  migrations : @ffi.Js,
) -> @ffi.Js =
  #| (migrations) => import("@effect/sql-pg/PgMigrator").then((m) => m.fromBabelGlob(migrations))

///|
extern "js" fn ffi_pg_migrator_from_record_run(migrations : @ffi.Js) -> @ffi.Js =
  #| (migrations) => import("@effect/sql-pg/PgMigrator").then((m) => m.fromRecord(migrations))

///|
extern "js" fn ffi_pg_migrator_from_file_system_run(
  directory : @ffi.Js,
) -> @ffi.Js =
  #| (directory) => import("@effect/sql-pg/PgMigrator").then((m) => m.fromFileSystem(directory))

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
extern "js" fn ffi_pg_pool_make_run(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/sql-pg/PgPool").then((m) => m.make(options))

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
extern "js" fn ffi_pg_protocol_make_parser_run(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/sql-pg/PgProtocol").then((m) => m.makeParser(options))

///|
extern "js" fn ffi_pg_protocol_encode_parse_run(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/sql-pg/PgProtocol").then((m) => m.encodeParse(options))

///|
extern "js" fn ffi_pg_protocol_encode_bind_run(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/sql-pg/PgProtocol").then((m) => m.encodeBind(options))

///|
extern "js" fn ffi_pg_protocol_make_bind_encoder_run(
  write_parameter : @ffi.Js,
  text_format : @ffi.Js,
) -> @ffi.Js =
  #| (writeParameter, textFormat) => import("@effect/sql-pg/PgProtocol").then((m) => m.makeBindEncoder(writeParameter, textFormat))

///|
extern "js" fn ffi_pg_protocol_encode_execute_run(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/sql-pg/PgProtocol").then((m) => m.encodeExecute(options))

///|
extern "js" fn ffi_pg_protocol_encode_describe_run(
  options : @ffi.Js,
) -> @ffi.Js =
  #| (options) => import("@effect/sql-pg/PgProtocol").then((m) => m.encodeDescribe(options))

///|
extern "js" fn ffi_pg_protocol_encode_close_run(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/sql-pg/PgProtocol").then((m) => m.encodeClose(options))

///|
extern "js" fn ffi_pg_protocol_encode_sync_run() -> @ffi.Js =
  #| () => import("@effect/sql-pg/PgProtocol").then((m) => m.encodeSync())

///|
extern "js" fn ffi_pg_protocol_encode_flush_run() -> @ffi.Js =
  #| () => import("@effect/sql-pg/PgProtocol").then((m) => m.encodeFlush())

///|
extern "js" fn ffi_pg_protocol_encode_terminate_run() -> @ffi.Js =
  #| () => import("@effect/sql-pg/PgProtocol").then((m) => m.encodeTerminate())

///|
extern "js" fn ffi_pg_protocol_encode_password_message_run(
  options : @ffi.Js,
) -> @ffi.Js =
  #| (options) => import("@effect/sql-pg/PgProtocol").then((m) => m.encodePasswordMessage(options))

///|
extern "js" fn ffi_pg_protocol_encode_sasl_initial_response_run(
  options : @ffi.Js,
) -> @ffi.Js =
  #| (options) => import("@effect/sql-pg/PgProtocol").then((m) => m.encodeSASLInitialResponse(options))

///|
extern "js" fn ffi_pg_protocol_encode_sasl_response_run(
  options : @ffi.Js,
) -> @ffi.Js =
  #| (options) => import("@effect/sql-pg/PgProtocol").then((m) => m.encodeSASLResponse(options))

///|
extern "js" fn ffi_pg_protocol_encode_run(message : @ffi.Js) -> @ffi.Js =
  #| (message) => import("@effect/sql-pg/PgProtocol").then((m) => m.encode(message))

///|
extern "js" fn ffi_pg_protocol_encode_ssl_request_run() -> @ffi.Js =
  #| () => import("@effect/sql-pg/PgProtocol").then((m) => m.encodeSslRequest())

///|
extern "js" fn ffi_pg_protocol_decode_ssl_response_run(
  byte : @ffi.Js,
) -> @ffi.Js =
  #| (byte) => import("@effect/sql-pg/PgProtocol").then((m) => m.decodeSslResponse(byte))

///|
extern "js" fn ffi_pg_protocol_encode_startup_message_run(
  parameters : @ffi.Js,
) -> @ffi.Js =
  #| (parameters) => import("@effect/sql-pg/PgProtocol").then((m) => m.encodeStartupMessage(parameters))

///|
extern "js" fn ffi_pg_protocol_encode_cancel_request_run(
  options : @ffi.Js,
) -> @ffi.Js =
  #| (options) => import("@effect/sql-pg/PgProtocol").then((m) => m.encodeCancelRequest(options))

///|
extern "js" fn ffi_pg_types_array_oid_for_run(
  element_oid : @ffi.Js,
  registry : @ffi.Js,
) -> @ffi.Js =
  #| (elementOid, registry) => import("@effect/sql-pg/PgTypes").then((m) => m.arrayOidFor(elementOid, registry))

///|
extern "js" fn ffi_pg_types_make_registry_run() -> @ffi.Js =
  #| () => import("@effect/sql-pg/PgTypes").then((m) => m.makeRegistry())

///|
extern "js" fn ffi_pg_types_register_run(
  oid : @ffi.Js,
  codec : @ffi.Js,
) -> @ffi.Js =
  #| (oid, codec) => import("@effect/sql-pg/PgTypes").then((m) => m.register(oid, codec))

///|
extern "js" fn ffi_pg_types_unregister_run(oid : @ffi.Js) -> @ffi.Js =
  #| (oid) => import("@effect/sql-pg/PgTypes").then((m) => m.unregister(oid))

///|
extern "js" fn ffi_pg_types_make_field_reader_run(
  columns : @ffi.Js,
  registry : @ffi.Js,
) -> @ffi.Js =
  #| (columns, registry) => import("@effect/sql-pg/PgTypes").then((m) => m.makeFieldReader(columns, registry))

///|
extern "js" fn ffi_pg_types_encode_run(
  value : @ffi.Js,
  oid : @ffi.Js,
  registry : @ffi.Js,
) -> @ffi.Js =
  #| (value, oid, registry) => import("@effect/sql-pg/PgTypes").then((m) => m.encode(value, oid, registry))

///|
extern "js" fn ffi_pg_types_decode_run(
  bytes : @ffi.Js,
  oid : @ffi.Js,
  format : @ffi.Js,
  registry : @ffi.Js,
) -> @ffi.Js =
  #| (bytes, oid, format, registry) => import("@effect/sql-pg/PgTypes").then((m) => m.decode(bytes, oid, format, registry))

///|
extern "js" fn ffi_pg_types_is_parameter_run(value : @ffi.Js) -> @ffi.Js =
  #| (value) => import("@effect/sql-pg/PgTypes").then((m) => m.isParameter(value))

///|
extern "js" fn ffi_pg_types_encode_parameter_run(
  parameter : @ffi.Js,
  registry : @ffi.Js,
) -> @ffi.Js =
  #| (parameter, registry) => import("@effect/sql-pg/PgTypes").then((m) => m.encodeParameter(parameter, registry))

///|
extern "js" fn ffi_pg_types_is_text_format_run(parameter : @ffi.Js) -> @ffi.Js =
  #| (parameter) => import("@effect/sql-pg/PgTypes").then((m) => m.isTextFormat(parameter))

///|
extern "js" fn ffi_pg_types_write_parameter_run(
  sink : @ffi.Js,
  parameter : @ffi.Js,
  registry : @ffi.Js,
) -> @ffi.Js =
  #| (sink, parameter, registry) => import("@effect/sql-pg/PgTypes").then((m) => m.writeParameter(sink, parameter, registry))

///|
extern "js" fn ffi_pg_types_bool_run(value : @ffi.Js) -> @ffi.Js =
  #| (value) => import("@effect/sql-pg/PgTypes").then((m) => m.bool(value))

///|
extern "js" fn ffi_pg_types_int2_run(value : @ffi.Js) -> @ffi.Js =
  #| (value) => import("@effect/sql-pg/PgTypes").then((m) => m.int2(value))

///|
extern "js" fn ffi_pg_types_int4_run(value : @ffi.Js) -> @ffi.Js =
  #| (value) => import("@effect/sql-pg/PgTypes").then((m) => m.int4(value))

///|
extern "js" fn ffi_pg_types_int8_run(value : @ffi.Js) -> @ffi.Js =
  #| (value) => import("@effect/sql-pg/PgTypes").then((m) => m.int8(value))

///|
extern "js" fn ffi_pg_types_oid_run(value : @ffi.Js) -> @ffi.Js =
  #| (value) => import("@effect/sql-pg/PgTypes").then((m) => m.oid(value))

///|
extern "js" fn ffi_pg_types_float4_run(value : @ffi.Js) -> @ffi.Js =
  #| (value) => import("@effect/sql-pg/PgTypes").then((m) => m.float4(value))

///|
extern "js" fn ffi_pg_types_float8_run(value : @ffi.Js) -> @ffi.Js =
  #| (value) => import("@effect/sql-pg/PgTypes").then((m) => m.float8(value))

///|
extern "js" fn ffi_pg_types_numeric_run(value : @ffi.Js) -> @ffi.Js =
  #| (value) => import("@effect/sql-pg/PgTypes").then((m) => m.numeric(value))

///|
extern "js" fn ffi_pg_types_text_run(value : @ffi.Js) -> @ffi.Js =
  #| (value) => import("@effect/sql-pg/PgTypes").then((m) => m.text(value))

///|
extern "js" fn ffi_pg_types_varchar_run(value : @ffi.Js) -> @ffi.Js =
  #| (value) => import("@effect/sql-pg/PgTypes").then((m) => m.varchar(value))

///|
extern "js" fn ffi_pg_types_bpchar_run(value : @ffi.Js) -> @ffi.Js =
  #| (value) => import("@effect/sql-pg/PgTypes").then((m) => m.bpchar(value))

///|
extern "js" fn ffi_pg_types_name_run(value : @ffi.Js) -> @ffi.Js =
  #| (value) => import("@effect/sql-pg/PgTypes").then((m) => m.name(value))

///|
extern "js" fn ffi_pg_types_bytea_run(value : @ffi.Js) -> @ffi.Js =
  #| (value) => import("@effect/sql-pg/PgTypes").then((m) => m.bytea(value))

///|
extern "js" fn ffi_pg_types_json_run(value : @ffi.Js) -> @ffi.Js =
  #| (value) => import("@effect/sql-pg/PgTypes").then((m) => m.json(value))

///|
extern "js" fn ffi_pg_types_jsonb_run(value : @ffi.Js) -> @ffi.Js =
  #| (value) => import("@effect/sql-pg/PgTypes").then((m) => m.jsonb(value))

///|
extern "js" fn ffi_pg_types_uuid_run(value : @ffi.Js) -> @ffi.Js =
  #| (value) => import("@effect/sql-pg/PgTypes").then((m) => m.uuid(value))

///|
extern "js" fn ffi_pg_types_inet_run(value : @ffi.Js) -> @ffi.Js =
  #| (value) => import("@effect/sql-pg/PgTypes").then((m) => m.inet(value))

///|
extern "js" fn ffi_pg_types_cidr_run(value : @ffi.Js) -> @ffi.Js =
  #| (value) => import("@effect/sql-pg/PgTypes").then((m) => m.cidr(value))

///|
extern "js" fn ffi_pg_types_date_run(value : @ffi.Js) -> @ffi.Js =
  #| (value) => import("@effect/sql-pg/PgTypes").then((m) => m.date(value))

///|
extern "js" fn ffi_pg_types_time_run(value : @ffi.Js) -> @ffi.Js =
  #| (value) => import("@effect/sql-pg/PgTypes").then((m) => m.time(value))

///|
extern "js" fn ffi_pg_types_timetz_run(value : @ffi.Js) -> @ffi.Js =
  #| (value) => import("@effect/sql-pg/PgTypes").then((m) => m.timetz(value))

///|
extern "js" fn ffi_pg_types_timestamp_run(value : @ffi.Js) -> @ffi.Js =
  #| (value) => import("@effect/sql-pg/PgTypes").then((m) => m.timestamp(value))

///|
extern "js" fn ffi_pg_types_timestamptz_run(value : @ffi.Js) -> @ffi.Js =
  #| (value) => import("@effect/sql-pg/PgTypes").then((m) => m.timestamptz(value))

///|
extern "js" fn ffi_pg_types_interval_run(value : @ffi.Js) -> @ffi.Js =
  #| (value) => import("@effect/sql-pg/PgTypes").then((m) => m.interval(value))

///|
extern "js" fn ffi_pg_types_array_run(
  values : @ffi.Js,
  element_oid : @ffi.Js,
  registry : @ffi.Js,
) -> @ffi.Js =
  #| (values, elementOid, registry) => import("@effect/sql-pg/PgTypes").then((m) => m.array(values, elementOid, registry))
