// Generated FFI declarations by scripts/gen-effect.mjs for Persistence. Do not edit.

///|
#module("effect/persistence/CircuitBreaker")
extern "js" fn ffi_circuit_breaker_make(options : @ffi.Js) -> @ffi.Js = "make"

///|
extern "js" fn ffi_opts_circuit_breaker_options(
  retry_after : @ffi.Js,
) -> @ffi.Js =
  #| (retryAfter) => {
  #|   const _o = {};
  #|   if (retryAfter !== undefined) _o["retryAfter"] = retryAfter;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/persistence/CircuitBreaker")
extern "js" fn ffi_circuit_breaker_failure(options : @ffi.Js) -> Outcome = "failure"

///|
extern "js" fn ffi_opts_circuit_breaker_options_2(
  prefix : @ffi.Js,
  probe_lease : @ffi.Js,
  idle_time_to_live : @ffi.Js,
) -> @ffi.Js =
  #| (prefix, probeLease, idleTimeToLive) => {
  #|   const _o = {};
  #|   if (prefix !== undefined) _o["prefix"] = prefix;
  #|   if (probeLease !== undefined) _o["probeLease"] = probeLease;
  #|   if (idleTimeToLive !== undefined) _o["idleTimeToLive"] = idleTimeToLive;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/persistence/CircuitBreaker")
extern "js" fn ffi_circuit_breaker_layer_store_redis(
  options : @ffi.Js,
) -> @ffi.Js = "layerStoreRedis"

///|
#module("effect/persistence/CircuitBreaker")
extern "js" fn ffi_circuit_breaker_layer_store_redis_config(
  options : @ffi.Js,
) -> @ffi.Js = "layerStoreRedisConfig"

///|
extern "js" fn ffi_svc_key_value_store_get(
  self_ : KeyValueStore,
  key : String,
) -> @ffi.Js =
  #| (self_, key) => self_.get(key)

///|
extern "js" fn ffi_svc_key_value_store_get_bytes(
  self_ : KeyValueStore,
  key : String,
) -> @ffi.Js =
  #| (self_, key) => self_.getUint8Array(key)

///|
extern "js" fn ffi_svc_key_value_store_remove(
  self_ : KeyValueStore,
  key : String,
) -> @ffi.Js =
  #| (self_, key) => self_.remove(key)

///|
extern "js" fn ffi_svc_key_value_store_clear(self_ : KeyValueStore) -> @ffi.Js =
  #| (self_) => self_.clear

///|
extern "js" fn ffi_svc_key_value_store_clear_prefix(
  self_ : KeyValueStore,
  prefix : String,
) -> @ffi.Js =
  #| (self_, prefix) => self_.clearPrefix(prefix)

///|
extern "js" fn ffi_svc_key_value_store_size(self_ : KeyValueStore) -> @ffi.Js =
  #| (self_) => self_.size

///|
extern "js" fn ffi_svc_key_value_store_keys(self_ : KeyValueStore) -> @ffi.Js =
  #| (self_) => self_.keys

///|
extern "js" fn ffi_svc_key_value_store_modify_bytes(
  self_ : KeyValueStore,
  key : String,
  f : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js =
  #| (self_, key, f) => self_.modifyUint8Array(key, f)

///|
extern "js" fn ffi_svc_key_value_store_has(
  self_ : KeyValueStore,
  key : String,
) -> @ffi.Js =
  #| (self_, key) => self_.has(key)

///|
extern "js" fn ffi_svc_key_value_store_is_empty(
  self_ : KeyValueStore,
) -> @ffi.Js =
  #| (self_) => self_.isEmpty

///|
#module("effect/persistence/KeyValueStore")
extern "js" fn ffi_key_value_store_make_string_only(
  options : MakeStringOptions,
) -> KeyValueStore = "makeStringOnly"

///|
extern "js" fn ffi_opts_key_value_store_options(table : @ffi.Js) -> @ffi.Js =
  #| (table) => {
  #|   const _o = {};
  #|   if (table !== undefined) _o["table"] = table;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/persistence/KeyValueStore")
extern "js" fn ffi_key_value_store_layer_sql(options : @ffi.Js) -> @ffi.Js = "layerSql"

///|
#module("effect/persistence/KeyValueStore")
extern "js" fn ffi_key_value_store_layer_storage(
  evaluate : () -> @ffi.Js,
) -> @ffi.Js = "layerStorage"

///|
#module("effect/persistence/PersistedCache")
extern "js" fn ffi_persisted_cache_make(
  lookup : (@ffi.Js) -> @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "make"

///|
extern "js" fn ffi_svc_persisted_queue_factory_make(
  self_ : PersistedQueueFactory,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.make(options)

///|
#module("effect/persistence/PersistedQueue")
extern "js" fn ffi_persisted_queue_make(options : @ffi.Js) -> @ffi.Js = "make"

///|
extern "js" fn ffi_persisted_queue_layer() -> @ffi.Js =
  #| () => import("effect/persistence/PersistedQueue").then((m) => m.layer)

///|
extern "js" fn ffi_opts_persisted_queue_options(
  interval : @ffi.Js,
  time_to_live : @ffi.Js,
  failed_time_to_live : @ffi.Js,
) -> @ffi.Js =
  #| (interval, timeToLive, failedTimeToLive) => {
  #|   const _o = {};
  #|   if (interval !== undefined) _o["interval"] = interval;
  #|   if (timeToLive !== undefined) _o["timeToLive"] = timeToLive;
  #|   if (failedTimeToLive !== undefined) _o["failedTimeToLive"] = failedTimeToLive;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/persistence/PersistedQueue")
extern "js" fn ffi_persisted_queue_layer_cleanup(options : @ffi.Js) -> @ffi.Js = "layerCleanup"

///|
extern "js" fn ffi_opts_persisted_queue_store_options(
  name : @ffi.Js,
  id : @ffi.Js,
  element : @ffi.Js,
  is_custom_id : @ffi.Js,
  delay : @ffi.Js,
  deduplicate : @ffi.Js,
) -> @ffi.Js =
  #| (name, id, element, isCustomId, delay, deduplicate) => {
  #|   const _o = {};
  #|   if (name !== undefined) _o["name"] = name;
  #|   if (id !== undefined) _o["id"] = id;
  #|   if (element !== undefined) _o["element"] = element;
  #|   if (isCustomId !== undefined) _o["isCustomId"] = isCustomId;
  #|   if (delay !== undefined) _o["delay"] = delay;
  #|   if (deduplicate !== undefined) _o["deduplicate"] = deduplicate;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_svc_persisted_queue_store_offer(
  self_ : PersistedQueueStore,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.offer(options)

///|
extern "js" fn ffi_opts_persisted_queue_store_options_2(
  name : @ffi.Js,
  max_attempts : @ffi.Js,
  retry_delay : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js =
  #| (name, maxAttempts, retryDelay) => {
  #|   const _o = {};
  #|   if (name !== undefined) _o["name"] = name;
  #|   if (maxAttempts !== undefined) _o["maxAttempts"] = maxAttempts;
  #|   if (retryDelay !== undefined) _o["retryDelay"] = retryDelay;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_svc_persisted_queue_store_take(
  self_ : PersistedQueueStore,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.take(options)

///|
extern "js" fn ffi_opts_persisted_queue_store_options_3(
  time_to_live : @ffi.Js,
  failed_time_to_live : @ffi.Js,
) -> @ffi.Js =
  #| (timeToLive, failedTimeToLive) => {
  #|   const _o = {};
  #|   if (timeToLive !== undefined) _o["timeToLive"] = timeToLive;
  #|   if (failedTimeToLive !== undefined) _o["failedTimeToLive"] = failedTimeToLive;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_svc_persisted_queue_store_cleanup(
  self_ : PersistedQueueStore,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.cleanup(options)

///|
#module("effect/persistence/PersistedQueue")
extern "js" fn ffi_persisted_queue_is_dead_letter_cause(
  cause : @ffi.Js,
) -> Bool = "isDeadLetterCause"

///|
extern "js" fn ffi_persisted_queue_layer_store_memory() -> @ffi.Js =
  #| () => import("effect/persistence/PersistedQueue").then((m) => m.layerStoreMemory)

///|
extern "js" fn ffi_opts_persisted_queue_options_2(
  prefix : @ffi.Js,
  poll_interval : @ffi.Js,
  lock_refresh_interval : @ffi.Js,
  lock_expiration : @ffi.Js,
) -> @ffi.Js =
  #| (prefix, pollInterval, lockRefreshInterval, lockExpiration) => {
  #|   const _o = {};
  #|   if (prefix !== undefined) _o["prefix"] = prefix;
  #|   if (pollInterval !== undefined) _o["pollInterval"] = pollInterval;
  #|   if (lockRefreshInterval !== undefined) _o["lockRefreshInterval"] = lockRefreshInterval;
  #|   if (lockExpiration !== undefined) _o["lockExpiration"] = lockExpiration;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/persistence/PersistedQueue")
extern "js" fn ffi_persisted_queue_make_store_redis(
  options : @ffi.Js,
) -> @ffi.Js = "makeStoreRedis"

///|
#module("effect/persistence/PersistedQueue")
extern "js" fn ffi_persisted_queue_layer_store_redis(
  options : @ffi.Js,
) -> @ffi.Js = "layerStoreRedis"

///|
extern "js" fn ffi_opts_persisted_queue_options_3(
  table_name : @ffi.Js,
  poll_interval : @ffi.Js,
  lock_refresh_interval : @ffi.Js,
  lock_expiration : @ffi.Js,
) -> @ffi.Js =
  #| (tableName, pollInterval, lockRefreshInterval, lockExpiration) => {
  #|   const _o = {};
  #|   if (tableName !== undefined) _o["tableName"] = tableName;
  #|   if (pollInterval !== undefined) _o["pollInterval"] = pollInterval;
  #|   if (lockRefreshInterval !== undefined) _o["lockRefreshInterval"] = lockRefreshInterval;
  #|   if (lockExpiration !== undefined) _o["lockExpiration"] = lockExpiration;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/persistence/PersistedQueue")
extern "js" fn ffi_persisted_queue_make_store_sql(options : @ffi.Js) -> @ffi.Js = "makeStoreSql"

///|
#module("effect/persistence/PersistedQueue")
extern "js" fn ffi_persisted_queue_layer_store_sql(
  options : @ffi.Js,
) -> @ffi.Js = "layerStoreSql"

///|
extern "js" fn ffi_rate_limiter_layer() -> @ffi.Js =
  #| () => import("effect/persistence/RateLimiter").then((m) => m.layer)

///|
extern "js" fn ffi_svc_rate_limiter_store_adaptive_consume(
  self_ : RateLimiterStore,
  options : AdaptiveConsumeOptions,
) -> @ffi.Js =
  #| (self_, options) => self_.adaptiveConsume(options)

///|
extern "js" fn ffi_svc_rate_limiter_store_adaptive_feedback(
  self_ : RateLimiterStore,
  options : AdaptiveFeedbackOptions,
) -> @ffi.Js =
  #| (self_, options) => self_.adaptiveFeedback(options)

///|
extern "js" fn ffi_opts_rate_limiter_store_options(
  key : @ffi.Js,
  tokens : @ffi.Js,
  refill_rate : @ffi.Js,
  limit : @ffi.Js,
) -> @ffi.Js =
  #| (key, tokens, refillRate, limit) => {
  #|   const _o = {};
  #|   if (key !== undefined) _o["key"] = key;
  #|   if (tokens !== undefined) _o["tokens"] = tokens;
  #|   if (refillRate !== undefined) _o["refillRate"] = refillRate;
  #|   if (limit !== undefined) _o["limit"] = limit;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_svc_rate_limiter_store_fixed_window(
  self_ : RateLimiterStore,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.fixedWindow(options)

///|
extern "js" fn ffi_opts_rate_limiter_store_options_2(
  key : @ffi.Js,
  tokens : @ffi.Js,
  limit : @ffi.Js,
  refill_rate : @ffi.Js,
  allow_overflow : @ffi.Js,
) -> @ffi.Js =
  #| (key, tokens, limit, refillRate, allowOverflow) => {
  #|   const _o = {};
  #|   if (key !== undefined) _o["key"] = key;
  #|   if (tokens !== undefined) _o["tokens"] = tokens;
  #|   if (limit !== undefined) _o["limit"] = limit;
  #|   if (refillRate !== undefined) _o["refillRate"] = refillRate;
  #|   if (allowOverflow !== undefined) _o["allowOverflow"] = allowOverflow;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_svc_rate_limiter_store_token_bucket(
  self_ : RateLimiterStore,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.tokenBucket(options)

///|
extern "js" fn ffi_opts_rate_limiter_options(prefix : @ffi.Js) -> @ffi.Js =
  #| (prefix) => {
  #|   const _o = {};
  #|   if (prefix !== undefined) _o["prefix"] = prefix;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/persistence/RateLimiter")
extern "js" fn ffi_rate_limiter_make_store_redis(options : @ffi.Js) -> @ffi.Js = "makeStoreRedis"

///|
#module("effect/persistence/RateLimiter")
extern "js" fn ffi_rate_limiter_layer_store_redis(options : @ffi.Js) -> @ffi.Js = "layerStoreRedis"

///|
#module("effect/persistence/RateLimiter")
extern "js" fn ffi_rate_limiter_layer_store_redis_config(
  options : @ffi.Js,
) -> @ffi.Js = "layerStoreRedisConfig"

///|
extern "js" fn ffi_svc_redis_eval(self_ : Redis, script : Script) -> @ffi.Js =
  #| (self_, script) => self_.eval(script)

///|
extern "js" fn ffi_svc_redis_subscribe(
  self_ : Redis,
  channel : String,
) -> @ffi.Js =
  #| (self_, channel) => self_.subscribe(channel)

///|
#module("effect/persistence/Redis")
extern "js" fn ffi_redis_make(options : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/persistence/Redis")
extern "js" fn ffi_redis_script(
  f : @ffi.Js,
  options : RedisOptionsHandle,
) -> Script = "script"

///|
extern "js" fn ffi_svc_user_directories_config(
  self_ : UserDirectories,
  app_name : String,
) -> @ffi.Js =
  #| (self_, appName) => self_.config(appName)

///|
extern "js" fn ffi_svc_user_directories_data(
  self_ : UserDirectories,
  app_name : String,
) -> @ffi.Js =
  #| (self_, appName) => self_.data(appName)

///|
extern "js" fn ffi_svc_user_directories_cache(
  self_ : UserDirectories,
  app_name : String,
) -> @ffi.Js =
  #| (self_, appName) => self_.cache(appName)

///|
extern "js" fn ffi_svc_user_directories_state(
  self_ : UserDirectories,
  app_name : String,
) -> @ffi.Js =
  #| (self_, appName) => self_.state(appName)

///|
extern "js" fn ffi_opts_user_directories_options(platform : @ffi.Js) -> @ffi.Js =
  #| (platform) => {
  #|   const _o = {};
  #|   if (platform !== undefined) _o["platform"] = platform;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/persistence/UserDirectories")
extern "js" fn ffi_user_directories_make(options : @ffi.Js) -> UserDirectories = "make"

///|
extern "js" fn ffi_user_directories_layer() -> @ffi.Js =
  #| () => import("effect/persistence/UserDirectories").then((m) => m.layer)

///|
#module("effect/persistence/UserDirectories")
extern "js" fn ffi_user_directories_layer_platform(
  platform : String,
) -> @ffi.Js = "layerPlatform"

///|
extern "js" fn ffi_get_adaptive_consume_result_delay(
  self_ : AdaptiveConsumeResult,
) -> @ffi.Js =
  #| (self_) => self_.delay

///|
extern "js" fn ffi_get_adaptive_consume_result_epoch(
  self_ : AdaptiveConsumeResult,
) -> Double =
  #| (self_) => self_.epoch

///|
extern "js" fn ffi_get_adaptive_consume_result_phase(
  self_ : AdaptiveConsumeResult,
) -> @ffi.Js =
  #| (self_) => self_.phase

///|
extern "js" fn ffi_get_dequeue_strategy(self_ : Dequeue) -> @ffi.Js =
  #| (self_) => self_.strategy

///|
extern "js" fn ffi_get_dequeue_capacity(self_ : Dequeue) -> Double =
  #| (self_) => self_.capacity

///|
extern "js" fn ffi_get_dequeue_schedule_running(self_ : Dequeue) -> @ffi.Js =
  #| (self_) => self_.scheduleRunning

///|
extern "js" fn ffi_get_persisted_queue_store_take_result_id(
  self_ : PersistedQueueStoreTakeResult,
) -> String =
  #| (self_) => self_.id

///|
extern "js" fn ffi_get_persisted_queue_store_take_result_attempts(
  self_ : PersistedQueueStoreTakeResult,
) -> Double =
  #| (self_) => self_.attempts
