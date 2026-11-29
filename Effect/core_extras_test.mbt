// Tests for typed ExecutionPlan, core Effect/Fiber/Layer/ManagedRuntime extras,
// and standard Cause errors.

///|
priv struct PlanEndpoint {
  url : String
}

///|
impl @Effect.ServiceTag for PlanEndpoint with fn service_id() {
  "test/PlanEndpoint"
}

///|
priv struct PlanPrefix {
  prefix : String
}

///|
impl @Effect.ServiceTag for PlanPrefix with fn service_id() {
  "test/PlanPrefix"
}

///|
priv struct PlanPairEnv {
  ep : @Effect.Provided[PlanEndpoint]
  pfx : @Effect.Provided[PlanPrefix]
}

///|
priv suberror PlanErr {
  Transient(String)
  Fatal(String)
}

///|
test "ExecutionPlan: multi-step failover, while_ predicate, CurrentMetadata, and onEvent lifecycle" {
  let seen_meta : Array[@Effect.PlanMetadata] = []
  let events : Array[String] = []

  let fetch : @Effect.Effect[String, PlanErr, @Effect.Provided[PlanEndpoint]] = @Effect.gen(g => {
      let ep = @Effect.service(fn(p : @Effect.Provided[PlanEndpoint]) { p }).bind(
        g,
      )
      let meta = @Effect.current_plan_metadata().bind(g)
      seen_meta.push(meta)
      if ep.url == "bad" {
        @Effect.fail(Transient("down")).bind(g)
      }
      ep.url
    },
  )

  let bad_layer : @Effect.Layer[
    @Effect.Provided[PlanEndpoint],
    PlanErr,
    @Effect.NoEnv,
  ] = @Effect.Layer::succeed(PlanEndpoint::{ url: "bad", })
  let good_layer : @Effect.Layer[
    @Effect.Provided[PlanEndpoint],
    PlanErr,
    @Effect.NoEnv,
  ] = @Effect.Layer::succeed(PlanEndpoint::{ url: "good", })

  let plan = @Effect.Plan::make([
    @Effect.PlanStep::make(provide=bad_layer, attempts=2, while_=fn(
      e : PlanErr,
    ) {
      e is Transient(_)
    }),
    @Effect.PlanStep::make(provide=good_layer, attempts=1),
  ])

  let out = fetch
    .run_with_plan(plan, on_event=fn(ev) {
      @Effect.sync(fn() {
        match ev {
          AttemptStart(attempt~, step_attempt~, step_index~) =>
            events.push("start:\{step_index}:\{step_attempt}:\{attempt}")
          AttemptSuccess(attempt~, step_attempt~, step_index~, ..) =>
            events.push("ok:\{step_index}:\{step_attempt}:\{attempt}")
          AttemptFailure(attempt~, step_attempt~, step_index~, cause~, ..) => {
            let tag = match cause {
              Fail(Transient(_)) => "transient"
              _ => "other"
            }
            events.push("fail:\{step_index}:\{step_attempt}:\{attempt}:\{tag}")
          }
        }
      })
    })
    .run_sync()

  assert_eq(out, "good")
  assert_eq(seen_meta.length(), 3)
  assert_eq(seen_meta[0], @Effect.PlanMetadata::{ attempt: 1, step_index: 0, })
  assert_eq(seen_meta[1], @Effect.PlanMetadata::{ attempt: 2, step_index: 0, })
  assert_eq(seen_meta[2], @Effect.PlanMetadata::{ attempt: 3, step_index: 1, })
  assert_eq(events, [
    "start:0:1:1", "fail:0:1:1:transient", "start:0:2:2", "fail:0:2:2:transient",
    "start:1:1:3", "ok:1:1:3",
  ])
}

///|
test "ExecutionPlan: while_ stops early on Fatal, merge, capture_requirements, and run_with_plan_some" {
  // Fatal error should abort step 0 immediately when while_ returns false, and NOT fall through
  let fatal_prog : @Effect.Effect[
    String,
    PlanErr,
    @Effect.Provided[PlanEndpoint],
  ] = @Effect.fail(Fatal("stop"))
  let s1 : @Effect.Plan[
    @Effect.Provided[PlanEndpoint],
    PlanErr,
    PlanErr,
    @Effect.NoEnv,
  ] = @Effect.Plan::make([
    @Effect.PlanStep::make(
      provide=@Effect.Layer::succeed(PlanEndpoint::{ url: "a", }),
      attempts=3,
      while_=fn(e : PlanErr) { e is Transient(_) },
    ),
  ])
  let s2_runs = Ref(0)
  let s2 : @Effect.Plan[
    @Effect.Provided[PlanEndpoint],
    PlanErr,
    PlanErr,
    @Effect.NoEnv,
  ] = @Effect.Plan::make([
    @Effect.PlanStep::make(
      provide=@Effect.Layer::sync(fn() {
        s2_runs.val += 1
        PlanEndpoint::{ url: "b", }
      }),
      attempts=1,
      while_=fn(e : PlanErr) { e is Transient(_) },
    ),
  ])
  let merged = s1.merge(s2)
  let exit_fatal = fatal_prog.run_with_plan(merged).run_sync_exit()
  assert_true(exit_fatal is Failure(Fail(Fatal("stop"))))
  assert_eq(s2_runs.val, 0)

  // run_with_plan_some discharges PlanEndpoint while keeping PlanPrefix in PlanR
  let both : @Effect.Effect[String, PlanErr, PlanPairEnv] = @Effect.gen(g => {
    let ep = @Effect.service(fn(r : PlanPairEnv) { r.ep }).bind(g)
    let pfx = @Effect.service(fn(r : PlanPairEnv) { r.pfx }).bind(g)
    pfx.prefix + ":" + ep.url
  })
  let plan_with_req : @Effect.Plan[
    @Effect.Provided[PlanEndpoint],
    PlanErr,
    PlanErr,
    @Effect.Provided[PlanPrefix],
  ] = @Effect.Plan::make([
    @Effect.PlanStep::make(
      provide=@Effect.Layer::succeed(PlanEndpoint::{ url: "ok", }),
    ),
  ])
  let pfx_layer : @Effect.Layer[
    @Effect.Provided[PlanPrefix],
    PlanErr,
    @Effect.NoEnv,
  ] = @Effect.Layer::succeed(PlanPrefix::{ prefix: "v1", })
  let res = both
    .run_with_plan_some(plan_with_req, fn(pfx, ep) { PlanPairEnv::{ ep, pfx, } })
    .provide_layer(pfx_layer)
    .run_sync()
  assert_eq(res, "v1:ok")

  // capture_requirements closes over ambient PlanPrefix
  let captured_prog : @Effect.Effect[
    String,
    PlanErr,
    @Effect.Provided[PlanPrefix],
  ] = @Effect.gen(g => {
    let closed = plan_with_req.capture_requirements().bind(g)
    let ep_only : @Effect.Effect[
      String,
      PlanErr,
      @Effect.Provided[PlanEndpoint],
    ] = @Effect.service(fn(p : @Effect.Provided[PlanEndpoint]) { p }).map(fn(
      ep,
    ) {
      ep.url
    })
    let ran : @Effect.Effect[String, PlanErr, @Effect.Provided[PlanPrefix]] = ep_only
      .run_with_plan(closed)
      .relax()
    ran.bind(g)
  })
  let captured_res = captured_prog.provide_layer(pfx_layer).run_sync()
  assert_eq(captured_res, "ok")
}

///|
async test "Core Effect/Fiber/Layer/ManagedRuntime extras" {
  // yield_now, fiber_id, current_span / current_span_option, filter_or_else
  let fid_prog : @Effect.Effect[Int32, @Effect.NoError, @Effect.NoEnv] = @Effect.gen(g => {
      @Effect.yield_now().bind(g)
      @Effect.fiber_id().bind(g)
    },
  )
  let fid = fid_prog |> @Async.wait
  assert_true(fid >= 0)

  let no_span_prog : @Effect.Effect[
    @Effect.Span?,
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @Effect.current_span_option()
  assert_true(no_span_prog.run_sync() is None)

  let span_name_prog : @Effect.Effect[
    String,
    @Effect.NoSuchElementError,
    @Effect.NoEnv,
  ] = @Effect.with_span(
    @Effect.current_span().map(fn(s) { s.name() }),
    "demo-span",
  )
  assert_eq(span_name_prog.run_sync(), "demo-span")

  let filtered_prog : @Effect.Effect[Int32, @Effect.NoError, @Effect.NoEnv] = @Effect.succeed(
    3,
  ).filter_or_else(fn(n) { n > 10 }, fn(n) { @Effect.succeed(n * 10) })
  assert_eq(filtered_prog.run_sync(), 30)

  // interrupt() interrupts the running fiber
  let intr_exit : @Effect.Exit[Int32, @Effect.NoError] = @Effect.interrupt().run_sync_exit()
  assert_true(intr_exit is Failure(Interrupt))

  // never() is interruptible via Fiber::interrupt_unsafe & observed via Fiber::add_observer / poll_unsafe
  let fib : @Effect.Fiber[Int32, @Effect.NoError] = @Effect.never().run_fork()
  assert_true(fib.id() >= 0)
  assert_true(fib.poll_unsafe() is None)
  let observed : Array[Bool] = []
  let _unsub = fib.add_observer(fn(ex) {
    observed.push(ex is Failure(Interrupt))
  })
  fib.interrupt_unsafe()
  let await_prog : @Effect.Effect[
    @Effect.Exit[Int32, @Effect.NoError],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = fib.await_exit()
  let joined_exit = await_prog |> @Async.wait
  assert_true(joined_exit is Failure(Interrupt))
  assert_true(fib.poll_unsafe() is Some(Failure(Interrupt)))
  assert_eq(observed, [true])

  // Layer::suspend & Layer::flat_map
  let lazy_count = Ref(0)
  let base : @Effect.Layer[
    @Effect.Provided[PlanPrefix],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @Effect.Layer::suspend(fn() {
    lazy_count.val += 1
    @Effect.Layer::succeed(PlanPrefix::{ prefix: "lazy", })
  })
  assert_eq(lazy_count.val, 0)
  let derived : @Effect.Layer[
    @Effect.Provided[PlanEndpoint],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = base.flat_map(fn(p) {
    @Effect.Layer::succeed(PlanEndpoint::{ url: p.prefix + "/api", })
  })
  let read_url : @Effect.Effect[
    String,
    @Effect.NoError,
    @Effect.Provided[PlanEndpoint],
  ] = @Effect.service(fn(ep : @Effect.Provided[PlanEndpoint]) { ep }).map(fn(
    ep,
  ) {
    ep.url
  })
  let url = read_url.provide_layer(derived).run_sync()
  assert_eq(lazy_count.val, 1)
  assert_eq(url, "lazy/api")

  // ManagedRuntime::run_sync_exit, run_fork, run_callback & Runtime::run_callback
  let rt = @Effect.ManagedRuntime::make(derived)
  let exit1 = rt.run_sync_exit(read_url)
  assert_true(exit1 is Success("lazy/api"))

  let cb_seen : Array[String] = []
  let _cancel = rt.run_callback(read_url, fn(ex) {
    match ex {
      Success(v) => cb_seen.push(v)
      Failure(_) => cb_seen.push("fail")
    }
  })
  let built = @Async.ready(rt)
  let cb_seen2 : Array[String] = []
  let _cancel2 = built.run_callback(read_url, fn(ex) {
    match ex {
      Success(v) => cb_seen2.push(v)
      Failure(_) => cb_seen2.push("fail")
    }
  })
  let forked : @Effect.Fiber[String, Error] = rt.run_fork(read_url)
  let join_forked : @Effect.Effect[String, Error, @Effect.NoEnv] = forked.join()
  let forked_val = join_forked |> @Async.wait
  assert_eq(forked_val, "lazy/api")
  assert_eq(cb_seen, ["lazy/api"])
  assert_eq(cb_seen2, ["lazy/api"])
  @Async.dispose(rt)

  // Standard Cause errors
  let e1 = @Effect.IllegalArgumentError(message="bad arg")
  let e2 = @Effect.ExceededCapacityError(message="full")
  let e3 = @Effect.UnknownError(message="boom")
  assert_eq(e1.to_string(), "IllegalArgumentError: bad arg")
  assert_eq(e2.to_string(), "ExceededCapacityError: full")
  assert_eq(e3.to_string(), "UnknownError: boom")
}

///|
async test "Effect: Stage 9 Exit::void_, Duration::negative_infinity, Plan::step_count, BatchResolver::never, Context::merge_all, current_scope, unit_undefined" {
  let v : @Effect.Exit[Unit, @Effect.NoError] = @Effect.Exit::void_()
  assert_true(v is Success(_))

  let neg_inf = @Effect.Duration::negative_infinity()
  assert_true(!neg_inf.is_finite())

  let step_layer : @Effect.Layer[
    @Effect.Provided[PlanEndpoint],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @Effect.Layer::succeed(PlanEndpoint::{ url: "p1", })
  let plan : @Effect.Plan[
    @Effect.Provided[PlanEndpoint],
    @Effect.NoError,
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @Effect.Plan::make([
    @Effect.PlanStep::make(provide=step_layer),
    @Effect.PlanStep::make(provide=step_layer),
  ])
  assert_eq(plan.step_count(), 2)

  let never_rr : @Effect.BatchResolver[
    Int32,
    Int32,
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @Effect.BatchResolver::never()
  let d_eff : @Effect.Effect[Unit, @Effect.NoError, @Effect.NoEnv] = never_rr.delay_effect()
  assert_eq(d_eff |> @Async.wait, ())

  let merged = @Effect.Context::merge_all([])
  ignore(merged)

  let scoped_prog : @Effect.Effect[Bool, @Effect.NoError, @Effect.ScopeOnly] = @Effect.current_scope().map(fn(
      _s,
    ) {
      true
    },
  )
  assert_true(scoped_prog |> @Effect.scoped |> @Async.wait)

  let u : @Effect.Effect[Unit, @Effect.NoError, @Effect.NoEnv] = @Effect.unit_undefined()
  assert_eq(u.run_sync(), ())
  let _sig : @Effect.Effect[@Effect.AbortSignal, @Effect.NoError, @Effect.NoEnv] = @Effect.abort_signal()
}

///|
async test "Effect: Context::{get_service_option, has_same_cache}, Scope::{strategy, state_tag}, and tracer" {
  let empty = @Effect.Context::merge_all([])
  assert_true(empty.has_same_cache(empty))
  let opt_scope : @Effect.Scope? = empty.get_service_option()
  assert_true(opt_scope is None)

  let sc_info : @Effect.Effect[
    (String, String),
    @Effect.NoError,
    @Effect.ScopeOnly,
  ] = @Effect.current_scope().map(fn(sc) { (sc.strategy(), sc.state_tag()) })
  let (strategy, state_tag) = sc_info |> @Effect.scoped |> @Async.wait
  assert_eq(strategy, "sequential")
  assert_true(state_tag == "Empty" || state_tag == "Open")

  let _tr = (
    @Effect.tracer() :
    @Effect.Effect[@Effect.Tracer, @Effect.NoError, @Effect.NoEnv]).run_sync()
}

///|
priv struct TestFibRef {
  n : Int32
}

///|
impl @Effect.ReferenceTag for TestFibRef with fn reference_id() {
  "test/CoreExtras/TestFibRef"
}

///|
impl @Effect.ReferenceTag for TestFibRef with fn default_value() {
  { n: 7, }
}

///|
priv suberror FilterErr {
  BadNum(Int32)
  BadText(String)
}

///|
test "Effect: Cause, Context, Duration, Request, Runtime, and Scope parity additions" {
  // Cause: AsyncFiberError + cause_empty
  let fib : @Effect.Fiber[Int32, @Effect.NoError] = @Effect.succeed(1).run_fork()
  let afe = @Effect.AsyncFiberError::make(fib)
  assert_true(@Effect.cause_is_async_fiber_error(afe))
  assert_eq(afe.tag(), "AsyncFiberError")
  assert_true(afe.message().length() > 0)
  assert_eq(afe.fiber().id(), fib.id())
  let empty_c = @Effect.cause_empty()
  assert_true(@Effect.cause_is_cause(empty_c))
  let fail_c = @Effect.cause_fail("boom")
  assert_true(empty_c.combine(fail_c).find_fail() is Ok(_))

  // Context: map_unsafe, pick, omit
  let svc_a = @Effect.context_service("test/CoreExtras/SvcA").as_key()
  let svc_b = @Effect.context_service("test/CoreExtras/SvcB").as_key()
  let ctx = @Effect.Context::make(svc_a, "alpha").add(svc_b, "beta")
  let m = ctx.map_unsafe()
  assert_eq(m.size(), 2)
  assert_true(m.has("test/CoreExtras/SvcA"))
  assert_true(m.has("test/CoreExtras/SvcB"))
  let picked = ctx.pick([svc_a])
  assert_eq(picked.map_unsafe().size(), 1)
  assert_true(picked.get_option(svc_a) is Some(_))
  assert_true(picked.get_option(svc_b) is None)
  let omitted = ctx.omit([svc_a])
  assert_eq(omitted.map_unsafe().size(), 1)
  assert_true(omitted.get_option(svc_a) is None)
  assert_true(omitted.get_option(svc_b) is Some(_))

  // Duration: value, CombinerMax, CombinerMin, ReducerSum
  assert_eq(
    @Effect.Duration::millis(25).value(),
    @Effect.DurationValue::Millis(25.0),
  )
  assert_eq(
    @Effect.Duration::nanos(500L).value(),
    @Effect.DurationValue::Nanos(500L),
  )
  assert_eq(
    @Effect.Duration::infinity().value(),
    @Effect.DurationValue::Infinity,
  )
  assert_eq(
    @Effect.Duration::negative_infinity().value(),
    @Effect.DurationValue::NegativeInfinity,
  )
  let cmax = @Effect.Duration::combiner_max()
  let cmin = @Effect.Duration::combiner_min()
  assert_eq(
    cmax.combine(@Effect.seconds(1), @Effect.seconds(4)),
    @Effect.seconds(4),
  )
  assert_eq(
    cmin.combine(@Effect.seconds(1), @Effect.seconds(4)),
    @Effect.seconds(1),
  )
  let rsum = @Effect.Duration::reducer_sum()
  assert_eq(rsum.initial_value(), @Effect.Duration::zero())
  assert_eq(
    rsum.combine(@Effect.millis(10), @Effect.millis(15)),
    @Effect.millis(25),
  )
  assert_eq(
    rsum.combine_all([
      @Effect.seconds(1),
      @Effect.seconds(2),
      @Effect.seconds(3),
    ]),
    @Effect.seconds(6),
  )

  // Request: request_prototype, request_class
  let _proto = @Effect.request_prototype()
  let req0 = @Effect.request_class()
  assert_true(@Effect.request_is_request(req0))
  let req1 = @Effect.request_class(args={ "id": Json::number(42.0) })
  assert_true(@Effect.request_is_request(req1))
  assert_eq(req1.get("id"), Some(Json::number(42.0)))

  // Runtime: errorExitCode, errorReported
  assert_eq(@Effect.runtime_error_exit_code(), "~effect/Runtime/errorExitCode")
  assert_eq(@Effect.runtime_error_reported(), "~effect/Runtime/errorReported")

  // Scope: parent
  let root_sc = @Effect.scope_make_unsafe()
  assert_true(root_sc.as_scope().parent() is None)
  let child_sc = @Effect.scope_fork_unsafe(root_sc.as_scope())
  assert_true(child_sc.as_scope().parent() is Some(_))
}

///|
async test "Effect: catch_filter, catch_cause_filter, current_fiber, fn_untraced*, span_annotations, span_links" {
  // catch_filter hit & miss (with and without or_else)
  let num_filter : @Effect.Filter = @Effect.Filter::make(fn(
    e : FilterErr,
  ) -> Result[Int32, FilterErr] {
    match e {
      BadNum(n) => Ok(n * 2)
      other => Err(other)
    }
  })
  let hit : @Effect.Effect[String, FilterErr, @Effect.NoEnv] = @Effect.fail(
    BadNum(21),
  ).catch_filter(num_filter, fn(n : Int32) { @Effect.succeed("n=\{n}") })
  assert_eq(hit.run_sync(), "n=42")

  let miss_no_else : @Effect.Effect[String, FilterErr, @Effect.NoEnv] = @Effect.fail(
    BadText("nope"),
  ).catch_filter(num_filter, fn(n : Int32) { @Effect.succeed("n=\{n}") })
  assert_true(miss_no_else.run_sync_exit() is Failure(Fail(BadText("nope"))))

  let miss_or_else : @Effect.Effect[String, FilterErr, @Effect.NoEnv] = @Effect.fail(
    BadText("abc"),
  ).catch_filter(num_filter, fn(n : Int32) { @Effect.succeed("n=\{n}") }, or_else=fn(
    e : FilterErr,
  ) {
    match e {
      BadText(s) => @Effect.succeed("else:" + s)
      BadNum(n) => @Effect.succeed("num:\{n}")
    }
  })
  assert_eq(miss_or_else.run_sync(), "else:abc")

  // catch_cause_filter
  let die_filter : @Effect.Filter = @Effect.Filter::make(fn(
    c : @Effect.CauseRaw,
  ) -> Result[String, @Effect.CauseRaw] {
    match c.find_die() {
      Ok(_) => Ok("caught-die")
      Err(rest) => Err(rest)
    }
  })
  let ccf_hit : @Effect.Effect[String, FilterErr, @Effect.NoEnv] = @Effect.die(
    "kaboom",
  ).catch_cause_filter(die_filter, fn(tag : String, _cause) {
    @Effect.succeed(tag)
  })
  assert_eq(ccf_hit.run_sync(), "caught-die")

  // current_fiber & Fiber inspection
  let mut op_count = 0
  let mut tracer_on = false
  let mut max_ops = 0
  let mut ref_val = 0
  let mut log_lvl = @Effect.LogLevel::Info
  let ran_task = Ref(false)
  let fib_prog : @Effect.Effect[Int32, @Effect.NoError, @Effect.NoEnv] = @Effect.gen(g => {
      @Effect.yield_now().bind(g)
      let ef = @Effect.current_fiber().bind(g)
      let f : @Effect.Fiber[Unit, @Effect.NoError] = ef.as_fiber()
      op_count = f.current_op_count()
      let cache = f.cache()
      let _sched = cache.scheduler()
      tracer_on = cache.tracer_enabled()
      max_ops = cache.max_ops_before_yield()
      let _py = cache.prevent_yield()
      ref_val = (f.get_ref() : TestFibRef).n
      log_lvl = f.get_upstream_ref(@Effect.CurrentLogLevel::default_value()).0
      let ctx = f.context()
      f.set_context(ctx)
      let disp = f.current_dispatcher()
      disp.schedule_task(fn() { ran_task.val = true }, 0)
      disp.flush()
      f.id()
    },
  )
  let fid = fib_prog |> @Async.wait
  assert_true(ran_task.val)
  assert_true(fid >= 0)
  assert_true(op_count >= 0)
  assert_true(tracer_on)
  assert_true(max_ops > 0)
  assert_eq(ref_val, 7)
  assert_eq(log_lvl, @Effect.LogLevel::Info)

  // fn_untraced / fn_untraced1 / fn_untraced_eager / fn_untraced_eager1
  let u0 : @Effect.Effect[Int32, @Effect.NoError, @Effect.NoEnv] = @Effect.fn_untraced(async fn(
      g,
    ) -> Int32 raise @Effect.NoError {
      let a = @Effect.succeed(10).bind(g)
      let b = @Effect.sleep(1).map(fn(_) { 5 }).bind(g)
      a + b
    },
  )
  assert_eq(u0 |> @Async.wait, 15)
  let u1 = @Effect.fn_untraced1(async fn(
    g,
    x : Int32,
  ) -> Int32 raise @Effect.NoError {
    @Effect.succeed(x * 3).bind(g)
  })
  assert_eq(u1(7).run_sync(), 21)

  let ue0 : @Effect.Effect[Int32, @Effect.NoError, @Effect.NoEnv] = @Effect.fn_untraced_eager(async fn(
      g,
    ) -> Int32 raise @Effect.NoError {
      @Effect.succeed(99).bind(g)
    },
  )
  assert_eq(ue0.run_sync(), 99)
  let ue1 = @Effect.fn_untraced_eager1(async fn(
    g,
    x : Int32,
  ) -> Int32 raise @Effect.NoError {
    @Effect.succeed(x + 1).bind(g)
  })
  assert_eq(ue1(41).run_sync(), 42)

  // span_annotations & span_links
  let anns = (
    @Effect.annotate_spans(@Effect.span_annotations(), "env", "prod") :
    @Effect.Effect[Map[String, Json], @Effect.NoError, @Effect.NoEnv]).run_sync()
  assert_eq(anns.get("env"), Some(Json::string("prod")))

  let sp = (
    @Effect.make_span("linked-target") :
    @Effect.Effect[@Effect.Span, @Effect.NoError, @Effect.NoEnv]).run_sync()
  let any_sp = sp.as_any_span()
  let links = (
    @Effect.span_links().link_spans([any_sp], attributes={
      "rel": Json::string("follows"),
    }) : @Effect.Effect[Array[@Effect.SpanLink], @Effect.NoError, @Effect.NoEnv]).run_sync()
  assert_eq(links.length(), 1)
  assert_eq(links[0].span.span_id(), any_sp.span_id())
  assert_eq(links[0].span.trace_id(), any_sp.trace_id())
  assert_eq(links[0].attributes.get("rel"), Some(Json::string("follows")))
}

///|
async test "Effect: FiberHandle, Layer::from_build, LayerMap, LayerRef, ManagedRuntime, RcMap, RequestResolver, Resource, ScopedRef" {
  // FiberHandle: state, get_unsafe, deferred
  let fh_prog : @Effect.Effect[
    (Bool, Bool, Bool, Bool),
    Error,
    @Effect.Provided[@Effect.Scope],
  ] = @Effect.gen(g => {
    let fh : @Effect.FiberHandle = @Effect.FiberHandle::make().bind(g)
    let st0 = fh.state()
    let open0 = st0 is Open(fiber=None, ..)
    let unsafe0 = (fh.get_unsafe() : @Effect.Fiber[Unit, @Effect.NoError]?)
      is None
    let _f = fh
      .run(
        (
          @Effect.never() :
          @Effect.Effect[Unit, @Effect.NoError, @Effect.Provided[@Effect.Scope]]),
      )
      .bind(g)
    let st1 = fh.state()
    let open1 = match st1 {
      Open(fiber=Some(_), fibers~) => fibers.length() == 1
      _ => false
    }
    let unsafe1 = (fh.get_unsafe() : @Effect.Fiber[Unit, @Effect.NoError]?)
      is Some(_)
    let def = fh.deferred()
    assert_eq(def.is_done().bind_ok(g), false)
    fh.clear().bind_ok(g)
    (open0, unsafe0, open1, unsafe1)
  })
  let (open0, unsafe0, open1, unsafe1) = fh_prog.scoped_one() |> @Async.wait
  assert_true(open0 && unsafe0 && open1 && unsafe1)

  // Layer::from_build
  let built_layer : @Effect.Layer[
    @Effect.Provided[PlanEndpoint],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @Effect.Layer::from_build(fn(_memo, _scope) {
    let k = @Effect.context_service("test/PlanEndpoint").as_key()
    @Effect.succeed(
      @Effect.Context::make(k, PlanEndpoint::{ url: "from-build", }),
    )
  })
  let ep_url = @Effect.service(fn(p : @Effect.Provided[PlanEndpoint]) { p })
    .map(fn(ep) { ep.url })
    .provide_layer(built_layer)
    .run_sync()
  assert_eq(ep_url, "from-build")

  // LayerMap: context_effect, context_effect_option, rc_map
  let lm_prog : @Effect.Effect[
    (Bool, Bool, Int32),
    Error,
    @Effect.Provided[@Effect.Scope],
  ] = @Effect.gen(g => {
    let lm = @Effect.LayerMap::make(fn(
      k : String,
    ) -> @Effect.Layer[
      @Effect.Provided[PlanPrefix],
      @Effect.NoError,
      @Effect.NoEnv,
    ] {
      @Effect.Layer::succeed(PlanPrefix::{ prefix: k, })
    }).bind(g)
    let before = lm.context_effect_option("one").bind(g)
    let ctx1 = lm.context_effect("one").bind(g)
    let after = lm.context_effect_option("one").bind(g)
    let rcm = lm.rc_map()
    let _sc = rcm.scope()
    let _c = rcm.context()
    let _ttl = rcm.idle_time_to_live("one")
    let _looked : @Effect.Context = rcm.lookup("two").bind(g)
    let opt_svc : PlanPrefix? = ctx1.get_service_option()
    (before is None, after is Some(_) && opt_svc is Some(_), rcm.capacity())
  })
  let (b_none, a_some, cap) = lm_prog.scoped_one() |> @Async.wait
  assert_true(b_none && a_some)
  assert_true(cap == -1)

  // LayerRef: context_effect, rc_ref
  let lr_prog : @Effect.Effect[Bool, Error, @Effect.Provided[@Effect.Scope]] = @Effect.gen(g => {
      let lr = @Effect.LayerRef::make(
        @Effect.Layer::succeed(PlanPrefix::{ prefix: "ref-pfx", }),
      ).bind(g)
      let _rr = lr.rc_ref()
      let ctx = lr.context_effect().bind(g)
      let pfx : PlanPrefix? = ctx.get_service_option()
      pfx is Some(_)
    },
  )
  assert_true(lr_prog.scoped_one() |> @Async.wait)

  // ManagedRuntime: cached_context, memo_map, scope, context_effect, context, run_promise_exit
  let mr = @Effect.ManagedRuntime::make(built_layer)
  assert_true(mr.cached_context() is None)
  let _mm = mr.memo_map()
  let _mr_sc = mr.scope()
  let _ctx_eff : @Effect.Context = mr.context_effect().run_sync()
  assert_true(mr.cached_context() is Some(_))
  let ctx_prom : @Effect.Context = mr.context().to_effect() |> @Async.wait
  let ep_from_mr : PlanEndpoint? = ctx_prom.get_service_option()
  assert_true(ep_from_mr is Some(_))
  let read_ep : @Effect.Effect[
    String,
    @Effect.NoError,
    @Effect.Provided[PlanEndpoint],
  ] = @Effect.service(fn(p : @Effect.Provided[PlanEndpoint]) { p }).map(fn(ep) {
    ep.url
  })
  let raw_exit : @Effect.ExitRaw = mr.run_promise_exit(read_ep).to_effect()
    |> @Async.wait
  let decoded : @Effect.Exit[String, Error] = @Effect.unsafe_exit_from_js(
    raw_exit,
  )
  assert_true(decoded is Success("from-build"))
  @Async.dispose(mr)

  // RequestResolver: batch_key, collect_while, pre_check, run_all
  let br = @Effect.BatchResolver::from_function(fn(n : Int32) { n + 1 })
  let raw_rr = br.as_raw()
  assert_true(raw_rr.pre_check() is None)
  let req_a : @Effect.BatchRequest[Int32, Int32, @Effect.NoError] = @Effect.BatchRequest::make(
    "AddOne", 41,
  )
  let out_ref : Ref[@Effect.Exit[Int32, @Effect.NoError]?] = Ref(None)
  let entry_a = @Effect.Entry::make(req_a.as_raw(), @Effect.context_empty(), on_complete=fn(
    ex,
  ) {
    out_ref.val = Some(ex)
  })
  let _bk = raw_rr.batch_key(entry_a).to_json()
  assert_true(raw_rr.collect_while(@Effect.ReadonlySet::from_array([entry_a])))
  raw_rr.run_all([entry_a], 0).run_sync()
  assert_true(out_ref.val is Some(Success(42)))

  let cached_br = (
    br.with_cache(capacity=16) :
    @Effect.Effect[
      @Effect.BatchResolver[Int32, Int32, @Effect.NoError, @Effect.NoEnv],
      @Effect.NoError,
      @Effect.NoEnv,
    ]).run_sync()
  match cached_br.as_raw().pre_check() {
    Some(pred) => assert_true(pred(entry_a))
    None => abort("expected cached resolver pre_check to be Some")
  }

  // Resource: acquire, scoped_ref + ScopedRef: backing
  let res_prog : @Effect.Effect[Unit, Error, @Effect.Provided[@Effect.Scope]] = @Effect.gen(g => {
      let res = @Effect.resource_manual(@Effect.succeed(123)).bind(g)
      let _sref = res.scoped_ref()
      let _sync_ref = _sref.backing()
      let _acq = res.acquire().bind(g)
    },
  )
  res_prog.scoped_one() |> @Async.wait
}
