// Hand-written JS FFI helpers for Workers (`effect/workers/*`).

///|
#module("effect/workers/Worker")
extern "js" fn ffi_curated_worker_make_unsafe(options : @ffi.Js) -> @ffi.Js = "makeUnsafe"

///|
#module("effect/workers/Worker")
extern "js" fn ffi_curated_worker_make_platform() -> (@ffi.Js) -> @ffi.Js = "makePlatform"

///|
#module("effect/workers/Worker")
extern "js" fn ffi_curated_worker_layer_spawner(spawner : @ffi.Js) -> @ffi.Js = "layerSpawner"

///|
#module("effect/workers/Transferable")
extern "js" fn ffi_curated_make_collector_unsafe() -> @ffi.Js = "makeCollectorUnsafe"

///|
#module("effect/workers/SharedMemory")
extern "js" fn ffi_curated_shared_memory_make(
  ctor : @ffi.Js,
  length : Int32,
) -> @ffi.Js = "make"

///|
#module("effect/workers/SharedMemory")
extern "js" fn ffi_curated_shared_memory_schema(ctor : @ffi.Js) -> @ffi.Js = "schema"

///|
#module("effect/workers/SharedMemory")
extern "js" fn ffi_curated_shared_memory_is_shared(view_ : @ffi.Js) -> Bool = "isShared"

///|
extern "js" fn ffi_workers_try(thunk : () -> @ffi.Js) -> @ffi.Js =
  #| (thunk) => {
  #|   try { return { ok: true, value: thunk() }; }
  #|   catch (e) {
  #|     let msg;
  #|     if (e && typeof e.message === "string") msg = e.message;
  #|     else {
  #|       try { msg = String(e); }
  #|       catch { msg = Object.prototype.toString.call(e); }
  #|     }
  #|     return { ok: false, error: msg };
  #|   }
  #| }

///|
extern "js" fn ffi_workers_try_ok(res : @ffi.Js) -> Bool =
  #| (res) => res.ok === true

///|
extern "js" fn ffi_workers_try_val(res : @ffi.Js) -> @ffi.Js =
  #| (res) => res.value

///|
extern "js" fn ffi_workers_try_err(res : @ffi.Js) -> String =
  #| (res) => res.error

///|
extern "js" fn ffi_worker_err_message(e : @ffi.Js) -> String =
  #| (e) => {
  #|   if (e !== null && typeof e === "object") {
  #|     if (e.reason && typeof e.reason.message === "string") return e.reason.message;
  #|     if (typeof e.message === "string") return e.message;
  #|     try {
  #|       const s = JSON.stringify(e);
  #|       if (typeof s === "string") return s;
  #|     } catch {}
  #|   }
  #|   try {
  #|     return String(e);
  #|   } catch {
  #|     return Object.prototype.toString.call(e);
  #|   }
  #| }

///|
extern "js" fn ffi_worker_make_opts(
  send_fn : (@ffi.Js) -> @ffi.Js,
  run_fn : ((@ffi.Js) -> @ffi.Js) -> @ffi.Js,
  flat_map : (@ffi.Js, (@ffi.Js) -> @ffi.Js) -> @ffi.Js,
) -> @ffi.Js =
  #| (send, run, flatMap) => ({
  #|   send: (msg) => send(msg),
  #|   run: (platformHandler) => flatMap(platformHandler([0]), () => run((out) => platformHandler([1, out])))
  #| })

///|
extern "js" fn ffi_worker_send(
  worker : @ffi.Js,
  msg : @ffi.Js,
  transfers : @ffi.Js,
) -> @ffi.Js =
  #| (w, msg, transfers) => transfers === undefined ? w.send(msg) : w.send(msg, transfers)

///|
extern "js" fn ffi_worker_run(
  worker : @ffi.Js,
  handler : (@ffi.Js) -> @ffi.Js,
  on_spawn : @ffi.Js,
) -> @ffi.Js =
  #| (w, handler, onSpawn) => onSpawn === undefined ? w.run(handler) : w.run(handler, { onSpawn })

///|
extern "js" fn ffi_worker_platform_spawn(
  platform : @ffi.Js,
  id : Int32,
) -> @ffi.Js =
  #| (platform, id) => platform.spawn(id)

///|
extern "js" fn ffi_in_memory_worker_platform(
  make_plat : () -> (@ffi.Js) -> @ffi.Js,
  handler : (@ffi.Js, @ffi.Js, (@ffi.Js) -> Unit) -> Unit,
  succeed : (@ffi.Js) -> @ffi.Js,
  sync_fn : (() -> @ffi.Js) -> @ffi.Js,
) -> @ffi.Js =
  #| (makePlatform, handler, succeed, syncEff) => makePlatform()({
  #|   setup: ({ worker }) => succeed({
  #|     id: worker && typeof worker === "object" && typeof worker.id === "number" ? (worker.id | 0) : (worker | 0),
  #|     emit: null,
  #|     postMessage(msg) {
  #|       const payload = Array.isArray(msg) ? msg[1] : msg;
  #|       const self = this;
  #|       queueMicrotask(() => {
  #|         handler(self.id, payload, (out) => {
  #|           if (self.emit) self.emit([1, out]);
  #|         });
  #|       });
  #|     }
  #|   }),
  #|   listen: ({ port, emit }) => syncEff(() => {
  #|     port.emit = emit;
  #|     queueMicrotask(() => { emit([0]); });
  #|     return undefined;
  #|   })
  #| })

///|
extern "js" fn ffi_in_memory_spawner_fn() -> @ffi.Js =
  #| () => (id) => ({ id })

///|
extern "js" fn ffi_worker_runner_make(
  send_fn : (@ffi.Js, @ffi.Js) -> @ffi.Js,
  run_fn : ((@ffi.Js, @ffi.Js) -> @ffi.Js) -> @ffi.Js,
) -> @ffi.Js =
  #| (send, run) => ({
  #|   send: (portId, msg) => send(portId, msg),
  #|   sendUnsafe: () => {},
  #|   run: (handler) => run((portId, msg) => handler(portId, msg))
  #| })

///|
extern "js" fn ffi_worker_runner_send(
  runner : @ffi.Js,
  port_id : Int32,
  msg : @ffi.Js,
  transfers : @ffi.Js,
) -> @ffi.Js =
  #| (r, portId, msg, transfers) => transfers === undefined ? r.send(portId, msg) : r.send(portId, msg, transfers)

///|
extern "js" fn ffi_worker_runner_run(
  runner : @ffi.Js,
  handler : (@ffi.Js, @ffi.Js) -> @ffi.Js,
) -> @ffi.Js =
  #| (r, handler) => r.run((portId, msg) => handler(portId, msg))

///|
extern "js" fn ffi_collector_read(collector : @ffi.Js) -> @ffi.Js =
  #| (c) => c.read

///|
extern "js" fn ffi_collector_clear(collector : @ffi.Js) -> @ffi.Js =
  #| (c) => c.clear

///|
extern "js" fn ffi_transferable_from_bytes(bytes : Bytes) -> @ffi.Js =
  #| (b) => b.buffer

///|
extern "js" fn ffi_uint8_array_ctor() -> @ffi.Js =
  #| () => Uint8Array

///|
extern "js" fn ffi_int32_array_ctor() -> @ffi.Js =
  #| () => Int32Array

///|
extern "js" fn ffi_typed_array_len(arr : @ffi.Js) -> @ffi.Js =
  #| (a) => a.length

///|
extern "js" fn ffi_typed_array_get(arr : @ffi.Js, idx : Int32) -> @ffi.Js =
  #| (a, i) => a[i]

///|
extern "js" fn ffi_typed_array_set(
  arr : @ffi.Js,
  idx : Int32,
  val : Int32,
) -> Unit =
  #| (a, i, v) => { a[i] = v }

///|
extern "js" fn ffi_uint8_to_bytes(arr : @ffi.Js) -> Bytes =
  #| (a) => new Uint8Array(a)

///|
extern "js" fn ffi_worker_runner_send_unsafe(
  runner : @ffi.Js,
  port_id : Int32,
  msg : @ffi.Js,
  transfers : @ffi.Js,
) -> Unit =
  #| (r, portId, msg, transfers) => { if (typeof r.sendUnsafe === "function") { transfers === undefined ? r.sendUnsafe(portId, msg) : r.sendUnsafe(portId, msg, transfers); } }

///|
extern "js" fn ffi_workers_const(
  mod_name : String,
  export_name : String,
) -> @ffi.Js =
  #| (modName, exportName) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   return req("effect/workers/" + modName)[exportName];
  #| }

///|
extern "js" fn ffi_worker_runner_has_disconnects(runner : @ffi.Js) -> Bool =
  #| (r) => Boolean(r && r.disconnects !== undefined)
