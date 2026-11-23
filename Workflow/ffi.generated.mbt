// Generated FFI declarations by scripts/gen-effect.mjs for Workflow. Do not edit.

///|
#module("effect/workflow/Activity")
extern "js" fn ffi_activity_retry(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "retry"

///|
extern "js" fn ffi_svc_current_attempt_to_string(
  self_ : CurrentAttempt,
  radix : @ffi.Js,
) -> @ffi.Js =
  #| (self_, radix) => self_.toString(radix)

///|
extern "js" fn ffi_svc_current_attempt_to_fixed(
  self_ : CurrentAttempt,
  fraction_digits : @ffi.Js,
) -> @ffi.Js =
  #| (self_, fractionDigits) => self_.toFixed(fractionDigits)

///|
extern "js" fn ffi_svc_current_attempt_to_exponential(
  self_ : CurrentAttempt,
  fraction_digits : @ffi.Js,
) -> @ffi.Js =
  #| (self_, fractionDigits) => self_.toExponential(fractionDigits)

///|
extern "js" fn ffi_svc_current_attempt_to_precision(
  self_ : CurrentAttempt,
  precision : @ffi.Js,
) -> @ffi.Js =
  #| (self_, precision) => self_.toPrecision(precision)

///|
extern "js" fn ffi_svc_current_attempt_value_of(
  self_ : CurrentAttempt,
) -> @ffi.Js =
  #| (self_) => self_.valueOf()

///|
extern "js" fn ffi_svc_current_attempt_to_locale_string(
  self_ : CurrentAttempt,
  locales : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, locales, options) => self_.toLocaleString(locales, options)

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
  options : DurableClockOptions,
) -> DurableClock = "make"

///|
extern "js" fn ffi_svc_in_memory_threshold_to_string(
  self_ : InMemoryThreshold,
) -> @ffi.Js =
  #| (self_) => self_.toString()

///|
extern "js" fn ffi_svc_in_memory_threshold_to_json(
  self_ : InMemoryThreshold,
) -> @ffi.Js =
  #| (self_) => self_.toJSON()

///|
extern "js" fn ffi_svc_in_memory_threshold_node_inspect_symbol_281474976710706(
  self_ : InMemoryThreshold,
) -> @ffi.Js =
  #| (self_) => self_.__@NodeInspectSymbol@281474976710706()

///|
extern "js" fn ffi_svc_in_memory_threshold_pipe(
  self_ : InMemoryThreshold,
) -> @ffi.Js =
  #| (self_) => self_.pipe()

///|
#module("effect/workflow/DurableDeferred")
extern "js" fn ffi_durable_deferred_into(
  effect : @ffi.Js,
  self_ : WorkflowDurableDeferred,
) -> @ffi.Js = "into"

///|
#module("effect/workflow/DurableDeferred")
extern "js" fn ffi_durable_deferred_race_all(
  options : DurableDeferredOptions,
) -> @ffi.Js = "raceAll"

///|
#module("effect/workflow/DurableDeferred")
extern "js" fn ffi_workflow_durable_deferred_token_from_execution_id(
  self_ : WorkflowDurableDeferred,
  options : DurableDeferredOptions,
) -> Token = "tokenFromExecutionId"

///|
#module("effect/workflow/DurableDeferred")
extern "js" fn ffi_workflow_durable_deferred_token_from_payload(
  self_ : WorkflowDurableDeferred,
  options : DurableDeferredOptions,
) -> @ffi.Js = "tokenFromPayload"

///|
#module("effect/workflow/DurableDeferred")
extern "js" fn ffi_workflow_durable_deferred_done(
  self_ : WorkflowDurableDeferred,
  options : DurableDeferredOptions,
) -> @ffi.Js = "done"

///|
#module("effect/workflow/DurableDeferred")
extern "js" fn ffi_workflow_durable_deferred_fail(
  self_ : WorkflowDurableDeferred,
  options : DurableDeferredOptions,
) -> @ffi.Js = "fail"

///|
#module("effect/workflow/DurableDeferred")
extern "js" fn ffi_workflow_durable_deferred_fail_cause(
  self_ : WorkflowDurableDeferred,
  options : DurableDeferredOptions,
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
extern "js" fn ffi_opts_durable_queue_options_2(
  concurrency : @ffi.Js,
) -> @ffi.Js =
  #| (concurrency) => {
  #|   const _o = {};
  #|   if (concurrency !== undefined) _o["concurrency"] = concurrency;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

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
extern "js" fn ffi_result(options : WorkflowOptions) -> Union = "Result"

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
extern "js" fn ffi_add_finalizer(f : WorkflowF) -> @ffi.Js = "addFinalizer"

///|
#module("effect/workflow/Workflow")
extern "js" fn ffi_with_compensation(
  effect : @ffi.Js,
  compensation : WorkflowCompensation,
) -> @ffi.Js = "withCompensation"

///|
#module("effect/workflow/Workflow")
extern "js" fn ffi_suspend(instance : @ffi.Js) -> @ffi.Js = "suspend"

///|
extern "js" fn ffi_svc_capture_defects_value_of(
  self_ : CaptureDefects,
) -> @ffi.Js =
  #| (self_) => self_.valueOf()

///|
extern "js" fn ffi_svc_suspend_on_failure_value_of(
  self_ : SuspendOnFailure,
) -> @ffi.Js =
  #| (self_) => self_.valueOf()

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
  name : @ffi.Js,
  workflows : Workflows,
) -> HttpApiGroup = "toHttpApiGroup"

///|
#module("effect/workflow/WorkflowProxyServer")
extern "js" fn ffi_proxy_server_layer_http_api(
  api : WorkflowHttpApi,
  identifier : Identifier,
  workflows : Workflows,
) -> @ffi.Js = "layerHttpApi"

///|
extern "js" fn ffi_opts_workflow_proxy_server_options(
  prefix : @ffi.Js,
) -> @ffi.Js =
  #| (prefix) => {
  #|   const _o = {};
  #|   if (prefix !== undefined) _o["prefix"] = prefix;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/workflow/WorkflowProxyServer")
extern "js" fn ffi_proxy_server_layer_rpc_handlers(
  workflows : Workflows,
  options : @ffi.Js,
) -> @ffi.Js = "layerRpcHandlers"
