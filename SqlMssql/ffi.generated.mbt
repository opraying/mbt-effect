// Generated FFI declarations by scripts/gen-effect.mjs for SqlMssql. Do not edit.

///|
extern "js" fn ffi_svc_mssql_client_param(
  self_ : @ffi.Js,
  type_ : @ffi.Js,
  value : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, arg_type, value, options) => self_.param(arg_type, value, options)

///|
extern "js" fn ffi_svc_mssql_client_call(
  self_ : @ffi.Js,
  procedure : @ffi.Js,
) -> @ffi.Js =
  #| (self_, procedure) => self_.call(procedure)

///|
extern "js" fn ffi_svc_mssql_client_unsafe_(
  self_ : @ffi.Js,
  sql : @ffi.Js,
  params : @ffi.Js,
) -> @ffi.Js =
  #| (self_, sql, params) => self_.unsafe(sql, params)

///|
extern "js" fn ffi_svc_mssql_client_literal(
  self_ : @ffi.Js,
  sql : @ffi.Js,
) -> @ffi.Js =
  #| (self_, sql) => self_.literal(sql)

///|
extern "js" fn ffi_svc_mssql_client_in_(
  self_ : @ffi.Js,
  value : @ffi.Js,
) -> @ffi.Js =
  #| (self_, value) => self_.in(value)

///|
extern "js" fn ffi_svc_mssql_client_insert(
  self_ : @ffi.Js,
  value : @ffi.Js,
) -> @ffi.Js =
  #| (self_, value) => self_.insert(value)

///|
extern "js" fn ffi_svc_mssql_client_update(
  self_ : @ffi.Js,
  value : @ffi.Js,
  omit : @ffi.Js,
) -> @ffi.Js =
  #| (self_, value, omit) => self_.update(value, omit)

///|
extern "js" fn ffi_svc_mssql_client_update_values(
  self_ : @ffi.Js,
  value : @ffi.Js,
  alias_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_, value, arg_alias) => self_.updateValues(value, arg_alias)

///|
extern "js" fn ffi_svc_mssql_client_and_(
  self_ : @ffi.Js,
  clauses : @ffi.Js,
) -> @ffi.Js =
  #| (self_, clauses) => self_.and(clauses)

///|
extern "js" fn ffi_svc_mssql_client_or_(
  self_ : @ffi.Js,
  clauses : @ffi.Js,
) -> @ffi.Js =
  #| (self_, clauses) => self_.or(clauses)

///|
extern "js" fn ffi_svc_mssql_client_csv(
  self_ : @ffi.Js,
  values : @ffi.Js,
) -> @ffi.Js =
  #| (self_, values) => self_.csv(values)

///|
extern "js" fn ffi_svc_mssql_client_join(
  self_ : @ffi.Js,
  literal : @ffi.Js,
  add_parens : @ffi.Js,
  fallback : @ffi.Js,
) -> @ffi.Js =
  #| (self_, literal, addParens, fallback) => self_.join(literal, addParens, fallback)

///|
extern "js" fn ffi_svc_mssql_client_on_dialect(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.onDialect(options)

///|
extern "js" fn ffi_svc_mssql_client_on_dialect_or_else(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.onDialectOrElse(options)

///|
extern "js" fn ffi_svc_mssql_client_without_transforms(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.withoutTransforms()

///|
extern "js" fn ffi_svc_mssql_client_with_transaction(
  self_ : @ffi.Js,
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_, arg_self) => self_.withTransaction(arg_self)

///|
extern "js" fn ffi_svc_mssql_client_after_commit(
  self_ : @ffi.Js,
  effect : @ffi.Js,
) -> @ffi.Js =
  #| (self_, effect) => self_.afterCommit(effect)

///|
extern "js" fn ffi_svc_mssql_client_reactive(
  self_ : @ffi.Js,
  keys : @ffi.Js,
  effect : @ffi.Js,
) -> @ffi.Js =
  #| (self_, keys, effect) => self_.reactive(keys, effect)

///|
extern "js" fn ffi_svc_mssql_client_reactive_mailbox(
  self_ : @ffi.Js,
  keys : @ffi.Js,
  effect : @ffi.Js,
) -> @ffi.Js =
  #| (self_, keys, effect) => self_.reactiveMailbox(keys, effect)

///|
extern "js" fn ffi_mssql_client_make_run(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/sql-mssql/MssqlClient").then((m) => m.make(options))

///|
extern "js" fn ffi_mssql_client_layer_config_load(config : @ffi.Js) -> @ffi.Js =
  #| (config) => import("@effect/sql-mssql/MssqlClient").then((m) => m.layerConfig(config))

///|
extern "js" fn ffi_mssql_client_layer_load(config : @ffi.Js) -> @ffi.Js =
  #| (config) => import("@effect/sql-mssql/MssqlClient").then((m) => m.layer(config))

///|
extern "js" fn ffi_mssql_client_make_compiler_run(
  transform : @ffi.Js,
) -> @ffi.Js =
  #| (transform) => import("@effect/sql-mssql/MssqlClient").then((m) => m.makeCompiler(transform))

///|
extern "js" fn ffi_mssql_migrator_run_run(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/sql-mssql/MssqlMigrator").then((m) => m.run(options))

///|
extern "js" fn ffi_mssql_migrator_layer_load(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/sql-mssql/MssqlMigrator").then((m) => m.layer(options))

///|
extern "js" fn ffi_mssql_migrator_make_run(p_0 : @ffi.Js) -> @ffi.Js =
  #| (__0) => import("@effect/sql-mssql/MssqlMigrator").then((m) => m.make(__0))

///|
extern "js" fn ffi_mssql_migrator_from_glob_run(
  migrations : @ffi.Js,
) -> @ffi.Js =
  #| (migrations) => import("@effect/sql-mssql/MssqlMigrator").then((m) => m.fromGlob(migrations))

///|
extern "js" fn ffi_mssql_migrator_from_babel_glob_run(
  migrations : @ffi.Js,
) -> @ffi.Js =
  #| (migrations) => import("@effect/sql-mssql/MssqlMigrator").then((m) => m.fromBabelGlob(migrations))

///|
extern "js" fn ffi_mssql_migrator_from_record_run(
  migrations : @ffi.Js,
) -> @ffi.Js =
  #| (migrations) => import("@effect/sql-mssql/MssqlMigrator").then((m) => m.fromRecord(migrations))

///|
extern "js" fn ffi_mssql_migrator_from_file_system_run(
  directory : @ffi.Js,
) -> @ffi.Js =
  #| (directory) => import("@effect/sql-mssql/MssqlMigrator").then((m) => m.fromFileSystem(directory))

///|
extern "js" fn ffi_parameter_make_run(
  name : @ffi.Js,
  type_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (name, arg_type, options) => import("@effect/sql-mssql/Parameter").then((m) => m.make(name, arg_type, options))

///|
extern "js" fn ffi_procedure_make_run(name : @ffi.Js) -> @ffi.Js =
  #| (name) => import("@effect/sql-mssql/Procedure").then((m) => m.make(name))

///|
extern "js" fn ffi_procedure_param_run() -> @ffi.Js =
  #| () => import("@effect/sql-mssql/Procedure").then((m) => m.param())

///|
extern "js" fn ffi_procedure_output_param_run() -> @ffi.Js =
  #| () => import("@effect/sql-mssql/Procedure").then((m) => m.outputParam())

///|
extern "js" fn ffi_procedure_with_rows_run() -> @ffi.Js =
  #| () => import("@effect/sql-mssql/Procedure").then((m) => m.withRows())

///|
extern "js" fn ffi_procedure_compile_run(self_ : @ffi.Js) -> @ffi.Js =
  #| (arg_self) => import("@effect/sql-mssql/Procedure").then((m) => m.compile(arg_self))
