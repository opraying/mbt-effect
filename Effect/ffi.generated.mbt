// Generated FFI declarations by scripts/gen-effect.mjs for Effect. Do not edit.

///|
#module("effect/Cause")
extern "js" fn ffi_cause_is_cause(self_ : @ffi.Js) -> @ffi.Js = "isCause"

///|
#module("effect/Cause")
extern "js" fn ffi_cause_is_reason(self_ : @ffi.Js) -> @ffi.Js = "isReason"

///|
#module("effect/Cause")
extern "js" fn ffi_cause_is_fail_reason(self_ : @ffi.Js) -> @ffi.Js = "isFailReason"

///|
#module("effect/Cause")
extern "js" fn ffi_cause_is_die_reason(self_ : @ffi.Js) -> @ffi.Js = "isDieReason"

///|
#module("effect/Cause")
extern "js" fn ffi_cause_is_interrupt_reason(self_ : @ffi.Js) -> @ffi.Js = "isInterruptReason"

///|
#module("effect/Cause")
extern "js" fn ffi_cause_from_reasons(reasons : @ffi.Js) -> @ffi.Js = "fromReasons"

///|
#module("effect/Cause")
extern "js" fn ffi_cause_fail(error : @ffi.Js) -> @ffi.Js = "fail"

///|
#module("effect/Cause")
extern "js" fn ffi_cause_die(defect : @ffi.Js) -> @ffi.Js = "die"

///|
#module("effect/Cause")
extern "js" fn ffi_cause_interrupt(fiber_id : @ffi.Js) -> @ffi.Js = "interrupt"

///|
#module("effect/Cause")
extern "js" fn ffi_cause_make_fail_reason(error : @ffi.Js) -> @ffi.Js = "makeFailReason"

///|
#module("effect/Cause")
extern "js" fn ffi_cause_make_die_reason(defect : @ffi.Js) -> @ffi.Js = "makeDieReason"

///|
#module("effect/Cause")
extern "js" fn ffi_cause_make_interrupt_reason(fiber_id : @ffi.Js) -> @ffi.Js = "makeInterruptReason"

///|
#module("effect/Cause")
extern "js" fn ffi_cause_has_interrupts_only(self_ : @ffi.Js) -> @ffi.Js = "hasInterruptsOnly"

///|
#module("effect/Cause")
extern "js" fn ffi_cause_combine(self_ : @ffi.Js, that : @ffi.Js) -> @ffi.Js = "combine"

///|
#module("effect/Cause")
extern "js" fn ffi_cause_squash(self_ : @ffi.Js) -> @ffi.Js = "squash"

///|
#module("effect/Cause")
extern "js" fn ffi_cause_find_fail(self_ : @ffi.Js) -> @ffi.Js = "findFail"

///|
#module("effect/Cause")
extern "js" fn ffi_cause_find_error(self_ : @ffi.Js) -> @ffi.Js = "findError"

///|
#module("effect/Cause")
extern "js" fn ffi_cause_find_die(self_ : @ffi.Js) -> @ffi.Js = "findDie"

///|
#module("effect/Cause")
extern "js" fn ffi_cause_find_interrupt(self_ : @ffi.Js) -> @ffi.Js = "findInterrupt"

///|
#module("effect/Cause")
extern "js" fn ffi_cause_interruptors(self_ : @ffi.Js) -> @ffi.Js = "interruptors"

///|
#module("effect/Cause")
extern "js" fn ffi_cause_filter_interruptors(self_ : @ffi.Js) -> @ffi.Js = "filterInterruptors"

///|
#module("effect/Cause")
extern "js" fn ffi_cause_pretty_errors(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "prettyErrors"

///|
#module("effect/Cause")
extern "js" fn ffi_cause_is_no_such_element_error(u : @ffi.Js) -> @ffi.Js = "isNoSuchElementError"

///|
#module("effect/Cause")
extern "js" fn ffi_cause_is_done(u : @ffi.Js) -> @ffi.Js = "isDone"

///|
#module("effect/Cause")
extern "js" fn ffi_cause_done(value : @ffi.Js) -> @ffi.Js = "Done"

///|
#module("effect/Cause")
extern "js" fn ffi_cause_done_2(value : @ffi.Js) -> @ffi.Js = "done"

///|
#module("effect/Cause")
extern "js" fn ffi_cause_is_timeout_error(u : @ffi.Js) -> @ffi.Js = "isTimeoutError"

///|
#module("effect/Cause")
extern "js" fn ffi_cause_is_illegal_argument_error(u : @ffi.Js) -> @ffi.Js = "isIllegalArgumentError"

///|
#module("effect/Cause")
extern "js" fn ffi_cause_is_exceeded_capacity_error(u : @ffi.Js) -> @ffi.Js = "isExceededCapacityError"

///|
#module("effect/Cause")
extern "js" fn ffi_cause_is_async_fiber_error(u : @ffi.Js) -> @ffi.Js = "isAsyncFiberError"

///|
#module("effect/Cause")
extern "js" fn ffi_cause_is_unknown_error(u : @ffi.Js) -> @ffi.Js = "isUnknownError"

///|
#module("effect/Cause")
extern "js" fn ffi_cause_annotate(
  self_ : @ffi.Js,
  annotations : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "annotate"

///|
#module("effect/Cause")
extern "js" fn ffi_cause_reason_annotations(self_ : @ffi.Js) -> @ffi.Js = "reasonAnnotations"

///|
#module("effect/Cause")
extern "js" fn ffi_cause_annotations(self_ : @ffi.Js) -> @ffi.Js = "annotations"

///|
extern "js" fn ffi_svc_stack_trace_stack(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.stack()

///|
extern "js" fn ffi_svc_interruptor_stack_trace_stack(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.stack()

///|
#module("effect/Context")
extern "js" fn ffi_context_service(key : @ffi.Js, options : @ffi.Js) -> @ffi.Js = "Service"

///|
#module("effect/Context")
extern "js" fn ffi_context_make_unsafe(
  map_unsafe : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "makeUnsafe"

///|
#module("effect/Context")
extern "js" fn ffi_context_is_context(u : @ffi.Js) -> @ffi.Js = "isContext"

///|
#module("effect/Context")
extern "js" fn ffi_context_is_key(u : @ffi.Js) -> @ffi.Js = "isKey"

///|
#module("effect/Context")
extern "js" fn ffi_context_is_reference(u : @ffi.Js) -> @ffi.Js = "isReference"

///|
#module("effect/Context")
extern "js" fn ffi_context_empty() -> @ffi.Js = "empty"

///|
#module("effect/Context")
extern "js" fn ffi_context_make(key : @ffi.Js, service : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/Context")
extern "js" fn ffi_context_add(
  self_ : @ffi.Js,
  key : @ffi.Js,
  service : @ffi.Js,
) -> @ffi.Js = "add"

///|
#module("effect/Context")
extern "js" fn ffi_context_add_unsafe(
  self_ : @ffi.Js,
  key : @ffi.Js,
  service : @ffi.Js,
) -> @ffi.Js = "addUnsafe"

///|
#module("effect/Context")
extern "js" fn ffi_context_add_or_omit(
  self_ : @ffi.Js,
  key : @ffi.Js,
  service : @ffi.Js,
) -> @ffi.Js = "addOrOmit"

///|
#module("effect/Context")
extern "js" fn ffi_context_get_or_else(
  self_ : @ffi.Js,
  key : @ffi.Js,
  or_else : @ffi.Js,
) -> @ffi.Js = "getOrElse"

///|
#module("effect/Context")
extern "js" fn ffi_context_get_or_undefined(
  self_ : @ffi.Js,
  key : @ffi.Js,
) -> @ffi.Js = "getOrUndefined"

///|
#module("effect/Context")
extern "js" fn ffi_context_get_unsafe(
  self_ : @ffi.Js,
  services : @ffi.Js,
) -> @ffi.Js = "getUnsafe"

///|
#module("effect/Context")
extern "js" fn ffi_context_get(self_ : @ffi.Js, service : @ffi.Js) -> @ffi.Js = "get"

///|
#module("effect/Context")
extern "js" fn ffi_context_get_option(
  self_ : @ffi.Js,
  service : @ffi.Js,
) -> @ffi.Js = "getOption"

///|
#module("effect/Context")
extern "js" fn ffi_context_merge(self_ : @ffi.Js, that : @ffi.Js) -> @ffi.Js = "merge"

///|
#module("effect/Duration")
extern "js" fn ffi_duration_from_input_unsafe(input : @ffi.Js) -> @ffi.Js = "fromInputUnsafe"

///|
#module("effect/Duration")
extern "js" fn ffi_duration_is_duration(u : @ffi.Js) -> @ffi.Js = "isDuration"

///|
#module("effect/Duration")
extern "js" fn ffi_duration_is_negative(self_ : @ffi.Js) -> @ffi.Js = "isNegative"

///|
#module("effect/Duration")
extern "js" fn ffi_duration_is_positive(self_ : @ffi.Js) -> @ffi.Js = "isPositive"

///|
#module("effect/Duration")
extern "js" fn ffi_duration_abs(self_ : @ffi.Js) -> @ffi.Js = "abs"

///|
#module("effect/Duration")
extern "js" fn ffi_duration_negate(self_ : @ffi.Js) -> @ffi.Js = "negate"

///|
#module("effect/Duration")
extern "js" fn ffi_duration_nanos(nanos : @ffi.Js) -> @ffi.Js = "nanos"

///|
#module("effect/Duration")
extern "js" fn ffi_duration_micros(micros : @ffi.Js) -> @ffi.Js = "micros"

///|
#module("effect/Duration")
extern "js" fn ffi_duration_to_micros(self_ : @ffi.Js) -> @ffi.Js = "toMicros"

///|
#module("effect/Duration")
extern "js" fn ffi_duration_to_weeks(self_ : @ffi.Js) -> @ffi.Js = "toWeeks"

///|
#module("effect/Duration")
extern "js" fn ffi_duration_to_nanos_unsafe(input : @ffi.Js) -> @ffi.Js = "toNanosUnsafe"

///|
#module("effect/Duration")
extern "js" fn ffi_duration_to_nanos(self_ : @ffi.Js) -> @ffi.Js = "toNanos"

///|
#module("effect/Duration")
extern "js" fn ffi_duration_to_hr_time(input : @ffi.Js) -> @ffi.Js = "toHrTime"

///|
#module("effect/Duration")
extern "js" fn ffi_duration_match_(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "match"

///|
#module("effect/Duration")
extern "js" fn ffi_duration_match_pair(
  self_ : @ffi.Js,
  that : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "matchPair"

///|
#module("effect/Duration")
extern "js" fn ffi_duration_order(self_ : @ffi.Js, that : @ffi.Js) -> @ffi.Js = "Order"

///|
#module("effect/Duration")
extern "js" fn ffi_duration_between(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "between"

///|
#module("effect/Duration")
extern "js" fn ffi_duration_equivalence(
  self_ : @ffi.Js,
  that : @ffi.Js,
) -> @ffi.Js = "Equivalence"

///|
#module("effect/Duration")
extern "js" fn ffi_duration_clamp(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "clamp"

///|
#module("effect/Duration")
extern "js" fn ffi_duration_divide(self_ : @ffi.Js, by : @ffi.Js) -> @ffi.Js = "divide"

///|
#module("effect/Duration")
extern "js" fn ffi_duration_divide_unsafe(
  self_ : @ffi.Js,
  by : @ffi.Js,
) -> @ffi.Js = "divideUnsafe"

///|
#module("effect/Duration")
extern "js" fn ffi_duration_is_less_than_or_equal_to(
  self_ : @ffi.Js,
  that : @ffi.Js,
) -> @ffi.Js = "isLessThanOrEqualTo"

///|
#module("effect/Duration")
extern "js" fn ffi_duration_is_greater_than(
  self_ : @ffi.Js,
  that : @ffi.Js,
) -> @ffi.Js = "isGreaterThan"

///|
#module("effect/Duration")
extern "js" fn ffi_duration_is_greater_than_or_equal_to(
  self_ : @ffi.Js,
  that : @ffi.Js,
) -> @ffi.Js = "isGreaterThanOrEqualTo"

///|
#module("effect/Duration")
extern "js" fn ffi_duration_equals(self_ : @ffi.Js, that : @ffi.Js) -> @ffi.Js = "equals"

///|
#module("effect/Duration")
extern "js" fn ffi_duration_parts(self_ : @ffi.Js) -> @ffi.Js = "parts"

///|
#module("effect/Effect")
extern "js" fn ffi_is_effect(u : @ffi.Js) -> @ffi.Js = "isEffect"

///|
#module("effect/Effect")
extern "js" fn ffi_partition(
  elements : @ffi.Js,
  f : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "partition"

///|
#module("effect/Effect")
extern "js" fn ffi_reduce(
  elements : @ffi.Js,
  zero : @ffi.Js,
  f : @ffi.Js,
) -> @ffi.Js = "reduce"

///|
#module("effect/Effect")
extern "js" fn ffi_validate(
  elements : @ffi.Js,
  f : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "validate"

///|
#module("effect/Effect")
extern "js" fn ffi_find_first(
  elements : @ffi.Js,
  predicate : @ffi.Js,
) -> @ffi.Js = "findFirst"

///|
#module("effect/Effect")
extern "js" fn ffi_find_first_filter(
  elements : @ffi.Js,
  filter : @ffi.Js,
) -> @ffi.Js = "findFirstFilter"

///|
#module("effect/Effect")
extern "js" fn ffi_head(self_ : @ffi.Js) -> @ffi.Js = "head"

///|
#module("effect/Effect")
extern "js" fn ffi_while_loop(options : @ffi.Js) -> @ffi.Js = "whileLoop"

///|
#module("effect/Effect")
extern "js" fn ffi_promise(evaluate : @ffi.Js) -> @ffi.Js = "promise"

///|
#module("effect/Effect")
extern "js" fn ffi_try_promise(options : @ffi.Js) -> @ffi.Js = "tryPromise"

///|
#module("effect/Effect")
extern "js" fn ffi_succeed_2(value : @ffi.Js) -> @ffi.Js = "succeed"

///|
#module("effect/Effect")
extern "js" fn ffi_succeed_some(value : @ffi.Js) -> @ffi.Js = "succeedSome"

///|
#module("effect/Effect")
extern "js" fn ffi_callback(register : @ffi.Js) -> @ffi.Js = "callback"

///|
#module("effect/Effect")
extern "js" fn ffi_bind_to(self_ : @ffi.Js, name : @ffi.Js) -> @ffi.Js = "bindTo"

///|
#module("effect/Effect")
extern "js" fn ffi_fail_sync(evaluate : @ffi.Js) -> @ffi.Js = "failSync"

///|
#module("effect/Effect")
extern "js" fn ffi_fail_cause_sync(evaluate : @ffi.Js) -> @ffi.Js = "failCauseSync"

///|
#module("effect/Effect")
extern "js" fn ffi_yield_now_with(priority : @ffi.Js) -> @ffi.Js = "yieldNowWith"

///|
#module("effect/Effect")
extern "js" fn ffi_with_fiber(evaluate : @ffi.Js) -> @ffi.Js = "withFiber"

///|
#module("effect/Effect")
extern "js" fn ffi_with_fiber_succeed(evaluate : @ffi.Js) -> @ffi.Js = "withFiberSucceed"

///|
#module("effect/Effect")
extern "js" fn ffi_transpose_option(self_ : @ffi.Js) -> @ffi.Js = "transposeOption"

///|
#module("effect/Effect")
extern "js" fn ffi_flatten(self_ : @ffi.Js) -> @ffi.Js = "flatten"

///|
#module("effect/Effect")
extern "js" fn ffi_as_some(self_ : @ffi.Js) -> @ffi.Js = "asSome"

///|
#module("effect/Effect")
extern "js" fn ffi_zip_with(
  self_ : @ffi.Js,
  that : @ffi.Js,
  f : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "zipWith"

///|
#module("effect/Effect")
extern "js" fn ffi_catch_reasons(
  self_ : @ffi.Js,
  error_tag : @ffi.Js,
  cases : @ffi.Js,
  or_else : @ffi.Js,
) -> @ffi.Js = "catchReasons"

///|
#module("effect/Effect")
extern "js" fn ffi_catch_filter(
  self_ : @ffi.Js,
  filter : @ffi.Js,
  f : @ffi.Js,
  or_else : @ffi.Js,
) -> @ffi.Js = "catchFilter"

///|
#module("effect/Effect")
extern "js" fn ffi_catch_cause_if(
  self_ : @ffi.Js,
  predicate : @ffi.Js,
  f : @ffi.Js,
) -> @ffi.Js = "catchCauseIf"

///|
#module("effect/Effect")
extern "js" fn ffi_catch_cause_filter(
  self_ : @ffi.Js,
  filter : @ffi.Js,
  f : @ffi.Js,
) -> @ffi.Js = "catchCauseFilter"

///|
#module("effect/Effect")
extern "js" fn ffi_map_both(self_ : @ffi.Js, options : @ffi.Js) -> @ffi.Js = "mapBoth"

///|
#module("effect/Effect")
extern "js" fn ffi_tap_cause_if(
  self_ : @ffi.Js,
  predicate : @ffi.Js,
  f : @ffi.Js,
) -> @ffi.Js = "tapCauseIf"

///|
#module("effect/Effect")
extern "js" fn ffi_tap_cause_filter(
  self_ : @ffi.Js,
  filter : @ffi.Js,
  f : @ffi.Js,
) -> @ffi.Js = "tapCauseFilter"

///|
#module("effect/Effect")
extern "js" fn ffi_eventually(self_ : @ffi.Js) -> @ffi.Js = "eventually"

///|
#module("effect/Effect")
extern "js" fn ffi_retry_or_else(
  self_ : @ffi.Js,
  policy : @ffi.Js,
  or_else : @ffi.Js,
) -> @ffi.Js = "retryOrElse"

///|
#module("effect/Effect")
extern "js" fn ffi_sandbox(self_ : @ffi.Js) -> @ffi.Js = "sandbox"

///|
#module("effect/Effect")
extern "js" fn ffi_ignore_(
  effect_or_options : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "ignore"

///|
#module("effect/Effect")
extern "js" fn ffi_with_execution_plan(
  effect : @ffi.Js,
  plan : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "withExecutionPlan"

///|
#module("effect/Effect")
extern "js" fn ffi_with_error_reporting(
  effect_or_options : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "withErrorReporting"

///|
#module("effect/Effect")
extern "js" fn ffi_first_success_of(effects : @ffi.Js) -> @ffi.Js = "firstSuccessOf"

///|
#module("effect/Effect")
extern "js" fn ffi_timeout_2(self_ : @ffi.Js, duration : @ffi.Js) -> @ffi.Js = "timeout"

///|
#module("effect/Effect")
extern "js" fn ffi_race_all_first(all : @ffi.Js, options : @ffi.Js) -> @ffi.Js = "raceAllFirst"

///|
#module("effect/Effect")
extern "js" fn ffi_race_first(
  self_ : @ffi.Js,
  that : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "raceFirst"

///|
#module("effect/Effect")
extern "js" fn ffi_filter(elements : @ffi.Js, refinement : @ffi.Js) -> @ffi.Js = "filter"

///|
#module("effect/Effect")
extern "js" fn ffi_filter_map(elements : @ffi.Js, filter : @ffi.Js) -> @ffi.Js = "filterMap"

///|
#module("effect/Effect")
extern "js" fn ffi_filter_map_effect(
  elements : @ffi.Js,
  filter : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "filterMapEffect"

///|
#module("effect/Effect")
extern "js" fn ffi_filter_or_else(
  self_ : @ffi.Js,
  refinement : @ffi.Js,
  or_else : @ffi.Js,
) -> @ffi.Js = "filterOrElse"

///|
#module("effect/Effect")
extern "js" fn ffi_filter_map_or_else(
  self_ : @ffi.Js,
  filter : @ffi.Js,
  or_else : @ffi.Js,
) -> @ffi.Js = "filterMapOrElse"

///|
#module("effect/Effect")
extern "js" fn ffi_filter_or_fail(
  self_ : @ffi.Js,
  refinement : @ffi.Js,
  or_fail_with : @ffi.Js,
) -> @ffi.Js = "filterOrFail"

///|
#module("effect/Effect")
extern "js" fn ffi_filter_map_or_fail(
  self_ : @ffi.Js,
  filter : @ffi.Js,
  or_fail_with : @ffi.Js,
) -> @ffi.Js = "filterMapOrFail"

///|
#module("effect/Effect")
extern "js" fn ffi_match_eager(self_ : @ffi.Js, options : @ffi.Js) -> @ffi.Js = "matchEager"

///|
#module("effect/Effect")
extern "js" fn ffi_match_cause_eager(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "matchCauseEager"

///|
#module("effect/Effect")
extern "js" fn ffi_match_cause_effect_eager(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "matchCauseEffectEager"

///|
#module("effect/Effect")
extern "js" fn ffi_is_failure(self_ : @ffi.Js) -> @ffi.Js = "isFailure"

///|
#module("effect/Effect")
extern "js" fn ffi_is_success(self_ : @ffi.Js) -> @ffi.Js = "isSuccess"

///|
#module("effect/Effect")
extern "js" fn ffi_context() -> @ffi.Js = "context"

///|
#module("effect/Effect")
extern "js" fn ffi_context_with(f : @ffi.Js) -> @ffi.Js = "contextWith"

///|
#module("effect/Effect")
extern "js" fn ffi_provide_context(
  self_ : @ffi.Js,
  context : @ffi.Js,
) -> @ffi.Js = "provideContext"

///|
#module("effect/Effect")
extern "js" fn ffi_set_context(self_ : @ffi.Js, context : @ffi.Js) -> @ffi.Js = "setContext"

///|
#module("effect/Effect")
extern "js" fn ffi_service_option(key : @ffi.Js) -> @ffi.Js = "serviceOption"

///|
#module("effect/Effect")
extern "js" fn ffi_update_context(self_ : @ffi.Js, f : @ffi.Js) -> @ffi.Js = "updateContext"

///|
#module("effect/Effect")
extern "js" fn ffi_update_service(
  self_ : @ffi.Js,
  service : @ffi.Js,
  f : @ffi.Js,
) -> @ffi.Js = "updateService"

///|
#module("effect/Effect")
extern "js" fn ffi_update_service_scoped(
  service : @ffi.Js,
  f : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "updateServiceScoped"

///|
#module("effect/Effect")
extern "js" fn ffi_provide_service_effect(
  self_ : @ffi.Js,
  service : @ffi.Js,
  acquire : @ffi.Js,
) -> @ffi.Js = "provideServiceEffect"

///|
#module("effect/Effect")
extern "js" fn ffi_scoped_2(self_ : @ffi.Js) -> @ffi.Js = "scoped"

///|
#module("effect/Effect")
extern "js" fn ffi_scoped_with(f : @ffi.Js) -> @ffi.Js = "scopedWith"

///|
#module("effect/Effect")
extern "js" fn ffi_acquire_disposable(acquire : @ffi.Js) -> @ffi.Js = "acquireDisposable"

///|
#module("effect/Effect")
extern "js" fn ffi_acquire_use_release(
  acquire : @ffi.Js,
  use_ : @ffi.Js,
  release : @ffi.Js,
) -> @ffi.Js = "acquireUseRelease"

///|
#module("effect/Effect")
extern "js" fn ffi_add_finalizer_2(finalizer : @ffi.Js) -> @ffi.Js = "addFinalizer"

///|
#module("effect/Effect")
extern "js" fn ffi_on_error(self_ : @ffi.Js, cleanup : @ffi.Js) -> @ffi.Js = "onError"

///|
#module("effect/Effect")
extern "js" fn ffi_on_error_if(
  self_ : @ffi.Js,
  predicate : @ffi.Js,
  f : @ffi.Js,
) -> @ffi.Js = "onErrorIf"

///|
#module("effect/Effect")
extern "js" fn ffi_on_error_filter(
  self_ : @ffi.Js,
  filter : @ffi.Js,
  f : @ffi.Js,
) -> @ffi.Js = "onErrorFilter"

///|
#module("effect/Effect")
extern "js" fn ffi_on_exit_primitive(
  self_ : @ffi.Js,
  f : @ffi.Js,
  interruptible : @ffi.Js,
) -> @ffi.Js = "onExitPrimitive"

///|
#module("effect/Effect")
extern "js" fn ffi_on_exit(self_ : @ffi.Js, f : @ffi.Js) -> @ffi.Js = "onExit"

///|
#module("effect/Effect")
extern "js" fn ffi_on_exit_if(
  self_ : @ffi.Js,
  predicate : @ffi.Js,
  f : @ffi.Js,
) -> @ffi.Js = "onExitIf"

///|
#module("effect/Effect")
extern "js" fn ffi_on_exit_filter(
  self_ : @ffi.Js,
  filter : @ffi.Js,
  f : @ffi.Js,
) -> @ffi.Js = "onExitFilter"

///|
#module("effect/Effect")
extern "js" fn ffi_cached(self_ : @ffi.Js) -> @ffi.Js = "cached"

///|
#module("effect/Effect")
extern "js" fn ffi_cached_with_ttl(
  self_ : @ffi.Js,
  time_to_live : @ffi.Js,
) -> @ffi.Js = "cachedWithTTL"

///|
#module("effect/Effect")
extern "js" fn ffi_cached_invalidate_with_ttl(
  self_ : @ffi.Js,
  time_to_live : @ffi.Js,
) -> @ffi.Js = "cachedInvalidateWithTTL"

///|
#module("effect/Effect")
extern "js" fn ffi_interruptible(self_ : @ffi.Js) -> @ffi.Js = "interruptible"

///|
#module("effect/Effect")
extern "js" fn ffi_uninterruptible(self_ : @ffi.Js) -> @ffi.Js = "uninterruptible"

///|
#module("effect/Effect")
extern "js" fn ffi_uninterruptible_mask(f : @ffi.Js) -> @ffi.Js = "uninterruptibleMask"

///|
#module("effect/Effect")
extern "js" fn ffi_interruptible_mask(f : @ffi.Js) -> @ffi.Js = "interruptibleMask"

///|
#module("effect/Effect")
extern "js" fn ffi_repeat_or_else(
  self_ : @ffi.Js,
  schedule : @ffi.Js,
  or_else : @ffi.Js,
) -> @ffi.Js = "repeatOrElse"

///|
#module("effect/Effect")
extern "js" fn ffi_replicate(self_ : @ffi.Js, n : @ffi.Js) -> @ffi.Js = "replicate"

///|
#module("effect/Effect")
extern "js" fn ffi_replicate_effect(
  self_ : @ffi.Js,
  n : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "replicateEffect"

///|
#module("effect/Effect")
extern "js" fn ffi_schedule(self_ : @ffi.Js, schedule : @ffi.Js) -> @ffi.Js = "schedule"

///|
#module("effect/Effect")
extern "js" fn ffi_schedule_from(
  self_ : @ffi.Js,
  initial : @ffi.Js,
  schedule : @ffi.Js,
) -> @ffi.Js = "scheduleFrom"

///|
#module("effect/Effect")
extern "js" fn ffi_with_tracer(effect : @ffi.Js, value : @ffi.Js) -> @ffi.Js = "withTracer"

///|
#module("effect/Effect")
extern "js" fn ffi_with_tracer_enabled(
  effect : @ffi.Js,
  enabled : @ffi.Js,
) -> @ffi.Js = "withTracerEnabled"

///|
#module("effect/Effect")
extern "js" fn ffi_with_tracer_timing(
  effect : @ffi.Js,
  enabled : @ffi.Js,
) -> @ffi.Js = "withTracerTiming"

///|
#module("effect/Effect")
extern "js" fn ffi_annotate_spans(
  effect : @ffi.Js,
  key : @ffi.Js,
  value : @ffi.Js,
) -> @ffi.Js = "annotateSpans"

///|
#module("effect/Effect")
extern "js" fn ffi_annotate_current_span(
  key : @ffi.Js,
  value : @ffi.Js,
) -> @ffi.Js = "annotateCurrentSpan"

///|
#module("effect/Effect")
extern "js" fn ffi_link_spans(
  self_ : @ffi.Js,
  span : @ffi.Js,
  attributes : @ffi.Js,
) -> @ffi.Js = "linkSpans"

///|
#module("effect/Effect")
extern "js" fn ffi_make_span(name : @ffi.Js, options : @ffi.Js) -> @ffi.Js = "makeSpan"

///|
#module("effect/Effect")
extern "js" fn ffi_make_span_scoped(
  name : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "makeSpanScoped"

///|
#module("effect/Effect")
extern "js" fn ffi_use_span(name : @ffi.Js, evaluate : @ffi.Js) -> @ffi.Js = "useSpan"

///|
#module("effect/Effect")
extern "js" fn ffi_with_span(
  self_ : @ffi.Js,
  name : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "withSpan"

///|
#module("effect/Effect")
extern "js" fn ffi_with_span_scoped(
  self_ : @ffi.Js,
  name : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "withSpanScoped"

///|
#module("effect/Effect")
extern "js" fn ffi_with_parent_span(
  self_ : @ffi.Js,
  value : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "withParentSpan"

///|
#module("effect/Effect")
extern "js" fn ffi_request(self_ : @ffi.Js, resolver : @ffi.Js) -> @ffi.Js = "request"

///|
#module("effect/Effect")
extern "js" fn ffi_request_unsafe(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "requestUnsafe"

///|
#module("effect/Effect")
extern "js" fn ffi_fork_in(
  self_ : @ffi.Js,
  scope : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "forkIn"

///|
#module("effect/Effect")
extern "js" fn ffi_fork_scoped(
  effect_or_options : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "forkScoped"

///|
#module("effect/Effect")
extern "js" fn ffi_fork_detach(
  effect_or_options : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "forkDetach"

///|
#module("effect/Effect")
extern "js" fn ffi_await_all_children(self_ : @ffi.Js) -> @ffi.Js = "awaitAllChildren"

///|
#module("effect/Effect")
extern "js" fn ffi_run_fork_with(context : @ffi.Js) -> @ffi.Js = "runForkWith"

///|
#module("effect/Effect")
extern "js" fn ffi_run_callback_with(context : @ffi.Js) -> @ffi.Js = "runCallbackWith"

///|
#module("effect/Effect")
extern "js" fn ffi_run_callback(effect : @ffi.Js, options : @ffi.Js) -> @ffi.Js = "runCallback"

///|
#module("effect/Effect")
extern "js" fn ffi_run_promise(effect : @ffi.Js, options : @ffi.Js) -> @ffi.Js = "runPromise"

///|
#module("effect/Effect")
extern "js" fn ffi_run_promise_with(context : @ffi.Js) -> @ffi.Js = "runPromiseWith"

///|
#module("effect/Effect")
extern "js" fn ffi_run_promise_exit(
  effect : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "runPromiseExit"

///|
#module("effect/Effect")
extern "js" fn ffi_run_promise_exit_with(context : @ffi.Js) -> @ffi.Js = "runPromiseExitWith"

///|
#module("effect/Effect")
extern "js" fn ffi_run_sync_with(context : @ffi.Js) -> @ffi.Js = "runSyncWith"

///|
#module("effect/Effect")
extern "js" fn ffi_run_sync_exit_with(context : @ffi.Js) -> @ffi.Js = "runSyncExitWith"

///|
#module("effect/Effect")
extern "js" fn ffi_fn_(
  options : @ffi.Js,
  body : @ffi.Js,
  a : @ffi.Js,
  b : @ffi.Js,
  c : @ffi.Js,
  d : @ffi.Js,
  e : @ffi.Js,
  f : @ffi.Js,
  g : @ffi.Js,
  h : @ffi.Js,
  i : @ffi.Js,
  j : @ffi.Js,
  k : @ffi.Js,
  l : @ffi.Js,
  m : @ffi.Js,
  n : @ffi.Js,
  o : @ffi.Js,
  p : @ffi.Js,
  q : @ffi.Js,
  r : @ffi.Js,
  s : @ffi.Js,
  t : @ffi.Js,
) -> @ffi.Js = "fn"

///|
#module("effect/Effect")
extern "js" fn ffi_fn_untraced(
  options : @ffi.Js,
  body : @ffi.Js,
  a : @ffi.Js,
  b : @ffi.Js,
  c : @ffi.Js,
  d : @ffi.Js,
  e : @ffi.Js,
  f : @ffi.Js,
  g : @ffi.Js,
  h : @ffi.Js,
  i : @ffi.Js,
  j : @ffi.Js,
  k : @ffi.Js,
  l : @ffi.Js,
  m : @ffi.Js,
  n : @ffi.Js,
  o : @ffi.Js,
  p : @ffi.Js,
  q : @ffi.Js,
  r : @ffi.Js,
  s : @ffi.Js,
  t : @ffi.Js,
) -> @ffi.Js = "fnUntraced"

///|
#module("effect/Effect")
extern "js" fn ffi_clock_with(f : @ffi.Js) -> @ffi.Js = "clockWith"

///|
#module("effect/Effect")
extern "js" fn ffi_log_with_level(level : @ffi.Js) -> @ffi.Js = "logWithLevel"

///|
#module("effect/Effect")
extern "js" fn ffi_with_logger(effect : @ffi.Js, logger : @ffi.Js) -> @ffi.Js = "withLogger"

///|
#module("effect/Effect")
extern "js" fn ffi_annotate_logs(
  effect : @ffi.Js,
  key : @ffi.Js,
  value : @ffi.Js,
) -> @ffi.Js = "annotateLogs"

///|
#module("effect/Effect")
extern "js" fn ffi_annotate_logs_scoped(
  key : @ffi.Js,
  value : @ffi.Js,
) -> @ffi.Js = "annotateLogsScoped"

///|
#module("effect/Effect")
extern "js" fn ffi_with_log_span(effect : @ffi.Js, label : @ffi.Js) -> @ffi.Js = "withLogSpan"

///|
#module("effect/Effect")
extern "js" fn ffi_track(
  self_ : @ffi.Js,
  metric : @ffi.Js,
  f : @ffi.Js,
) -> @ffi.Js = "track"

///|
#module("effect/Effect")
extern "js" fn ffi_track_successes(
  self_ : @ffi.Js,
  metric : @ffi.Js,
  f : @ffi.Js,
) -> @ffi.Js = "trackSuccesses"

///|
#module("effect/Effect")
extern "js" fn ffi_track_errors(
  self_ : @ffi.Js,
  metric : @ffi.Js,
  f : @ffi.Js,
) -> @ffi.Js = "trackErrors"

///|
#module("effect/Effect")
extern "js" fn ffi_track_defects(
  self_ : @ffi.Js,
  metric : @ffi.Js,
  f : @ffi.Js,
) -> @ffi.Js = "trackDefects"

///|
#module("effect/Effect")
extern "js" fn ffi_track_duration(
  self_ : @ffi.Js,
  metric : @ffi.Js,
  f : @ffi.Js,
) -> @ffi.Js = "trackDuration"

///|
#module("effect/Effect")
extern "js" fn ffi_effectify(
  fn_ : @ffi.Js,
  on_error : @ffi.Js,
  on_sync_error : @ffi.Js,
) -> @ffi.Js = "effectify"

///|
#module("effect/Effect")
extern "js" fn ffi_satisfies_success_type() -> @ffi.Js = "satisfiesSuccessType"

///|
#module("effect/Effect")
extern "js" fn ffi_satisfies_error_type() -> @ffi.Js = "satisfiesErrorType"

///|
#module("effect/Effect")
extern "js" fn ffi_satisfies_services_type() -> @ffi.Js = "satisfiesServicesType"

///|
#module("effect/Effect")
extern "js" fn ffi_map_eager(self_ : @ffi.Js, f : @ffi.Js) -> @ffi.Js = "mapEager"

///|
#module("effect/Effect")
extern "js" fn ffi_map_error_eager(self_ : @ffi.Js, f : @ffi.Js) -> @ffi.Js = "mapErrorEager"

///|
#module("effect/Effect")
extern "js" fn ffi_map_both_eager(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "mapBothEager"

///|
#module("effect/Effect")
extern "js" fn ffi_flat_map_eager(self_ : @ffi.Js, f : @ffi.Js) -> @ffi.Js = "flatMapEager"

///|
#module("effect/Effect")
extern "js" fn ffi_catch_eager(self_ : @ffi.Js, f : @ffi.Js) -> @ffi.Js = "catchEager"

///|
#module("effect/Effect")
extern "js" fn ffi_fn_untraced_eager(
  options : @ffi.Js,
  body : @ffi.Js,
  a : @ffi.Js,
  b : @ffi.Js,
  c : @ffi.Js,
  d : @ffi.Js,
  e : @ffi.Js,
  f : @ffi.Js,
  g : @ffi.Js,
  h : @ffi.Js,
  i : @ffi.Js,
  j : @ffi.Js,
  k : @ffi.Js,
  l : @ffi.Js,
  m : @ffi.Js,
  n : @ffi.Js,
  o : @ffi.Js,
  p : @ffi.Js,
  q : @ffi.Js,
  r : @ffi.Js,
  s : @ffi.Js,
  t : @ffi.Js,
) -> @ffi.Js = "fnUntracedEager"

///|
#module("effect/Effect")
extern "js" fn ffi_let_(
  self_ : @ffi.Js,
  name : @ffi.Js,
  f : @ffi.Js,
) -> @ffi.Js = "let"

///|
#module("effect/ExecutionPlan")
extern "js" fn ffi_execution_plan_is_execution_plan(u : @ffi.Js) -> @ffi.Js = "isExecutionPlan"

///|
#module("effect/Exit")
extern "js" fn ffi_exit_is_exit(u : @ffi.Js) -> @ffi.Js = "isExit"

///|
#module("effect/Exit")
extern "js" fn ffi_exit_interrupt(fiber_id : @ffi.Js) -> @ffi.Js = "interrupt"

///|
#module("effect/Exit")
extern "js" fn ffi_exit_has_fails(self_ : @ffi.Js) -> @ffi.Js = "hasFails"

///|
#module("effect/Exit")
extern "js" fn ffi_exit_has_dies(self_ : @ffi.Js) -> @ffi.Js = "hasDies"

///|
#module("effect/Exit")
extern "js" fn ffi_exit_has_interrupts(self_ : @ffi.Js) -> @ffi.Js = "hasInterrupts"

///|
#module("effect/Exit")
extern "js" fn ffi_exit_filter_success(self_ : @ffi.Js) -> @ffi.Js = "filterSuccess"

///|
#module("effect/Exit")
extern "js" fn ffi_exit_filter_value(self_ : @ffi.Js) -> @ffi.Js = "filterValue"

///|
#module("effect/Exit")
extern "js" fn ffi_exit_filter_failure(self_ : @ffi.Js) -> @ffi.Js = "filterFailure"

///|
#module("effect/Exit")
extern "js" fn ffi_exit_filter_cause(self_ : @ffi.Js) -> @ffi.Js = "filterCause"

///|
#module("effect/Exit")
extern "js" fn ffi_exit_find_error(input : @ffi.Js) -> @ffi.Js = "findError"

///|
#module("effect/Exit")
extern "js" fn ffi_exit_find_defect(input : @ffi.Js) -> @ffi.Js = "findDefect"

///|
#module("effect/Exit")
extern "js" fn ffi_exit_map_both(self_ : @ffi.Js, options : @ffi.Js) -> @ffi.Js = "mapBoth"

///|
#module("effect/Exit")
extern "js" fn ffi_exit_as_void(self_ : @ffi.Js) -> @ffi.Js = "asVoid"

///|
#module("effect/Exit")
extern "js" fn ffi_exit_as_void_all(exits : @ffi.Js) -> @ffi.Js = "asVoidAll"

///|
#module("effect/Exit")
extern "js" fn ffi_exit_get_success(self_ : @ffi.Js) -> @ffi.Js = "getSuccess"

///|
#module("effect/Exit")
extern "js" fn ffi_exit_get_cause(self_ : @ffi.Js) -> @ffi.Js = "getCause"

///|
#module("effect/Exit")
extern "js" fn ffi_exit_find_error_option(self_ : @ffi.Js) -> @ffi.Js = "findErrorOption"

///|
#module("effect/Fiber")
extern "js" fn ffi_fiber_await_all(self_ : @ffi.Js) -> @ffi.Js = "awaitAll"

///|
#module("effect/Fiber")
extern "js" fn ffi_fiber_join_all(self_ : @ffi.Js) -> @ffi.Js = "joinAll"

///|
#module("effect/Fiber")
extern "js" fn ffi_fiber_interrupt_as(
  self_ : @ffi.Js,
  fiber_id : @ffi.Js,
  annotations : @ffi.Js,
) -> @ffi.Js = "interruptAs"

///|
#module("effect/Fiber")
extern "js" fn ffi_fiber_interrupt_all(fibers : @ffi.Js) -> @ffi.Js = "interruptAll"

///|
#module("effect/Fiber")
extern "js" fn ffi_fiber_interrupt_all_as(
  fibers : @ffi.Js,
  fiber_id : @ffi.Js,
) -> @ffi.Js = "interruptAllAs"

///|
#module("effect/Fiber")
extern "js" fn ffi_fiber_is_fiber(u : @ffi.Js) -> @ffi.Js = "isFiber"

///|
#module("effect/Fiber")
extern "js" fn ffi_fiber_get_current() -> @ffi.Js = "getCurrent"

///|
#module("effect/Fiber")
extern "js" fn ffi_fiber_run_in(self_ : @ffi.Js, scope : @ffi.Js) -> @ffi.Js = "runIn"

///|
#module("effect/Fiber")
extern "js" fn ffi_fiber_await_(self_ : @ffi.Js) -> @ffi.Js = "await"

///|
#module("effect/FiberHandle")
extern "js" fn ffi_fiber_handle_is_fiber_handle(u : @ffi.Js) -> @ffi.Js = "isFiberHandle"

///|
#module("effect/FiberHandle")
extern "js" fn ffi_fiber_handle_make() -> @ffi.Js = "make"

///|
#module("effect/FiberHandle")
extern "js" fn ffi_fiber_handle_make_runtime() -> @ffi.Js = "makeRuntime"

///|
#module("effect/FiberHandle")
extern "js" fn ffi_fiber_handle_make_runtime_promise() -> @ffi.Js = "makeRuntimePromise"

///|
#module("effect/FiberHandle")
extern "js" fn ffi_fiber_handle_set_unsafe(
  self_ : @ffi.Js,
  fiber : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "setUnsafe"

///|
#module("effect/FiberHandle")
extern "js" fn ffi_fiber_handle_set(
  self_ : @ffi.Js,
  fiber : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "set"

///|
#module("effect/FiberHandle")
extern "js" fn ffi_fiber_handle_get_unsafe(self_ : @ffi.Js) -> @ffi.Js = "getUnsafe"

///|
#module("effect/FiberHandle")
extern "js" fn ffi_fiber_handle_get(self_ : @ffi.Js) -> @ffi.Js = "get"

///|
#module("effect/FiberHandle")
extern "js" fn ffi_fiber_handle_clear(self_ : @ffi.Js) -> @ffi.Js = "clear"

///|
#module("effect/FiberHandle")
extern "js" fn ffi_fiber_handle_run(
  self_ : @ffi.Js,
  effect : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "run"

///|
#module("effect/FiberHandle")
extern "js" fn ffi_fiber_handle_runtime(self_ : @ffi.Js) -> @ffi.Js = "runtime"

///|
#module("effect/FiberHandle")
extern "js" fn ffi_fiber_handle_runtime_promise(self_ : @ffi.Js) -> @ffi.Js = "runtimePromise"

///|
#module("effect/FiberHandle")
extern "js" fn ffi_fiber_handle_join(self_ : @ffi.Js) -> @ffi.Js = "join"

///|
#module("effect/FiberHandle")
extern "js" fn ffi_fiber_handle_await_empty(self_ : @ffi.Js) -> @ffi.Js = "awaitEmpty"

///|
#module("effect/Layer")
extern "js" fn ffi_layer_is_layer(u : @ffi.Js) -> @ffi.Js = "isLayer"

///|
#module("effect/Layer")
extern "js" fn ffi_layer_from_build(build : @ffi.Js) -> @ffi.Js = "fromBuild"

///|
#module("effect/Layer")
extern "js" fn ffi_layer_from_build_memo(build : @ffi.Js) -> @ffi.Js = "fromBuildMemo"

///|
#module("effect/Layer")
extern "js" fn ffi_layer_fork_memo_map_unsafe(parent : @ffi.Js) -> @ffi.Js = "forkMemoMapUnsafe"

///|
extern "js" fn ffi_svc_current_memo_map_get(
  self_ : @ffi.Js,
  layer : @ffi.Js,
  scope : @ffi.Js,
) -> @ffi.Js =
  #| (self_, layer, scope) => self_.get(layer, scope)

///|
extern "js" fn ffi_svc_current_memo_map_get_or_else_memoize(
  self_ : @ffi.Js,
  layer : @ffi.Js,
  scope : @ffi.Js,
  build : @ffi.Js,
) -> @ffi.Js =
  #| (self_, layer, scope, build) => self_.getOrElseMemoize(layer, scope, build)

///|
#module("effect/Layer")
extern "js" fn ffi_layer_build(self_ : @ffi.Js) -> @ffi.Js = "build"

///|
#module("effect/Layer")
extern "js" fn ffi_layer_build_with_scope(
  self_ : @ffi.Js,
  scope : @ffi.Js,
) -> @ffi.Js = "buildWithScope"

///|
#module("effect/Layer")
extern "js" fn ffi_layer_succeed_context(context : @ffi.Js) -> @ffi.Js = "succeedContext"

///|
#module("effect/Layer")
extern "js" fn ffi_layer_sync_context(evaluate : @ffi.Js) -> @ffi.Js = "syncContext"

///|
#module("effect/Layer")
extern "js" fn ffi_layer_effect_context(effect : @ffi.Js) -> @ffi.Js = "effectContext"

///|
#module("effect/Layer")
extern "js" fn ffi_layer_suspend(evaluate : @ffi.Js) -> @ffi.Js = "suspend"

///|
#module("effect/Layer")
extern "js" fn ffi_layer_merge(self_ : @ffi.Js, that : @ffi.Js) -> @ffi.Js = "merge"

///|
#module("effect/Layer")
extern "js" fn ffi_layer_flat_map(self_ : @ffi.Js, f : @ffi.Js) -> @ffi.Js = "flatMap"

///|
#module("effect/Layer")
extern "js" fn ffi_layer_update_service(
  layer : @ffi.Js,
  service : @ffi.Js,
  f : @ffi.Js,
) -> @ffi.Js = "updateService"

///|
#module("effect/Layer")
extern "js" fn ffi_layer_satisfies_success_type() -> @ffi.Js = "satisfiesSuccessType"

///|
#module("effect/Layer")
extern "js" fn ffi_layer_satisfies_error_type() -> @ffi.Js = "satisfiesErrorType"

///|
#module("effect/Layer")
extern "js" fn ffi_layer_satisfies_services_type() -> @ffi.Js = "satisfiesServicesType"

///|
#module("effect/Layer")
extern "js" fn ffi_layer_span(name : @ffi.Js, options : @ffi.Js) -> @ffi.Js = "span"

///|
#module("effect/Layer")
extern "js" fn ffi_layer_parent_span(span : @ffi.Js) -> @ffi.Js = "parentSpan"

///|
#module("effect/Layer")
extern "js" fn ffi_layer_with_span(
  self_ : @ffi.Js,
  name : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "withSpan"

///|
#module("effect/Layer")
extern "js" fn ffi_layer_with_parent_span(
  self_ : @ffi.Js,
  span : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "withParentSpan"

///|
#module("effect/LayerMap")
extern "js" fn ffi_layer_map_make(
  lookup : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "make"

///|
#module("effect/LayerMap")
extern "js" fn ffi_layer_map_from_record(
  layers : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "fromRecord"

///|
#module("effect/LayerMap")
extern "js" fn ffi_layer_map_service() -> @ffi.Js = "Service"

///|
#module("effect/LayerRef")
extern "js" fn ffi_layer_ref_make(
  layer : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "make"

///|
#module("effect/LayerRef")
extern "js" fn ffi_layer_ref_service() -> @ffi.Js = "Service"

///|
#module("effect/ManagedRuntime")
extern "js" fn ffi_managed_runtime_is_managed_runtime(
  input : @ffi.Js,
) -> @ffi.Js = "isManagedRuntime"

///|
#module("effect/RcMap")
extern "js" fn ffi_rc_map_make(options : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/RcMap")
extern "js" fn ffi_rc_map_get(self_ : @ffi.Js, key : @ffi.Js) -> @ffi.Js = "get"

///|
#module("effect/RcMap")
extern "js" fn ffi_rc_map_get_option(self_ : @ffi.Js, key : @ffi.Js) -> @ffi.Js = "getOption"

///|
#module("effect/RcMap")
extern "js" fn ffi_rc_map_keys(self_ : @ffi.Js) -> @ffi.Js = "keys"

///|
#module("effect/RcMap")
extern "js" fn ffi_rc_map_invalidate(self_ : @ffi.Js, key : @ffi.Js) -> @ffi.Js = "invalidate"

///|
#module("effect/RcMap")
extern "js" fn ffi_rc_map_has(self_ : @ffi.Js, key : @ffi.Js) -> @ffi.Js = "has"

///|
#module("effect/RcMap")
extern "js" fn ffi_rc_map_touch(self_ : @ffi.Js, key : @ffi.Js) -> @ffi.Js = "touch"

///|
#module("effect/RcRef")
extern "js" fn ffi_rc_ref_make(options : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/RcRef")
extern "js" fn ffi_rc_ref_get(self_ : @ffi.Js) -> @ffi.Js = "get"

///|
#module("effect/RcRef")
extern "js" fn ffi_rc_ref_invalidate(self_ : @ffi.Js) -> @ffi.Js = "invalidate"

///|
#module("effect/Request")
extern "js" fn ffi_request_is_request(u : @ffi.Js) -> @ffi.Js = "isRequest"

///|
#module("effect/Request")
extern "js" fn ffi_request_of() -> @ffi.Js = "of"

///|
#module("effect/Request")
extern "js" fn ffi_request_tagged(tag : @ffi.Js) -> @ffi.Js = "tagged"

///|
#module("effect/Request")
extern "js" fn ffi_request_tagged_class(tag : @ffi.Js) -> @ffi.Js = "TaggedClass"

///|
#module("effect/Request")
extern "js" fn ffi_request_complete(
  self_ : @ffi.Js,
  result : @ffi.Js,
) -> @ffi.Js = "complete"

///|
#module("effect/Request")
extern "js" fn ffi_request_complete_effect(
  self_ : @ffi.Js,
  effect : @ffi.Js,
) -> @ffi.Js = "completeEffect"

///|
#module("effect/Request")
extern "js" fn ffi_request_fail(self_ : @ffi.Js, error : @ffi.Js) -> @ffi.Js = "fail"

///|
#module("effect/Request")
extern "js" fn ffi_request_fail_cause(
  self_ : @ffi.Js,
  cause : @ffi.Js,
) -> @ffi.Js = "failCause"

///|
#module("effect/Request")
extern "js" fn ffi_request_succeed(self_ : @ffi.Js, value : @ffi.Js) -> @ffi.Js = "succeed"

///|
#module("effect/Request")
extern "js" fn ffi_request_make_entry(options : @ffi.Js) -> @ffi.Js = "makeEntry"

///|
#module("effect/RequestResolver")
extern "js" fn ffi_request_resolver_is_request_resolver(u : @ffi.Js) -> @ffi.Js = "isRequestResolver"

///|
#module("effect/RequestResolver")
extern "js" fn ffi_request_resolver_make_with(options : @ffi.Js) -> @ffi.Js = "makeWith"

///|
#module("effect/RequestResolver")
extern "js" fn ffi_request_resolver_make(run_all : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/RequestResolver")
extern "js" fn ffi_request_resolver_make_grouped(options : @ffi.Js) -> @ffi.Js = "makeGrouped"

///|
#module("effect/RequestResolver")
extern "js" fn ffi_request_resolver_from_function(f : @ffi.Js) -> @ffi.Js = "fromFunction"

///|
#module("effect/RequestResolver")
extern "js" fn ffi_request_resolver_from_function_batched(
  f : @ffi.Js,
) -> @ffi.Js = "fromFunctionBatched"

///|
#module("effect/RequestResolver")
extern "js" fn ffi_request_resolver_from_effect(f : @ffi.Js) -> @ffi.Js = "fromEffect"

///|
#module("effect/RequestResolver")
extern "js" fn ffi_request_resolver_from_effect_tagged() -> @ffi.Js = "fromEffectTagged"

///|
#module("effect/RequestResolver")
extern "js" fn ffi_request_resolver_set_delay_effect(
  self_ : @ffi.Js,
  delay : @ffi.Js,
) -> @ffi.Js = "setDelayEffect"

///|
#module("effect/RequestResolver")
extern "js" fn ffi_request_resolver_set_delay(
  self_ : @ffi.Js,
  duration : @ffi.Js,
) -> @ffi.Js = "setDelay"

///|
#module("effect/RequestResolver")
extern "js" fn ffi_request_resolver_around(
  self_ : @ffi.Js,
  before : @ffi.Js,
  after : @ffi.Js,
) -> @ffi.Js = "around"

///|
#module("effect/RequestResolver")
extern "js" fn ffi_request_resolver_batch_n(
  self_ : @ffi.Js,
  n : @ffi.Js,
) -> @ffi.Js = "batchN"

///|
#module("effect/RequestResolver")
extern "js" fn ffi_request_resolver_grouped(
  self_ : @ffi.Js,
  f : @ffi.Js,
) -> @ffi.Js = "grouped"

///|
#module("effect/RequestResolver")
extern "js" fn ffi_request_resolver_race(
  self_ : @ffi.Js,
  that : @ffi.Js,
) -> @ffi.Js = "race"

///|
#module("effect/RequestResolver")
extern "js" fn ffi_request_resolver_with_span(
  self_ : @ffi.Js,
  name : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "withSpan"

///|
#module("effect/RequestResolver")
extern "js" fn ffi_request_resolver_as_cache(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "asCache"

///|
#module("effect/RequestResolver")
extern "js" fn ffi_request_resolver_with_cache(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "withCache"

///|
#module("effect/RequestResolver")
extern "js" fn ffi_request_resolver_persisted(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "persisted"

///|
#module("effect/Resource")
extern "js" fn ffi_resource_is_resource(u : @ffi.Js) -> @ffi.Js = "isResource"

///|
#module("effect/Resource")
extern "js" fn ffi_resource_manual(acquire : @ffi.Js) -> @ffi.Js = "manual"

///|
#module("effect/Resource")
extern "js" fn ffi_resource_auto(
  acquire : @ffi.Js,
  policy : @ffi.Js,
) -> @ffi.Js = "auto"

///|
#module("effect/Resource")
extern "js" fn ffi_resource_get(self_ : @ffi.Js) -> @ffi.Js = "get"

///|
#module("effect/Resource")
extern "js" fn ffi_resource_refresh(self_ : @ffi.Js) -> @ffi.Js = "refresh"

///|
extern "js" fn ffi_svc_interrupt_exit_code_to_string(
  self_ : @ffi.Js,
  radix : @ffi.Js,
) -> @ffi.Js =
  #| (self_, radix) => self_.toString(radix)

///|
extern "js" fn ffi_svc_interrupt_exit_code_to_fixed(
  self_ : @ffi.Js,
  fraction_digits : @ffi.Js,
) -> @ffi.Js =
  #| (self_, fractionDigits) => self_.toFixed(fractionDigits)

///|
extern "js" fn ffi_svc_interrupt_exit_code_to_exponential(
  self_ : @ffi.Js,
  fraction_digits : @ffi.Js,
) -> @ffi.Js =
  #| (self_, fractionDigits) => self_.toExponential(fractionDigits)

///|
extern "js" fn ffi_svc_interrupt_exit_code_to_precision(
  self_ : @ffi.Js,
  precision : @ffi.Js,
) -> @ffi.Js =
  #| (self_, precision) => self_.toPrecision(precision)

///|
extern "js" fn ffi_svc_interrupt_exit_code_value_of(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.valueOf()

///|
extern "js" fn ffi_svc_interrupt_exit_code_to_locale_string(
  self_ : @ffi.Js,
  locales : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, locales, options) => self_.toLocaleString(locales, options)

///|
#module("effect/Runtime")
extern "js" fn ffi_runtime_default_teardown(
  exit : @ffi.Js,
  on_exit : @ffi.Js,
) -> @ffi.Js = "defaultTeardown"

///|
#module("effect/Runtime")
extern "js" fn ffi_runtime_make_run_main(f : @ffi.Js) -> @ffi.Js = "makeRunMain"

///|
#module("effect/Runtime")
extern "js" fn ffi_runtime_get_error_exit_code(u : @ffi.Js) -> @ffi.Js = "getErrorExitCode"

///|
#module("effect/Runtime")
extern "js" fn ffi_runtime_get_error_reported(u : @ffi.Js) -> @ffi.Js = "getErrorReported"

///|
#module("effect/Scope")
extern "js" fn ffi_scope_make(finalizer_strategy : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/Scope")
extern "js" fn ffi_scope_make_unsafe(finalizer_strategy : @ffi.Js) -> @ffi.Js = "makeUnsafe"

///|
#module("effect/Scope")
extern "js" fn ffi_scope_provide(self_ : @ffi.Js, value : @ffi.Js) -> @ffi.Js = "provide"

///|
#module("effect/Scope")
extern "js" fn ffi_scope_add_finalizer_exit(
  scope : @ffi.Js,
  finalizer : @ffi.Js,
) -> @ffi.Js = "addFinalizerExit"

///|
#module("effect/Scope")
extern "js" fn ffi_scope_fork(
  scope : @ffi.Js,
  finalizer_strategy : @ffi.Js,
) -> @ffi.Js = "fork"

///|
#module("effect/Scope")
extern "js" fn ffi_scope_fork_unsafe(
  scope : @ffi.Js,
  finalizer_strategy : @ffi.Js,
) -> @ffi.Js = "forkUnsafe"

///|
#module("effect/Scope")
extern "js" fn ffi_scope_close(self_ : @ffi.Js, exit : @ffi.Js) -> @ffi.Js = "close"

///|
#module("effect/Scope")
extern "js" fn ffi_scope_close_unsafe(
  self_ : @ffi.Js,
  exit : @ffi.Js,
) -> @ffi.Js = "closeUnsafe"

///|
#module("effect/ScopedRef")
extern "js" fn ffi_scoped_ref_from_acquire(acquire : @ffi.Js) -> @ffi.Js = "fromAcquire"

///|
#module("effect/ScopedRef")
extern "js" fn ffi_scoped_ref_get_unsafe(self_ : @ffi.Js) -> @ffi.Js = "getUnsafe"

///|
#module("effect/ScopedRef")
extern "js" fn ffi_scoped_ref_get(self_ : @ffi.Js) -> @ffi.Js = "get"

///|
#module("effect/ScopedRef")
extern "js" fn ffi_scoped_ref_make(evaluate : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/ScopedRef")
extern "js" fn ffi_scoped_ref_set(
  self_ : @ffi.Js,
  acquire : @ffi.Js,
) -> @ffi.Js = "set"
