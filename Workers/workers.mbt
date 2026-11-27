// Curated typed APIs for `effect/workers/*`: WorkerError, Worker, WorkerRunner,
// WorkerPlatform, Collector, and SharedMemory.

// ---- WorkerError ----------------------------------------------------------------

///|
/// Typed failure raised by worker spawn, send, receive, or runner operations
/// (`effect/workers/WorkerError`).
#derive(Eq, Debug)
pub(all) suberror WorkerError {
  WorkerError(reason~ : String, message~ : String)
}

///|
pub extend WorkerError with Eq::{equal, not_equal}

///|
pub extend WorkerError with Debug::{to_repr}

///|
pub impl Show for WorkerError with fn output(self, logger) {
  let WorkerError(reason~, message~) = self
  if message.length() > 0 {
    logger.write_string("\{reason}: \{message}")
  } else {
    logger.write_string(reason)
  }
}

///|
pub extend WorkerError with Show::{to_string, output}

///|
/// - **Upstream**: `effect/workers/WorkerError.WorkerErrorReason`
pub fn WorkerError::reason(self : WorkerError) -> String {
  let WorkerError(reason~, ..) = self
  reason
}

///|
/// - **Extension**: MoonBit `suberror` / standard trait accessor helper.
pub fn WorkerError::message(self : WorkerError) -> String {
  let WorkerError(message~, ..) = self
  message
}

///|
let sample_worker_error : WorkerError = WorkerError(reason="", message="")

///|
fn decode_worker_error_val(e : @ffi.Js) -> WorkerError {
  if @ffi.ffi_same_proto(e, @ffi.js(sample_worker_error)) {
    return e.cast()
  }
  let reason = match @ffi.ffi_reason_tag(e) {
    Some(r) => r
    None =>
      match @ffi.ffi_error_tag(e) {
        Some(t) => t
        None => "WorkerUnknownError"
      }
  }
  WorkerError(reason~, message=ffi_worker_err_message(e))
}

///|
/// Full-fidelity decoder from a raw upstream `WorkerError` into MoonBit `WorkerError`.
///
/// - **Extension**: MoonBit `suberror` raw error decoder in `opraying/effect/Workers`.
pub fn WorkerError::from_raw(raw : @Effect.RawError) -> WorkerError {
  decode_worker_error_val(@ffi.js(raw))
}

///|
fn decode_worker_error(e : @ffi.Js) -> @ffi.Js {
  if @ffi.ffi_same_proto(e, @ffi.js(sample_worker_error)) {
    e
  } else {
    @ffi.js(decode_worker_error_val(e))
  }
}

///|
fn decode_worker_or_mbt_error(e : @ffi.Js) -> @ffi.Js {
  if @ffi.ffi_same_proto(e, @ffi.js(sample_worker_error)) {
    e
  } else if @ffi.ffi_is_mbt_error(e) {
    e
  } else {
    let err : Error = decode_worker_error_val(e)
    @ffi.js(err)
  }
}

// ---- Worker, WorkerPlatform, Spawner & WorkerRunner -----------------------------

///|
fn transfers_opt_to_js(transfers : ArrayView[Transferable]?) -> @ffi.Js {
  match transfers {
    None => @ffi.ffi_undefined()
    Some(xs) =>
      @ffi.js(FixedArray::makei(xs.length(), fn(i) { @ffi.js(xs[i]) }))
  }
}

///|
/// Opaque handle to a running Effect `Worker` (`effect/workers/Worker.Worker`).
#external
pub type Worker

///|
/// Construct a `Worker` directly from typed `send` and `run` callbacks
/// (`Worker.makeUnsafe`).
///
/// - **Upstream**: `effect/workers/Worker.makeUnsafe`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/workers/Worker#makeUnsafe
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/workers/Worker.ts#L70
pub fn[In, Out] Worker::make(
  send~ : (In) -> @Effect.Effect[Unit, WorkerError, @Effect.NoEnv],
  run~ : ((Out) -> @Effect.Effect[Unit, WorkerError, @Effect.NoEnv]) -> @Effect.Effect[
    Unit,
    WorkerError,
    @Effect.NoEnv,
  ],
) -> Worker {
  let opts = ffi_worker_make_opts(
    fn(raw_in) { @ffi.js(send(raw_in.cast())) },
    fn(emit_js) {
      @ffi.js(
        run(fn(out : Out) {
          @Effect.unsafe_from_js(
            @ffi.ffi_map_error(
              emit_js(@ffi.js(out)),
              decode_worker_or_mbt_error,
            ),
          )
        }),
      )
    },
    @ffi.ffi_flat_map,
  )
  ffi_curated_worker_make_unsafe(opts).cast()
}

///|
/// Send a typed `message` to `self`, optionally passing `transfers` (`Worker.send`).
///
/// - **Upstream**: `effect/workers/Worker.Worker`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/workers/Worker#Worker
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/workers/Worker.ts#L42
pub fn[Msg, R] Worker::send(
  self : Worker,
  message : Msg,
  transfers? : ArrayView[Transferable],
) -> @Effect.Effect[Unit, WorkerError, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map_error(
      ffi_worker_send(
        @ffi.js(self),
        @ffi.js(message),
        transfers_opt_to_js(transfers),
      ),
      decode_worker_error,
    ),
  )
}

///|
/// Run `self`'s incoming message loop with a typed `handler` (`Worker.run`).
///
/// - **Upstream**: `effect/workers/Worker.Worker`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/workers/Worker#Worker
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/workers/Worker.ts#L42
pub fn[Msg, A, R] Worker::run(
  self : Worker,
  handler : (Msg) -> @Effect.Effect[A, WorkerError, @Effect.NoEnv],
  on_spawn? : @Effect.Effect[Unit, @Effect.NoError, @Effect.NoEnv],
) -> @Effect.Effect[Unit, WorkerError, R] {
  let on_spawn_js : @ffi.Js = match on_spawn {
    Some(eff) => @ffi.js(eff)
    None => @ffi.ffi_undefined()
  }
  @Effect.unsafe_from_js(
    @ffi.ffi_map_error(
      ffi_worker_run(
        @ffi.js(self),
        fn(raw) { @ffi.js(handler(raw.cast())) },
        on_spawn_js,
      ),
      decode_worker_error,
    ),
  )
}

///|
/// Run `self`'s incoming message loop with a service-ful `handler` requiring `R`
/// and raising any `E : Error` (`Worker.run`).
///
/// - **Extension**: Service-ful typed `Worker::run` wrapper in `opraying/effect/Workers`.
pub fn[Msg, A, E : Error, R] Worker::run_in(
  self : Worker,
  handler : (Msg) -> @Effect.Effect[A, E, R],
  on_spawn? : @Effect.Effect[Unit, @Effect.NoError, @Effect.NoEnv],
) -> @Effect.Effect[Unit, Error, R] {
  let on_spawn_js : @ffi.Js = match on_spawn {
    Some(eff) => @ffi.js(eff)
    None => @ffi.ffi_undefined()
  }
  @Effect.unsafe_from_js(
    @ffi.ffi_map_error(
      ffi_worker_run(
        @ffi.js(self),
        fn(raw) { @ffi.js(handler(raw.cast()).widen()) },
        on_spawn_js,
      ),
      decode_worker_or_mbt_error,
    ),
  )
}

///|
/// Spawn a worker with numeric `id` from `self`, decoding failures into `WorkerError`
/// (`WorkerPlatform.spawn`).
///
/// - **Upstream**: `effect/workers/Worker.WorkerPlatform.spawn`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/workers/Worker#WorkerPlatform
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/workers/Worker.ts#L31
pub fn[R : HasSpawner] WorkerPlatform::spawn_worker(
  self : WorkerPlatform,
  id : Int32,
) -> @Effect.Effect[Worker, WorkerError, R] {
  let _cap : (R) -> @Effect.Provided[Spawner] = HasSpawner::spawner_cap
  @Effect.unsafe_from_js(
    @ffi.ffi_map_error(
      ffi_worker_platform_spawn(@ffi.js(self), id),
      decode_worker_error,
    ),
  )
}

///|
/// Build an in-memory `WorkerPlatform` layer backed by upstream `Worker.makePlatform`,
/// dispatching posted messages for worker `id` to `handler(id, input, reply)` so pure
/// MoonBit code can exercise full worker lifecycle & message loops without OS threads.
///
/// - **Extension**: In-memory `WorkerPlatform` layer builder in `opraying/effect/Workers`.
pub fn[In, Out, E, RIn] WorkerPlatform::make_in_memory_layer(
  handler : (Int32, In, (Out) -> Unit) -> Unit,
) -> @Effect.Layer[@Effect.Provided[WorkerPlatform], E, RIn] {
  let platform : WorkerPlatform = ffi_in_memory_worker_platform(
    ffi_curated_worker_make_platform,
    fn(id_js, payload_js, reply_js) {
      let id = @ffi.ffi_to_int32(id_js)
      handler(id, payload_js.cast(), fn(out : Out) { reply_js(@ffi.js(out)) })
    },
    @ffi.ffi_succeed,
    @ffi.ffi_sync,
  ).cast()
  @Effect.Layer::succeed(platform)
}

///|
/// Build an in-memory `Spawner` layer pairing with `WorkerPlatform::make_in_memory_layer`
/// (`Worker.layerSpawner`).
///
/// - **Upstream**: `effect/workers/Worker.layerSpawner`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/workers/Worker#layerSpawner
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/workers/Worker.ts#L142
pub fn[E, RIn] Spawner::layer_in_memory() -> @Effect.Layer[
  @Effect.Provided[Spawner],
  E,
  RIn,
] {
  @Effect.unsafe_layer_from_js(
    ffi_curated_worker_layer_spawner(ffi_in_memory_spawner_fn()),
  )
}

///|
/// Construct a `WorkerRunner` from typed `send` and `run` callbacks.
///
/// - **Extension**: Typed `WorkerRunner` constructor in `opraying/effect/Workers`.
pub fn[In, Out] WorkerRunner::make(
  send~ : (Int32, Out) -> @Effect.Effect[Unit, @Effect.NoError, @Effect.NoEnv],
  run~ : ((Int32, In) -> @Effect.Effect[Unit, WorkerError, @Effect.NoEnv]) -> @Effect.Effect[
    Unit,
    WorkerError,
    @Effect.NoEnv,
  ],
) -> WorkerRunner {
  ffi_worker_runner_make(
    fn(port_js, out_js) {
      @ffi.js(send(@ffi.ffi_to_int32(port_js), out_js.cast()))
    },
    fn(emit_js) {
      @ffi.js(
        run(fn(port_id : Int32, input : In) {
          @Effect.unsafe_from_js(
            @ffi.ffi_map_error(
              emit_js(@ffi.js(port_id), @ffi.js(input)),
              decode_worker_or_mbt_error,
            ),
          )
        }),
      )
    },
  ).cast()
}

///|
/// Send a typed outbound `message` on `port_id` from a `WorkerRunner` (`WorkerRunner.send`).
///
/// - **Upstream**: `effect/workers/WorkerRunner.WorkerRunner`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/workers/WorkerRunner#WorkerRunner
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/workers/WorkerRunner.ts#L24
pub fn[Msg, E, R] WorkerRunner::send(
  self : WorkerRunner,
  port_id : Int32,
  message : Msg,
  transfers? : ArrayView[Transferable],
) -> @Effect.Effect[Unit, E, R] {
  @Effect.unsafe_from_js(
    ffi_worker_runner_send(
      @ffi.js(self),
      port_id,
      @ffi.js(message),
      transfers_opt_to_js(transfers),
    ),
  )
}

///|
/// Run `self`'s inbound message handler loop (`WorkerRunner.run`).
///
/// - **Upstream**: `effect/workers/WorkerRunner.WorkerRunner`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/workers/WorkerRunner#WorkerRunner
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/workers/WorkerRunner.ts#L24
pub fn[Msg, A, R] WorkerRunner::run(
  self : WorkerRunner,
  handler : (Int32, Msg) -> @Effect.Effect[A, WorkerError, @Effect.NoEnv],
) -> @Effect.Effect[Unit, WorkerError, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map_error(
      ffi_worker_runner_run(@ffi.js(self), fn(port_js, msg_js) {
        @ffi.js(handler(@ffi.ffi_to_int32(port_js), msg_js.cast()))
      }),
      decode_worker_error,
    ),
  )
}

///|
/// Run `self`'s inbound message handler loop with a service-ful handler requiring `R`
/// and raising any `E : Error` (`WorkerRunner.run`).
///
/// - **Extension**: Service-ful typed `WorkerRunner::run` wrapper in `opraying/effect/Workers`.
pub fn[Msg, A, E : Error, R] WorkerRunner::run_in(
  self : WorkerRunner,
  handler : (Int32, Msg) -> @Effect.Effect[A, E, R],
) -> @Effect.Effect[Unit, Error, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map_error(
      ffi_worker_runner_run(@ffi.js(self), fn(port_js, msg_js) {
        @ffi.js(handler(@ffi.ffi_to_int32(port_js), msg_js.cast()).widen())
      }),
      decode_worker_or_mbt_error,
    ),
  )
}

// ---- Transferable & Collector ---------------------------------------------------

///|
/// Extract the backing `ArrayBuffer` of `bytes` as a `Transferable`.
///
/// - **Extension**: Typed `Transferable` helper in `opraying/effect/Workers`.
pub fn Transferable::from_bytes(bytes : Bytes) -> Transferable {
  ffi_transferable_from_bytes(bytes).cast()
}

///|
/// Synchronously create a fresh mutable `Collector` (`Transferable.makeCollectorUnsafe`).
///
/// - **Upstream**: `effect/workers/Transferable.makeCollectorUnsafe`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/workers/Transferable#makeCollectorUnsafe
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/workers/Transferable.ts#L48
pub fn Collector::make_unsafe() -> Collector {
  ffi_curated_make_collector_unsafe().cast()
}

///|
/// Effectfully read all collected `Transferable` items from `self` (`Collector.read`).
///
/// - **Upstream**: `effect/workers/Transferable.Collector.read`
pub fn[E, R] Collector::read(
  self : Collector,
) -> @Effect.Effect[Array[Transferable], E, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(ffi_collector_read(@ffi.js(self)), fn(raw) {
      let arr : FixedArray[Transferable] = raw.cast()
      @ffi.js(Array::from_fixed_array(arr))
    }),
  )
}

///|
/// Effectfully drain and return all collected `Transferable` items from `self` (`Collector.clear`).
///
/// - **Upstream**: `effect/workers/Transferable.Collector.clear`
pub fn[E, R] Collector::clear(
  self : Collector,
) -> @Effect.Effect[Array[Transferable], E, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(ffi_collector_clear(@ffi.js(self)), fn(raw) {
      let arr : FixedArray[Transferable] = raw.cast()
      @ffi.js(Array::from_fixed_array(arr))
    }),
  )
}

// ---- SharedMemory ---------------------------------------------------------------

///|
/// Error raised when allocating shared memory fails (`effect/workers/SharedMemory.SharedMemoryError`).
#derive(Eq, Debug)
pub(all) suberror SharedMemoryError {
  SharedMemoryError(message~ : String)
}

///|
pub extend SharedMemoryError with Eq::{equal, not_equal}

///|
pub extend SharedMemoryError with Debug::{to_repr}

///|
pub impl Show for SharedMemoryError with fn output(self, logger) {
  let SharedMemoryError(message~) = self
  logger.write_string(message)
}

///|
pub extend SharedMemoryError with Show::{to_string, output}

///|
/// - **Extension**: MoonBit `suberror` / standard trait accessor helper.
pub fn SharedMemoryError::message(self : SharedMemoryError) -> String {
  let SharedMemoryError(message~) = self
  message
}

///|
let sample_shared_memory_error : SharedMemoryError = SharedMemoryError(
  message="",
)

///|
/// Full-fidelity decoder from a raw upstream `SharedMemoryError` into MoonBit `SharedMemoryError`.
///
/// - **Extension**: MoonBit `suberror` raw error decoder in `opraying/effect/Workers`.
pub fn SharedMemoryError::from_raw(raw : @Effect.RawError) -> SharedMemoryError {
  let e = @ffi.js(raw)
  if @ffi.ffi_same_proto(e, @ffi.js(sample_shared_memory_error)) {
    e.cast()
  } else {
    SharedMemoryError(message=@ffi.ffi_error_message(e))
  }
}

///|
/// Namespace handle for typed `SharedMemory` constructors and schemas.
#external
pub type SharedMemory

///|
/// `Uint8Array` backed by a `SharedArrayBuffer` (`SharedMemory.Shared<Uint8Array>`).
#external
pub type SharedUint8Array

///|
/// `Int32Array` backed by a `SharedArrayBuffer` (`SharedMemory.Shared<Int32Array>`).
#external
pub type SharedInt32Array

///|
/// Allocate a zero-filled `Uint8Array` of `length` bytes backed by a `SharedArrayBuffer`
/// (`SharedMemory.make(Uint8Array, length)`).
///
/// - **Upstream**: `effect/workers/SharedMemory.make`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/workers/SharedMemory#make
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/workers/SharedMemory.ts#L194
pub fn SharedMemory::make_uint8(
  length : Int32,
) -> SharedUint8Array raise SharedMemoryError {
  let res = ffi_workers_try(fn() {
    ffi_curated_shared_memory_make(ffi_uint8_array_ctor(), length)
  })
  if ffi_workers_try_ok(res) {
    ffi_workers_try_val(res).cast()
  } else {
    raise SharedMemoryError(message=ffi_workers_try_err(res))
  }
}

///|
/// Allocate a zero-filled `Int32Array` of `length` elements backed by a `SharedArrayBuffer`
/// (`SharedMemory.make(Int32Array, length)`).
///
/// - **Upstream**: `effect/workers/SharedMemory.make`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/workers/SharedMemory#make
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/workers/SharedMemory.ts#L194
pub fn SharedMemory::make_int32(
  length : Int32,
) -> SharedInt32Array raise SharedMemoryError {
  let res = ffi_workers_try(fn() {
    ffi_curated_shared_memory_make(ffi_int32_array_ctor(), length)
  })
  if ffi_workers_try_ok(res) {
    ffi_workers_try_val(res).cast()
  } else {
    raise SharedMemoryError(message=ffi_workers_try_err(res))
  }
}

///|
/// Worker-message schema validating a `Uint8Array` backed by a `SharedArrayBuffer`
/// (`SharedMemory.schema(Uint8Array)`).
///
/// - **Upstream**: `effect/workers/SharedMemory.schema`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/workers/SharedMemory#schema
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/workers/SharedMemory.ts#L221
pub fn SharedMemory::schema_uint8() -> @Schema.Schema[
  SharedUint8Array,
  SharedUint8Array,
] {
  ffi_curated_shared_memory_schema(ffi_uint8_array_ctor()).cast()
}

///|
/// Worker-message schema validating an `Int32Array` backed by a `SharedArrayBuffer`
/// (`SharedMemory.schema(Int32Array)`).
///
/// - **Upstream**: `effect/workers/SharedMemory.schema`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/workers/SharedMemory#schema
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/workers/SharedMemory.ts#L221
pub fn SharedMemory::schema_int32() -> @Schema.Schema[
  SharedInt32Array,
  SharedInt32Array,
] {
  ffi_curated_shared_memory_schema(ffi_int32_array_ctor()).cast()
}

///|
/// - **Extension**: Typed `SharedUint8Array` length accessor in `opraying/effect/Workers`.
pub fn SharedUint8Array::length(self : SharedUint8Array) -> Int32 {
  @ffi.ffi_to_int32(ffi_typed_array_len(@ffi.js(self)))
}

///|
/// - **Extension**: Typed `SharedUint8Array` element read helper in `opraying/effect/Workers`.
pub fn SharedUint8Array::read(self : SharedUint8Array, index : Int32) -> Int32 {
  @ffi.ffi_to_int32(ffi_typed_array_get(@ffi.js(self), index))
}

///|
/// - **Extension**: Typed `SharedUint8Array` element write helper in `opraying/effect/Workers`.
pub fn SharedUint8Array::write(
  self : SharedUint8Array,
  index : Int32,
  value : Int32,
) -> Unit {
  ffi_typed_array_set(@ffi.js(self), index, value)
}

///|
/// - **Extension**: Copy `self` into an owned MoonBit `Bytes` value in `opraying/effect/Workers`.
pub fn SharedUint8Array::to_bytes(self : SharedUint8Array) -> Bytes {
  ffi_uint8_to_bytes(@ffi.js(self))
}

///|
/// - **Upstream**: `effect/workers/SharedMemory.isShared`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/workers/SharedMemory#isShared
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/workers/SharedMemory.ts#L168
pub fn SharedUint8Array::is_shared(self : SharedUint8Array) -> Bool {
  ffi_curated_shared_memory_is_shared(@ffi.js(self))
}

///|
/// - **Extension**: Typed `SharedInt32Array` length accessor in `opraying/effect/Workers`.
pub fn SharedInt32Array::length(self : SharedInt32Array) -> Int32 {
  @ffi.ffi_to_int32(ffi_typed_array_len(@ffi.js(self)))
}

///|
/// - **Extension**: Typed `SharedInt32Array` element read helper in `opraying/effect/Workers`.
pub fn SharedInt32Array::read(self : SharedInt32Array, index : Int32) -> Int32 {
  @ffi.ffi_to_int32(ffi_typed_array_get(@ffi.js(self), index))
}

///|
/// - **Extension**: Typed `SharedInt32Array` element write helper in `opraying/effect/Workers`.
pub fn SharedInt32Array::write(
  self : SharedInt32Array,
  index : Int32,
  value : Int32,
) -> Unit {
  ffi_typed_array_set(@ffi.js(self), index, value)
}

///|
/// - **Upstream**: `effect/workers/SharedMemory.isShared`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/workers/SharedMemory#isShared
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/workers/SharedMemory.ts#L168
pub fn SharedInt32Array::is_shared(self : SharedInt32Array) -> Bool {
  ffi_curated_shared_memory_is_shared(@ffi.js(self))
}

///|
/// Synchronously send an outbound `message` on `port_id` from a `WorkerRunner` (`WorkerRunner.sendUnsafe`).
///
/// - **Upstream**: `effect/workers/WorkerRunner.WorkerRunner.sendUnsafe`
pub fn[Msg] WorkerRunner::send_unsafe(
  self : WorkerRunner,
  port_id : Int32,
  message : Msg,
  transfers? : ArrayView[Transferable],
) -> Unit {
  ffi_worker_runner_send_unsafe(
    @ffi.js(self),
    port_id,
    @ffi.js(message),
    transfers_opt_to_js(transfers),
  )
}

///|
/// Construct a `WorkerError` representing a worker spawn failure (`effect/workers/WorkerError.WorkerSpawnError`).
///
/// - **Upstream**: `effect/workers/WorkerError.WorkerSpawnError`
pub fn WorkerError::spawn(message : String) -> WorkerError {
  WorkerError(reason="WorkerSpawnError", message~)
}

///|
/// Construct a `WorkerError` representing a worker send failure (`effect/workers/WorkerError.WorkerSendError`).
///
/// - **Upstream**: `effect/workers/WorkerError.WorkerSendError`
pub fn WorkerError::send(message : String) -> WorkerError {
  WorkerError(reason="WorkerSendError", message~)
}

///|
/// Construct a `WorkerError` representing a worker receive failure (`effect/workers/WorkerError.WorkerReceiveError`).
///
/// - **Upstream**: `effect/workers/WorkerError.WorkerReceiveError`
pub fn WorkerError::receive(message : String) -> WorkerError {
  WorkerError(reason="WorkerReceiveError", message~)
}

///|
/// Construct a `WorkerError` representing an unknown worker failure (`effect/workers/WorkerError.WorkerUnknownError`).
///
/// - **Upstream**: `effect/workers/WorkerError.WorkerUnknownError`
pub fn WorkerError::unknown(message : String) -> WorkerError {
  WorkerError(reason="WorkerUnknownError", message~)
}

///|
/// Effectfully construct a `Transferable` `Collector` (`effect/workers/Transferable.makeCollector`).
///
/// - **Upstream**: `effect/workers/Transferable.makeCollector`
pub fn[E, R] Collector::make() -> @Effect.Effect[Collector, E, R] {
  @Effect.unsafe_from_js(ffi_workers_const("Transferable", "makeCollector"))
}

///|
/// Schema marking a `Uint8Array` / `Bytes` payload for zero-copy transfer (`effect/workers/Transferable.Uint8Array`).
///
/// - **Upstream**: `effect/workers/Transferable.Uint8Array`
pub fn transferable_uint8_array_schema() -> @Schema.Schema[Bytes, Bytes] {
  @Schema.unsafe_from_js(ffi_workers_const("Transferable", "Uint8Array"))
}

///|
/// Schema marking a Web `MessagePort` for zero-copy transfer (`effect/workers/Transferable.MessagePort`).
///
/// - **Upstream**: `effect/workers/Transferable.MessagePort`
pub fn transferable_message_port_schema() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  @Schema.unsafe_from_js(ffi_workers_const("Transferable", "MessagePort"))
}

///|
/// Schema marking a Web `ImageData` for zero-copy transfer (`effect/workers/Transferable.ImageData`).
///
/// - **Upstream**: `effect/workers/Transferable.ImageData`
pub fn transferable_image_data_schema() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  @Schema.unsafe_from_js(ffi_workers_const("Transferable", "ImageData"))
}

///|
/// Return `true` if this `WorkerRunner` tracks a `disconnects` queue (`WorkerRunner.disconnects`).
///
/// - **Upstream**: `effect/workers/WorkerRunner.WorkerRunner.disconnects`
pub fn WorkerRunner::has_disconnects(self : WorkerRunner) -> Bool {
  ffi_worker_runner_has_disconnects(@ffi.js(self))
}
