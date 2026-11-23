// ---- KeyValueStore FFI ----------------------------------------------------------

///|
#module("effect/persistence/KeyValueStore")
extern "js" fn ffi_kvs_make(options : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/persistence/KeyValueStore")
extern "js" fn ffi_kvs_prefix(store : @ffi.Js, pfx : String) -> @ffi.Js = "prefix"

///|
#module("effect/persistence/KeyValueStore")
extern "js" fn ffi_kvs_layer_fs(directory : String) -> @ffi.Js = "layerFileSystem"

///|
#module("effect/persistence/KeyValueStore")
extern "js" fn ffi_kvs_to_schema_store(
  store : @ffi.Js,
  schema : @ffi.Js,
) -> @ffi.Js = "toSchemaStore"

///|
extern "js" fn ffi_kvs_set(
  store : @ffi.Js,
  key : String,
  value : @ffi.Js,
) -> @ffi.Js =
  #| (store, key, value) => store.set(key, value)

///|
extern "js" fn ffi_kvs_modify(
  store : @ffi.Js,
  key : String,
  f : (String) -> String,
) -> @ffi.Js =
  #| (store, key, f) => store.modify(key, f)

///|
extern "js" fn ffi_kvs_memory_make(
  make_kvs : (@ffi.Js) -> @ffi.Js,
  sync_eff : (() -> @ffi.Js) -> @ffi.Js,
) -> @ffi.Js =
  #| (makeKvs, syncEff) => {
  #|   const store = new Map();
  #|   const enc = new TextEncoder();
  #|   const dec = new TextDecoder();
  #|   return makeKvs({
  #|     get: (k) => syncEff(() => {
  #|       const v = store.get(k);
  #|       return v === undefined ? undefined : typeof v === "string" ? v : dec.decode(v);
  #|     }),
  #|     getUint8Array: (k) => syncEff(() => {
  #|       const v = store.get(k);
  #|       return v === undefined ? undefined : typeof v === "string" ? enc.encode(v) : v;
  #|     }),
  #|     set: (k, v) => syncEff(() => { store.set(k, v); }),
  #|     remove: (k) => syncEff(() => { store.delete(k); }),
  #|     clear: syncEff(() => { store.clear(); }),
  #|     clearPrefix: (pfx) => syncEff(() => {
  #|       for (const k of Array.from(store.keys())) if (k.startsWith(pfx)) store.delete(k);
  #|     }),
  #|     size: syncEff(() => store.size),
  #|     keys: syncEff(() => Array.from(store.keys())),
  #|   });
  #| }

///|
extern "js" fn ffi_schema_store_get(ss : @ffi.Js, key : String) -> @ffi.Js =
  #| (ss, key) => ss.get(key)

///|
extern "js" fn ffi_schema_store_set(
  ss : @ffi.Js,
  key : String,
  value : @ffi.Js,
) -> @ffi.Js =
  #| (ss, key, value) => ss.set(key, value)

///|
extern "js" fn ffi_schema_store_remove(ss : @ffi.Js, key : String) -> @ffi.Js =
  #| (ss, key) => ss.remove(key)

///|
extern "js" fn ffi_schema_store_has(ss : @ffi.Js, key : String) -> @ffi.Js =
  #| (ss, key) => ss.has(key)

///|
extern "js" fn ffi_kvs_err_method(e : @ffi.Js) -> String =
  #| (e) => (e && typeof e.method === "string") ? e.method : ""

///|
extern "js" fn ffi_kvs_err_key(e : @ffi.Js) -> String? =
  #| (e) => (e && typeof e.key === "string") ? e.key : undefined

// ---- CircuitBreaker FFI ---------------------------------------------------------

///|
#module("effect/persistence/CircuitBreaker")
extern "js" fn ffi_cb_consecutive(failures : Int32) -> @ffi.Js = "consecutive"

///|
#module("effect/persistence/CircuitBreaker")
extern "js" fn ffi_cb_rate(options : @ffi.Js) -> @ffi.Js = "rate"

///|
#module("effect/persistence/CircuitBreaker")
extern "js" fn ffi_cb_layer(options : @ffi.Js) -> @ffi.Js = "layer"

///|
#module("effect/persistence/CircuitBreaker")
extern "js" fn ffi_cb_layer_store_memory() -> @ffi.Js = "layerStoreMemory"

///|
extern "js" fn ffi_cb_rate_opts(
  threshold : Double,
  size : Int32,
  minimum_calls : Int32,
) -> @ffi.Js =
  #| (threshold, size, minimumCalls) => ({ threshold, size, minimumCalls })

///|
extern "js" fn ffi_cb_layer_opts(
  trip_policy : @ffi.Js,
  open_millis : Int32,
) -> @ffi.Js =
  #| (tripPolicy, openDuration) => ({ tripPolicy, openDuration })

///|
extern "js" fn ffi_cb_execute(
  cb : @ffi.Js,
  eff : @ffi.Js,
  key : String,
) -> @ffi.Js =
  #| (cb, eff, key) => cb.execute(eff, { key })

///|
extern "js" fn ffi_cb_state(cb : @ffi.Js, key : String) -> @ffi.Js =
  #| (cb, key) => cb.state(key)

///|
extern "js" fn ffi_cb_transitions(cb : @ffi.Js) -> @ffi.Js =
  #| (cb) => cb.transitions

///|
extern "js" fn ffi_cb_reason_tag(e : @ffi.Js) -> String =
  #| (e) => (e && e.reason && typeof e.reason._tag === "string") ? e.reason._tag : "Unknown"

///|
extern "js" fn ffi_is_cb_error(e : @ffi.Js) -> Bool =
  #| (e) => Boolean(e && typeof e === "object" && ("~effect/persistence/CircuitBreaker/CircuitBreakerError" in e || e._tag === "CircuitBreakerError"))

// ---- RateLimiter FFI ------------------------------------------------------------

///|
extern "js" fn ffi_rl_consume(
  rl : @ffi.Js,
  key : String,
  limit : Int32,
  window_millis : Int32,
  tokens : Int32,
  algorithm : String,
  on_exceeded : String,
) -> @ffi.Js =
  #| (rl, key, limit, windowMillis, tokens, algorithm, onExceeded) => rl.consume({ key, limit, window: windowMillis, tokens, algorithm, onExceeded })

///|
#module("effect/persistence/RateLimiter")
extern "js" fn ffi_rl_sleep(rl : @ffi.Js, options : @ffi.Js) -> @ffi.Js = "sleep"

///|
extern "js" fn ffi_rl_sleep_opts(
  key : String,
  limit : Int32,
  window_millis : Int32,
  tokens : Int32,
  algorithm : String,
) -> @ffi.Js =
  #| (key, limit, windowMillis, tokens, algorithm) => ({ key, limit, window: windowMillis, tokens, algorithm })

///|
extern "js" fn ffi_rl_import_memory_layer() -> @ffi.Js =
  #| () => Promise.all([import("effect/Layer"), import("effect/persistence/RateLimiter")]).then(([L, R]) => L.provide(R.layer, R.layerStoreMemory))

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_atom_kvs(options : @ffi.Js) -> @ffi.Js = "kvs"

///|
extern "js" fn ffi_atom_kvs_options(
  runtime : @ffi.Js,
  key : String,
  schema : @ffi.Js,
  default_value : () -> @ffi.Js,
) -> @ffi.Js =
  #| (runtime, key, schema, defaultValue) => ({ runtime, key, schema, defaultValue })
