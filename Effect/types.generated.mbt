// Generated auxiliary types and named string-union enums by scripts/gen-effect.mjs for Effect. Do not edit.

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type AbortSignal

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type AnySpan

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type Cache

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type CauseFindErrorOutOk

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type CauseRaw

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type CauseSquashOut

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type Clock

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type Closeable

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type Constructor

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type Context

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type ContextGetOptionOutValue

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type ContextGetOrElseOut

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type ContextGetOrUndefinedOut

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type ContextGetOut

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type ContextGetUnsafeOut

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type ContextOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type Die

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type Done

///|
/// Read the `_tag` field of `Done`.
///
/// - **Upstream**: `effect/Cause.Done._tag`
/// - **TS Signature**: `_tag: "Done"`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Cause#Done
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Cause.ts#L1369
pub fn Done::tag(self : Done) -> String {
  ffi_get_done_tag(self)
}

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type DurationMatchOut

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type DurationMatchPairOut

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type DurationPartsOut

///|
/// Read the `days` field of `DurationPartsOut`.
///
/// - **Extension**: Generated data-record field getter for `effect/Duration.parts` (`days: number`).
pub fn DurationPartsOut::days(self : DurationPartsOut) -> Int32 {
  @ffi.ffi_to_int32(ffi_get_duration_parts_out_days(self))
}

///|
/// Read the `hours` field of `DurationPartsOut`.
///
/// - **Extension**: Generated data-record field getter for `effect/Duration.parts` (`hours: number`).
pub fn DurationPartsOut::hours(self : DurationPartsOut) -> Int32 {
  @ffi.ffi_to_int32(ffi_get_duration_parts_out_hours(self))
}

///|
/// Read the `minutes` field of `DurationPartsOut`.
///
/// - **Extension**: Generated data-record field getter for `effect/Duration.parts` (`minutes: number`).
pub fn DurationPartsOut::minutes(self : DurationPartsOut) -> Int32 {
  @ffi.ffi_to_int32(ffi_get_duration_parts_out_minutes(self))
}

///|
/// Read the `seconds` field of `DurationPartsOut`.
///
/// - **Extension**: Generated data-record field getter for `effect/Duration.parts` (`seconds: number`).
pub fn DurationPartsOut::seconds(self : DurationPartsOut) -> Int32 {
  @ffi.ffi_to_int32(ffi_get_duration_parts_out_seconds(self))
}

///|
/// Read the `millis` field of `DurationPartsOut`.
///
/// - **Extension**: Generated data-record field getter for `effect/Duration.parts` (`millis: number`).
pub fn DurationPartsOut::millis(self : DurationPartsOut) -> Int32 {
  @ffi.ffi_to_int32(ffi_get_duration_parts_out_millis(self))
}

///|
/// Read the `nanos` field of `DurationPartsOut`.
///
/// - **Extension**: Generated data-record field getter for `effect/Duration.parts` (`nanos: number`).
pub fn DurationPartsOut::nanos(self : DurationPartsOut) -> Int32 {
  @ffi.ffi_to_int32(ffi_get_duration_parts_out_nanos(self))
}

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type EffectBindToResult

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type EffectCallbackResult

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type EffectCatchCauseIfResult

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type EffectCatchEagerResult

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type EffectError

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type EffectF

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type EffectFailure

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type EffectFiber

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type EffectFilterMapOrElseResult

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type EffectFilterMapOrFailResult

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type EffectFilterOrFailResult

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type EffectForkDetachOut

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type EffectForkScopedOut

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type Effectify

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type EffectifyArgs

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type EffectifyError

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type EffectIgnoreOut

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type EffectLogWithLevelOut

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type EffectMatchCauseEagerResult

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type EffectMatchCauseEffectEagerResult

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type EffectMatchEagerResult

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type EffectOnSyncError

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type EffectOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type EffectOrElse

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type EffectPromiseResult

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type EffectRaceFirstResult

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type EffectRegister

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type EffectRequestUnsafeOut

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type EffectRunCallbackOut

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type EffectRunCallbackWithOut

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type EffectRunForkWithOut

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type EffectRunPromiseExitOut

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type EffectRunPromiseExitWithOut

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type EffectRunPromiseOut

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type EffectRunPromiseWithOut

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type EffectRunSyncExitWithOut

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type EffectRunSyncWithOut

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type EffectSatisfiesErrorTypeOut

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type EffectSatisfiesServicesTypeOut

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type EffectSatisfiesSuccessTypeOut

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type EffectSchedule

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type EffectScheduleFromResult

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type EffectScheduleResult

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type EffectServiceOptionResultValue

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type EffectSet

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type EffectTryPromiseResult

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type EffectWithErrorReportingOut

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type Entry

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type ExecutionPlan

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type ExitFilterValueOutOk

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type ExitFindDefectOutOk

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type ExitFindErrorOptionOutValue

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type ExitFindErrorOutOk

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type ExitGetSuccessOutValue

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type ExitRaw

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type Fail

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type FiberHandle

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type FiberHandleGetResultValue

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type FiberHandleMakeRuntimePromiseResult

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type FiberHandleMakeRuntimeResult

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type FiberHandleRuntimeOut

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type FiberHandleRuntimePromiseOut

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type Filter

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type Interrupt

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type Iterable

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type Key

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type LayerMap

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type LayerMapOptions

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type LayerMapServiceOut

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type LayerRef

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type LayerRefServiceOut

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type LayerSatisfiesErrorTypeOut

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type LayerSatisfiesServicesTypeOut

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type LayerSatisfiesSuccessTypeOut

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type Logger

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type Metadata

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type Metric

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type Ordering

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type PromiseLike

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type RcMap

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type RcMapGetOptionResultValue

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type RcMapGetResult

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type RcRef

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type RcRefGetResult

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type RcRefOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type ReadonlyMap

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type ReadonlySet

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type Reason

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type RequestOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type RequestResolver

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type RequestResolverFromEffectTaggedOut

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type RequestResolverOptions

///|
/// Construct a `RequestResolverOptions` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn RequestResolverOptions::from_json(json : Json) -> RequestResolverOptions {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type RequestResolverOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type RequestTaggedClassOut

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type Resource

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type ResourceGetResult

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type RuntimeF

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type RuntimeMakeRunMainOut

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type ScopedRef

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type ScopedRefGetResult

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type ScopedRefGetUnsafeOut

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type ScopeFinalizer

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type Service

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type Simplify

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type Span

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type Success

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type TraceOptions

///|
/// Construct a `TraceOptions` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn TraceOptions::from_json(json : Json) -> TraceOptions {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Effect`.
#external
pub type With
