// expect: ok
// EventLog::memory_layer_in_async tracks projection handler services in RIn
// and discharges them cleanly via Layer::provide.

///|
impl HasLog for @Effect.Provided[Log] with fn log_cap(self) {
  self
}

///|
fn event_log_service_ful_ok() -> @Effect.Layer[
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
  let layer_in : @Effect.Layer[
    @Effect.Provided[@EventLog.EventLog],
    @Effect.NoError,
    @Effect.Provided[Log],
  ] = group.memory_layer_in_async([
    ev.handler_in(fn(s) {
      @Effect.gen(e => {
        let _ = e.bind(log(s))
        s
      })
    }),
  ])
  let log_layer : @Effect.Layer[
    @Effect.Provided[Log],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @Effect.Layer::succeed(Log::{ lines: [], })
  layer_in.provide(log_layer)
}
