// Generated auxiliary types and named string-union enums by scripts/gen-effect.mjs for Persistence. Do not edit.

///|
/// - **Extension**: Generated opaque handle for `Persistence`.
#external
pub type AdaptiveConsumeOptions

///|
/// - **Extension**: Generated opaque handle for `Persistence`.
#external
pub type AdaptiveConsumeResult

///|
/// Read the `delay` field of `AdaptiveConsumeResult`.
///
/// - **Upstream**: `effect/persistence/RateLimiter.AdaptiveConsumeResult.delay`
/// - **TS Signature**: `delay: Duration`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/persistence/RateLimiter#AdaptiveConsumeResult
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/persistence/RateLimiter.ts#L518
pub fn AdaptiveConsumeResult::delay(
  self : AdaptiveConsumeResult,
) -> @Effect.Duration {
  ffi_get_adaptive_consume_result_delay(self).cast()
}

///|
/// Read the `epoch` field of `AdaptiveConsumeResult`.
///
/// - **Upstream**: `effect/persistence/RateLimiter.AdaptiveConsumeResult.epoch`
/// - **TS Signature**: `epoch: number`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/persistence/RateLimiter#AdaptiveConsumeResult
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/persistence/RateLimiter.ts#L595
pub fn AdaptiveConsumeResult::epoch(self : AdaptiveConsumeResult) -> Double {
  ffi_get_adaptive_consume_result_epoch(self)
}

///|
/// Read the `phase` field of `AdaptiveConsumeResult`.
///
/// - **Upstream**: `effect/persistence/RateLimiter.AdaptiveConsumeResult.phase`
/// - **TS Signature**: `phase: AdaptivePhase`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/persistence/RateLimiter#AdaptiveConsumeResult
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/persistence/RateLimiter.ts#L600
pub fn AdaptiveConsumeResult::phase(
  self : AdaptiveConsumeResult,
) -> AdaptivePhase {
  AdaptivePhase::from_string(ffi_get_adaptive_consume_result_phase(self).cast()).unwrap_or(
    AdaptivePhase::Cooldown,
  )
}

///|
/// - **Extension**: Generated opaque handle for `Persistence`.
#external
pub type AdaptiveFeedbackOptions

///|
/// - **Extension**: Generated opaque handle for `Persistence`.
#external
pub type CircuitBreakerOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `Persistence`.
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
/// - **Extension**: Generated opaque handle for `Persistence`.
#external
pub type MakeStringOptions

///|
/// - **Extension**: Generated opaque handle for `Persistence`.
#external
pub type Outcome

///|
/// - **Extension**: Generated opaque handle for `Persistence`.
#external
pub type PersistedCache

///|
/// - **Extension**: Generated opaque handle for `Persistence`.
#external
pub type PersistedCacheOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `Persistence`.
#external
pub type PersistedQueue

///|
/// - **Extension**: Generated opaque handle for `Persistence`.
#external
pub type PersistedQueueFactoryOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `Persistence`.
#external
pub type PersistedQueueMakeStoreRedisResult

///|
/// - **Extension**: Generated opaque handle for `Persistence`.
#external
pub type PersistedQueueMakeStoreSqlResult

///|
/// - **Extension**: Generated opaque handle for `Persistence`.
#external
pub type PersistedQueueOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `Persistence`.
#external
pub type PersistedQueueStoreTakeResult

///|
/// Read the `id` field of `PersistedQueueStoreTakeResult`.
///
/// - **Extension**: Generated data-record field getter for `effect/persistence/PersistedQueue.PersistedQueueStore.take` (`id: string`).
pub fn PersistedQueueStoreTakeResult::id(
  self : PersistedQueueStoreTakeResult,
) -> String {
  ffi_get_persisted_queue_store_take_result_id(self)
}

///|
/// Read the `attempts` field of `PersistedQueueStoreTakeResult`.
///
/// - **Extension**: Generated data-record field getter for `effect/persistence/PersistedQueue.PersistedQueueStore.take` (`attempts: number`).
pub fn PersistedQueueStoreTakeResult::attempts(
  self : PersistedQueueStoreTakeResult,
) -> Double {
  ffi_get_persisted_queue_store_take_result_attempts(self)
}

///|
/// - **Extension**: Generated opaque handle for `Persistence`.
#external
pub type PersistenceError

///|
/// - **Extension**: Generated opaque handle for `Persistence`.
#external
pub type RateLimiterMakeStoreRedisResult

///|
/// - **Extension**: Generated opaque handle for `Persistence`.
#external
pub type RateLimiterOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `Persistence`.
#external
pub type RedisEvalOut

///|
/// - **Extension**: Generated opaque handle for `Persistence`.
#external
pub type RedisFItem

///|
/// - **Extension**: Generated opaque handle for `Persistence`.
#external
pub type RedisMakeResult

///|
/// - **Extension**: Generated opaque handle for `Persistence`.
#external
pub type RedisOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `Persistence`.
#external
pub type Script

///|
/// - **Extension**: Generated opaque handle for `Persistence`.
#external
pub type Storage

///|
/// - **Extension**: Generated opaque handle for `Persistence`.
#external
pub type Success

///|
/// String-literal union `AdaptivePhase` from `effect/persistence/RateLimiter`.
///
/// - **Extension**: Generated named string-union enum for `Persistence`.
#derive(Eq)
pub(all) enum AdaptivePhase {
  Cooldown
  Inactive
  Learned
  Learning
}

///|
pub extend AdaptivePhase with Eq::{equal, not_equal}

///|
pub impl Show for AdaptivePhase with fn output(self, logger) {
  let s = match self {
    Cooldown => "cooldown"
    Inactive => "inactive"
    Learned => "learned"
    Learning => "learning"
  }
  logger.write_string(s)
}

///|
pub extend AdaptivePhase with Show::{to_string, output}

///|
/// Parse an upstream string literal into `AdaptivePhase`.
///
/// - **Extension**: Generated enum string parser.
pub fn AdaptivePhase::from_string(s : String) -> AdaptivePhase? {
  match s {
    "cooldown" => Some(Cooldown)
    "inactive" => Some(Inactive)
    "learned" => Some(Learned)
    "learning" => Some(Learning)
    _ => None
  }
}
