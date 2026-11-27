// expect: ok
// Rpc::handler_in tracks required services into RpcGroup::to_layer_in and
// discharges them cleanly with Layer::provide.

///|
impl HasLog for @Effect.Provided[Log] with fn log_cap(self) {
  self
}

///|
fn rpc_service_ful_ok() -> @Effect.Layer[
  @Effect.Provided[@Rpc.RpcHandlers],
  @Effect.NoError,
  @Effect.NoEnv,
] {
  let ping = @Rpc.Rpc::infallible(
    "Ping",
    payload=@Schema.string(),
    success=@Schema.string(),
  )
  let group = @Rpc.RpcGroup::empty().add(ping)
  let handlers : @Effect.Layer[
    @Effect.Provided[@Rpc.RpcHandlers],
    @Effect.NoError,
    @Effect.Provided[Log],
  ] = group.to_layer_in([
    ping.handler_in(fn(s) {
      @Effect.gen(e => {
        let _ = e.bind(log(s))
        "pong:" + s
      })
    }),
  ])
  let log_layer : @Effect.Layer[
    @Effect.Provided[Log],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @Effect.Layer::succeed(Log::{ lines: [], })
  handlers.provide(log_layer)
}
