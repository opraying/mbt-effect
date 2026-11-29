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

///|
struct PqAndKvs {
  pq : @Effect.Provided[@Persistence.PersistedQueueFactory]
  kvs : @Effect.Provided[@Persistence.KeyValueStore]
}

///|
impl @Persistence.HasPersistedQueueFactory for PqAndKvs with fn persisted_queue_factory_cap(
  self,
) {
  self.pq
}

///|
impl @Persistence.HasKeyValueStore for PqAndKvs with fn key_value_store_cap(
  self,
) {
  self.kvs
}

///|
struct UdOnly {
  ud : @Effect.Provided[@Persistence.UserDirectories]
}

///|
impl @Persistence.HasUserDirectories for UdOnly with fn user_directories_cap(
  self,
) {
  self.ud
}

///|
struct CbStoreEnv {
  store : @Effect.Provided[@Persistence.CircuitBreakerStore]
}

///|
impl @Persistence.HasCircuitBreakerStore for CbStoreEnv with fn circuit_breaker_store_cap(
  self,
) {
  self.store
}

///|
suberror ForeignPersistenceSuberror {
  ForeignPersistBoom(String)
}

///|
async test "PersistedQueue: memory layer offer, take, and service-ful take_in" {
  let pq_l : @Effect.Layer[
    @Effect.Provided[@Persistence.PersistedQueueFactory],
    Error,
    @Effect.NoEnv,
  ] = @Persistence.PersistedQueue::memory_layer()
  let kvs_l : @Effect.Layer[
    @Effect.Provided[@Persistence.KeyValueStore],
    Error,
    @Effect.NoEnv,
  ] = @Persistence.KeyValueStore::memory_layer()
  let merged : @Effect.Layer[PqAndKvs, Error, @Effect.NoEnv] = @Effect.Layer::merge2(
    pq_l,
    kvs_l,
    fn(pq, kvs) { PqAndKvs::{ pq, kvs, } },
  )
  let prog : @Effect.Effect[(String, String, Int32, String?), Error, PqAndKvs] = @Effect.gen(g => {
      let q = @Persistence.PersistedQueue::make(
        name="jobs",
        schema=@Schema.string(),
      ).bind(g)
      let id1 = q.offer("alpha", id="job-1").bind(g)
      let got1 = q
        .take(fn(
          val,
          id,
          attempts,
        ) -> @Effect.Effect[(String, Int32), @Effect.NoError, @Effect.NoEnv] {
          @Effect.succeed((val + ":" + id, attempts))
        })
        .bind(g)
      let _ = q.offer("beta", id="job-2").bind(g)
      let _ = q
        .take_in(fn(
          val,
          id,
          _attempts,
        ) -> @Effect.Effect[Unit, @Persistence.KeyValueStoreError, PqAndKvs] {
          @Effect.gen(g2 => {
            let store = @Persistence.key_value_store().bind(g2)
            store.set("done:" + id, val).bind(g2)
          })
        })
        .bind(g)
      let store = @Persistence.key_value_store().bind(g)
      let saved = store.get("done:job-2").widen().bind(g)
      (id1, got1.0, got1.1, saved)
    },
  )
  assert_eq(
    prog.provide_layer(merged) |> @Async.wait,
    ("job-1", "alpha:job-1", 1, Some("beta")),
  )
}

///|
test "UserDirectories: user_directories_layer_platform resolves config path" {
  let ud_layer : @Effect.Layer[UdOnly, @FileSystem.PlatformError, @Effect.NoEnv] = @Persistence.user_directories_layer_platform(
    "linux",
  ).prove(fn(ud) { UdOnly::{ ud, } })
  let prog : @Effect.Effect[String, @FileSystem.PlatformError, UdOnly] = @Effect.gen(g => {
      let ud = @Persistence.user_directories().bind(g)
      ud.config("mbt-demo").bind(g)
    },
  )
  let cfg_path = prog.provide_layer(ud_layer).run_sync()
  assert_true(cfg_path.has_suffix("/mbt-demo"))
}

///|
test "CircuitBreakerStore: Layer::succeed matches upstream service_id" {
  assert_eq(
    @Persistence.CircuitBreakerStore::service_id(),
    "effect/persistence/CircuitBreaker/CircuitBreakerStore",
  )
  // Extract a real memory store instance, then re-provide it via Layer::succeed
  // (which registers it under CircuitBreakerStore::service_id()).
  let get_store : @Effect.Effect[
    @Persistence.CircuitBreakerStore,
    @Effect.NoError,
    CbStoreEnv,
  ] = @Effect.service(
    @Persistence.HasCircuitBreakerStore::circuit_breaker_store_cap,
  )
  let store_instance = get_store
    .provide_layer(
      @Persistence.CircuitBreaker::memory_store_layer().prove(fn(store) {
        CbStoreEnv::{ store, }
      }),
    )
    .run_sync()
  let custom_store_layer : @Effect.Layer[
    CbStoreEnv,
    @Persistence.CircuitBreakerError,
    @Effect.NoEnv,
  ] = @Effect.Layer::succeed(store_instance).prove(fn(store) {
    CbStoreEnv::{ store, }
  })
  let cb_layer = @Persistence.CircuitBreaker::layer(
      trip_policy=@Persistence.TripPolicy::consecutive(1),
      open_millis=30_000,
    )
    .provide(custom_store_layer)
    .prove(fn(cb) { CbOnly::{ cb, } })
  let prog : @Effect.Effect[
    @Persistence.BreakerState,
    @Persistence.CircuitBreakerError,
    CbOnly,
  ] = @Effect.gen(g => {
    let cb = @Persistence.circuit_breaker().bind(g)
    cb.state("custom-store-key").bind(g)
  })
  assert_eq(prog.provide_layer(cb_layer).run_sync(), @Persistence.Closed)
}

///|
async test "RateLimiter: adaptive_consume and adaptive_feedback transition phase" {
  let rl_layer = @Persistence.RateLimiter::memory_layer_async().prove(fn(rl) {
    RlOnly::{ rl, }
  })
  let prog : @Effect.Effect[
    (@Persistence.AdaptivePhase, @Persistence.AdaptivePhase),
    @Persistence.RateLimiterError,
    RlOnly,
  ] = @Effect.gen(g => {
    let rl = @Persistence.rate_limiter().bind(g)
    let r1 = rl
      .adaptive_consume(
        key="upstream-api",
        fallback_limit=10,
        fallback_window_millis=1000,
      )
      .bind(g)
    rl
    .adaptive_feedback(
      key="upstream-api",
      epoch=r1.epoch(),
      status=429,
      retry_after_millis=50,
    )
    .bind(g)
    let r2 = rl
      .adaptive_consume(
        key="upstream-api",
        fallback_limit=10,
        fallback_window_millis=1000,
      )
      .bind(g)
    (r1.phase(), r2.phase())
  })
  let (p1, p2) = prog.provide_layer(rl_layer) |> @Async.wait
  assert_true(p1 is @Persistence.Inactive)
  assert_true(p2 is @Persistence.Cooldown)
}

///|
test "SchemaStore: modify, keys, size, clear, and is_empty" {
  let mem = @Persistence.KeyValueStore::memory_layer().prove(fn(kvs) {
    KvsOnly::{ kvs, }
  })
  let prog : @Effect.Effect[(Int32?, Int32, Bool, Bool), Error, KvsOnly] = @Effect.gen(g => {
      let store = @Persistence.key_value_store().bind(g)
      let typed = store.to_schema_store(@Schema.int())
      typed.set("a", 10).bind(g)
      typed.set("b", 20).bind(g)
      let modified = typed.modify("a", fn(n) { n + 5 }).bind(g)
      let sz = typed.size().widen().bind(g)
      let ks = typed.keys().widen().bind(g)
      assert_eq(ks.length(), 2)
      let empty_before = typed.is_empty().widen().bind(g)
      typed.clear().widen().bind(g)
      let empty_after = typed.is_empty().widen().bind(g)
      (modified, sz, empty_before, empty_after)
    },
  )
  assert_eq(prog.provide_layer(mem).run_sync(), (Some(15), 2, false, true))
}

///|
test "Persistence: error from_raw decoders guard against foreign suberrors" {
  let foreign_err = ForeignPersistBoom("foreign")
  let raw : @Effect.RawError = @ffi.js(foreign_err).cast()

  let kvs_dec = @Persistence.KeyValueStoreError::from_raw(raw)
  assert_eq(kvs_dec.method_(), "")
  let kvs_orig = @Persistence.KeyValueStoreError(
    method_="get",
    key=Some("k1"),
    message="boom",
  )
  assert_eq(
    @Persistence.KeyValueStoreError::from_raw(@ffi.js(kvs_orig).cast()).method_(),
    "get",
  )

  let cb_dec = @Persistence.CircuitBreakerError::from_raw(raw)
  let cb_is_store = match cb_dec {
    @Persistence.CircuitStoreFailure(..) => true
    _ => false
  }
  assert_true(cb_is_store)
  let cb_orig = @Persistence.CircuitOpen(key="api", message="open")
  let cb_rt = match
    @Persistence.CircuitBreakerError::from_raw(@ffi.js(cb_orig).cast()) {
    @Persistence.CircuitOpen(key="api", ..) => true
    _ => false
  }
  assert_true(cb_rt)

  let rl_dec = @Persistence.RateLimiterError::from_raw(raw)
  let rl_is_store = match rl_dec {
    @Persistence.RateLimitStoreFailure(..) => true
    _ => false
  }
  assert_true(rl_is_store)
  let rl_orig = @Persistence.RateLimitExceeded(
    key="u1",
    limit=5,
    retry_after_ms=100.0,
    message="slow down",
  )
  let rl_rt = match
    @Persistence.RateLimiterError::from_raw(@ffi.js(rl_orig).cast()) {
    @Persistence.RateLimitExceeded(key="u1", limit=5, ..) => true
    _ => false
  }
  assert_true(rl_rt)
}

///|
extern "js" fn ffi_test_persist_null() -> @Effect.RawError =
  #| () => null

///|
extern "js" fn ffi_test_persist_undef() -> @Effect.RawError =
  #| () => undefined

///|
extern "js" fn ffi_test_persist_circ_null_proto() -> @Effect.RawError =
  #| () => {
  #|   const o = Object.create(null);
  #|   o.self = o;
  #|   return o;
  #| }

///|
extern "js" fn ffi_test_persist_malformed_cb() -> @Effect.RawError =
  #| () => ({ _tag: "CircuitBreakerError", reason: { _tag: "CircuitOpen", key: 12345 }, message: "bad-cb" })

///|
extern "js" fn ffi_test_persist_malformed_rl() -> @Effect.RawError =
  #| () => ({ _tag: "RateLimiterError", reason: { _tag: "RateLimitExceeded", key: 99, limit: "bad" }, message: "bad-rl" })

///|
test "Persistence: from_raw decoders guard null, undefined, circular null-proto, and malformed reason fields" {
  for
    raw in [
      ffi_test_persist_null(),
      ffi_test_persist_undef(),
      ffi_test_persist_circ_null_proto(),
    ] {
    let kvs = @Persistence.KeyValueStoreError::from_raw(raw)
    assert_eq(kvs.method_(), "")
    assert_true(kvs.message().length() > 0)

    let cb = @Persistence.CircuitBreakerError::from_raw(raw)
    assert_true(cb is @Persistence.CircuitStoreFailure(..))

    let rl = @Persistence.RateLimiterError::from_raw(raw)
    assert_true(rl is @Persistence.RateLimitStoreFailure(..))
  }

  let cb_bad = @Persistence.CircuitBreakerError::from_raw(
    ffi_test_persist_malformed_cb(),
  )
  let cb_key_ok = match cb_bad {
    @Persistence.CircuitOpen(key="", message="bad-cb") => true
    _ => false
  }
  assert_true(cb_key_ok)

  let rl_bad = @Persistence.RateLimiterError::from_raw(
    ffi_test_persist_malformed_rl(),
  )
  let rl_ok = match rl_bad {
    @Persistence.RateLimitExceeded(
      key="",
      limit=0,
      retry_after_ms=0.0,
      message="bad-rl",
    ) => true
    _ => false
  }
  assert_true(rl_ok)
}

///|
test "Persistence: UserDirectories::home and Redis::send_strings signature" {
  let ud = @Persistence.UserDirectories::make(platform="linux")
  let home = ud.home().run_sync()
  assert_true(home.length() >= 0)
  let _redis_send : (@Persistence.Redis, String, ArrayView[String]) -> @Effect.Effect[
    Json,
    Error,
    @Effect.NoEnv,
  ] = fn(r, cmd, args) { r.send_strings(cmd, args) }
}

///|
struct PqStoreOnly {
  store : @Effect.Provided[@Persistence.PersistedQueueStore]
}

///|
impl @Persistence.HasPersistedQueueStore for PqStoreOnly with fn persisted_queue_store_cap(
  self,
) {
  self.store
}

///|
struct RlStoreOnly {
  store : @Effect.Provided[@Persistence.RateLimiterStore]
}

///|
impl @Persistence.HasRateLimiterStore for RlStoreOnly with fn rate_limiter_store_cap(
  self,
) {
  self.store
}

///|
extern "js" fn ffi_test_cb_open_raw(
  key : String,
  ms : Double,
) -> @Effect.RawError =
  #| (key, ms) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   const CB = req("effect/persistence/CircuitBreaker");
  #|   const D = req("effect/Duration");
  #|   return new CB.CircuitOpen({ key, retryAfter: D.millis(ms) });
  #| }

///|
extern "js" fn ffi_test_cb_half_open_raw(key : String) -> @Effect.RawError =
  #| (key) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   const CB = req("effect/persistence/CircuitBreaker");
  #|   return new CB.CircuitHalfOpen({ key });
  #| }

///|
extern "js" fn ffi_test_cb_store_raw(message : String) -> @Effect.RawError =
  #| (message) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   const CB = req("effect/persistence/CircuitBreaker");
  #|   return new CB.CircuitBreakerStoreError({ message });
  #| }

///|
extern "js" fn ffi_test_rl_exceeded_raw(
  key : String,
  limit : Int32,
  ms : Double,
  remaining : Int32,
) -> @Effect.RawError =
  #| (key, limit, ms, remaining) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   const RL = req("effect/persistence/RateLimiter");
  #|   const D = req("effect/Duration");
  #|   return new RL.RateLimitExceeded({ key, limit, retryAfter: D.millis(ms), remaining });
  #| }

///|
extern "js" fn ffi_test_rl_store_raw(message : String) -> @Effect.RawError =
  #| (message) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   const RL = req("effect/persistence/RateLimiter");
  #|   return new RL.RateLimitStoreError({ message });
  #| }

///|
extern "js" fn ffi_test_pq_err_raw(message : String) -> @Effect.RawError =
  #| (message) => Object.assign(new Error(message), { _tag: "PersistedQueueError", cause: new Error(message) })

///|
extern "js" fn ffi_test_redis_err_raw(message : String) -> @Effect.RawError =
  #| (message) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   const R = req("effect/persistence/Redis");
  #|   return Object.assign(new R.RedisError({ cause: new Error(message) }), { message });
  #| }

///|
extern "js" fn ffi_test_mock_redis() -> @Effect.Effect[
  @Persistence.Redis,
  @Persistence.RedisError,
  @Effect.ScopeOnly,
] =
  #| () => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   const Effect = req("effect/Effect");
  #|   const Redis = req("effect/persistence/Redis");
  #|   const exec = (cmd, ...args) => {
  #|     if (cmd === "SCRIPT" && args[0] === "LOAD") return Effect.succeed("sha-test");
  #|     return Effect.succeed([cmd, ...args]);
  #|   };
  #|   return Redis.make({
  #|     send: exec,
  #|     connect: Effect.succeed({ send: exec, close: Effect.void }),
  #|     subscribe: () => Effect.die("unused"),
  #|   });
  #| }

///|
test "CircuitBreaker: Outcome, CircuitBreakerStore admit/record, error constructors & reason" {
  let _ok_outcome = @Persistence.Outcome::success()
  let _ign_outcome = @Persistence.Outcome::ignored()

  let err_open = @Persistence.CircuitBreakerError::open_error(
    key="upstream",
    retry_after=@Effect.millis(250),
  )
  assert_true(err_open is @Persistence.CircuitOpen(key="upstream", ..))
  let err_half = @Persistence.CircuitBreakerError::half_open_error(
    key="upstream",
  )
  assert_true(err_half is @Persistence.CircuitHalfOpen(key="upstream", ..))
  let err_store = @Persistence.CircuitBreakerError::store_error(message="io")
  assert_true(err_store is @Persistence.CircuitStoreFailure(message="io"))

  match
    @Persistence.CircuitBreakerErrorReason::from_raw(
      ffi_test_cb_open_raw("svc", 750.0),
    ) {
    @Persistence.OpenReason(key~, retry_after~) => {
      assert_eq(key, "svc")
      assert_eq(retry_after.to_millis(), 750.0)
    }
    _ => fail("expected OpenReason")
  }
  match
    @Persistence.CircuitBreakerErrorReason::from_raw(
      ffi_test_cb_half_open_raw("svc"),
    ) {
    @Persistence.HalfOpenReason(key="svc") => ()
    _ => fail("expected HalfOpenReason")
  }
  match
    @Persistence.CircuitBreakerErrorReason::from_raw(
      ffi_test_cb_store_raw("disk"),
    ) {
    @Persistence.StoreReason(message="disk") => ()
    _ => fail("expected StoreReason")
  }
  for
    raw in [
      ffi_test_persist_null(),
      ffi_test_persist_undef(),
      ffi_test_persist_circ_null_proto(),
    ] {
    assert_true(
      @Persistence.CircuitBreakerErrorReason::from_raw(raw)
      is @Persistence.StoreReason(..),
    )
  }

  let store_layer = @Persistence.CircuitBreaker::memory_store_layer().prove(fn(
    store,
  ) {
    CbStoreEnv::{ store, }
  })
  let prog : @Effect.Effect[
    (Bool, Bool, Int32, Bool),
    @Persistence.CircuitBreakerError,
    CbStoreEnv,
  ] = @Effect.gen(g => {
    let store = @Effect.service(
      @Persistence.HasCircuitBreakerStore::circuit_breaker_store_cap,
    ).bind(g)
    let adm1 = (
        store.admit("k1") :
        @Effect.Effect[
          @Persistence.CircuitAdmission,
          @Persistence.CircuitBreakerError,
          @Effect.ScopeOnly,
        ])
      .scoped()
      .bind(g)
    let tr1 = store
      .record(
        key="k1",
        generation=adm1.generation,
        outcome=@Persistence.Outcome::success(),
        trip_policy=@Persistence.TripPolicy::consecutive(1),
        open_for=@Effect.millis(500),
      )
      .bind(g)
    let adm2 = (
        store.admit("k1") :
        @Effect.Effect[
          @Persistence.CircuitAdmission,
          @Persistence.CircuitBreakerError,
          @Effect.ScopeOnly,
        ])
      .scoped()
      .bind(g)
    let tr2 = store
      .record(
        key="k1",
        generation=adm2.generation,
        outcome=@Persistence.circuit_breaker_failure(),
        trip_policy=@Persistence.TripPolicy::consecutive(1),
        open_for=@Effect.millis(500),
      )
      .bind(g)
    let (opened, openings) = match tr2 {
      Some(t) =>
        (
          t.from_state == @Persistence.Closed && t.to_state == @Persistence.Open,
          t.consecutive_openings,
        )
      None => (false, 0)
    }
    let adm3_exit = (
        store.admit("k1") :
        @Effect.Effect[
          @Persistence.CircuitAdmission,
          @Persistence.CircuitBreakerError,
          @Effect.ScopeOnly,
        ])
      .scoped()
      .exit()
      .bind(g)
    let blocked = match adm3_exit {
      Failure(Fail(@Persistence.CircuitOpen(key="k1", ..))) => true
      _ => false
    }
    (tr1 is None, opened, openings, blocked)
  })
  assert_eq(prog.provide_layer(store_layer).run_sync(), (true, true, 1, true))
}

///|
test "PersistedCache: make, get, invalidate, in_memory" {
  let mut lookups : Int32 = 0
  let prog : @Effect.Effect[
    (String, String, Int32, Int32, String, Bool),
    Error,
    @Effect.ScopeOnly,
  ] = @Effect.gen(g => {
    let pc = @Persistence.PersistedCache::make(
      fn(k : String) -> @Effect.Effect[String, Error, @Effect.NoEnv] {
        if k == "bad" {
          @Effect.fail(BizError::Boom("pc-miss"))
        } else {
          @Effect.sync(fn() {
            lookups += 1
            "val:\{k}:\{lookups}"
          })
        }
      },
      store_id="pc-suite",
      time_to_live=fn(_exit, _k) { @Effect.seconds(60) },
      in_memory_capacity=32,
      in_memory_ttl_millis=5_000,
    ).bind(g)
    let v1 = pc.get("alpha").bind(g)
    let v2 = pc.get("alpha").bind(g)
    let cap = pc.in_memory().max_capacity()
    let sz = pc.in_memory().size().bind(g)
    let _ = pc.invalidate("alpha").widen().bind(g)
    let v3 = pc.get("alpha").bind(g)
    let bad_exit = pc.get("bad").exit().bind(g)
    let bad_ok = match bad_exit {
      Failure(Fail(_)) => true
      _ => false
    }
    (v1, v2, cap, sz, v3, bad_ok)
  })
  let res = (@Persistence.with_memory_persistence(prog) |> @Effect.scoped).run_sync()
  assert_eq(res, ("val:alpha:1", "val:alpha:1", 32, 1, "val:alpha:2", true))
}

///|
async test "PersistedQueue: PersistedQueueError::from_raw and persisted_queue_make_factory" {
  let pq_err = @Persistence.PersistedQueueError::from_raw(
    ffi_test_pq_err_raw("pq-fail"),
  )
  assert_eq(pq_err.message(), "pq-fail")
  for
    raw in [
      ffi_test_persist_null(),
      ffi_test_persist_undef(),
      ffi_test_persist_circ_null_proto(),
    ] {
    let decoded = @Persistence.PersistedQueueError::from_raw(raw)
    assert_true(decoded.message().length() > 0)
  }

  let pq_store_layer : @Effect.Layer[PqStoreOnly, Error, @Effect.NoEnv] = @Persistence.persisted_queue_layer_store_memory().prove(fn(
      store,
    ) {
      PqStoreOnly::{ store, }
    },
  )
  let prog : @Effect.Effect[Bool, Error, PqStoreOnly] = @Effect.gen(g => {
    let factory : @Persistence.PersistedQueueFactory = @Persistence.persisted_queue_make_factory().bind(
      g,
    )
    let _check : (@Persistence.PersistedQueueFactory) -> @Effect.Effect[
      @Persistence.PersistencePersistedQueue,
      @Effect.NoError,
      @Effect.NoEnv,
    ] = fn(f) { f.make(name="q", schema=@Schema.string()) }
    ignore(factory)
    true
  })
  assert_true(prog.provide_layer(pq_store_layer) |> @Async.wait)
}

///|
test "RateLimiter: make_memory_store, make, make_with_rate_limiter, and error constructors/reasons" {
  let ex_err = @Persistence.RateLimiterError::exceeded(
    key="rl",
    limit=3,
    retry_after_ms=500.0,
    remaining=0,
  )
  assert_true(ex_err is @Persistence.RateLimitExceeded(key="rl", limit=3, ..))
  let st_err = @Persistence.RateLimiterError::store_error(message="store-down")
  assert_true(
    st_err is @Persistence.RateLimitStoreFailure(message="store-down"),
  )

  match
    @Persistence.RateLimiterErrorReason::from_raw(
      ffi_test_rl_exceeded_raw("api", 5, 250.0, 1),
    ) {
    @Persistence.ExceededReason(
      key="api",
      limit=5,
      retry_after_ms~,
      remaining=1,
    ) => assert_eq(retry_after_ms, 250.0)
    _ => fail("expected ExceededReason")
  }
  match
    @Persistence.RateLimiterErrorReason::from_raw(
      ffi_test_rl_store_raw("redis-err"),
    ) {
    @Persistence.StoreReason(message="redis-err") => ()
    _ => fail("expected StoreReason")
  }
  for
    raw in [
      ffi_test_persist_null(),
      ffi_test_persist_undef(),
      ffi_test_persist_circ_null_proto(),
    ] {
    assert_true(
      @Persistence.RateLimiterErrorReason::from_raw(raw)
      is @Persistence.StoreReason(..),
    )
  }

  let prog : @Effect.Effect[(Int32, Int32, Bool), Error, @Effect.ScopeOnly] = @Effect.gen(g => {
      let mem_store = @Persistence.rate_limiter_make_memory_store().bind(g)
      let store_layer : @Effect.Layer[
        RlStoreOnly,
        @Effect.NoError,
        @Effect.NoEnv,
      ] = mem_store
        .store()
        .as_layer()
        .prove(fn(store) { RlStoreOnly::{ store, } })
      let limiter = (
          @Persistence.rate_limiter_make() :
          @Effect.Effect[@Persistence.RateLimiter, @Effect.NoError, RlStoreOnly])
        .provide_layer(store_layer)
        .run_sync()
      let rl_layer : @Effect.Layer[RlOnly, @Effect.NoError, @Effect.NoEnv] = limiter
        .as_layer()
        .prove(fn(rl) { RlOnly::{ rl, } })
      let with_rl = (
          @Persistence.rate_limiter_make_with_rate_limiter() :
          @Effect.Effect[
            (
              String,
              Int32,
              Int32,
              @Effect.Effect[Int32, @Effect.NoError, @Effect.ScopeOnly],
            ) -> @Effect.Effect[Int32, Error, @Effect.ScopeOnly],
            @Effect.NoError,
            RlOnly,
          ])
        .provide_layer(rl_layer)
        .run_sync()
      let ok_eff : @Effect.Effect[Int32, @Effect.NoError, @Effect.ScopeOnly] = @Effect.succeed(
        42,
      )
      let v1 = with_rl("k-rl", 1, 10_000, ok_eff).bind(g)
      let sz = mem_store.size()
      let ex2 = with_rl("k-rl", 1, 10_000, ok_eff).exit().bind(g)
      let exceeded = match ex2 {
        Failure(Fail(@Persistence.RateLimitExceeded(key="k-rl", limit=1, ..))) =>
          true
        _ => false
      }
      (v1, sz, exceeded)
    },
  )
  assert_eq((prog |> @Effect.scoped).run_sync(), (42, 1, true))
}

///|
async test "Redis: RedisError::from_raw, redis_script, eval_strings, and reserve connection" {
  let r_err = @Persistence.RedisError::from_raw(ffi_test_redis_err_raw("econn"))
  assert_eq(r_err.message(), "econn")
  for
    raw in [
      ffi_test_persist_null(),
      ffi_test_persist_undef(),
      ffi_test_persist_circ_null_proto(),
    ] {
    let decoded = @Persistence.RedisError::from_raw(raw)
    assert_true(decoded.message().length() > 0)
  }

  let prog : @Effect.Effect[
    (Json, Json, Json),
    @Persistence.RedisError,
    @Effect.ScopeOnly,
  ] = @Effect.gen(g => {
    let r = ffi_test_mock_redis().bind(g)
    let scr = @Persistence.redis_script(lua="return KEYS[1]", number_of_keys=1)
    let eval1 = r.eval_strings(scr, ["k1"]).bind(g)
    let conn = r.reserve().bind(g)
    let ping = conn.send_strings("PING", ["ok"]).bind(g)
    let eval2 = conn.eval_strings(scr, ["k2"]).bind(g)
    (eval1, ping, eval2)
  })
  let (eval1, ping, eval2) = prog |> @Effect.scoped |> @Async.wait
  assert_eq(
    eval1,
    Json::array([
      Json::string("EVALSHA"),
      Json::string("sha-test"),
      Json::string("1"),
      Json::string("k1"),
    ]),
  )
  assert_eq(ping, Json::array([Json::string("PING"), Json::string("ok")]))
  assert_eq(
    eval2,
    Json::array([
      Json::string("EVALSHA"),
      Json::string("sha-test"),
      Json::string("1"),
      Json::string("k2"),
    ]),
  )
}
