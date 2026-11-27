// Typed ExecutionPlan[Provides, In, PlanE, PlanR] with compile-time capability
// discharge, lifecycle event observation, and metadata inspection.

///|
/// Raw opaque Effect `ExecutionPlan` handle (for interop with `Stream::with_execution_plan`).
#external
pub type ExecutionPlan

///|
/// A typed ordered fallback execution plan (`effect/ExecutionPlan.ExecutionPlan`)
/// whose steps each provide `Provides`, inspect failures of type `In`, may fail
/// with `PlanE`, and require `PlanR` to construct/run.
#external
pub type Plan[Provides, In, PlanE, PlanR]

///|
/// One step inside a `Plan`, pairing a `Layer` with optional attempt limits and
/// retry predicates (`while_` / `while_effect`).
pub struct PlanStep[Provides, In, PlanE, PlanR] {
  priv raw : @ffi.Js
  priv _phantom : (Provides?, In?, PlanE?, PlanR?)
}

///|
/// Current execution-plan attempt metadata (`ExecutionPlan.Metadata`).
#derive(Eq, @debug.Debug)
pub(all) struct PlanMetadata {
  attempt : Int32
  step_index : Int32
}

///|
pub extend PlanMetadata with Eq::{equal, not_equal}

///|
pub extend PlanMetadata with @debug.Debug::{to_repr}

///|
/// Lifecycle event emitted before and after each attempt of an execution plan
/// (`ExecutionPlan.Event<E>`).
pub(all) enum PlanEvent[E] {
  AttemptStart(attempt~ : Int32, step_attempt~ : Int32, step_index~ : Int32)
  AttemptSuccess(
    attempt~ : Int32,
    step_attempt~ : Int32,
    step_index~ : Int32,
    duration~ : Duration,
  )
  AttemptFailure(
    attempt~ : Int32,
    step_attempt~ : Int32,
    step_index~ : Int32,
    duration~ : Duration,
    cause~ : Cause[E],
  )
}

///|
/// Build a single `PlanStep` providing `provide`, with optional `attempts` (>= 1)
/// and pure/effectful retry predicates (`while_` / `while_effect`).
///
/// - **Upstream**: `effect/ExecutionPlan.make`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ExecutionPlan#make
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ExecutionPlan.ts#L178
pub fn[Provides, In, PlanE, PlanR] PlanStep::make(
  provide~ : Layer[Provides, PlanE, PlanR],
  attempts? : Int32,
  while_? : (In) -> Bool,
  while_effect? : (In) -> Effect[Bool, PlanE, PlanR],
) -> PlanStep[Provides, In, PlanE, PlanR] {
  let attempts_js = match attempts {
    Some(n) => {
      if n <= 0 {
        abort("PlanStep::make: attempts must be >= 1")
      }
      @ffi.js(n)
    }
    None => @ffi.ffi_undefined()
  }
  let while_js = match (while_, while_effect) {
    (None, None) => @ffi.ffi_undefined()
    (Some(p), None) => @ffi.js(fn(i : @ffi.Js) -> Bool { p(i.cast()) })
    (None, Some(pe)) =>
      @ffi.js(fn(i : @ffi.Js) -> @ffi.Js { @ffi.js(pe(i.cast())) })
    (Some(p), Some(pe)) =>
      @ffi.js(fn(i : @ffi.Js) -> @ffi.Js {
        let inp : In = i.cast()
        if p(inp) {
          @ffi.js(pe(inp))
        } else {
          @ffi.ffi_succeed(@ffi.js(false))
        }
      })
  }
  {
    raw: ffi_ep_step_obj(@ffi.js(provide), attempts_js, while_js),
    _phantom: (None, None, None, None),
  }
}

///|
/// Build a retry-only `PlanStep` that provides no new services (`Layer::empty()`).
///
/// - **Extension**: MoonBit ExecutionPlan retry step helper in `opraying/effect/Effect`.
pub fn[In, PlanE, PlanR] PlanStep::empty(
  attempts? : Int32,
  while_? : (In) -> Bool,
  while_effect? : (In) -> Effect[Bool, PlanE, PlanR],
) -> PlanStep[NoEnv, In, PlanE, PlanR] {
  PlanStep::make(provide=Layer::empty(), attempts?, while_?, while_effect?)
}

///|
/// Construct a typed `Plan` from one or more ordered `PlanStep`s (`ExecutionPlan.make`).
/// Aborts if `steps` is empty.
///
/// - **Upstream**: `effect/ExecutionPlan.make`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ExecutionPlan#make
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ExecutionPlan.ts#L178
pub fn[Provides, In, PlanE, PlanR] Plan::make(
  steps : ArrayView[PlanStep[Provides, In, PlanE, PlanR]],
) -> Plan[Provides, In, PlanE, PlanR] {
  if steps.is_empty() {
    abort("Plan::make requires at least one step")
  }
  let mut acc = ffi_ep_make_1(steps[0].raw)
  for i in 1..<steps.length() {
    acc = ffi_ep_merge_2(acc, ffi_ep_make_1(steps[i].raw))
  }
  acc.cast()
}

///|
/// Concatenate two execution plans in order (`ExecutionPlan.merge`).
///
/// - **Upstream**: `effect/ExecutionPlan.merge`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ExecutionPlan#merge
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ExecutionPlan.ts#L375
pub fn[Provides, In, PlanE, PlanR] Plan::merge(
  self : Plan[Provides, In, PlanE, PlanR],
  other : Plan[Provides, In, PlanE, PlanR],
) -> Plan[Provides, In, PlanE, PlanR] {
  ffi_ep_merge_2(@ffi.js(self), @ffi.js(other)).cast()
}

///|
/// Capture the ambient `PlanR` services into `self`, returning a self-contained
/// plan with `NoEnv` requirements (`plan.captureRequirements`).
///
/// - **Upstream**: `effect/ExecutionPlan.ExecutionPlan.captureRequirements`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ExecutionPlan#ExecutionPlan
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ExecutionPlan.ts#L313
pub fn[Provides, In, PlanE, PlanR, E] Plan::capture_requirements(
  self : Plan[Provides, In, PlanE, PlanR],
) -> Effect[Plan[Provides, In, PlanE, NoEnv], E, PlanR] {
  ffi_ep_capture_requirements(@ffi.js(self)).cast()
}

///|
/// Zero-cost upcast of a typed `Plan` to the raw `ExecutionPlan` handle
/// (for interop with `@Stream.Stream::with_execution_plan`).
///
/// - **Extension**: MoonBit ExecutionPlan handle interop in `opraying/effect/Effect`.
pub fn[Provides, In, PlanE, PlanR] Plan::to_raw(
  self : Plan[Provides, In, PlanE, PlanR],
) -> ExecutionPlan = "%identity"

///|
fn[E] decode_plan_event(raw : @ffi.Js) -> PlanEvent[E] {
  let attempt = @ffi.ffi_to_int32(ffi_ep_event_attempt(raw))
  let step_attempt = @ffi.ffi_to_int32(ffi_ep_event_step_attempt(raw))
  let step_index = @ffi.ffi_to_int32(ffi_ep_event_step_index(raw))
  match ffi_ep_event_tag(raw) {
    "AttemptStart" => AttemptStart(attempt~, step_attempt~, step_index~)
    "AttemptSuccess" =>
      AttemptSuccess(
        attempt~,
        step_attempt~,
        step_index~,
        duration=ffi_ep_event_duration(raw).cast(),
      )
    _ =>
      AttemptFailure(
        attempt~,
        step_attempt~,
        step_index~,
        duration=ffi_ep_event_duration(raw).cast(),
        cause=decode_cause(ffi_ep_event_cause(raw)),
      )
  }
}

///|
fn[E, PlanR] build_plan_opts(
  on_event : ((PlanEvent[E]) -> Effect[Unit, NoError, PlanR])?,
) -> @ffi.Js {
  match on_event {
    None => @ffi.ffi_undefined()
    Some(cb) =>
      ffi_ep_on_event_opts(fn(raw_ev) { @ffi.js(cb(decode_plan_event(raw_ev))) })
  }
}

///|
/// Execute `self` under a typed `Plan`, discharging all `Provides` capabilities
/// and leaving only `PlanR` as the required environment (`Effect.withExecutionPlan`).
///
/// - **Upstream**: `effect/Effect.withExecutionPlan`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#withExecutionPlan
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L8685
pub fn[A, E, Provides, PlanR] Effect::run_with_plan(
  self : Effect[A, E, Provides],
  plan : Plan[Provides, E, E, PlanR],
  on_event? : (PlanEvent[E]) -> Effect[Unit, NoError, PlanR],
) -> Effect[A, E, PlanR] {
  unsafe_from_js(
    ffi_ep_with_execution_plan(
      @ffi.js(self),
      @ffi.js(plan),
      build_plan_opts(on_event),
    ),
  )
}

///|
/// Execute `self` under a typed `Plan` that supplies a subset `Provides` of `R`;
/// `proof` witnesses that `PlanR` together with `Provides` satisfies `R`.
///
/// - **Upstream**: `effect/Effect.withExecutionPlan`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#withExecutionPlan
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L8685
pub fn[A, E, R, Provides, PlanR] Effect::run_with_plan_some(
  self : Effect[A, E, R],
  plan : Plan[Provides, E, E, PlanR],
  proof : (PlanR, Provides) -> R,
  on_event? : (PlanEvent[E]) -> Effect[Unit, NoError, PlanR],
) -> Effect[A, E, PlanR] {
  ignore(proof)
  unsafe_from_js(
    ffi_ep_with_execution_plan(
      @ffi.js(self),
      @ffi.js(plan),
      build_plan_opts(on_event),
    ),
  )
}

///|
/// Read the active execution-plan attempt and step index (`ExecutionPlan.CurrentMetadata`).
/// Outside an execution plan, both fields are `0`.
///
/// - **Upstream**: `effect/ExecutionPlan.CurrentMetadata`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ExecutionPlan#CurrentMetadata
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ExecutionPlan.ts#L414
pub fn[E, R] current_plan_metadata() -> Effect[PlanMetadata, E, R] {
  let key = @ffi.ffi_service_key_cached("effect/ExecutionPlan/CurrentMetadata")
  let opt_eff : Effect[@ffi.Js, E, R] = unsafe_from_js(
    ffi_core_service_option(key),
  )
  opt_eff.map(fn(o) {
    if @ffi.ffi_option_is_some(o) {
      let raw = @ffi.ffi_option_value(o)
      PlanMetadata::{
        attempt: @ffi.ffi_to_int32(ffi_ep_meta_attempt(raw)),
        step_index: @ffi.ffi_to_int32(ffi_ep_meta_step_index(raw)),
      }
    } else {
      PlanMetadata::{ attempt: 0, step_index: 0, }
    }
  })
}
