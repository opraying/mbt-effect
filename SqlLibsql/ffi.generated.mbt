// Generated FFI declarations by scripts/gen-effect.mjs for SqlLibsql. Do not edit.

///|
extern "js" fn ffi_svc_libsql_client_without_transforms(
  self_ : LibsqlClient,
) -> @ffi.Js =
  #| (self_) => self_.withoutTransforms()

///|
extern "js" fn ffi_svc_libsql_client_unsafe_(
  self_ : LibsqlClient,
  sql : String,
  params : @ffi.Js,
) -> @ffi.Js =
  #| (self_, sql, params) => self_.unsafe(sql, params)

///|
extern "js" fn ffi_svc_libsql_client_literal(
  self_ : LibsqlClient,
  sql : String,
) -> @ffi.Js =
  #| (self_, sql) => self_.literal(sql)

///|
extern "js" fn ffi_svc_libsql_client_in_(
  self_ : LibsqlClient,
  value : @ffi.Js,
) -> @ffi.Js =
  #| (self_, value) => self_.in(value)

///|
extern "js" fn ffi_svc_libsql_client_insert(
  self_ : LibsqlClient,
  value : LibsqlClientValue,
) -> @ffi.Js =
  #| (self_, value) => self_.insert(value)

///|
extern "js" fn ffi_svc_libsql_client_update(
  self_ : LibsqlClient,
  value : @ffi.Js,
  omit : @ffi.Js,
) -> @ffi.Js =
  #| (self_, value, omit) => self_.update(value, omit)

///|
extern "js" fn ffi_svc_libsql_client_update_values(
  self_ : LibsqlClient,
  value : LibsqlClientValue,
  alias_ : String,
) -> @ffi.Js =
  #| (self_, value, arg_alias) => self_.updateValues(value, arg_alias)

///|
extern "js" fn ffi_svc_libsql_client_and_(
  self_ : LibsqlClient,
  clauses : @ffi.Js,
) -> @ffi.Js =
  #| (self_, clauses) => self_.and(clauses)

///|
extern "js" fn ffi_svc_libsql_client_or_(
  self_ : LibsqlClient,
  clauses : @ffi.Js,
) -> @ffi.Js =
  #| (self_, clauses) => self_.or(clauses)

///|
extern "js" fn ffi_svc_libsql_client_csv(
  self_ : LibsqlClient,
  values : @ffi.Js,
) -> @ffi.Js =
  #| (self_, values) => self_.csv(values)

///|
extern "js" fn ffi_svc_libsql_client_join(
  self_ : LibsqlClient,
  literal : String,
  add_parens : @ffi.Js,
  fallback : @ffi.Js,
) -> @ffi.Js =
  #| (self_, literal, addParens, fallback) => self_.join(literal, addParens, fallback)

///|
extern "js" fn ffi_svc_libsql_client_on_dialect(
  self_ : LibsqlClient,
  options : LibsqlClientOptions,
) -> @ffi.Js =
  #| (self_, options) => self_.onDialect(options)

///|
extern "js" fn ffi_svc_libsql_client_on_dialect_or_else(
  self_ : LibsqlClient,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.onDialectOrElse(options)

///|
extern "js" fn ffi_svc_libsql_client_with_transaction(
  recv_ : LibsqlClient,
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
extern "js" fn ffi_svc_libsql_client_after_commit(
  self_ : LibsqlClient,
  effect : @ffi.Js,
) -> @ffi.Js =
  #| (self_, effect) => self_.afterCommit(effect)

///|
extern "js" fn ffi_svc_libsql_client_reactive(
  self_ : LibsqlClient,
  keys : LibsqlClientKeys,
  effect : @ffi.Js,
) -> @ffi.Js =
  #| (self_, keys, effect) => self_.reactive(keys, effect)

///|
extern "js" fn ffi_svc_libsql_client_reactive_mailbox(
  self_ : LibsqlClient,
  keys : LibsqlClientKeys,
  effect : @ffi.Js,
) -> @ffi.Js =
  #| (self_, keys, effect) => self_.reactiveMailbox(keys, effect)

///|
extern "js" fn ffi_libsql_client_make_run(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/sql-libsql/LibsqlClient").then((m) => m.make(options))

///|
extern "js" fn ffi_libsql_client_layer_config_load(config : @ffi.Js) -> @ffi.Js =
  #| (config) => import("@effect/sql-libsql/LibsqlClient").then((m) => m.layerConfig(config))

///|
extern "js" fn ffi_libsql_client_layer_load(config : @ffi.Js) -> @ffi.Js =
  #| (config) => import("@effect/sql-libsql/LibsqlClient").then((m) => m.layer(config))

///|
extern "js" fn ffi_libsql_migrator_run_run(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/sql-libsql/LibsqlMigrator").then((m) => m.run(options))

///|
extern "js" fn ffi_libsql_migrator_layer_load(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/sql-libsql/LibsqlMigrator").then((m) => m.layer(options))

///|
extern "js" fn ffi_libsql_migrator_make_run(p_0 : @ffi.Js) -> @ffi.Js =
  #| (__0) => import("@effect/sql-libsql/LibsqlMigrator").then((m) => m.make(__0))

///|
extern "js" fn ffi_libsql_migrator_from_glob_run(
  migrations : @ffi.Js,
) -> @ffi.Js =
  #| (migrations) => import("@effect/sql-libsql/LibsqlMigrator").then((m) => m.fromGlob(migrations))

///|
extern "js" fn ffi_libsql_migrator_from_babel_glob_run(
  migrations : @ffi.Js,
) -> @ffi.Js =
  #| (migrations) => import("@effect/sql-libsql/LibsqlMigrator").then((m) => m.fromBabelGlob(migrations))

///|
extern "js" fn ffi_libsql_migrator_from_record_run(
  migrations : @ffi.Js,
) -> @ffi.Js =
  #| (migrations) => import("@effect/sql-libsql/LibsqlMigrator").then((m) => m.fromRecord(migrations))

///|
extern "js" fn ffi_libsql_migrator_from_file_system_run(
  directory : @ffi.Js,
) -> @ffi.Js =
  #| (directory) => import("@effect/sql-libsql/LibsqlMigrator").then((m) => m.fromFileSystem(directory))
