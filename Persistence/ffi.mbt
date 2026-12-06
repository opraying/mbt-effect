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
  #|       return v === undefined ? undefined : typeof v === "string" ? enc.encode(v) : v.slice();
  #|     }),
  #|     set: (k, v) => syncEff(() => { store.set(k, v instanceof Uint8Array ? v.slice() : v); }),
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
extern "js" fn ffi_schema_store_modify(
  ss : @ffi.Js,
  key : String,
  f : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js =
  #| (ss, key, f) => ss.modify(key, f)

///|
extern "js" fn ffi_schema_store_keys(ss : @ffi.Js) -> @ffi.Js =
  #| (ss) => ss.keys

///|
extern "js" fn ffi_schema_store_size(ss : @ffi.Js) -> @ffi.Js =
  #| (ss) => ss.size

///|
extern "js" fn ffi_schema_store_clear(ss : @ffi.Js) -> @ffi.Js =
  #| (ss) => ss.clear

///|
extern "js" fn ffi_schema_store_is_empty(ss : @ffi.Js) -> @ffi.Js =
  #| (ss) => ss.isEmpty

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

///|
extern "js" fn ffi_cb_reason_key(e : @ffi.Js) -> String =
  #| (e) => (e && e.reason && typeof e.reason.key === "string") ? e.reason.key : ""

///|
extern "js" fn ffi_rl_is_exceeded(e : @ffi.Js) -> Bool =
  #| (e) => Boolean(e && e.reason && e.reason._tag === "RateLimitExceeded")

///|
extern "js" fn ffi_rl_reason_key(e : @ffi.Js) -> String =
  #| (e) => (e && e.reason && typeof e.reason.key === "string") ? e.reason.key : ""

///|
extern "js" fn ffi_rl_reason_limit(e : @ffi.Js) -> @ffi.Js =
  #| (e) => (e && e.reason && typeof e.reason.limit === "number" && Number.isFinite(e.reason.limit)) ? (e.reason.limit | 0) : 0

///|
extern "js" fn ffi_rl_reason_retry_ms(
  e : @ffi.Js,
  to_ms : (@ffi.Js) -> Double,
) -> Double =
  #| (e, toMs) => {
  #|   try {
  #|     const ra = e && e.reason && e.reason.retryAfter;
  #|     if (ra === undefined || ra === null) return 0.0;
  #|     const ms = toMs(ra);
  #|     return (typeof ms === "number" && Number.isFinite(ms)) ? ms : 0.0;
  #|   } catch {
  #|     return 0.0;
  #|   }
  #| }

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
#module("effect/Layer")
extern "js" fn ffi_persistence_layer_provide(
  layer : @ffi.Js,
  that : @ffi.Js,
) -> @ffi.Js = "provide"

///|
extern "js" fn ffi_rl_import_memory_layer_raw(
  provide : (@ffi.Js, @ffi.Js) -> @ffi.Js,
) -> @ffi.Js =
  #| (provide) => import("effect/persistence/RateLimiter").then((R) => provide(R.layer, R.layerStoreMemory))

///|
fn ffi_rl_import_memory_layer() -> @ffi.Js {
  ffi_rl_import_memory_layer_raw(fn(a, b) {
    ffi_persistence_layer_provide(a, b)
  })
}

///|
extern "js" fn ffi_rl_adaptive_consume(
  rl : @ffi.Js,
  key : String,
  tokens : Int32,
  fallback_limit : Int32,
  fallback_window : @ffi.Js,
) -> @ffi.Js =
  #| (rl, key, tokens, fallbackLimit, fallbackWindow) => rl.adaptiveConsume({ key, tokens, fallbackLimit, fallbackWindow })

///|
extern "js" fn ffi_rl_adaptive_feedback(
  rl : @ffi.Js,
  key : String,
  epoch : Double,
  tokens : Int32,
  status : Int32,
  retry_after : @ffi.Js,
) -> @ffi.Js =
  #| (rl, key, epoch, tokens, status, retryAfter) => rl.adaptiveFeedback({ key, epoch, tokens, status, retryAfter })

// ---- PersistedQueue FFI ---------------------------------------------------------

///|
extern "js" fn ffi_pq_import_memory_layer_raw(
  provide : (@ffi.Js, @ffi.Js) -> @ffi.Js,
) -> @ffi.Js =
  #| (provide) => import("effect/persistence/PersistedQueue").then((P) => provide(P.layer, P.layerStoreMemory))

///|
fn ffi_pq_import_memory_layer() -> @ffi.Js {
  ffi_pq_import_memory_layer_raw(fn(a, b) {
    ffi_persistence_layer_provide(a, b)
  })
}

///|
extern "js" fn ffi_pq_factory_make(
  factory : @ffi.Js,
  name : String,
  schema : @ffi.Js,
  max_attempts : Int32?,
) -> @ffi.Js =
  #| (factory, name, schema, maxAttempts) => factory.make({ name, schema, ...(maxAttempts !== undefined ? { maxAttempts } : {}) })

///|
extern "js" fn ffi_pq_offer(
  queue : @ffi.Js,
  value : @ffi.Js,
  id : String?,
  delay : @ffi.Js,
  deduplicate : String?,
) -> @ffi.Js =
  #| (queue, value, id, delay, deduplicate) => {
  #|   const opts = {};
  #|   if (id !== undefined) opts.id = id;
  #|   if (delay !== undefined) opts.delay = delay;
  #|   if (deduplicate !== undefined) opts.deduplicate = deduplicate;
  #|   return queue.offer(value, opts);
  #| }

///|
extern "js" fn ffi_pq_take(
  queue : @ffi.Js,
  handler : (@ffi.Js, String, @ffi.Js) -> @ffi.Js,
) -> @ffi.Js =
  #| (queue, handler) => queue.take((val, meta) => handler(val, String(meta.id), meta.attempts))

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

///|
extern "js" fn ffi_user_dirs_home(ud : @ffi.Js) -> @ffi.Js =
  #| (ud) => ud.home

///|
extern "js" fn ffi_redis_send(
  redis : @ffi.Js,
  command : String,
  args : FixedArray[String],
) -> @ffi.Js =
  #| (r, cmd, args) => r.send(cmd, ...args)

// ---- CircuitBreaker extra FFI ---------------------------------------------------

///|
extern "js" fn ffi_cb_success() -> @ffi.Js =
  #| () => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   return req("effect/persistence/CircuitBreaker").success;
  #| }

///|
extern "js" fn ffi_cb_ignored() -> @ffi.Js =
  #| () => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   return req("effect/persistence/CircuitBreaker").ignored;
  #| }

///|
extern "js" fn ffi_cb_outcome_tag(outcome : @ffi.Js) -> String =
  #| (o) => (o && typeof o._tag === "string") ? o._tag : "Success"

///|
extern "js" fn ffi_cb_new_circuit_open(
  key : String,
  retry_after : @ffi.Js,
) -> @ffi.Js =
  #| (key, retryAfter) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   const CB = req("effect/persistence/CircuitBreaker");
  #|   return new CB.CircuitOpen({ key, retryAfter });
  #| }

///|
extern "js" fn ffi_cb_new_circuit_half_open(key : String) -> @ffi.Js =
  #| (key) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   const CB = req("effect/persistence/CircuitBreaker");
  #|   return new CB.CircuitHalfOpen({ key });
  #| }

///|
extern "js" fn ffi_cb_new_store_error(message : String) -> @ffi.Js =
  #| (message) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   const CB = req("effect/persistence/CircuitBreaker");
  #|   return new CB.CircuitBreakerStoreError({ message });
  #| }

///|
extern "js" fn ffi_cb_unwrap_reason_tag(e : @ffi.Js) -> String =
  #| (e) => {
  #|   if (e === null || e === undefined || typeof e !== "object") return "Unknown";
  #|   const r = (e.reason && typeof e.reason === "object") ? e.reason : e;
  #|   return typeof r._tag === "string" ? r._tag : "Unknown";
  #| }

///|
extern "js" fn ffi_cb_unwrap_reason_key(e : @ffi.Js) -> String =
  #| (e) => {
  #|   if (e === null || e === undefined || typeof e !== "object") return "";
  #|   const r = (e.reason && typeof e.reason === "object") ? e.reason : e;
  #|   return typeof r.key === "string" ? r.key : "";
  #| }

///|
extern "js" fn ffi_cb_unwrap_reason_retry_ms(
  e : @ffi.Js,
  to_ms : (@ffi.Js) -> Double,
) -> Double =
  #| (e, toMs) => {
  #|   try {
  #|     if (e === null || e === undefined || typeof e !== "object") return 0.0;
  #|     const r = (e.reason && typeof e.reason === "object") ? e.reason : e;
  #|     const ra = r.retryAfter;
  #|     if (ra === undefined || ra === null) return 0.0;
  #|     const ms = toMs(ra);
  #|     return (typeof ms === "number" && Number.isFinite(ms)) ? ms : 0.0;
  #|   } catch {
  #|     return 0.0;
  #|   }
  #| }

///|
extern "js" fn ffi_cb_store_admit(store : @ffi.Js, key : String) -> @ffi.Js =
  #| (store, key) => store.admit(key)

///|
extern "js" fn ffi_cb_store_record(
  store : @ffi.Js,
  key : String,
  generation : Double,
  outcome : String,
  trip_policy : @ffi.Js,
  open_for : @ffi.Js,
) -> @ffi.Js =
  #| (store, key, generation, outcome, tripPolicy, openFor) => store.record({ key, generation, outcome, tripPolicy, openFor })

///|
extern "js" fn ffi_cb_num_to_int32(v : @ffi.Js) -> @ffi.Js =
  #| (v) => (typeof v === "number" && Number.isFinite(v)) ? (v | 0) : 0

// ---- PersistedCache FFI ---------------------------------------------------------

///|
extern "js" fn ffi_pc_wrap_key(key : @ffi.Js) -> @ffi.Js =
  #| (k) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   const Persistable = req("effect/persistence/Persistable");
  #|   if (k !== null && k !== undefined && typeof k === "object" && Persistable.symbol in k) return k;
  #|   const PrimaryKey = req("effect/PrimaryKey");
  #|   const Equal = req("effect/Equal");
  #|   const Hash = req("effect/Hash");
  #|   const Schema = req("effect/Schema");
  #|   let pk;
  #|   if (typeof k === "string") pk = "s:" + k;
  #|   else if (typeof k === "number") pk = "n:" + k;
  #|   else if (typeof k === "boolean") pk = "b:" + k;
  #|   else {
  #|     try { pk = "j:" + (JSON.stringify(k) ?? String(k)); }
  #|     catch { pk = "u:" + String(k); }
  #|   }
  #|   return {
  #|     __mbt_pc_raw: k,
  #|     __mbt_pc_pk: pk,
  #|     [PrimaryKey.symbol]() { return pk; },
  #|     [Equal.symbol](that) { return that !== null && that !== undefined && typeof that === "object" && that.__mbt_pc_pk === pk; },
  #|     [Hash.symbol]() { return Hash.string(pk); },
  #|     [Persistable.symbol]: { success: Schema.Unknown, error: Schema.Defect() },
  #|   };
  #| }

///|
extern "js" fn ffi_pc_unwrap_key(wk : @ffi.Js) -> @ffi.Js =
  #| (wk) => (wk !== null && wk !== undefined && typeof wk === "object" && "__mbt_pc_raw" in wk) ? wk.__mbt_pc_raw : wk

///|
#module("effect/persistence/PersistedCache")
extern "js" fn ffi_pc_make_raw(
  lookup : (@ffi.Js) -> @ffi.Js,
  opts : @ffi.Js,
) -> @ffi.Js = "make"

///|
extern "js" fn ffi_pc_make_opts(
  store_id : String,
  time_to_live : (@ffi.Js, @ffi.Js) -> @ffi.Js,
  has_capacity : Bool,
  capacity : Int32,
  has_in_memory_ttl : Bool,
  in_memory_ttl : @ffi.Js,
) -> @ffi.Js =
  #| (storeId, timeToLive, hasCap, cap, hasMemTtl, memTtl) => {
  #|   const opts = { storeId, timeToLive };
  #|   if (hasCap) opts.inMemoryCapacity = cap;
  #|   if (hasMemTtl) opts.inMemoryTTL = () => memTtl;
  #|   return opts;
  #| }

///|
fn ffi_pc_make(
  lookup : (@ffi.Js) -> @ffi.Js,
  store_id : String,
  time_to_live : (@ffi.Js, @ffi.Js) -> @ffi.Js,
  has_capacity : Bool,
  capacity : Int32,
  has_in_memory_ttl : Bool,
  in_memory_ttl_ms : Int32,
) -> @ffi.Js {
  let ttl_dur = @ffi.js(@Effect.Duration::millis(in_memory_ttl_ms))
  ffi_pc_make_raw(
    lookup,
    ffi_pc_make_opts(
      store_id, time_to_live, has_capacity, capacity, has_in_memory_ttl, ttl_dur,
    ),
  )
}

///|
extern "js" fn ffi_pc_get(pc : @ffi.Js, wrapped_key : @ffi.Js) -> @ffi.Js =
  #| (pc, wk) => pc.get(wk)

///|
extern "js" fn ffi_pc_invalidate(
  pc : @ffi.Js,
  wrapped_key : @ffi.Js,
) -> @ffi.Js =
  #| (pc, wk) => pc.invalidate(wk)

///|
extern "js" fn ffi_pc_in_memory(pc : @ffi.Js) -> @ffi.Js =
  #| (pc) => pc.inMemory

///|
extern "js" fn ffi_pc_with_memory_persistence(eff : @ffi.Js) -> @ffi.Js =
  #| (eff) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   const Effect = req("effect/Effect");
  #|   const Persistence = req("effect/persistence/Persistence");
  #|   return Effect.provide(eff, Persistence.layerMemory);
  #| }

// ---- PersistedQueue extra FFI ---------------------------------------------------

///|
extern "js" fn ffi_pq_make_factory() -> () -> @ffi.Js =
  #| () => () => import("effect/persistence/PersistedQueue").then((m) => m.makeFactory)

// ---- RateLimiter extra FFI ------------------------------------------------------

///|
extern "js" fn ffi_rl_new_exceeded(
  key : String,
  limit : Int32,
  retry_after : @ffi.Js,
  remaining : Int32,
) -> @ffi.Js =
  #| (key, limit, retryAfter, remaining) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   const RL = req("effect/persistence/RateLimiter");
  #|   return new RL.RateLimitExceeded({ key, limit, retryAfter, remaining });
  #| }

///|
extern "js" fn ffi_rl_new_store_error(message : String) -> @ffi.Js =
  #| (message) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   const RL = req("effect/persistence/RateLimiter");
  #|   return new RL.RateLimitStoreError({ message });
  #| }

///|
extern "js" fn ffi_rl_unwrap_is_exceeded(e : @ffi.Js) -> Bool =
  #| (e) => {
  #|   if (e === null || e === undefined || typeof e !== "object") return false;
  #|   const r = (e.reason && typeof e.reason === "object") ? e.reason : e;
  #|   return r._tag === "RateLimitExceeded";
  #| }

///|
extern "js" fn ffi_rl_unwrap_reason_key(e : @ffi.Js) -> String =
  #| (e) => {
  #|   if (e === null || e === undefined || typeof e !== "object") return "";
  #|   const r = (e.reason && typeof e.reason === "object") ? e.reason : e;
  #|   return typeof r.key === "string" ? r.key : "";
  #| }

///|
extern "js" fn ffi_rl_unwrap_reason_limit(e : @ffi.Js) -> @ffi.Js =
  #| (e) => {
  #|   if (e === null || e === undefined || typeof e !== "object") return 0;
  #|   const r = (e.reason && typeof e.reason === "object") ? e.reason : e;
  #|   return (typeof r.limit === "number" && Number.isFinite(r.limit)) ? (r.limit | 0) : 0;
  #| }

///|
extern "js" fn ffi_rl_unwrap_reason_remaining(e : @ffi.Js) -> @ffi.Js =
  #| (e) => {
  #|   if (e === null || e === undefined || typeof e !== "object") return 0;
  #|   const r = (e.reason && typeof e.reason === "object") ? e.reason : e;
  #|   return (typeof r.remaining === "number" && Number.isFinite(r.remaining)) ? (r.remaining | 0) : 0;
  #| }

///|
extern "js" fn ffi_rl_unwrap_reason_retry_ms(
  e : @ffi.Js,
  to_ms : (@ffi.Js) -> Double,
) -> Double =
  #| (e, toMs) => {
  #|   try {
  #|     if (e === null || e === undefined || typeof e !== "object") return 0.0;
  #|     const r = (e.reason && typeof e.reason === "object") ? e.reason : e;
  #|     const ra = r.retryAfter;
  #|     if (ra === undefined || ra === null) return 0.0;
  #|     const ms = toMs(ra);
  #|     return (typeof ms === "number" && Number.isFinite(ms)) ? ms : 0.0;
  #|   } catch {
  #|     return 0.0;
  #|   }
  #| }

///|
extern "js" fn ffi_rl_make() -> @ffi.Js =
  #| () => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   return req("effect/persistence/RateLimiter").make;
  #| }

///|
extern "js" fn ffi_rl_make_memory_store() -> @ffi.Js =
  #| () => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   return req("effect/persistence/RateLimiter").makeMemoryStore;
  #| }

///|
extern "js" fn ffi_rl_mem_store_store(m : @ffi.Js) -> @ffi.Js =
  #| (m) => m.store

///|
extern "js" fn ffi_rl_mem_store_size(m : @ffi.Js) -> @ffi.Js =
  #| (m) => m.size

///|
fn ffi_rl_store_layer(store : @ffi.Js) -> @ffi.Js {
  @ffi.ffi_layer_succeed(
    @ffi.ffi_service_key_cached(RateLimiterStore::service_id()),
    store,
  )
}

///|
fn ffi_rl_as_layer(rl : @ffi.Js) -> @ffi.Js {
  @ffi.ffi_layer_succeed(
    @ffi.ffi_service_key_cached(RateLimiter::service_id()),
    rl,
  )
}

///|
extern "js" fn ffi_rl_make_with_rate_limiter() -> @ffi.Js =
  #| () => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   return req("effect/persistence/RateLimiter").makeWithRateLimiter;
  #| }

///|
extern "js" fn ffi_rl_apply_limiter(
  with_rl : @ffi.Js,
  key : String,
  limit : Int32,
  window : @ffi.Js,
  tokens : Int32,
  algorithm : String,
  on_exceeded : String,
  eff : @ffi.Js,
) -> @ffi.Js =
  #| (withRl, key, limit, window, tokens, algorithm, onExceeded, eff) =>
  #|   withRl({ key, limit, window, tokens, algorithm, onExceeded })(eff)

// ---- Redis extra FFI ------------------------------------------------------------

///|
extern "js" fn ffi_redis_reserve(redis : @ffi.Js) -> @ffi.Js =
  #| (r) => r.reserve

///|
extern "js" fn ffi_redis_conn_send(
  conn : @ffi.Js,
  command : String,
  args : FixedArray[String],
) -> @ffi.Js =
  #| (c, cmd, args) => c.send(cmd, ...args)

///|
extern "js" fn ffi_redis_conn_eval(conn : @ffi.Js, script : @ffi.Js) -> @ffi.Js =
  #| (c, s) => c.eval(s)

///|
extern "js" fn ffi_redis_conn_eval_args(
  conn : @ffi.Js,
  script : @ffi.Js,
  args : FixedArray[String],
) -> @ffi.Js =
  #| (c, s, args) => c.eval(s)(...args)

///|
extern "js" fn ffi_redis_eval_args(
  redis : @ffi.Js,
  script : @ffi.Js,
  args : FixedArray[String],
) -> @ffi.Js =
  #| (r, s, args) => r.eval(s)(...args)

///|
#module("effect/persistence/Redis")
extern "js" fn ffi_redis_script_raw(
  params_fn : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "script"

///|
extern "js" fn ffi_redis_script_params_fn() -> @ffi.Js =
  #| () => (...args) => args

///|
extern "js" fn ffi_redis_script_opts(
  lua : String,
  number_of_keys : Int32,
) -> @ffi.Js =
  #| (lua, numberOfKeys) => ({ lua, numberOfKeys })
