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
let kvs_err_sample : KeyValueStoreError = KeyValueStoreError(
  method_="",
  key=None,
  message="",
)

///|
fn is_mbt_kvs_error(e : @ffi.Js) -> Bool {
  @ffi.ffi_same_proto(e, @ffi.js(kvs_err_sample))
}

///|
fn decode_kvs_error_val(e : @ffi.Js) -> KeyValueStoreError {
  if is_mbt_kvs_error(e) {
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
  @ffi.js(decode_kvs_error_val(e))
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
  if is_mbt_kvs_error(e) {
    return e
  }
  if @ffi.ffi_is_mbt_error(e) {
    return e
  }
  match @ffi.ffi_error_tag(e) {
    Some("KeyValueStoreError") => decode_kvs_error(e)
    _ => @ffi.js(@Schema.SchemaError::from_raw(e.cast()))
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
  let raw : @Effect.Layer[
    @Effect.Provided[KeyValueStore],
    @Effect.RawError,
    RIn,
  ] = @Effect.unsafe_layer_from_js(ffi_kvs_layer_fs(directory))
  raw.map_error(@FileSystem.PlatformError::from_raw)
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

///|
/// Update the decoded value at `key` in-place if present, returning the new
/// value (`SchemaStore.modify`).
///
/// - **Extension**: Typed `SchemaStore.modify` helper in `opraying/effect/Persistence`.
pub fn[T, R] SchemaStore::modify(
  self : SchemaStore[T],
  key : String,
  f : (T) -> T,
) -> @Effect.Effect[T?, Error, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(
      @ffi.ffi_map_error(
        ffi_schema_store_modify(@ffi.js(self), key, fn(v) {
          @ffi.js(f(v.cast()))
        }),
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
/// Snapshot of all keys stored in `self` (`SchemaStore.keys`).
///
/// - **Extension**: Typed `SchemaStore.keys` helper in `opraying/effect/Persistence`.
pub fn[T, R] SchemaStore::keys(
  self : SchemaStore[T],
) -> @Effect.Effect[Array[String], KeyValueStoreError, R] {
  lift(
    @ffi.ffi_map(ffi_schema_store_keys(@ffi.js(self)), fn(v) {
      let arr : FixedArray[String] = v.cast()
      @ffi.js(Array::from_fixed_array(arr))
    }),
  )
}

///|
/// Number of entries currently stored in `self` (`SchemaStore.size`).
///
/// - **Extension**: Typed `SchemaStore.size` helper in `opraying/effect/Persistence`.
pub fn[T, R] SchemaStore::size(
  self : SchemaStore[T],
) -> @Effect.Effect[Int32, KeyValueStoreError, R] {
  lift(
    @ffi.ffi_map(ffi_schema_store_size(@ffi.js(self)), fn(v) {
      @ffi.js(@ffi.ffi_to_int32(v))
    }),
  )
}

///|
/// Remove all entries from `self` (`SchemaStore.clear`).
///
/// - **Extension**: Typed `SchemaStore.clear` helper in `opraying/effect/Persistence`.
pub fn[T, R] SchemaStore::clear(
  self : SchemaStore[T],
) -> @Effect.Effect[Unit, KeyValueStoreError, R] {
  lift_unit(ffi_schema_store_clear(@ffi.js(self)))
}

///|
/// Whether `self` contains zero entries (`SchemaStore.isEmpty`).
///
/// - **Extension**: Typed `SchemaStore.isEmpty` helper in `opraying/effect/Persistence`.
pub fn[T, R] SchemaStore::is_empty(
  self : SchemaStore[T],
) -> @Effect.Effect[Bool, KeyValueStoreError, R] {
  lift(
    @ffi.ffi_map(ffi_schema_store_is_empty(@ffi.js(self)), fn(v) {
      @ffi.js(@ffi.ffi_to_bool(v))
    }),
  )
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
  "effect/persistence/CircuitBreaker/CircuitBreakerStore"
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
let cb_err_sample_open : CircuitBreakerError = CircuitOpen(key="", message="")

///|
let cb_err_sample_half : CircuitBreakerError = CircuitHalfOpen(
  key="",
  message="",
)

///|
let cb_err_sample_store : CircuitBreakerError = CircuitStoreFailure(message="")

///|
fn is_mbt_cb_error(e : @ffi.Js) -> Bool {
  @ffi.ffi_same_proto(e, @ffi.js(cb_err_sample_open)) ||
  @ffi.ffi_same_proto(e, @ffi.js(cb_err_sample_half)) ||
  @ffi.ffi_same_proto(e, @ffi.js(cb_err_sample_store))
}

///|
fn decode_cb_error(e : @ffi.Js) -> CircuitBreakerError {
  if is_mbt_cb_error(e) {
    return e.cast()
  }
  let msg = @ffi.ffi_error_message(e)
  let key = ffi_cb_reason_key(e)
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
    message~ : String,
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
let rl_err_sample_exceeded : RateLimiterError = RateLimitExceeded(
  key="",
  limit=0,
  retry_after_ms=0.0,
  message="",
)

///|
let rl_err_sample_store : RateLimiterError = RateLimitStoreFailure(message="")

///|
fn is_mbt_rl_error(e : @ffi.Js) -> Bool {
  @ffi.ffi_same_proto(e, @ffi.js(rl_err_sample_exceeded)) ||
  @ffi.ffi_same_proto(e, @ffi.js(rl_err_sample_store))
}

///|
fn decode_rl_error_val(e : @ffi.Js) -> RateLimiterError {
  if is_mbt_rl_error(e) {
    return e.cast()
  }
  let msg = @ffi.ffi_error_message(e)
  if ffi_rl_is_exceeded(e) {
    let key = ffi_rl_reason_key(e)
    let lim = @ffi.ffi_to_int32(ffi_rl_reason_limit(e))
    let retry_ms = ffi_rl_reason_retry_ms(e, @ffi.ffi_duration_millis)
    RateLimitExceeded(key~, limit=lim, retry_after_ms=retry_ms, message=msg)
  } else {
    RateLimitStoreFailure(message=msg)
  }
}

///|
/// Full-fidelity decoder from a raw upstream `RateLimiterError` into MoonBit
/// `RateLimiterError` (preserving `RateLimitExceeded` fields).
///
/// - **Extension**: MoonBit `suberror` raw error decoder in `opraying/effect/Persistence`.
pub fn RateLimiterError::from_raw(raw : @Effect.RawError) -> RateLimiterError {
  decode_rl_error_val(@ffi.js(raw))
}

///|
fn decode_rl_error(e : @ffi.Js) -> @ffi.Js {
  @ffi.js(decode_rl_error_val(e))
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
/// Consume tokens from the adaptive rate-limiter state for `key`
/// (`RateLimiter.adaptiveConsume`).
///
/// - **Extension**: Adaptive rate-limit consume helper on `RateLimiter` in `opraying/effect/Persistence`.
pub fn[R] RateLimiter::adaptive_consume(
  self : RateLimiter,
  key~ : String,
  tokens~ : Int32 = 1,
  fallback_limit~ : Int32,
  fallback_window_millis~ : Int32,
) -> @Effect.Effect[AdaptiveConsumeResult, RateLimiterError, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map_error(
      ffi_rl_adaptive_consume(
        @ffi.js(self),
        key,
        tokens,
        fallback_limit,
        @ffi.ffi_duration_from_millis(fallback_window_millis.to_double()),
      ),
      decode_rl_error,
    ),
  )
}

///|
/// Report HTTP response feedback to update the adaptive rate-limiter state
/// (`RateLimiter.adaptiveFeedback`).
///
/// - **Extension**: Adaptive rate-limit feedback helper on `RateLimiter` in `opraying/effect/Persistence`.
pub fn[R] RateLimiter::adaptive_feedback(
  self : RateLimiter,
  key~ : String,
  epoch~ : Double,
  tokens~ : Int32 = 1,
  status~ : Int32,
  retry_after_millis? : Int32,
) -> @Effect.Effect[Unit, RateLimiterError, R] {
  let retry_js = match retry_after_millis {
    Some(ms) => @ffi.ffi_duration_from_millis(ms.to_double())
    None => @ffi.ffi_undefined()
  }
  @Effect.unsafe_from_js(
    @ffi.ffi_map(
      @ffi.ffi_map_error(
        ffi_rl_adaptive_feedback(
          @ffi.js(self),
          key,
          epoch,
          tokens,
          status,
          retry_js,
        ),
        decode_rl_error,
      ),
      fn(_) { @ffi.js(()) },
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

// ---- PersistedQueue -------------------------------------------------------------

///|
/// Typed persistent queue handle (`effect/persistence/PersistedQueue.PersistedQueue<T>`).
#external
pub type PersistedQueue[T]

///|
fn decode_pq_or_schema_error(e : @ffi.Js) -> @ffi.Js {
  if @ffi.ffi_is_mbt_error(e) {
    return e
  }
  match @ffi.ffi_error_tag(e) {
    Some("SchemaError") => @ffi.js(@Schema.SchemaError::from_raw(e.cast()))
    _ => @ffi.js(@Effect.UpstreamError::from_raw(e.cast()))
  }
}

///|
/// Ready-to-use in-memory `PersistedQueueFactory` layer
/// (`PersistedQueue.layer` provided with `PersistedQueue.layerStoreMemory`).
///
/// - **Extension**: In-memory `PersistedQueueFactory` layer in `opraying/effect/Persistence`.
pub fn[E, RIn] PersistedQueue::memory_layer() -> @Effect.Layer[
  @Effect.Provided[PersistedQueueFactory],
  E,
  RIn,
] {
  @Effect.Layer::unsafe_from_promise(ffi_pq_import_memory_layer)
}

///|
/// Construct a named schema-typed `PersistedQueue[T]` using the
/// `PersistedQueueFactory` service in `R`.
///
/// - **Extension**: Schema-typed `PersistedQueue.make` constructor in `opraying/effect/Persistence`.
pub fn[T, Enc, E, R : HasPersistedQueueFactory] PersistedQueue::make(
  name~ : String,
  schema~ : @Schema.Schema[T, Enc],
  max_attempts? : Int32,
) -> @Effect.Effect[PersistedQueue[T], E, R] {
  persisted_queue_factory().flat_map(fn(factory) {
    @Effect.unsafe_from_js(
      ffi_pq_factory_make(@ffi.js(factory), name, @ffi.js(schema), max_attempts),
    )
  })
}

///|
/// Enqueue `value` into `self`, returning the assigned element ID.
///
/// - **Extension**: Typed `PersistedQueue.offer` helper in `opraying/effect/Persistence`.
pub fn[T, R] PersistedQueue::offer(
  self : PersistedQueue[T],
  value : T,
  id? : String,
  delay_millis? : Int32,
  deduplicate? : String,
) -> @Effect.Effect[String, Error, R] {
  let delay_js = match delay_millis {
    Some(ms) => @ffi.ffi_duration_from_millis(ms.to_double())
    None => @ffi.ffi_undefined()
  }
  @Effect.unsafe_from_js(
    @ffi.ffi_map_error(
      ffi_pq_offer(@ffi.js(self), @ffi.js(value), id, delay_js, deduplicate),
      decode_pq_or_schema_error,
    ),
  )
}

///|
/// Take one element from `self` and process it with a pure handler
/// `(value, id, attempts) -> Effect[A, E, NoEnv]`.
///
/// - **Extension**: Typed `PersistedQueue.take` helper in `opraying/effect/Persistence`.
pub fn[T, A, E : Error, R] PersistedQueue::take(
  self : PersistedQueue[T],
  handler : (T, String, Int32) -> @Effect.Effect[A, E, @Effect.NoEnv],
) -> @Effect.Effect[A, Error, R] {
  let _w : (@Effect.Effect[Unit, E, @Effect.NoEnv]) -> @Effect.Effect[
    Unit,
    Error,
    @Effect.NoEnv,
  ] = @Effect.Effect::widen
  ignore(_w)
  @Effect.unsafe_from_js(
    @ffi.ffi_map_error(
      ffi_pq_take(@ffi.js(self), fn(val, id, attempts) {
        @ffi.js(handler(val.cast(), id, @ffi.ffi_to_int32(attempts)))
      }),
      decode_pq_or_schema_error,
    ),
  )
}

///|
/// Take one element from `self` and process it with a service-ful handler
/// `(value, id, attempts) -> Effect[A, E, R]`.
///
/// - **Extension**: Service-ful `PersistedQueue.take` helper in `opraying/effect/Persistence`.
pub fn[T, A, E : Error, R] PersistedQueue::take_in(
  self : PersistedQueue[T],
  handler : (T, String, Int32) -> @Effect.Effect[A, E, R],
) -> @Effect.Effect[A, Error, R] {
  let _w : (@Effect.Effect[Unit, E, @Effect.NoEnv]) -> @Effect.Effect[
    Unit,
    Error,
    @Effect.NoEnv,
  ] = @Effect.Effect::widen
  ignore(_w)
  @Effect.unsafe_from_js(
    @ffi.ffi_map_error(
      ffi_pq_take(@ffi.js(self), fn(val, id, attempts) {
        @ffi.js(handler(val.cast(), id, @ffi.ffi_to_int32(attempts)))
      }),
      decode_pq_or_schema_error,
    ),
  )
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

///|
/// Resolve the user's home directory path (`UserDirectories.home`).
///
/// - **Upstream**: `effect/persistence/UserDirectories.UserDirectories.home`
pub fn[R] UserDirectories::home(
  self : UserDirectories,
) -> @Effect.Effect[String, @FileSystem.PlatformError, R] {
  @Effect.Effect::decode_error_raw(
    @Effect.unsafe_from_js(ffi_user_dirs_home(@ffi.js(self))),
    @FileSystem.PlatformError::from_raw,
  )
}

///|
/// Execute an arbitrary Redis command with string arguments and decode the reply
/// as `Json` (`Redis.send`).
///
/// - **Upstream**: `effect/persistence/Redis.Redis.send`
pub fn[R] Redis::send_strings(
  self : Redis,
  command : String,
  args : ArrayView[String],
) -> @Effect.Effect[Json, Error, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(
      @ffi.ffi_map_error(
        ffi_redis_send(@ffi.js(self), command, FixedArray::from_array(args)),
        fn(e) {
          let err : Error = @Effect.UpstreamError(
            tag=@ffi.ffi_error_tag(e).unwrap_or("RedisError"),
            reason=@ffi.ffi_reason_tag(e),
            message=@ffi.ffi_error_message(e),
            raw=e.cast(),
          )
          @ffi.js(err)
        },
      ),
      fn(raw) { @ffi.js(@ffi.ffi_js_to_json(raw)) },
    ),
  )
}

// ---- CircuitBreaker extra parity bindings ---------------------------------------

///|
/// Outcome recording a successful call (`effect/persistence/CircuitBreaker.success`).
///
/// - **Upstream**: `effect/persistence/CircuitBreaker.success`
pub fn Outcome::success() -> Outcome {
  ffi_cb_success().cast()
}

///|
/// Outcome recording nothing (`effect/persistence/CircuitBreaker.ignored`).
///
/// - **Upstream**: `effect/persistence/CircuitBreaker.ignored`
pub fn Outcome::ignored() -> Outcome {
  ffi_cb_ignored().cast()
}

///|
/// Typed union of reasons carried by `CircuitBreakerError`
/// (`effect/persistence/CircuitBreaker.CircuitBreakerErrorReason`).
pub(all) enum CircuitBreakerErrorReason {
  OpenReason(key~ : String, retry_after~ : @Effect.Duration)
  HalfOpenReason(key~ : String)
  StoreReason(message~ : String)
}

///|
pub impl Show for CircuitBreakerErrorReason with fn output(self, logger) {
  let s = match self {
    OpenReason(key~, ..) => "CircuitOpen(\{key})"
    HalfOpenReason(key~) => "CircuitHalfOpen(\{key})"
    StoreReason(message~) => "CircuitBreakerStoreError(\{message})"
  }
  logger.write_string(s)
}

///|
pub extend CircuitBreakerErrorReason with Show::{to_string, output}

///|
/// Decode a raw upstream `CircuitBreakerError` or reason object into
/// `CircuitBreakerErrorReason` (`effect/persistence/CircuitBreaker.CircuitBreakerErrorReason`).
///
/// - **Upstream**: `effect/persistence/CircuitBreaker.CircuitBreakerErrorReason`
pub fn CircuitBreakerErrorReason::from_raw(
  raw : @Effect.RawError,
) -> CircuitBreakerErrorReason {
  let js = @ffi.js(raw)
  if is_mbt_cb_error(js) {
    let cb_err : CircuitBreakerError = js.cast()
    return match cb_err {
      CircuitOpen(key~, ..) => OpenReason(key~, retry_after=@Effect.millis(0))
      CircuitHalfOpen(key~, ..) => HalfOpenReason(key~)
      CircuitStoreFailure(message~) => StoreReason(message~)
    }
  }
  let key = ffi_cb_unwrap_reason_key(js)
  match ffi_cb_unwrap_reason_tag(js) {
    "CircuitOpen" => {
      let ms = ffi_cb_unwrap_reason_retry_ms(js, @ffi.ffi_duration_millis)
      let dur : @Effect.Duration = @ffi.ffi_duration_from_millis(ms).cast()
      OpenReason(key~, retry_after=dur)
    }
    "CircuitHalfOpen" => HalfOpenReason(key~)
    _ => StoreReason(message=@ffi.ffi_error_message(js))
  }
}

///|
/// Construct a `CircuitBreakerError` representing an open circuit
/// (`effect/persistence/CircuitBreaker.CircuitOpen`).
///
/// - **Upstream**: `effect/persistence/CircuitBreaker.CircuitOpen`
pub fn CircuitBreakerError::open_error(
  key~ : String,
  retry_after~ : @Effect.Duration,
) -> CircuitBreakerError {
  let raw = ffi_cb_new_circuit_open(key, @ffi.js(retry_after))
  CircuitOpen(key~, message=@ffi.ffi_error_message(raw))
}

///|
/// Construct a `CircuitBreakerError` representing a contended half-open probe
/// (`effect/persistence/CircuitBreaker.CircuitHalfOpen`).
///
/// - **Upstream**: `effect/persistence/CircuitBreaker.CircuitHalfOpen`
pub fn CircuitBreakerError::half_open_error(
  key~ : String,
) -> CircuitBreakerError {
  let raw = ffi_cb_new_circuit_half_open(key)
  CircuitHalfOpen(key~, message=@ffi.ffi_error_message(raw))
}

///|
/// Construct a `CircuitBreakerError` representing a store backend failure
/// (`effect/persistence/CircuitBreaker.CircuitBreakerStoreError`).
///
/// - **Upstream**: `effect/persistence/CircuitBreaker.CircuitBreakerStoreError`
pub fn CircuitBreakerError::store_error(
  message~ : String,
) -> CircuitBreakerError {
  let raw = ffi_cb_new_store_error(message)
  CircuitStoreFailure(message=@ffi.ffi_error_message(raw))
}

///|
/// State transition returned by `CircuitBreakerStore::admit` or `record`.
pub(all) struct BreakerTransition {
  key : String
  from_state : BreakerState
  to_state : BreakerState
  retry_after : @Effect.Duration?
  consecutive_openings : Int32
}

///|
/// Admission ticket granted by `CircuitBreakerStore::admit`.
pub(all) struct CircuitAdmission {
  generation : Double
  probe : Bool
  consecutive_openings : Int32
  transition : BreakerTransition?
}

///|
fn decode_cb_transition(raw : @ffi.Js) -> BreakerTransition? {
  if @ffi.ffi_is_nullish(raw) {
    return None
  }
  let key : String = @ffi.ffi_get(raw, "key").cast()
  let from_tag : String = @ffi.ffi_get(raw, "from").cast()
  let to_tag : String = @ffi.ffi_get(raw, "to").cast()
  let ra_raw = @ffi.ffi_get(raw, "retryAfter")
  let retry_after : @Effect.Duration? = if @ffi.ffi_is_nullish(ra_raw) {
    None
  } else {
    Some(ra_raw.cast())
  }
  let consecutive_openings = @ffi.ffi_to_int32(
    ffi_cb_num_to_int32(@ffi.ffi_get(raw, "consecutiveOpenings")),
  )
  Some({
    key,
    from_state: BreakerState::from_tag(from_tag),
    to_state: BreakerState::from_tag(to_tag),
    retry_after,
    consecutive_openings,
  })
}

///|
fn decode_cb_admission(raw : @ffi.Js) -> CircuitAdmission {
  let generation : Double = @ffi.ffi_get(raw, "generation").cast()
  let probe : Bool = @ffi.ffi_to_bool(@ffi.ffi_get(raw, "probe"))
  let consecutive_openings = @ffi.ffi_to_int32(
    ffi_cb_num_to_int32(@ffi.ffi_get(raw, "consecutiveOpenings")),
  )
  let transition = decode_cb_transition(@ffi.ffi_get(raw, "transition"))
  { generation, probe, consecutive_openings, transition, }
}

///|
/// Request admission for a call under `key`, failing with `CircuitOpen` or
/// `CircuitHalfOpen` when blocked (`CircuitBreakerStore.admit`).
///
/// - **Upstream**: `effect/persistence/CircuitBreaker.CircuitBreakerStore.admit`
pub fn[R : @Effect.HasScope] CircuitBreakerStore::admit(
  self : CircuitBreakerStore,
  key : String,
) -> @Effect.Effect[CircuitAdmission, CircuitBreakerError, R] {
  let _cap_scope : (R) -> @Effect.Provided[@Effect.Scope] = @Effect.HasScope::scope_cap
  ignore(_cap_scope)
  @Effect.unsafe_from_js(
    @ffi.ffi_map(
      @ffi.ffi_map_error(ffi_cb_store_admit(@ffi.js(self), key), fn(e) {
        @ffi.js(decode_cb_error(e))
      }),
      fn(adm) { @ffi.js(decode_cb_admission(adm)) },
    ),
  )
}

///|
/// Record a call `outcome` for `key` at `generation` (`CircuitBreakerStore.record`).
///
/// - **Upstream**: `effect/persistence/CircuitBreaker.CircuitBreakerStore.record`
pub fn[R, D : @Effect.ToDuration] CircuitBreakerStore::record(
  self : CircuitBreakerStore,
  key~ : String,
  generation~ : Double,
  outcome~ : Outcome,
  trip_policy~ : TripPolicy,
  open_for~ : D,
) -> @Effect.Effect[BreakerTransition?, CircuitBreakerError, R] {
  let outcome_tag = ffi_cb_outcome_tag(@ffi.js(outcome))
  let dur = open_for.to_duration()
  @Effect.unsafe_from_js(
    @ffi.ffi_map(
      @ffi.ffi_map_error(
        ffi_cb_store_record(
          @ffi.js(self),
          key,
          generation,
          outcome_tag,
          @ffi.js(trip_policy),
          @ffi.js(dur),
        ),
        fn(e) { @ffi.js(decode_cb_error(e)) },
      ),
      fn(tr) { @ffi.js(decode_cb_transition(tr)) },
    ),
  )
}

// ---- PersistedCache -------------------------------------------------------------

///|
/// Two-level persisted + in-memory cache (`effect/persistence/PersistedCache`).
#external
pub type PersistedCache[K, V, E]

///|
/// Provide an in-memory `Persistence` layer to run `PersistedCache::make` without
/// constructing an external persistence backend.
///
/// - **Extension**: In-memory `Persistence` layer wrapper in `opraying/effect/Persistence`.
pub fn[A, E, R] with_memory_persistence(
  effect : @Effect.Effect[A, E, R],
) -> @Effect.Effect[A, E, R] {
  @Effect.unsafe_from_js(ffi_pc_with_memory_persistence(@ffi.js(effect)))
}

///|
/// Create a `PersistedCache` backed by the `Persistence` service in the active
/// `Scope` (`effect/persistence/PersistedCache.make`).
///
/// - **Upstream**: `effect/persistence/PersistedCache.make`
pub fn[K, V, E, E2, R : @Effect.HasScope, D : @Effect.ToDuration] PersistedCache::make(
  lookup : (K) -> @Effect.Effect[V, E, @Effect.NoEnv],
  store_id~ : String,
  time_to_live~ : (@Effect.Exit[V, E], K) -> D,
  in_memory_capacity? : Int32,
  in_memory_ttl_millis? : Int32,
) -> @Effect.Effect[PersistedCache[K, V, E], E2, R] {
  let _cap_scope : (R) -> @Effect.Provided[@Effect.Scope] = @Effect.HasScope::scope_cap
  ignore(_cap_scope)
  let (has_cap, cap) = match in_memory_capacity {
    Some(c) => (true, c)
    None => (false, 0)
  }
  let (has_ttl, ttl_ms) = match in_memory_ttl_millis {
    Some(ms) => (true, ms)
    None => (false, 0)
  }
  @Effect.unsafe_from_js(
    ffi_pc_make(
      fn(wk) {
        let key : K = ffi_pc_unwrap_key(wk).cast()
        @ffi.js(lookup(key))
      },
      store_id,
      fn(raw_exit, wk) {
        let exit : @Effect.Exit[V, E] = @Effect.unsafe_exit_from_js(raw_exit)
        let key : K = ffi_pc_unwrap_key(wk).cast()
        @ffi.js(time_to_live(exit, key).to_duration())
      },
      has_cap,
      cap,
      has_ttl,
      ttl_ms,
    ),
  )
}

///|
/// Look up `key` in the in-memory cache, then the persisted store, running
/// `lookup` on a miss (`PersistedCache.get`).
///
/// - **Upstream**: `effect/persistence/PersistedCache.PersistedCache.get`
pub fn[K, V, E, R] PersistedCache::get(
  self : PersistedCache[K, V, E],
  key : K,
) -> @Effect.Effect[V, Error, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map_error(
      ffi_pc_get(@ffi.js(self), ffi_pc_wrap_key(@ffi.js(key))),
      fn(e) {
        if @ffi.ffi_is_mbt_error(e) {
          e
        } else {
          let err : Error = @Effect.UpstreamError::from_raw(e.cast())
          @ffi.js(err)
        }
      },
    ),
  )
}

///|
/// Remove `key` from both the persisted store and the in-memory cache
/// (`PersistedCache.invalidate`).
///
/// - **Upstream**: `effect/persistence/PersistedCache.PersistedCache.invalidate`
pub fn[K, V, E, R] PersistedCache::invalidate(
  self : PersistedCache[K, V, E],
  key : K,
) -> @Effect.Effect[Unit, @Effect.UpstreamError, R] {
  @Effect.Effect::decode_upstream(
    @Effect.unsafe_from_js(
      @ffi.ffi_map(
        ffi_pc_invalidate(@ffi.js(self), ffi_pc_wrap_key(@ffi.js(key))),
        fn(_) { @ffi.js(()) },
      ),
    ),
  )
}

///|
/// Return the underlying process-local in-memory `Cache` (`PersistedCache.inMemory`).
///
/// - **Upstream**: `effect/persistence/PersistedCache.PersistedCache.inMemory`
pub fn[K, V, E] PersistedCache::in_memory(
  self : PersistedCache[K, V, E],
) -> @State.Cache[K, V, Error] {
  ffi_pc_in_memory(@ffi.js(self)).cast()
}

// ---- PersistedQueue extra parity bindings ---------------------------------------

///|
/// Error raised by `PersistedQueue` and `PersistedQueueStore` operations
/// (`effect/persistence/PersistedQueue.PersistedQueueError`).
pub(all) suberror PersistedQueueError {
  PersistedQueueError(message~ : String, raw~ : @Effect.RawError)
}

///|
pub impl Show for PersistedQueueError with fn output(self, logger) {
  match self {
    PersistedQueueError(message~, ..) => logger.write_string(message)
  }
}

///|
pub extend PersistedQueueError with Show::{to_string, output}

///|
/// Error message carried by `self`.
///
/// - **Extension**: Accessor on `PersistedQueueError` in `opraying/effect/Persistence`.
pub fn PersistedQueueError::message(self : PersistedQueueError) -> String {
  match self {
    PersistedQueueError(message~, ..) => message
  }
}

///|
/// Underlying raw JS error handle carried by `self`.
///
/// - **Extension**: Raw handle accessor on `PersistedQueueError` in `opraying/effect/Persistence`.
pub fn PersistedQueueError::raw(self : PersistedQueueError) -> @Effect.RawError {
  match self {
    PersistedQueueError(raw~, ..) => raw
  }
}

///|
let pq_err_sample : PersistedQueueError = PersistedQueueError(
  message="",
  raw=@Effect.RawError::empty(),
)

///|
/// Decode a raw upstream `PersistedQueueError` into MoonBit `PersistedQueueError`
/// (`effect/persistence/PersistedQueue.PersistedQueueError`).
///
/// - **Upstream**: `effect/persistence/PersistedQueue.PersistedQueueError`
pub fn PersistedQueueError::from_raw(
  raw : @Effect.RawError,
) -> PersistedQueueError {
  let js = @ffi.js(raw)
  if @ffi.ffi_same_proto(js, @ffi.js(pq_err_sample)) {
    return js.cast()
  }
  PersistedQueueError(message=@ffi.ffi_error_message(js), raw~)
}

///|
/// Construct a `PersistedQueueFactory` from the current `PersistedQueueStore`
/// (`effect/persistence/PersistedQueue.makeFactory`).
///
/// - **Upstream**: `effect/persistence/PersistedQueue.makeFactory`
pub fn[E, R : HasPersistedQueueStore] persisted_queue_make_factory() -> @Effect.Effect[
  PersistedQueueFactory,
  E,
  R,
] {
  let _cap : (R) -> @Effect.Provided[PersistedQueueStore] = HasPersistedQueueStore::persisted_queue_store_cap
  ignore(_cap)
  @Effect.unsafe_from_js(
    @ffi.ffi_flat_map(@ffi.ffi_promise(ffi_pq_make_factory()), fn(eff) { eff }),
  )
}

// ---- RateLimiter extra parity bindings ------------------------------------------

///|
/// Typed union of reasons carried by `RateLimiterError`
/// (`effect/persistence/RateLimiter.RateLimiterErrorReason`).
pub(all) enum RateLimiterErrorReason {
  ExceededReason(
    key~ : String,
    limit~ : Int32,
    retry_after_ms~ : Double,
    remaining~ : Int32,
  )
  StoreReason(message~ : String)
}

///|
pub impl Show for RateLimiterErrorReason with fn output(self, logger) {
  let s = match self {
    ExceededReason(key~, limit~, ..) =>
      "RateLimitExceeded(\{key}, limit=\{limit})"
    StoreReason(message~) => "RateLimitStoreError(\{message})"
  }
  logger.write_string(s)
}

///|
pub extend RateLimiterErrorReason with Show::{to_string, output}

///|
/// Decode a raw upstream `RateLimiterError` or reason object into
/// `RateLimiterErrorReason` (`effect/persistence/RateLimiter.RateLimiterErrorReason`).
///
/// - **Upstream**: `effect/persistence/RateLimiter.RateLimiterErrorReason`
pub fn RateLimiterErrorReason::from_raw(
  raw : @Effect.RawError,
) -> RateLimiterErrorReason {
  let js = @ffi.js(raw)
  if is_mbt_rl_error(js) {
    let rl_err : RateLimiterError = js.cast()
    return match rl_err {
      RateLimitExceeded(key~, limit~, retry_after_ms~, ..) =>
        ExceededReason(key~, limit~, retry_after_ms~, remaining=0)
      RateLimitStoreFailure(message~) => StoreReason(message~)
    }
  }
  if ffi_rl_unwrap_is_exceeded(js) {
    let key = ffi_rl_unwrap_reason_key(js)
    let limit = @ffi.ffi_to_int32(ffi_rl_unwrap_reason_limit(js))
    let remaining = @ffi.ffi_to_int32(ffi_rl_unwrap_reason_remaining(js))
    let retry_after_ms = ffi_rl_unwrap_reason_retry_ms(
      js, @ffi.ffi_duration_millis,
    )
    ExceededReason(key~, limit~, retry_after_ms~, remaining~)
  } else {
    StoreReason(message=@ffi.ffi_error_message(js))
  }
}

///|
/// Construct a `RateLimiterError` representing an exceeded quota
/// (`effect/persistence/RateLimiter.RateLimitExceeded`).
///
/// - **Upstream**: `effect/persistence/RateLimiter.RateLimitExceeded`
pub fn RateLimiterError::exceeded(
  key~ : String,
  limit~ : Int32,
  retry_after_ms~ : Double,
  remaining~ : Int32 = 0,
) -> RateLimiterError {
  let retry = @ffi.ffi_duration_from_millis(retry_after_ms)
  let raw = ffi_rl_new_exceeded(key, limit, retry, remaining)
  RateLimitExceeded(
    key~,
    limit~,
    retry_after_ms~,
    message=@ffi.ffi_error_message(raw),
  )
}

///|
/// Construct a `RateLimiterError` representing a store backend failure
/// (`effect/persistence/RateLimiter.RateLimitStoreError`).
///
/// - **Upstream**: `effect/persistence/RateLimiter.RateLimitStoreError`
pub fn RateLimiterError::store_error(message~ : String) -> RateLimiterError {
  let raw = ffi_rl_new_store_error(message)
  RateLimitStoreFailure(message=@ffi.ffi_error_message(raw))
}

///|
/// Process-local in-memory `RateLimiterStore` paired with its live entry-count
/// accessor (`RateLimiter.makeMemoryStore`).
#external
pub type MemoryRateLimiterStore

///|
/// Extract the underlying `RateLimiterStore` from `self`.
///
/// - **Extension**: Store accessor for `MemoryRateLimiterStore` in `opraying/effect/Persistence`.
pub fn MemoryRateLimiterStore::store(
  self : MemoryRateLimiterStore,
) -> RateLimiterStore {
  ffi_rl_mem_store_store(@ffi.js(self)).cast()
}

///|
/// Return the number of active counter/bucket/adaptive entries in `self`.
///
/// - **Extension**: Entry count accessor for `MemoryRateLimiterStore` in `opraying/effect/Persistence`.
pub fn MemoryRateLimiterStore::size(self : MemoryRateLimiterStore) -> Int32 {
  @ffi.ffi_to_int32(ffi_rl_mem_store_size(@ffi.js(self)))
}

///|
/// Convert a `RateLimiterStore` instance into a single-service `Layer`.
///
/// - **Extension**: Layer helper for `RateLimiterStore` in `opraying/effect/Persistence`.
pub fn[E, RIn] RateLimiterStore::as_layer(
  self : RateLimiterStore,
) -> @Effect.Layer[@Effect.Provided[RateLimiterStore], E, RIn] {
  @Effect.unsafe_layer_from_js(ffi_rl_store_layer(@ffi.js(self)))
}

///|
/// Convert a `RateLimiter` instance into a single-service `Layer`.
///
/// - **Extension**: Layer helper for `RateLimiter` in `opraying/effect/Persistence`.
pub fn[E, RIn] RateLimiter::as_layer(
  self : RateLimiter,
) -> @Effect.Layer[@Effect.Provided[RateLimiter], E, RIn] {
  @Effect.unsafe_layer_from_js(ffi_rl_as_layer(@ffi.js(self)))
}

///|
/// Construct a `RateLimiter` from the current `RateLimiterStore`
/// (`effect/persistence/RateLimiter.make`).
///
/// - **Upstream**: `effect/persistence/RateLimiter.make`
pub fn[E, R : HasRateLimiterStore] RateLimiter::make() -> @Effect.Effect[
  RateLimiter,
  E,
  R,
] {
  let _cap : (R) -> @Effect.Provided[RateLimiterStore] = HasRateLimiterStore::rate_limiter_store_cap
  ignore(_cap)
  @Effect.unsafe_from_js(ffi_rl_make())
}

///|
/// Create a scoped in-memory `RateLimiterStore` (`effect/persistence/RateLimiter.makeMemoryStore`).
///
/// - **Upstream**: `effect/persistence/RateLimiter.makeMemoryStore`
pub fn[E, R : @Effect.HasScope] rate_limiter_make_memory_store() -> @Effect.Effect[
  MemoryRateLimiterStore,
  E,
  R,
] {
  let _cap : (R) -> @Effect.Provided[@Effect.Scope] = @Effect.HasScope::scope_cap
  ignore(_cap)
  @Effect.unsafe_from_js(ffi_rl_make_memory_store())
}

///|
/// Acquire a reusable rate-limiting combinator from the `RateLimiter` service
/// (`effect/persistence/RateLimiter.makeWithRateLimiter`).
///
/// - **Upstream**: `effect/persistence/RateLimiter.makeWithRateLimiter`
pub fn[A, E, E2, R2, R : HasRateLimiter] rate_limiter_make_with_rate_limiter() -> @Effect.Effect[
  (String, Int32, Int32, @Effect.Effect[A, E, R2]) -> @Effect.Effect[
    A,
    Error,
    R2,
  ],
  E2,
  R,
] {
  let _cap : (R) -> @Effect.Provided[RateLimiter] = HasRateLimiter::rate_limiter_cap
  ignore(_cap)
  @Effect.unsafe_from_js(
    @ffi.ffi_map(ffi_rl_make_with_rate_limiter(), fn(with_rl) {
      let limiter : (String, Int32, Int32, @Effect.Effect[A, E, R2]) -> @Effect.Effect[
        A,
        Error,
        R2,
      ] = fn(key, limit, window_millis, eff) -> @Effect.Effect[A, Error, R2] {
        let limited = ffi_rl_apply_limiter(
          with_rl,
          key,
          limit,
          @ffi.ffi_duration_from_millis(window_millis.to_double()),
          1,
          "fixed-window",
          "fail",
          @ffi.js(eff),
        )
        @Effect.unsafe_from_js(
          @ffi.ffi_map_error(limited, fn(e) {
            if is_mbt_rl_error(e) || @ffi.ffi_is_mbt_error(e) {
              e
            } else if ffi_rl_unwrap_is_exceeded(e) ||
              @ffi.ffi_error_tag(e) == Some("RateLimiterError") {
              let err : Error = decode_rl_error_val(e)
              @ffi.js(err)
            } else {
              @ffi.js(@Effect.upstream_error_from_js(e))
            }
          }),
        )
      }
      @ffi.js(limiter)
    }),
  )
}

// ---- Redis extra parity bindings ------------------------------------------------

///|
/// Error raised by Redis commands, script evaluation, and pooled connections
/// (`effect/persistence/Redis.RedisError`).
pub(all) suberror RedisError {
  RedisError(message~ : String, raw~ : @Effect.RawError)
}

///|
pub impl Show for RedisError with fn output(self, logger) {
  match self {
    RedisError(message~, ..) => logger.write_string(message)
  }
}

///|
pub extend RedisError with Show::{to_string, output}

///|
/// Error message carried by `self`.
///
/// - **Extension**: Accessor on `RedisError` in `opraying/effect/Persistence`.
pub fn RedisError::message(self : RedisError) -> String {
  match self {
    RedisError(message~, ..) => message
  }
}

///|
/// Underlying raw JS error handle carried by `self`.
///
/// - **Extension**: Raw handle accessor on `RedisError` in `opraying/effect/Persistence`.
pub fn RedisError::raw(self : RedisError) -> @Effect.RawError {
  match self {
    RedisError(raw~, ..) => raw
  }
}

///|
let redis_err_sample : RedisError = RedisError(
  message="",
  raw=@Effect.RawError::empty(),
)

///|
fn decode_redis_error_js(e : @ffi.Js) -> @ffi.Js {
  @ffi.js(RedisError::from_raw(e.cast()))
}

///|
/// Decode a raw upstream `RedisError` into MoonBit `RedisError`
/// (`effect/persistence/Redis.RedisError`).
///
/// - **Upstream**: `effect/persistence/Redis.RedisError`
pub fn RedisError::from_raw(raw : @Effect.RawError) -> RedisError {
  let js = @ffi.js(raw)
  if @ffi.ffi_same_proto(js, @ffi.js(redis_err_sample)) {
    return js.cast()
  }
  RedisError(message=@ffi.ffi_error_message(js), raw~)
}

///|
/// Dedicated pooled Redis connection returned by `Redis::reserve`.
#external
pub type RedisConnection

///|
/// Reserve a dedicated pooled Redis connection for the lifetime of the active
/// `Scope` (`Redis.reserve`).
///
/// - **Upstream**: `effect/persistence/Redis.Redis.reserve`
pub fn[R : @Effect.HasScope] Redis::reserve(
  self : Redis,
) -> @Effect.Effect[RedisConnection, RedisError, R] {
  let _cap_scope : (R) -> @Effect.Provided[@Effect.Scope] = @Effect.HasScope::scope_cap
  ignore(_cap_scope)
  @Effect.unsafe_from_js(
    @ffi.ffi_map_error(ffi_redis_reserve(@ffi.js(self)), decode_redis_error_js),
  )
}

///|
/// Execute an arbitrary Redis command on a reserved connection and decode the
/// reply as `Json` (`Connection.send`).
///
/// - **Extension**: Typed command helper on `RedisConnection` in `opraying/effect/Persistence`.
pub fn[R] RedisConnection::send_strings(
  self : RedisConnection,
  command : String,
  args : ArrayView[String],
) -> @Effect.Effect[Json, RedisError, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(
      @ffi.ffi_map_error(
        ffi_redis_conn_send(
          @ffi.js(self),
          command,
          FixedArray::from_array(args),
        ),
        decode_redis_error_js,
      ),
      fn(raw) { @ffi.js(@ffi.ffi_js_to_json(raw)) },
    ),
  )
}

///|
/// Obtain the raw script runner for `script` on a reserved connection (`Connection.eval`).
///
/// - **Extension**: Script evaluator on `RedisConnection` in `opraying/effect/Persistence`.
pub fn RedisConnection::eval(
  self : RedisConnection,
  script : Script,
) -> RedisEvalOut {
  ffi_redis_conn_eval(@ffi.js(self), @ffi.js(script)).cast()
}

///|
/// Evaluate a cached Lua `Script` with string arguments on a reserved connection
/// and decode the reply as `Json`.
///
/// - **Extension**: Typed `Json` script runner on `RedisConnection` in `opraying/effect/Persistence`.
pub fn[R] RedisConnection::eval_strings(
  self : RedisConnection,
  script : Script,
  args : ArrayView[String],
) -> @Effect.Effect[Json, RedisError, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(
      @ffi.ffi_map_error(
        ffi_redis_conn_eval_args(
          @ffi.js(self),
          @ffi.js(script),
          FixedArray::from_array(args),
        ),
        decode_redis_error_js,
      ),
      fn(raw) { @ffi.js(@ffi.ffi_js_to_json(raw)) },
    ),
  )
}

///|
/// Evaluate a cached Lua `Script` with string arguments on `self` and decode
/// the reply as `Json`.
///
/// - **Extension**: Typed `Json` script runner on `Redis` in `opraying/effect/Persistence`.
pub fn[R] Redis::eval_strings(
  self : Redis,
  script : Script,
  args : ArrayView[String],
) -> @Effect.Effect[Json, RedisError, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(
      @ffi.ffi_map_error(
        ffi_redis_eval_args(
          @ffi.js(self),
          @ffi.js(script),
          FixedArray::from_array(args),
        ),
        decode_redis_error_js,
      ),
      fn(raw) { @ffi.js(@ffi.ffi_js_to_json(raw)) },
    ),
  )
}

///|
/// Define a cached Redis Lua script accepting variadic arguments
/// (`effect/persistence/Redis.script`).
///
/// - **Upstream**: `effect/persistence/Redis.script`
pub fn redis_script(lua~ : String, number_of_keys~ : Int32) -> Script {
  ffi_redis_script_raw(
    ffi_redis_script_params_fn(),
    ffi_redis_script_opts(lua, number_of_keys),
  ).cast()
}
