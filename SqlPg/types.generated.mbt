// Generated auxiliary types and named string-union enums by scripts/gen-effect.mjs for SqlPg. Do not edit.

///|
/// - **Extension**: Generated opaque handle for `SqlPg`.
#external
pub type ArrayHelper

///|
/// - **Extension**: Generated opaque handle for `SqlPg`.
#external
pub type AuthError

///|
/// - **Extension**: Generated opaque handle for `SqlPg`.
#external
pub type CodecError

///|
/// - **Extension**: Generated opaque handle for `SqlPg`.
#external
pub type Column

///|
/// - **Extension**: Generated opaque handle for `SqlPg`.
#external
pub type Compiler

///|
/// - **Extension**: Generated opaque handle for `SqlPg`.
#external
pub type Dequeue

///|
/// - **Extension**: Generated opaque handle for `SqlPg`.
#external
pub type EncodeError

///|
/// - **Extension**: Generated opaque handle for `SqlPg`.
#external
pub type FieldReader

///|
/// - **Extension**: Generated opaque handle for `SqlPg`.
#external
pub type FrontendMessage

///|
/// - **Extension**: Generated opaque handle for `SqlPg`.
#external
pub type Interval

///|
/// - **Extension**: Generated opaque handle for `SqlPg`.
#external
pub type MigratorOptions

///|
/// - **Extension**: Generated opaque handle for `SqlPg`.
#external
pub type Parameter

///|
/// - **Extension**: Generated opaque handle for `SqlPg`.
#external
pub type ParseError

///|
/// - **Extension**: Generated opaque handle for `SqlPg`.
#external
pub type Parser

///|
/// - **Extension**: Generated opaque handle for `SqlPg`.
#external
pub type PgAuthScramContinueOutOk

///|
/// - **Extension**: Generated opaque handle for `SqlPg`.
#external
pub type PgAuthScramInitOutOk

///|
/// - **Extension**: Generated opaque handle for `SqlPg`.
#external
pub type PgClientAcquire

///|
/// - **Extension**: Generated opaque handle for `SqlPg`.
#external
pub type PgClientConfig

///|
/// - **Extension**: Generated opaque handle for `SqlPg`.
#external
pub type PgClientJoinOut

///|
/// - **Extension**: Generated opaque handle for `SqlPg`.
#external
pub type PgClientMakeClientResult

///|
/// - **Extension**: Generated opaque handle for `SqlPg`.
#external
pub type PgClientMakeResult

///|
/// - **Extension**: Generated opaque handle for `SqlPg`.
#external
pub type PgClientOnDialectOrElseOut

///|
/// - **Extension**: Generated opaque handle for `SqlPg`.
#external
pub type PgClientOnDialectOut

///|
/// - **Extension**: Generated opaque handle for `SqlPg`.
#external
pub type PgClientOptions

///|
/// Construct a `PgClientOptions` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn PgClientOptions::from_json(json : Json) -> PgClientOptions {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `SqlPg`.
#external
pub type PgClientWithoutTransformsOut

///|
/// - **Extension**: Generated opaque handle for `SqlPg`.
#external
pub type PgPoolConfig

///|
/// - **Extension**: Generated opaque handle for `SqlPg`.
#external
pub type PgProtocolMakeBindEncoderOut

///|
/// - **Extension**: Generated opaque handle for `SqlPg`.
#external
pub type PgProtocolOptions

///|
/// Construct a `PgProtocolOptions` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn PgProtocolOptions::from_json(json : Json) -> PgProtocolOptions {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `SqlPg`.
#external
pub type PgProtocolOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `SqlPg`.
#external
pub type PgTypesEncodeParameterOutOk

///|
/// - **Extension**: Generated opaque handle for `SqlPg`.
#external
pub type RecordInsertHelper

///|
/// - **Extension**: Generated opaque handle for `SqlPg`.
#external
pub type RecordUpdateHelper

///|
/// - **Extension**: Generated opaque handle for `SqlPg`.
#external
pub type RecordUpdateHelperSingle

///|
/// - **Extension**: Generated opaque handle for `SqlPg`.
#external
pub type Registry

///|
/// - **Extension**: Generated opaque handle for `SqlPg`.
#external
pub type ScramFinal

///|
/// - **Extension**: Generated opaque handle for `SqlPg`.
#external
pub type ScramFirst

///|
/// Construct a `ScramFirst` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn ScramFirst::from_json(json : Json) -> ScramFirst {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `SqlPg`.
#external
pub type SqlPgConfig

///|
/// Construct a `SqlPgConfig` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn SqlPgConfig::from_json(json : Json) -> SqlPgConfig {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `SqlPg`.
#external
pub type SqlPgResult

///|
/// - **Extension**: Generated opaque handle for `SqlPg`.
#external
pub type StartupParameters

///|
/// Construct a `StartupParameters` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn StartupParameters::from_json(json : Json) -> StartupParameters {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `SqlPg`.
#external
pub type ValueSink
