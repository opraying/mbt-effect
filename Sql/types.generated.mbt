// Generated auxiliary types and named string-union enums by scripts/gen-effect.mjs for Sql. Do not edit.

///|
/// - **Extension**: Generated opaque handle for `Sql`.
#external
pub type Acquirer

///|
/// - **Extension**: Generated opaque handle for `Sql`.
#external
pub type ArrayHelper

///|
/// Read the `_tag` field of `ArrayHelper`.
///
/// - **Upstream**: `effect/sql/Statement.ArrayHelper._tag`
/// - **TS Signature**: `_tag: "ArrayHelper"`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/sql/Statement#ArrayHelper
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/sql/Statement.ts#L219
pub fn ArrayHelper::tag(self : ArrayHelper) -> String {
  ffi_get_array_helper_tag(self)
}

///|
/// - **Extension**: Generated opaque handle for `Sql`.
#external
pub type Borrower

///|
/// - **Extension**: Generated opaque handle for `Sql`.
#external
pub type Compiler

///|
/// - **Extension**: Generated opaque handle for `Sql`.
#external
pub type CompilerOptions

///|
/// - **Extension**: Generated opaque handle for `Sql`.
#external
pub type ConnectionTransformRows

///|
/// - **Extension**: Generated opaque handle for `Sql`.
#external
pub type Constructor

///|
/// - **Extension**: Generated opaque handle for `Sql`.
#external
pub type Fragment

///|
/// Read the `segments` field of `Fragment`.
///
/// - **Upstream**: `effect/sql/Statement.Fragment.segments`
/// - **TS Signature**: `segments: readonly Segment[]`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/sql/Statement#Fragment
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/sql/Statement.ts#L77
pub fn Fragment::segments(self : Fragment) -> Array[Segment] {
  let _ja0 : FixedArray[Segment] = ffi_get_fragment_segments(self).cast()
  Array::from_fixed_array(_ja0)
}

///|
/// - **Extension**: Generated opaque handle for `Sql`.
#external
pub type Identifier

///|
/// Read the `_tag` field of `Identifier`.
///
/// - **Upstream**: `effect/sql/Statement.Identifier._tag`
/// - **TS Signature**: `_tag: "Identifier"`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/sql/Statement#Identifier
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/sql/Statement.ts#L219
pub fn Identifier::tag(self : Identifier) -> String {
  ffi_get_identifier_tag(self)
}

///|
/// Read the `value` field of `Identifier`.
///
/// - **Upstream**: `effect/sql/Statement.Identifier.value`
/// - **TS Signature**: `value: string`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/sql/Statement#Identifier
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/sql/Statement.ts#L220
pub fn Identifier::value(self : Identifier) -> String {
  ffi_get_identifier_value(self)
}

///|
/// - **Extension**: Generated opaque handle for `Sql`.
#external
pub type Literal

///|
/// Read the `_tag` field of `Literal`.
///
/// - **Upstream**: `effect/sql/Statement.Literal._tag`
/// - **TS Signature**: `_tag: "Literal"`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/sql/Statement#Literal
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/sql/Statement.ts#L219
pub fn Literal::tag(self : Literal) -> String {
  ffi_get_literal_tag(self)
}

///|
/// Read the `value` field of `Literal`.
///
/// - **Upstream**: `effect/sql/Statement.Literal.value`
/// - **TS Signature**: `value: string`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/sql/Statement#Literal
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/sql/Statement.ts#L220
pub fn Literal::value(self : Literal) -> String {
  ffi_get_literal_value(self)
}

///|
/// - **Extension**: Generated opaque handle for `Sql`.
#external
pub type Parameter

///|
/// Read the `_tag` field of `Parameter`.
///
/// - **Upstream**: `effect/sql/Statement.Parameter._tag`
/// - **TS Signature**: `_tag: "Parameter"`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/sql/Statement#Parameter
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/sql/Statement.ts#L219
pub fn Parameter::tag(self : Parameter) -> String {
  ffi_get_parameter_tag(self)
}

///|
/// - **Extension**: Generated opaque handle for `Sql`.
#external
pub type RecordInsertHelper

///|
/// - **Extension**: Generated opaque handle for `Sql`.
#external
pub type RecordUpdateHelper

///|
/// - **Extension**: Generated opaque handle for `Sql`.
#external
pub type RecordUpdateHelperSingle

///|
/// - **Extension**: Generated opaque handle for `Sql`.
#external
pub type RequestResolver

///|
/// - **Extension**: Generated opaque handle for `Sql`.
#external
pub type ResolvedMigration

///|
/// - **Extension**: Generated opaque handle for `Sql`.
#external
pub type Segment

///|
/// - **Extension**: Generated opaque handle for `Sql`.
#external
pub type Service

///|
/// - **Extension**: Generated opaque handle for `Sql`.
#external
pub type SqlClientMakeSqliteAcquirersOut

///|
/// - **Extension**: Generated opaque handle for `Sql`.
#external
pub type SqlModelMakeRepositoryResult

///|
/// - **Extension**: Generated opaque handle for `Sql`.
#external
pub type SqlModelMakeResolversResult

///|
/// Read the `insert` field of `SqlModelMakeResolversResult`.
///
/// - **Extension**: Generated data-record field getter for `effect/sql/SqlModel.makeResolvers` (`insert: RequestResolver<SqlRequest<S["insert"]["Type"], S["Type"], ResultLengthMismatch | SqlError, S["DecodingServices"] | S["insert"]["EncodingServices"]>>`).
pub fn SqlModelMakeResolversResult::insert(
  self : SqlModelMakeResolversResult,
) -> RequestResolver {
  ffi_get_sql_model_make_resolvers_result_insert(self)
}

///|
/// Read the `insertVoid` field of `SqlModelMakeResolversResult`.
///
/// - **Extension**: Generated data-record field getter for `effect/sql/SqlModel.makeResolvers` (`insertVoid: RequestResolver<SqlRequest<S["insert"]["Type"], void, SqlError, S["insert"]["EncodingServices"]>>`).
pub fn SqlModelMakeResolversResult::insert_void(
  self : SqlModelMakeResolversResult,
) -> RequestResolver {
  ffi_get_sql_model_make_resolvers_result_insert_void(self)
}

///|
/// Read the `findById` field of `SqlModelMakeResolversResult`.
///
/// - **Extension**: Generated data-record field getter for `effect/sql/SqlModel.makeResolvers` (`findById: RequestResolver<SqlRequest<S["fields"][Id]["Type"], S["Type"], NoSuchElementError | SqlError, S["DecodingServices"] | S["fields"][Id]["EncodingServices"]>>`).
pub fn SqlModelMakeResolversResult::find_by_id(
  self : SqlModelMakeResolversResult,
) -> RequestResolver {
  ffi_get_sql_model_make_resolvers_result_find_by_id(self)
}

///|
/// Read the `delete` field of `SqlModelMakeResolversResult`.
///
/// - **Extension**: Generated data-record field getter for `effect/sql/SqlModel.makeResolvers` (`delete: RequestResolver<SqlRequest<S["fields"][Id]["Type"], void, SqlError, S["fields"][Id]["EncodingServices"]>>`).
pub fn SqlModelMakeResolversResult::delete_(
  self : SqlModelMakeResolversResult,
) -> RequestResolver {
  ffi_get_sql_model_make_resolvers_result_delete_(self)
}

///|
/// - **Extension**: Generated opaque handle for `Sql`.
#external
pub type SqlModelOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `Sql`.
#external
pub type SqlRequest

///|
/// - **Extension**: Generated opaque handle for `Sql`.
#external
pub type SqlResolverOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `Sql`.
#external
pub type SqlSchemaFindNonEmptyOut

///|
/// - **Extension**: Generated opaque handle for `Sql`.
#external
pub type SqlSchemaFindOneOut

///|
/// - **Extension**: Generated opaque handle for `Sql`.
#external
pub type SqlSchemaOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `Sql`.
#external
pub type SqlStreamRegister

///|
/// - **Extension**: Generated opaque handle for `Sql`.
#external
pub type StatementCustomOut

///|
/// - **Extension**: Generated opaque handle for `Sql`.
#external
pub type StatementDefaultEscapeOut

///|
/// - **Extension**: Generated opaque handle for `Sql`.
#external
pub type StatementDefaultTransformsOut

///|
/// - **Extension**: Generated opaque handle for `Sql`.
#external
pub type StatementIsCustomOut

///|
/// - **Extension**: Generated opaque handle for `Sql`.
#external
pub type StatementJoinOut

///|
/// - **Extension**: Generated opaque handle for `Sql`.
#external
pub type StatementKind

///|
/// - **Extension**: Generated opaque handle for `Sql`.
#external
pub type StatementTransformRows

///|
/// String-literal union `PrimitiveKind` from `effect/sql/Statement`.
///
/// - **Extension**: Generated named string-union enum for `Sql`.
#derive(Eq)
pub(all) enum PrimitiveKind {
  Date
  Int8Array
  Uint8Array
  Bigint
  Boolean
  Null
  Number
  String
}

///|
pub extend PrimitiveKind with Eq::{equal, not_equal}

///|
pub impl Show for PrimitiveKind with fn output(self, logger) {
  let s = match self {
    Date => "Date"
    Int8Array => "Int8Array"
    Uint8Array => "Uint8Array"
    Bigint => "bigint"
    Boolean => "boolean"
    Null => "null"
    Number => "number"
    String => "string"
  }
  logger.write_string(s)
}

///|
pub extend PrimitiveKind with Show::{to_string, output}

///|
/// Parse an upstream string literal into `PrimitiveKind`.
///
/// - **Extension**: Generated enum string parser.
pub fn PrimitiveKind::from_string(s : String) -> PrimitiveKind? {
  match s {
    "Date" => Some(Date)
    "Int8Array" => Some(Int8Array)
    "Uint8Array" => Some(Uint8Array)
    "bigint" => Some(Bigint)
    "boolean" => Some(Boolean)
    "null" => Some(Null)
    "number" => Some(Number)
    "string" => Some(String)
    _ => None
  }
}
