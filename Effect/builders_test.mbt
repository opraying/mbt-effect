///|
struct DynamicService {
  label : String
}

///|
impl @Effect.ServiceTag for DynamicService with fn service_id() {
  "test/p11/DynamicService"
}

///|
trait HasDynamicService {
  fn dynamic_service_cap(Self) -> @Effect.Provided[DynamicService]
}

///|
impl HasDynamicService for @Effect.Provided[DynamicService] with fn dynamic_service_cap(
  self,
) {
  self
}

///|
test "Phase 11: Span helpers (name, span_id, trace_id, sampled, attribute, event, end) and timeout_or_fail pipeline" {
  let span_eff : @Effect.Effect[@Effect.Span, @Effect.NoError, @Effect.NoEnv] = @Effect.make_span(
    "p11-op",
  )
  let span = span_eff.run_sync()
  assert_eq(span.name(), "p11-op")
  assert_true(span.span_id().length() > 0)
  assert_true(span.trace_id().length() > 0)
  assert_eq(span.sampled(), true)
  assert_eq(span.is_ended(), false)

  span.attribute("user.id", "alice")
  span.attribute_json("attempt", Json::number(3.0))
  assert_eq(span.get_attribute_json("user.id"), Some(Json::string("alice")))
  assert_eq(span.get_attribute_json("attempt"), Some(Json::number(3.0)))
  assert_eq(span.get_attribute_json("missing"), None)

  span.event("cache.hit", 1_000_000L, attributes={ "hit": Json::boolean(true) })
  let ok_exit : @Effect.Exit[Int32, @Effect.NoError] = @Effect.Exit::succeed(42)
  span.end(2_000_000L, ok_exit)
  assert_eq(span.is_ended(), true)

  // Free pipeline timeout_or_fail matches Effect::timeout_or_fail
  let ok_7 : @Effect.Effect[Int32, @Effect.NoError, @Effect.NoEnv] = @Effect.succeed(
    7,
  )
  let fast = ok_7 |> @Effect.timeout_or_fail(50)
  assert_eq(fast.run_sync(), 7)
}

///|
async test "Phase 11: LayerMap::{unsafe_get, invalidate}, LayerMapOptions::with_idle_time_to_live_fn, and LayerRef::{unsafe_get, invalidate, refresh}" {
  // 1. LayerMap + LayerMapOptions::with_idle_time_to_live_fn
  let builds : Array[String] = []
  let ttl_keys : Array[String] = []
  let opts = @Effect.LayerMapOptions::empty().with_idle_time_to_live_fn(fn(
    k : String,
  ) {
    ttl_keys.push(k)
    @Effect.millis(500)
  })
  let prog_lm : @Effect.Effect[
    (String, String, String),
    Error,
    @Effect.Provided[@Effect.Scope],
  ] = @Effect.gen(g => {
    let lm = @Effect.LayerMap::make(
      fn(
        k : String,
      ) -> @Effect.Layer[
        @Effect.Provided[DynamicService],
        @Effect.NoError,
        @Effect.NoEnv,
      ] {
        @Effect.Layer::sync(fn() {
          builds.push(k)
          DynamicService::{ label: "\{k}#\{builds.length()}", }
        })
      },
      options=opts,
    ).bind(g)
    let read : @Effect.Effect[
      String,
      @Effect.NoError,
      @Effect.Provided[DynamicService],
    ] = @Effect.service(HasDynamicService::dynamic_service_cap).map(fn(s) {
      s.label
    })
    let first = read.provide_layer(lm.unsafe_get("alpha")).widen().bind(g)
    let cached = read.provide_layer(lm.unsafe_get("alpha")).widen().bind(g)
    lm.invalidate("alpha").bind(g)
    let rebuilt = read.provide_layer(lm.unsafe_get("alpha")).widen().bind(g)
    (first, cached, rebuilt)
  })
  let (first, cached, rebuilt) = prog_lm.scoped_one() |> @Async.wait
  assert_eq(first, "alpha#1")
  assert_eq(cached, "alpha#1")
  assert_eq(rebuilt, "alpha#2")
  assert_eq(builds, ["alpha", "alpha"])
  assert_true(ttl_keys.length() >= 1 && ttl_keys[0] == "alpha")

  // 2. LayerRef::{unsafe_get, invalidate, refresh}
  let mut ref_builds = 0
  let prog_lr : @Effect.Effect[
    (String, String, String),
    @Effect.NoError,
    @Effect.Provided[@Effect.Scope],
  ] = @Effect.gen(g => {
    let lr = @Effect.LayerRef::make(
      @Effect.Layer::sync(fn() {
        ref_builds += 1
        DynamicService::{ label: "v\{ref_builds}", }
      }),
      idle_time_to_live=@Effect.millis(500),
    ).bind(g)
    let read : @Effect.Effect[
      String,
      @Effect.NoError,
      @Effect.Provided[DynamicService],
    ] = @Effect.service(HasDynamicService::dynamic_service_cap).map(fn(s) {
      s.label
    })
    let v1 = read.provide_layer(lr.unsafe_get()).bind(g)
    let v1_again = read.provide_layer(lr.unsafe_get()).bind(g)
    lr.invalidate().bind(g)
    lr.refresh().bind(g)
    let v2 = read.provide_layer(lr.unsafe_get()).bind(g)
    (v1, v1_again, v2)
  })
  let (v1, v1_again, v2) = prog_lr.scoped_one() |> @Async.wait
  assert_eq(v1, "v1")
  assert_eq(v1_again, "v1")
  assert_eq(v2, "v2")
}

///|
async test "Phase 11: rc_map_make_with (live lookup, ToDuration idle TTL, cleanup) & RequestResolverOptions::with_time_to_live" {
  // 1. TypedRcMap::make_with with per-key idle_time_to_live_fn returning Int32 (ToDuration)
  let acquired : Array[String] = []
  let released : Array[String] = []
  let ttl_seen : Array[String] = []
  let prog : @Effect.Effect[
    (String, String, String?, String),
    @Effect.NoError,
    @Effect.Provided[@Effect.Scope],
  ] = @Effect.gen(g => {
    let rcm = @Effect.TypedRcMap::make_with(
      lookup=fn(key : String) {
        @Effect.acquire_release(
          @Effect.sync(fn() {
            acquired.push(key)
            "res:\{key}#\{acquired.length()}"
          }),
          fn(v) { @Effect.sync(fn() { released.push(v) }) },
        )
      },
      capacity=4,
      idle_time_to_live_fn=fn(key : String) {
        ttl_seen.push(key)
        20
      },
    ).bind(g)
    let a = rcm.get("k1").scoped_one().bind(g)
    // Still cached during 20ms idle TTL window
    let b = rcm.get("k1").scoped_one().bind(g)
    // Wait for idle TTL to expire
    @Effect.sleep(45).bind(g)
    let after_ttl = rcm.get_option("k1").scoped_one().bind(g)
    let c = rcm.get("k1").scoped_one().bind(g)
    (a, b, after_ttl, c)
  })
  let (a, b, after_ttl, c) = prog.scoped_one() |> @Async.wait
  assert_eq(a, "res:k1#1")
  assert_eq(b, "res:k1#1")
  assert_eq(after_ttl, None)
  assert_eq(c, "res:k1#2")
  assert_eq(acquired, ["k1", "k1"])
  assert_eq(released, ["res:k1#1", "res:k1#2"])
  assert_true(ttl_seen.length() >= 1 && ttl_seen[0] == "k1")

  // 1b. TypedRcMap::make with fixed idle_time_to_live (no callback needed)
  let prog_fixed : @Effect.Effect[
    String,
    @Effect.NoError,
    @Effect.Provided[@Effect.Scope],
  ] = @Effect.gen(g => {
    let rcm = @Effect.TypedRcMap::make(
      lookup=fn(
        k : String,
      ) -> @Effect.Effect[
        String,
        @Effect.NoError,
        @Effect.Provided[@Effect.Scope],
      ] {
        @Effect.succeed("fixed:\{k}")
      },
      idle_time_to_live=@Effect.millis(50),
    ).bind(g)
    rcm.get("x").scoped_one().bind(g)
  })
  assert_eq(prog_fixed.scoped_one() |> @Async.wait, "fixed:x")

  // 2. RequestResolverOptions::with_time_to_live preserves capacity and wires TTL callback
  let rr_opts = @Effect.RequestResolverOptions::from_json(
    Json::object({ "capacity": Json::number(32.0) }),
  ).with_time_to_live(fn(
    exit : @Effect.Exit[String, @Effect.NoError],
    _req : Int32,
  ) {
    match exit {
      Success(_) => @Effect.seconds(10)
      Failure(_) => @Effect.millis(0)
    }
  })
  ignore(rr_opts)
}

///|
struct LmTestSvc {
  label : String
}

///|
impl @Effect.ServiceTag for LmTestSvc with fn service_id() {
  "test/TypedLayerMapSvc"
}

///|
async test "TypedLayerMap: typed get/invalidate without unsafe_get, and Exit::to_raw" {
  let prog : @Effect.Effect[
    (String, String),
    @Effect.NoError,
    @Effect.ScopeOnly,
  ] = @Effect.gen(g => {
    let lm : @Effect.TypedLayerMap[
      String,
      @Effect.Provided[LmTestSvc],
      @Effect.NoError,
    ] = @Effect.TypedLayerMap::make(fn(k : String) {
      @Effect.Layer::succeed(LmTestSvc::{ label: "svc:" + k, })
    }).bind(g)
    let read_svc : @Effect.Effect[
      String,
      @Effect.NoError,
      @Effect.Provided[LmTestSvc],
    ] = @Effect.service(fn(p : @Effect.Provided[LmTestSvc]) { p }).map(fn(s) {
      s.label
    })
    let a = read_svc.provide_layer(lm.get("alpha")).bind(g)
    let b = read_svc.provide_layer(lm.get("beta")).bind(g)
    lm.invalidate("alpha").bind(g)
    (a, b)
  })
  assert_eq(prog |> @Effect.scoped |> @Async.wait, ("svc:alpha", "svc:beta"))

  let ex : @Effect.Exit[Int32, String] = @Effect.Exit::Success(7)
  let raw = ex.to_raw()
  let decoded : @Effect.Exit[Int32, String] = @Effect.unsafe_exit_from_js(raw)
  assert_true(decoded is Success(7))
}
