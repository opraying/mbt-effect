// Generated FFI declarations by scripts/gen-effect.mjs for Sql. Do not edit.

///|
#module("effect/sql/Migrator")
extern "js" fn ffi_migrator_from_glob(migrations : @ffi.Js) -> @ffi.Js = "fromGlob"

///|
#module("effect/sql/Migrator")
extern "js" fn ffi_migrator_from_babel_glob(migrations : @ffi.Js) -> @ffi.Js = "fromBabelGlob"

///|
#module("effect/sql/MigratorFileSystem")
extern "js" fn ffi_migrator_file_system_from_file_system(
  directory : @ffi.Js,
) -> @ffi.Js = "fromFileSystem"

///|
#module("effect/sql/SqlClient")
extern "js" fn ffi_client_make_sqlite_acquirers(options : @ffi.Js) -> @ffi.Js = "makeSqliteAcquirers"

///|
#module("effect/sql/SqlClient")
extern "js" fn ffi_client_active_transaction_connection(
  transaction : @ffi.Js,
) -> @ffi.Js = "activeTransactionConnection"

///|
#module("effect/sql/SqlClient")
extern "js" fn ffi_client_transaction_connection(
  client_id : @ffi.Js,
) -> @ffi.Js = "TransactionConnection"

///|
extern "js" fn ffi_svc_safe_integers_value_of(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.valueOf()

///|
extern "js" fn ffi_svc_connection_execute(
  self_ : @ffi.Js,
  sql : @ffi.Js,
  params : @ffi.Js,
  transform_rows : @ffi.Js,
) -> @ffi.Js =
  #| (self_, sql, params, transformRows) => self_.execute(sql, params, transformRows)

///|
extern "js" fn ffi_svc_connection_execute_raw(
  self_ : @ffi.Js,
  sql : @ffi.Js,
  params : @ffi.Js,
) -> @ffi.Js =
  #| (self_, sql, params) => self_.executeRaw(sql, params)

///|
extern "js" fn ffi_svc_connection_execute_stream(
  self_ : @ffi.Js,
  sql : @ffi.Js,
  params : @ffi.Js,
  transform_rows : @ffi.Js,
) -> @ffi.Js =
  #| (self_, sql, params, transformRows) => self_.executeStream(sql, params, transformRows)

///|
extern "js" fn ffi_svc_connection_execute_values(
  self_ : @ffi.Js,
  sql : @ffi.Js,
  params : @ffi.Js,
) -> @ffi.Js =
  #| (self_, sql, params) => self_.executeValues(sql, params)

///|
extern "js" fn ffi_svc_connection_execute_values_unprepared(
  self_ : @ffi.Js,
  sql : @ffi.Js,
  params : @ffi.Js,
) -> @ffi.Js =
  #| (self_, sql, params) => self_.executeValuesUnprepared(sql, params)

///|
extern "js" fn ffi_svc_connection_execute_unprepared(
  self_ : @ffi.Js,
  sql : @ffi.Js,
  params : @ffi.Js,
  transform_rows : @ffi.Js,
) -> @ffi.Js =
  #| (self_, sql, params, transformRows) => self_.executeUnprepared(sql, params, transformRows)

///|
#module("effect/sql/SqlError")
extern "js" fn ffi_error_is_sql_error(u : @ffi.Js) -> @ffi.Js = "isSqlError"

///|
#module("effect/sql/SqlError")
extern "js" fn ffi_error_is_sql_error_reason(u : @ffi.Js) -> @ffi.Js = "isSqlErrorReason"

///|
#module("effect/sql/SqlError")
extern "js" fn ffi_error_classify_sqlite_error(
  cause : @ffi.Js,
  p_1 : @ffi.Js,
) -> @ffi.Js = "classifySqliteError"

///|
#module("effect/sql/SqlModel")
extern "js" fn ffi_model_make_repository(
  model : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "makeRepository"

///|
#module("effect/sql/SqlModel")
extern "js" fn ffi_model_make_resolvers(
  model : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "makeResolvers"

///|
#module("effect/sql/SqlResolver")
extern "js" fn ffi_resolver_sql_request(payload : @ffi.Js) -> @ffi.Js = "SqlRequest"

///|
#module("effect/sql/SqlResolver")
extern "js" fn ffi_resolver_request(
  payload : @ffi.Js,
  resolver : @ffi.Js,
) -> @ffi.Js = "request"

///|
#module("effect/sql/SqlResolver")
extern "js" fn ffi_resolver_ordered(options : @ffi.Js) -> @ffi.Js = "ordered"

///|
#module("effect/sql/SqlResolver")
extern "js" fn ffi_resolver_grouped(options : @ffi.Js) -> @ffi.Js = "grouped"

///|
#module("effect/sql/SqlResolver")
extern "js" fn ffi_resolver_find_by_id(options : @ffi.Js) -> @ffi.Js = "findById"

///|
#module("effect/sql/SqlResolver")
extern "js" fn ffi_resolver_void_(options : @ffi.Js) -> @ffi.Js = "void"

///|
#module("effect/sql/SqlSchema")
extern "js" fn ffi_schema_find_non_empty(options : @ffi.Js) -> @ffi.Js = "findNonEmpty"

///|
#module("effect/sql/SqlSchema")
extern "js" fn ffi_schema_find_one(options : @ffi.Js) -> @ffi.Js = "findOne"

///|
#module("effect/sql/SqlStream")
extern "js" fn ffi_stream_async_pause_resume(
  register : @ffi.Js,
  buffer_size : @ffi.Js,
) -> @ffi.Js = "asyncPauseResume"

///|
#module("effect/sql/Statement")
extern "js" fn ffi_statement_fragment(segments : @ffi.Js) -> @ffi.Js = "fragment"

///|
extern "js" fn ffi_svc_span_propagation_enabled_value_of(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.valueOf()

///|
#module("effect/sql/Statement")
extern "js" fn ffi_statement_is_fragment(u : @ffi.Js) -> @ffi.Js = "isFragment"

///|
#module("effect/sql/Statement")
extern "js" fn ffi_statement_is_custom(kind : @ffi.Js) -> @ffi.Js = "isCustom"

///|
#module("effect/sql/Statement")
extern "js" fn ffi_statement_literal(
  value : @ffi.Js,
  params : @ffi.Js,
) -> @ffi.Js = "literal"

///|
#module("effect/sql/Statement")
extern "js" fn ffi_statement_identifier(value : @ffi.Js) -> @ffi.Js = "identifier"

///|
#module("effect/sql/Statement")
extern "js" fn ffi_statement_parameter(value : @ffi.Js) -> @ffi.Js = "parameter"

///|
#module("effect/sql/Statement")
extern "js" fn ffi_statement_array_helper(value : @ffi.Js) -> @ffi.Js = "arrayHelper"

///|
#module("effect/sql/Statement")
extern "js" fn ffi_statement_record_insert_helper(value : @ffi.Js) -> @ffi.Js = "recordInsertHelper"

///|
#module("effect/sql/Statement")
extern "js" fn ffi_statement_record_update_helper(
  value : @ffi.Js,
  alias_ : @ffi.Js,
) -> @ffi.Js = "recordUpdateHelper"

///|
#module("effect/sql/Statement")
extern "js" fn ffi_statement_record_update_helper_single(
  value : @ffi.Js,
  omit : @ffi.Js,
) -> @ffi.Js = "recordUpdateHelperSingle"

///|
#module("effect/sql/Statement")
extern "js" fn ffi_statement_custom(kind : @ffi.Js) -> @ffi.Js = "custom"

///|
#module("effect/sql/Statement")
extern "js" fn ffi_statement_make(
  acquirer : @ffi.Js,
  compiler : @ffi.Js,
  span_attributes : @ffi.Js,
  transform_rows : @ffi.Js,
  borrower : @ffi.Js,
) -> @ffi.Js = "make"

///|
#module("effect/sql/Statement")
extern "js" fn ffi_statement(
  acquirer : @ffi.Js,
  compiler : @ffi.Js,
  strings : @ffi.Js,
  args : @ffi.Js,
  span_attributes : @ffi.Js,
  transform_rows : @ffi.Js,
  borrower : @ffi.Js,
) -> @ffi.Js = "statement"

///|
#module("effect/sql/Statement")
extern "js" fn ffi_statement_join(
  lit : @ffi.Js,
  add_parens : @ffi.Js,
  fallback : @ffi.Js,
) -> @ffi.Js = "join"

///|
#module("effect/sql/Statement")
extern "js" fn ffi_statement_and_(clauses : @ffi.Js) -> @ffi.Js = "and"

///|
#module("effect/sql/Statement")
extern "js" fn ffi_statement_or_(clauses : @ffi.Js) -> @ffi.Js = "or"

///|
#module("effect/sql/Statement")
extern "js" fn ffi_statement_csv(values : @ffi.Js) -> @ffi.Js = "csv"

///|
#module("effect/sql/Statement")
extern "js" fn ffi_statement_make_compiler(options : @ffi.Js) -> @ffi.Js = "makeCompiler"

///|
#module("effect/sql/Statement")
extern "js" fn ffi_statement_default_escape(c : @ffi.Js) -> @ffi.Js = "defaultEscape"

///|
#module("effect/sql/Statement")
extern "js" fn ffi_statement_primitive_kind(value : @ffi.Js) -> @ffi.Js = "primitiveKind"

///|
#module("effect/sql/Statement")
extern "js" fn ffi_statement_default_transforms(
  transformer : @ffi.Js,
  nested : @ffi.Js,
) -> @ffi.Js = "defaultTransforms"

///|
#module("effect/sql/Statement")
extern "js" fn ffi_statement_span_target(span_attributes : @ffi.Js) -> @ffi.Js = "spanTarget"

///|
#module("effect/sql/Statement")
extern "js" fn ffi_statement_span_name(span_attributes : @ffi.Js) -> @ffi.Js = "spanName"
