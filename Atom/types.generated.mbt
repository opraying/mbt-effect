// Generated auxiliary types and named string-union enums by scripts/gen-effect.mjs for Atom. Do not edit.

///|
/// - **Extension**: Generated opaque handle for `Atom`.
#external
pub type AtomAtomRef

///|
/// - **Extension**: Generated opaque handle for `Atom`.
#external
pub type AtomContext

///|
/// - **Extension**: Generated opaque handle for `Atom`.
#external
pub type AtomCreate

///|
/// - **Extension**: Generated opaque handle for `Atom`.
#external
pub type AtomHandle

///|
/// - **Extension**: Generated opaque handle for `Atom`.
#external
pub type AtomHttpApiServiceOut

///|
/// - **Extension**: Generated opaque handle for `Atom`.
#external
pub type AtomKvsOut

///|
/// - **Extension**: Generated opaque handle for `Atom`.
#external
pub type AtomMakeRefreshOnSignalOut

///|
/// - **Extension**: Generated opaque handle for `Atom`.
#external
pub type AtomMapResultOut

///|
/// - **Extension**: Generated opaque handle for `Atom`.
#external
pub type AtomOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `Atom`.
#external
pub type AtomRead

///|
/// - **Extension**: Generated opaque handle for `Atom`.
#external
pub type AtomResultFn

///|
/// - **Extension**: Generated opaque handle for `Atom`.
#external
pub type AtomRpcServiceOut

///|
/// - **Extension**: Generated opaque handle for `Atom`.
#external
pub type AtomSearchParamOut

///|
/// - **Extension**: Generated opaque handle for `Atom`.
#external
pub type AtomSerializableOut

///|
/// - **Extension**: Generated opaque handle for `Atom`.
#external
pub type AtomSubscriptionRefOut

///|
/// - **Extension**: Generated opaque handle for `Atom`.
#external
pub type AtomTransformOut

///|
/// - **Extension**: Generated opaque handle for `Atom`.
#external
pub type AtomWithFallbackOut

///|
/// - **Extension**: Generated opaque handle for `Atom`.
#external
pub type AtomWithReactivityOut

///|
/// - **Extension**: Generated opaque handle for `Atom`.
#external
pub type Collection

///|
/// - **Extension**: Generated opaque handle for `Atom`.
#external
pub type DehydratedAtom

///|
/// - **Extension**: Generated opaque handle for `Atom`.
#external
pub type DehydratedAtomValue

///|
/// Read the `key` field of `DehydratedAtomValue`.
///
/// - **Upstream**: `effect/reactivity/Hydration.DehydratedAtomValue.key`
/// - **TS Signature**: `key: string`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/reactivity/Hydration#DehydratedAtomValue
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/reactivity/Hydration.ts#L46
pub fn DehydratedAtomValue::key(self : DehydratedAtomValue) -> String {
  ffi_get_dehydrated_atom_value_key(self)
}

///|
/// Read the `dehydratedAt` field of `DehydratedAtomValue`.
///
/// - **Upstream**: `effect/reactivity/Hydration.DehydratedAtomValue.dehydratedAt`
/// - **TS Signature**: `dehydratedAt: number`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/reactivity/Hydration#DehydratedAtomValue
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/reactivity/Hydration.ts#L48
pub fn DehydratedAtomValue::dehydrated_at(self : DehydratedAtomValue) -> Double {
  ffi_get_dehydrated_atom_value_dehydrated_at(self)
}

///|
/// - **Extension**: Generated opaque handle for `Atom`.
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
/// - **Extension**: Generated opaque handle for `Atom`.
#external
pub type FnContext

///|
/// - **Extension**: Generated opaque handle for `Atom`.
#external
pub type PullResult

///|
/// - **Extension**: Generated opaque handle for `Atom`.
#external
pub type ReactivityRegisterUnsafeOut

///|
/// - **Extension**: Generated opaque handle for `Atom`.
#external
pub type SharedRuntimeFactory

///|
/// - **Extension**: Generated opaque handle for `Atom`.
#external
pub type Success

///|
/// - **Extension**: Generated opaque handle for `Atom`.
#external
pub type Type

///|
/// - **Extension**: Generated opaque handle for `Atom`.
#external
pub type WithoutSerializable
