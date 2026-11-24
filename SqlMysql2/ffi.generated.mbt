// Generated FFI declarations by scripts/gen-effect.mjs for SqlMysql2. Do not edit.

///|
extern "js" fn ffi_svc_mysql_client_unsafe_(
  self_ : MysqlClient,
  sql : String,
  params : @ffi.Js,
) -> @ffi.Js =
  #| (self_, sql, params) => self_.unsafe(sql, params)

///|
extern "js" fn ffi_svc_mysql_client_literal(
  self_ : MysqlClient,
  sql : String,
) -> @ffi.Js =
  #| (self_, sql) => self_.literal(sql)

///|
extern "js" fn ffi_svc_mysql_client_in_(
  self_ : MysqlClient,
  value : @ffi.Js,
) -> @ffi.Js =
  #| (self_, value) => self_.in(value)

///|
extern "js" fn ffi_svc_mysql_client_insert(
  self_ : MysqlClient,
  value : @ffi.Js,
) -> @ffi.Js =
  #| (self_, value) => self_.insert(value)

///|
extern "js" fn ffi_svc_mysql_client_update(
  self_ : MysqlClient,
  value : @ffi.Js,
  omit : @ffi.Js,
) -> @ffi.Js =
  #| (self_, value, omit) => self_.update(value, omit)

///|
extern "js" fn ffi_svc_mysql_client_update_values(
  self_ : MysqlClient,
  value : @ffi.Js,
  alias_ : String,
) -> @ffi.Js =
  #| (self_, value, arg_alias) => self_.updateValues(value, arg_alias)

///|
extern "js" fn ffi_svc_mysql_client_and_(
  self_ : MysqlClient,
  clauses : @ffi.Js,
) -> @ffi.Js =
  #| (self_, clauses) => self_.and(clauses)

///|
extern "js" fn ffi_svc_mysql_client_or_(
  self_ : MysqlClient,
  clauses : @ffi.Js,
) -> @ffi.Js =
  #| (self_, clauses) => self_.or(clauses)

///|
extern "js" fn ffi_svc_mysql_client_csv(
  self_ : MysqlClient,
  values : @ffi.Js,
) -> @ffi.Js =
  #| (self_, values) => self_.csv(values)

///|
extern "js" fn ffi_svc_mysql_client_join(
  self_ : MysqlClient,
  literal : String,
  add_parens : @ffi.Js,
  fallback : @ffi.Js,
) -> @ffi.Js =
  #| (self_, literal, addParens, fallback) => self_.join(literal, addParens, fallback)

///|
extern "js" fn ffi_opts_mysql_client_options(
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
extern "js" fn ffi_svc_mysql_client_on_dialect(
  self_ : MysqlClient,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.onDialect(options)

///|
extern "js" fn ffi_opts_mysql_client_options_2(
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
extern "js" fn ffi_svc_mysql_client_on_dialect_or_else(
  self_ : MysqlClient,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.onDialectOrElse(options)

///|
extern "js" fn ffi_svc_mysql_client_without_transforms(
  self_ : MysqlClient,
) -> @ffi.Js =
  #| (self_) => self_.withoutTransforms()

///|
extern "js" fn ffi_svc_mysql_client_with_transaction(
  self_ : MysqlClient,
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
extern "js" fn ffi_svc_mysql_client_after_commit(
  self_ : MysqlClient,
  effect : @ffi.Js,
) -> @ffi.Js =
  #| (self_, effect) => self_.afterCommit(effect)

///|
extern "js" fn ffi_svc_mysql_client_reactive(
  self_ : MysqlClient,
  keys : @ffi.Js,
  effect : @ffi.Js,
) -> @ffi.Js =
  #| (self_, keys, effect) => self_.reactive(keys, effect)

///|
extern "js" fn ffi_svc_mysql_client_reactive_mailbox(
  self_ : MysqlClient,
  keys : @ffi.Js,
  effect : @ffi.Js,
) -> @ffi.Js =
  #| (self_, keys, effect) => self_.reactiveMailbox(keys, effect)

///|
#module("@effect/sql-mysql2/MysqlClient")
extern "js" fn ffi_mysql_client_make(options : MysqlClientConfig) -> @ffi.Js = "make"

///|
#module("@effect/sql-mysql2/MysqlClient")
extern "js" fn ffi_mysql_client_layer_config(config : @ffi.Js) -> @ffi.Js = "layerConfig"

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
#module("@effect/sql-mysql2/MysqlClient")
extern "js" fn ffi_mysql_client_layer(config : MysqlClientConfig) -> @ffi.Js = "layer"

///|
#module("@effect/sql-mysql2/MysqlClient")
extern "js" fn ffi_mysql_client_make_compiler(transform : @ffi.Js) -> Compiler = "makeCompiler"

///|
#module("@effect/sql-mysql2/MysqlMigrator")
extern "js" fn ffi_mysql_migrator_run(p_0 : MigratorOptions) -> @ffi.Js = "run"

///|
#module("@effect/sql-mysql2/MysqlMigrator")
extern "js" fn ffi_mysql_migrator_layer(options : MigratorOptions) -> @ffi.Js = "layer"

///|
#module("@effect/sql-mysql2/MysqlMigrator")
extern "js" fn ffi_mysql_migrator_from_babel_glob(
  migrations : @ffi.Js,
) -> @ffi.Js = "fromBabelGlob"

///|
#module("@effect/sql-mysql2/MysqlMigrator")
extern "js" fn ffi_mysql_migrator_from_record(migrations : @ffi.Js) -> @ffi.Js = "fromRecord"

///|
#module("@effect/sql-mysql2/MysqlMigrator")
extern "js" fn ffi_mysql_migrator_from_file_system(
  directory : String,
) -> @ffi.Js = "fromFileSystem"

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
