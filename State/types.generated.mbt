// Generated auxiliary types and named string-union enums by scripts/gen-effect.mjs for State. Do not edit.

///|
/// - **Extension**: Generated opaque handle for `State`.
#external
pub type Atomic

///|
/// - **Extension**: Generated opaque handle for `State`.
#external
pub type CacheOptions

///|
/// Construct a `CacheOptions` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn CacheOptions::from_json(json : Json) -> CacheOptions {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `State`.
#external
pub type Chunk

///|
/// - **Extension**: Generated opaque handle for `State`.
#external
pub type Dequeue

///|
/// - **Extension**: Generated opaque handle for `State`.
#external
pub type Enqueue

///|
/// - **Extension**: Generated opaque handle for `State`.
#external
pub type FiberMapMakeRuntimePromiseResult

///|
/// - **Extension**: Generated opaque handle for `State`.
#external
pub type FiberMapMakeRuntimeResult

///|
/// - **Extension**: Generated opaque handle for `State`.
#external
pub type FiberMapRuntimeOut

///|
/// - **Extension**: Generated opaque handle for `State`.
#external
pub type FiberMapRuntimePromiseOut

///|
/// - **Extension**: Generated opaque handle for `State`.
#external
pub type FiberSetMakeRuntimePromiseResult

///|
/// - **Extension**: Generated opaque handle for `State`.
#external
pub type FiberSetMakeRuntimeResult

///|
/// - **Extension**: Generated opaque handle for `State`.
#external
pub type FiberSetRuntimeOut

///|
/// - **Extension**: Generated opaque handle for `State`.
#external
pub type FiberSetRuntimePromiseOut

///|
/// - **Extension**: Generated opaque handle for `State`.
#external
pub type HashMap

///|
/// - **Extension**: Generated opaque handle for `State`.
#external
pub type HashSet

///|
/// - **Extension**: Generated opaque handle for `State`.
#external
pub type Iterable

///|
/// - **Extension**: Generated opaque handle for `State`.
#external
pub type LazyArg

///|
/// - **Extension**: Generated opaque handle for `State`.
#external
pub type Order

///|
/// - **Extension**: Generated opaque handle for `State`.
#external
pub type PartitionedSemaphore

///|
/// - **Extension**: Generated opaque handle for `State`.
#external
pub type PoolMakeWithStrategyResult

///|
/// - **Extension**: Generated opaque handle for `State`.
#external
pub type PoolMakeWithTTLResult

///|
/// - **Extension**: Generated opaque handle for `State`.
#external
pub type PoolOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `State`.
#external
pub type PubSubMakeResult

///|
/// - **Extension**: Generated opaque handle for `State`.
#external
pub type PubSubOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `State`.
#external
pub type QueueCollectResultItem

///|
/// - **Extension**: Generated opaque handle for `State`.
#external
pub type QueueDroppingResult

///|
/// - **Extension**: Generated opaque handle for `State`.
#external
pub type QueueMakeResult

///|
/// - **Extension**: Generated opaque handle for `State`.
#external
pub type QueuePeekResult

///|
/// - **Extension**: Generated opaque handle for `State`.
#external
pub type QueuePollResultValue

///|
/// - **Extension**: Generated opaque handle for `State`.
#external
pub type QueueSlidingResult

///|
/// - **Extension**: Generated opaque handle for `State`.
#external
pub type QueueTakeAllResultItem

///|
/// - **Extension**: Generated opaque handle for `State`.
#external
pub type QueueTakeBetweenResultItem

///|
/// - **Extension**: Generated opaque handle for `State`.
#external
pub type QueueTakeNResultItem

///|
/// - **Extension**: Generated opaque handle for `State`.
#external
pub type ScopedCache

///|
/// - **Extension**: Generated opaque handle for `State`.
#external
pub type ScopedCacheEntriesResult

///|
/// - **Extension**: Generated opaque handle for `State`.
#external
pub type ScopedCacheGetOptionResultValue

///|
/// - **Extension**: Generated opaque handle for `State`.
#external
pub type ScopedCacheGetResult

///|
/// - **Extension**: Generated opaque handle for `State`.
#external
pub type ScopedCacheGetSuccessResultValue

///|
/// - **Extension**: Generated opaque handle for `State`.
#external
pub type ScopedCacheKeysResultItem

///|
/// - **Extension**: Generated opaque handle for `State`.
#external
pub type ScopedCacheOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `State`.
#external
pub type ScopedCacheRefreshResult

///|
/// - **Extension**: Generated opaque handle for `State`.
#external
pub type ScopedCacheValuesResultItem

///|
/// - **Extension**: Generated opaque handle for `State`.
#external
pub type StateStream

///|
/// - **Extension**: Generated opaque handle for `State`.
#external
pub type Stats

///|
/// - **Extension**: Generated opaque handle for `State`.
#external
pub type TxChunk

///|
/// - **Extension**: Generated opaque handle for `State`.
#external
pub type TxChunkF

///|
/// - **Extension**: Generated opaque handle for `State`.
#external
pub type TxDeferred

///|
/// - **Extension**: Generated opaque handle for `State`.
#external
pub type TxDeferredAwaitResult

///|
/// - **Extension**: Generated opaque handle for `State`.
#external
pub type TxDeferredPollResultValueOk

///|
/// - **Extension**: Generated opaque handle for `State`.
#external
pub type TxHashMap

///|
/// - **Extension**: Generated opaque handle for `State`.
#external
pub type TxHashMapEntriesResultItem

///|
/// - **Extension**: Generated opaque handle for `State`.
#external
pub type TxHashMapF

///|
/// - **Extension**: Generated opaque handle for `State`.
#external
pub type TxHashMapGetHashResultValue

///|
/// - **Extension**: Generated opaque handle for `State`.
#external
pub type TxHashMapGetResultValue

///|
/// - **Extension**: Generated opaque handle for `State`.
#external
pub type TxHashMapKeysResultItem

///|
/// - **Extension**: Generated opaque handle for `State`.
#external
pub type TxHashMapToEntriesResultItem

///|
/// - **Extension**: Generated opaque handle for `State`.
#external
pub type TxHashMapToValuesResultItem

///|
/// - **Extension**: Generated opaque handle for `State`.
#external
pub type TxHashMapValuesResultItem

///|
/// - **Extension**: Generated opaque handle for `State`.
#external
pub type TxHashSet

///|
/// - **Extension**: Generated opaque handle for `State`.
#external
pub type TxPriorityQueue

///|
/// - **Extension**: Generated opaque handle for `State`.
#external
pub type TxPriorityQueueMakeOut

///|
/// - **Extension**: Generated opaque handle for `State`.
#external
pub type TxPriorityQueuePeekOptionResultValue

///|
/// - **Extension**: Generated opaque handle for `State`.
#external
pub type TxPriorityQueuePeekResult

///|
/// - **Extension**: Generated opaque handle for `State`.
#external
pub type TxPriorityQueueTakeAllResultItem

///|
/// - **Extension**: Generated opaque handle for `State`.
#external
pub type TxPriorityQueueTakeOptionResultValue

///|
/// - **Extension**: Generated opaque handle for `State`.
#external
pub type TxPriorityQueueTakeResult

///|
/// - **Extension**: Generated opaque handle for `State`.
#external
pub type TxPriorityQueueTakeUpToResultItem

///|
/// - **Extension**: Generated opaque handle for `State`.
#external
pub type TxPriorityQueueToArrayResultItem

///|
/// - **Extension**: Generated opaque handle for `State`.
#external
pub type TxPubSub

///|
/// - **Extension**: Generated opaque handle for `State`.
#external
pub type TxQueue

///|
/// - **Extension**: Generated opaque handle for `State`.
#external
pub type TxQueueClearResultItem

///|
/// - **Extension**: Generated opaque handle for `State`.
#external
pub type TxQueuePeekResult

///|
/// - **Extension**: Generated opaque handle for `State`.
#external
pub type TxQueuePollResultValue

///|
/// - **Extension**: Generated opaque handle for `State`.
#external
pub type TxQueueState

///|
/// - **Extension**: Generated opaque handle for `State`.
#external
pub type TxQueueTakeAllResultItem

///|
/// - **Extension**: Generated opaque handle for `State`.
#external
pub type TxQueueTakeBetweenResultItem

///|
/// - **Extension**: Generated opaque handle for `State`.
#external
pub type TxQueueTakeNResultItem

///|
/// - **Extension**: Generated opaque handle for `State`.
#external
pub type TxQueueTakeResult

///|
/// - **Extension**: Generated opaque handle for `State`.
#external
pub type TxReentrantLock

///|
/// - **Extension**: Generated opaque handle for `State`.
#external
pub type TxSemaphore

///|
/// - **Extension**: Generated opaque handle for `State`.
#external
pub type TxSubscriptionRef

///|
/// - **Extension**: Generated opaque handle for `State`.
#external
pub type TxSubscriptionRefGetResult
