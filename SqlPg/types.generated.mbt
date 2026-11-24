// Generated auxiliary types and named string-union enums by scripts/gen-effect.mjs for SqlPg. Do not edit.

///|
/// - **Extension**: Generated opaque handle for `SqlPg`.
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
/// Read the `strategy` field of `Dequeue`.
///
/// - **Upstream**: `effect/Queue.Dequeue.strategy`
/// - **TS Signature**: `strategy: "dropping" | "sliding" | "suspend"`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Queue#Dequeue
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Queue.ts#L179
pub fn Dequeue::strategy(self : Dequeue) -> @Effect.BackpressureStrategy {
  @Effect.BackpressureStrategy::from_string(
    ffi_get_dequeue_strategy(self).cast(),
  ).unwrap_or(@Effect.BackpressureStrategy::Suspend)
}

///|
/// Read the `capacity` field of `Dequeue`.
///
/// - **Upstream**: `effect/Queue.Dequeue.capacity`
/// - **TS Signature**: `capacity: number`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Queue#Dequeue
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Queue.ts#L181
pub fn Dequeue::capacity(self : Dequeue) -> Double {
  ffi_get_dequeue_capacity(self)
}

///|
/// Read the `scheduleRunning` field of `Dequeue`.
///
/// - **Upstream**: `effect/Queue.Dequeue.scheduleRunning`
/// - **TS Signature**: `scheduleRunning: boolean`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Queue#Dequeue
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Queue.ts#L184
pub fn Dequeue::schedule_running(self : Dequeue) -> Bool {
  @ffi.ffi_to_bool(ffi_get_dequeue_schedule_running(self))
}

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
/// Read the `oid` field of `Parameter`.
///
/// - **Upstream**: `@effect/sql-pg/PgTypes.Parameter.oid`
/// - **TS Signature**: `oid: number`
/// - **API Docs**: https://effect.website/docs/v4/api/sql-pg/PgTypes#Parameter
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/sql/pg/src/PgTypes.ts#L1908
pub fn Parameter::oid(self : Parameter) -> Double {
  ffi_get_parameter_oid(self)
}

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
/// Read the `command` field of `SqlPgResult`.
///
/// - **Extension**: Generated data-record field getter for `@effect/sql-pg/PgConnection.PgConnection.query` (`command: string`).
pub fn SqlPgResult::command(self : SqlPgResult) -> String {
  ffi_get_sql_pg_result_command(self)
}

///|
/// Read the `rowCount` field of `SqlPgResult`.
///
/// - **Extension**: Generated data-record field getter for `@effect/sql-pg/PgConnection.PgConnection.query` (`rowCount: number`).
pub fn SqlPgResult::row_count(self : SqlPgResult) -> Int32 {
  @ffi.ffi_to_int32(ffi_get_sql_pg_result_row_count(self))
}

///|
/// Read the `oid` field of `SqlPgResult`.
///
/// - **Extension**: Generated data-record field getter for `@effect/sql-pg/PgConnection.PgConnection.query` (`oid: number | null`).
pub fn SqlPgResult::oid(self : SqlPgResult) -> Double? {
  let _jo0 = ffi_get_sql_pg_result_oid(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `rows` field of `SqlPgResult`.
///
/// - **Extension**: Generated data-record field getter for `@effect/sql-pg/PgConnection.PgConnection.query` (`rows: readonly Row[]`).
pub fn SqlPgResult::rows(self : SqlPgResult) -> Array[@Sql.Row] {
  let _ja0 : FixedArray[@Sql.Row] = ffi_get_sql_pg_result_rows(self).cast()
  Array::from_fixed_array(_ja0)
}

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
