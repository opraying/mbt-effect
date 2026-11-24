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
/// - **Extension**: MoonBit `suberror` / standard trait accessor helper.
pub fn KeyValueStoreError::method_(self : KeyValueStoreError) -> String {
  let KeyValueStoreError(method_~, ..) = self
  method_
}

///|
/// - **Extension**: MoonBit `suberror` / standard trait accessor helper.
pub fn KeyValueStoreError::key(self : KeyValueStoreError) -> String? {
  let KeyValueStoreError(key~, ..) = self
  key
}

///|
/// - **Extension**: MoonBit `suberror` / standard trait accessor helper.
pub fn KeyValueStoreError::message(self : KeyValueStoreError) -> String {
  let KeyValueStoreError(message~, ..) = self
  message
}

///|
fn decode_kvs_error_val(e : @ffi.Js) -> KeyValueStoreError {
  if @ffi.ffi_is_mbt_error(e) {
    return e.cast()
  }
  KeyValueStoreError(
    method_=ffi_kvs_err_method(e),
    key=ffi_kvs_err_key(e),
    message=@ffi.ffi_error_message(e),
  )
}

///|
/// Full-fidelity decoder from a raw upstream `KeyValueStoreError` into MoonBit
/// `KeyValueStoreError` (preserving `method_` and `key`).
///
/// - **Extension**: MoonBit `suberror` raw error decoder in `opraying/effect/Persistence`.
pub fn KeyValueStoreError::from_raw(
  raw : @Effect.RawError,
) -> KeyValueStoreError {
  decode_kvs_error_val(@ffi.js(raw))
}

///|
fn decode_kvs_error(e : @ffi.Js) -> @ffi.Js {
  if @ffi.ffi_is_mbt_error(e) {
    e
  } else {
    @ffi.js(decode_kvs_error_val(e))
  }
}

///|
fn[A, R] lift(effect : @ffi.Js) -> @Effect.Effect[A, KeyValueStoreError, R] {
  @Effect.unsafe_from_js(@ffi.ffi_map_error(effect, decode_kvs_error))
}

///|
fn[R] lift_unit(
  effect : @ffi.Js,
) -> @Effect.Effect[Unit, KeyValueStoreError, R] {
  lift(@ffi.ffi_map(effect, fn(_) { @ffi.js(()) }))
}

///|
fn decode_kvs_or_schema_error(e : @ffi.Js) -> @ffi.Js {
  if @ffi.ffi_is_mbt_error(e) {
    return e
  }
  match @ffi.ffi_error_tag(e) {
    Some("KeyValueStoreError") => decode_kvs_error(e)
    _ => @ffi.js(@Schema.SchemaError(message=@ffi.ffi_error_message(e)))
  }
}

///|
/// - **Upstream**: `effect/persistence/KeyValueStore.KeyValueStore.set`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/persistence/KeyValueStore#KeyValueStore
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/persistence/KeyValueStore.ts#L55
pub fn[R] KeyValueStore::set(
  self : KeyValueStore,
  key : String,
  value : String,
) -> @Effect.Effect[Unit, KeyValueStoreError, R] {
  lift_unit(ffi_kvs_set(@ffi.js(self), key, @ffi.js(value)))
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Persistence`.
pub fn[R] KeyValueStore::set_bytes(
  self : KeyValueStore,
  key : String,
  value : Bytes,
) -> @Effect.Effect[Unit, KeyValueStoreError, R] {
  lift_unit(ffi_kvs_set(@ffi.js(self), key, @ffi.js(value)))
}

///|
/// - **Upstream**: `effect/persistence/KeyValueStore.KeyValueStore.modify`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/persistence/KeyValueStore#KeyValueStore
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/persistence/KeyValueStore.ts#L85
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
///
/// - **Upstream**: `effect/persistence/KeyValueStore.prefix`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/persistence/KeyValueStore#prefix
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/persistence/KeyValueStore.ts#L344
pub fn KeyValueStore::prefix(
  self : KeyValueStore,
  pfx : String,
) -> KeyValueStore {
  ffi_kvs_prefix(@ffi.js(self), pfx).cast()
}

///|
/// Synchronous in-memory `KeyValueStore` layer (each build gets an isolated `Map`).
///
/// - **Upstream**: `effect/persistence/KeyValueStore.layerMemory`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/persistence/KeyValueStore#layerMemory
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/persistence/KeyValueStore.ts#L406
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
///
/// - **Upstream**: `effect/persistence/KeyValueStore.layerFileSystem`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/persistence/KeyValueStore#layerFileSystem
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/persistence/KeyValueStore.ts#L451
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
/// - **Upstream**: `effect/persistence/KeyValueStore.toSchemaStore`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/persistence/KeyValueStore#toSchemaStore
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/persistence/KeyValueStore.ts#L960
pub fn[T, Enc] KeyValueStore::to_schema_store(
  self : KeyValueStore,
  schema : @Schema.Schema[T, Enc],
) -> SchemaStore[T] {
  ffi_kvs_to_schema_store(@ffi.js(self), @ffi.js(schema)).cast()
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Persistence`.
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
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Persistence`.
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
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Persistence`.
pub fn[T, R] SchemaStore::remove(
  self : SchemaStore[T],
  key : String,
) -> @Effect.Effect[Unit, KeyValueStoreError, R] {
  lift_unit(ffi_schema_store_remove(@ffi.js(self), key))
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Persistence`.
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
/// - **Upstream**: `effect/persistence/CircuitBreaker.CircuitBreaker`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/persistence/CircuitBreaker#CircuitBreaker
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/persistence/CircuitBreaker.ts#L381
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
/// - **Upstream**: `effect/persistence/CircuitBreaker.consecutive`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/persistence/CircuitBreaker#consecutive
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/persistence/CircuitBreaker.ts#L688
pub fn TripPolicy::consecutive(failures : Int32) -> TripPolicy {
  ffi_cb_consecutive(failures).cast()
}

///|
/// - **Upstream**: `effect/persistence/CircuitBreaker.rate`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/persistence/CircuitBreaker#rate
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/persistence/CircuitBreaker.ts#L715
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
  if @ffi.ffi_is_mbt_error(e) {
    return e.cast()
  }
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
/// Full-fidelity decoder from a raw upstream `CircuitBreakerError` into MoonBit
/// `CircuitBreakerError` (preserving `key` and variant).
///
/// - **Extension**: MoonBit `suberror` raw error decoder in `opraying/effect/Persistence`.
pub fn CircuitBreakerError::from_raw(
  raw : @Effect.RawError,
) -> CircuitBreakerError {
  decode_cb_error(@ffi.js(raw))
}

///|
/// - **Upstream**: `effect/persistence/CircuitBreaker.CircuitBreaker.state`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/persistence/CircuitBreaker#CircuitBreaker
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/persistence/CircuitBreaker.ts#L400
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
///
/// - **Upstream**: `effect/persistence/CircuitBreaker.CircuitBreaker.execute`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/persistence/CircuitBreaker#CircuitBreaker
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/persistence/CircuitBreaker.ts#L384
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
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Persistence`.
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
///
/// - **Upstream**: `effect/persistence/CircuitBreaker.CircuitBreaker.transitions`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/persistence/CircuitBreaker#CircuitBreaker
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/persistence/CircuitBreaker.ts#L402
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
/// - **Upstream**: `effect/persistence/CircuitBreaker.layerStoreMemory`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/persistence/CircuitBreaker#layerStoreMemory
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/persistence/CircuitBreaker.ts#L1119
pub fn[E, RIn] CircuitBreaker::memory_store_layer() -> @Effect.Layer[
  @Effect.Provided[CircuitBreakerStore],
  E,
  RIn,
] {
  @Effect.unsafe_layer_from_js(ffi_cb_layer_store_memory())
}

///|
/// - **Upstream**: `effect/persistence/CircuitBreaker.layer`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/persistence/CircuitBreaker#layer
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/persistence/CircuitBreaker.ts#L597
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
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Persistence`.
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
/// - **Upstream**: `effect/persistence/RateLimiter.RateLimiter`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/persistence/RateLimiter#RateLimiter
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/persistence/RateLimiter.ts#L52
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
fn decode_rl_error_val(e : @ffi.Js) -> RateLimiterError {
  if @ffi.ffi_is_mbt_error(e) {
    return e.cast()
  }
  let msg = @ffi.ffi_error_message(e)
  let reason = @ffi.ffi_get(e, "reason")
  if !@ffi.ffi_is_undefined(reason) &&
    @ffi.ffi_get(reason, "_tag").cast() == "RateLimitExceeded" {
    let key : String = @ffi.ffi_get(reason, "key").cast()
    let lim : Double = @ffi.ffi_get(reason, "limit").cast()
    let retry_ms = @ffi.ffi_duration_millis(@ffi.ffi_get(reason, "retryAfter"))
    RateLimitExceeded(
      key~,
      limit=lim.to_int(),
      retry_after_ms=retry_ms,
      message=msg,
    )
  } else {
    RateLimitStoreFailure(message=msg)
  }
}

///|
/// Full-fidelity decoder from a raw upstream `RateLimiterError` into MoonBit
/// `RateLimiterError` (preserving `RateLimitExceeded` fields).
///
/// - **Extension**: MoonBit `suberror` raw error decoder in `opraying/effect/Persistence`.
pub fn RateLimiterError::from_raw(
  raw : @Effect.RawError,
) -> RateLimiterError {
  decode_rl_error_val(@ffi.js(raw))
}

///|
fn decode_rl_error(e : @ffi.Js) -> @ffi.Js {
  if @ffi.ffi_is_mbt_error(e) {
    e
  } else {
    @ffi.js(decode_rl_error_val(e))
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
/// - **Upstream**: `effect/persistence/RateLimiter.RateLimiter.consume`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/persistence/RateLimiter#RateLimiter
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/persistence/RateLimiter.ts#L55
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
/// - **Upstream**: `effect/persistence/RateLimiter.sleep`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/persistence/RateLimiter#sleep
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/persistence/RateLimiter.ts#L330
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
///
/// - **Upstream**: `effect/persistence/RateLimiter.layerStoreMemory`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/persistence/RateLimiter#layerStoreMemory
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/persistence/RateLimiter.ts#L1002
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
///
/// - **Upstream**: `effect/reactivity/Atom.kvs`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/reactivity/Atom#kvs
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/reactivity/Atom.ts#L2844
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
