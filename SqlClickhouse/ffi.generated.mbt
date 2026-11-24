// Generated FFI declarations by scripts/gen-effect.mjs for SqlClickhouse. Do not edit.

///|
extern "js" fn ffi_svc_clickhouse_client_param(
  self_ : ClickhouseClient,
  data_type : String,
  value : @ffi.Js,
) -> @ffi.Js =
  #| (self_, dataType, value) => self_.param(dataType, value)

///|
extern "js" fn ffi_svc_clickhouse_client_as_command(
  self_ : ClickhouseClient,
  effect : @ffi.Js,
) -> @ffi.Js =
  #| (self_, effect) => self_.asCommand(effect)

///|
extern "js" fn ffi_svc_clickhouse_client_insert_query(
  self_ : ClickhouseClient,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.insertQuery(options)

///|
extern "js" fn ffi_svc_clickhouse_client_with_query_id(
  self_ : ClickhouseClient,
  effect : @ffi.Js,
  query_id : String,
) -> @ffi.Js =
  #| (self_, effect, queryId) => self_.withQueryId(effect, queryId)

///|
extern "js" fn ffi_svc_clickhouse_client_with_clickhouse_settings(
  self_ : ClickhouseClient,
  effect : @ffi.Js,
  settings : @ffi.Js,
) -> @ffi.Js =
  #| (self_, effect, settings) => self_.withClickhouseSettings(effect, settings)

///|
extern "js" fn ffi_svc_clickhouse_client_unsafe_(
  self_ : ClickhouseClient,
  sql : String,
  params : @ffi.Js,
) -> @ffi.Js =
  #| (self_, sql, params) => self_.unsafe(sql, params)

///|
extern "js" fn ffi_svc_clickhouse_client_literal(
  self_ : ClickhouseClient,
  sql : String,
) -> @ffi.Js =
  #| (self_, sql) => self_.literal(sql)

///|
extern "js" fn ffi_svc_clickhouse_client_in_(
  self_ : ClickhouseClient,
  value : @ffi.Js,
) -> @ffi.Js =
  #| (self_, value) => self_.in(value)

///|
extern "js" fn ffi_svc_clickhouse_client_insert(
  self_ : ClickhouseClient,
  value : @ffi.Js,
) -> @ffi.Js =
  #| (self_, value) => self_.insert(value)

///|
extern "js" fn ffi_svc_clickhouse_client_update(
  self_ : ClickhouseClient,
  value : @ffi.Js,
  omit : @ffi.Js,
) -> @ffi.Js =
  #| (self_, value, omit) => self_.update(value, omit)

///|
extern "js" fn ffi_svc_clickhouse_client_update_values(
  self_ : ClickhouseClient,
  value : @ffi.Js,
  alias_ : String,
) -> @ffi.Js =
  #| (self_, value, arg_alias) => self_.updateValues(value, arg_alias)

///|
extern "js" fn ffi_svc_clickhouse_client_and_(
  self_ : ClickhouseClient,
  clauses : @ffi.Js,
) -> @ffi.Js =
  #| (self_, clauses) => self_.and(clauses)

///|
extern "js" fn ffi_svc_clickhouse_client_or_(
  self_ : ClickhouseClient,
  clauses : @ffi.Js,
) -> @ffi.Js =
  #| (self_, clauses) => self_.or(clauses)

///|
extern "js" fn ffi_svc_clickhouse_client_csv(
  self_ : ClickhouseClient,
  values : @ffi.Js,
) -> @ffi.Js =
  #| (self_, values) => self_.csv(values)

///|
extern "js" fn ffi_svc_clickhouse_client_join(
  self_ : ClickhouseClient,
  literal : String,
  add_parens : @ffi.Js,
  fallback : @ffi.Js,
) -> @ffi.Js =
  #| (self_, literal, addParens, fallback) => self_.join(literal, addParens, fallback)

///|
extern "js" fn ffi_opts_clickhouse_client_options(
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
extern "js" fn ffi_svc_clickhouse_client_on_dialect(
  self_ : ClickhouseClient,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.onDialect(options)

///|
extern "js" fn ffi_opts_clickhouse_client_options_2(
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
extern "js" fn ffi_svc_clickhouse_client_on_dialect_or_else(
  self_ : ClickhouseClient,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.onDialectOrElse(options)

///|
extern "js" fn ffi_svc_clickhouse_client_without_transforms(
  self_ : ClickhouseClient,
) -> @ffi.Js =
  #| (self_) => self_.withoutTransforms()

///|
extern "js" fn ffi_svc_clickhouse_client_with_transaction(
  self_ : ClickhouseClient,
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
extern "js" fn ffi_svc_clickhouse_client_after_commit(
  self_ : ClickhouseClient,
  effect : @ffi.Js,
) -> @ffi.Js =
  #| (self_, effect) => self_.afterCommit(effect)

///|
extern "js" fn ffi_svc_clickhouse_client_reactive(
  self_ : ClickhouseClient,
  keys : @ffi.Js,
  effect : @ffi.Js,
) -> @ffi.Js =
  #| (self_, keys, effect) => self_.reactive(keys, effect)

///|
extern "js" fn ffi_svc_clickhouse_client_reactive_mailbox(
  self_ : ClickhouseClient,
  keys : @ffi.Js,
  effect : @ffi.Js,
) -> @ffi.Js =
  #| (self_, keys, effect) => self_.reactiveMailbox(keys, effect)

///|
extern "js" fn ffi_clickhouse_client_make_run(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/sql-clickhouse/ClickhouseClient").then((m) => m.make(options))

///|
extern "js" fn ffi_clickhouse_client_layer_config_load(
  config : @ffi.Js,
) -> @ffi.Js =
  #| (config) => import("@effect/sql-clickhouse/ClickhouseClient").then((m) => m.layerConfig(config))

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
extern "js" fn ffi_clickhouse_client_layer_load(config : @ffi.Js) -> @ffi.Js =
  #| (config) => import("@effect/sql-clickhouse/ClickhouseClient").then((m) => m.layer(config))

///|
extern "js" fn ffi_clickhouse_client_make_compiler_run(
  transform : @ffi.Js,
) -> @ffi.Js =
  #| (transform) => import("@effect/sql-clickhouse/ClickhouseClient").then((m) => m.makeCompiler(transform))

///|
extern "js" fn ffi_clickhouse_migrator_run_run(p_0 : @ffi.Js) -> @ffi.Js =
  #| (__0) => import("@effect/sql-clickhouse/ClickhouseMigrator").then((m) => m.run(__0))

///|
extern "js" fn ffi_clickhouse_migrator_layer_load(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/sql-clickhouse/ClickhouseMigrator").then((m) => m.layer(options))

///|
extern "js" fn ffi_clickhouse_migrator_from_babel_glob_run(
  migrations : @ffi.Js,
) -> @ffi.Js =
  #| (migrations) => import("@effect/sql-clickhouse/ClickhouseMigrator").then((m) => m.fromBabelGlob(migrations))

///|
extern "js" fn ffi_clickhouse_migrator_from_record_run(
  migrations : @ffi.Js,
) -> @ffi.Js =
  #| (migrations) => import("@effect/sql-clickhouse/ClickhouseMigrator").then((m) => m.fromRecord(migrations))

///|
extern "js" fn ffi_clickhouse_migrator_from_file_system_run(
  directory : @ffi.Js,
) -> @ffi.Js =
  #| (directory) => import("@effect/sql-clickhouse/ClickhouseMigrator").then((m) => m.fromFileSystem(directory))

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
extern "js" fn ffi_get_insert_result_executed(self_ : InsertResult) -> @ffi.Js =
  #| (self_) => self_.executed

///|
extern "js" fn ffi_get_insert_result_query_id(self_ : InsertResult) -> String =
  #| (self_) => self_.query_id

///|
extern "js" fn ffi_get_insert_result_http_status_code(
  self_ : InsertResult,
) -> @ffi.Js =
  #| (self_) => self_.http_status_code
