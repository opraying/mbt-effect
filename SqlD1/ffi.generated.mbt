// Generated FFI declarations by scripts/gen-effect.mjs for SqlD1. Do not edit.

///|
extern "js" fn ffi_svc_d1_client_batch(
  self_ : D1Client,
  statements : Statements,
) -> @ffi.Js =
  #| (self_, statements) => self_.batch(statements)

///|
extern "js" fn ffi_svc_d1_client_unsafe_(
  self_ : D1Client,
  sql : String,
  params : @ffi.Js,
) -> @ffi.Js =
  #| (self_, sql, params) => self_.unsafe(sql, params)

///|
extern "js" fn ffi_svc_d1_client_literal(
  self_ : D1Client,
  sql : String,
) -> @ffi.Js =
  #| (self_, sql) => self_.literal(sql)

///|
extern "js" fn ffi_svc_d1_client_in_(
  self_ : D1Client,
  value : @ffi.Js,
) -> @ffi.Js =
  #| (self_, value) => self_.in(value)

///|
extern "js" fn ffi_svc_d1_client_insert(
  self_ : D1Client,
  value : D1ClientValue,
) -> @ffi.Js =
  #| (self_, value) => self_.insert(value)

///|
extern "js" fn ffi_svc_d1_client_update(
  self_ : D1Client,
  value : @ffi.Js,
  omit : @ffi.Js,
) -> @ffi.Js =
  #| (self_, value, omit) => self_.update(value, omit)

///|
extern "js" fn ffi_svc_d1_client_and_(
  self_ : D1Client,
  clauses : @ffi.Js,
) -> @ffi.Js =
  #| (self_, clauses) => self_.and(clauses)

///|
extern "js" fn ffi_svc_d1_client_or_(
  self_ : D1Client,
  clauses : @ffi.Js,
) -> @ffi.Js =
  #| (self_, clauses) => self_.or(clauses)

///|
extern "js" fn ffi_svc_d1_client_csv(
  self_ : D1Client,
  values : @ffi.Js,
) -> @ffi.Js =
  #| (self_, values) => self_.csv(values)

///|
extern "js" fn ffi_svc_d1_client_join(
  self_ : D1Client,
  literal : String,
  add_parens : @ffi.Js,
  fallback : @ffi.Js,
) -> @ffi.Js =
  #| (self_, literal, addParens, fallback) => self_.join(literal, addParens, fallback)

///|
extern "js" fn ffi_svc_d1_client_on_dialect(
  self_ : D1Client,
  options : D1ClientOptions,
) -> @ffi.Js =
  #| (self_, options) => self_.onDialect(options)

///|
extern "js" fn ffi_svc_d1_client_on_dialect_or_else(
  self_ : D1Client,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.onDialectOrElse(options)

///|
extern "js" fn ffi_svc_d1_client_without_transforms(
  self_ : D1Client,
) -> @ffi.Js =
  #| (self_) => self_.withoutTransforms()

///|
extern "js" fn ffi_svc_d1_client_with_transaction(
  recv_ : D1Client,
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
extern "js" fn ffi_svc_d1_client_after_commit(
  self_ : D1Client,
  effect : @ffi.Js,
) -> @ffi.Js =
  #| (self_, effect) => self_.afterCommit(effect)

///|
extern "js" fn ffi_svc_d1_client_reactive(
  self_ : D1Client,
  keys : D1ClientKeys,
  effect : @ffi.Js,
) -> @ffi.Js =
  #| (self_, keys, effect) => self_.reactive(keys, effect)

///|
extern "js" fn ffi_svc_d1_client_reactive_mailbox(
  self_ : D1Client,
  keys : D1ClientKeys,
  effect : @ffi.Js,
) -> @ffi.Js =
  #| (self_, keys, effect) => self_.reactiveMailbox(keys, effect)

///|
extern "js" fn ffi_make_run(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/sql-d1/D1Client").then((m) => m.make(options))

///|
extern "js" fn ffi_layer_config_load(config : @ffi.Js) -> @ffi.Js =
  #| (config) => import("@effect/sql-d1/D1Client").then((m) => m.layerConfig(config))

///|
extern "js" fn ffi_layer_load(config : @ffi.Js) -> @ffi.Js =
  #| (config) => import("@effect/sql-d1/D1Client").then((m) => m.layer(config))
