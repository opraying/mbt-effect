// Package-local FFI bindings for core Effect extras:
// ExecutionPlan, Fiber unsafe/observer hooks, ManagedRuntime callbacks,
// Layer.suspend / Layer.flatMap, and Effect value/fiber/span helpers.

///|
#module("effect/ExecutionPlan")
extern "js" fn ffi_ep_make_1(step0 : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/ExecutionPlan")
extern "js" fn ffi_ep_merge_2(plan0 : @ffi.Js, plan1 : @ffi.Js) -> @ffi.Js = "merge"

///|
#module("effect/Effect")
extern "js" fn ffi_ep_with_execution_plan(
  effect : @ffi.Js,
  plan : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "withExecutionPlan"

///|
extern "js" fn ffi_ep_step_obj(
  provide : @ffi.Js,
  attempts : @ffi.Js,
  while_fn : @ffi.Js,
) -> @ffi.Js =
  #| (provide, attempts, whileFn) => {
  #|   const step = { provide };
  #|   if (attempts !== undefined) step.attempts = attempts;
  #|   if (whileFn !== undefined) step.while = whileFn;
  #|   return step;
  #| }

///|
extern "js" fn ffi_ep_capture_requirements(plan : @ffi.Js) -> @ffi.Js =
  #| (plan) => plan.captureRequirements

///|
extern "js" fn ffi_ep_on_event_opts(on_event : (@ffi.Js) -> @ffi.Js) -> @ffi.Js =
  #| (onEvent) => ({ onEvent })

///|
extern "js" fn ffi_ep_event_tag(ev : @ffi.Js) -> String =
  #| (ev) => String(ev._tag ?? "")

///|
extern "js" fn ffi_ep_event_attempt(ev : @ffi.Js) -> @ffi.Js =
  #| (ev) => ev.attempt

///|
extern "js" fn ffi_ep_event_step_attempt(ev : @ffi.Js) -> @ffi.Js =
  #| (ev) => ev.stepAttempt

///|
extern "js" fn ffi_ep_event_step_index(ev : @ffi.Js) -> @ffi.Js =
  #| (ev) => ev.stepIndex

///|
extern "js" fn ffi_ep_event_duration(ev : @ffi.Js) -> @ffi.Js =
  #| (ev) => ev.duration

///|
extern "js" fn ffi_ep_event_cause(ev : @ffi.Js) -> @ffi.Js =
  #| (ev) => ev.cause

///|
extern "js" fn ffi_ep_meta_attempt(meta : @ffi.Js) -> @ffi.Js =
  #| (meta) => meta.attempt

///|
extern "js" fn ffi_ep_meta_step_index(meta : @ffi.Js) -> @ffi.Js =
  #| (meta) => meta.stepIndex

///|
#module("effect/Effect")
extern "js" fn ffi_core_callback(register : (@ffi.Js) -> Unit) -> @ffi.Js = "callback"

///|
#module("effect/Effect")
extern "js" fn ffi_core_with_fiber(f : (@ffi.Js) -> @ffi.Js) -> @ffi.Js = "withFiber"

///|
#module("effect/Effect")
extern "js" fn ffi_core_service_option(key : @ffi.Js) -> @ffi.Js = "serviceOption"

///|
extern "js" fn ffi_span_is_local(span : @ffi.Js) -> Bool =
  #| (s) => s !== null && typeof s === "object" && s._tag === "Span"

///|
extern "js" fn ffi_core_fiber_id(fiber : @ffi.Js) -> @ffi.Js =
  #| (fiber) => fiber.id

///|
extern "js" fn ffi_core_fiber_poll_unsafe(fiber : @ffi.Js) -> @ffi.Js =
  #| (fiber) => fiber.pollUnsafe()

///|
extern "js" fn ffi_core_fiber_interrupt_unsafe(fiber : @ffi.Js) -> Unit =
  #| (fiber) => { fiber.interruptUnsafe(); }

///|
#module("effect/Fiber")
extern "js" fn ffi_core_fiber_await(fiber : @ffi.Js) -> @ffi.Js = "await"

///|
extern "js" fn ffi_core_fiber_add_observer(
  fiber : @ffi.Js,
  cb : (@ffi.Js) -> Unit,
) -> () -> Unit =
  #| (fiber, cb) => {
  #|   const unsub = fiber.addObserver((exit) => cb(exit));
  #|   return () => { unsub(); };
  #| }

///|
extern "js" fn ffi_core_runtime_run_callback(
  rt : @ffi.Js,
  effect : @ffi.Js,
  on_exit : (@ffi.Js) -> Unit,
) -> () -> Unit =
  #| (rt, effect, onExit) => {
  #|   const cancel = rt.runCallback(effect, { onExit: (exit) => onExit(exit) });
  #|   return () => { cancel(); };
  #| }

///|
#module("effect/Layer")
extern "js" fn ffi_core_layer_suspend(f : () -> @ffi.Js) -> @ffi.Js = "suspend"

///|
#module("effect/Layer")
extern "js" fn ffi_core_layer_flat_map(
  layer : @ffi.Js,
  f : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "flatMap"

///|
extern "js" fn ffi_core_dur_neg_inf() -> @ffi.Js =
  #| () => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   return req("effect/Duration").negativeInfinity;
  #| }

///|
extern "js" fn ffi_core_plan_steps_len(plan : @ffi.Js) -> @ffi.Js =
  #| (p) => (p && Array.isArray(p.steps)) ? p.steps.length : 0

///|
extern "js" fn ffi_core_rr_never() -> @ffi.Js =
  #| () => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   return req("effect/RequestResolver").never;
  #| }

///|
extern "js" fn ffi_core_rr_delay(resolver : @ffi.Js) -> @ffi.Js =
  #| (r) => r.delay

///|
extern "js" fn ffi_core_ctx_merge_all(
  contexts : FixedArray[@ffi.Js],
) -> @ffi.Js =
  #| (ctxs) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   return req("effect/Context").mergeAll(...ctxs);
  #| }

///|
extern "js" fn ffi_core_eff_const(name : String) -> @ffi.Js =
  #| (name) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   return req("effect/Effect")[name];
  #| }

///|
extern "js" fn ffi_core_ctx_get_or_undefined_unsafe(
  ctx : @ffi.Js,
  key : String,
) -> @ffi.Js =
  #| (ctx, key) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   return req("effect/Context").getOrUndefinedUnsafe(ctx, key);
  #| }

///|
extern "js" fn ffi_core_ctx_has_same_cache(a : @ffi.Js, b : @ffi.Js) -> Bool =
  #| (a, b) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   return Boolean(req("effect/Context").hasSameCache(a, b));
  #| }

///|
extern "js" fn ffi_core_rc_map_capacity(m : @ffi.Js) -> @ffi.Js =
  #| (m) => Number.isFinite(m.capacity) ? (m.capacity | 0) : -1

///|
extern "js" fn ffi_core_rc_map_is_closed(m : @ffi.Js) -> Bool =
  #| (m) => Boolean(m && m.state && m.state._tag === "Closed")

///|
extern "js" fn ffi_core_scope_strategy(s : @ffi.Js) -> String =
  #| (s) => typeof s.strategy === "string" ? s.strategy : "sequential"

///|
extern "js" fn ffi_core_scope_state_tag(s : @ffi.Js) -> String =
  #| (s) => (s && s.state && typeof s.state._tag === "string") ? s.state._tag : "Open"

// ---- Shared module export & Cause/Context/Duration helpers ------------------

///|
extern "js" fn ffi_core_mod_export(
  mod_name : String,
  export_name : String,
) -> @ffi.Js =
  #| (modName, exportName) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   return req(modName)[exportName];
  #| }

///|
extern "js" fn ffi_core_async_fiber_error_new(fiber : @ffi.Js) -> @ffi.Js =
  #| (fiber) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   const Ctor = req("effect/Cause").AsyncFiberError;
  #|   return new Ctor(fiber);
  #| }

///|
extern "js" fn ffi_core_async_fiber_error_fiber(err : @ffi.Js) -> @ffi.Js =
  #| (err) => err.fiber

///|
extern "js" fn ffi_core_ctx_map_unsafe(ctx : Context) -> ReadonlyMap =
  #| (ctx) => ctx.mapUnsafe

///|
extern "js" fn ffi_core_ctx_omit(
  ctx : Context,
  keys : FixedArray[@ffi.Js],
) -> Context =
  #| (ctx, keys) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   return req("effect/Context").omit(...keys)(ctx);
  #| }

///|
extern "js" fn ffi_core_ctx_pick(
  ctx : Context,
  services : FixedArray[@ffi.Js],
) -> Context =
  #| (ctx, services) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   return req("effect/Context").pick(...services)(ctx);
  #| }

///|
extern "js" fn ffi_core_readonly_map_size(m : ReadonlyMap) -> @ffi.Js =
  #| (m) => m.size | 0

///|
extern "js" fn ffi_core_readonly_map_has(m : ReadonlyMap, key : String) -> Bool =
  #| (m, key) => Boolean(m.has(key))

///|
extern "js" fn ffi_core_dur_value_tag(d : Duration) -> String =
  #| (d) => String(d.value._tag)

///|
extern "js" fn ffi_core_dur_value_millis(d : Duration) -> Double =
  #| (d) => d.value.millis

///|
extern "js" fn ffi_core_dur_value_nanos(d : Duration) -> Int64 =
  #| (d) => BigInt.asIntN(64, d.value.nanos)

///|
extern "js" fn ffi_core_combiner_combine(
  c : @ffi.Js,
  a : @ffi.Js,
  b : @ffi.Js,
) -> @ffi.Js =
  #| (c, a, b) => c.combine(a, b)

///|
extern "js" fn ffi_core_reducer_initial_value(r : @ffi.Js) -> @ffi.Js =
  #| (r) => r.initialValue

///|
extern "js" fn ffi_core_reducer_combine_all(
  r : @ffi.Js,
  items : FixedArray[@ffi.Js],
) -> @ffi.Js =
  #| (r, items) => r.combineAll(items)

// ---- Effect Filter, Spans, Fiber & Untraced helpers -------------------------

///|
extern "js" fn ffi_core_make_filter(f : (@ffi.Js) -> @ffi.Js) -> Filter =
  #| (f) => f

///|
#module("effect/Effect")
extern "js" fn ffi_core_catch_filter(
  self_ : @ffi.Js,
  filter : Filter,
  f : (@ffi.Js) -> @ffi.Js,
  or_else : @ffi.Js,
) -> @ffi.Js = "catchFilter"

///|
#module("effect/Effect")
extern "js" fn ffi_core_catch_cause_filter(
  self_ : @ffi.Js,
  filter : Filter,
  f : (@ffi.Js, @ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "catchCauseFilter"

///|
extern "js" fn ffi_core_span_link_span(link : @ffi.Js) -> AnySpan =
  #| (l) => l.span

///|
extern "js" fn ffi_core_span_link_attrs(link : @ffi.Js) -> @ffi.Js =
  #| (l) => l.attributes

///|
extern "js" fn ffi_core_any_span_id(s : AnySpan) -> String =
  #| (s) => s.spanId

///|
extern "js" fn ffi_core_any_span_trace_id(s : AnySpan) -> String =
  #| (s) => s.traceId

// ---- Fiber / FiberHandle inspection & state ---------------------------------

///|
extern "js" fn ffi_core_fiber_cache(f : @ffi.Js) -> @ffi.Js =
  #| (f) => f.cache

///|
extern "js" fn ffi_core_fiber_context(f : @ffi.Js) -> Context =
  #| (f) => f.context

///|
extern "js" fn ffi_core_fiber_set_context(f : @ffi.Js, ctx : Context) -> Unit =
  #| (f, ctx) => { f.setContext(ctx); }

///|
extern "js" fn ffi_core_fiber_dispatcher(f : @ffi.Js) -> @ffi.Js =
  #| (f) => f.currentDispatcher

///|
extern "js" fn ffi_core_fiber_op_count(f : @ffi.Js) -> @ffi.Js =
  #| (f) => f.currentOpCount | 0

///|
extern "js" fn ffi_core_fiber_get_ref(f : @ffi.Js, key : Key) -> @ffi.Js =
  #| (f, key) => f.getRef(key)

///|
extern "js" fn ffi_core_fc_scheduler(c : @ffi.Js) -> Scheduler =
  #| (c) => c.scheduler

///|
extern "js" fn ffi_core_fc_tracer_enabled(c : @ffi.Js) -> Bool =
  #| (c) => Boolean(c.tracerEnabled)

///|
extern "js" fn ffi_core_fc_max_ops(c : @ffi.Js) -> @ffi.Js =
  #| (c) => c.maxOpsBeforeYield | 0

///|
extern "js" fn ffi_core_fc_prevent_yield(c : @ffi.Js) -> Bool =
  #| (c) => Boolean(c.preventYield)

///|
extern "js" fn ffi_core_disp_schedule(
  d : @ffi.Js,
  task : () -> Unit,
  priority : Int32,
) -> Unit =
  #| (d, task, priority) => { d.scheduleTask(() => task(), priority); }

///|
extern "js" fn ffi_core_disp_flush(d : @ffi.Js) -> Unit =
  #| (d) => { d.flush(); }

///|
extern "js" fn ffi_core_fh_deferred(fh : FiberHandle) -> @ffi.Js =
  #| (fh) => fh.deferred

///|
#module("effect/FiberHandle")
extern "js" fn ffi_core_fh_get_unsafe(fh : FiberHandle) -> @ffi.Js = "getUnsafe"

///|
extern "js" fn ffi_core_fh_state_tag(fh : FiberHandle) -> String =
  #| (fh) => String(fh.state._tag)

///|
extern "js" fn ffi_core_fh_state_fiber(fh : FiberHandle) -> @ffi.Js =
  #| (fh) => fh.state.fiber

///|
extern "js" fn ffi_core_fh_state_fibers(
  fh : FiberHandle,
) -> FixedArray[@ffi.Js] =
  #| (fh) => fh.state._tag === "Open" ? Array.from(fh.state.fibers) : []

///|
#module("effect/Deferred")
extern "js" fn ffi_core_deferred_await(d : @ffi.Js) -> @ffi.Js = "await"

///|
#module("effect/Deferred")
extern "js" fn ffi_core_deferred_is_done(d : @ffi.Js) -> @ffi.Js = "isDone"

// ---- Layer / LayerMap / LayerRef / ManagedRuntime / RcMap -------------------

///|
#module("effect/Layer")
extern "js" fn ffi_core_layer_from_build(
  build : (@ffi.Js, @ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "fromBuild"

///|
extern "js" fn ffi_core_lm_context_effect(
  lm : LayerMap,
  key : @ffi.Js,
) -> @ffi.Js =
  #| (lm, key) => lm.contextEffect(key)

///|
extern "js" fn ffi_core_lm_context_effect_option(
  lm : LayerMap,
  key : @ffi.Js,
) -> @ffi.Js =
  #| (lm, key) => lm.contextEffectOption(key)

///|
extern "js" fn ffi_core_lm_rc_map(lm : LayerMap) -> RcMap =
  #| (lm) => lm.rcMap

///|
extern "js" fn ffi_core_lr_context_effect(lr : LayerRef) -> @ffi.Js =
  #| (lr) => lr.contextEffect

///|
extern "js" fn ffi_core_lr_rc_ref(lr : LayerRef) -> RcRef =
  #| (lr) => lr.rcRef

///|
extern "js" fn ffi_core_mr_cached_context(rt : @ffi.Js) -> @ffi.Js =
  #| (rt) => rt.cachedContext

///|
extern "js" fn ffi_core_mr_context(rt : @ffi.Js) -> PromiseLike =
  #| (rt) => rt.context()

///|
extern "js" fn ffi_core_mr_memo_map(rt : @ffi.Js) -> MemoMap =
  #| (rt) => rt.memoMap

///|
extern "js" fn ffi_core_mr_scope(rt : @ffi.Js) -> Closeable =
  #| (rt) => rt.scope

///|
extern "js" fn ffi_core_mr_run_opts(
  scheduler : @ffi.Js,
  uninterruptible : @ffi.Js,
) -> @ffi.Js =
  #| (scheduler, uninterruptible) => {
  #|   const o = {};
  #|   if (scheduler !== undefined) o.scheduler = scheduler;
  #|   if (uninterruptible !== undefined) o.uninterruptible = uninterruptible;
  #|   return Object.keys(o).length ? o : undefined;
  #| }

///|
extern "js" fn ffi_core_mr_run_promise_exit(
  rt : @ffi.Js,
  eff : @ffi.Js,
  options : @ffi.Js,
) -> PromiseLike =
  #| (rt, eff, options) => options === undefined ? rt.runPromiseExit(eff) : rt.runPromiseExit(eff, options)

///|
extern "js" fn ffi_core_rcm_context(m : RcMap) -> Context =
  #| (m) => m.context

///|
extern "js" fn ffi_core_rcm_idle_ttl(m : RcMap, key : @ffi.Js) -> Duration =
  #| (m, key) => m.idleTimeToLive(key)

///|
extern "js" fn ffi_core_rcm_lookup(m : RcMap, key : @ffi.Js) -> @ffi.Js =
  #| (m, key) => m.lookup(key)

///|
extern "js" fn ffi_core_rcm_scope(m : RcMap) -> Scope =
  #| (m) => m.scope

// ---- Request / RequestResolver / Resource / Scope / ScopedRef ---------------

///|
extern "js" fn ffi_core_request_class_new(args : @ffi.Js) -> @ffi.Js =
  #| (args) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   const Ctor = req("effect/Request").Class;
  #|   return args === undefined ? new Ctor() : new Ctor(args);
  #| }

///|
extern "js" fn ffi_core_rr_batch_key(
  r : RequestResolver,
  entry : Entry,
) -> @ffi.Js =
  #| (r, entry) => r.batchKey(entry)

///|
extern "js" fn ffi_core_rr_collect_while(
  r : RequestResolver,
  entries : ReadonlySet,
) -> Bool =
  #| (r, entries) => Boolean(r.collectWhile(entries))

///|
extern "js" fn ffi_core_rr_pre_check_fn(r : RequestResolver) -> @ffi.Js =
  #| (r) => r.preCheck

///|
extern "js" fn ffi_core_rr_call_pre_check(f : @ffi.Js, entry : Entry) -> Bool =
  #| (f, entry) => Boolean(f(entry))

///|
extern "js" fn ffi_core_rr_run_all(
  r : RequestResolver,
  entries : FixedArray[@ffi.Js],
  key : @ffi.Js,
) -> @ffi.Js =
  #| (r, entries, key) => r.runAll(entries, key)

///|
extern "js" fn ffi_core_readonly_set_from_array(
  items : FixedArray[@ffi.Js],
) -> ReadonlySet =
  #| (items) => new Set(items)

///|
extern "js" fn ffi_core_res_acquire(res : Resource) -> @ffi.Js =
  #| (r) => r.acquire

///|
extern "js" fn ffi_core_res_scoped_ref(res : Resource) -> ScopedRef =
  #| (r) => r.scopedRef

///|
extern "js" fn ffi_core_scope_parent(s : Scope) -> @ffi.Js =
  #| (s) => s.parent

///|
extern "js" fn ffi_core_sref_backing(sr : ScopedRef) -> @ffi.Js =
  #| (sr) => sr.backing

///|
extern "js" fn ffi_core_make_entry_opts(
  request : @ffi.Js,
  context : Context,
  uninterruptible : Bool,
  complete_unsafe : (@ffi.Js) -> Unit,
) -> RequestOptionsHandle =
  #| (request, context, uninterruptible, completeUnsafe) => ({
  #|   request,
  #|   context,
  #|   uninterruptible,
  #|   completeUnsafe: (exit) => completeUnsafe(exit),
  #| })

///|
#module("effect/Effect")
extern "js" fn ffi_core_try_promise(opts : @ffi.Js) -> @ffi.Js = "tryPromise"

///|
extern "js" fn ffi_core_promise_opts(p : PromiseLike) -> @ffi.Js =
  #| (p) => ({ try: () => p, catch: (e) => e })
