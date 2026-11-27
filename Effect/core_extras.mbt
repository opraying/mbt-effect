// Core Effect & Fiber primitives completing Effect v4 parity:
// yield_now, never, interrupt, fiber_id, current_span, filter_or_else,
// and Fiber::{id, poll_unsafe, interrupt_unsafe, add_observer}.

///|
/// Cooperatively yield control back to the fiber scheduler (`Effect.yieldNow`).
///
/// - **Upstream**: `effect/Effect.yieldNow`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#yieldNow
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L2673
pub fn[E, R] yield_now() -> Effect[Unit, E, R] {
  yield_now_with()
}

///|
/// An effect that never completes until interrupted (`Effect.never`).
///
/// - **Upstream**: `effect/Effect.never`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#never
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L1993
pub fn[A, E, R] never() -> Effect[A, E, R] {
  unsafe_from_js(ffi_core_callback(fn(_) { () }))
}

///|
/// Interrupt the currently running fiber (`Effect.interrupt`).
///
/// - **Upstream**: `effect/Effect.interrupt`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#interrupt
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L15866
pub fn[A, E, R] interrupt() -> Effect[A, E, R] {
  fail_cause(Interrupt)
}

///|
/// Read the numeric ID of the currently executing fiber (`Effect.fiberId`).
///
/// - **Upstream**: `effect/Effect.fiberId`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#fiberId
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L19255
pub fn[E, R] fiber_id() -> Effect[Int32, E, R] {
  unsafe_from_js(
    ffi_core_with_fiber(fn(f) {
      @ffi.ffi_succeed(@ffi.js(@ffi.ffi_to_int32(ffi_core_fiber_id(f))))
    }),
  )
}

///|
/// Read the current local tracing `Span` from the ambient context, or fail with
/// `NoSuchElementError` if none is active (`Effect.currentSpan`).
///
/// - **Upstream**: `effect/Effect.currentSpan`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#currentSpan
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L18019
pub fn[R] current_span() -> Effect[Span, NoSuchElementError, R] {
  let key = @ffi.ffi_service_key_cached("effect/Tracer/ParentSpan")
  let opt_eff : Effect[@ffi.Js, NoSuchElementError, R] = unsafe_from_js(
    ffi_core_service_option(key),
  )
  opt_eff.flat_map(fn(o) {
    if @ffi.ffi_option_is_some(o) {
      let sp = @ffi.ffi_option_value(o)
      if ffi_span_is_local(sp) {
        succeed(sp.cast())
      } else {
        fail(NoSuchElementError)
      }
    } else {
      fail(NoSuchElementError)
    }
  })
}

///|
/// Read the current local tracing `Span` if one is active, or `None` otherwise.
///
/// - **Extension**: MoonBit tracing span helper in `opraying/effect/Effect`.
pub fn[E, R] current_span_option() -> Effect[Span?, E, R] {
  current_span().catch_no_such_element()
}

///|
/// Keep the success value of `self` when `predicate` holds, otherwise run
/// `or_else(a)` (`Effect.filterOrElse`).
///
/// - **Upstream**: `effect/Effect.filterOrElse`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#filterOrElse
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L10516
pub fn[A, E, R] Effect::filter_or_else(
  self : Effect[A, E, R],
  predicate : (A) -> Bool,
  or_else : (A) -> Effect[A, E, R],
) -> Effect[A, E, R] {
  self.flat_map(fn(a) { if predicate(a) { succeed(a) } else { or_else(a) } })
}

// ---- Fiber low-level inspection & observers -------------------------------------

///|
/// Numeric identifier of this fiber (`fiber.id`).
///
/// - **Upstream**: `effect/Fiber.Fiber.id`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Fiber#Fiber
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Fiber.ts#L81
pub fn[A, E] Fiber::id(self : Fiber[A, E]) -> Int32 {
  @ffi.ffi_to_int32(ffi_core_fiber_id(@ffi.js(self)))
}

///|
/// Non-blocking check for whether this fiber has completed (`fiber.pollUnsafe`).
/// Returns `Some(exit)` if completed, or `None` if still running.
///
/// - **Upstream**: `effect/Fiber.Fiber.pollUnsafe`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Fiber#Fiber
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Fiber.ts#L98
pub fn[A, E] Fiber::poll_unsafe(self : Fiber[A, E]) -> Exit[A, E]? {
  let raw = ffi_core_fiber_poll_unsafe(@ffi.js(self))
  if @ffi.ffi_is_nullish(raw) {
    None
  } else {
    Some(decode_exit(raw))
  }
}

///|
/// Immediately trigger interruption of this fiber without awaiting completion
/// (`fiber.interruptUnsafe`).
///
/// - **Upstream**: `effect/Fiber.Fiber.interruptUnsafe`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Fiber#Fiber
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Fiber.ts#L94
pub fn[A, E] Fiber::interrupt_unsafe(self : Fiber[A, E]) -> Unit {
  ffi_core_fiber_interrupt_unsafe(@ffi.js(self))
}

///|
/// Await completion of this fiber and decode its `Exit[A, E]` (`Fiber.await`).
///
/// - **Upstream**: `effect/Fiber.await`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Fiber#await
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Fiber.ts
pub fn[A, E, E2, R] Fiber::await_exit(
  self : Fiber[A, E],
) -> Effect[Exit[A, E], E2, R] {
  unsafe_from_js(
    @ffi.ffi_map(ffi_core_fiber_await(@ffi.js(self)), fn(raw) {
      let ex : Exit[A, E] = decode_exit(raw)
      @ffi.js(ex)
    }),
  )
}

///|
/// Register a callback invoked when this fiber completes with its `Exit[A, E]`,
/// returning an unsubscribe function (`fiber.addObserver`).
///
/// - **Upstream**: `effect/Fiber.Fiber.addObserver`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Fiber#Fiber
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Fiber.ts#L88
pub fn[A, E] Fiber::add_observer(
  self : Fiber[A, E],
  cb : (Exit[A, E]) -> Unit,
) -> () -> Unit {
  ffi_core_fiber_add_observer(@ffi.js(self), fn(raw_exit) {
    cb(decode_exit(raw_exit))
  })
}

///|
/// Successful `Unit` `Exit` constant (`Exit.void`).
///
/// - **Upstream**: `effect/Exit.void`
pub fn[E] Exit::void_() -> Exit[Unit, E] {
  Exit::Success(())
}

///|
/// Negative-infinity `Duration` sentinel (`Duration.negativeInfinity`).
///
/// - **Upstream**: `effect/Duration.negativeInfinity`
pub fn Duration::negative_infinity() -> Duration {
  ffi_core_dur_neg_inf().cast()
}

///|
/// Return the number of steps configured in this execution `Plan` (`ExecutionPlan.steps`).
///
/// - **Upstream**: `effect/ExecutionPlan.ExecutionPlan.steps`
pub fn[Provides, In, PlanE, PlanR] Plan::step_count(
  self : Plan[Provides, In, PlanE, PlanR],
) -> Int32 {
  @ffi.ffi_to_int32(ffi_core_plan_steps_len(@ffi.js(self)))
}

///|
/// A `BatchResolver` that yields indefinitely and never completes entries (`RequestResolver.never`).
///
/// - **Upstream**: `effect/RequestResolver.never`
pub fn[Req, Res, E, R] BatchResolver::never() -> BatchResolver[Req, Res, E, R] {
  ffi_core_rr_never().cast()
}

///|
/// Return the batching delay `Effect` configured on this `BatchResolver` (`RequestResolver.delay`).
///
/// - **Upstream**: `effect/RequestResolver.RequestResolver.delay`
pub fn[Req, Res, E, R, E2, R2] BatchResolver::delay_effect(
  self : BatchResolver[Req, Res, E, R],
) -> Effect[Unit, E2, R2] {
  unsafe_from_js(ffi_core_rr_delay(@ffi.js(self)))
}

///|
/// Merge a sequence of `Context` maps left-to-right into one `Context` (`Context.mergeAll`).
///
/// - **Upstream**: `effect/Context.mergeAll`
pub fn Context::merge_all(contexts : ArrayView[Context]) -> Context {
  let arr = FixedArray::makei(contexts.length(), fn(i) { @ffi.js(contexts[i]) })
  ffi_core_ctx_merge_all(arr).cast()
}

///|
/// Retrieve the ambient `AbortSignal` associated with the executing fiber (`Effect.abortSignal`).
///
/// - **Upstream**: `effect/Effect.abortSignal`
pub fn[E, R] abort_signal() -> Effect[AbortSignal, E, R] {
  unsafe_from_js(ffi_core_eff_const("abortSignal"))
}

///|
/// Access the current `Scope` service in `R` (`Effect.scope`).
///
/// - **Upstream**: `effect/Effect.scope`
pub fn[E, R : HasScope] current_scope() -> Effect[Scope, E, R] {
  let _cap : (R) -> Provided[Scope] = HasScope::scope_cap
  ignore(_cap)
  unsafe_from_js(ffi_core_eff_const("scope"))
}

///|
/// An `Effect` that immediately succeeds with `()` (`Effect.undefined`).
///
/// - **Upstream**: `effect/Effect.undefined`
pub fn[E, R] unit_undefined() -> Effect[Unit, E, R] {
  unsafe_from_js(ffi_core_eff_const("undefined"))
}

///|
/// Look up a typed `ServiceTag` in `self` without throwing, returning `None` if absent (`Context.getOrUndefinedUnsafe`).
///
/// - **Upstream**: `effect/Context.getOrUndefinedUnsafe`
pub fn[S : ServiceTag] Context::get_service_option(self : Context) -> S? {
  let raw = ffi_core_ctx_get_or_undefined_unsafe(@ffi.js(self), S::service_id())
  if @ffi.ffi_is_undefined(raw) {
    None
  } else {
    Some(raw.cast())
  }
}

///|
/// Return `true` when two `Context` instances share the same internal lookup cache (`Context.hasSameCache`).
///
/// - **Upstream**: `effect/Context.hasSameCache`
pub fn Context::has_same_cache(self : Context, that : Context) -> Bool {
  ffi_core_ctx_has_same_cache(@ffi.js(self), @ffi.js(that))
}

///|
/// Read the current tracing `AnySpan` (local or external) from the ambient context, or fail with
/// `NoSuchElementError` if none is active (`Effect.currentParentSpan`).
///
/// - **Upstream**: `effect/Effect.currentParentSpan`
pub fn[R] current_parent_span() -> Effect[AnySpan, NoSuchElementError, R] {
  let key = @ffi.ffi_service_key_cached("effect/Tracer/ParentSpan")
  let opt_eff : Effect[@ffi.Js, NoSuchElementError, R] = unsafe_from_js(
    ffi_core_service_option(key),
  )
  opt_eff.flat_map(fn(o) {
    if @ffi.ffi_option_is_some(o) {
      succeed(@ffi.ffi_option_value(o).cast())
    } else {
      fail(NoSuchElementError)
    }
  })
}

///|
/// Access the active `Tracer` service from the fiber context (`Effect.tracer`).
///
/// - **Upstream**: `effect/Effect.tracer`
pub fn[E, R] tracer() -> Effect[Tracer, E, R] {
  unsafe_from_js(ffi_core_eff_const("tracer"))
}

///|
/// Return the maximum entry capacity of `self`, or `-1` if unbounded (`RcMap.capacity`).
///
/// - **Upstream**: `effect/RcMap.RcMap.capacity`
pub fn RcMap::capacity(self : RcMap) -> Int32 {
  @ffi.ffi_to_int32(ffi_core_rc_map_capacity(@ffi.js(self)))
}

///|
/// Return `true` if `self` has been closed (`RcMap.state`).
///
/// - **Upstream**: `effect/RcMap.RcMap.state`
pub fn RcMap::is_closed(self : RcMap) -> Bool {
  ffi_core_rc_map_is_closed(@ffi.js(self))
}

///|
/// Return the finalizer execution strategy (`"sequential"` | `"parallel"`) of `self` (`Scope.strategy`).
///
/// - **Upstream**: `effect/Scope.Scope.strategy`
pub fn Scope::strategy(self : Scope) -> String {
  ffi_core_scope_strategy(@ffi.js(self))
}

///|
/// Return the lifecycle state tag (`"Empty"` | `"Open"` | `"Closed"`) of `self` (`Scope.state`).
///
/// - **Upstream**: `effect/Scope.Scope.state`
pub fn Scope::state_tag(self : Scope) -> String {
  ffi_core_scope_state_tag(@ffi.js(self))
}

// ---- Cause additions (AsyncFiberError, empty) -------------------------------

///|
/// Opaque handle to Effect's `Cause.AsyncFiberError` thrown when an asynchronous
/// effect is executed via a synchronous runner (`Cause.AsyncFiberError`).
#external
pub type AsyncFiberError

///|
/// Construct an `AsyncFiberError` wrapping the suspended `fiber` (`new Cause.AsyncFiberError(fiber)`).
///
/// - **Upstream**: `effect/Cause.AsyncFiberError`
pub fn[A, E] AsyncFiberError::make(fiber : Fiber[A, E]) -> AsyncFiberError {
  ffi_core_async_fiber_error_new(@ffi.js(fiber)).cast()
}

///|
/// Return the `Fiber` attached to this `AsyncFiberError` (`err.fiber`).
///
/// - **Extension**: MoonBit accessor for `effect/Cause.AsyncFiberError`.
pub fn AsyncFiberError::fiber(self : AsyncFiberError) -> EffectFiber {
  ffi_core_async_fiber_error_fiber(@ffi.js(self)).cast()
}

///|
/// Return the formatted message of this `AsyncFiberError` (`err.message`).
///
/// - **Extension**: MoonBit accessor for `effect/Cause.AsyncFiberError`.
pub fn AsyncFiberError::message(self : AsyncFiberError) -> String {
  @ffi.ffi_error_message(@ffi.js(self))
}

///|
/// Return the `"AsyncFiberError"` `_tag` of this error.
///
/// - **Extension**: MoonBit accessor for `effect/Cause.AsyncFiberError`.
pub fn AsyncFiberError::tag(self : AsyncFiberError) -> String {
  match @ffi.ffi_error_tag(@ffi.js(self)) {
    Some(t) => t
    None => "AsyncFiberError"
  }
}

///|
/// Empty raw `Cause` sentinel containing zero failure reasons (`Cause.empty`).
///
/// - **Upstream**: `effect/Cause.empty`
pub fn cause_empty() -> CauseRaw {
  ffi_core_mod_export("effect/Cause", "empty").cast()
}

// ---- Context additions (mapUnsafe, omit, pick) ------------------------------

///|
/// Convert a `Service` handle into a `Key` for `Context` operations.
///
/// - **Extension**: Zero-cost upcast from `Service` to `Key` in `opraying/effect/Effect`.
pub fn Service::as_key(self : Service) -> Key = "%identity"

///|
/// Return the number of entries in this `ReadonlyMap` (`map.size`).
///
/// - **Extension**: MoonBit accessor for `effect/Context` `ReadonlyMap`.
pub fn ReadonlyMap::size(self : ReadonlyMap) -> Int32 {
  @ffi.ffi_to_int32(ffi_core_readonly_map_size(self))
}

///|
/// Check whether `key` is present in this `ReadonlyMap` (`map.has(key)`).
///
/// - **Extension**: MoonBit accessor for `effect/Context` `ReadonlyMap`.
pub fn ReadonlyMap::has(self : ReadonlyMap, key : String) -> Bool {
  ffi_core_readonly_map_has(self, key)
}

///|
/// Return the underlying `ReadonlyMap<string, any>` backing `self` (`context.mapUnsafe`).
///
/// - **Upstream**: `effect/Context.Context.mapUnsafe`
pub fn Context::map_unsafe(self : Context) -> ReadonlyMap {
  ffi_core_ctx_map_unsafe(self)
}

///|
/// Return a new `Context` omitting every key in `keys` (`Context.omit`).
///
/// - **Upstream**: `effect/Context.omit`
pub fn Context::omit(self : Context, keys : ArrayView[Key]) -> Context {
  let arr = FixedArray::makei(keys.length(), fn(i) { @ffi.js(keys[i]) })
  ffi_core_ctx_omit(self, arr)
}

///|
/// Return a new `Context` containing only the keys in `services` (`Context.pick`).
///
/// - **Upstream**: `effect/Context.pick`
pub fn Context::pick(self : Context, services : ArrayView[Key]) -> Context {
  let arr = FixedArray::makei(services.length(), fn(i) { @ffi.js(services[i]) })
  ffi_core_ctx_pick(self, arr)
}

// ---- Duration additions (value, CombinerMax, CombinerMin, ReducerSum) -------

///|
/// Tagged internal representation of a `Duration` (`Duration.DurationValue`).
#derive(Eq, @debug.Debug)
pub(all) enum DurationValue {
  Millis(Double)
  Nanos(Int64)
  Infinity
  NegativeInfinity
}

///|
pub extend DurationValue with Eq::{equal, not_equal}

///|
pub extend DurationValue with @debug.Debug::{to_repr}

///|
/// Inspect the underlying tagged `DurationValue` of `self` (`duration.value`).
///
/// - **Extension**: MoonBit tagged representation accessor for `effect/Duration` (`Duration.value`).
pub fn Duration::value(self : Duration) -> DurationValue {
  match ffi_core_dur_value_tag(self) {
    "Millis" => DurationValue::Millis(ffi_core_dur_value_millis(self))
    "Nanos" => DurationValue::Nanos(ffi_core_dur_value_nanos(self))
    "Infinity" => DurationValue::Infinity
    _ => DurationValue::NegativeInfinity
  }
}

///|
/// Strategy for combining two values of type `A` (`effect/Combiner.Combiner<A>`).
#external
pub type Combiner[A]

///|
/// Combine `a` and `b` using this `Combiner` (`combiner.combine(a, b)`).
///
/// - **Extension**: MoonBit accessor for `effect/Combiner.Combiner`.
pub fn[A] Combiner::combine(self : Combiner[A], a : A, b : A) -> A {
  ffi_core_combiner_combine(@ffi.js(self), @ffi.js(a), @ffi.js(b)).cast()
}

///|
/// Strategy for reducing many values of type `A` (`effect/Reducer.Reducer<A>`).
#external
pub type Reducer[A]

///|
/// Combine `a` and `b` using this `Reducer` (`reducer.combine(a, b)`).
///
/// - **Extension**: MoonBit accessor for `effect/Reducer.Reducer`.
pub fn[A] Reducer::combine(self : Reducer[A], a : A, b : A) -> A {
  ffi_core_combiner_combine(@ffi.js(self), @ffi.js(a), @ffi.js(b)).cast()
}

///|
/// Return the identity/initial value of this `Reducer` (`reducer.initialValue`).
///
/// - **Extension**: MoonBit accessor for `effect/Reducer.Reducer`.
pub fn[A] Reducer::initial_value(self : Reducer[A]) -> A {
  ffi_core_reducer_initial_value(@ffi.js(self)).cast()
}

///|
/// Fold all elements of `items` starting from `initial_value()` (`reducer.combineAll(items)`).
///
/// - **Extension**: MoonBit accessor for `effect/Reducer.Reducer`.
pub fn[A] Reducer::combine_all(self : Reducer[A], items : ArrayView[A]) -> A {
  let arr = FixedArray::makei(items.length(), fn(i) { @ffi.js(items[i]) })
  ffi_core_reducer_combine_all(@ffi.js(self), arr).cast()
}

///|
/// `Combiner` selecting the longer of two `Duration` values (`Duration.CombinerMax`).
///
/// - **Upstream**: `effect/Duration.CombinerMax`
pub fn Duration::combiner_max() -> Combiner[Duration] {
  ffi_core_mod_export("effect/Duration", "CombinerMax").cast()
}

///|
/// `Combiner` selecting the shorter of two `Duration` values (`Duration.CombinerMin`).
///
/// - **Upstream**: `effect/Duration.CombinerMin`
pub fn Duration::combiner_min() -> Combiner[Duration] {
  ffi_core_mod_export("effect/Duration", "CombinerMin").cast()
}

///|
/// `Reducer` summing `Duration` values starting from `Duration::zero()` (`Duration.ReducerSum`).
///
/// - **Upstream**: `effect/Duration.ReducerSum`
pub fn Duration::reducer_sum() -> Reducer[Duration] {
  ffi_core_mod_export("effect/Duration", "ReducerSum").cast()
}

// ---- Effect additions (catchFilter, catchCauseFilter, fiber, fnUntraced, fnUntracedEager, spanAnnotations, spanLinks) ----

///|
/// Construct an Effect `Filter` from a MoonBit `(Input) -> Result[Pass, Fail]`
/// function (`Filter.make`).
///
/// - **Extension**: MoonBit constructor for `effect/Filter.Filter` in `opraying/effect/Effect`.
pub fn[Input, Pass, Fail] Filter::make(
  f : (Input) -> Result[Pass, Fail],
) -> Filter {
  ffi_core_make_filter(fn(raw) {
    match f(raw.cast()) {
      Ok(p) => @ffi.ffi_result_succeed(@ffi.js(p))
      Err(e) => @ffi.ffi_result_fail(@ffi.js(e))
    }
  })
}

///|
/// Recover from typed failures accepted by `filter`, optionally handling
/// rejected errors with `or_else` (`Effect.catchFilter`).
///
/// - **Upstream**: `effect/Effect.catchFilter`
pub fn[A, EB, E, R] Effect::catch_filter(
  self : Effect[A, E, R],
  filter : Filter,
  f : (EB) -> Effect[A, E, R],
  or_else? : (E) -> Effect[A, E, R],
) -> Effect[A, E, R] {
  let or_else_js = match or_else {
    Some(h) => @ffi.js(fn(x : @ffi.Js) -> @ffi.Js { @ffi.js(h(x.cast())) })
    None => @ffi.ffi_undefined()
  }
  unsafe_from_js(
    ffi_core_catch_filter(
      @ffi.js(self),
      filter,
      fn(eb) { @ffi.js(f(eb.cast())) },
      or_else_js,
    ),
  )
}

///|
/// Recover from typed failures accepted by `filter`, passing any rejected `X`
/// value from the filter into `or_else` (`Effect.catchFilter`).
///
/// - **Extension**: Transformed-residual variant of `effect/Effect.catchFilter`.
pub fn[A, EB, X, E, R] Effect::catch_filter_or_else(
  self : Effect[A, E, R],
  filter : Filter,
  f : (EB) -> Effect[A, E, R],
  or_else : (X) -> Effect[A, E, R],
) -> Effect[A, E, R] {
  unsafe_from_js(
    ffi_core_catch_filter(
      @ffi.js(self),
      filter,
      fn(eb) { @ffi.js(f(eb.cast())) },
      @ffi.js(fn(x : @ffi.Js) -> @ffi.Js { @ffi.js(or_else(x.cast())) }),
    ),
  )
}

///|
/// Recover from failure causes accepted by `filter`, passing both the selected
/// value and the original `CauseRaw` to `f` (`Effect.catchCauseFilter`).
///
/// - **Upstream**: `effect/Effect.catchCauseFilter`
pub fn[A, EB, E, R] Effect::catch_cause_filter(
  self : Effect[A, E, R],
  filter : Filter,
  f : (EB, CauseRaw) -> Effect[A, E, R],
) -> Effect[A, E, R] {
  unsafe_from_js(
    ffi_core_catch_cause_filter(@ffi.js(self), filter, fn(eb, cause) {
      @ffi.js(f(eb.cast(), cause.cast()))
    }),
  )
}

///|
/// Retrieve the currently executing `EffectFiber` (`Effect.fiber`).
///
/// - **Upstream**: `effect/Effect.fiber`
pub fn[E, R] current_fiber() -> Effect[EffectFiber, E, R] {
  unsafe_from_js(ffi_core_mod_export("effect/Effect", "fiber"))
}

///|
/// Numeric identifier of this `EffectFiber` (`fiber.id`).
///
/// - **Extension**: MoonBit accessor for `EffectFiber` in `opraying/effect/Effect`.
pub fn EffectFiber::id(self : EffectFiber) -> Int32 {
  @ffi.ffi_to_int32(ffi_core_fiber_id(@ffi.js(self)))
}

///|
/// Unchecked cast from `EffectFiber` to `Fiber[A, E]`.
///
/// - **Extension**: MoonBit cast helper for `EffectFiber` in `opraying/effect/Effect`.
pub fn[A, E] EffectFiber::as_fiber(self : EffectFiber) -> Fiber[A, E] = "%identity"

///|
/// Run a direct-style `gen` block without creating a tracing span (`Effect.fnUntraced`).
///
/// - **Upstream**: `effect/Effect.fnUntraced`
pub fn[A, E : Error, R] fn_untraced(
  body : async (Gen[E, R]) -> A raise E,
) -> Effect[A, E, R] {
  gen(body)
}

///|
/// Build an untraced single-argument effect function (`Effect.fnUntraced`).
///
/// - **Upstream**: `effect/Effect.fnUntraced`
pub fn[Arg, A, E : Error, R] fn_untraced1(
  body : async (Gen[E, R], Arg) -> A raise E,
) -> (Arg) -> Effect[A, E, R] {
  fn(arg) { gen(g => body(g, arg)) }
}

///|
/// Run an untraced direct-style `gen` block (`Effect.fnUntracedEager`).
///
/// - **Upstream**: `effect/Effect.fnUntracedEager`
pub fn[A, E : Error, R] fn_untraced_eager(
  body : async (Gen[E, R]) -> A raise E,
) -> Effect[A, E, R] {
  gen(body)
}

///|
/// Build an untraced eager single-argument effect function (`Effect.fnUntracedEager`).
///
/// - **Upstream**: `effect/Effect.fnUntracedEager`
pub fn[Arg, A, E : Error, R] fn_untraced_eager1(
  body : async (Gen[E, R], Arg) -> A raise E,
) -> (Arg) -> Effect[A, E, R] {
  fn(arg) { gen(g => body(g, arg)) }
}

///|
fn decode_json_record(raw : @ffi.Js) -> Map[String, Json] {
  match @ffi.ffi_js_to_json(raw) {
    Object(m) => m
    _ => Map([])
  }
}

///|
/// Read the tracing span annotations currently carried in the effect context
/// (`Effect.spanAnnotations`).
///
/// - **Upstream**: `effect/Effect.spanAnnotations`
pub fn[E, R] span_annotations() -> Effect[Map[String, Json], E, R] {
  unsafe_from_js(
    @ffi.ffi_map(ffi_core_mod_export("effect/Effect", "spanAnnotations"), fn(
      raw,
    ) {
      @ffi.js(decode_json_record(raw))
    }),
  )
}

///|
/// Decoded tracing span link (`effect/Tracer.SpanLink`).
pub(all) struct SpanLink {
  span : AnySpan
  attributes : Map[String, Json]
}

///|
/// Read the tracing span links currently carried in the effect context
/// (`Effect.spanLinks`).
///
/// - **Upstream**: `effect/Effect.spanLinks`
pub fn[E, R] span_links() -> Effect[Array[SpanLink], E, R] {
  unsafe_from_js(
    @ffi.ffi_map(ffi_core_mod_export("effect/Effect", "spanLinks"), fn(raw) {
      let arr : FixedArray[@ffi.Js] = raw.cast()
      let links : Array[SpanLink] = Array::makei(arr.length(), fn(i) {
        let item = arr[i]
        SpanLink::{
          span: ffi_core_span_link_span(item),
          attributes: decode_json_record(ffi_core_span_link_attrs(item)),
        }
      })
      @ffi.js(links)
    }),
  )
}

///|
/// Upcast a local `Span` to `AnySpan`.
///
/// - **Extension**: Zero-cost upcast from `Span` to `AnySpan`.
pub fn Span::as_any_span(self : Span) -> AnySpan = "%identity"

///|
/// Span identifier of this `AnySpan` (`span.spanId`).
///
/// - **Extension**: MoonBit accessor for `effect/Tracer.AnySpan`.
pub fn AnySpan::span_id(self : AnySpan) -> String {
  ffi_core_any_span_id(self)
}

///|
/// Trace identifier of this `AnySpan` (`span.traceId`).
///
/// - **Extension**: MoonBit accessor for `effect/Tracer.AnySpan`.
pub fn AnySpan::trace_id(self : AnySpan) -> String {
  ffi_core_any_span_trace_id(self)
}

// ---- Fiber additions (cache, context, currentDispatcher, currentOpCount, getRef, setContext) ----

///|
/// Context-derived values cached for a fiber's current `Context` (`Fiber.Cache`).
#external
pub type FiberCache

///|
/// Cached `Scheduler` of this fiber cache (`cache.scheduler`).
///
/// - **Extension**: MoonBit accessor for `effect/Fiber.Fiber.Cache`.
pub fn FiberCache::scheduler(self : FiberCache) -> Scheduler {
  ffi_core_fc_scheduler(@ffi.js(self))
}

///|
/// Whether tracing is enabled in this fiber cache (`cache.tracerEnabled`).
///
/// - **Extension**: MoonBit accessor for `effect/Fiber.Fiber.Cache`.
pub fn FiberCache::tracer_enabled(self : FiberCache) -> Bool {
  ffi_core_fc_tracer_enabled(@ffi.js(self))
}

///|
/// Maximum operations before yielding in this fiber cache (`cache.maxOpsBeforeYield`).
///
/// - **Extension**: MoonBit accessor for `effect/Fiber.Fiber.Cache`.
pub fn FiberCache::max_ops_before_yield(self : FiberCache) -> Int32 {
  @ffi.ffi_to_int32(ffi_core_fc_max_ops(@ffi.js(self)))
}

///|
/// Whether automatic yielding is prevented in this fiber cache (`cache.preventYield`).
///
/// - **Extension**: MoonBit accessor for `effect/Fiber.Fiber.Cache`.
pub fn FiberCache::prevent_yield(self : FiberCache) -> Bool {
  ffi_core_fc_prevent_yield(@ffi.js(self))
}

///|
/// Task dispatcher created by a `Scheduler` (`effect/Scheduler.SchedulerDispatcher`).
#external
pub type SchedulerDispatcher

///|
/// Schedule a task with `priority` on this dispatcher (`dispatcher.scheduleTask(task, priority)`).
///
/// - **Extension**: MoonBit accessor for `effect/Scheduler.SchedulerDispatcher`.
pub fn SchedulerDispatcher::schedule_task(
  self : SchedulerDispatcher,
  task : () -> Unit,
  priority : Int32,
) -> Unit {
  ffi_core_disp_schedule(@ffi.js(self), task, priority)
}

///|
/// Flush queued tasks synchronously (`dispatcher.flush()`).
///
/// - **Extension**: MoonBit accessor for `effect/Scheduler.SchedulerDispatcher`.
pub fn SchedulerDispatcher::flush(self : SchedulerDispatcher) -> Unit {
  ffi_core_disp_flush(@ffi.js(self))
}

///|
/// Return the cached context-derived runtime values for this fiber (`fiber.cache`).
///
/// - **Upstream**: `effect/Fiber.Fiber.cache`
pub fn[A, E] Fiber::cache(self : Fiber[A, E]) -> FiberCache {
  ffi_core_fiber_cache(@ffi.js(self)).cast()
}

///|
/// Return the current `Context` attached to this fiber (`fiber.context`).
///
/// - **Upstream**: `effect/Fiber.Fiber.context`
pub fn[A, E] Fiber::context(self : Fiber[A, E]) -> Context {
  ffi_core_fiber_context(@ffi.js(self))
}

///|
/// Return the `SchedulerDispatcher` for this fiber (`fiber.currentDispatcher`).
///
/// - **Upstream**: `effect/Fiber.Fiber.currentDispatcher`
pub fn[A, E] Fiber::current_dispatcher(
  self : Fiber[A, E],
) -> SchedulerDispatcher {
  ffi_core_fiber_dispatcher(@ffi.js(self)).cast()
}

///|
/// Return the current operation counter of this fiber (`fiber.currentOpCount`).
///
/// - **Upstream**: `effect/Fiber.Fiber.currentOpCount`
pub fn[A, E] Fiber::current_op_count(self : Fiber[A, E]) -> Int32 {
  @ffi.ffi_to_int32(ffi_core_fiber_op_count(@ffi.js(self)))
}

///|
/// Read a `ReferenceTag` value directly from this fiber's context (`fiber.getRef`).
///
/// - **Upstream**: `effect/Fiber.Fiber.getRef`
pub fn[A, E, S : ReferenceTag] Fiber::get_ref(self : Fiber[A, E]) -> S {
  let key = @ffi.ffi_reference_key_cached(S::reference_id(), fn() {
    @ffi.js(S::default_value())
  })
  ffi_core_fiber_get_ref(@ffi.js(self), key.cast()).cast()
}

///|
/// Read an `UpstreamReference` override from this fiber's context, falling back
/// to `default_value` when absent.
///
/// - **Extension**: MoonBit upstream reference accessor on `Fiber` in `opraying/effect/Effect`.
pub fn[A, E, S : UpstreamReference] Fiber::get_upstream_ref(
  self : Fiber[A, E],
  default_value : S,
) -> S {
  let key = @ffi.ffi_service_key_cached(S::reference_id())
  let opt = @ffi.ffi_context_get_option(
    @ffi.js(ffi_core_fiber_context(@ffi.js(self))),
    key,
  )
  if @ffi.ffi_option_is_some(opt) {
    let val = @ffi.ffi_option_value(opt)
    if @ffi.ffi_is_nullish(val) {
      default_value
    } else {
      S::from_raw_ref_value(val.cast()).unwrap_or(default_value)
    }
  } else {
    default_value
  }
}

///|
/// Replace the `Context` on this fiber synchronously (`fiber.setContext(context)`).
///
/// - **Upstream**: `effect/Fiber.Fiber.setContext`
pub fn[A, E] Fiber::set_context(self : Fiber[A, E], context : Context) -> Unit {
  ffi_core_fiber_set_context(@ffi.js(self), context)
}

// ---- FiberHandle additions (deferred, getUnsafe, state) ----------------------

///|
/// Opaque handle to an Effect `Deferred` (`effect/Deferred.Deferred`).
#external
pub type Deferred

///|
/// Await completion of a `Deferred[Unit, E]` (`Deferred.await`).
///
/// - **Extension**: MoonBit `Deferred` await helper in `opraying/effect/Effect`.
pub fn[R] Deferred::await_unit(self : Deferred) -> Effect[Unit, Error, R] {
  Effect::decode_error_or_upstream_raw(
    unsafe_from_js(ffi_core_deferred_await(@ffi.js(self))),
    _gen_try_decode_union_none,
  )
}

///|
/// Check whether this `Deferred` has completed (`Deferred.isDone`).
///
/// - **Extension**: MoonBit `Deferred` status helper in `opraying/effect/Effect`.
pub fn[E, R] Deferred::is_done(self : Deferred) -> Effect[Bool, E, R] {
  unsafe_from_js(ffi_core_deferred_is_done(@ffi.js(self)))
}

///|
/// Return the underlying completion `Deferred` of this `FiberHandle` (`handle.deferred`).
///
/// - **Upstream**: `effect/FiberHandle.FiberHandle.deferred`
pub fn FiberHandle::deferred(self : FiberHandle) -> Deferred {
  ffi_core_fh_deferred(self).cast()
}

///|
/// Synchronously read the fiber currently held in `self`, if any (`FiberHandle.getUnsafe`).
///
/// - **Upstream**: `effect/FiberHandle.getUnsafe`
pub fn[A, E] FiberHandle::get_unsafe(self : FiberHandle) -> Fiber[A, E]? {
  let opt = ffi_core_fh_get_unsafe(self)
  if @ffi.ffi_option_is_some(opt) {
    Some(@ffi.ffi_option_value(opt).cast())
  } else {
    None
  }
}

///|
/// Lifecycle state snapshot of a `FiberHandle` (`FiberHandle.state`).
pub(all) enum FiberHandleState {
  Open(fiber~ : EffectFiber?, fibers~ : Array[EffectFiber])
  Closed
}

///|
/// Read the current lifecycle state of `self` (`handle.state`).
///
/// - **Upstream**: `effect/FiberHandle.FiberHandle.state`
pub fn FiberHandle::state(self : FiberHandle) -> FiberHandleState {
  match ffi_core_fh_state_tag(self) {
    "Open" => {
      let raw_f = ffi_core_fh_state_fiber(self)
      let fiber : EffectFiber? = if @ffi.ffi_is_nullish(raw_f) {
        None
      } else {
        Some(raw_f.cast())
      }
      let raw_set = ffi_core_fh_state_fibers(self)
      let fibers : Array[EffectFiber] = Array::makei(raw_set.length(), fn(i) {
        raw_set[i].cast()
      })
      Open(fiber~, fibers~)
    }
    _ => Closed
  }
}

// ---- Layer / LayerMap / LayerRef / ManagedRuntime / RcMap additions ---------

///|
/// Construct a `Layer` from a low-level build callback receiving a `MemoMap`
/// and a forked `Scope` (`Layer.fromBuild`).
///
/// - **Upstream**: `effect/Layer.fromBuild`
pub fn[ROut, E, RIn] Layer::from_build(
  build : (MemoMap, Scope) -> Effect[Context, E, RIn],
) -> Layer[ROut, E, RIn] {
  ffi_core_layer_from_build(fn(memo_map, scope) {
    @ffi.js(build(memo_map.cast(), scope.cast()))
  }).cast()
}

///|
/// Acquire or retain the built `Context` for `key` within `HasScope` (`layerMap.contextEffect(key)`).
///
/// - **Upstream**: `effect/LayerMap.LayerMap.contextEffect`
pub fn[K, R : HasScope] LayerMap::context_effect(
  self : LayerMap,
  key : K,
) -> Effect[Context, Error, R] {
  let _cap_scope : (R) -> Provided[Scope] = HasScope::scope_cap
  ignore(_cap_scope)
  Effect::decode_error_or_upstream_raw(
    unsafe_from_js(ffi_core_lm_context_effect(self, @ffi.js(key))),
    _gen_try_decode_union_none,
  )
}

///|
/// Retain and return the cached `Context` for `key` only when currently cached,
/// or `None` if absent/closed (`layerMap.contextEffectOption(key)`).
///
/// - **Upstream**: `effect/LayerMap.LayerMap.contextEffectOption`
pub fn[K, R : HasScope] LayerMap::context_effect_option(
  self : LayerMap,
  key : K,
) -> Effect[Context?, Error, R] {
  let _cap_scope : (R) -> Provided[Scope] = HasScope::scope_cap
  ignore(_cap_scope)
  let raw : Effect[Context?, Error, R] = unsafe_from_js(
    @ffi.ffi_map(ffi_core_lm_context_effect_option(self, @ffi.js(key)), fn(ev) {
      let opt : Context? = if @ffi.ffi_option_is_some(ev) {
        Some(@ffi.ffi_option_value(ev).cast())
      } else {
        None
      }
      @ffi.js(opt)
    }),
  )
  Effect::decode_error_or_upstream_raw(raw, _gen_try_decode_union_none)
}

///|
/// Return the underlying `RcMap` backing this `LayerMap` (`layerMap.rcMap`).
///
/// - **Upstream**: `effect/LayerMap.LayerMap.rcMap`
pub fn LayerMap::rc_map(self : LayerMap) -> RcMap {
  ffi_core_lm_rc_map(self)
}

///|
/// Acquire or return the cached `Context` of this `LayerRef` within `HasScope` (`layerRef.contextEffect`).
///
/// - **Upstream**: `effect/LayerRef.LayerRef.contextEffect`
pub fn[R : HasScope] LayerRef::context_effect(
  self : LayerRef,
) -> Effect[Context, Error, R] {
  let _cap_scope : (R) -> Provided[Scope] = HasScope::scope_cap
  ignore(_cap_scope)
  Effect::decode_error_or_upstream_raw(
    unsafe_from_js(ffi_core_lr_context_effect(self)),
    _gen_try_decode_union_none,
  )
}

///|
/// Return the underlying `RcRef` backing this `LayerRef` (`layerRef.rcRef`).
///
/// - **Upstream**: `effect/LayerRef.LayerRef.rcRef`
pub fn LayerRef::rc_ref(self : LayerRef) -> RcRef {
  ffi_core_lr_rc_ref(self)
}

///|
/// Return the cached `Context` if the runtime's layer has already been built (`rt.cachedContext`).
///
/// - **Upstream**: `effect/ManagedRuntime.ManagedRuntime.cachedContext`
pub fn[R, ER] ManagedRuntime::cached_context(
  self : ManagedRuntime[R, ER],
) -> Context? {
  let raw = ffi_core_mr_cached_context(@ffi.js(self))
  if @ffi.ffi_is_nullish(raw) {
    None
  } else {
    Some(raw.cast())
  }
}

///|
/// Resolve the built `Context` as a JavaScript `Promise` (`rt.context()`).
///
/// - **Upstream**: `effect/ManagedRuntime.ManagedRuntime.context`
pub fn[R, ER] ManagedRuntime::context(
  self : ManagedRuntime[R, ER],
) -> PromiseLike {
  ffi_core_mr_context(@ffi.js(self))
}

///|
/// Effect that builds (if needed) and yields the `Context` of this `ManagedRuntime` (`rt.contextEffect`).
///
/// - **Upstream**: `effect/ManagedRuntime.ManagedRuntime.contextEffect`
pub fn[R, ER, R0] ManagedRuntime::context_effect(
  self : ManagedRuntime[R, ER],
) -> Effect[Context, ER, R0] {
  unsafe_from_js(@ffi.ffi_runtime_context_effect(@ffi.js(self)))
}

///|
/// Return the `MemoMap` used by this `ManagedRuntime` (`rt.memoMap`).
///
/// - **Upstream**: `effect/ManagedRuntime.ManagedRuntime.memoMap`
pub fn[R, ER] ManagedRuntime::memo_map(self : ManagedRuntime[R, ER]) -> MemoMap {
  ffi_core_mr_memo_map(@ffi.js(self))
}

///|
/// Execute `effect` asynchronously on `self`, returning a JavaScript `Promise`
/// resolving to its `Exit` (`rt.runPromiseExit(effect, options)`).
///
/// - **Upstream**: `effect/ManagedRuntime.ManagedRuntime.runPromiseExit`
pub fn[A, E : Error, R, ER : Error] ManagedRuntime::run_promise_exit(
  self : ManagedRuntime[R, ER],
  effect : Effect[A, E, R],
  scheduler? : Scheduler,
  uninterruptible? : Bool,
) -> PromiseLike {
  let _both_are_errors : ((E) -> Unit raise, (ER) -> Unit raise) = (
    raise_it, raise_it,
  )
  let opts = ffi_core_mr_run_opts(
    match scheduler {
      Some(s) => @ffi.js(s)
      None => @ffi.ffi_undefined()
    },
    match uninterruptible {
      Some(u) => @ffi.js(u)
      None => @ffi.ffi_undefined()
    },
  )
  ffi_core_mr_run_promise_exit(@ffi.js(self), @ffi.js(effect), opts)
}

///|
/// Return the `Closeable` scope owned by this `ManagedRuntime` (`rt.scope`).
///
/// - **Upstream**: `effect/ManagedRuntime.ManagedRuntime.scope`
pub fn[R, ER] ManagedRuntime::scope(self : ManagedRuntime[R, ER]) -> Closeable {
  ffi_core_mr_scope(@ffi.js(self))
}

///|
/// Return the `Context` captured when this `RcMap` was constructed (`rcMap.context`).
///
/// - **Upstream**: `effect/RcMap.RcMap.context`
pub fn RcMap::context(self : RcMap) -> Context {
  ffi_core_rcm_context(self)
}

///|
/// Evaluate the idle time-to-live `Duration` for `key` (`rcMap.idleTimeToLive(key)`).
///
/// - **Upstream**: `effect/RcMap.RcMap.idleTimeToLive`
pub fn[K] RcMap::idle_time_to_live(self : RcMap, key : K) -> Duration {
  ffi_core_rcm_idle_ttl(self, @ffi.js(key))
}

///|
/// Invoke the underlying lookup effect for `key` directly (`rcMap.lookup(key)`).
///
/// - **Upstream**: `effect/RcMap.RcMap.lookup`
pub fn[K, A, R : HasScope] RcMap::lookup(
  self : RcMap,
  key : K,
) -> Effect[A, Error, R] {
  let _cap_scope : (R) -> Provided[Scope] = HasScope::scope_cap
  ignore(_cap_scope)
  Effect::decode_error_or_upstream_raw(
    unsafe_from_js(ffi_core_rcm_lookup(self, @ffi.js(key))),
    _gen_try_decode_union_none,
  )
}

///|
/// Return the `Scope` managing the lifetime of this `RcMap` (`rcMap.scope`).
///
/// - **Upstream**: `effect/RcMap.RcMap.scope`
pub fn RcMap::scope(self : RcMap) -> Scope {
  ffi_core_rcm_scope(self)
}

// ---- Request / RequestResolver / Resource / Runtime / Scope / ScopedRef -----

///|
/// Base prototype object shared by Effect `Request` instances (`Request.RequestPrototype`).
#external
pub type RequestPrototype

///|
/// Raw `Request.Class` instance constructed via `request_class`.
#external
pub type RequestRaw

///|
/// Return Effect's shared `Request.RequestPrototype` object (`Request.RequestPrototype`).
///
/// - **Upstream**: `effect/Request.RequestPrototype`
pub fn request_prototype() -> RequestPrototype {
  ffi_core_mod_export("effect/Request", "RequestPrototype").cast()
}

///|
/// Construct a `Request` instance via Effect's `new Request.Class(args)` (`Request.Class`).
///
/// - **Upstream**: `effect/Request.Class`
pub fn request_class(args? : Map[String, Json]) -> RequestRaw {
  let args_js = match args {
    Some(m) => @ffi.ffi_map_to_record(m, @ffi.ffi_json_to_js)
    None => @ffi.ffi_undefined()
  }
  ffi_core_request_class_new(args_js).cast()
}

///|
/// Read a property from this `RequestRaw` as `Json?`.
///
/// - **Extension**: MoonBit property accessor for `RequestRaw`.
pub fn RequestRaw::get(self : RequestRaw, key : String) -> Json? {
  let v = @ffi.ffi_raw_get(@ffi.js(self), key)
  if @ffi.ffi_is_nullish(v) {
    None
  } else {
    Some(@ffi.ffi_js_to_json(v))
  }
}

///|
/// Opaque batch key returned by `RequestResolver::batch_key`.
#external
pub type RequestBatchKey

///|
/// Convert a `RequestBatchKey` to `Json?`, returning `None` if nullish.
///
/// - **Extension**: MoonBit accessor for `RequestBatchKey`.
pub fn RequestBatchKey::to_json(self : RequestBatchKey) -> Json? {
  let v = @ffi.js(self)
  if @ffi.ffi_is_nullish(v) {
    None
  } else {
    Some(@ffi.ffi_js_to_json(v))
  }
}

///|
/// Upcast a typed `BatchResolver` to the raw `RequestResolver` handle.
///
/// - **Extension**: Zero-cost upcast from `BatchResolver` to `RequestResolver`.
pub fn[Req, Res, E, R] BatchResolver::as_raw(
  self : BatchResolver[Req, Res, E, R],
) -> RequestResolver = "%identity"

///|
/// Build a `ReadonlySet` from an `ArrayView[T]`.
///
/// - **Extension**: MoonBit constructor for `ReadonlySet` in `opraying/effect/Effect`.
pub fn[T] ReadonlySet::from_array(items : ArrayView[T]) -> ReadonlySet {
  let arr = FixedArray::makei(items.length(), fn(i) { @ffi.js(items[i]) })
  ffi_core_readonly_set_from_array(arr)
}

///|
/// Compute the batch grouping key for `entry` (`resolver.batchKey(entry)`).
///
/// - **Upstream**: `effect/RequestResolver.RequestResolver.batchKey`
pub fn RequestResolver::batch_key(
  self : RequestResolver,
  entry : Entry,
) -> RequestBatchKey {
  ffi_core_rr_batch_key(self, entry).cast()
}

///|
/// Check whether this resolver should keep collecting requests given `entries`
/// (`resolver.collectWhile(entries)`).
///
/// - **Upstream**: `effect/RequestResolver.RequestResolver.collectWhile`
pub fn RequestResolver::collect_while(
  self : RequestResolver,
  entries : ReadonlySet,
) -> Bool {
  ffi_core_rr_collect_while(self, entries)
}

///|
/// Return the optional pre-check predicate configured on `self` (`resolver.preCheck`).
///
/// - **Upstream**: `effect/RequestResolver.RequestResolver.preCheck`
pub fn RequestResolver::pre_check(self : RequestResolver) -> ((Entry) -> Bool)? {
  let f = ffi_core_rr_pre_check_fn(self)
  if @ffi.ffi_is_nullish(f) {
    None
  } else {
    Some(fn(entry) { ffi_core_rr_call_pre_check(f, entry) })
  }
}

///|
/// Execute a non-empty batch of `entries` grouped under `key` (`resolver.runAll(entries, key)`).
///
/// - **Upstream**: `effect/RequestResolver.RequestResolver.runAll`
pub fn[K, R] RequestResolver::run_all(
  self : RequestResolver,
  entries : ArrayView[Entry],
  key : K,
) -> Effect[Unit, Error, R] {
  if entries.is_empty() {
    abort("RequestResolver::run_all requires at least one entry")
  }
  let arr = FixedArray::makei(entries.length(), fn(i) { @ffi.js(entries[i]) })
  Effect::decode_error_or_upstream_raw(
    unsafe_from_js(ffi_core_rr_run_all(self, arr, @ffi.js(key))),
    _gen_try_decode_union_none,
  )
}

///|
/// Return the acquisition `Effect` stored on this `Resource` (`resource.acquire`).
///
/// - **Upstream**: `effect/Resource.Resource.acquire`
pub fn[R] Resource::acquire(
  self : Resource,
) -> Effect[ResourceGetResult, Error, R] {
  Effect::decode_error_or_upstream_raw(
    unsafe_from_js(ffi_core_res_acquire(self)),
    _gen_try_decode_union_none,
  )
}

///|
/// Return the underlying `ScopedRef` backing this `Resource` (`resource.scopedRef`).
///
/// - **Upstream**: `effect/Resource.Resource.scopedRef`
pub fn Resource::scoped_ref(self : Resource) -> ScopedRef {
  ffi_core_res_scoped_ref(self)
}

///|
/// Property symbol key used by `DefaultTeardown` to read a custom exit code from
/// an error (`Runtime.errorExitCode`).
///
/// - **Upstream**: `effect/Runtime.errorExitCode`
pub fn runtime_error_exit_code() -> String {
  ffi_core_mod_export("effect/Runtime", "errorExitCode").cast()
}

///|
/// Property symbol key controlling whether `runMain` suppresses automatic error
/// logging (`Runtime.errorReported`).
///
/// - **Upstream**: `effect/Runtime.errorReported`
pub fn runtime_error_reported() -> String {
  ffi_core_mod_export("effect/Runtime", "errorReported").cast()
}

///|
/// Upcast a `Closeable` scope to `Scope`.
///
/// - **Extension**: Zero-cost upcast from `Closeable` to `Scope`.
pub fn Closeable::as_scope(self : Closeable) -> Scope = "%identity"

///|
/// Return the parent `Scope` of `self`, or `None` for a root scope (`scope.parent`).
///
/// - **Upstream**: `effect/Scope.Scope.parent`
pub fn Scope::parent(self : Scope) -> Scope? {
  let p = ffi_core_scope_parent(self)
  if @ffi.ffi_is_nullish(p) {
    None
  } else {
    Some(p.cast())
  }
}

///|
/// Opaque handle to Effect's `SynchronizedRef` (`effect/SynchronizedRef.SynchronizedRef`).
#external
pub type SynchronizedRef

///|
/// Return the underlying `SynchronizedRef` backing this `ScopedRef` (`scopedRef.backing`).
///
/// - **Upstream**: `effect/ScopedRef.ScopedRef.backing`
pub fn ScopedRef::backing(self : ScopedRef) -> SynchronizedRef {
  ffi_core_sref_backing(self).cast()
}

///|
/// Await a `PromiseLike` inside an `Effect`, decoding any promise rejection into `Error`.
///
/// - **Extension**: MoonBit `PromiseLike` interop helper in `opraying/effect/Effect`.
pub fn[A, R] PromiseLike::to_effect(self : PromiseLike) -> Effect[A, Error, R] {
  Effect::decode_error_or_upstream_raw(
    unsafe_from_js(ffi_core_try_promise(ffi_core_promise_opts(self))),
    _gen_try_decode_union_none,
  )
}

///|
/// Upcast a `BatchRequest` to `RequestRaw`.
///
/// - **Extension**: Zero-cost upcast from `BatchRequest` to `RequestRaw`.
pub fn[Req, Res, E] BatchRequest::as_raw(
  self : BatchRequest[Req, Res, E],
) -> RequestRaw = "%identity"

///|
/// Construct a low-level `Entry` with typed completion callback (`Request.makeEntry`).
///
/// - **Extension**: Typed wrapper around `effect/Request.makeEntry` in `opraying/effect/Effect`.
pub fn[A, E] Entry::make(
  request : RequestRaw,
  context : Context,
  uninterruptible~ : Bool = false,
  on_complete~ : (Exit[A, E]) -> Unit,
) -> Entry {
  request_make_entry(
    ffi_core_make_entry_opts(@ffi.js(request), context, uninterruptible, fn(
      raw_exit,
    ) {
      on_complete(decode_exit(raw_exit))
    }),
  )
}
