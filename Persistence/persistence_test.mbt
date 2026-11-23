///|
struct KvsOnly {
  kvs : @Effect.Provided[@Persistence.KeyValueStore]
}

///|
impl @Persistence.HasKeyValueStore for KvsOnly with fn key_value_store_cap(self) {
  self.kvs
}

///|
struct FsAndPath {
  fs : @Effect.Provided[@FileSystem.FileSystem]
  path : @Effect.Provided[@Path.Path]
}

///|
impl @FileSystem.HasFileSystem for FsAndPath with fn file_system_cap(self) {
  self.fs
}

///|
impl @Path.HasPath for FsAndPath with fn path_cap(self) {
  self.path
}

///|
struct CbOnly {
  cb : @Effect.Provided[@Persistence.CircuitBreaker]
}

///|
impl @Persistence.HasCircuitBreaker for CbOnly with fn circuit_breaker_cap(self) {
  self.cb
}

///|
suberror BizError {
  Boom(String)
}

///|
test "KeyValueStore & SchemaStore: memory layer, prefix, and file_system_layer over MoonBit FS + Path" {
  let kvs_prog : @Effect.Effect[
    (String?, String?, Int32),
    @Persistence.KeyValueStoreError,
    KvsOnly,
  ] = @Effect.gen(g => {
    let store = @Persistence.key_value_store().bind(g)
    let ns = store.prefix("users:")
    ns.set("ada", "1").bind(g)
    let modified = ns.modify("ada", fn(v) { v + "+1" }).bind(g)
    let raw_key = store.get("users:ada").bind(g)
    let sz = ns.size().bind(g)
    (modified, raw_key, sz.to_int())
  })
  let mem = @Persistence.KeyValueStore::memory_layer().prove(fn(kvs) {
    KvsOnly::{ kvs, }
  })
  assert_eq(
    kvs_prog.provide_layer(mem).run_sync(),
    (Some("1+1"), Some("1+1"), 1),
  )

  // FileSystem + Path backed KeyValueStore + SchemaStore[Array[Int32]]
  let fs = @FileSystem.memory()
  let base_layer : @Effect.Layer[
    FsAndPath,
    @FileSystem.PlatformError,
    @Effect.NoEnv,
  ] = @Effect.Layer::merge2(@FileSystem.layer(fs), @Path.posix_layer(), fn(
    fs,
    path,
  ) -> FsAndPath {
    { fs, path, }
  })
  let fs_kvs_layer = @Persistence.KeyValueStore::file_system_layer("/kv")
    .provide(base_layer)
    .prove(fn(kvs) { KvsOnly::{ kvs, } })
    .widen()
  let schema_prog : @Effect.Effect[Array[Int32]?, Error, KvsOnly] = @Effect.gen(g => {
      let store = @Persistence.key_value_store().bind(g)
      let typed = store.to_schema_store(@Schema.array_of(@Schema.int()))
      typed.set("scores", [10, 20, 30]).bind(g)
      typed.get("scores").bind(g)
    },
  )
  assert_eq(
    schema_prog.provide_layer(fs_kvs_layer).run_sync(),
    Some([10, 20, 30]),
  )
}

///|
test "CircuitBreaker: consecutive failures open the circuit and block subsequent calls" {
  let cb_layer = @Persistence.CircuitBreaker::memory_layer(
    trip_policy=@Persistence.TripPolicy::consecutive(2),
    open_millis=60_000,
  ).prove(fn(cb) { CbOnly::{ cb, } })
  let prog : @Effect.Effect[
    (@Persistence.BreakerState, @Persistence.BreakerState, Bool),
    Error,
    CbOnly,
  ] = @Effect.gen(g => {
    let cb = @Persistence.circuit_breaker().bind(g)
    let s0 = cb.state("api").widen().bind(g)
    let failing : @Effect.Effect[Int32, BizError, CbOnly] = @Effect.fail(
      Boom("503"),
    )
    let _ = cb.execute_widen(failing, key="api").exit().bind(g)
    let _ = cb.execute_widen(failing, key="api").exit().bind(g)
    let s1 = cb.state("api").widen().bind(g)
    let blocked = cb.execute(@Effect.succeed(42), key="api").exit().bind(g)
    let is_open_err = match blocked {
      Failure(Fail(@Persistence.CircuitOpen(key="api", ..))) => true
      _ => false
    }
    (s0, s1, is_open_err)
  })
  let (s0, s1, is_open_err) = prog.provide_layer(cb_layer).run_sync()
  assert_eq(s0, @Persistence.Closed)
  assert_eq(s1, @Persistence.Open)
  assert_eq(is_open_err, true)
}

///|
struct RlOnly {
  rl : @Effect.Provided[@Persistence.RateLimiter]
}

///|
impl @Persistence.HasRateLimiter for RlOnly with fn rate_limiter_cap(self) {
  self.rl
}

///|
async test "RateLimiter: fixed-window quota enforcement" {
  let rl_layer = @Persistence.RateLimiter::memory_layer_async().prove(fn(rl) {
    RlOnly::{ rl, }
  })
  let prog : @Effect.Effect[
    (Int32, Int32, Bool),
    @Persistence.RateLimiterError,
    RlOnly,
  ] = @Effect.gen(g => {
    let rl = @Persistence.rate_limiter().bind(g)
    let r1 = rl.consume(key="u1", limit=2, window_millis=60_000).bind(g)
    let r2 = rl.consume(key="u1", limit=2, window_millis=60_000).bind(g)
    let r3 = rl.consume(key="u1", limit=2, window_millis=60_000).exit().bind(g)
    let exceeded = match r3 {
      Failure(Fail(@Persistence.RateLimitExceeded(key="u1", limit=2, ..))) =>
        true
      _ => false
    }
    (r1.remaining, r2.remaining, exceeded)
  })
  assert_eq(prog.provide_layer(rl_layer) |> @Async.wait, (1, 0, true))
}

///|
#derive(Eq, Debug)
struct PrefRow {
  theme : String
  font_size : Int32
}

///|
fn pref_row_schema() -> @Schema.Schema[PrefRow, @Schema.Wire] {
  @Schema.struct2(
    fn(theme, font_size) { PrefRow::{ theme, font_size, } },
    @Schema.field("theme", @Schema.string(), fn(p) { p.theme }),
    @Schema.field("fontSize", @Schema.int(), fn(p) { p.font_size }),
  )
}

///|
async test "kvs_atom persists writes into KeyValueStore" {
  let kvs_layer : @Effect.Layer[KvsOnly, @Effect.NoError, @Effect.NoEnv] = @Persistence.KeyValueStore::memory_layer().prove(fn(
      kvs,
    ) {
      KvsOnly::{ kvs, }
    },
  )
  let rt = @Atom.runtime(kvs_layer)
  let pref = @Persistence.kvs_atom(rt, key="user:1", schema=pref_row_schema(), default_value=fn() {
    PrefRow::{ theme: "light", font_size: 12, }
  }).keep_alive()
  let reg = @Atom.Registry::make()
  let unmount = reg.mount(pref)
  @async.sleep(15)
  assert_eq(reg.get(pref), PrefRow::{ theme: "light", font_size: 12, })
  reg.set(pref, PrefRow::{ theme: "solarized", font_size: 16, })
  @async.sleep(15)
  assert_eq(reg.get(pref), PrefRow::{ theme: "solarized", font_size: 16, })
  unmount()
  reg.dispose()
}
