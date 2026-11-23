// Generated FFI declarations by scripts/gen-effect.mjs for Workflow. Do not edit.

///|
#module("effect/workflow/Activity")
extern "js" fn ffi_activity_retry(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "retry"

///|
extern "js" fn ffi_svc_current_attempt_to_string(
  self_ : @ffi.Js,
  radix : @ffi.Js,
) -> @ffi.Js =
  #| (self_, radix) => self_.toString(radix)

///|
extern "js" fn ffi_svc_current_attempt_to_fixed(
  self_ : @ffi.Js,
  fraction_digits : @ffi.Js,
) -> @ffi.Js =
  #| (self_, fractionDigits) => self_.toFixed(fractionDigits)

///|
extern "js" fn ffi_svc_current_attempt_to_exponential(
  self_ : @ffi.Js,
  fraction_digits : @ffi.Js,
) -> @ffi.Js =
  #| (self_, fractionDigits) => self_.toExponential(fractionDigits)

///|
extern "js" fn ffi_svc_current_attempt_to_precision(
  self_ : @ffi.Js,
  precision : @ffi.Js,
) -> @ffi.Js =
  #| (self_, precision) => self_.toPrecision(precision)

///|
extern "js" fn ffi_svc_current_attempt_value_of(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.valueOf()

///|
extern "js" fn ffi_svc_current_attempt_to_locale_string(
  self_ : @ffi.Js,
  locales : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, locales, options) => self_.toLocaleString(locales, options)

///|
#module("effect/workflow/Activity")
extern "js" fn ffi_activity_idempotency_key(
  name : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "idempotencyKey"

///|
#module("effect/workflow/Activity")
extern "js" fn ffi_activity_race_all(
  name : @ffi.Js,
  activities : @ffi.Js,
) -> @ffi.Js = "raceAll"

///|
#module("effect/workflow/DurableClock")
extern "js" fn ffi_durable_clock_make(options : @ffi.Js) -> @ffi.Js = "make"

///|
extern "js" fn ffi_svc_in_memory_threshold_to_string(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.toString()

///|
extern "js" fn ffi_svc_in_memory_threshold_to_json(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.toJSON()

///|
extern "js" fn ffi_svc_in_memory_threshold_node_inspect_symbol_281474976710704(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.__@NodeInspectSymbol@281474976710704()

///|
extern "js" fn ffi_svc_in_memory_threshold_pipe(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.pipe()

///|
#module("effect/workflow/DurableDeferred")
extern "js" fn ffi_durable_deferred_into(
  effect : @ffi.Js,
  self_ : @ffi.Js,
) -> @ffi.Js = "into"

///|
#module("effect/workflow/DurableDeferred")
extern "js" fn ffi_durable_deferred_race_all(options : @ffi.Js) -> @ffi.Js = "raceAll"

///|
#module("effect/workflow/DurableDeferred")
extern "js" fn ffi_durable_deferred_token_from_execution_id(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "tokenFromExecutionId"

///|
#module("effect/workflow/DurableDeferred")
extern "js" fn ffi_durable_deferred_token_from_payload(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "tokenFromPayload"

///|
#module("effect/workflow/DurableDeferred")
extern "js" fn ffi_durable_deferred_done(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "done"

///|
#module("effect/workflow/DurableDeferred")
extern "js" fn ffi_durable_deferred_fail(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "fail"

///|
#module("effect/workflow/DurableDeferred")
extern "js" fn ffi_durable_deferred_fail_cause(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "failCause"

///|
#module("effect/workflow/DurableQueue")
extern "js" fn ffi_durable_queue_make(options : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/workflow/DurableQueue")
extern "js" fn ffi_durable_queue_process(
  self_ : @ffi.Js,
  payload : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "process"

///|
#module("effect/workflow/DurableQueue")
extern "js" fn ffi_durable_queue_make_worker(
  self_ : @ffi.Js,
  f : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "makeWorker"

///|
#module("effect/workflow/DurableQueue")
extern "js" fn ffi_durable_queue_worker(
  self_ : @ffi.Js,
  f : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "worker"

///|
#module("effect/workflow/Workflow")
extern "js" fn ffi_is_result(u : @ffi.Js) -> @ffi.Js = "isResult"

///|
#module("effect/workflow/Workflow")
extern "js" fn ffi_result(options : @ffi.Js) -> @ffi.Js = "Result"

///|
#module("effect/workflow/Workflow")
extern "js" fn ffi_into_result(effect : @ffi.Js) -> @ffi.Js = "intoResult"

///|
#module("effect/workflow/Workflow")
extern "js" fn ffi_wrap_activity_result(
  effect : @ffi.Js,
  is_suspend : @ffi.Js,
) -> @ffi.Js = "wrapActivityResult"

///|
#module("effect/workflow/Workflow")
extern "js" fn ffi_provide_scope(effect : @ffi.Js) -> @ffi.Js = "provideScope"

///|
#module("effect/workflow/Workflow")
extern "js" fn ffi_add_finalizer(f : @ffi.Js) -> @ffi.Js = "addFinalizer"

///|
#module("effect/workflow/Workflow")
extern "js" fn ffi_with_compensation(
  effect : @ffi.Js,
  compensation : @ffi.Js,
) -> @ffi.Js = "withCompensation"

///|
#module("effect/workflow/Workflow")
extern "js" fn ffi_suspend(instance : @ffi.Js) -> @ffi.Js = "suspend"

///|
extern "js" fn ffi_svc_capture_defects_value_of(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.valueOf()

///|
extern "js" fn ffi_svc_suspend_on_failure_value_of(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.valueOf()

///|
#module("effect/workflow/WorkflowEngine")
extern "js" fn ffi_engine_make_deferred_state() -> @ffi.Js = "makeDeferredState"

///|
#module("effect/workflow/WorkflowEngine")
extern "js" fn ffi_engine_make_unsafe(options : @ffi.Js) -> @ffi.Js = "makeUnsafe"

///|
#module("effect/workflow/WorkflowProxy")
extern "js" fn ffi_proxy_to_rpc_group(
  workflows : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "toRpcGroup"

///|
#module("effect/workflow/WorkflowProxy")
extern "js" fn ffi_proxy_to_http_api_group(
  name : @ffi.Js,
  workflows : @ffi.Js,
) -> @ffi.Js = "toHttpApiGroup"

///|
#module("effect/workflow/WorkflowProxyServer")
extern "js" fn ffi_proxy_server_layer_http_api(
  api : @ffi.Js,
  identifier : @ffi.Js,
  workflows : @ffi.Js,
) -> @ffi.Js = "layerHttpApi"

///|
#module("effect/workflow/WorkflowProxyServer")
extern "js" fn ffi_proxy_server_layer_rpc_handlers(
  workflows : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "layerRpcHandlers"
