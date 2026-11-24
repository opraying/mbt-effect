// Generated FFI declarations by scripts/gen-effect.mjs for Workflow. Do not edit.

///|
#module("effect/workflow/Activity")
extern "js" fn ffi_activity_retry(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "retry"

///|
fn _gen_try_decode_union_none(_raw : @Effect.RawError) -> Error? {
  None
}

///|
extern "js" fn ffi_opts_activity_options(include_attempt : @ffi.Js) -> @ffi.Js =
  #| (includeAttempt) => {
  #|   const _o = {};
  #|   if (includeAttempt !== undefined) _o["includeAttempt"] = includeAttempt;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/workflow/Activity")
extern "js" fn ffi_activity_idempotency_key(
  name : String,
  options : @ffi.Js,
) -> @ffi.Js = "idempotencyKey"

///|
#module("effect/workflow/Activity")
extern "js" fn ffi_activity_race_all(
  name : String,
  activities : Activities,
) -> @ffi.Js = "raceAll"

///|
#module("effect/workflow/DurableClock")
extern "js" fn ffi_durable_clock_make(
  options : DurableClockOptionsHandle,
) -> DurableClock = "make"

///|
#module("effect/workflow/DurableDeferred")
extern "js" fn ffi_durable_deferred_race_all(
  options : DurableDeferredOptionsHandle,
) -> @ffi.Js = "raceAll"

///|
#module("effect/workflow/DurableDeferred")
extern "js" fn ffi_durable_deferred_token_from_execution_id(
  self_ : @ffi.Js,
  options : DurableDeferredOptionsHandle,
) -> Token = "tokenFromExecutionId"

///|
#module("effect/workflow/DurableDeferred")
extern "js" fn ffi_durable_deferred_token_from_payload(
  self_ : @ffi.Js,
  options : DurableDeferredOptionsHandle,
) -> @ffi.Js = "tokenFromPayload"

///|
#module("effect/workflow/DurableDeferred")
extern "js" fn ffi_durable_deferred_done(
  self_ : @ffi.Js,
  options : DurableDeferredOptionsHandle,
) -> @ffi.Js = "done"

///|
#module("effect/workflow/DurableDeferred")
extern "js" fn ffi_durable_deferred_fail(
  self_ : @ffi.Js,
  options : DurableDeferredOptionsHandle,
) -> @ffi.Js = "fail"

///|
#module("effect/workflow/DurableDeferred")
extern "js" fn ffi_durable_deferred_fail_cause(
  self_ : @ffi.Js,
  options : DurableDeferredOptionsHandle,
) -> @ffi.Js = "failCause"

///|
#module("effect/workflow/DurableQueue")
extern "js" fn ffi_durable_queue_make(options : @ffi.Js) -> DurableQueue = "make"

///|
#module("effect/workflow/DurableQueue")
extern "js" fn ffi_durable_queue_process(
  self_ : DurableQueue,
  payload : DurableQueuePayload,
  options : @ffi.Js,
) -> @ffi.Js = "process"

///|
extern "js" fn ffi_opts_durable_queue_options(concurrency : @ffi.Js) -> @ffi.Js =
  #| (concurrency) => {
  #|   const _o = {};
  #|   if (concurrency !== undefined) _o["concurrency"] = concurrency;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/workflow/DurableQueue")
extern "js" fn ffi_durable_queue_make_worker(
  self_ : DurableQueue,
  f : DurableQueueF,
  options : @ffi.Js,
) -> @ffi.Js = "makeWorker"

///|
#module("effect/workflow/DurableQueue")
extern "js" fn ffi_durable_queue_worker(
  self_ : DurableQueue,
  f : DurableQueueF,
  options : @ffi.Js,
) -> @ffi.Js = "worker"

///|
#module("effect/workflow/Workflow")
extern "js" fn ffi_is_result(u : @ffi.Js) -> Bool = "isResult"

///|
#module("effect/workflow/Workflow")
extern "js" fn ffi_result(options : WorkflowOptionsHandle) -> Union = "Result"

///|
#module("effect/workflow/Workflow")
extern "js" fn ffi_into_result(effect : @ffi.Js) -> @ffi.Js = "intoResult"

///|
#module("effect/workflow/Workflow")
extern "js" fn ffi_wrap_activity_result(
  effect : @ffi.Js,
  is_suspend : (@ffi.Js) -> Bool,
) -> @ffi.Js = "wrapActivityResult"

///|
#module("effect/workflow/Workflow")
extern "js" fn ffi_provide_scope(effect : @ffi.Js) -> @ffi.Js = "provideScope"

///|
#module("effect/workflow/Workflow")
extern "js" fn ffi_add_finalizer(f : (@ffi.Js) -> @ffi.Js) -> @ffi.Js = "addFinalizer"

///|
#module("effect/workflow/Workflow")
extern "js" fn ffi_with_compensation(
  effect : @ffi.Js,
  compensation : (@ffi.Js, @ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "withCompensation"

///|
#module("effect/workflow/Workflow")
extern "js" fn ffi_suspend(instance : @ffi.Js) -> @ffi.Js = "suspend"

///|
#module("effect/workflow/WorkflowEngine")
extern "js" fn ffi_engine_make_deferred_state() -> DeferredState = "makeDeferredState"

///|
#module("effect/workflow/WorkflowEngine")
extern "js" fn ffi_engine_make_unsafe(
  options : Encoded,
) -> WorkflowEngineMakeUnsafeOut = "makeUnsafe"

///|
extern "js" fn ffi_opts_workflow_proxy_options(prefix : @ffi.Js) -> @ffi.Js =
  #| (prefix) => {
  #|   const _o = {};
  #|   if (prefix !== undefined) _o["prefix"] = prefix;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/workflow/WorkflowProxy")
extern "js" fn ffi_proxy_to_rpc_group(
  workflows : Workflows,
  options : @ffi.Js,
) -> RpcGroup = "toRpcGroup"

///|
#module("effect/workflow/WorkflowProxy")
extern "js" fn ffi_proxy_to_http_api_group(
  name : String,
  workflows : Workflows,
) -> HttpApiGroup = "toHttpApiGroup"

///|
#module("effect/workflow/WorkflowProxyServer")
extern "js" fn ffi_proxy_server_layer_http_api(
  api : WorkflowHttpApi,
  identifier : String,
  workflows : Workflows,
) -> @ffi.Js = "layerHttpApi"

///|
#module("effect/workflow/WorkflowProxyServer")
extern "js" fn ffi_proxy_server_layer_rpc_handlers(
  workflows : Workflows,
  options : @ffi.Js,
) -> @ffi.Js = "layerRpcHandlers"

///|
extern "js" fn ffi_get_durable_clock_name(self_ : DurableClock) -> String =
  #| (self_) => self_.name

///|
extern "js" fn ffi_get_durable_clock_duration(self_ : DurableClock) -> @ffi.Js =
  #| (self_) => self_.duration
