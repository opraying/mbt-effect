///|
test "Workers: ServiceTag IDs, SharedMemory, Collector, and WorkerError" {
  assert_eq(
    @Workers.Collector::service_id(),
    "effect/workers/Transferable/Collector",
  )
  assert_eq(
    @Workers.WorkerPlatform::service_id(),
    "effect/workers/Worker/WorkerPlatform",
  )
  assert_eq(@Workers.Spawner::service_id(), "effect/workers/Worker/Spawner")
  assert_eq(
    @Workers.WorkerRunnerPlatform::service_id(),
    "effect/workers/WorkerRunner/WorkerRunnerPlatform",
  )

  assert_eq(@Workers.shared_memory_is_available(), true)
  assert_eq(@Workers.worker_error_is_worker_error("not-a-worker-error"), false)

  let _ = @Workers.Collector::make_unsafe()
  let _ : @Effect.Layer[
    @Effect.Provided[@Workers.WorkerPlatform],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @Workers.WorkerPlatform::make_in_memory_layer(fn(
    _id,
    _msg : String,
    _reply : (String) -> Unit,
  ) {
    ()
  })

  let eff : @Effect.Effect[Bool, @Effect.NoError, @Effect.NoEnv] = @Effect.gen(g => {
    let avail = @Effect.sync(@Workers.shared_memory_is_available).bind(g)
    let is_err = @Workers.worker_error_is_worker_error(0)
    avail && !is_err
  })
  assert_eq(eff.run_sync(), true)
}

///|
suberror ForeignWorkerBoom {
  ForeignWorkerBoom(String)
}

///|
struct WorkerEnv {
  platform : @Effect.Provided[@Workers.WorkerPlatform]
  spawner : @Effect.Provided[@Workers.Spawner]
}

///|
impl @Workers.HasWorkerPlatform for WorkerEnv with fn worker_platform_cap(self) {
  self.platform
}

///|
impl @Workers.HasSpawner for WorkerEnv with fn spawner_cap(self) {
  self.spawner
}

///|
async test "Workers: in-memory WorkerPlatform message loop, WorkerError guard, SharedMemory, and Collector" {
  // 1. WorkerError::from_raw foreign suberror guard
  let foreign_raw : @ffi.Js = @ffi.js(ForeignWorkerBoom("other"))
  let dec_foreign = @Workers.WorkerError::from_raw(foreign_raw.cast())
  assert_eq(dec_foreign.reason(), "WorkerUnknownError")
  let genuine = @Workers.WorkerError(
    reason="WorkerSendError",
    message="pipe closed",
  )
  assert_eq(@Workers.WorkerError::from_raw(@ffi.js(genuine).cast()), genuine)

  // 2. In-memory WorkerPlatform + Spawner + Worker send/run loop
  let env_layer = @Effect.Layer::merge2(
    @Workers.WorkerPlatform::make_in_memory_layer(fn(
      id,
      msg : String,
      reply : (String) -> Unit,
    ) {
      reply("w\{id}:\{msg}")
    }),
    @Workers.Spawner::layer_in_memory(),
    fn(platform, spawner) { WorkerEnv::{ platform, spawner, } },
  )

  let loop_prog : @Effect.Effect[
    (Bool, Array[String]),
    @Workers.WorkerError,
    WorkerEnv,
  ] = @Effect.gen(g => {
    let platform = @Workers.worker_platform().bind(g)
    let worker = platform.spawn_worker(7).bind(g)
    let done : @State.Deferred[Unit, @Effect.NoError] = @State.Deferred::make().bind_ok(
      g,
    )
    let received : Array[String] = []
    let mut spawned = false
    let fib = worker
      .run(
        fn(reply : String) {
          @Effect.gen(g2 => {
            received.push(reply)
            if received.length() == 2 {
              let _ = done.succeed(()).bind_ok(g2)
            }
          })
        },
        on_spawn=@Effect.sync(fn() { spawned = true }),
      )
      .fork()
      .bind_ok(g)
    worker.send("alpha").bind(g)
    worker.send("beta").bind(g)
    done.wait().bind_ok(g)
    fib.interrupt().bind_ok(g)
    (spawned, received)
  })
  assert_eq(
    loop_prog.provide_layer(env_layer) |> @Async.wait,
    (true, ["w7:alpha", "w7:beta"]),
  )

  // 3. SharedMemory Uint8Array / Int32Array read/write + Schema validation
  let u8 = @Workers.SharedMemory::make_uint8(4)
  assert_eq(u8.length(), 4)
  assert_eq(u8.is_shared(), true)
  u8.write(0, 10)
  u8.write(3, 255)
  assert_eq((u8.read(0), u8.read(3)), (10, 255))
  assert_eq(u8.to_bytes().length(), 4)

  let i32 = @Workers.SharedMemory::make_int32(3)
  assert_eq(i32.is_shared(), true)
  i32.write(1, -123456)
  assert_eq(i32.read(1), -123456)

  let u8_schema = @Workers.SharedMemory::schema_uint8()
  let decoded_u8 = u8_schema.decode_unknown_sync(@Schema.Unknown::from(u8))
  assert_eq(decoded_u8.read(3), 255)
  let plain_rejected = match
    u8_schema.decode_option(
      @Schema.Unknown::from(Bytes::from_array([1, 2, 3, 4])),
    ) {
    None => true
    Some(_) => false
  }
  assert_eq(plain_rejected, true)

  let i32_schema = @Workers.SharedMemory::schema_int32()
  let decoded_i32 = i32_schema.decode_unknown_sync(@Schema.Unknown::from(i32))
  assert_eq(decoded_i32.read(1), -123456)

  // 4. Collector lifecycle: add_all, read, clear
  let collector = @Workers.Collector::make_unsafe()
  let t1 = @Workers.Transferable::from_bytes(Bytes::from_array([1, 2]))
  let t2 = @Workers.Transferable::from_bytes(Bytes::from_array([3, 4]))
  let col_prog : @Effect.Effect[
    (Int32, Int32, Int32),
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @Effect.gen(g => {
    collector.add_all([t1, t2]).bind_ok(g)
    let before = collector.read().bind_ok(g).length()
    let cleared = collector.clear().bind_ok(g).length()
    let after = collector.read().bind_ok(g).length()
    (before, cleared, after)
  })
  assert_eq(col_prog |> @Async.wait, (2, 2, 0))
}

///|
extern "js" fn ffi_test_worker_null_proto_plain() -> @Effect.RawError =
  #| () => Object.create(null)

///|
extern "js" fn ffi_test_worker_null_proto_circular() -> @Effect.RawError =
  #| () => {
  #|   const o = Object.create(null);
  #|   o.self = o;
  #|   return o;
  #| }

///|
async test "Workers: WorkerError::from_raw null-proto guard and Worker::run_in preserves custom suberror" {
  // 1. Plain and circular Object.create(null) must not crash WorkerError::from_raw
  let plain_dec = @Workers.WorkerError::from_raw(
    ffi_test_worker_null_proto_plain(),
  )
  assert_eq(plain_dec.reason(), "WorkerUnknownError")
  let circ_dec = @Workers.WorkerError::from_raw(
    ffi_test_worker_null_proto_circular(),
  )
  assert_eq(circ_dec.reason(), "WorkerUnknownError")
  assert_true(circ_dec.message().length() > 0)

  // 2. Worker::make + Worker::run_in preserves custom MoonBit suberror without clobbering
  let custom_worker : @Workers.Worker = @Workers.Worker::make(
    send=fn(_ : String) { @Effect.succeed(()) },
    run=fn(
      emit : (String) -> @Effect.Effect[
        Unit,
        @Workers.WorkerError,
        @Effect.NoEnv,
      ],
    ) {
      emit("trigger")
    },
  )
  let run_eff : @Effect.Effect[
    @Effect.Exit[Unit, Error],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = custom_worker
    .run_in(fn(
      _msg : String,
    ) -> @Effect.Effect[Unit, ForeignWorkerBoom, @Effect.NoEnv] {
      @Effect.fail(ForeignWorkerBoom("custom"))
    })
    .exit()
  let run_exit = run_eff |> @Async.wait
  let preserved = match run_exit {
    Failure(Fail(ForeignWorkerBoom("custom"))) => true
    _ => false
  }
  assert_true(preserved)
}

///|
async test "Workers: Collector read/clear and WorkerRunner::send_unsafe typecheck" {
  let c = @Workers.Collector::make_unsafe()
  let eff : @Effect.Effect[(Int32, Int32), @Effect.NoError, @Effect.NoEnv] = @Effect.gen(g => {
      let empty_read = c.read().bind_ok(g)
      let empty_clear = c.clear().bind_ok(g)
      (empty_read.length(), empty_clear.length())
    },
  )
  assert_eq(eff |> @Async.wait, (0, 0))
  let _send_ref : (@Workers.WorkerRunner, Int32, String) -> Unit = fn(
    runner,
    port_id,
    msg,
  ) {
    runner.send_unsafe(port_id, msg)
  }
}

///|
async test "Workers: WorkerError constructors, Collector::make, and Transferable schemas" {
  assert_eq(@Workers.WorkerError::spawn("boom").reason(), "WorkerSpawnError")
  assert_eq(@Workers.WorkerError::send("tx").reason(), "WorkerSendError")
  assert_eq(@Workers.WorkerError::receive("rx").reason(), "WorkerReceiveError")
  assert_eq(@Workers.WorkerError::unknown("wat").reason(), "WorkerUnknownError")

  let eff : @Effect.Effect[Int32, @Effect.NoError, @Effect.NoEnv] = @Effect.gen(g => {
      let c = @Workers.Collector::make().bind(g)
      let items = c.read().bind_ok(g)
      items.length()
    },
  )
  assert_eq(eff |> @Async.wait, 0)

  let _u8 = @Workers.transferable_uint8_array_schema()
  let _mp = @Workers.transferable_message_port_schema()
  let _id = @Workers.transferable_image_data_schema()
}
