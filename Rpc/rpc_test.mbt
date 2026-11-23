///|
struct TestRpcEnv {
  handlers : @Effect.Provided[@Rpc.RpcHandlers]
  scope : @Effect.Provided[@Effect.Scope]
}

///|
impl @Rpc.HasRpcHandlers for TestRpcEnv with fn rpc_handlers_cap(self) {
  self.handlers
}

///|
impl @Effect.HasScope for TestRpcEnv with fn scope_cap(self) {
  self.scope
}

///|
struct HandlersOnly {
  handlers : @Effect.Provided[@Rpc.RpcHandlers]
}

///|
async test "Rpc: typed unary & streaming procedures over Schema codecs via RpcTest" {
  let get_user = @Rpc.Rpc::make(
    "GetUser",
    payload=@Schema.int(),
    success=@Schema.string(),
    error=@Schema.string(),
  )
  let count_up = @Rpc.RpcStream::make(
    "CountUp",
    payload=@Schema.int(),
    item=@Schema.int(),
    error=@Schema.string(),
  )
  let group = @Rpc.RpcGroup::empty().add(get_user).add_stream(count_up)
  let server_layer = group
    .to_layer([
      get_user.handler(fn(id) {
        if id > 0 {
          @Effect.succeed("user-\{id}")
        } else {
          @Effect.fail("invalid-id:\{id}")
        }
      }),
      count_up.handler(fn(n) {
        let items : Array[Int32] = []
        for i in 1..<=n {
          items.push(i)
        }
        @Stream.Stream::from_array(items)
      }),
    ])
    .prove(fn(handlers) { HandlersOnly::{ handlers, } })

  let session : @Effect.Effect[
    (String, String, Array[Int32]),
    Error,
    TestRpcEnv,
  ] = @Effect.gen(g => {
    let client = g.bind(@Rpc.RpcClient::make_test(group))
    let ok_res = g.bind(client.call_result(get_user, 7))
    let ok_user = match ok_res {
      Ok(u) => u
      Err(_) => "unexpected"
    }
    let err_res = g.bind(client.call_result(get_user, -1))
    let err_user = match err_res {
      Err(@Rpc.Domain(msg)) => msg
      Err(@Rpc.Transport(msg)) => msg
      Ok(u) => u
    }
    let streamed = g.bind(client.call_stream(count_up, 4).run_collect())
    (ok_user, err_user, streamed)
  })
  let runnable = session
    .scoped_some(fn(rest : HandlersOnly, scope) -> TestRpcEnv {
      { handlers: rest.handlers, scope }
    })
    .provide_layer(server_layer)
  assert_eq(runnable |> @Async.wait, (
    "user-7",
    "invalid-id:-1",
    [1, 2, 3, 4],
  ))
}
