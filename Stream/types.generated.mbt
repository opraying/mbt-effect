// Generated auxiliary types and named string-union enums by scripts/gen-effect.mjs for Stream. Do not edit.

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type ArrayBuffer

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type AsyncIterable

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type Channel

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type ChannelF

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type ChannelFinalizer

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type ChannelName

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type ChannelOnError

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type ChannelOptions

///|
/// Construct a `ChannelOptions` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn ChannelOptions::from_json(json : Json) -> ChannelOptions {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type ChannelOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type ChannelOrElse

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type ChannelRelease

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type ChannelRunCollectResultItem

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type ChannelRunDrainResult

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type ChannelRunForEachResult

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type ChannelRunHeadResultValue

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type ChannelRunIntoPubSubArrayResult

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type ChannelRunLastResultValue

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type ChannelToPubSubArrayResult

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type ChannelToPubSubResult

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type ChannelToTransformOut

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type Constructor

///|
/// - **Extension**: Generated opaque handle for `Stream`.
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
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type Done

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type End

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type EventListener

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type Filter

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type FilterEffect

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type Iterator

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type Key

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type Only

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type Pull

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type PullCatchDoneResult

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type PullDoneExitFromCauseResult

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type PullF

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type PullFilterDoneLeftoverOutOk

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type PullMatchEffectResult

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type ReadableStream

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type Reason

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type Simplify

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type SinkCatchCauseDone

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type SinkCatchDone

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type SinkFlatMapIn

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type SinkFromChannelDone

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type SinkFromEffectEndDone

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type SinkFromTransformDone

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type SinkMapEffectEndDone

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type SinkMapEndDone

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type SinkOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type SinkOrElseDone

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type SinkOrElseIn

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type SinkTakeWhileDoneItem

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type SinkTakeWhileFilterDoneItem

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type SinkTakeWhileFilterEffectDoneItem

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type StreamBindToElem

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type StreamCatchCauseElem

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type StreamCatchCauseIfElem

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type StreamCatchDefectElem

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type StreamCatchTagsElem

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type StreamCombineArrayElem

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type StreamCombineElem

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type StreamF

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type StreamFilterMapEffectElem

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type StreamFinalizer

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type StreamFlattenTakeElem

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type StreamFromAsyncIterableElem

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type StreamFromChannelElem

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type StreamFromEventListenerElem

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type StreamFromPubSubTakeElem

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type StreamFromPullElem

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type StreamFromQueueElem

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type StreamFromReadableStreamElem

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type StreamGroupAdjacentByElem

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type StreamInterleaveElem

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type StreamInterleaveWithElem

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type StreamIntersperseAffixesElem

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type StreamMapAccumArrayEffectElem

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type StreamMapAccumArrayElem

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type StreamMapAccumEffectElem

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type StreamMapAccumElem

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type StreamOnError

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type StreamOptions

///|
/// Construct a `StreamOptions` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn StreamOptions::from_json(json : Json) -> StreamOptions {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type StreamOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type StreamOrElse

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type StreamOrElseIfEmptyElem

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type StreamPartitionQueueResult

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type StreamPartitionResultFirst

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type StreamPartitionResultSecond

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type StreamPipeThroughChannelElem

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type StreamPipeThroughChannelOrFailElem

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type StreamPipeThroughElem

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type StreamRaceElem

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type StreamServiceElem

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type StreamServiceOptionElemValue

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type StreamSink

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type StreamSplitElemItem

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type StreamTakeWhileFilterElem

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type StreamTimeoutOrElseElem

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type StreamTransformPullBracketElem

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type StreamZipFlattenElem

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type StreamZipWithArrayElem

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type StreamZipWithPreviousAndNextElem

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type Take

///|
/// - **Extension**: Generated opaque handle for `Stream`.
#external
pub type TupleOf

///|
/// String-literal union `HaltStrategy` from `effect/Channel`.
///
/// - **Extension**: Generated named string-union enum for `Stream`.
#derive(Eq)
pub(all) enum HaltStrategy {
  Both
  Either
  Left
  Right
}

///|
pub extend HaltStrategy with Eq::{equal, not_equal}

///|
pub impl Show for HaltStrategy with fn output(self, logger) {
  let s = match self {
    Both => "both"
    Either => "either"
    Left => "left"
    Right => "right"
  }
  logger.write_string(s)
}

///|
pub extend HaltStrategy with Show::{to_string, output}

///|
/// Parse an upstream string literal into `HaltStrategy`.
///
/// - **Extension**: Generated enum string parser.
pub fn HaltStrategy::from_string(s : String) -> HaltStrategy? {
  match s {
    "both" => Some(Both)
    "either" => Some(Either)
    "left" => Some(Left)
    "right" => Some(Right)
    _ => None
  }
}
