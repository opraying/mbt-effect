// expect: error 4018 HasSpawner
// Spawning a worker via WorkerPlatform::spawn_worker requires @Workers.HasSpawner in R.

///|
fn missing_spawner(
  platform : @Workers.WorkerPlatform,
) -> @Effect.Effect[@Workers.Worker, @Workers.WorkerError, @Effect.NoEnv] {
  platform.spawn_worker(0)
}
