// Generated auxiliary types and named string-union enums by scripts/gen-effect.mjs for SqlClickhouse. Do not edit.

///|
/// - **Extension**: Generated opaque handle for `SqlClickhouse`.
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
/// - **Extension**: Generated opaque handle for `SqlClickhouse`.
#external
pub type ClickhouseClientConfig

///|
/// - **Extension**: Generated opaque handle for `SqlClickhouse`.
#external
pub type ClickhouseClientJoinOut

///|
/// - **Extension**: Generated opaque handle for `SqlClickhouse`.
#external
pub type ClickhouseClientMakeResult

///|
/// - **Extension**: Generated opaque handle for `SqlClickhouse`.
#external
pub type ClickhouseClientOnDialectOrElseOut

///|
/// - **Extension**: Generated opaque handle for `SqlClickhouse`.
#external
pub type ClickhouseClientOnDialectOut

///|
/// - **Extension**: Generated opaque handle for `SqlClickhouse`.
#external
pub type ClickhouseClientOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `SqlClickhouse`.
#external
pub type ClickhouseClientSettings

///|
/// - **Extension**: Generated opaque handle for `SqlClickhouse`.
#external
pub type ClickhouseClientWithoutTransformsOut

///|
/// - **Extension**: Generated opaque handle for `SqlClickhouse`.
#external
pub type Compiler

///|
/// - **Extension**: Generated opaque handle for `SqlClickhouse`.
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
/// - **Extension**: Generated opaque handle for `SqlClickhouse`.
#external
pub type InsertResult

///|
/// Read the `executed` field of `InsertResult`.
///
/// - **Extension**: Generated data-record field getter for `@effect/sql-clickhouse/ClickhouseClient.ClickhouseClient.insertQuery` (`executed: boolean`).
pub fn InsertResult::executed(self : InsertResult) -> Bool {
  @ffi.ffi_to_bool(ffi_get_insert_result_executed(self))
}

///|
/// Read the `query_id` field of `InsertResult`.
///
/// - **Extension**: Generated data-record field getter for `@effect/sql-clickhouse/ClickhouseClient.ClickhouseClient.insertQuery` (`query_id: string`).
pub fn InsertResult::query_id(self : InsertResult) -> String {
  ffi_get_insert_result_query_id(self)
}

///|
/// Read the `http_status_code` field of `InsertResult`.
///
/// - **Extension**: Generated data-record field getter for `@effect/sql-clickhouse/ClickhouseClient.ClickhouseClient.insertQuery` (`http_status_code?: number | undefined`).
pub fn InsertResult::http_status_code(self : InsertResult) -> Double? {
  let _jo0 = ffi_get_insert_result_http_status_code(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `SqlClickhouse`.
#external
pub type MigratorOptions

///|
/// - **Extension**: Generated opaque handle for `SqlClickhouse`.
#external
pub type RecordInsertHelper

///|
/// - **Extension**: Generated opaque handle for `SqlClickhouse`.
#external
pub type RecordUpdateHelper

///|
/// - **Extension**: Generated opaque handle for `SqlClickhouse`.
#external
pub type RecordUpdateHelperSingle
