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
  assert_eq(
    @Workers.worker_error_is_worker_error(
      @Schema.Unknown::from("not-a-worker-error"),
    ),
    false,
  )

  let _ = @Workers.transferable_make_collector_unsafe()
  let _ = @Workers.worker_make_platform()

  let eff : @Effect.Effect[Bool, @Effect.NoError, @Effect.NoEnv] = @Effect.gen(g => {
    let avail = @Effect.sync(@Workers.shared_memory_is_available).bind(g)
    let is_err = @Workers.worker_error_is_worker_error(@Schema.Unknown::from(0))
    avail && !is_err
  })
  assert_eq(eff.run_sync(), true)
}
