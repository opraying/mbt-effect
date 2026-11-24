///|
#derive(Eq)
suberror CacheBuilderErr {
  Miss(String)
}

///|
impl Show for CacheBuilderErr with output(self, logger) {
  let Miss(m) = self
  logger.write_string("Miss(\{m})")
}

///|
async test "Phase 11: cache_make_with_ttl applies dynamic per-Exit/Key TTL and expires entries" {
  let mut calls = 0
  let ttl_log : Array[String] = []
  let prog : @Effect.Effect[
    (String, String, String, Bool),
    CacheBuilderErr,
    @Effect.NoEnv,
  ] = @Effect.gen(g => {
    let cache = @State.cache_make_with_ttl(
      capacity=16,
      lookup=fn(key : String) -> @Effect.Effect[
        String,
        CacheBuilderErr,
        @Effect.NoEnv,
      ] {
        @Effect.defer_(fn() {
          calls += 1
          if key == "bad" {
            @Effect.fail(Miss("bad#\{calls}"))
          } else {
            @Effect.succeed("\{key}#\{calls}")
          }
        })
      },
      time_to_live=fn(exit, key) {
        match exit {
          Success(_) => {
            ttl_log.push("ok:\{key}")
            @Effect.millis(25)
          }
          Failure(_) => {
            ttl_log.push("err:\{key}")
            @Effect.millis(0)
          }
        }
      },
    ).bind(g)

    let v1 = cache.get("a").bind(g)
    // Immediate second lookup hits cache
    let v2 = cache.get("a").bind(g)
    // Wait past 25ms TTL so next lookup recomputes
    @Effect.sleep(45).bind(g)
    let v3 = cache.get("a").bind(g)

    // Failure gets 0ms TTL, so it fails and is NOT cached as stale success
    let fail_exit = cache.get("bad").exit().bind(g)
    let bad_failed = fail_exit is Failure(Fail(Miss(_)))
    (v1, v2, v3, bad_failed)
  })

  let (v1, v2, v3, bad_failed) = prog |> @Async.wait
  assert_eq(v1, "a#1")
  assert_eq(v2, "a#1")
  assert_eq(v3, "a#2")
  assert_eq(bad_failed, true)
  assert_eq(ttl_log, ["ok:a", "ok:a", "err:bad"])
}

///|
async test "Phase 11: scoped_cache_make_with_ttl acquires/releases entry scopes and respects TTL" {
  let acquired : Array[String] = []
  let released : Array[String] = []
  let prog : @Effect.Effect[
    (String, String, String, Int32),
    @Effect.NoError,
    @Effect.Provided[@Effect.Scope],
  ] = @Effect.gen(g => {
    let cache = @State.scoped_cache_make_with_ttl(
      capacity=8,
      lookup=fn(key : String) {
        @Effect.acquire_release(
          @Effect.sync(fn() {
            acquired.push(key)
            "conn:\{key}#\{acquired.length()}"
          }),
          fn(conn) { @Effect.sync(fn() { released.push(conn) }) },
        )
      },
      time_to_live=fn(_exit, _key) { @Effect.millis(25) },
    ).bind(g)

    let c1 = cache.get("db").bind(g)
    let c2 = cache.get("db").bind(g)
    let sz = cache.size().bind(g)
    @Effect.sleep(45).bind(g)
    let c3 = cache.get("db").bind(g)
    (c1, c2, c3, sz)
  })
  let (c1, c2, c3, sz) = prog.scoped_one() |> @Async.wait
  assert_eq(c1, "conn:db#1")
  assert_eq(c2, "conn:db#1")
  assert_eq(sz, 1)
  assert_eq(c3, "conn:db#2")
  assert_eq(acquired, ["db", "db"])
  assert_eq(released, ["conn:db#1", "conn:db#2"])
}

///|
async test "Phase 11: Pool::make_with_ttl acquires, borrows via use_, and reports stats" {
  let mut next_id = 0
  let released : Array[Int32] = []
  let prog : @Effect.Effect[
    (Int32, Int32),
    @Effect.NoError,
    @Effect.Provided[@Effect.Scope],
  ] = @Effect.gen(g => {
    let pool = @State.Pool::make_with_ttl(
      acquire=@Effect.acquire_release(
        @Effect.sync(fn() {
          next_id += 1
          next_id
        }),
        fn(id) { @Effect.sync(fn() { released.push(id) }) },
      ),
      min=1,
      max=3,
      time_to_live=@Effect.millis(200),
      concurrency=1,
      time_to_live_strategy=@State.PoolTtlStrategy::Usage,
    ).bind(g)

    let a = pool.use_(fn(id) { @Effect.succeed(id * 10) }).bind(g)
    let b = pool.use_(fn(id) { @Effect.succeed(id * 100) }).bind(g)
    let _stats = pool.stats().bind(g)
    (a, b)
  })
  let (a, b) = prog.scoped_one() |> @Async.wait
  assert_eq(a, 10)
  assert_eq(b, 100)
  assert_eq(next_id, 1)
  assert_eq(released, [1])
  assert_eq(@State.PoolTtlStrategy::Creation.to_string(), "creation")
  assert_eq(@State.PoolTtlStrategy::Usage.to_string(), "usage")
  assert_true(
    @State.PoolTtlStrategy::Creation != @State.PoolTtlStrategy::Usage,
  )
  debug_inspect(@State.PoolTtlStrategy::Creation, content="Creation")
  debug_inspect(@State.PoolTtlStrategy::Usage, content="Usage")
}

///|
async test "Phase 11: cache_make_with_ttl compares MoonBit tuple keys structurally via Effect Equal/Hash" {
  let mut loads = 0
  let prog : @Effect.Effect[
    (String, String, String),
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @Effect.gen(g => {
    let cache = @State.cache_make_with_ttl(
      capacity=8,
      lookup=fn(key : (String, Int)) -> @Effect.Effect[
        String,
        @Effect.NoError,
        @Effect.NoEnv,
      ] {
        @Effect.sync(fn() {
          loads += 1
          let (ns, id) = key
          "\{ns}:\{id}#\{loads}"
        })
      },
      time_to_live=fn(_exit, _key) { @Effect.seconds(10) },
    ).bind(g)

    // Two separately constructed tuples with equal fields hit the same cache entry
    let first = cache.get(("user", 1)).bind(g)
    let hit = cache.get(("user", 1)).bind(g)
    // Distinct field values miss and invoke lookup again
    let other = cache.get(("user", 2)).bind(g)
    (first, hit, other)
  })
  let (first, hit, other) = prog |> @Async.wait
  assert_eq(first, "user:1#1")
  assert_eq(hit, "user:1#1")
  assert_eq(other, "user:2#2")
  assert_eq(loads, 2)
}
