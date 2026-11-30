///|
/// `WorkflowEngine` service (`effect/workflow/WorkflowEngine`).
#external
pub type WorkflowEngine

///|
pub impl @Effect.ServiceTag for WorkflowEngine with fn service_id() {
  "effect/workflow/WorkflowEngine"
}

///|
pub extend WorkflowEngine with @Effect.ServiceTag::{service_id}

///|
pub(open) trait HasWorkflowEngine {
  fn workflow_engine_cap(Self) -> @Effect.Provided[WorkflowEngine]
}

///|
pub impl HasWorkflowEngine for @Effect.Provided[WorkflowEngine] with fn workflow_engine_cap(
  self,
) {
  self
}

///|
/// - **Upstream**: `effect/workflow/WorkflowEngine.WorkflowEngine`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/workflow/WorkflowEngine#WorkflowEngine
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/workflow/WorkflowEngine.ts#L41
pub fn[E, R : HasWorkflowEngine] workflow_engine() -> @Effect.Effect[
  WorkflowEngine,
  E,
  R,
] {
  @Effect.service(HasWorkflowEngine::workflow_engine_cap)
}

///|
/// In-memory `WorkflowEngine` layer (`WorkflowEngine.layerMemory`).
///
/// - **Upstream**: `effect/workflow/WorkflowEngine.layerMemory`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/workflow/WorkflowEngine#layerMemory
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/workflow/WorkflowEngine.ts#L732
pub fn[E, RIn] WorkflowEngine::memory_layer_async() -> @Effect.Layer[
  @Effect.Provided[WorkflowEngine],
  E,
  RIn,
] {
  @Effect.Layer::unsafe_from_promise(ffi_wf_import_memory_layer)
}

// ---- Workflow -------------------------------------------------------------------

///|
/// Durable workflow contract (`effect/workflow/Workflow<Payload, Ok, Err>`).
#external
pub type Workflow[Payload, Ok, Err]

///|
/// - **Upstream**: `effect/workflow/Workflow.make`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/workflow/Workflow#make
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/workflow/Workflow.ts#L462
pub fn[Payload, PEnc, Ok, SEnc, Err, EEnc] Workflow::make(
  name : String,
  payload~ : @Schema.Schema[Payload, PEnc],
  success~ : @Schema.Schema[Ok, SEnc],
  error~ : @Schema.Schema[Err, EEnc],
  idempotency_key~ : (Payload) -> String,
) -> Workflow[Payload, Ok, Err] {
  ffi_wf_make(
    name,
    ffi_wf_options(@ffi.js(payload), @ffi.js(success), @ffi.js(error), fn(p) {
      idempotency_key(p.cast())
    }),
  ).cast()
}

///|
/// - **Upstream**: `effect/workflow/Workflow.make`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/workflow/Workflow#make
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/workflow/Workflow.ts#L462
pub fn[Payload, PEnc, Ok, SEnc] Workflow::infallible(
  name : String,
  payload~ : @Schema.Schema[Payload, PEnc],
  success~ : @Schema.Schema[Ok, SEnc],
  idempotency_key~ : (Payload) -> String,
) -> Workflow[Payload, Ok, @Effect.NoError] {
  ffi_wf_make(
    name,
    ffi_wf_options(@ffi.js(payload), @ffi.js(success), @ffi.ffi_undefined(), fn(
      p,
    ) {
      idempotency_key(p.cast())
    }),
  ).cast()
}

///|
/// Register `handler` for `self` on the ambient `WorkflowEngine` (`wf.toLayer`).
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Workflow`.
pub fn[Payload, Ok, Err, E, RIn : HasWorkflowEngine] Workflow::to_layer(
  self : Workflow[Payload, Ok, Err],
  handler : (Payload) -> @Effect.Effect[
    Ok,
    Err,
    @Effect.Provided[WorkflowEngine],
  ],
) -> @Effect.Layer[@Effect.NoEnv, E, RIn] {
  let _cap : (RIn) -> @Effect.Provided[WorkflowEngine] = HasWorkflowEngine::workflow_engine_cap
  @Effect.unsafe_layer_from_js(
    ffi_wf_to_layer(@ffi.js(self), fn(p) { @ffi.js(handler(p.cast())) }),
  )
}

///|
/// Register a workflow handler that may use `WorkflowEngine` (such as `Activity`
/// or `DurableClock`) and `Scope`.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Workflow`.
pub fn[Payload, Ok, Err, E, R, RIn : HasWorkflowEngine] Workflow::to_layer_in(
  self : Workflow[Payload, Ok, Err],
  handler : (Payload) -> @Effect.Effect[Ok, Err, R],
  proof : (RIn, @Effect.Provided[@Effect.Scope]) -> R,
) -> @Effect.Layer[@Effect.NoEnv, E, RIn] {
  ignore(proof)
  let _cap : (RIn) -> @Effect.Provided[WorkflowEngine] = HasWorkflowEngine::workflow_engine_cap
  @Effect.unsafe_layer_from_js(
    ffi_wf_to_layer(@ffi.js(self), fn(p) { @ffi.js(handler(p.cast())) }),
  )
}

///|
/// Register a workflow handler that receives the per-execution
/// `WorkflowInstance` (enabling `compensate` / `compensate_with_cause`) and
/// `Scope` alongside `RIn`.
///
/// - **Extension**: Instance-aware workflow layer builder in `opraying/effect/Workflow`.
pub fn[Payload, Ok, Err, E, R, RIn : HasWorkflowEngine] Workflow::to_layer_with_instance(
  self : Workflow[Payload, Ok, Err],
  handler : (Payload) -> @Effect.Effect[Ok, Err, R],
  proof : (
    RIn,
    @Effect.Provided[WorkflowInstance],
    @Effect.Provided[@Effect.Scope],
  ) -> R,
) -> @Effect.Layer[@Effect.NoEnv, E, RIn] {
  ignore(proof)
  let _cap : (RIn) -> @Effect.Provided[WorkflowEngine] = HasWorkflowEngine::workflow_engine_cap
  @Effect.unsafe_layer_from_js(
    ffi_wf_to_layer(@ffi.js(self), fn(p) { @ffi.js(handler(p.cast())) }),
  )
}

///|
/// Execute `self` idempotently on the ambient `WorkflowEngine`.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Workflow`.
pub fn[Payload, Ok, Err, R : HasWorkflowEngine] Workflow::execute(
  self : Workflow[Payload, Ok, Err],
  payload : Payload,
) -> @Effect.Effect[Ok, Err, R] {
  let _cap : (R) -> @Effect.Provided[WorkflowEngine] = HasWorkflowEngine::workflow_engine_cap
  @Effect.unsafe_from_js(ffi_wf_execute(@ffi.js(self), @ffi.js(payload)))
}

///|
/// Execute an infallible workflow at any error type `E`.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Workflow`.
pub fn[Payload, Ok, E, R : HasWorkflowEngine] Workflow::execute_infallible(
  self : Workflow[Payload, Ok, @Effect.NoError],
  payload : Payload,
) -> @Effect.Effect[Ok, E, R] {
  let _cap : (R) -> @Effect.Provided[WorkflowEngine] = HasWorkflowEngine::workflow_engine_cap
  @Effect.unsafe_from_js(ffi_wf_execute(@ffi.js(self), @ffi.js(payload)))
}

///|
/// Start `self` asynchronously on the ambient `WorkflowEngine` without awaiting
/// completion (`wf.execute(payload, { discard: true })`), returning its
/// deterministic `execution_id`.
///
/// - **Upstream**: `effect/workflow/Workflow.Workflow.execute`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/workflow/Workflow#Workflow
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/workflow/Workflow.ts#L61
pub fn[Payload, Ok, Err, E, R : HasWorkflowEngine] Workflow::execute_discard(
  self : Workflow[Payload, Ok, Err],
  payload : Payload,
  detached? : Bool,
) -> @Effect.Effect[String, E, R] {
  let _cap : (R) -> @Effect.Provided[WorkflowEngine] = HasWorkflowEngine::workflow_engine_cap
  ignore(_cap)
  @Effect.unsafe_from_js(
    ffi_wf_execute_discard(
      @ffi.js(self),
      @ffi.js(payload),
      match detached {
        Some(b) => @ffi.js(b)
        None => @ffi.ffi_undefined()
      },
    ),
  )
}

// ---- Activity, DurableClock, DurableDeferred ------------------------------------

///|
/// Durable, journaled side-effect step inside a workflow (`Activity.make`).
///
/// - **Upstream**: `effect/workflow/Activity.make`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/workflow/Activity#make
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/workflow/Activity.ts#L135
pub fn[Ok, SEnc, Err, EEnc, R] run_activity(
  name~ : String,
  success~ : @Schema.Schema[Ok, SEnc],
  error~ : @Schema.Schema[Err, EEnc],
  execute : @Effect.Effect[Ok, Err, R],
) -> @Effect.Effect[Ok, Err, R] {
  @Effect.unsafe_from_js(
    ffi_activity_make(
      ffi_activity_options(
        name,
        @ffi.js(success),
        @ffi.js(error),
        @ffi.js(execute),
      ),
    ),
  )
}

///|
/// - **Upstream**: `effect/workflow/Activity.make`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/workflow/Activity#make
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/workflow/Activity.ts#L135
pub fn[Ok, SEnc, E, R] run_activity_infallible(
  name~ : String,
  success~ : @Schema.Schema[Ok, SEnc],
  execute : @Effect.Effect[Ok, @Effect.NoError, R],
) -> @Effect.Effect[Ok, E, R] {
  @Effect.unsafe_from_js(
    ffi_activity_make(
      ffi_activity_options(
        name,
        @ffi.js(success),
        @ffi.ffi_undefined(),
        @ffi.js(execute),
      ),
    ),
  )
}

///|
/// Durable workflow timer (`DurableClock.sleep`).
///
/// - **Upstream**: `effect/workflow/DurableClock.sleep`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/workflow/DurableClock#sleep
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/workflow/DurableClock.ts#L93
pub fn[E, R : HasWorkflowEngine] durable_sleep(
  name~ : String,
  millis~ : Int32,
) -> @Effect.Effect[Unit, E, R] {
  let _cap : (R) -> @Effect.Provided[WorkflowEngine] = HasWorkflowEngine::workflow_engine_cap
  @Effect.unsafe_from_js(
    @ffi.ffi_map(
      ffi_durable_clock_sleep(ffi_durable_clock_opts(name, millis)),
      fn(_) { @ffi.js(()) },
    ),
  )
}

///|
/// Durable external signal inside a workflow (`effect/workflow/DurableDeferred`).
#external
pub type DurableDeferred[Ok, Err]

///|
/// - **Upstream**: `effect/workflow/DurableDeferred.make`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/workflow/DurableDeferred#make
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/workflow/DurableDeferred.ts#L89
pub fn[Ok, SEnc, Err, EEnc] DurableDeferred::make(
  name : String,
  success~ : @Schema.Schema[Ok, SEnc],
  error~ : @Schema.Schema[Err, EEnc],
) -> DurableDeferred[Ok, Err] {
  ffi_durable_deferred_make(
    name,
    ffi_durable_deferred_opts(@ffi.js(success), @ffi.js(error)),
  ).cast()
}

///|
/// - **Upstream**: `effect/workflow/DurableDeferred.make`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/workflow/DurableDeferred#make
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/workflow/DurableDeferred.ts#L89
pub fn[Ok, SEnc] DurableDeferred::infallible(
  name : String,
  success~ : @Schema.Schema[Ok, SEnc],
) -> DurableDeferred[Ok, @Effect.NoError] {
  ffi_durable_deferred_make(
    name,
    ffi_durable_deferred_opts(@ffi.js(success), @ffi.ffi_undefined()),
  ).cast()
}

///|
/// - **Upstream**: `effect/workflow/DurableDeferred.token`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/workflow/DurableDeferred#token
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/workflow/DurableDeferred.ts#L583
pub fn[Ok, Err, E, R : HasWorkflowEngine] DurableDeferred::token(
  self : DurableDeferred[Ok, Err],
) -> @Effect.Effect[String, E, R] {
  let _cap : (R) -> @Effect.Provided[WorkflowEngine] = HasWorkflowEngine::workflow_engine_cap
  @Effect.unsafe_from_js(ffi_durable_deferred_token(@ffi.js(self)))
}

///|
/// - **Upstream**: `effect/workflow/DurableDeferred.await`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/workflow/DurableDeferred#await
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/workflow/DurableDeferred.ts
pub fn[Ok, Err, R : HasWorkflowEngine] DurableDeferred::wait(
  self : DurableDeferred[Ok, Err],
) -> @Effect.Effect[Ok, Err, R] {
  let _cap : (R) -> @Effect.Provided[WorkflowEngine] = HasWorkflowEngine::workflow_engine_cap
  @Effect.unsafe_from_js(ffi_durable_deferred_await(@ffi.js(self)))
}

///|
/// Register a Saga compensation effect for a top-level workflow step: if the
/// workflow later fails after `effect` succeeds with `ok`, `rollback(ok)` runs
/// automatically (`Workflow.withCompensation`). Requires `HasWorkflowInstance`
/// (provided inside `Workflow::to_layer_with_instance`). Note: per upstream
/// Effect semantics, if a compensation callback itself defects, that defect
/// supersedes the original typed workflow error.
///
/// - **Upstream**: `effect/workflow/Workflow.withCompensation`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/workflow/Workflow#withCompensation
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/workflow/Workflow.ts#L968
pub fn[Ok, Err, R : HasWorkflowInstance] compensate(
  effect : @Effect.Effect[Ok, Err, R],
  rollback : (Ok) -> @Effect.Effect[Unit, @Effect.NoError, R],
) -> @Effect.Effect[Ok, Err, R] {
  let _cap : (R) -> @Effect.Provided[WorkflowInstance] = HasWorkflowInstance::workflow_instance_cap
  @Effect.unsafe_from_js(
    ffi_wf_with_compensation(@ffi.js(effect), fn(val, _cause) {
      @ffi.js(rollback(val.cast()))
    }),
  )
}

///|
/// Register a Saga compensation effect that also receives the failure
/// `@Effect.CauseRaw` (`Workflow.withCompensation`). Requires
/// `HasWorkflowInstance` (provided inside `Workflow::to_layer_with_instance`).
/// Note: per upstream Effect semantics, if a compensation callback itself
/// defects, that defect supersedes the original typed workflow error.
///
/// - **Upstream**: `effect/workflow/Workflow.withCompensation`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/workflow/Workflow#withCompensation
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/workflow/Workflow.ts#L968
pub fn[Ok, Err, R : HasWorkflowInstance] compensate_with_cause(
  effect : @Effect.Effect[Ok, Err, R],
  rollback : (Ok, @Effect.CauseRaw) -> @Effect.Effect[Unit, @Effect.NoError, R],
) -> @Effect.Effect[Ok, Err, R] {
  let _cap : (R) -> @Effect.Provided[WorkflowInstance] = HasWorkflowInstance::workflow_instance_cap
  @Effect.unsafe_from_js(
    ffi_wf_with_compensation(@ffi.js(effect), fn(val, cause) {
      @ffi.js(rollback(val.cast(), cause.cast()))
    }),
  )
}

///|
/// Compute the deterministic idempotency execution ID for `payload`
/// (`wf.executionId`).
///
/// - **Upstream**: `effect/workflow/Workflow.Workflow.executionId`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/workflow/Workflow#Workflow
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/workflow/Workflow.ts
pub fn[Payload, Ok, Err, E, R] Workflow::execution_id(
  self : Workflow[Payload, Ok, Err],
  payload : Payload,
) -> @Effect.Effect[String, E, R] {
  @Effect.unsafe_from_js(ffi_wf_execution_id(@ffi.js(self), @ffi.js(payload)))
}

///|
/// Interrupt a running workflow execution by its `execution_id` (`wf.interrupt`).
///
/// - **Upstream**: `effect/workflow/Workflow.Workflow.interrupt`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/workflow/Workflow#Workflow
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/workflow/Workflow.ts
pub fn[Payload, Ok, Err, E, R : HasWorkflowEngine] Workflow::interrupt(
  self : Workflow[Payload, Ok, Err],
  execution_id : String,
) -> @Effect.Effect[Unit, E, R] {
  let _cap : (R) -> @Effect.Provided[WorkflowEngine] = HasWorkflowEngine::workflow_engine_cap
  @Effect.unsafe_from_js(
    @ffi.ffi_map(ffi_wf_interrupt(@ffi.js(self), execution_id), fn(_) {
      @ffi.js(())
    }),
  )
}

///|
/// - **Upstream**: `effect/workflow/DurableDeferred.succeed`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/workflow/DurableDeferred#succeed
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/workflow/DurableDeferred.ts#L790
pub fn[Ok, Err, E, R : HasWorkflowEngine] DurableDeferred::succeed(
  self : DurableDeferred[Ok, Err],
  token~ : String,
  value~ : Ok,
) -> @Effect.Effect[Unit, E, R] {
  let _cap : (R) -> @Effect.Provided[WorkflowEngine] = HasWorkflowEngine::workflow_engine_cap
  @Effect.unsafe_from_js(
    @ffi.ffi_map(
      ffi_durable_deferred_succeed(
        @ffi.js(self),
        ffi_durable_deferred_succeed_opts(token, @ffi.js(value)),
      ),
      fn(_) { @ffi.js(()) },
    ),
  )
}

///|
/// Fail a waiting `DurableDeferred` with a typed `Err` (`DurableDeferred.fail`).
///
/// - **Upstream**: `effect/workflow/DurableDeferred.fail`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/workflow/DurableDeferred#fail
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/workflow/DurableDeferred.ts
pub fn[Ok, Err, E, R : HasWorkflowEngine] DurableDeferred::fail_with(
  self : DurableDeferred[Ok, Err],
  token~ : String,
  error~ : Err,
) -> @Effect.Effect[Unit, E, R] {
  let _cap : (R) -> @Effect.Provided[WorkflowEngine] = HasWorkflowEngine::workflow_engine_cap
  @Effect.unsafe_from_js(
    @ffi.ffi_map(
      ffi_dd_fail_typed(
        @ffi.js(self),
        ffi_durable_deferred_fail_opts(token, @ffi.js(error)),
      ),
      fn(_) { @ffi.js(()) },
    ),
  )
}

///|
/// Return the workflow's tag name.
///
/// - **Extension**: Read workflow tag name in `opraying/effect/Workflow`.
pub fn[Payload, Ok, Err] Workflow::name(
  self : Workflow[Payload, Ok, Err],
) -> String {
  ffi_wf_name(@ffi.js(self))
}

///|
/// Compute the idempotency key for `payload` using the workflow's key function.
///
/// - **Upstream**: `effect/workflow/Workflow.Workflow.idempotencyKey`
pub fn[Payload, Ok, Err] Workflow::idempotency_key(
  self : Workflow[Payload, Ok, Err],
  payload : Payload,
) -> String {
  ffi_wf_idempotency_key(@ffi.js(self), @ffi.js(payload))
}

///|
/// Return the workflow's payload schema.
///
/// - **Upstream**: `effect/workflow/Workflow.Workflow.payloadSchema`
pub fn[Payload, Ok, Err] Workflow::payload_schema(
  self : Workflow[Payload, Ok, Err],
) -> @Schema.Schema[Payload, @Schema.Wire] {
  ffi_wf_payload_schema(@ffi.js(self)).cast()
}

///|
/// Return the workflow's success schema.
///
/// - **Upstream**: `effect/workflow/Workflow.Workflow.successSchema`
pub fn[Payload, Ok, Err] Workflow::success_schema(
  self : Workflow[Payload, Ok, Err],
) -> @Schema.Schema[Ok, @Schema.Wire] {
  ffi_wf_success_schema(@ffi.js(self)).cast()
}

///|
/// Return the workflow's error schema.
///
/// - **Upstream**: `effect/workflow/Workflow.Workflow.errorSchema`
pub fn[Payload, Ok, Err] Workflow::error_schema(
  self : Workflow[Payload, Ok, Err],
) -> @Schema.Schema[Err, @Schema.Wire] {
  ffi_wf_error_schema(@ffi.js(self)).cast()
}

///|
/// Resume a suspended workflow execution by `execution_id`.
///
/// - **Upstream**: `effect/workflow/Workflow.Workflow.resume`
pub fn[Payload, Ok, Err, E, R : HasWorkflowEngine] Workflow::resume_(
  self : Workflow[Payload, Ok, Err],
  execution_id : String,
) -> @Effect.Effect[Unit, E, R] {
  let _cap : (R) -> @Effect.Provided[WorkflowEngine] = HasWorkflowEngine::workflow_engine_cap
  ignore(_cap)
  @Effect.unsafe_from_js(ffi_wf_resume(@ffi.js(self), execution_id))
}

///|
fn[Ok, Err] decode_wf_result(res : @ffi.Js) -> Result[Ok, Err]? {
  if ffi_wf_result_is_complete(res) {
    let exit = ffi_wf_result_exit(res)
    let kind = @ffi.ffi_exit_kind(exit)
    if kind == 0 {
      Some(Ok(@ffi.ffi_exit_payload(exit).cast()))
    } else if kind == 1 {
      Some(Err(@ffi.ffi_exit_payload(exit).cast()))
    } else {
      None
    }
  } else {
    None
  }
}

///|
fn[Ok, Err] decode_wf_result_option(opt : @ffi.Js) -> Result[Ok, Err]? {
  if @ffi.ffi_option_is_some(opt) {
    decode_wf_result(@ffi.ffi_option_value(opt))
  } else {
    None
  }
}

///|
/// Poll a workflow execution by `execution_id`, returning `Some(Ok/Err)` when
/// completed or `None` when still pending or suspended.
///
/// - **Upstream**: `effect/workflow/Workflow.Workflow.poll`
pub fn[Payload, Ok, Err, E, R : HasWorkflowEngine] Workflow::poll(
  self : Workflow[Payload, Ok, Err],
  execution_id : String,
) -> @Effect.Effect[Result[Ok, Err]?, E, R] {
  let _cap : (R) -> @Effect.Provided[WorkflowEngine] = HasWorkflowEngine::workflow_engine_cap
  ignore(_cap)
  @Effect.unsafe_from_js(
    @ffi.ffi_map(ffi_wf_poll(@ffi.js(self), execution_id), fn(opt) {
      let out : Result[Ok, Err]? = decode_wf_result_option(opt)
      @ffi.js(out)
    }),
  )
}

///|
/// Return the durable deferred's name.
///
/// - **Upstream**: `effect/workflow/DurableDeferred.DurableDeferred.name`
pub fn[Ok, Err] DurableDeferred::name(
  self : DurableDeferred[Ok, Err],
) -> String {
  ffi_dd_name(@ffi.js(self))
}

///|
/// Return the durable deferred's success schema.
///
/// - **Upstream**: `effect/workflow/DurableDeferred.DurableDeferred.successSchema`
pub fn[Ok, Err] DurableDeferred::success_schema(
  self : DurableDeferred[Ok, Err],
) -> @Schema.Schema[Ok, @Schema.Wire] {
  ffi_dd_success_schema(@ffi.js(self)).cast()
}

///|
/// Return the durable deferred's error schema.
///
/// - **Upstream**: `effect/workflow/DurableDeferred.DurableDeferred.errorSchema`
pub fn[Ok, Err] DurableDeferred::error_schema(
  self : DurableDeferred[Ok, Err],
) -> @Schema.Schema[Err, @Schema.Wire] {
  ffi_dd_error_schema(@ffi.js(self)).cast()
}

///|
/// Scope a `DurableDeferred` to the current activity attempt (`withActivityAttempt`).
///
/// - **Upstream**: `effect/workflow/DurableDeferred.DurableDeferred.withActivityAttempt`
pub fn[Ok, Err, E, R] DurableDeferred::with_activity_attempt(
  self : DurableDeferred[Ok, Err],
) -> @Effect.Effect[DurableDeferred[Ok, Err], E, R] {
  @Effect.unsafe_from_js(ffi_dd_with_activity_attempt(@ffi.js(self)))
}

///|
/// A standalone durable activity handle (`effect/workflow/Activity.Activity`).
///
/// - **Extension**: Typed wrapper for `effect/workflow/Activity.Activity`.
#external
pub type Activity[Ok, Err]

///|
/// Construct a reusable `Activity` handle with explicit success/error schemas.
///
/// - **Extension**: Typed constructor returning an `Activity[Ok, Err]` handle.
pub fn[Ok, SEnc, Err, EEnc, R] Activity::make(
  name~ : String,
  success~ : @Schema.Schema[Ok, SEnc],
  error~ : @Schema.Schema[Err, EEnc],
  execute~ : @Effect.Effect[Ok, Err, R],
) -> Activity[Ok, Err] {
  ffi_activity_typed_make(
    name,
    @ffi.js(success),
    @ffi.js(error),
    @ffi.js(execute),
  ).cast()
}

///|
/// Execute an `Activity` as an Effect requiring `WorkflowEngine` and `WorkflowInstance`.
///
/// - **Extension**: View an `Activity` as its executable `@Effect.Effect`.
pub fn[Ok, Err, R : HasWorkflowEngine + HasWorkflowInstance] Activity::to_effect(
  self : Activity[Ok, Err],
) -> @Effect.Effect[Ok, Err, R] {
  let _we : (R) -> @Effect.Provided[WorkflowEngine] = HasWorkflowEngine::workflow_engine_cap
  let _wi : (R) -> @Effect.Provided[WorkflowInstance] = HasWorkflowInstance::workflow_instance_cap
  ignore(_we)
  ignore(_wi)
  @Effect.unsafe_from_js(ffi_activity_execute_prop(@ffi.js(self)))
}

///|
/// Read the activity's registered name.
///
/// - **Upstream**: `effect/workflow/Activity.Activity.name`
pub fn[Ok, Err] Activity::name(self : Activity[Ok, Err]) -> String {
  ffi_activity_name(@ffi.js(self))
}

///|
/// Read the activity's success schema.
///
/// - **Upstream**: `effect/workflow/Activity.Activity.successSchema`
pub fn[Ok, Err] Activity::success_schema(
  self : Activity[Ok, Err],
) -> @Schema.Schema[Ok, @Schema.Unknown] {
  ffi_activity_success_schema(@ffi.js(self)).cast()
}

///|
/// Read the activity's error schema.
///
/// - **Upstream**: `effect/workflow/Activity.Activity.errorSchema`
pub fn[Ok, Err] Activity::error_schema(
  self : Activity[Ok, Err],
) -> @Schema.Schema[Err, @Schema.Unknown] {
  ffi_activity_error_schema(@ffi.js(self)).cast()
}

///|
/// Read the activity's full exit schema.
///
/// - **Upstream**: `effect/workflow/Activity.Activity.exitSchema`
pub fn[Ok, Err] Activity::exit_schema(
  self : Activity[Ok, Err],
) -> @Schema.Schema[@Schema.Unknown, @Schema.Unknown] {
  ffi_activity_exit_schema(@ffi.js(self)).cast()
}

///|
/// Read the activity's partial exit schema.
///
/// - **Upstream**: `effect/workflow/Activity.Activity.exitSchemaPartial`
pub fn[Ok, Err] Activity::exit_schema_partial(
  self : Activity[Ok, Err],
) -> @Schema.Schema[@Schema.Unknown, @Schema.Unknown] {
  ffi_activity_exit_schema_partial(@ffi.js(self)).cast()
}

///|
/// Read the annotations `Context` attached to this activity.
///
/// - **Upstream**: `effect/workflow/Activity.Activity.annotations`
pub fn[Ok, Err] Activity::annotations(
  self : Activity[Ok, Err],
) -> @Effect.Context {
  ffi_activity_annotations(@ffi.js(self)).cast()
}

///|
/// Attach a single annotation key/value pair to a copy of this activity.
///
/// - **Upstream**: `effect/workflow/Activity.Activity.annotate`
pub fn[Ok, Err, S] Activity::annotate(
  self : Activity[Ok, Err],
  key : @Effect.Key,
  value : S,
) -> Activity[Ok, Err] {
  ffi_activity_annotate(@ffi.js(self), @ffi.js(key), @ffi.js(value)).cast()
}

///|
/// Merge a `Context` of annotations into a copy of this activity.
///
/// - **Upstream**: `effect/workflow/Activity.Activity.annotateMerge`
pub fn[Ok, Err] Activity::annotate_merge(
  self : Activity[Ok, Err],
  annotations : @Effect.Context,
) -> Activity[Ok, Err] {
  ffi_activity_annotate_merge(@ffi.js(self), @ffi.js(annotations)).cast()
}

///|
/// Run the encoded execution effect for this activity.
///
/// - **Upstream**: `effect/workflow/Activity.Activity.executeEncoded`
pub fn[Ok, Err, E, R : HasWorkflowEngine + HasWorkflowInstance] Activity::execute_encoded(
  self : Activity[Ok, Err],
) -> @Effect.Effect[@Schema.Unknown, E, R] {
  let _we : (R) -> @Effect.Provided[WorkflowEngine] = HasWorkflowEngine::workflow_engine_cap
  let _wi : (R) -> @Effect.Provided[WorkflowInstance] = HasWorkflowInstance::workflow_instance_cap
  ignore(_we)
  ignore(_wi)
  @Effect.unsafe_from_js(ffi_activity_execute_encoded(@ffi.js(self)))
}

///|
/// Access the `DurableDeferred` backing this `DurableClock`.
///
/// - **Upstream**: `effect/workflow/DurableClock.DurableClock.deferred`
pub fn DurableClock::deferred(
  self : DurableClock,
) -> DurableDeferred[Unit, @Effect.NoError] {
  ffi_dc_deferred(@ffi.js(self)).cast()
}

///|
/// Read the `Exit` schema for a `DurableDeferred`.
///
/// - **Upstream**: `effect/workflow/DurableDeferred.DurableDeferred.exitSchema`
pub fn[Ok, Err] DurableDeferred::exit_schema(
  self : DurableDeferred[Ok, Err],
) -> @Schema.Schema[@Schema.Unknown, @Schema.Unknown] {
  ffi_dd_exit_schema(@ffi.js(self)).cast()
}

///|
/// Parsed components of a `DurableDeferred` token (`effect/workflow/DurableDeferred.TokenParsed`).
///
/// - **Extension**: Opaque handle for `DurableDeferred.TokenParsed`.
#external
pub type TokenParsed

///|
/// Construct a `TokenParsed` value identifying a workflow, execution id, and deferred name.
///
/// - **Upstream**: `effect/workflow/DurableDeferred.TokenParsed`
pub fn TokenParsed::make(
  workflow_name~ : String,
  execution_id~ : String,
  deferred_name~ : String,
) -> TokenParsed {
  ffi_tp_make(workflow_name, execution_id, deferred_name).cast()
}

///|
/// Read the workflow name component of a `TokenParsed`.
///
/// - **Extension**: Field getter for `TokenParsed.workflowName`.
pub fn TokenParsed::workflow_name(self : TokenParsed) -> String {
  ffi_tp_workflow_name(@ffi.js(self))
}

///|
/// Read the execution id component of a `TokenParsed`.
///
/// - **Extension**: Field getter for `TokenParsed.executionId`.
pub fn TokenParsed::execution_id(self : TokenParsed) -> String {
  ffi_tp_execution_id(@ffi.js(self))
}

///|
/// Read the deferred name component of a `TokenParsed`.
///
/// - **Extension**: Field getter for `TokenParsed.deferredName`.
pub fn TokenParsed::deferred_name(self : TokenParsed) -> String {
  ffi_tp_deferred_name(@ffi.js(self))
}

///|
/// Return the `TokenParsed.FromString` schema codec transforming string tokens to `TokenParsed`.
///
/// - **Extension**: Schema codec `DurableDeferred.TokenParsed.FromString`.
pub fn TokenParsed::from_string_schema() -> @Schema.Schema[TokenParsed, String] {
  ffi_tp_from_string_schema().cast()
}

///|
/// Run an effect and record its exit into a `DurableDeferred`.
///
/// - **Upstream**: `effect/workflow/DurableDeferred.into`
pub fn[Ok, Err, R : HasWorkflowEngine + HasWorkflowInstance] durable_deferred_into(
  effect : @Effect.Effect[Ok, Err, R],
  deferred : DurableDeferred[Ok, Err],
) -> @Effect.Effect[Ok, Err, R] {
  let _we : (R) -> @Effect.Provided[WorkflowEngine] = HasWorkflowEngine::workflow_engine_cap
  let _wi : (R) -> @Effect.Provided[WorkflowInstance] = HasWorkflowInstance::workflow_instance_cap
  ignore(_we)
  ignore(_wi)
  @Effect.unsafe_from_js(ffi_dd_into(@ffi.js(effect), @ffi.js(deferred)))
}

///|
/// Construct a `DurableQueue` directly from a payload `@Schema.Schema` and idempotency key callback.
///
/// - **Extension**: Ergonomic constructor for `effect/workflow/DurableQueue.make`.
pub fn[Payload, PEnc] DurableQueue::from_schema(
  name~ : String,
  payload~ : @Schema.Schema[Payload, PEnc],
  idempotency_key~ : (Payload) -> String,
) -> DurableQueue {
  ffi_dq_typed_make(name, @ffi.js(payload), fn(raw) {
    idempotency_key(raw.cast())
  }).cast()
}

///|
/// Read the queue's registered name.
///
/// - **Upstream**: `effect/workflow/DurableQueue.DurableQueue.name`
pub fn DurableQueue::name(self : DurableQueue) -> String {
  ffi_dq_name(@ffi.js(self))
}

///|
/// Read the queue's payload schema.
///
/// - **Upstream**: `effect/workflow/DurableQueue.DurableQueue.payloadSchema`
pub fn DurableQueue::payload_schema(
  self : DurableQueue,
) -> @Schema.Schema[@Schema.Unknown, @Schema.Unknown] {
  ffi_dq_payload_schema(@ffi.js(self)).cast()
}

///|
/// Compute the idempotency key for a queue payload value.
///
/// - **Upstream**: `effect/workflow/DurableQueue.DurableQueue.idempotencyKey`
pub fn DurableQueue::idempotency_key(
  self : DurableQueue,
  payload : DurableQueuePayload,
) -> String {
  ffi_dq_idempotency_key(@ffi.js(self), @ffi.js(payload))
}

///|
/// Read the underlying `DurableDeferred` used by this queue.
///
/// - **Upstream**: `effect/workflow/DurableQueue.DurableQueue.deferred`
pub fn DurableQueue::deferred(
  self : DurableQueue,
) -> DurableDeferred[Unit, @Effect.NoError] {
  ffi_dq_deferred(@ffi.js(self)).cast()
}

///|
/// Create an annotation `@Effect.Key` by service identifier for `annotate` and `annotateMerge`.
///
/// - **Extension**: Helper creating an Effect `Key` (`Context.Service(name)`).
pub fn workflow_annotation_key(name : String) -> @Effect.Key {
  ffi_wf_annotation_key(name).cast()
}

///|
/// Construct a successful raw `Exit` for workflow completion records.
///
/// - **Extension**: Construct `@Effect.ExitRaw` from a success value.
pub fn[A] workflow_exit_succeed(value : A) -> @Effect.ExitRaw {
  ffi_wf_exit_succeed(@ffi.js(value)).cast()
}

///|
/// Construct a failed raw `Exit` for workflow completion records.
///
/// - **Extension**: Construct `@Effect.ExitRaw` from a typed error value.
pub fn[E] workflow_exit_fail(error : E) -> @Effect.ExitRaw {
  ffi_wf_exit_fail(@ffi.js(error)).cast()
}

///|
/// Completed workflow result (`effect/workflow/Workflow.Complete`).
///
/// - **Extension**: Opaque handle for `Workflow.Complete`.
#external
pub type Complete

///|
/// Construct a `Complete` workflow result wrapping a raw `Exit`.
///
/// - **Upstream**: `effect/workflow/Workflow.Complete`
pub fn Complete::make(exit : @Effect.ExitRaw) -> Complete {
  ffi_wf_complete_make(@ffi.js(exit)).cast()
}

///|
/// Read the underlying `@Effect.ExitRaw` from a `Complete` result.
///
/// - **Extension**: Field getter for `Complete.exit`.
pub fn Complete::exit(self : Complete) -> @Effect.ExitRaw {
  ffi_wf_complete_exit(@ffi.js(self)).cast()
}

///|
/// Build a schema for `Complete` results using success and error schemas.
///
/// - **Extension**: Wrapper for `Workflow.Complete.Schema`.
pub fn[Ok, OEnc, Err, EEnc] Complete::schema(
  success~ : @Schema.Schema[Ok, OEnc],
  error~ : @Schema.Schema[Err, EEnc],
) -> @Schema.Schema[@Schema.Unknown, @Schema.Unknown] {
  ffi_wf_complete_schema(@ffi.js(success), @ffi.js(error)).cast()
}

///|
/// Suspended workflow result (`effect/workflow/Workflow.Suspended`).
///
/// - **Extension**: Opaque handle for `Workflow.Suspended`.
#external
pub type Suspended

///|
/// Construct a `Suspended` workflow result with optional cause and failed flag.
///
/// - **Upstream**: `effect/workflow/Workflow.Suspended`
pub fn Suspended::make(cause? : @Effect.CauseRaw, failed? : Bool) -> Suspended {
  let cause_js = match cause {
    Some(c) => @ffi.js(c)
    None => @ffi.ffi_undefined()
  }
  let failed_js = match failed {
    Some(b) => @ffi.js(b)
    None => @ffi.ffi_undefined()
  }
  ffi_wf_suspended_make(cause_js, failed_js).cast()
}

///|
/// Return the `Workflow.Suspended` schema.
///
/// - **Extension**: Schema codec for `Workflow.Suspended`.
pub fn Suspended::schema() -> @Schema.Schema[@Schema.Unknown, @Schema.Unknown] {
  ffi_wf_export("effect/workflow/Workflow", "Suspended").cast()
}

///|
/// Read the optional failure `CauseRaw` recorded on a `Suspended` result.
///
/// - **Extension**: Field getter for `Suspended.cause`.
pub fn Suspended::cause(self : Suspended) -> @Effect.CauseRaw? {
  let raw = ffi_wf_suspended_cause(@ffi.js(self))
  if @ffi.ffi_is_nullish(raw) {
    None
  } else {
    Some(raw.cast())
  }
}

///|
/// Return whether a `Suspended` result came from `SuspendOnFailure`.
///
/// - **Extension**: Field getter for `Suspended.failed`.
pub fn Suspended::failed(self : Suspended) -> Bool {
  ffi_wf_suspended_failed(@ffi.js(self))
}

///|
/// Schema for encoded workflow results (`Workflow.ResultEncoded`).
///
/// - **Upstream**: `effect/workflow/Workflow.ResultEncoded`
pub fn workflow_result_encoded_schema() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  ffi_wf_export("effect/workflow/Workflow", "ResultEncoded").cast()
}

///|
/// Access the workflow scope associated with the active `WorkflowInstance`.
///
/// - **Upstream**: `effect/workflow/Workflow.scope`
pub fn[E, R : HasWorkflowInstance] workflow_scope() -> @Effect.Effect[
  @Effect.Closeable,
  E,
  R,
] {
  let _wi : (R) -> @Effect.Provided[WorkflowInstance] = HasWorkflowInstance::workflow_instance_cap
  ignore(_wi)
  @Effect.unsafe_from_js(ffi_wf_export("effect/workflow/Workflow", "scope"))
}

///|
/// Read the annotations `Context` attached to a `Workflow` definition.
///
/// - **Upstream**: `effect/workflow/Workflow.Workflow.annotations`
pub fn[Payload, Ok, Err] Workflow::annotations(
  self : Workflow[Payload, Ok, Err],
) -> @Effect.Context {
  ffi_wf_annotations(@ffi.js(self)).cast()
}

///|
/// Attach an annotation key/value pair to a copy of this `Workflow`.
///
/// - **Upstream**: `effect/workflow/Workflow.Workflow.annotate`
pub fn[Payload, Ok, Err, S] Workflow::annotate(
  self : Workflow[Payload, Ok, Err],
  key : @Effect.Key,
  value : S,
) -> Workflow[Payload, Ok, Err] {
  ffi_wf_annotate(@ffi.js(self), @ffi.js(key), @ffi.js(value)).cast()
}

///|
/// Merge an annotations `Context` into a copy of this `Workflow`.
///
/// - **Upstream**: `effect/workflow/Workflow.Workflow.annotateMerge`
pub fn[Payload, Ok, Err] Workflow::annotate_merge(
  self : Workflow[Payload, Ok, Err],
  annotations : @Effect.Context,
) -> Workflow[Payload, Ok, Err] {
  ffi_wf_annotate_merge(@ffi.js(self), @ffi.js(annotations)).cast()
}

///|
/// Read the optional retry schedule used when a suspended workflow polls.
///
/// - **Upstream**: `effect/workflow/Workflow.Workflow.suspendedRetrySchedule`
pub fn[Payload, Ok, Err, E, R] Workflow::suspended_retry_schedule(
  self : Workflow[Payload, Ok, Err],
) -> @Schedule.Schedule[@Schema.Unknown, WorkflowInstance, E, R]? {
  let raw = ffi_wf_suspended_retry_schedule(@ffi.js(self))
  if @ffi.ffi_is_nullish(raw) {
    None
  } else {
    Some(raw.cast())
  }
}

///|
/// Activity concurrency counter and latch on a `WorkflowInstance`.
///
/// - **Extension**: Typed view of `WorkflowInstance.activityState`.
pub(all) struct ActivityState {
  count : Int32
  latch : @State.Latch
}

///|
/// Read the execution id of this `WorkflowInstance`.
///
/// - **Upstream**: `effect/workflow/WorkflowEngine.WorkflowInstance.executionId`
pub fn WorkflowInstance::execution_id(self : WorkflowInstance) -> String {
  ffi_wi_execution_id(@ffi.js(self))
}

///|
/// Read the `Workflow` definition associated with this `WorkflowInstance`.
///
/// - **Upstream**: `effect/workflow/WorkflowEngine.WorkflowInstance.workflow`
pub fn WorkflowInstance::workflow(
  self : WorkflowInstance,
) -> Workflow[@Schema.Unknown, @Schema.Unknown, @Schema.Unknown] {
  ffi_wi_workflow(@ffi.js(self)).cast()
}

///|
/// Read the closeable scope bound to this workflow execution's lifetime.
///
/// - **Upstream**: `effect/workflow/WorkflowEngine.WorkflowInstance.scope`
pub fn WorkflowInstance::scope(self : WorkflowInstance) -> @Effect.Closeable {
  ffi_wi_scope(@ffi.js(self)).cast()
}

///|
/// Return whether the workflow instance has requested suspension.
///
/// - **Upstream**: `effect/workflow/WorkflowEngine.WorkflowInstance.suspended`
pub fn WorkflowInstance::suspended(self : WorkflowInstance) -> Bool {
  ffi_wi_suspended(@ffi.js(self))
}

///|
/// Return whether the workflow instance has requested interruption.
///
/// - **Upstream**: `effect/workflow/WorkflowEngine.WorkflowInstance.interrupted`
pub fn WorkflowInstance::interrupted(self : WorkflowInstance) -> Bool {
  ffi_wi_interrupted(@ffi.js(self))
}

///|
/// Return whether this run attempt has been abandoned for replay.
///
/// - **Upstream**: `effect/workflow/WorkflowEngine.WorkflowInstance.abandoned`
pub fn WorkflowInstance::abandoned(self : WorkflowInstance) -> Bool {
  ffi_wi_abandoned(@ffi.js(self))
}

///|
/// Read the stored failure `CauseRaw` if `SuspendOnFailure` was triggered.
///
/// - **Upstream**: `effect/workflow/WorkflowEngine.WorkflowInstance.cause`
pub fn WorkflowInstance::cause(self : WorkflowInstance) -> @Effect.CauseRaw? {
  let raw = ffi_wi_cause(@ffi.js(self))
  if @ffi.ffi_is_nullish(raw) {
    None
  } else {
    Some(raw.cast())
  }
}

///|
/// Return whether this workflow or an activity hit `SuspendOnFailure`.
///
/// - **Upstream**: `effect/workflow/WorkflowEngine.WorkflowInstance.failed`
pub fn WorkflowInstance::failed(self : WorkflowInstance) -> Bool {
  ffi_wi_failed(@ffi.js(self))
}

///|
/// Snapshot the deferred names and waiter counts currently awaited by this run.
///
/// - **Upstream**: `effect/workflow/WorkflowEngine.WorkflowInstance.awaitedDeferreds`
pub fn WorkflowInstance::awaited_deferreds(
  self : WorkflowInstance,
) -> Array[(String, Int32)] {
  let arr : FixedArray[@ffi.Js] = ffi_wi_awaited_deferreds(@ffi.js(self)).cast()
  Array::makei(arr.length(), fn(i) {
    let entry = arr[i]
    (
      ffi_wi_awaited_entry_key(entry),
      @ffi.ffi_to_int32(ffi_wi_awaited_entry_count(entry)),
    )
  })
}

///|
/// Snapshot the deferred names completed by this workflow run.
///
/// - **Upstream**: `effect/workflow/WorkflowEngine.WorkflowInstance.completedDeferreds`
pub fn WorkflowInstance::completed_deferreds(
  self : WorkflowInstance,
) -> Array[String] {
  let arr : FixedArray[String] = ffi_wi_completed_deferreds(@ffi.js(self)).cast()
  Array::makei(arr.length(), fn(i) { arr[i] })
}

///|
/// Snapshot the `activityState` counter and latch on this `WorkflowInstance`.
///
/// - **Upstream**: `effect/workflow/WorkflowEngine.WorkflowInstance.activityState`
pub fn WorkflowInstance::activity_state(
  self : WorkflowInstance,
) -> ActivityState {
  let raw = @ffi.js(self)
  ActivityState::{
    count: @ffi.ffi_to_int32(ffi_wi_activity_state_count(raw)),
    latch: ffi_wi_activity_state_latch(raw).cast(),
  }
}

///|
/// Register a workflow execution handler directly with the `WorkflowEngine`.
///
/// - **Upstream**: `effect/workflow/WorkflowEngine.WorkflowEngine.register`
pub fn[Payload, Ok, Err, E, RH, R : @Effect.HasScope] WorkflowEngine::register(
  self : WorkflowEngine,
  workflow : Workflow[Payload, Ok, Err],
  execute : (Payload, String) -> @Effect.Effect[Ok, Err, RH],
) -> @Effect.Effect[Unit, E, R] {
  let _scope : (R) -> @Effect.Provided[@Effect.Scope] = @Effect.HasScope::scope_cap
  ignore(_scope)
  @Effect.unsafe_from_js(
    ffi_we_register(@ffi.js(self), @ffi.js(workflow), fn(payload_js, exec_js) {
      let exec_id : String = exec_js.cast()
      @ffi.js(execute(payload_js.cast(), exec_id))
    }),
  )
}

///|
/// Poll a registered workflow execution through the `WorkflowEngine`.
///
/// - **Upstream**: `effect/workflow/WorkflowEngine.WorkflowEngine.poll`
pub fn[Payload, Ok, Err, E, R] WorkflowEngine::poll(
  self : WorkflowEngine,
  workflow : Workflow[Payload, Ok, Err],
  execution_id : String,
) -> @Effect.Effect[Result[Ok, Err]?, E, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(ffi_we_poll(@ffi.js(self), @ffi.js(workflow), execution_id), fn(
      opt,
    ) {
      let out : Result[Ok, Err]? = decode_wf_result_option(opt)
      @ffi.js(out)
    }),
  )
}

///|
/// Interrupt a registered workflow execution through the `WorkflowEngine`.
///
/// - **Upstream**: `effect/workflow/WorkflowEngine.WorkflowEngine.interrupt`
pub fn[Payload, Ok, Err, E, R] WorkflowEngine::interrupt(
  self : WorkflowEngine,
  workflow : Workflow[Payload, Ok, Err],
  execution_id : String,
) -> @Effect.Effect[Unit, E, R] {
  @Effect.unsafe_from_js(
    ffi_we_interrupt(@ffi.js(self), @ffi.js(workflow), execution_id),
  )
}

///|
/// Interrupt a registered workflow execution unsafely through the `WorkflowEngine`.
///
/// - **Upstream**: `effect/workflow/WorkflowEngine.WorkflowEngine.interruptUnsafe`
pub fn[Payload, Ok, Err, E, R] WorkflowEngine::interrupt_unsafe(
  self : WorkflowEngine,
  workflow : Workflow[Payload, Ok, Err],
  execution_id : String,
) -> @Effect.Effect[Unit, E, R] {
  @Effect.unsafe_from_js(
    ffi_we_interrupt_unsafe(@ffi.js(self), @ffi.js(workflow), execution_id),
  )
}

///|
/// Resume a suspended workflow execution through the `WorkflowEngine`.
///
/// - **Upstream**: `effect/workflow/WorkflowEngine.WorkflowEngine.resume`
pub fn[Payload, Ok, Err, E, R] WorkflowEngine::resume_(
  self : WorkflowEngine,
  workflow : Workflow[Payload, Ok, Err],
  execution_id : String,
) -> @Effect.Effect[Unit, E, R] {
  @Effect.unsafe_from_js(
    ffi_we_resume(@ffi.js(self), @ffi.js(workflow), execution_id),
  )
}

///|
/// Execute an `Activity` attempt through the `WorkflowEngine`.
///
/// - **Upstream**: `effect/workflow/WorkflowEngine.WorkflowEngine.activityExecute`
pub fn[Ok, Err, E, R : HasWorkflowInstance] WorkflowEngine::activity_execute(
  self : WorkflowEngine,
  activity : Activity[Ok, Err],
  attempt : Int32,
) -> @Effect.Effect[Result[Ok, Err]?, E, R] {
  let _wi : (R) -> @Effect.Provided[WorkflowInstance] = HasWorkflowInstance::workflow_instance_cap
  ignore(_wi)
  @Effect.unsafe_from_js(
    @ffi.ffi_map(
      ffi_we_activity_execute(@ffi.js(self), @ffi.js(activity), attempt),
      fn(res) {
        let out : Result[Ok, Err]? = decode_wf_result(res)
        @ffi.js(out)
      },
    ),
  )
}

///|
/// Look up the completion `Exit` (if any) of a `DurableDeferred` from the engine.
///
/// - **Upstream**: `effect/workflow/WorkflowEngine.WorkflowEngine.deferredResult`
pub fn[Ok, Err, E, R : HasWorkflowInstance] WorkflowEngine::deferred_result(
  self : WorkflowEngine,
  deferred : DurableDeferred[Ok, Err],
) -> @Effect.Effect[@Effect.Exit[Ok, Err]?, E, R] {
  let _wi : (R) -> @Effect.Provided[WorkflowInstance] = HasWorkflowInstance::workflow_instance_cap
  ignore(_wi)
  @Effect.unsafe_from_js(
    @ffi.ffi_map(ffi_we_deferred_result(@ffi.js(self), @ffi.js(deferred)), fn(
      opt,
    ) {
      let out : @Effect.Exit[Ok, Err]? = if @ffi.ffi_option_is_some(opt) {
        Some(@Effect.unsafe_exit_from_js(@ffi.ffi_option_value(opt)))
      } else {
        None
      }
      @ffi.js(out)
    }),
  )
}

///|
/// Record a `DurableDeferred` completion exit directly in the `WorkflowEngine`.
///
/// - **Upstream**: `effect/workflow/WorkflowEngine.WorkflowEngine.deferredDone`
pub fn[Ok, Err, E, R] WorkflowEngine::deferred_done(
  self : WorkflowEngine,
  deferred : DurableDeferred[Ok, Err],
  workflow_name~ : String,
  execution_id~ : String,
  deferred_name~ : String,
  exit~ : @Effect.ExitRaw,
) -> @Effect.Effect[Unit, E, R] {
  @Effect.unsafe_from_js(
    ffi_we_deferred_done(
      @ffi.js(self),
      @ffi.js(deferred),
      workflow_name,
      execution_id,
      deferred_name,
      @ffi.js(exit),
    ),
  )
}

///|
/// Schedule a wake up timer for a `DurableClock` on a workflow execution.
///
/// - **Upstream**: `effect/workflow/WorkflowEngine.WorkflowEngine.scheduleClock`
pub fn[Payload, Ok, Err, E, R] WorkflowEngine::schedule_clock(
  self : WorkflowEngine,
  workflow : Workflow[Payload, Ok, Err],
  execution_id~ : String,
  clock~ : DurableClock,
) -> @Effect.Effect[Unit, E, R] {
  @Effect.unsafe_from_js(
    ffi_we_schedule_clock(
      @ffi.js(self),
      @ffi.js(workflow),
      execution_id,
      @ffi.js(clock),
    ),
  )
}
