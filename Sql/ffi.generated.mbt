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
  directory : String,
) -> @ffi.Js = "fromFileSystem"

///|
#module("effect/sql/SqlClient")
extern "js" fn ffi_client_make_sqlite_acquirers(
  options : @ffi.Js,
) -> SqlClientMakeSqliteAcquirersOut = "makeSqliteAcquirers"

///|
#module("effect/sql/SqlClient")
extern "js" fn ffi_client_active_transaction_connection(
  transaction : SqlClientTransaction,
) -> @ffi.Js = "activeTransactionConnection"

///|
#module("effect/sql/SqlClient")
extern "js" fn ffi_client_transaction_connection(client_id : Int32) -> Service = "TransactionConnection"

///|
extern "js" fn ffi_svc_safe_integers_value_of(self_ : SafeIntegers) -> @ffi.Js =
  #| (self_) => self_.valueOf()

///|
extern "js" fn ffi_svc_connection_execute(
  self_ : Connection,
  sql : String,
  params : FixedArray[@ffi.Js],
  transform_rows : @ffi.Js,
) -> @ffi.Js =
  #| (self_, sql, params, transformRows) => self_.execute(sql, params, transformRows)

///|
extern "js" fn ffi_svc_connection_execute_raw(
  self_ : Connection,
  sql : String,
  params : FixedArray[@ffi.Js],
) -> @ffi.Js =
  #| (self_, sql, params) => self_.executeRaw(sql, params)

///|
extern "js" fn ffi_svc_connection_execute_stream(
  self_ : Connection,
  sql : String,
  params : FixedArray[@ffi.Js],
  transform_rows : @ffi.Js,
) -> @ffi.Js =
  #| (self_, sql, params, transformRows) => self_.executeStream(sql, params, transformRows)

///|
extern "js" fn ffi_svc_connection_execute_values(
  self_ : Connection,
  sql : String,
  params : FixedArray[@ffi.Js],
) -> @ffi.Js =
  #| (self_, sql, params) => self_.executeValues(sql, params)

///|
extern "js" fn ffi_svc_connection_execute_values_unprepared(
  self_ : Connection,
  sql : String,
  params : FixedArray[@ffi.Js],
) -> @ffi.Js =
  #| (self_, sql, params) => self_.executeValuesUnprepared(sql, params)

///|
extern "js" fn ffi_svc_connection_execute_unprepared(
  self_ : Connection,
  sql : String,
  params : FixedArray[@ffi.Js],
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
#module("effect/sql/SqlResolver")
extern "js" fn ffi_resolver_ordered(
  options : SqlResolverOptions,
) -> RequestResolver = "ordered"

///|
#module("effect/sql/SqlResolver")
extern "js" fn ffi_resolver_grouped(
  options : SqlResolverOptions,
) -> RequestResolver = "grouped"

///|
#module("effect/sql/SqlResolver")
extern "js" fn ffi_resolver_find_by_id(
  options : SqlResolverOptions,
) -> RequestResolver = "findById"

///|
#module("effect/sql/SqlResolver")
extern "js" fn ffi_resolver_void_(
  options : SqlResolverOptions,
) -> RequestResolver = "void"

///|
#module("effect/sql/SqlSchema")
extern "js" fn ffi_schema_find_non_empty(
  options : SqlSchemaOptions,
) -> SqlSchemaFindNonEmptyOut = "findNonEmpty"

///|
#module("effect/sql/SqlSchema")
extern "js" fn ffi_schema_find_one(
  options : SqlSchemaOptions,
) -> SqlSchemaFindOneOut = "findOne"

///|
#module("effect/sql/SqlStream")
extern "js" fn ffi_stream_async_pause_resume(
  register : SqlStreamRegister,
  buffer_size : @ffi.Js,
) -> @ffi.Js = "asyncPauseResume"

///|
#module("effect/sql/Statement")
extern "js" fn ffi_statement_fragment(
  segments : FixedArray[@ffi.Js],
) -> Fragment = "fragment"

///|
extern "js" fn ffi_svc_span_propagation_enabled_value_of(
  self_ : SpanPropagationEnabled,
) -> @ffi.Js =
  #| (self_) => self_.valueOf()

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
extern "js" fn ffi_statement_array_helper(
  value : FixedArray[@ffi.Js],
) -> ArrayHelper = "arrayHelper"

///|
#module("effect/sql/Statement")
extern "js" fn ffi_statement_record_insert_helper(
  value : StatementValue,
) -> RecordInsertHelper = "recordInsertHelper"

///|
#module("effect/sql/Statement")
extern "js" fn ffi_statement_record_update_helper(
  value : StatementValue,
  alias_ : String,
) -> RecordUpdateHelper = "recordUpdateHelper"

///|
#module("effect/sql/Statement")
extern "js" fn ffi_statement_record_update_helper_single(
  value : @ffi.Js,
  omit : FixedArray[@ffi.Js],
) -> RecordUpdateHelperSingle = "recordUpdateHelperSingle"

///|
#module("effect/sql/Statement")
extern "js" fn ffi_statement_custom(kind : StatementKind) -> StatementCustomOut = "custom"

///|
#module("effect/sql/Statement")
extern "js" fn ffi_statement_make(
  acquirer : Acquirer,
  compiler : Compiler,
  span_attributes : StatementSpanAttributes,
  transform_rows : @ffi.Js,
  borrower : @ffi.Js,
) -> Constructor = "make"

///|
#module("effect/sql/Statement")
extern "js" fn ffi_statement(
  acquirer : Acquirer,
  compiler : Compiler,
  strings : TemplateStringsArray,
  args : FixedArray[@ffi.Js],
  span_attributes : StatementSpanAttributes,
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
extern "js" fn ffi_statement_and_(clauses : FixedArray[@ffi.Js]) -> Fragment = "and"

///|
#module("effect/sql/Statement")
extern "js" fn ffi_statement_or_(clauses : FixedArray[@ffi.Js]) -> Fragment = "or"

///|
#module("effect/sql/Statement")
extern "js" fn ffi_statement_csv(values : FixedArray[@ffi.Js]) -> Fragment = "csv"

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
extern "js" fn ffi_statement_primitive_kind(value : @ffi.Js) -> PrimitiveKind = "primitiveKind"

///|
#module("effect/sql/Statement")
extern "js" fn ffi_statement_default_transforms(
  transformer : (@ffi.Js) -> @ffi.Js,
  nested : @ffi.Js,
) -> StatementDefaultTransformsOut = "defaultTransforms"

///|
#module("effect/sql/Statement")
extern "js" fn ffi_statement_span_target(
  span_attributes : StatementSpanAttributes,
) -> @ffi.Js = "spanTarget"

///|
#module("effect/sql/Statement")
extern "js" fn ffi_statement_span_name(
  span_attributes : StatementSpanAttributes,
) -> String = "spanName"
