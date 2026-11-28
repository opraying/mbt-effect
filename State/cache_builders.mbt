// Hand-written callback-field option builders for Cache, ScopedCache, and Pool (Phase 11A.3 Layer 2).

// ---- Cache with dynamic Exit/Key TTL (effect/Cache.makeWith) ----------------

///|
extern "js" fn ffi_cb_cache_ttl_opts(
  capacity : Int32,
  time_to_live : (@ffi.Js, @ffi.Js) -> @ffi.Js,
) -> @ffi.Js =
  #| (capacity, timeToLive) => ({ capacity, timeToLive })

///|
/// Construct a `Cache[K, A, E]` with a dynamic `time_to_live` callback that
/// computes each entry's TTL from its lookup `@Effect.Exit[A, E]` and key `K`
/// (`Cache.makeWith`).
///
/// For example, cache successes for minutes while expiring failures immediately
/// (`@Effect.millis(0)`).
///
/// Key equality uses Effect's runtime `Equal`/`Hash` (`MutableHashMap`), which
/// compares JS primitives (`String`, `Int32`, `Bool`, `Double`) as well as
/// MoonBit tuples, structs, and enums structurally by their compiled JS fields
/// (not via custom MoonBit `Eq` trait implementations).
///
/// - **Extension**: Typed dynamic-TTL constructor over `effect/Cache.makeWith` in `opraying/effect/State`.
pub fn[K, A, E, E2, R, D : @Effect.ToDuration] cache_make_with_ttl(
  capacity~ : Int32,
  lookup~ : (K) -> @Effect.Effect[A, E, R],
  time_to_live~ : (@Effect.Exit[A, E], K) -> D,
) -> @Effect.Effect[Cache[K, A, E], E2, R] {
  let opts = ffi_cb_cache_ttl_opts(capacity, fn(raw_exit, key) {
    let exit : @Effect.Exit[A, E] = @Effect.unsafe_exit_from_js(raw_exit)
    @ffi.js(time_to_live(exit, key.cast()).to_duration())
  })
  ffi_cache_make_with(fn(k) { @ffi.js(lookup(k.cast())) }, opts).cast()
}

// ---- TypedScopedCache (effect/ScopedCache.makeWith) -------------------------

///|
/// Typed scoped cache (`effect/ScopedCache.ScopedCache<K, A, E>`) whose cached
/// entries are acquired in per-entry scopes and released on invalidation,
/// eviction, expiry, or parent scope closure.
#external
pub type TypedScopedCache[K, A, E]

///|
#module("effect/ScopedCache")
extern "js" fn ffi_cb_scoped_cache_make_with(options : @ffi.Js) -> @ffi.Js = "makeWith"

///|
extern "js" fn ffi_cb_scoped_cache_opts(
  capacity : Int32,
  lookup : (@ffi.Js) -> @ffi.Js,
  time_to_live : (@ffi.Js, @ffi.Js) -> @ffi.Js,
) -> @ffi.Js =
  #| (capacity, lookup, timeToLive) => ({ capacity, lookup, timeToLive })

///|
/// Construct a `TypedScopedCache[K, A, E]` with a scoped `lookup` callback and
/// dynamic per-entry `time_to_live` function (`ScopedCache.makeWith`).
///
/// Key equality uses Effect's runtime `Equal`/`Hash` (`MutableHashMap`), which
/// compares JS primitives (`String`, `Int32`, `Bool`, `Double`) as well as
/// MoonBit tuples, structs, and enums structurally by their compiled JS fields
/// (not via custom MoonBit `Eq` trait implementations).
///
/// - **Upstream**: `effect/ScopedCache.makeWith`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ScopedCache#makeWith
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ScopedCache.ts
pub fn[K, A, E, E2, R : @Effect.HasScope, D : @Effect.ToDuration] scoped_cache_make_with_ttl(
  capacity~ : Int32,
  lookup~ : (K) -> @Effect.Effect[A, E, R],
  time_to_live~ : (@Effect.Exit[A, E], K) -> D,
) -> @Effect.Effect[TypedScopedCache[K, A, E], E2, R] {
  let _cap : (R) -> @Effect.Provided[@Effect.Scope] = @Effect.HasScope::scope_cap
  ignore(_cap)
  let opts = ffi_cb_scoped_cache_opts(
    capacity,
    fn(k) { @ffi.js(lookup(k.cast())) },
    fn(raw_exit, key) {
      let exit : @Effect.Exit[A, E] = @Effect.unsafe_exit_from_js(raw_exit)
      @ffi.js(time_to_live(exit, key.cast()).to_duration())
    },
  )
  ffi_cb_scoped_cache_make_with(opts).cast()
}

///|
/// Retrieve or acquire the scoped entry for `key` (`ScopedCache.get`).
///
/// - **Extension**: Typed `ScopedCache.get` accessor on `TypedScopedCache[K, A, E]`.
pub fn[K, A, E, R] TypedScopedCache::get(
  self : TypedScopedCache[K, A, E],
  key : K,
) -> @Effect.Effect[A, E, R] {
  ffi_scoped_cache_get(self.as_raw(), @ffi.js(key)).cast()
}

///|
/// Read an existing unexpired entry without triggering a lookup
/// (`ScopedCache.getOption`).
///
/// - **Extension**: Typed `ScopedCache.getOption` accessor on `TypedScopedCache[K, A, E]`.
pub fn[K, A, E, R] TypedScopedCache::get_option(
  self : TypedScopedCache[K, A, E],
  key : K,
) -> @Effect.Effect[A?, E, R] {
  @ffi.ffi_map(ffi_scoped_cache_get_option(self.as_raw(), @ffi.js(key)), fn(
    opt,
  ) {
    let res : A? = if @ffi.ffi_option_is_some(opt) {
      Some(@ffi.ffi_option_value(opt).cast())
    } else {
      None
    }
    @ffi.js(res)
  }).cast()
}

///|
/// Invalidate and close the entry scope for `key` (`ScopedCache.invalidate`).
///
/// - **Extension**: Typed `ScopedCache.invalidate` method on `TypedScopedCache[K, A, E]`.
pub fn[K, A, E, E2, R] TypedScopedCache::invalidate(
  self : TypedScopedCache[K, A, E],
  key : K,
) -> @Effect.Effect[Unit, E2, R] {
  @ffi.ffi_map(ffi_scoped_cache_invalidate(self.as_raw(), @ffi.js(key)), fn(_) {
    @ffi.js(())
  }).cast()
}

///|
/// Invalidate and close all cached entry scopes (`ScopedCache.invalidateAll`).
///
/// - **Extension**: Typed `ScopedCache.invalidateAll` method on `TypedScopedCache[K, A, E]`.
pub fn[K, A, E, E2, R] TypedScopedCache::invalidate_all(
  self : TypedScopedCache[K, A, E],
) -> @Effect.Effect[Unit, E2, R] {
  @ffi.ffi_map(ffi_scoped_cache_invalidate_all(self.as_raw()), fn(_) {
    @ffi.js(())
  }).cast()
}

///|
/// Return the number of currently stored entries (`ScopedCache.size`).
///
/// - **Extension**: Typed `ScopedCache.size` accessor on `TypedScopedCache[K, A, E]`.
pub fn[K, A, E, E2, R] TypedScopedCache::size(
  self : TypedScopedCache[K, A, E],
) -> @Effect.Effect[Int32, E2, R] {
  @ffi.ffi_map(ffi_scoped_cache_size(self.as_raw()), fn(n) {
    @ffi.js(@ffi.ffi_to_int32(n))
  }).cast()
}

///|
/// View this typed cache as the underlying opaque `ScopedCache` handle.
///
/// - **Extension**: Escape hatch from `TypedScopedCache[K, A, E]` to `ScopedCache`.
pub fn[K, A, E] TypedScopedCache::as_raw(
  self : TypedScopedCache[K, A, E],
) -> ScopedCache = "%identity"

///|
/// Return the maximum capacity configured for this `TypedScopedCache` (`ScopedCache.capacity`).
///
/// - **Upstream**: `effect/ScopedCache.ScopedCache.capacity`
pub fn[K, A, E] TypedScopedCache::max_capacity(
  self : TypedScopedCache[K, A, E],
) -> Int32 {
  @ffi.ffi_to_int32(ffi_curated_cache_capacity(@ffi.js(self.as_raw())))
}

// ---- Elastic TTL Pool (effect/Pool.makeWithTTL) -----------------------------

///|
/// Time-to-live measurement strategy for `Pool::make_with_ttl`.
#derive(Eq, Debug)
pub(all) enum PoolTtlStrategy {
  /// Reclaim excess items based on time since creation (`"creation"`).
  Creation
  /// Reclaim excess items based on idle time since last use (`"usage"`).
  Usage
}

///|
pub extend PoolTtlStrategy with Eq::{equal, not_equal}

///|
pub extend PoolTtlStrategy with Debug::{to_repr}

///|
pub impl Show for PoolTtlStrategy with fn output(self, logger) {
  match self {
    Creation => logger.write_string("creation")
    Usage => logger.write_string("usage")
  }
}

///|
pub extend PoolTtlStrategy with Show::{to_string, output}

///|
#module("effect/Pool")
extern "js" fn ffi_cb_pool_make_with_ttl(options : @ffi.Js) -> @ffi.Js = "makeWithTTL"

///|
extern "js" fn ffi_cb_pool_ttl_opts(
  acquire : @ffi.Js,
  min : Int32,
  max : Int32,
  time_to_live : @ffi.Js,
  concurrency : @ffi.Js,
  target_utilization : @ffi.Js,
  strategy : @ffi.Js,
) -> @ffi.Js =
  #| (acquire, min, max, timeToLive, concurrency, targetUtilization, timeToLiveStrategy) => {
  #|   const o = { acquire, min, max, timeToLive };
  #|   if (concurrency !== undefined) o.concurrency = concurrency;
  #|   if (targetUtilization !== undefined) o.targetUtilization = targetUtilization;
  #|   if (timeToLiveStrategy !== undefined) o.timeToLiveStrategy = timeToLiveStrategy;
  #|   return o;
  #| }

///|
/// Construct an elastic scoped `Pool[A, E]` with `min`..`max` capacity and a
/// `time_to_live` policy for shrinking excess items (`Pool.makeWithTTL`).
///
/// - **Upstream**: `effect/Pool.makeWithTTL`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Pool#makeWithTTL
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Pool.ts
pub fn[A, E, E2, R : @Effect.HasScope, D : @Effect.ToDuration] Pool::make_with_ttl(
  acquire~ : @Effect.Effect[A, E, R],
  min~ : Int32,
  max~ : Int32,
  time_to_live~ : D,
  concurrency? : Int32,
  target_utilization? : Double,
  time_to_live_strategy? : PoolTtlStrategy,
) -> @Effect.Effect[Pool[A, E], E2, R] {
  let _cap : (R) -> @Effect.Provided[@Effect.Scope] = @Effect.HasScope::scope_cap
  ignore(_cap)
  let conc_js = match concurrency {
    Some(n) => @ffi.js(n)
    None => @ffi.ffi_undefined()
  }
  let util_js = match target_utilization {
    Some(u) => @ffi.js(u)
    None => @ffi.ffi_undefined()
  }
  let strat_js = match time_to_live_strategy {
    Some(Creation) => @ffi.js("creation")
    Some(Usage) => @ffi.js("usage")
    None => @ffi.ffi_undefined()
  }
  let opts = ffi_cb_pool_ttl_opts(
    @ffi.js(acquire),
    min,
    max,
    @ffi.js(time_to_live.to_duration()),
    conc_js,
    util_js,
    strat_js,
  )
  ffi_cb_pool_make_with_ttl(opts).cast()
}

///|
/// Lifecycle state of a `ScopedCache` (`Open` or `Closed`).
#external
pub type ScopedCacheState

///|
/// Return `true` while the owning scope is still open (`state._tag === "Open"`).
///
/// - **Extension**: MoonBit idiomatic accessor for `ScopedCacheState` in `opraying/effect/State`.
pub fn ScopedCacheState::is_open(self : ScopedCacheState) -> Bool {
  ffi_scoped_cache_state_tag(@ffi.js(self)) == "Open"
}

///|
/// Return `true` after the owning scope has closed (`state._tag === "Closed"`).
///
/// - **Extension**: MoonBit idiomatic accessor for `ScopedCacheState` in `opraying/effect/State`.
pub fn ScopedCacheState::is_closed(self : ScopedCacheState) -> Bool {
  ffi_scoped_cache_state_tag(@ffi.js(self)) == "Closed"
}

///|
/// Invoke the underlying scoped lookup effect for `key` directly (`ScopedCache.lookup`).
///
/// - **Upstream**: `effect/ScopedCache.ScopedCache.lookup`
pub fn[K, A, E, R : @Effect.HasScope] TypedScopedCache::lookup(
  self : TypedScopedCache[K, A, E],
  key : K,
) -> @Effect.Effect[A, E, R] {
  let _cap : (R) -> @Effect.Provided[@Effect.Scope] = @Effect.HasScope::scope_cap
  ignore(_cap)
  @Effect.unsafe_from_js(ffi_scoped_cache_lookup(@ffi.js(self), @ffi.js(key)))
}

///|
/// Access the internal lifecycle state of `self` (`ScopedCache.state`).
///
/// - **Upstream**: `effect/ScopedCache.ScopedCache.state`
pub fn[K, A, E] TypedScopedCache::state(
  self : TypedScopedCache[K, A, E],
) -> ScopedCacheState {
  ffi_scoped_cache_state(@ffi.js(self)).cast()
}

///|
/// Compute the configured time-to-live duration for `exit` and `key` (`ScopedCache.timeToLive`).
///
/// - **Upstream**: `effect/ScopedCache.ScopedCache.timeToLive`
pub fn[K, A, E] TypedScopedCache::time_to_live(
  self : TypedScopedCache[K, A, E],
  exit : @Effect.ExitRaw,
  key : K,
) -> @Effect.Duration {
  ffi_scoped_cache_time_to_live(@ffi.js(self), @ffi.js(exit), @ffi.js(key)).cast()
}

///|
/// Compute the configured time-to-live duration for a successful `value` and `key`.
///
/// - **Extension**: MoonBit idiomatic helper calling `TypedScopedCache::time_to_live` in `opraying/effect/State`.
pub fn[K, A, E] TypedScopedCache::time_to_live_for_value(
  self : TypedScopedCache[K, A, E],
  value : A,
  key : K,
) -> @Effect.Duration {
  self.time_to_live(ffi_exit_succeed(@ffi.js(value)).cast(), key)
}

///|
/// Compute the configured time-to-live duration for a typed `@Effect.Exit[A, E]`
/// and `key` (`ScopedCache.timeToLive`).
///
/// - **Extension**: Typed `Exit[A, E]` wrapper for `effect/ScopedCache.ScopedCache.timeToLive`.
pub fn[K, A, E] TypedScopedCache::time_to_live_exit(
  self : TypedScopedCache[K, A, E],
  exit : @Effect.Exit[A, E],
  key : K,
) -> @Effect.Duration {
  self.time_to_live(exit.to_raw(), key)
}
