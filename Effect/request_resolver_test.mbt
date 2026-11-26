///|
#derive(Eq, @debug.Debug)
suberror UserErr {
  UserNotFound(Int32)
  BatchDown(String)
}

///|
impl Show for UserErr with fn output(self, logger) {
  match self {
    UserNotFound(id) => logger.write_string("UserNotFound(\{id})")
    BatchDown(msg) => logger.write_string("BatchDown(\{msg})")
  }
}

///|
struct UserStore {
  prefix : String
}

///|
impl @Effect.ServiceTag for UserStore with fn service_id() {
  "test/ws2/UserStore"
}

///|
trait HasUserStore {
  fn user_store_cap(Self) -> @Effect.Provided[UserStore]
}

///|
impl HasUserStore for @Effect.Provided[UserStore] with fn user_store_cap(self) {
  self
}

///|
async test "WS-2 Effect: BatchResolver::make batches concurrent Effect.request calls" {
  let batch_sizes : Array[Int32] = []
  let resolver : @Effect.BatchResolver[Int32, String, UserErr, @Effect.NoEnv] = @Effect.BatchResolver::make(fn(
      entries,
    ) {
      @Effect.sync(fn() {
        batch_sizes.push(entries.length())
        for entry in entries {
          let id = entry.request()
          if id > 0 {
            entry.succeed("user-\{id}")
          } else {
            entry.fail(UserNotFound(id))
          }
        }
      })
    },
  )

  let ok_prog : @Effect.Effect[Array[String], UserErr, @Effect.NoEnv] = @Effect.all(
    [
      @Effect.request(@Effect.BatchRequest::make("GetUser", 1), resolver),
      @Effect.request(@Effect.BatchRequest::make("GetUser", 2), resolver),
      @Effect.request(@Effect.BatchRequest::make("GetUser", 3), resolver),
    ],
    concurrency=0,
  )
  assert_eq(ok_prog |> @Async.wait, ["user-1", "user-2", "user-3"])
  assert_eq(batch_sizes, [3])

  let miss_prog : @Effect.Effect[String, UserErr, @Effect.NoEnv] = @Effect.request(
    @Effect.BatchRequest::make("GetUser", -1),
    resolver,
  )
  let miss_exit : @Effect.Effect[
    @Effect.Exit[String, UserErr],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = miss_prog.exit()
  assert_true((miss_exit |> @Async.wait) is Failure(Fail(UserNotFound(-1))))
}

///|
async test "WS-2 Effect: BatchResolver::make_batched, with_cache, set_delay, batch_n, and service R" {
  let calls : Array[Int32] = []
  let resolver : @Effect.BatchResolver[
    Int32,
    String,
    UserErr,
    @Effect.Provided[UserStore],
  ] = @Effect.BatchResolver::make_batched(fn(ids) {
      @Effect.service(HasUserStore::user_store_cap).map(fn(store) {
        calls.push(ids.length())
        Array::makei(ids.length(), fn(i) { "\{store.prefix}-\{ids[i]}" })
      })
    })
    .batch_n(2)
    .set_delay(1)
    .with_span("user-batch")

  let prog : @Effect.Effect[Array[String], UserErr, @Effect.Provided[UserStore]] = @Effect.gen(g => {
      let cached = resolver
        .with_cache(capacity=16, strategy=@Effect.CacheStrategy::Lru)
        .bind(g)
      let first = @Effect.all(
        [
          @Effect.request(@Effect.BatchRequest::make("U", 1, key="1"), cached),
          @Effect.request(@Effect.BatchRequest::make("U", 2, key="2"), cached),
          @Effect.request(@Effect.BatchRequest::make("U", 3, key="3"), cached),
        ],
        concurrency=0,
      ).bind(g)
      // Cached repeat should not invoke resolver again
      let again = @Effect.request(
        @Effect.BatchRequest::make("U", 1, key="1"),
        cached,
      ).bind(g)
      first.push(again)
      first
    },
  )
  let out = prog.provide_layer(
      @Effect.Layer::succeed(UserStore::{ prefix: "u", }),
    )
    |> @Async.wait
  assert_eq(out, ["u-1", "u-2", "u-3", "u-1"])
  // 3 items split by batch_n(2) into 2 batches (2 + 1), cached 4th request made 0 extra calls
  assert_eq(calls, [2, 1])

  // Failing batch fails every waiting request cleanly
  let failing_resolver : @Effect.BatchResolver[
    Int32,
    String,
    UserErr,
    @Effect.NoEnv,
  ] = @Effect.BatchResolver::make_batched(fn(_ids) {
    @Effect.fail(BatchDown("offline"))
  })
  let fail_eff : @Effect.Effect[
    @Effect.Exit[String, UserErr],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @Effect.request(@Effect.BatchRequest::make("U", 9), failing_resolver).exit()
  let fail_exit = fail_eff |> @Async.wait
  assert_true(fail_exit is Failure(Fail(BatchDown("offline"))))

  // Pure from_function & from_function_batched
  let pure_r : @Effect.BatchResolver[
    Int32,
    Int32,
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @Effect.BatchResolver::from_function_batched(fn(xs) {
    Array::makei(xs.length(), fn(i) { xs[i] * 2 })
  })
  let doubled = @Effect.all(
      [
        @Effect.request(@Effect.BatchRequest::make("D", 4), pure_r),
        @Effect.request(@Effect.BatchRequest::make("D", 5), pure_r),
      ],
      concurrency=0,
    )
    |> @Async.wait
  assert_eq(doubled, [8, 10])
}
