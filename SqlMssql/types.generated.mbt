// Generated auxiliary types and named string-union enums by scripts/gen-effect.mjs for SqlMssql. Do not edit.

///|
/// - **Extension**: Generated opaque handle for `SqlMssql`.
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
/// - **Extension**: Generated opaque handle for `SqlMssql`.
#external
pub type Compiler

///|
/// - **Extension**: Generated opaque handle for `SqlMssql`.
#external
pub type DataType

///|
/// - **Extension**: Generated opaque handle for `SqlMssql`.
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
/// - **Extension**: Generated opaque handle for `SqlMssql`.
#external
pub type MigratorOptions

///|
/// - **Extension**: Generated opaque handle for `SqlMssql`.
#external
pub type MssqlClientConfig

///|
/// - **Extension**: Generated opaque handle for `SqlMssql`.
#external
pub type MssqlClientJoinOut

///|
/// - **Extension**: Generated opaque handle for `SqlMssql`.
#external
pub type MssqlClientMakeResult

///|
/// - **Extension**: Generated opaque handle for `SqlMssql`.
#external
pub type MssqlClientOnDialectOrElseOut

///|
/// - **Extension**: Generated opaque handle for `SqlMssql`.
#external
pub type MssqlClientOnDialectOut

///|
/// - **Extension**: Generated opaque handle for `SqlMssql`.
#external
pub type MssqlClientWithoutTransformsOut

///|
/// - **Extension**: Generated opaque handle for `SqlMssql`.
#external
pub type Parameter

///|
/// Read the `_tag` field of `Parameter`.
///
/// - **Upstream**: `@effect/sql-mssql/Parameter.Parameter._tag`
/// - **TS Signature**: `_tag: "Parameter"`
/// - **API Docs**: https://effect.website/docs/v4/api/sql-mssql/Parameter#Parameter
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/sql/mssql/src/Parameter.ts#L46
pub fn Parameter::tag(self : Parameter) -> String {
  ffi_get_parameter_tag(self)
}

///|
/// Read the `name` field of `Parameter`.
///
/// - **Upstream**: `@effect/sql-mssql/Parameter.Parameter.name`
/// - **TS Signature**: `name: string`
/// - **API Docs**: https://effect.website/docs/v4/api/sql-mssql/Parameter#Parameter
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/sql/mssql/src/Parameter.ts#L47
pub fn Parameter::name(self : Parameter) -> String {
  ffi_get_parameter_name(self)
}

///|
/// Read the `type` field of `Parameter`.
///
/// - **Upstream**: `@effect/sql-mssql/Parameter.Parameter.type`
/// - **TS Signature**: `type: DataType`
/// - **API Docs**: https://effect.website/docs/v4/api/sql-mssql/Parameter#Parameter
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/sql/mssql/src/Parameter.ts#L48
pub fn Parameter::type_(self : Parameter) -> DataType {
  ffi_get_parameter_type_(self)
}

///|
/// - **Extension**: Generated opaque handle for `SqlMssql`.
#external
pub type Procedure

///|
/// Read the `_tag` field of `Procedure`.
///
/// - **Upstream**: `@effect/sql-mssql/Procedure.Procedure._tag`
/// - **TS Signature**: `_tag: "Procedure"`
/// - **API Docs**: https://effect.website/docs/v4/api/sql-mssql/Procedure#Procedure
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/sql/mssql/src/Procedure.ts
pub fn Procedure::tag(self : Procedure) -> String {
  ffi_get_procedure_tag(self)
}

///|
/// Read the `name` field of `Procedure`.
///
/// - **Upstream**: `@effect/sql-mssql/Procedure.Procedure.name`
/// - **TS Signature**: `name: string`
/// - **API Docs**: https://effect.website/docs/v4/api/sql-mssql/Procedure#Procedure
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/sql/mssql/src/Procedure.ts
pub fn Procedure::name(self : Procedure) -> String {
  ffi_get_procedure_name(self)
}

///|
/// - **Extension**: Generated opaque handle for `SqlMssql`.
#external
pub type ProcedureCompileOut

///|
/// - **Extension**: Generated opaque handle for `SqlMssql`.
#external
pub type ProcedureOutputParamOut

///|
/// - **Extension**: Generated opaque handle for `SqlMssql`.
#external
pub type ProcedureParamOut

///|
/// - **Extension**: Generated opaque handle for `SqlMssql`.
#external
pub type ProcedureWithRowsOut

///|
/// - **Extension**: Generated opaque handle for `SqlMssql`.
#external
pub type ProcedureWithValues

///|
/// - **Extension**: Generated opaque handle for `SqlMssql`.
#external
pub type RecordInsertHelper

///|
/// - **Extension**: Generated opaque handle for `SqlMssql`.
#external
pub type RecordUpdateHelper

///|
/// - **Extension**: Generated opaque handle for `SqlMssql`.
#external
pub type RecordUpdateHelperSingle
