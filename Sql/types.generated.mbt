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
pub type ConnectionExecuteValuesResult

///|
/// - **Extension**: Generated opaque handle for `Sql`.
#external
pub type ConnectionExecuteValuesUnpreparedResult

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
/// - **Extension**: Generated opaque handle for `Sql`.
#external
pub type Identifier

///|
/// - **Extension**: Generated opaque handle for `Sql`.
#external
pub type Literal

///|
/// - **Extension**: Generated opaque handle for `Sql`.
#external
pub type MigratorMigrationsVal

///|
/// - **Extension**: Generated opaque handle for `Sql`.
#external
pub type Parameter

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
pub type SqlClientOptions

///|
/// - **Extension**: Generated opaque handle for `Sql`.
#external
pub type SqlClientTransaction

///|
/// - **Extension**: Generated opaque handle for `Sql`.
#external
pub type SqlModelMakeRepositoryResult

///|
/// - **Extension**: Generated opaque handle for `Sql`.
#external
pub type SqlModelMakeResolversResult

///|
/// - **Extension**: Generated opaque handle for `Sql`.
#external
pub type SqlModelOptions

///|
/// - **Extension**: Generated opaque handle for `Sql`.
#external
pub type SqlRequest

///|
/// - **Extension**: Generated opaque handle for `Sql`.
#external
pub type SqlResolverOptions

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
pub type SqlSchemaOptions

///|
/// - **Extension**: Generated opaque handle for `Sql`.
#external
pub type SqlStreamRegister

///|
/// - **Extension**: Generated opaque handle for `Sql`.
#external
pub type StatementClausesItem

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
pub type StatementSpanAttributes

///|
/// - **Extension**: Generated opaque handle for `Sql`.
#external
pub type StatementTransformRows

///|
/// - **Extension**: Generated opaque handle for `Sql`.
#external
pub type StatementValue

///|
/// - **Extension**: Generated opaque handle for `Sql`.
#external
pub type StatementValuesItem

///|
/// - **Extension**: Generated opaque handle for `Sql`.
#external
pub type TemplateStringsArray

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
