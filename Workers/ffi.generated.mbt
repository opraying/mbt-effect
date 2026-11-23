// Generated FFI declarations by scripts/gen-effect.mjs for Workers. Do not edit.

///|
#module("effect/workers/SharedMemory")
extern "js" fn ffi_shared_memory_is_available() -> Bool = "isAvailable"

///|
#module("effect/workers/SharedMemory")
extern "js" fn ffi_shared_memory_is_shared(view_ : ArrayBufferView) -> Bool = "isShared"

///|
#module("effect/workers/SharedMemory")
extern "js" fn ffi_shared_memory_make(
  constructor_ : @ffi.Js,
  length : Int32,
) -> Shared = "make"

///|
#module("effect/workers/SharedMemory")
extern "js" fn ffi_shared_memory_schema(constructor_ : @ffi.Js) -> Declare = "schema"

///|
extern "js" fn ffi_svc_collector_add_all(
  self_ : Collector,
  arg : FixedArray[@ffi.Js],
) -> @ffi.Js =
  #| (self_, _) => self_.addAll(_)

///|
extern "js" fn ffi_svc_collector_add_all_unsafe(
  self_ : Collector,
  arg : FixedArray[@ffi.Js],
) -> @ffi.Js =
  #| (self_, _) => self_.addAllUnsafe(_)

///|
extern "js" fn ffi_svc_collector_read_unsafe(self_ : Collector) -> @ffi.Js =
  #| (self_) => self_.readUnsafe()

///|
extern "js" fn ffi_svc_collector_clear_unsafe(self_ : Collector) -> @ffi.Js =
  #| (self_) => self_.clearUnsafe()

///|
#module("effect/workers/Transferable")
extern "js" fn ffi_transferable_make_collector_unsafe() -> TransferableMakeCollectorUnsafeOut = "makeCollectorUnsafe"

///|
#module("effect/workers/Transferable")
extern "js" fn ffi_transferable_add_all(
  tranferables : FixedArray[@ffi.Js],
) -> @ffi.Js = "addAll"

///|
#module("effect/workers/Transferable")
extern "js" fn ffi_transferable_getter_add_all(f : TransferableF) -> Getter = "getterAddAll"

///|
#module("effect/workers/Transferable")
extern "js" fn ffi_transferable_schema(
  self_ : @ffi.Js,
  f : TransferableF,
) -> Transferable = "schema"

///|
extern "js" fn ffi_svc_worker_platform_spawn(
  self_ : WorkerPlatform,
  id : Int32,
) -> @ffi.Js =
  #| (self_, id) => self_.spawn(id)

///|
#module("effect/workers/Worker")
extern "js" fn ffi_worker_make_unsafe(options : @ffi.Js) -> Worker = "makeUnsafe"

///|
#module("effect/workers/Worker")
extern "js" fn ffi_worker_layer_spawner(spawner : SpawnerFn) -> @ffi.Js = "layerSpawner"

///|
#module("effect/workers/Worker")
extern "js" fn ffi_worker_make_platform() -> WorkerMakePlatformOut = "makePlatform"

///|
#module("effect/workers/WorkerError")
extern "js" fn ffi_worker_error_is_worker_error(u : @ffi.Js) -> Bool = "isWorkerError"

///|
extern "js" fn ffi_svc_worker_runner_platform_start(
  self_ : WorkerRunnerPlatform,
) -> @ffi.Js =
  #| (self_) => self_.start()
