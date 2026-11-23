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
