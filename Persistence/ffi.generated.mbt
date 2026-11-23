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
extern "js" fn ffi_key_value_store_layer_storage(evaluate : LazyArg) -> @ffi.Js = "layerStorage"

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
extern "js" fn ffi_svc_persisted_queue_store_offer(
  self_ : PersistedQueueStore,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.offer(options)

///|
extern "js" fn ffi_svc_persisted_queue_store_take(
  self_ : PersistedQueueStore,
  options : PersistedQueueStoreTakeOptions,
) -> @ffi.Js =
  #| (self_, options) => self_.take(options)

///|
extern "js" fn ffi_svc_persisted_queue_store_cleanup(
  self_ : PersistedQueueStore,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.cleanup(options)

///|
#module("effect/persistence/PersistedQueue")
extern "js" fn ffi_persisted_queue_is_dead_letter_cause(cause : Cause) -> Bool = "isDeadLetterCause"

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
extern "js" fn ffi_opts_persisted_queue_options_3(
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
extern "js" fn ffi_persisted_queue_layer_store_redis(
  options : @ffi.Js,
) -> @ffi.Js = "layerStoreRedis"

///|
extern "js" fn ffi_opts_persisted_queue_options_4(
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
extern "js" fn ffi_opts_persisted_queue_options_5(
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
extern "js" fn ffi_svc_rate_limiter_store_fixed_window(
  self_ : RateLimiterStore,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.fixedWindow(options)

///|
extern "js" fn ffi_svc_rate_limiter_store_token_bucket(
  self_ : RateLimiterStore,
  options : RateLimiterStoreTokenBucketOptions,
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
extern "js" fn ffi_opts_rate_limiter_options_2(prefix : @ffi.Js) -> @ffi.Js =
  #| (prefix) => {
  #|   const _o = {};
  #|   if (prefix !== undefined) _o["prefix"] = prefix;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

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
  f : FixedArray[@ffi.Js],
  options : RedisOptions,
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
