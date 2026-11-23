// Generated FFI declarations by scripts/gen-effect.mjs for Workers. Do not edit.

///|
#module("effect/workers/SharedMemory")
extern "js" fn ffi_shared_memory_is_available() -> @ffi.Js = "isAvailable"

///|
#module("effect/workers/SharedMemory")
extern "js" fn ffi_shared_memory_is_shared(view_ : @ffi.Js) -> @ffi.Js = "isShared"

///|
#module("effect/workers/SharedMemory")
extern "js" fn ffi_shared_memory_make(
  constructor_ : @ffi.Js,
  length : @ffi.Js,
) -> @ffi.Js = "make"

///|
#module("effect/workers/SharedMemory")
extern "js" fn ffi_shared_memory_schema(constructor_ : @ffi.Js) -> @ffi.Js = "schema"

///|
extern "js" fn ffi_svc_collector_add_all(
  self_ : @ffi.Js,
  arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, _) => self_.addAll(_)

///|
extern "js" fn ffi_svc_collector_add_all_unsafe(
  self_ : @ffi.Js,
  arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, _) => self_.addAllUnsafe(_)

///|
extern "js" fn ffi_svc_collector_read_unsafe(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.readUnsafe()

///|
extern "js" fn ffi_svc_collector_clear_unsafe(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.clearUnsafe()

///|
#module("effect/workers/Transferable")
extern "js" fn ffi_transferable_make_collector_unsafe() -> @ffi.Js = "makeCollectorUnsafe"

///|
#module("effect/workers/Transferable")
extern "js" fn ffi_transferable_add_all(tranferables : @ffi.Js) -> @ffi.Js = "addAll"

///|
#module("effect/workers/Transferable")
extern "js" fn ffi_transferable_getter_add_all(f : @ffi.Js) -> @ffi.Js = "getterAddAll"

///|
#module("effect/workers/Transferable")
extern "js" fn ffi_transferable_schema(self_ : @ffi.Js, f : @ffi.Js) -> @ffi.Js = "schema"

///|
extern "js" fn ffi_svc_worker_platform_spawn(
  self_ : @ffi.Js,
  id : @ffi.Js,
) -> @ffi.Js =
  #| (self_, id) => self_.spawn(id)

///|
#module("effect/workers/Worker")
extern "js" fn ffi_worker_make_unsafe(options : @ffi.Js) -> @ffi.Js = "makeUnsafe"

///|
#module("effect/workers/Worker")
extern "js" fn ffi_worker_layer_spawner(spawner : @ffi.Js) -> @ffi.Js = "layerSpawner"

///|
#module("effect/workers/Worker")
extern "js" fn ffi_worker_make_platform() -> @ffi.Js = "makePlatform"

///|
#module("effect/workers/WorkerError")
extern "js" fn ffi_worker_error_is_worker_error(u : @ffi.Js) -> @ffi.Js = "isWorkerError"

///|
extern "js" fn ffi_svc_worker_runner_platform_start(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.start()
