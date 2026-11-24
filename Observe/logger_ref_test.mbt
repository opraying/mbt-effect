///|
test "Observe: CurrentLoggers::from_array overrides Logger.CurrentLoggers" {
  let seen : Array[String] = []
  let logger = @Observe.Logger::make(fn(entry) { seen.push(entry.message) })
  let loggers = @Observe.CurrentLoggers::from_array([logger])
  let prog : @Effect.Effect[Bool, @Effect.NoError, @Effect.NoEnv] = @Observe.current_loggers_override()
    .provide_upstream_reference(loggers)
    .map(fn(o) { o is Some(_) })
  assert_eq(prog.run_sync(), true)
}
