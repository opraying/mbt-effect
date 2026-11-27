// expect: error 4018 HasLog
// Building a service-ful RpcGroup::to_layer_in requiring HasLog at NoEnv must fail at compile time.

///|
fn rpc_missing_service_neg() -> @Effect.Layer[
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
  group.to_layer_in([
    ping.handler_in(fn(s) {
      @Effect.gen(e => {
        let _ = e.bind(log(s))
        "pong:" + s
      })
    }),
  ])
}
