// Generated auxiliary types and named string-union enums by scripts/gen-effect.mjs for SqlSqliteNode. Do not edit.

///|
/// - **Extension**: Generated opaque handle for `SqlSqliteNode`.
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
/// - **Extension**: Generated opaque handle for `SqlSqliteNode`.
#external
pub type BackupMetadata

///|
/// Read the `totalPages` field of `BackupMetadata`.
///
/// - **Upstream**: `@effect/sql-sqlite-node/SqliteClient.BackupMetadata.totalPages`
/// - **TS Signature**: `totalPages: number`
/// - **API Docs**: https://effect.website/docs/v4/api/sql-sqlite-node/SqliteClient#BackupMetadata
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/sql/sqlite-node/src/SqliteClient.ts#L86
pub fn BackupMetadata::total_pages(self : BackupMetadata) -> Int32 {
  @ffi.ffi_to_int32(ffi_get_backup_metadata_total_pages(self))
}

///|
/// Read the `remainingPages` field of `BackupMetadata`.
///
/// - **Upstream**: `@effect/sql-sqlite-node/SqliteClient.BackupMetadata.remainingPages`
/// - **TS Signature**: `remainingPages: number`
/// - **API Docs**: https://effect.website/docs/v4/api/sql-sqlite-node/SqliteClient#BackupMetadata
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/sql/sqlite-node/src/SqliteClient.ts#L87
pub fn BackupMetadata::remaining_pages(self : BackupMetadata) -> Int32 {
  @ffi.ffi_to_int32(ffi_get_backup_metadata_remaining_pages(self))
}

///|
/// - **Extension**: Generated opaque handle for `SqlSqliteNode`.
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
/// - **Extension**: Generated opaque handle for `SqlSqliteNode`.
#external
pub type MigratorOptions

///|
/// - **Extension**: Generated opaque handle for `SqlSqliteNode`.
#external
pub type RecordInsertHelper

///|
/// - **Extension**: Generated opaque handle for `SqlSqliteNode`.
#external
pub type RecordUpdateHelperSingle

///|
/// - **Extension**: Generated opaque handle for `SqlSqliteNode`.
#external
pub type SqliteClientConfig

///|
/// - **Extension**: Generated opaque handle for `SqlSqliteNode`.
#external
pub type SqliteClientJoinOut

///|
/// - **Extension**: Generated opaque handle for `SqlSqliteNode`.
#external
pub type SqliteClientMakeResult

///|
/// - **Extension**: Generated opaque handle for `SqlSqliteNode`.
#external
pub type SqliteClientOnDialectOrElseOut

///|
/// - **Extension**: Generated opaque handle for `SqlSqliteNode`.
#external
pub type SqliteClientOnDialectOut

///|
/// - **Extension**: Generated opaque handle for `SqlSqliteNode`.
#external
pub type SqliteClientWithoutTransformsOut
