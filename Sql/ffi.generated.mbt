// Generated FFI declarations by scripts/gen-effect.mjs for Sql. Do not edit.

///|
#module("effect/sql/Migrator")
extern "js" fn ffi_migrator_from_babel_glob(migrations : @ffi.Js) -> @ffi.Js = "fromBabelGlob"

///|
#module("effect/sql/MigratorFileSystem")
extern "js" fn ffi_migrator_file_system_from_file_system(
  directory : String,
) -> @ffi.Js = "fromFileSystem"

///|
extern "js" fn ffi_opts_sql_client_options(
  connection : @ffi.Js,
  semaphore : @ffi.Js,
  is_transaction : @ffi.Js,
) -> @ffi.Js =
  #| (connection, semaphore, isTransaction) => {
  #|   const _o = {};
  #|   if (connection !== undefined) _o["connection"] = connection;
  #|   if (semaphore !== undefined) _o["semaphore"] = semaphore;
  #|   if (isTransaction !== undefined) _o["isTransaction"] = isTransaction;
  #|   return _o;
  #| }

///|
#module("effect/sql/SqlClient")
extern "js" fn ffi_client_make_sqlite_acquirers(
  options : @ffi.Js,
) -> SqlClientMakeSqliteAcquirersOut = "makeSqliteAcquirers"

///|
#module("effect/sql/SqlClient")
extern "js" fn ffi_client_active_transaction_connection(
  transaction : @ffi.Js,
) -> @ffi.Js = "activeTransactionConnection"

///|
#module("effect/sql/SqlClient")
extern "js" fn ffi_client_transaction_connection(client_id : Int32) -> Service = "TransactionConnection"

///|
extern "js" fn ffi_svc_connection_execute(
  self_ : Connection,
  sql : String,
  params : @ffi.Js,
  transform_rows : @ffi.Js,
) -> @ffi.Js =
  #| (self_, sql, params, transformRows) => self_.execute(sql, params, transformRows)

///|
extern "js" fn ffi_svc_connection_execute_raw(
  self_ : Connection,
  sql : String,
  params : @ffi.Js,
) -> @ffi.Js =
  #| (self_, sql, params) => self_.executeRaw(sql, params)

///|
extern "js" fn ffi_svc_connection_execute_stream(
  self_ : Connection,
  sql : String,
  params : @ffi.Js,
  transform_rows : @ffi.Js,
) -> @ffi.Js =
  #| (self_, sql, params, transformRows) => self_.executeStream(sql, params, transformRows)

///|
fn _gen_decode_err_sql_error(e : @ffi.Js) -> @ffi.Js {
  if @ffi.ffi_is_mbt_error(e) {
    e
  } else {
    @ffi.js(SqlError::from_raw(e.cast()))
  }
}

///|
extern "js" fn ffi_svc_connection_execute_values(
  self_ : Connection,
  sql : String,
  params : @ffi.Js,
) -> @ffi.Js =
  #| (self_, sql, params) => self_.executeValues(sql, params)

///|
extern "js" fn ffi_svc_connection_execute_values_unprepared(
  self_ : Connection,
  sql : String,
  params : @ffi.Js,
) -> @ffi.Js =
  #| (self_, sql, params) => self_.executeValuesUnprepared(sql, params)

///|
extern "js" fn ffi_svc_connection_execute_unprepared(
  self_ : Connection,
  sql : String,
  params : @ffi.Js,
  transform_rows : @ffi.Js,
) -> @ffi.Js =
  #| (self_, sql, params, transformRows) => self_.executeUnprepared(sql, params, transformRows)

///|
#module("effect/sql/SqlError")
extern "js" fn ffi_error_is_sql_error(u : @ffi.Js) -> Bool = "isSqlError"

///|
#module("effect/sql/SqlError")
extern "js" fn ffi_error_is_sql_error_reason(u : @ffi.Js) -> Bool = "isSqlErrorReason"

///|
extern "js" fn ffi_opts_sql_error_p_1(
  message : @ffi.Js,
  operation : @ffi.Js,
) -> @ffi.Js =
  #| (message, operation) => {
  #|   const _o = {};
  #|   if (message !== undefined) _o["message"] = message;
  #|   if (operation !== undefined) _o["operation"] = operation;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/sql/SqlError")
extern "js" fn ffi_error_classify_sqlite_error(
  cause : @ffi.Js,
  p_1 : @ffi.Js,
) -> @ffi.Js = "classifySqliteError"

///|
fn _gen_try_decode_union_none(_raw : @Effect.RawError) -> Error? {
  None
}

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
extern "js" fn ffi_resolver_sql_request(payload : @ffi.Js) -> SqlRequest = "SqlRequest"

///|
#module("effect/sql/SqlResolver")
extern "js" fn ffi_resolver_request(
  payload : @ffi.Js,
  resolver : RequestResolver,
) -> @ffi.Js = "request"

///|
fn _gen_try_decode_union_a0c506d4(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "SchemaError" => {
      let _e : Error = @Schema.SchemaError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
#module("effect/sql/SqlResolver")
extern "js" fn ffi_resolver_ordered(
  options : SqlResolverOptionsHandle,
) -> RequestResolver = "ordered"

///|
#module("effect/sql/SqlResolver")
extern "js" fn ffi_resolver_grouped(
  options : SqlResolverOptionsHandle,
) -> RequestResolver = "grouped"

///|
#module("effect/sql/SqlResolver")
extern "js" fn ffi_resolver_find_by_id(
  options : SqlResolverOptionsHandle,
) -> RequestResolver = "findById"

///|
#module("effect/sql/SqlResolver")
extern "js" fn ffi_resolver_void_(
  options : SqlResolverOptionsHandle,
) -> RequestResolver = "void"

///|
#module("effect/sql/SqlSchema")
extern "js" fn ffi_schema_find_non_empty(
  options : SqlSchemaOptionsHandle,
) -> SqlSchemaFindNonEmptyOut = "findNonEmpty"

///|
#module("effect/sql/SqlSchema")
extern "js" fn ffi_schema_find_one(
  options : SqlSchemaOptionsHandle,
) -> SqlSchemaFindOneOut = "findOne"

///|
#module("effect/sql/SqlStream")
extern "js" fn ffi_stream_async_pause_resume(
  register : SqlStreamRegister,
  buffer_size : @ffi.Js,
) -> @ffi.Js = "asyncPauseResume"

///|
#module("effect/sql/Statement")
extern "js" fn ffi_statement_fragment(segments : @ffi.Js) -> Fragment = "fragment"

///|
#module("effect/sql/Statement")
extern "js" fn ffi_statement_is_fragment(u : @ffi.Js) -> Bool = "isFragment"

///|
#module("effect/sql/Statement")
extern "js" fn ffi_statement_is_custom(
  kind : StatementKind,
) -> StatementIsCustomOut = "isCustom"

///|
#module("effect/sql/Statement")
extern "js" fn ffi_statement_literal(
  value : String,
  params : @ffi.Js,
) -> Literal = "literal"

///|
#module("effect/sql/Statement")
extern "js" fn ffi_statement_identifier(value : String) -> Identifier = "identifier"

///|
#module("effect/sql/Statement")
extern "js" fn ffi_statement_parameter(value : @ffi.Js) -> Parameter = "parameter"

///|
#module("effect/sql/Statement")
extern "js" fn ffi_statement_array_helper(value : @ffi.Js) -> ArrayHelper = "arrayHelper"

///|
#module("effect/sql/Statement")
extern "js" fn ffi_statement_record_insert_helper(
  value : @ffi.Js,
) -> RecordInsertHelper = "recordInsertHelper"

///|
#module("effect/sql/Statement")
extern "js" fn ffi_statement_record_update_helper(
  value : @ffi.Js,
  alias_ : String,
) -> RecordUpdateHelper = "recordUpdateHelper"

///|
#module("effect/sql/Statement")
extern "js" fn ffi_statement_record_update_helper_single(
  value : @ffi.Js,
  omit : @ffi.Js,
) -> RecordUpdateHelperSingle = "recordUpdateHelperSingle"

///|
#module("effect/sql/Statement")
extern "js" fn ffi_statement_custom(kind : StatementKind) -> StatementCustomOut = "custom"

///|
#module("effect/sql/Statement")
extern "js" fn ffi_statement_make(
  acquirer : Acquirer,
  compiler : Compiler,
  span_attributes : @ffi.Js,
  transform_rows : @ffi.Js,
  borrower : @ffi.Js,
) -> Constructor = "make"

///|
#module("effect/sql/Statement")
extern "js" fn ffi_statement(
  acquirer : Acquirer,
  compiler : Compiler,
  strings : @ffi.Js,
  args : @ffi.Js,
  span_attributes : @ffi.Js,
  transform_rows : @ffi.Js,
  borrower : @ffi.Js,
) -> @ffi.Js = "statement"

///|
#module("effect/sql/Statement")
extern "js" fn ffi_statement_join(
  lit : String,
  add_parens : @ffi.Js,
  fallback : @ffi.Js,
) -> StatementJoinOut = "join"

///|
#module("effect/sql/Statement")
extern "js" fn ffi_statement_and_(clauses : @ffi.Js) -> Fragment = "and"

///|
#module("effect/sql/Statement")
extern "js" fn ffi_statement_or_(clauses : @ffi.Js) -> Fragment = "or"

///|
#module("effect/sql/Statement")
extern "js" fn ffi_statement_csv(values : @ffi.Js) -> Fragment = "csv"

///|
#module("effect/sql/Statement")
extern "js" fn ffi_statement_make_compiler(
  options : CompilerOptions,
) -> Compiler = "makeCompiler"

///|
#module("effect/sql/Statement")
extern "js" fn ffi_statement_default_escape(
  c : String,
) -> StatementDefaultEscapeOut = "defaultEscape"

///|
#module("effect/sql/Statement")
extern "js" fn ffi_statement_primitive_kind(value : @ffi.Js) -> @ffi.Js = "primitiveKind"

///|
#module("effect/sql/Statement")
extern "js" fn ffi_statement_default_transforms(
  transformer : (@ffi.Js) -> @ffi.Js,
  nested : @ffi.Js,
) -> StatementDefaultTransformsOut = "defaultTransforms"

///|
#module("effect/sql/Statement")
extern "js" fn ffi_statement_span_target(span_attributes : @ffi.Js) -> @ffi.Js = "spanTarget"

///|
#module("effect/sql/Statement")
extern "js" fn ffi_statement_span_name(span_attributes : @ffi.Js) -> String = "spanName"

///|
extern "js" fn ffi_get_array_helper_tag(self_ : ArrayHelper) -> String =
  #| (self_) => self_._tag

///|
extern "js" fn ffi_get_fragment_segments(self_ : Fragment) -> @ffi.Js =
  #| (self_) => self_.segments

///|
extern "js" fn ffi_get_identifier_tag(self_ : Identifier) -> String =
  #| (self_) => self_._tag

///|
extern "js" fn ffi_get_identifier_value(self_ : Identifier) -> String =
  #| (self_) => self_.value

///|
extern "js" fn ffi_get_literal_tag(self_ : Literal) -> String =
  #| (self_) => self_._tag

///|
extern "js" fn ffi_get_literal_value(self_ : Literal) -> String =
  #| (self_) => self_.value

///|
extern "js" fn ffi_get_parameter_tag(self_ : Parameter) -> String =
  #| (self_) => self_._tag

///|
extern "js" fn ffi_get_sql_model_make_resolvers_result_insert(
  self_ : SqlModelMakeResolversResult,
) -> RequestResolver =
  #| (self_) => self_.insert

///|
extern "js" fn ffi_get_sql_model_make_resolvers_result_insert_void(
  self_ : SqlModelMakeResolversResult,
) -> RequestResolver =
  #| (self_) => self_.insertVoid

///|
extern "js" fn ffi_get_sql_model_make_resolvers_result_find_by_id(
  self_ : SqlModelMakeResolversResult,
) -> RequestResolver =
  #| (self_) => self_.findById

///|
extern "js" fn ffi_get_sql_model_make_resolvers_result_delete_(
  self_ : SqlModelMakeResolversResult,
) -> RequestResolver =
  #| (self_) => self_.delete
