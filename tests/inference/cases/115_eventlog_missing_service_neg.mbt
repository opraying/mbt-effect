// expect: error 4018 HasLog
// EventLog::memory_layer_in_async requiring HasLog cannot be typed at NoEnv.

///|
fn event_log_missing_service_neg() -> @Effect.Layer[
  @Effect.Provided[@EventLog.EventLog],
  @Effect.NoError,
  @Effect.NoEnv,
] {
  let ev = @EventLog.EventDef::infallible(
    "Ping",
    payload=@Schema.string(),
    success=@Schema.string(),
    primary_key=fn(s) { s },
  )
  let group = @EventLog.EventGroup::empty().add(ev)
  group.memory_layer_in_async([
    ev.handler_in(fn(s) {
      @Effect.gen(e => {
        let _ = e.bind(log(s))
        s
      })
    }),
  ])
}
