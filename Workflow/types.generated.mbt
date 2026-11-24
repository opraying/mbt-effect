// Generated auxiliary types and named string-union enums by scripts/gen-effect.mjs for Workflow. Do not edit.

///|
/// - **Extension**: Generated opaque handle for `Workflow`.
#external
pub type Activities

///|
/// - **Extension**: Generated opaque handle for `Workflow`.
#external
pub type ActivityRaceAllResult

///|
/// - **Extension**: Generated opaque handle for `Workflow`.
#external
pub type DeferredState

///|
/// - **Extension**: Generated opaque handle for `Workflow`.
#external
pub type DurableClock

///|
/// Read the `name` field of `DurableClock`.
///
/// - **Upstream**: `effect/workflow/DurableClock.DurableClock.name`
/// - **TS Signature**: `name: string`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/workflow/DurableClock#DurableClock
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/workflow/DurableClock.ts#L32
pub fn DurableClock::name(self : DurableClock) -> String {
  ffi_get_durable_clock_name(self)
}

///|
/// Read the `duration` field of `DurableClock`.
///
/// - **Upstream**: `effect/workflow/DurableClock.DurableClock.duration`
/// - **TS Signature**: `duration: Duration`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/workflow/DurableClock#DurableClock
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/workflow/DurableClock.ts#L33
pub fn DurableClock::duration(self : DurableClock) -> @Effect.Duration {
  ffi_get_durable_clock_duration(self).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Workflow`.
#external
pub type DurableClockOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `Workflow`.
#external
pub type DurableDeferredOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `Workflow`.
#external
pub type DurableQueue

///|
/// - **Extension**: Generated opaque handle for `Workflow`.
#external
pub type DurableQueueF

///|
/// - **Extension**: Generated opaque handle for `Workflow`.
#external
pub type DurableQueueOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `Workflow`.
#external
pub type DurableQueuePayload

///|
/// - **Extension**: Generated opaque handle for `Workflow`.
#external
pub type DurableQueueProcessResult

///|
/// - **Extension**: Generated opaque handle for `Workflow`.
#external
pub type Encoded

///|
/// - **Extension**: Generated opaque handle for `Workflow`.
#external
pub type HttpApiGroup

///|
/// - **Extension**: Generated opaque handle for `Workflow`.
#external
pub type RpcGroup

///|
/// - **Extension**: Generated opaque handle for `Workflow`.
#external
pub type Success

///|
/// - **Extension**: Generated opaque handle for `Workflow`.
#external
pub type Token

///|
/// - **Extension**: Generated opaque handle for `Workflow`.
#external
pub type Union

///|
/// - **Extension**: Generated opaque handle for `Workflow`.
#external
pub type WorkflowEngineMakeUnsafeOut

///|
/// - **Extension**: Generated opaque handle for `Workflow`.
#external
pub type WorkflowHttpApi

///|
/// - **Extension**: Generated opaque handle for `Workflow`.
#external
pub type WorkflowOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `Workflow`.
#external
pub type Workflows
