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
  value : FixedArray[@ffi.Js],
) -> @ffi.Js =
  #| (self_, value) => self_.in(value)

///|
extern "js" fn ffi_svc_mysql_client_insert(
  self_ : MysqlClient,
  value : MysqlClientInsertValue,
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
  value : MysqlClientUpdateValuesValue,
  alias_ : String,
) -> @ffi.Js =
  #| (self_, value, arg_alias) => self_.updateValues(value, arg_alias)

///|
extern "js" fn ffi_svc_mysql_client_and_(
  self_ : MysqlClient,
  clauses : FixedArray[@ffi.Js],
) -> @ffi.Js =
  #| (self_, clauses) => self_.and(clauses)

///|
extern "js" fn ffi_svc_mysql_client_or_(
  self_ : MysqlClient,
  clauses : FixedArray[@ffi.Js],
) -> @ffi.Js =
  #| (self_, clauses) => self_.or(clauses)

///|
extern "js" fn ffi_svc_mysql_client_csv(
  self_ : MysqlClient,
  values : FixedArray[@ffi.Js],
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
extern "js" fn ffi_svc_mysql_client_on_dialect(
  self_ : MysqlClient,
  options : MysqlClientOnDialectOptions,
) -> @ffi.Js =
  #| (self_, options) => self_.onDialect(options)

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
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_, arg_self) => self_.withTransaction(arg_self)

///|
extern "js" fn ffi_svc_mysql_client_after_commit(
  self_ : MysqlClient,
  effect : @ffi.Js,
) -> @ffi.Js =
  #| (self_, effect) => self_.afterCommit(effect)

///|
extern "js" fn ffi_svc_mysql_client_reactive(
  self_ : MysqlClient,
  keys : MysqlClientReactiveKeys,
  effect : @ffi.Js,
) -> @ffi.Js =
  #| (self_, keys, effect) => self_.reactive(keys, effect)

///|
extern "js" fn ffi_svc_mysql_client_reactive_mailbox(
  self_ : MysqlClient,
  keys : MysqlClientReactiveMailboxKeys,
  effect : @ffi.Js,
) -> @ffi.Js =
  #| (self_, keys, effect) => self_.reactiveMailbox(keys, effect)

///|
extern "js" fn ffi_mysql_client_make_run(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/sql-mysql2/MysqlClient").then((m) => m.make(options))

///|
extern "js" fn ffi_mysql_client_layer_config_load(config : @ffi.Js) -> @ffi.Js =
  #| (config) => import("@effect/sql-mysql2/MysqlClient").then((m) => m.layerConfig(config))

///|
extern "js" fn ffi_mysql_client_layer_load(config : @ffi.Js) -> @ffi.Js =
  #| (config) => import("@effect/sql-mysql2/MysqlClient").then((m) => m.layer(config))

///|
extern "js" fn ffi_mysql_client_make_compiler_run(
  transform : @ffi.Js,
) -> @ffi.Js =
  #| (transform) => import("@effect/sql-mysql2/MysqlClient").then((m) => m.makeCompiler(transform))

///|
extern "js" fn ffi_mysql_migrator_run_run(p_0 : @ffi.Js) -> @ffi.Js =
  #| (__0) => import("@effect/sql-mysql2/MysqlMigrator").then((m) => m.run(__0))

///|
extern "js" fn ffi_mysql_migrator_layer_load(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/sql-mysql2/MysqlMigrator").then((m) => m.layer(options))

///|
extern "js" fn ffi_mysql_migrator_make_run(p_0 : @ffi.Js) -> @ffi.Js =
  #| (__0) => import("@effect/sql-mysql2/MysqlMigrator").then((m) => m.make(__0))

///|
extern "js" fn ffi_mysql_migrator_from_glob_run(
  migrations : @ffi.Js,
) -> @ffi.Js =
  #| (migrations) => import("@effect/sql-mysql2/MysqlMigrator").then((m) => m.fromGlob(migrations))

///|
extern "js" fn ffi_mysql_migrator_from_babel_glob_run(
  migrations : @ffi.Js,
) -> @ffi.Js =
  #| (migrations) => import("@effect/sql-mysql2/MysqlMigrator").then((m) => m.fromBabelGlob(migrations))

///|
extern "js" fn ffi_mysql_migrator_from_record_run(
  migrations : @ffi.Js,
) -> @ffi.Js =
  #| (migrations) => import("@effect/sql-mysql2/MysqlMigrator").then((m) => m.fromRecord(migrations))

///|
extern "js" fn ffi_mysql_migrator_from_file_system_run(
  directory : @ffi.Js,
) -> @ffi.Js =
  #| (directory) => import("@effect/sql-mysql2/MysqlMigrator").then((m) => m.fromFileSystem(directory))
