// Hand-written callback-field option builders & typed RcMap constructor (Phase 11A.3 Layer 2).

// ---- TypedRcMap (effect/RcMap) ----------------------------------------------

///|
/// Typed reference-counted resource map keyed by `K`, caching resources of type
/// `A` whose lookup may fail with `E` (`effect/RcMap.RcMap<K, A, E>`).
#external
pub type TypedRcMap[K, A, E]

///|
#module("effect/RcMap")
extern "js" fn ffi_rcm_make(options : @ffi.Js) -> @ffi.Js = "make"

///|
extern "js" fn ffi_rcm_make_opts(
  lookup : (@ffi.Js) -> @ffi.Js,
  capacity : @ffi.Js,
  idle_ttl : @ffi.Js,
) -> @ffi.Js =
  #| (lookup, capacity, idleTimeToLive) => {
  #|   const o = { lookup };
  #|   if (capacity !== undefined) o.capacity = capacity;
  #|   if (idleTimeToLive !== undefined) o.idleTimeToLive = idleTimeToLive;
  #|   return o;
  #| }

///|
/// Construct a typed `TypedRcMap[K, A, E]` with an effectful `lookup` callback,
/// optional `capacity`, and optional fixed `idle_time_to_live` (`RcMap.make`).
///
/// For dynamic per-key TTLs accepting any `D : ToDuration`, use
/// `TypedRcMap::make_with`.
///
/// Key equality uses Effect's runtime `Equal`/`Hash` (`MutableHashMap`), which
/// compares JS primitives (`String`, `Int32`, `Bool`, `Double`) as well as
/// MoonBit tuples, structs, and enums structurally by their compiled JS fields
/// (not via custom MoonBit `Eq` trait implementations).
///
/// - **Upstream**: `effect/RcMap.make`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/RcMap#make
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/RcMap.ts
pub fn[K, A, E, E2, R : HasScope] TypedRcMap::make(
  lookup~ : (K) -> Effect[A, E, R],
  capacity? : Int32,
  idle_time_to_live? : Duration,
) -> Effect[TypedRcMap[K, A, E], E2, R] {
  let _cap_scope : (R) -> Provided[Scope] = HasScope::scope_cap
  ignore(_cap_scope)
  let cap_js = match capacity {
    Some(n) => @ffi.js(n)
    None => @ffi.ffi_undefined()
  }
  let ttl_js = match idle_time_to_live {
    Some(d) => @ffi.js(d)
    None => @ffi.ffi_undefined()
  }
  let opts = ffi_rcm_make_opts(
    fn(k) { @ffi.js(lookup(k.cast())) },
    cap_js,
    ttl_js,
  )
  ffi_rcm_make(opts).cast()
}

///|
/// Construct a typed `TypedRcMap[K, A, E]` with an effectful `lookup` callback,
/// optional `capacity`, and a dynamic per-key `idle_time_to_live_fn` returning
/// any `D : ToDuration` (`RcMap.make`).
///
/// For a fixed or omitted idle TTL, use `TypedRcMap::make`.
///
/// Key equality uses Effect's runtime `Equal`/`Hash` (`MutableHashMap`), which
/// compares JS primitives (`String`, `Int32`, `Bool`, `Double`) as well as
/// MoonBit tuples, structs, and enums structurally by their compiled JS fields
/// (not via custom MoonBit `Eq` trait implementations).
///
/// - **Extension**: Typed per-key idle-TTL constructor over `effect/RcMap.make`.
pub fn[K, A, E, E2, R : HasScope, D : ToDuration] TypedRcMap::make_with(
  lookup~ : (K) -> Effect[A, E, R],
  capacity? : Int32,
  idle_time_to_live_fn~ : (K) -> D,
) -> Effect[TypedRcMap[K, A, E], E2, R] {
  let _cap_scope : (R) -> Provided[Scope] = HasScope::scope_cap
  ignore(_cap_scope)
  let cap_js = match capacity {
    Some(n) => @ffi.js(n)
    None => @ffi.ffi_undefined()
  }
  let ttl_js = @ffi.js(fn(k : @ffi.Js) -> @ffi.Js {
    @ffi.js(idle_time_to_live_fn(k.cast()).to_duration())
  })
  let opts = ffi_rcm_make_opts(
    fn(k) { @ffi.js(lookup(k.cast())) },
    cap_js,
    ttl_js,
  )
  ffi_rcm_make(opts).cast()
}

///|
/// Acquire or retain the resource for `key` within the current `Scope`
/// (`RcMap.get`).
///
/// - **Extension**: Typed `RcMap.get` accessor on `TypedRcMap[K, A, E]`.
pub fn[K, A, E, R : HasScope] TypedRcMap::get(
  self : TypedRcMap[K, A, E],
  key : K,
) -> Effect[A, E, R] {
  let _cap_scope : (R) -> Provided[Scope] = HasScope::scope_cap
  ignore(_cap_scope)
  ffi_rc_map_get(self.as_raw(), @ffi.js(key)).cast()
}

///|
/// Retain and return an already-cached resource for `key`, or `None` if not
/// currently cached (`RcMap.getOption`).
///
/// - **Extension**: Typed `RcMap.getOption` accessor on `TypedRcMap[K, A, E]`.
pub fn[K, A, E, R : HasScope] TypedRcMap::get_option(
  self : TypedRcMap[K, A, E],
  key : K,
) -> Effect[A?, E, R] {
  let _cap_scope : (R) -> Provided[Scope] = HasScope::scope_cap
  ignore(_cap_scope)
  @ffi.ffi_map(ffi_rc_map_get_option(self.as_raw(), @ffi.js(key)), fn(opt) {
    let res : A? = if @ffi.ffi_option_is_some(opt) {
      Some(@ffi.ffi_option_value(opt).cast())
    } else {
      None
    }
    @ffi.js(res)
  }).cast()
}

///|
/// Invalidate the cached entry for `key` (`RcMap.invalidate`).
///
/// - **Extension**: Typed `RcMap.invalidate` method on `TypedRcMap[K, A, E]`.
pub fn[K, A, E, E2, R] TypedRcMap::invalidate(
  self : TypedRcMap[K, A, E],
  key : K,
) -> Effect[Unit, E2, R] {
  @ffi.ffi_map(ffi_rc_map_invalidate(self.as_raw(), @ffi.js(key)), fn(_) {
    @ffi.js(())
  }).cast()
}

///|
/// Check whether `key` is currently present in the map (`RcMap.has`).
///
/// - **Extension**: Typed `RcMap.has` method on `TypedRcMap[K, A, E]`.
pub fn[K, A, E, E2, R] TypedRcMap::has(
  self : TypedRcMap[K, A, E],
  key : K,
) -> Effect[Bool, E2, R] {
  ffi_rc_map_has(self.as_raw(), @ffi.js(key)).cast()
}

///|
/// Reset the idle TTL timer for `key` (`RcMap.touch`).
///
/// - **Extension**: Typed `RcMap.touch` method on `TypedRcMap[K, A, E]`.
pub fn[K, A, E, E2, R] TypedRcMap::touch(
  self : TypedRcMap[K, A, E],
  key : K,
) -> Effect[Unit, E2, R] {
  @ffi.ffi_map(ffi_rc_map_touch(self.as_raw(), @ffi.js(key)), fn(_) {
    @ffi.js(())
  }).cast()
}

///|
/// View this typed map as the underlying opaque `RcMap` handle.
///
/// - **Extension**: Escape hatch from `TypedRcMap[K, A, E]` to `RcMap`.
pub fn[K, A, E] TypedRcMap::as_raw(self : TypedRcMap[K, A, E]) -> RcMap = "%identity"

// ---- LayerMapOptions & RequestResolverOptions fluent callback builders ------

///|
extern "js" fn ffi_lm_opts_with_idle_ttl(
  opts : LayerMapOptions,
  f : (@ffi.Js) -> @ffi.Js,
) -> LayerMapOptions =
  #| (opts, f) => ({ ...opts, idleTimeToLive: f })

///|
/// Options object for `RequestResolver::as_cache` / `RequestResolver::persisted`
/// with dynamic callback builders (`with_time_to_live`).
#external
pub type RequestResolverOptions

///|
/// Construct a `RequestResolverOptions` handle from a JSON object.
///
/// - **Extension**: JSON constructor for `effect/RequestResolver` options.
pub fn RequestResolverOptions::from_json(json : Json) -> RequestResolverOptions {
  @ffi.ffi_json_to_js(json).cast()
}

///|
extern "js" fn ffi_rr_opts_with_ttl(
  opts : RequestResolverOptions,
  f : (@ffi.Js, @ffi.Js) -> @ffi.Js,
) -> RequestResolverOptions =
  #| (opts, f) => ({
  #|   ...opts,
  #|   timeToLive: (exit, req) =>
  #|     f(exit, req !== null && typeof req === "object" && Object.hasOwn(req, "__mbt_payload") ? req.__mbt_payload : req)
  #| })

///|
/// Create an empty `LayerMapOptions` object to chain fluent builders onto.
///
/// - **Extension**: Fluent constructor for `effect/LayerMap` options.
pub fn LayerMapOptions::empty() -> LayerMapOptions {
  @ffi.ffi_obj_new().cast()
}

///|
/// Clone `self` with a dynamic per-key `idleTimeToLive` callback
/// (`LayerMapOptions.idleTimeToLive`), preserving all existing JSON options.
///
/// - **Extension**: Callback-field option builder for `effect/LayerMap` (`idleTimeToLive`).
pub fn[K, D : ToDuration] LayerMapOptions::with_idle_time_to_live_fn(
  self : LayerMapOptions,
  f : (K) -> D,
) -> LayerMapOptions {
  ffi_lm_opts_with_idle_ttl(self, fn(k) { @ffi.js(f(k.cast()).to_duration()) })
}

///|
/// Clone `self` with a dynamic `timeToLive` callback receiving the decoded
/// `Exit[A, E]` and request payload `Req` (`RequestResolver.asCache`
/// `timeToLive`), preserving all existing JSON options (e.g. `capacity`).
///
/// **Caveat**: `RequestResolverOptions` is an untyped options handle, so `Req`,
/// `A`, and `E` are inferred solely from `f` and are not verified against the
/// target resolver. Mismatched annotations result in an unchecked `decode_exit`
/// cast at runtime.
///
/// - **Extension**: Callback-field option builder for `effect/RequestResolver.asCache` (`timeToLive`).
pub fn[Req, A, E, D : ToDuration] RequestResolverOptions::with_time_to_live(
  self : RequestResolverOptions,
  f : (Exit[A, E], Req) -> D,
) -> RequestResolverOptions {
  ffi_rr_opts_with_ttl(self, fn(raw_exit, req) {
    let exit : Exit[A, E] = decode_exit(raw_exit)
    @ffi.js(f(exit, req.cast()).to_duration())
  })
}
