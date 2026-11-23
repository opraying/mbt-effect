// ---- KeyValueStore --------------------------------------------------------------

///|
pub(all) suberror KeyValueStoreError {
  KeyValueStoreError(method_~ : String, key~ : String?, message~ : String)
}

///|
pub impl Show for KeyValueStoreError with fn output(self, logger) {
  let KeyValueStoreError(message~, ..) = self
  logger.write_string(message)
}

///|
pub extend KeyValueStoreError with Show::{to_string, output}

///|
pub fn KeyValueStoreError::method_(self : KeyValueStoreError) -> String {
  let KeyValueStoreError(method_~, ..) = self
  method_
}

///|
pub fn KeyValueStoreError::key(self : KeyValueStoreError) -> String? {
  let KeyValueStoreError(key~, ..) = self
  key
}

///|
pub fn KeyValueStoreError::message(self : KeyValueStoreError) -> String {
  let KeyValueStoreError(message~, ..) = self
  message
}

///|
fn decode_kvs_error(e : @ffi.Js) -> @ffi.Js {
  @ffi.js(
    KeyValueStoreError(
      method_=ffi_kvs_err_method(e),
      key=ffi_kvs_err_key(e),
      message=@ffi.ffi_error_message(e),
    ),
  )
}

///|
fn decode_kvs_or_schema_error(e : @ffi.Js) -> @ffi.Js {
  match @ffi.ffi_error_tag(e) {
    Some("KeyValueStoreError") => decode_kvs_error(e)
    _ => @ffi.js(@Schema.SchemaError(message=@ffi.ffi_error_message(e)))
  }
}

///|
pub fn[R] KeyValueStore::set(
  self : KeyValueStore,
  key : String,
  value : String,
) -> @Effect.Effect[Unit, KeyValueStoreError, R] {
  lift_unit(ffi_kvs_set(@ffi.js(self), key, @ffi.js(value)))
}

///|
pub fn[R] KeyValueStore::set_bytes(
  self : KeyValueStore,
  key : String,
  value : Bytes,
) -> @Effect.Effect[Unit, KeyValueStoreError, R] {
  lift_unit(ffi_kvs_set(@ffi.js(self), key, @ffi.js(value)))
}

///|
pub fn[R] KeyValueStore::modify(
  self : KeyValueStore,
  key : String,
  f : (String) -> String,
) -> @Effect.Effect[String?, KeyValueStoreError, R] {
  lift(
    @ffi.ffi_map(ffi_kvs_modify(@ffi.js(self), key, f), fn(v) {
      let o : String? = if @ffi.ffi_is_undefined(v) {
        None
      } else {
        Some(v.cast())
      }
      @ffi.js(o)
    }),
  )
}

///|
/// Return a prefixed view of `self` (`KeyValueStore.prefix`).
pub fn KeyValueStore::prefix(
  self : KeyValueStore,
  pfx : String,
) -> KeyValueStore {
  ffi_kvs_prefix(@ffi.js(self), pfx).cast()
}

///|
/// Synchronous in-memory `KeyValueStore` layer (each build gets an isolated `Map`).
pub fn[E, RIn] KeyValueStore::memory_layer() -> @Effect.Layer[
  @Effect.Provided[KeyValueStore],
  E,
  RIn,
] {
  @Effect.Layer::effect(
    @Effect.sync(fn() -> KeyValueStore {
      ffi_kvs_memory_make(ffi_kvs_make, @ffi.ffi_sync).cast()
    }),
  )
}

///|
/// File-system-backed `KeyValueStore` layer (`KeyValueStore.layerFileSystem`),
/// requiring `FileSystem` and `Path` in `RIn`.
pub fn[RIn : @FileSystem.HasFileSystem + @Path.HasPath] KeyValueStore::file_system_layer(
  directory : String,
) -> @Effect.Layer[
  @Effect.Provided[KeyValueStore],
  @FileSystem.PlatformError,
  RIn,
] {
  let _fs : (RIn) -> @Effect.Provided[@FileSystem.FileSystem] = @FileSystem.HasFileSystem::file_system_cap
  let _path : (RIn) -> @Effect.Provided[@Path.Path] = @Path.HasPath::path_cap
  let raw : @Effect.Layer[@Effect.Provided[KeyValueStore], @ffi.Js, RIn] = @Effect.unsafe_layer_from_js(
    ffi_kvs_layer_fs(directory),
  )
  raw.map_error(fn(e) {
    @FileSystem.PlatformError(
      reason=@FileSystem.Unknown,
      operation="KeyValueStore.layerFileSystem",
      path=Some(directory),
      message=@ffi.ffi_error_message(e),
    )
  })
}

// ---- SchemaStore ----------------------------------------------------------------

///|
/// Typed JSON-backed view of a `KeyValueStore` (`KeyValueStore.SchemaStore<T>`).
#external
pub type SchemaStore[T]

///|
pub fn[T, Enc] KeyValueStore::to_schema_store(
  self : KeyValueStore,
  schema : @Schema.Schema[T, Enc],
) -> SchemaStore[T] {
  ffi_kvs_to_schema_store(@ffi.js(self), @ffi.js(schema)).cast()
}

///|
pub fn[T, R] SchemaStore::get(
  self : SchemaStore[T],
  key : String,
) -> @Effect.Effect[T?, Error, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(
      @ffi.ffi_map_error(
        ffi_schema_store_get(@ffi.js(self), key),
        decode_kvs_or_schema_error,
      ),
      fn(o) {
        let out : T? = if @ffi.ffi_option_is_some(o) {
          Some(@ffi.ffi_option_value(o).cast())
        } else {
          None
        }
        @ffi.js(out)
      },
    ),
  )
}

///|
pub fn[T, R] SchemaStore::set(
  self : SchemaStore[T],
  key : String,
  value : T,
) -> @Effect.Effect[Unit, Error, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(
      @ffi.ffi_map_error(
        ffi_schema_store_set(@ffi.js(self), key, @ffi.js(value)),
        decode_kvs_or_schema_error,
      ),
      fn(_) { @ffi.js(()) },
    ),
  )
}

///|
pub fn[T, R] SchemaStore::remove(
  self : SchemaStore[T],
  key : String,
) -> @Effect.Effect[Unit, KeyValueStoreError, R] {
  lift_unit(ffi_schema_store_remove(@ffi.js(self), key))
}

///|
pub fn[T, R] SchemaStore::has(
  self : SchemaStore[T],
  key : String,
) -> @Effect.Effect[Bool, KeyValueStoreError, R] {
  lift(ffi_schema_store_has(@ffi.js(self), key))
}

// ---- CircuitBreaker -------------------------------------------------------------

///|
#external
pub type CircuitBreaker

///|
pub impl @Effect.ServiceTag for CircuitBreaker with fn service_id() {
  "~effect/persistence/CircuitBreaker"
}

///|
pub extend CircuitBreaker with @Effect.ServiceTag::{service_id}

///|
pub(open) trait HasCircuitBreaker {
  fn circuit_breaker_cap(Self) -> @Effect.Provided[CircuitBreaker]
}

///|
pub impl HasCircuitBreaker for @Effect.Provided[CircuitBreaker] with fn circuit_breaker_cap(
  self,
) {
  self
}

///|
pub fn[E, R : HasCircuitBreaker] circuit_breaker() -> @Effect.Effect[
  CircuitBreaker,
  E,
  R,
] {
  @Effect.service(HasCircuitBreaker::circuit_breaker_cap)
}

///|
#external
pub type CircuitBreakerStore

///|
pub impl @Effect.ServiceTag for CircuitBreakerStore with fn service_id() {
  "~effect/persistence/CircuitBreaker/CircuitBreakerStore"
}

///|
pub extend CircuitBreakerStore with @Effect.ServiceTag::{service_id}

///|
pub(open) trait HasCircuitBreakerStore {
  fn circuit_breaker_store_cap(Self) -> @Effect.Provided[CircuitBreakerStore]
}

///|
pub impl HasCircuitBreakerStore for @Effect.Provided[CircuitBreakerStore] with fn circuit_breaker_store_cap(
  self,
) {
  self
}

///|
#external
pub type TripPolicy

///|
pub fn TripPolicy::consecutive(failures : Int32) -> TripPolicy {
  ffi_cb_consecutive(failures).cast()
}

///|
pub fn TripPolicy::rate(
  threshold~ : Double = 0.5,
  size~ : Int32 = 100,
  minimum_calls~ : Int32 = 100,
) -> TripPolicy {
  ffi_cb_rate(ffi_cb_rate_opts(threshold, size, minimum_calls)).cast()
}

///|
#derive(Eq, Debug)
pub(all) enum BreakerState {
  Closed
  Open
  HalfOpen
}

///|
pub extend BreakerState with Eq::{equal, not_equal}

///|
pub extend BreakerState with Debug::{to_repr}

///|
pub impl Show for BreakerState with fn output(self, logger) {
  let s = match self {
    Closed => "Closed"
    Open => "Open"
    HalfOpen => "HalfOpen"
  }
  logger.write_string(s)
}

///|
pub extend BreakerState with Show::{to_string, output}

///|
fn BreakerState::from_tag(tag : String) -> BreakerState {
  match tag {
    "Open" => Open
    "HalfOpen" => HalfOpen
    _ => Closed
  }
}

///|
pub(all) suberror CircuitBreakerError {
  CircuitOpen(key~ : String, message~ : String)
  CircuitHalfOpen(key~ : String, message~ : String)
  CircuitStoreFailure(message~ : String)
}

///|
pub impl Show for CircuitBreakerError with fn output(self, logger) {
  match self {
    CircuitOpen(message~, ..)
    | CircuitHalfOpen(message~, ..)
    | CircuitStoreFailure(message~) => logger.write_string(message)
  }
}

///|
pub extend CircuitBreakerError with Show::{to_string, output}

///|
fn decode_cb_error(e : @ffi.Js) -> CircuitBreakerError {
  let msg = @ffi.ffi_error_message(e)
  let reason = @ffi.ffi_get(e, "reason")
  let key : String = if @ffi.ffi_is_undefined(reason) {
    ""
  } else {
    let k = @ffi.ffi_get(reason, "key")
    if @ffi.ffi_is_undefined(k) {
      ""
    } else {
      k.cast()
    }
  }
  match ffi_cb_reason_tag(e) {
    "CircuitOpen" => CircuitOpen(key~, message=msg)
    "CircuitHalfOpen" => CircuitHalfOpen(key~, message=msg)
    _ => CircuitStoreFailure(message=msg)
  }
}

///|
pub fn[R] CircuitBreaker::state(
  self : CircuitBreaker,
  key : String,
) -> @Effect.Effect[BreakerState, CircuitBreakerError, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(
      @ffi.ffi_map_error(ffi_cb_state(@ffi.js(self), key), fn(e) {
        @ffi.js(decode_cb_error(e))
      }),
      fn(st) {
        let tag : String = @ffi.ffi_get(st, "_tag").cast()
        @ffi.js(BreakerState::from_tag(tag))
      },
    ),
  )
}

///|
/// Execute an effect whose error type is `CircuitBreakerError` under `self`.
pub fn[A, R] CircuitBreaker::execute(
  self : CircuitBreaker,
  effect : @Effect.Effect[A, CircuitBreakerError, R],
  key~ : String,
) -> @Effect.Effect[A, CircuitBreakerError, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map_error(ffi_cb_execute(@ffi.js(self), @ffi.js(effect), key), fn(
      e,
    ) {
      if ffi_is_cb_error(e) {
        @ffi.js(decode_cb_error(e))
      } else {
        e
      }
    }),
  )
}

///|
/// Execute any `E : Error` effect under `self`, widening the combined failure
/// channel `E | CircuitBreakerError` to open `Error`.
pub fn[A, E : Error, R] CircuitBreaker::execute_widen(
  self : CircuitBreaker,
  effect : @Effect.Effect[A, E, R],
  key~ : String,
) -> @Effect.Effect[A, Error, R] {
  let widened = effect.widen()
  @Effect.unsafe_from_js(
    @ffi.ffi_map_error(ffi_cb_execute(@ffi.js(self), @ffi.js(widened), key), fn(
      e,
    ) {
      if ffi_is_cb_error(e) {
        let err : Error = decode_cb_error(e)
        @ffi.js(err)
      } else {
        e
      }
    }),
  )
}

///|
/// Stream of `(key, from_state, to_state)` transitions emitted by `self`.
pub fn[E, R] CircuitBreaker::transitions(
  self : CircuitBreaker,
) -> @Stream.Stream[(String, BreakerState, BreakerState), E, R] {
  @Stream.unsafe_from_js(
    @ffi.ffi_stream_map(ffi_cb_transitions(@ffi.js(self)), fn(tr) {
      let key : String = @ffi.ffi_get(tr, "key").cast()
      let from_tag : String = @ffi.ffi_get(@ffi.ffi_get(tr, "from"), "_tag").cast()
      let to_tag : String = @ffi.ffi_get(@ffi.ffi_get(tr, "to"), "_tag").cast()
      let tup : (String, BreakerState, BreakerState) = (
        key,
        BreakerState::from_tag(from_tag),
        BreakerState::from_tag(to_tag),
      )
      @ffi.js(tup)
    }),
  )
}

///|
pub fn[E, RIn] CircuitBreaker::memory_store_layer() -> @Effect.Layer[
  @Effect.Provided[CircuitBreakerStore],
  E,
  RIn,
] {
  @Effect.unsafe_layer_from_js(ffi_cb_layer_store_memory())
}

///|
pub fn[E, RIn : HasCircuitBreakerStore] CircuitBreaker::layer(
  trip_policy~ : TripPolicy,
  open_millis~ : Int32,
) -> @Effect.Layer[@Effect.Provided[CircuitBreaker], E, RIn] {
  let _cap : (RIn) -> @Effect.Provided[CircuitBreakerStore] = HasCircuitBreakerStore::circuit_breaker_store_cap
  @Effect.unsafe_layer_from_js(
    ffi_cb_layer(ffi_cb_layer_opts(@ffi.js(trip_policy), open_millis)),
  )
}

///|
priv struct CbStoreOnly {
  store : @Effect.Provided[CircuitBreakerStore]
}

///|
impl HasCircuitBreakerStore for CbStoreOnly with fn circuit_breaker_store_cap(
  self,
) {
  self.store
}

///|
/// Ready-to-use in-memory `CircuitBreaker` layer (`CircuitBreaker.layer` + `layerStoreMemory`).
pub fn[E, RIn] CircuitBreaker::memory_layer(
  trip_policy~ : TripPolicy,
  open_millis~ : Int32,
) -> @Effect.Layer[@Effect.Provided[CircuitBreaker], E, RIn] {
  let store = CircuitBreaker::memory_store_layer().prove(fn(store) {
    CbStoreOnly::{ store, }
  })
  let cb : @Effect.Layer[@Effect.Provided[CircuitBreaker], E, CbStoreOnly] = CircuitBreaker::layer(
    trip_policy~,
    open_millis~,
  )
  cb.provide(store)
}

// ---- RateLimiter ----------------------------------------------------------------

///|
#external
pub type RateLimiter

///|
pub impl @Effect.ServiceTag for RateLimiter with fn service_id() {
  "~effect/persistence/RateLimiter"
}

///|
pub extend RateLimiter with @Effect.ServiceTag::{service_id}

///|
pub(open) trait HasRateLimiter {
  fn rate_limiter_cap(Self) -> @Effect.Provided[RateLimiter]
}

///|
pub impl HasRateLimiter for @Effect.Provided[RateLimiter] with fn rate_limiter_cap(
  self,
) {
  self
}

///|
pub fn[E, R : HasRateLimiter] rate_limiter() -> @Effect.Effect[
  RateLimiter,
  E,
  R,
] {
  @Effect.service(HasRateLimiter::rate_limiter_cap)
}

///|
pub(all) struct ConsumeResult {
  delay_ms : Double
  limit : Int32
  remaining : Int32
  reset_after_ms : Double
}

///|
pub(all) suberror RateLimiterError {
  RateLimitExceeded(
    key~ : String,
    limit~ : Int32,
    retry_after_ms~ : Double,
    message~ : String
  )
  RateLimitStoreFailure(message~ : String)
}

///|
pub impl Show for RateLimiterError with fn output(self, logger) {
  match self {
    RateLimitExceeded(message~, ..) | RateLimitStoreFailure(message~) =>
      logger.write_string(message)
  }
}

///|
pub extend RateLimiterError with Show::{to_string, output}

///|
fn decode_rl_error(e : @ffi.Js) -> @ffi.Js {
  let msg = @ffi.ffi_error_message(e)
  let reason = @ffi.ffi_get(e, "reason")
  if !@ffi.ffi_is_undefined(reason) &&
    @ffi.ffi_get(reason, "_tag").cast() == "RateLimitExceeded" {
    let key : String = @ffi.ffi_get(reason, "key").cast()
    let lim : Double = @ffi.ffi_get(reason, "limit").cast()
    let retry_ms = @ffi.ffi_duration_millis(@ffi.ffi_get(reason, "retryAfter"))
    @ffi.js(
      RateLimitExceeded(
        key~,
        limit=lim.to_int(),
        retry_after_ms=retry_ms,
        message=msg,
      ),
    )
  } else {
    @ffi.js(RateLimitStoreFailure(message=msg))
  }
}

///|
fn decode_consume_result(r : @ffi.Js) -> ConsumeResult {
  let lim : Double = @ffi.ffi_get(r, "limit").cast()
  let rem : Double = @ffi.ffi_get(r, "remaining").cast()
  {
    delay_ms: @ffi.ffi_duration_millis(@ffi.ffi_get(r, "delay")),
    limit: lim.to_int(),
    remaining: rem.to_int(),
    reset_after_ms: @ffi.ffi_duration_millis(@ffi.ffi_get(r, "resetAfter")),
  }
}

///|
pub fn[R] RateLimiter::consume(
  self : RateLimiter,
  key~ : String,
  limit~ : Int32,
  window_millis~ : Int32,
  tokens~ : Int32 = 1,
  token_bucket~ : Bool = false,
  delay_on_exceeded~ : Bool = false,
) -> @Effect.Effect[ConsumeResult, RateLimiterError, R] {
  let alg = if token_bucket { "token-bucket" } else { "fixed-window" }
  let mode = if delay_on_exceeded { "delay" } else { "fail" }
  @Effect.unsafe_from_js(
    @ffi.ffi_map(
      @ffi.ffi_map_error(
        ffi_rl_consume(
          @ffi.js(self),
          key,
          limit,
          window_millis,
          tokens,
          alg,
          mode,
        ),
        decode_rl_error,
      ),
      fn(r) { @ffi.js(decode_consume_result(r)) },
    ),
  )
}

///|
pub fn[R] RateLimiter::sleep(
  self : RateLimiter,
  key~ : String,
  limit~ : Int32,
  window_millis~ : Int32,
  tokens~ : Int32 = 1,
  token_bucket~ : Bool = false,
) -> @Effect.Effect[ConsumeResult, RateLimiterError, R] {
  let alg = if token_bucket { "token-bucket" } else { "fixed-window" }
  @Effect.unsafe_from_js(
    @ffi.ffi_map(
      @ffi.ffi_map_error(
        ffi_rl_sleep(
          @ffi.js(self),
          ffi_rl_sleep_opts(key, limit, window_millis, tokens, alg),
        ),
        decode_rl_error,
      ),
      fn(r) { @ffi.js(decode_consume_result(r)) },
    ),
  )
}

///|
/// Load `RateLimiter.layer` backed by `RateLimiter.layerStoreMemory` (module
/// constants loaded via `Layer::unsafe_from_promise`).
pub fn[E, RIn] RateLimiter::memory_layer_async() -> @Effect.Layer[
  @Effect.Provided[RateLimiter],
  E,
  RIn,
] {
  @Effect.Layer::unsafe_from_promise(ffi_rl_import_memory_layer)
}

// ---- Reactive KVS Atom ----------------------------------------------------------

///|
/// Writable atom persisted through the `KeyValueStore` of `runtime` (`Atom.kvs`).
pub fn[T, Enc, E, R : HasKeyValueStore] kvs_atom(
  runtime : @Atom.AtomRuntime[R, E],
  key~ : String,
  schema~ : @Schema.Schema[T, Enc],
  default_value~ : () -> T,
) -> @Atom.Atom[T, T] {
  let _cap : (R) -> @Effect.Provided[KeyValueStore] = HasKeyValueStore::key_value_store_cap
  ffi_atom_kvs(
    ffi_atom_kvs_options(@ffi.js(runtime), key, @ffi.js(schema), fn() {
      @ffi.js(default_value())
    }),
  ).cast()
}
