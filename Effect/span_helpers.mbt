// Hand-written method bindings for hot-path Effect handles:
// Span, LayerMap, and LayerRef (Phase 11A.2).

// ---- Span (effect/Tracer.Span) ----------------------------------------------

///|
extern "js" fn ffi_span_name(span : Span) -> String =
  #| (s) => s.name

///|
extern "js" fn ffi_span_id(span : Span) -> String =
  #| (s) => s.spanId

///|
extern "js" fn ffi_span_trace_id(span : Span) -> String =
  #| (s) => s.traceId

///|
extern "js" fn ffi_span_sampled(span : Span) -> Bool =
  #| (s) => Boolean(s.sampled)

///|
extern "js" fn ffi_span_attribute(
  span : Span,
  key : String,
  value : @ffi.Js,
) -> Unit =
  #| (s, key, value) => { s.attribute(key, value); }

///|
extern "js" fn ffi_span_has_attribute(span : Span, key : String) -> Bool =
  #| (s, key) => s.attributes instanceof Map && s.attributes.has(key)

///|
extern "js" fn ffi_span_get_attribute(span : Span, key : String) -> @ffi.Js =
  #| (s, key) => s.attributes.get(key)

///|
extern "js" fn ffi_span_event(
  span : Span,
  name : String,
  start_time_ns : @ffi.Js,
  attributes : @ffi.Js,
) -> Unit =
  #| (s, name, startTime, attributes) => {
  #|   if (attributes === undefined) s.event(name, startTime);
  #|   else s.event(name, startTime, attributes);
  #| }

///|
extern "js" fn ffi_span_end(
  span : Span,
  end_time_ns : @ffi.Js,
  exit : @ffi.Js,
) -> Unit =
  #| (s, endTime, exit) => { s.end(endTime, exit); }

///|
extern "js" fn ffi_span_is_ended(span : Span) -> Bool =
  #| (s) => s.status !== null && typeof s.status === "object" && s.status._tag === "Ended"

///|
/// Name of this tracing span (`span.name`).
///
/// - **Upstream**: `effect/Tracer.Span.name`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Tracer#Span
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Tracer.ts
pub fn Span::name(self : Span) -> String {
  ffi_span_name(self)
}

///|
/// Unique span identifier (`span.spanId`).
///
/// - **Upstream**: `effect/Tracer.Span.spanId`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Tracer#Span
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Tracer.ts
pub fn Span::span_id(self : Span) -> String {
  ffi_span_id(self)
}

///|
/// Trace identifier shared across spans in the same trace (`span.traceId`).
///
/// - **Upstream**: `effect/Tracer.Span.traceId`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Tracer#Span
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Tracer.ts
pub fn Span::trace_id(self : Span) -> String {
  ffi_span_trace_id(self)
}

///|
/// Whether this span is sampled (`span.sampled`).
///
/// - **Upstream**: `effect/Tracer.Span.sampled`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Tracer#Span
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Tracer.ts
pub fn Span::sampled(self : Span) -> Bool {
  ffi_span_sampled(self)
}

///|
/// Attach an attribute `key -> value` to this span (`span.attribute(key, value)`).
/// Ignored once the span has ended.
///
/// Prefer `Span::attribute_json` for structured values: `Span::attribute`
/// forwards `value` raw to JS, so MoonBit structs and enums appear as opaque
/// JS objects in tracing exporters rather than plain JSON values.
///
/// - **Upstream**: `effect/Tracer.Span.attribute`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Tracer#Span
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Tracer.ts
pub fn[V] Span::attribute(self : Span, key : String, value : V) -> Unit {
  ffi_span_attribute(self, key, @ffi.js(value))
}

///|
/// Attach a JSON-encoded attribute `key -> value` to this span
/// (`span.attribute(key, json)`), converting MoonBit `Json` to a plain JS value.
///
/// - **Extension**: MoonBit JSON attribute setter for `effect/Tracer.Span`.
pub fn Span::attribute_json(self : Span, key : String, value : Json) -> Unit {
  ffi_span_attribute(self, key, @ffi.ffi_json_to_js(value))
}

///|
/// Read an attribute stored on this span as `Json?` (`span.attributes.get(key)`).
///
/// - **Extension**: MoonBit attribute accessor for `effect/Tracer.Span`.
pub fn Span::get_attribute_json(self : Span, key : String) -> Json? {
  if ffi_span_has_attribute(self, key) {
    Some(@ffi.ffi_js_to_json(ffi_span_get_attribute(self, key)))
  } else {
    None
  }
}

///|
/// Record a timestamped event on this span (`span.event(name, startTime, attributes)`).
/// `start_time` is in nanoseconds (marshaled as signed 64-bit JS `BigInt`).
///
/// - **Upstream**: `effect/Tracer.Span.event`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Tracer#Span
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Tracer.ts
pub fn Span::event(
  self : Span,
  name : String,
  start_time : Int64,
  attributes? : Map[String, Json],
) -> Unit {
  let attrs_js = match attributes {
    Some(m) => @ffi.ffi_map_to_record(m, @ffi.ffi_json_to_js)
    None => @ffi.ffi_undefined()
  }
  ffi_span_event(self, name, @ffi.ffi_i64_out(start_time), attrs_js)
}

///|
/// End this span at `end_time` (nanoseconds, marshaled as JS `BigInt`) with
/// the given `Exit[A, E]` (`span.end(endTime, exit)`).
///
/// - **Upstream**: `effect/Tracer.Span.end`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Tracer#Span
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Tracer.ts
pub fn[A, E] Span::end(
  self : Span,
  end_time : Int64,
  exit : Exit[A, E],
) -> Unit {
  ffi_span_end(self, @ffi.ffi_i64_out(end_time), @ffi.js(exit.to_raw()))
}

///|
/// Whether `Span::end` has completed this span (`span.status._tag === "Ended"`).
///
/// - **Extension**: MoonBit status accessor for `effect/Tracer.Span`.
pub fn Span::is_ended(self : Span) -> Bool {
  ffi_span_is_ended(self)
}

// ---- LayerMap (effect/LayerMap.LayerMap) ------------------------------------

///|
extern "js" fn ffi_lm_get(lm : LayerMap, key : @ffi.Js) -> @ffi.Js =
  #| (lm, key) => lm.get(key)

///|
extern "js" fn ffi_lm_invalidate(lm : LayerMap, key : @ffi.Js) -> @ffi.Js =
  #| (lm, key) => lm.invalidate(key)

///|
/// Retrieve the cached `Layer` associated with `key` (`layerMap.get(key)`).
///
/// **Safety**: `LayerMap` is an untyped opaque handle, so `K`, `ROut`, `E`,
/// and `RIn` are unchecked casts chosen at the call site rather than verified
/// against the map's constructor. The caller is responsible for ensuring
/// `ROut`, `E`, and `RIn` match the layer produced by the map's lookup function.
/// Keys are compared by Effect's runtime `Equal`/`Hash` (structural equality
/// over JS primitives and MoonBit tuple/struct/enum fields, not custom MoonBit
/// `Eq` trait overrides).
///
/// - **Upstream**: `effect/LayerMap.LayerMap.get`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/LayerMap#LayerMap
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/LayerMap.ts
pub fn[K, ROut, E, RIn] LayerMap::unsafe_get(
  self : LayerMap,
  key : K,
) -> Layer[ROut, E, RIn] {
  ffi_lm_get(self, @ffi.js(key)).cast()
}

///|
/// Typed counterpart of `LayerMap`, pinning the key type `K`, provided service
/// bundle `ROut`, and layer build error `E` at construction time so lookups
/// require no unchecked cast.
#external
pub type TypedLayerMap[K, ROut, E]

///|
/// Construct a `TypedLayerMap[K, ROut, E]` whose `lookup` builds a
/// `Layer[ROut, E, RIn]` per key (`LayerMap.make`).
///
/// - **Extension**: Typed wrapper for `effect/LayerMap.make` in `opraying/effect/Effect`.
pub fn[K, ROut, E, E2, R : HasScope] typed_layer_map_make(
  lookup : (K) -> Layer[ROut, E, R],
  options? : LayerMapOptions,
) -> Effect[TypedLayerMap[K, ROut, E], E2, R] {
  let _cap_scope : (R) -> Provided[Scope] = HasScope::scope_cap
  ignore(_cap_scope)
  unsafe_from_js(
    ffi_layer_map_make(
      fn(k) { @ffi.js(lookup(k.cast())) },
      match options {
        Some(opts) => @ffi.js(opts)
        None => @ffi.ffi_undefined()
      },
    ),
  )
}

///|
/// Retrieve the typed `Layer[ROut, E, RIn]` for `key` from `self` (`layerMap.get`).
///
/// - **Upstream**: `effect/LayerMap.LayerMap.get`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/LayerMap#LayerMap
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/LayerMap.ts
pub fn[K, ROut, E, RIn] TypedLayerMap::get(
  self : TypedLayerMap[K, ROut, E],
  key : K,
) -> Layer[ROut, E, RIn] {
  ffi_lm_get(@ffi.js(self).cast(), @ffi.js(key)).cast()
}

///|
/// Invalidate the cached layer for `key` so the next lookup rebuilds it
/// (`layerMap.invalidate`).
///
/// - **Upstream**: `effect/LayerMap.LayerMap.invalidate`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/LayerMap#LayerMap
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/LayerMap.ts
pub fn[K, ROut, E, E2, R] TypedLayerMap::invalidate(
  self : TypedLayerMap[K, ROut, E],
  key : K,
) -> Effect[Unit, E2, R] {
  unsafe_from_js(ffi_lm_invalidate(@ffi.js(self).cast(), @ffi.js(key)))
}

///|
/// Zero-cost upcast to the untyped `LayerMap` handle.
///
/// - **Extension**: Zero-cost upcast for `TypedLayerMap` in `opraying/effect/Effect`.
pub fn[K, ROut, E] TypedLayerMap::as_raw(
  self : TypedLayerMap[K, ROut, E],
) -> LayerMap {
  @ffi.js(self).cast()
}

///|
/// Invalidate the cached resource for `key` so the next lookup rebuilds its
/// layer (`layerMap.invalidate(key)`).
///
/// - **Upstream**: `effect/LayerMap.LayerMap.invalidate`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/LayerMap#LayerMap
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/LayerMap.ts
pub fn[K, E, R] LayerMap::invalidate(
  self : LayerMap,
  key : K,
) -> Effect[Unit, E, R] {
  @ffi.ffi_map(ffi_lm_invalidate(self, @ffi.js(key)), fn(_) { @ffi.js(()) }).cast()
}

// ---- LayerRef (effect/LayerRef.LayerRef) ------------------------------------

///|
extern "js" fn ffi_lr_get(lr : LayerRef) -> @ffi.Js =
  #| (lr) => lr.get

///|
extern "js" fn ffi_lr_invalidate(lr : LayerRef) -> @ffi.Js =
  #| (lr) => lr.invalidate

///|
extern "js" fn ffi_lr_refresh(lr : LayerRef) -> @ffi.Js =
  #| (lr) => lr.refresh

///|
/// `Layer` providing the currently cached context of `self`, acquiring it on
/// demand (`layerRef.get`).
///
/// **Safety**: `LayerRef` is an untyped opaque handle, so `ROut`, `E`, and
/// `RIn` are unchecked casts chosen at the call site rather than verified
/// against the `Layer` passed to `layer_ref_make`. The caller is responsible
/// for matching the underlying layer's actual output, error, and environment
/// types.
///
/// - **Upstream**: `effect/LayerRef.LayerRef.get`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/LayerRef#LayerRef
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/LayerRef.ts
pub fn[ROut, E, RIn] LayerRef::unsafe_get(
  self : LayerRef,
) -> Layer[ROut, E, RIn] {
  ffi_lr_get(self).cast()
}

///|
/// Invalidate the cached context so the next use rebuilds the underlying layer
/// (`layerRef.invalidate`).
///
/// - **Upstream**: `effect/LayerRef.LayerRef.invalidate`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/LayerRef#LayerRef
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/LayerRef.ts
pub fn[E, R] LayerRef::invalidate(self : LayerRef) -> Effect[Unit, E, R] {
  @ffi.ffi_map(ffi_lr_invalidate(self), fn(_) { @ffi.js(()) }).cast()
}

///|
/// Invalidate and immediately reacquire the cached layer context
/// (`layerRef.refresh`).
///
/// - **Upstream**: `effect/LayerRef.LayerRef.refresh`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/LayerRef#LayerRef
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/LayerRef.ts
pub fn[E, R] LayerRef::refresh(self : LayerRef) -> Effect[Unit, E, R] {
  @ffi.ffi_map(ffi_lr_refresh(self), fn(_) { @ffi.js(()) }).cast()
}
