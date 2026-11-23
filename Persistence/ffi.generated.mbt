// Generated FFI declarations by scripts/gen-effect.mjs for Persistence. Do not edit.

///|
#module("effect/persistence/CircuitBreaker")
extern "js" fn ffi_circuit_breaker_make(options : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/persistence/CircuitBreaker")
extern "js" fn ffi_circuit_breaker_failure(options : @ffi.Js) -> @ffi.Js = "failure"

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
  options : @ffi.Js,
) -> @ffi.Js = "makeStringOnly"

///|
#module("effect/persistence/KeyValueStore")
extern "js" fn ffi_key_value_store_layer_sql(options : @ffi.Js) -> @ffi.Js = "layerSql"

///|
#module("effect/persistence/KeyValueStore")
extern "js" fn ffi_key_value_store_layer_storage(evaluate : @ffi.Js) -> @ffi.Js = "layerStorage"

///|
#module("effect/persistence/PersistedCache")
extern "js" fn ffi_persisted_cache_make(
  lookup : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "make"

///|
extern "js" fn ffi_svc_persisted_queue_factory_make(
  self_ : @ffi.Js,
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
#module("effect/persistence/PersistedQueue")
extern "js" fn ffi_persisted_queue_layer_cleanup(options : @ffi.Js) -> @ffi.Js = "layerCleanup"

///|
extern "js" fn ffi_svc_persisted_queue_store_offer(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.offer(options)

///|
extern "js" fn ffi_svc_persisted_queue_store_take(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.take(options)

///|
extern "js" fn ffi_svc_persisted_queue_store_cleanup(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.cleanup(options)

///|
#module("effect/persistence/PersistedQueue")
extern "js" fn ffi_persisted_queue_is_dead_letter_cause(
  cause : @ffi.Js,
) -> @ffi.Js = "isDeadLetterCause"

///|
extern "js" fn ffi_persisted_queue_layer_store_memory() -> @ffi.Js =
  #| () => import("effect/persistence/PersistedQueue").then((m) => m.layerStoreMemory)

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
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.adaptiveConsume(options)

///|
extern "js" fn ffi_svc_rate_limiter_store_adaptive_feedback(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.adaptiveFeedback(options)

///|
extern "js" fn ffi_svc_rate_limiter_store_fixed_window(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.fixedWindow(options)

///|
extern "js" fn ffi_svc_rate_limiter_store_token_bucket(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.tokenBucket(options)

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
extern "js" fn ffi_svc_redis_eval(self_ : @ffi.Js, script : @ffi.Js) -> @ffi.Js =
  #| (self_, script) => self_.eval(script)

///|
extern "js" fn ffi_svc_redis_subscribe(
  self_ : @ffi.Js,
  channel : @ffi.Js,
) -> @ffi.Js =
  #| (self_, channel) => self_.subscribe(channel)

///|
#module("effect/persistence/Redis")
extern "js" fn ffi_redis_make(options : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/persistence/Redis")
extern "js" fn ffi_redis_script(f : @ffi.Js, options : @ffi.Js) -> @ffi.Js = "script"

///|
extern "js" fn ffi_svc_user_directories_config(
  self_ : @ffi.Js,
  app_name : @ffi.Js,
) -> @ffi.Js =
  #| (self_, appName) => self_.config(appName)

///|
extern "js" fn ffi_svc_user_directories_data(
  self_ : @ffi.Js,
  app_name : @ffi.Js,
) -> @ffi.Js =
  #| (self_, appName) => self_.data(appName)

///|
extern "js" fn ffi_svc_user_directories_cache(
  self_ : @ffi.Js,
  app_name : @ffi.Js,
) -> @ffi.Js =
  #| (self_, appName) => self_.cache(appName)

///|
extern "js" fn ffi_svc_user_directories_state(
  self_ : @ffi.Js,
  app_name : @ffi.Js,
) -> @ffi.Js =
  #| (self_, appName) => self_.state(appName)

///|
#module("effect/persistence/UserDirectories")
extern "js" fn ffi_user_directories_make(options : @ffi.Js) -> @ffi.Js = "make"

///|
extern "js" fn ffi_user_directories_layer() -> @ffi.Js =
  #| () => import("effect/persistence/UserDirectories").then((m) => m.layer)

///|
#module("effect/persistence/UserDirectories")
extern "js" fn ffi_user_directories_layer_platform(
  platform : @ffi.Js,
) -> @ffi.Js = "layerPlatform"
