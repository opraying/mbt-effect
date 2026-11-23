///|
struct ShardingScopeEnv {
  sharding : @Effect.Provided[@Cluster.Sharding]
  scope : @Effect.Provided[@Effect.Scope]
}

///|
impl @Cluster.HasSharding for ShardingScopeEnv with fn sharding_cap(self) {
  self.sharding
}

///|
impl @Effect.HasScope for ShardingScopeEnv with fn scope_cap(self) {
  self.scope
}

///|
struct ShardingOnly {
  sharding : @Effect.Provided[@Cluster.Sharding]
}

///|
async test "stateful virtual actor Entity isolates state per entity_id" {
  let add_rpc = @Rpc.Rpc::infallible(
    "Add",
    payload=@Schema.int(),
    success=@Schema.string(),
  )
  let group = @Rpc.RpcGroup::empty().add(add_rpc)
  let counter = @Cluster.Entity::from_rpc_group("Counter", group)
  let entity_layer : @Effect.Layer[@Effect.NoEnv, Error, ShardingScopeEnv] = counter.stateful_layer(fn() {
      @Effect.sync(fn() {
        let mut total : Int32 = 0
        [
          @Cluster.entity_handler(add_rpc, fn(entity_id, delta) {
            @Effect.sync(fn() {
              total += delta
              "\{entity_id}:\{total}"
            })
          }),
        ]
      })
    },
  )
  let prog : @Effect.Effect[(String, String, String), Error, ShardingScopeEnv] = @Effect.gen(g => {
      let client_for = g.bind(counter.make_test_client(entity_layer))
      let c_a = g.bind(client_for("actor-a"))
      let c_b = g.bind(client_for("actor-b"))
      let a1 = g.bind(c_a.call_infallible(add_rpc, 10))
      let a2 = g.bind(c_a.call_infallible(add_rpc, 5))
      let b1 = g.bind(c_b.call_infallible(add_rpc, 100))
      (a1, a2, b1)
    },
  )
  let scoped_prog : @Effect.Effect[
    (String, String, String),
    Error,
    ShardingOnly,
  ] = prog.scoped_some(fn(env, scope) {
    ShardingScopeEnv::{ sharding: env.sharding, scope, }
  })
  let runner : @Effect.Layer[ShardingOnly, Error, @Effect.NoEnv] = @Cluster.test_runner_layer_async().prove(fn(
      sharding,
    ) {
      ShardingOnly::{ sharding, }
    },
  )
  assert_eq(
    scoped_prog.provide_layer(runner) |> @Async.wait,
    ("actor-a:10", "actor-a:15", "actor-b:100"),
  )
}
