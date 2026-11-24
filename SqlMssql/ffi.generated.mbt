// Generated FFI declarations by scripts/gen-effect.mjs for SqlMssql. Do not edit.

///|
extern "js" fn ffi_opts_mssql_client_options(
  output : @ffi.Js,
  length : @ffi.Js,
  precision : @ffi.Js,
  scale : @ffi.Js,
) -> @ffi.Js =
  #| (output, length, precision, scale) => {
  #|   const _o = {};
  #|   if (output !== undefined) _o["output"] = output;
  #|   if (length !== undefined) _o["length"] = length;
  #|   if (precision !== undefined) _o["precision"] = precision;
  #|   if (scale !== undefined) _o["scale"] = scale;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_svc_mssql_client_param(
  self_ : MssqlClient,
  type_ : DataType,
  value : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, arg_type, value, options) => self_.param(arg_type, value, options)

///|
extern "js" fn ffi_svc_mssql_client_call(
  self_ : MssqlClient,
  procedure : ProcedureWithValues,
) -> @ffi.Js =
  #| (self_, procedure) => self_.call(procedure)

///|
extern "js" fn ffi_svc_mssql_client_unsafe_(
  self_ : MssqlClient,
  sql : String,
  params : @ffi.Js,
) -> @ffi.Js =
  #| (self_, sql, params) => self_.unsafe(sql, params)

///|
extern "js" fn ffi_svc_mssql_client_literal(
  self_ : MssqlClient,
  sql : String,
) -> @ffi.Js =
  #| (self_, sql) => self_.literal(sql)

///|
extern "js" fn ffi_svc_mssql_client_in_(
  self_ : MssqlClient,
  value : @ffi.Js,
) -> @ffi.Js =
  #| (self_, value) => self_.in(value)

///|
extern "js" fn ffi_svc_mssql_client_insert(
  self_ : MssqlClient,
  value : @ffi.Js,
) -> @ffi.Js =
  #| (self_, value) => self_.insert(value)

///|
extern "js" fn ffi_svc_mssql_client_update(
  self_ : MssqlClient,
  value : @ffi.Js,
  omit : @ffi.Js,
) -> @ffi.Js =
  #| (self_, value, omit) => self_.update(value, omit)

///|
extern "js" fn ffi_svc_mssql_client_update_values(
  self_ : MssqlClient,
  value : @ffi.Js,
  alias_ : String,
) -> @ffi.Js =
  #| (self_, value, arg_alias) => self_.updateValues(value, arg_alias)

///|
extern "js" fn ffi_svc_mssql_client_and_(
  self_ : MssqlClient,
  clauses : @ffi.Js,
) -> @ffi.Js =
  #| (self_, clauses) => self_.and(clauses)

///|
extern "js" fn ffi_svc_mssql_client_or_(
  self_ : MssqlClient,
  clauses : @ffi.Js,
) -> @ffi.Js =
  #| (self_, clauses) => self_.or(clauses)

///|
extern "js" fn ffi_svc_mssql_client_csv(
  self_ : MssqlClient,
  values : @ffi.Js,
) -> @ffi.Js =
  #| (self_, values) => self_.csv(values)

///|
extern "js" fn ffi_svc_mssql_client_join(
  self_ : MssqlClient,
  literal : String,
  add_parens : @ffi.Js,
  fallback : @ffi.Js,
) -> @ffi.Js =
  #| (self_, literal, addParens, fallback) => self_.join(literal, addParens, fallback)

///|
extern "js" fn ffi_opts_mssql_client_options_2(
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
extern "js" fn ffi_svc_mssql_client_on_dialect(
  self_ : MssqlClient,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.onDialect(options)

///|
extern "js" fn ffi_opts_mssql_client_options_3(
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
extern "js" fn ffi_svc_mssql_client_on_dialect_or_else(
  self_ : MssqlClient,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.onDialectOrElse(options)

///|
extern "js" fn ffi_svc_mssql_client_without_transforms(
  self_ : MssqlClient,
) -> @ffi.Js =
  #| (self_) => self_.withoutTransforms()

///|
extern "js" fn ffi_svc_mssql_client_with_transaction(
  self_ : MssqlClient,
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
extern "js" fn ffi_svc_mssql_client_after_commit(
  self_ : MssqlClient,
  effect : @ffi.Js,
) -> @ffi.Js =
  #| (self_, effect) => self_.afterCommit(effect)

///|
extern "js" fn ffi_svc_mssql_client_reactive(
  self_ : MssqlClient,
  keys : @ffi.Js,
  effect : @ffi.Js,
) -> @ffi.Js =
  #| (self_, keys, effect) => self_.reactive(keys, effect)

///|
extern "js" fn ffi_svc_mssql_client_reactive_mailbox(
  self_ : MssqlClient,
  keys : @ffi.Js,
  effect : @ffi.Js,
) -> @ffi.Js =
  #| (self_, keys, effect) => self_.reactiveMailbox(keys, effect)

///|
#module("@effect/sql-mssql/MssqlClient")
extern "js" fn ffi_mssql_client_make(options : MssqlClientConfig) -> @ffi.Js = "make"

///|
#module("@effect/sql-mssql/MssqlClient")
extern "js" fn ffi_mssql_client_layer_config(config : @ffi.Js) -> @ffi.Js = "layerConfig"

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
#module("@effect/sql-mssql/MssqlClient")
extern "js" fn ffi_mssql_client_layer(config : MssqlClientConfig) -> @ffi.Js = "layer"

///|
#module("@effect/sql-mssql/MssqlClient")
extern "js" fn ffi_mssql_client_make_compiler(transform : @ffi.Js) -> Compiler = "makeCompiler"

///|
#module("@effect/sql-mssql/MssqlMigrator")
extern "js" fn ffi_mssql_migrator_run(options : MigratorOptions) -> @ffi.Js = "run"

///|
#module("@effect/sql-mssql/MssqlMigrator")
extern "js" fn ffi_mssql_migrator_layer(options : MigratorOptions) -> @ffi.Js = "layer"

///|
#module("@effect/sql-mssql/MssqlMigrator")
extern "js" fn ffi_mssql_migrator_from_babel_glob(
  migrations : @ffi.Js,
) -> @ffi.Js = "fromBabelGlob"

///|
#module("@effect/sql-mssql/MssqlMigrator")
extern "js" fn ffi_mssql_migrator_from_record(migrations : @ffi.Js) -> @ffi.Js = "fromRecord"

///|
#module("@effect/sql-mssql/MssqlMigrator")
extern "js" fn ffi_mssql_migrator_from_file_system(
  directory : String,
) -> @ffi.Js = "fromFileSystem"

///|
#module("@effect/sql-mssql/Parameter")
extern "js" fn ffi_parameter_make(
  name : String,
  type_ : DataType,
  options : @ffi.Js,
) -> Parameter = "make"

///|
#module("@effect/sql-mssql/Procedure")
extern "js" fn ffi_procedure_make(name : String) -> Procedure = "make"

///|
#module("@effect/sql-mssql/Procedure")
extern "js" fn ffi_procedure_param() -> ProcedureParamOut = "param"

///|
#module("@effect/sql-mssql/Procedure")
extern "js" fn ffi_procedure_output_param() -> ProcedureOutputParamOut = "outputParam"

///|
#module("@effect/sql-mssql/Procedure")
extern "js" fn ffi_procedure_with_rows() -> ProcedureWithRowsOut = "withRows"

///|
#module("@effect/sql-mssql/Procedure")
extern "js" fn ffi_procedure_compile(self_ : Procedure) -> ProcedureCompileOut = "compile"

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
extern "js" fn ffi_get_parameter_tag(self_ : Parameter) -> String =
  #| (self_) => self_._tag

///|
extern "js" fn ffi_get_parameter_name(self_ : Parameter) -> String =
  #| (self_) => self_.name

///|
extern "js" fn ffi_get_parameter_type_(self_ : Parameter) -> DataType =
  #| (self_) => self_.type

///|
extern "js" fn ffi_get_procedure_tag(self_ : Procedure) -> String =
  #| (self_) => self_._tag

///|
extern "js" fn ffi_get_procedure_name(self_ : Procedure) -> String =
  #| (self_) => self_.name
