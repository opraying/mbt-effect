// Generated FFI declarations by scripts/gen-effect.mjs for Effect. Do not edit.

///|
#module("effect/Cause")
extern "js" fn ffi_cause_self_is_cause(self_ : CauseSelf) -> Bool = "isCause"

///|
#module("effect/Cause")
extern "js" fn ffi_cause_self_is_reason(self_ : CauseSelf) -> Bool = "isReason"

///|
#module("effect/Cause")
extern "js" fn ffi_reason_is_fail_reason(self_ : Reason) -> Bool = "isFailReason"

///|
#module("effect/Cause")
extern "js" fn ffi_reason_is_die_reason(self_ : Reason) -> Bool = "isDieReason"

///|
#module("effect/Cause")
extern "js" fn ffi_reason_is_interrupt_reason(self_ : Reason) -> Bool = "isInterruptReason"

///|
#module("effect/Cause")
extern "js" fn ffi_cause_from_reasons(
  reasons : FixedArray[@ffi.Js],
) -> EffectCause = "fromReasons"

///|
#module("effect/Cause")
extern "js" fn ffi_cause_fail(error : @ffi.Js) -> EffectCause = "fail"

///|
#module("effect/Cause")
extern "js" fn ffi_cause_die(defect : CauseDefect) -> EffectCause = "die"

///|
#module("effect/Cause")
extern "js" fn ffi_cause_interrupt(fiber_id : @ffi.Js) -> EffectCause = "interrupt"

///|
#module("effect/Cause")
extern "js" fn ffi_cause_make_fail_reason(error : @ffi.Js) -> Fail = "makeFailReason"

///|
#module("effect/Cause")
extern "js" fn ffi_cause_make_die_reason(defect : CauseDefect) -> Die = "makeDieReason"

///|
#module("effect/Cause")
extern "js" fn ffi_cause_make_interrupt_reason(fiber_id : @ffi.Js) -> Interrupt = "makeInterruptReason"

///|
#module("effect/Cause")
extern "js" fn ffi_effect_cause_has_interrupts_only(
  self_ : EffectCause,
) -> Bool = "hasInterruptsOnly"

///|
#module("effect/Cause")
extern "js" fn ffi_effect_cause_combine(
  self_ : EffectCause,
  that : EffectCause,
) -> EffectCause = "combine"

///|
#module("effect/Cause")
extern "js" fn ffi_effect_cause_squash(self_ : EffectCause) -> CauseSquashOut = "squash"

///|
#module("effect/Cause")
extern "js" fn ffi_effect_cause_find_fail(self_ : EffectCause) -> @ffi.Js = "findFail"

///|
#module("effect/Cause")
extern "js" fn ffi_effect_cause_find_error(self_ : EffectCause) -> @ffi.Js = "findError"

///|
#module("effect/Cause")
extern "js" fn ffi_effect_cause_find_die(self_ : EffectCause) -> @ffi.Js = "findDie"

///|
#module("effect/Cause")
extern "js" fn ffi_effect_cause_find_interrupt(self_ : EffectCause) -> @ffi.Js = "findInterrupt"

///|
#module("effect/Cause")
extern "js" fn ffi_effect_cause_interruptors(
  self_ : EffectCause,
) -> ReadonlySet = "interruptors"

///|
#module("effect/Cause")
extern "js" fn ffi_effect_cause_filter_interruptors(
  self_ : EffectCause,
) -> @ffi.Js = "filterInterruptors"

///|
extern "js" fn ffi_opts_cause_options(
  include_cause_in_stack : @ffi.Js,
) -> @ffi.Js =
  #| (includeCauseInStack) => {
  #|   const _o = {};
  #|   if (includeCauseInStack !== undefined) _o["includeCauseInStack"] = includeCauseInStack;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/Cause")
extern "js" fn ffi_effect_cause_pretty_errors(
  self_ : EffectCause,
  options : @ffi.Js,
) -> @ffi.Js = "prettyErrors"

///|
#module("effect/Cause")
extern "js" fn ffi_cause_is_no_such_element_error(u : CauseU) -> Bool = "isNoSuchElementError"

///|
#module("effect/Cause")
extern "js" fn ffi_cause_is_done(u : CauseU) -> Bool = "isDone"

///|
#module("effect/Cause")
extern "js" fn ffi_cause_done(value : @ffi.Js) -> Done = "Done"

///|
#module("effect/Cause")
extern "js" fn ffi_cause_done_2(value : @ffi.Js) -> @ffi.Js = "done"

///|
#module("effect/Cause")
extern "js" fn ffi_cause_is_timeout_error(u : CauseU) -> Bool = "isTimeoutError"

///|
#module("effect/Cause")
extern "js" fn ffi_cause_is_illegal_argument_error(u : CauseU) -> Bool = "isIllegalArgumentError"

///|
#module("effect/Cause")
extern "js" fn ffi_cause_is_exceeded_capacity_error(u : CauseU) -> Bool = "isExceededCapacityError"

///|
#module("effect/Cause")
extern "js" fn ffi_cause_is_async_fiber_error(u : CauseU) -> Bool = "isAsyncFiberError"

///|
#module("effect/Cause")
extern "js" fn ffi_cause_is_unknown_error(u : CauseU) -> Bool = "isUnknownError"

///|
extern "js" fn ffi_opts_cause_options_2(overwrite : @ffi.Js) -> @ffi.Js =
  #| (overwrite) => {
  #|   const _o = {};
  #|   if (overwrite !== undefined) _o["overwrite"] = overwrite;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/Cause")
extern "js" fn ffi_effect_cause_annotate(
  self_ : EffectCause,
  annotations : Context,
  options : @ffi.Js,
) -> EffectCause = "annotate"

///|
#module("effect/Cause")
extern "js" fn ffi_reason_reason_annotations(self_ : Reason) -> Context = "reasonAnnotations"

///|
#module("effect/Cause")
extern "js" fn ffi_effect_cause_annotations(self_ : EffectCause) -> Context = "annotations"

///|
extern "js" fn ffi_svc_stack_trace_stack(self_ : StackTrace) -> @ffi.Js =
  #| (self_) => self_.stack()

///|
extern "js" fn ffi_svc_interruptor_stack_trace_stack(
  self_ : InterruptorStackTrace,
) -> @ffi.Js =
  #| (self_) => self_.stack()

///|
#module("effect/Context")
extern "js" fn ffi_context_service(key : String, options : @ffi.Js) -> Service = "Service"

///|
extern "js" fn ffi_opts_context_options(max_depth : @ffi.Js) -> @ffi.Js =
  #| (maxDepth) => {
  #|   const _o = {};
  #|   if (maxDepth !== undefined) _o["maxDepth"] = maxDepth;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/Context")
extern "js" fn ffi_context_make_unsafe(
  map_unsafe : ReadonlyMap,
  options : @ffi.Js,
) -> Context = "makeUnsafe"

///|
#module("effect/Context")
extern "js" fn ffi_context_is_context(u : ContextU) -> Bool = "isContext"

///|
#module("effect/Context")
extern "js" fn ffi_context_is_key(u : ContextU) -> Bool = "isKey"

///|
#module("effect/Context")
extern "js" fn ffi_context_is_reference(u : Key) -> Bool = "isReference"

///|
#module("effect/Context")
extern "js" fn ffi_context_empty() -> Context = "empty"

///|
#module("effect/Context")
extern "js" fn ffi_context_make(key : Key, service : NoInfer) -> Context = "make"

///|
#module("effect/Context")
extern "js" fn ffi_context_add(
  self_ : Context,
  key : Key,
  service : NoInfer,
) -> Context = "add"

///|
#module("effect/Context")
extern "js" fn ffi_context_add_unsafe(
  self_ : Context,
  key : String,
  service : NoInfer,
) -> Context = "addUnsafe"

///|
#module("effect/Context")
extern "js" fn ffi_context_add_or_omit(
  self_ : Context,
  key : Key,
  service : @ffi.Js,
) -> Context = "addOrOmit"

///|
#module("effect/Context")
extern "js" fn ffi_context_get_or_else(
  self_ : Context,
  key : Key,
  or_else : LazyArg,
) -> ContextGetOrElseOut = "getOrElse"

///|
#module("effect/Context")
extern "js" fn ffi_context_get_or_undefined(
  self_ : Context,
  key : Key,
) -> @ffi.Js = "getOrUndefined"

///|
#module("effect/Context")
extern "js" fn ffi_context_get_unsafe(
  self_ : Context,
  services : Key,
) -> ContextGetUnsafeOut = "getUnsafe"

///|
#module("effect/Context")
extern "js" fn ffi_context_get(self_ : Context, service : Key) -> ContextGetOut = "get"

///|
#module("effect/Context")
extern "js" fn ffi_context_get_option(
  self_ : Context,
  service : Key,
) -> @ffi.Js = "getOption"

///|
#module("effect/Context")
extern "js" fn ffi_context_merge(self_ : Context, that : Context) -> Context = "merge"

///|
#module("effect/Duration")
extern "js" fn ffi_duration_from_input_unsafe(input : @ffi.Js) -> Duration = "fromInputUnsafe"

///|
#module("effect/Duration")
extern "js" fn ffi_duration_is_duration(u : DurationU) -> Bool = "isDuration"

///|
#module("effect/Duration")
extern "js" fn ffi_duration_is_negative(self_ : Duration) -> Bool = "isNegative"

///|
#module("effect/Duration")
extern "js" fn ffi_duration_is_positive(self_ : Duration) -> Bool = "isPositive"

///|
#module("effect/Duration")
extern "js" fn ffi_duration_abs(self_ : Duration) -> Duration = "abs"

///|
#module("effect/Duration")
extern "js" fn ffi_duration_negate(self_ : Duration) -> Duration = "negate"

///|
#module("effect/Duration")
extern "js" fn ffi_duration_nanos(nanos : Int64) -> Duration = "nanos"

///|
#module("effect/Duration")
extern "js" fn ffi_duration_micros(micros : Int64) -> Duration = "micros"

///|
#module("effect/Duration")
extern "js" fn ffi_duration_to_micros(self_ : @ffi.Js) -> Double = "toMicros"

///|
#module("effect/Duration")
extern "js" fn ffi_duration_to_weeks(self_ : @ffi.Js) -> Double = "toWeeks"

///|
#module("effect/Duration")
extern "js" fn ffi_duration_to_nanos_unsafe(input : @ffi.Js) -> Int64 = "toNanosUnsafe"

///|
#module("effect/Duration")
extern "js" fn ffi_duration_to_nanos(self_ : @ffi.Js) -> @ffi.Js = "toNanos"

///|
#module("effect/Duration")
extern "js" fn ffi_duration_to_hr_time(input : @ffi.Js) -> DurationToHrTimeOut = "toHrTime"

///|
#module("effect/Duration")
extern "js" fn ffi_duration_match_(
  self_ : Duration,
  options : @ffi.Js,
) -> DurationMatchOut = "match"

///|
#module("effect/Duration")
extern "js" fn ffi_duration_match_pair(
  self_ : Duration,
  that : @ffi.Js,
  options : DurationOptions,
) -> DurationMatchPairOut = "matchPair"

///|
#module("effect/Duration")
extern "js" fn ffi_duration_order(self_ : Duration, that : @ffi.Js) -> Ordering = "Order"

///|
#module("effect/Duration")
extern "js" fn ffi_duration_between(
  self_ : Duration,
  options : DurationOptions,
) -> Bool = "between"

///|
#module("effect/Duration")
extern "js" fn ffi_duration_equivalence(
  self_ : Duration,
  that : @ffi.Js,
) -> Bool = "Equivalence"

///|
#module("effect/Duration")
extern "js" fn ffi_duration_clamp(
  self_ : Duration,
  options : DurationOptions,
) -> Duration = "clamp"

///|
#module("effect/Duration")
extern "js" fn ffi_duration_divide(self_ : Duration, by : Int32) -> @ffi.Js = "divide"

///|
#module("effect/Duration")
extern "js" fn ffi_duration_divide_unsafe(
  self_ : Duration,
  by : Int32,
) -> Duration = "divideUnsafe"

///|
#module("effect/Duration")
extern "js" fn ffi_duration_is_less_than_or_equal_to(
  self_ : Duration,
  that : @ffi.Js,
) -> Bool = "isLessThanOrEqualTo"

///|
#module("effect/Duration")
extern "js" fn ffi_duration_is_greater_than(
  self_ : Duration,
  that : @ffi.Js,
) -> Bool = "isGreaterThan"

///|
#module("effect/Duration")
extern "js" fn ffi_duration_is_greater_than_or_equal_to(
  self_ : Duration,
  that : @ffi.Js,
) -> Bool = "isGreaterThanOrEqualTo"

///|
#module("effect/Duration")
extern "js" fn ffi_duration_equals(self_ : Duration, that : @ffi.Js) -> Bool = "equals"

///|
#module("effect/Duration")
extern "js" fn ffi_duration_parts(self_ : Duration) -> DurationPartsOut = "parts"

///|
#module("effect/Effect")
extern "js" fn ffi_is_effect(u : EffectU) -> Bool = "isEffect"

///|
#module("effect/Effect")
extern "js" fn ffi_partition(
  elements : FixedArray[@ffi.Js],
  f : EffectF,
  options : @ffi.Js,
) -> @ffi.Js = "partition"

///|
#module("effect/Effect")
extern "js" fn ffi_reduce(
  elements : FixedArray[@ffi.Js],
  zero : LazyArg,
  f : EffectF,
) -> @ffi.Js = "reduce"

///|
#module("effect/Effect")
extern "js" fn ffi_validate(
  elements : FixedArray[@ffi.Js],
  f : EffectF,
  options : @ffi.Js,
) -> @ffi.Js = "validate"

///|
#module("effect/Effect")
extern "js" fn ffi_find_first(
  elements : FixedArray[@ffi.Js],
  predicate : EffectPredicate,
) -> @ffi.Js = "findFirst"

///|
#module("effect/Effect")
extern "js" fn ffi_find_first_filter(
  elements : FixedArray[@ffi.Js],
  filter : EffectFilter,
) -> @ffi.Js = "findFirstFilter"

///|
#module("effect/Effect")
extern "js" fn ffi_effect_head(self_ : @ffi.Js) -> @ffi.Js = "head"

///|
#module("effect/Effect")
extern "js" fn ffi_while_loop(options : EffectOptions) -> @ffi.Js = "whileLoop"

///|
#module("effect/Effect")
extern "js" fn ffi_promise(evaluate : EffectEvaluate) -> @ffi.Js = "promise"

///|
#module("effect/Effect")
extern "js" fn ffi_try_promise(options : EffectOptions) -> @ffi.Js = "tryPromise"

///|
#module("effect/Effect")
extern "js" fn ffi_succeed_2(value : @ffi.Js) -> @ffi.Js = "succeed"

///|
#module("effect/Effect")
extern "js" fn ffi_succeed_some(value : @ffi.Js) -> @ffi.Js = "succeedSome"

///|
#module("effect/Effect")
extern "js" fn ffi_callback(register : EffectRegister) -> @ffi.Js = "callback"

///|
#module("effect/Effect")
extern "js" fn ffi_effect_bind_to(self_ : @ffi.Js, name : @ffi.Js) -> @ffi.Js = "bindTo"

///|
#module("effect/Effect")
extern "js" fn ffi_fail_sync(evaluate : () -> @ffi.Js) -> @ffi.Js = "failSync"

///|
#module("effect/Effect")
extern "js" fn ffi_fail_cause_sync(evaluate : LazyArg) -> @ffi.Js = "failCauseSync"

///|
#module("effect/Effect")
extern "js" fn ffi_yield_now_with(priority : @ffi.Js) -> @ffi.Js = "yieldNowWith"

///|
#module("effect/Effect")
extern "js" fn ffi_with_fiber(evaluate : (@ffi.Js) -> @ffi.Js) -> @ffi.Js = "withFiber"

///|
#module("effect/Effect")
extern "js" fn ffi_with_fiber_succeed(evaluate : EffectEvaluate) -> @ffi.Js = "withFiberSucceed"

///|
#module("effect/Effect")
extern "js" fn ffi_transpose_option(self_ : @ffi.Js) -> @ffi.Js = "transposeOption"

///|
#module("effect/Effect")
extern "js" fn ffi_effect_flatten(self_ : @ffi.Js) -> @ffi.Js = "flatten"

///|
#module("effect/Effect")
extern "js" fn ffi_effect_as_some(self_ : @ffi.Js) -> @ffi.Js = "asSome"

///|
extern "js" fn ffi_opts_effect_options(concurrent : @ffi.Js) -> @ffi.Js =
  #| (concurrent) => {
  #|   const _o = {};
  #|   if (concurrent !== undefined) _o["concurrent"] = concurrent;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/Effect")
extern "js" fn ffi_effect_zip_with(
  self_ : @ffi.Js,
  that : @ffi.Js,
  f : EffectF,
  options : @ffi.Js,
) -> @ffi.Js = "zipWith"

///|
#module("effect/Effect")
extern "js" fn ffi_effect_catch_reasons(
  self_ : @ffi.Js,
  error_tag : @ffi.Js,
  cases : @ffi.Js,
  or_else : @ffi.Js,
) -> @ffi.Js = "catchReasons"

///|
#module("effect/Effect")
extern "js" fn ffi_effect_catch_filter(
  self_ : @ffi.Js,
  filter : Filter,
  f : (@ffi.Js) -> @ffi.Js,
  or_else : @ffi.Js,
) -> @ffi.Js = "catchFilter"

///|
#module("effect/Effect")
extern "js" fn ffi_effect_catch_cause_if(
  self_ : @ffi.Js,
  predicate : Predicate,
  f : EffectF,
) -> @ffi.Js = "catchCauseIf"

///|
#module("effect/Effect")
extern "js" fn ffi_effect_catch_cause_filter(
  self_ : @ffi.Js,
  filter : Filter,
  f : EffectF,
) -> @ffi.Js = "catchCauseFilter"

///|
#module("effect/Effect")
extern "js" fn ffi_effect_map_both(
  self_ : @ffi.Js,
  options : EffectOptions,
) -> @ffi.Js = "mapBoth"

///|
#module("effect/Effect")
extern "js" fn ffi_effect_tap_cause_if(
  self_ : @ffi.Js,
  predicate : Predicate,
  f : EffectF,
) -> @ffi.Js = "tapCauseIf"

///|
#module("effect/Effect")
extern "js" fn ffi_effect_tap_cause_filter(
  self_ : @ffi.Js,
  filter : Filter,
  f : EffectF,
) -> @ffi.Js = "tapCauseFilter"

///|
#module("effect/Effect")
extern "js" fn ffi_effect_eventually(self_ : @ffi.Js) -> @ffi.Js = "eventually"

///|
#module("effect/Effect")
extern "js" fn ffi_effect_retry_or_else(
  self_ : @ffi.Js,
  policy : EffectSchedule,
  or_else : EffectOrElse,
) -> @ffi.Js = "retryOrElse"

///|
#module("effect/Effect")
extern "js" fn ffi_effect_sandbox(self_ : @ffi.Js) -> @ffi.Js = "sandbox"

///|
extern "js" fn ffi_opts_effect_options_2(message : @ffi.Js) -> @ffi.Js =
  #| (message) => {
  #|   const _o = {};
  #|   if (message !== undefined) _o["message"] = message;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/Effect")
extern "js" fn ffi_ignore_(
  effect_or_options : @ffi.Js,
  options : @ffi.Js,
) -> EffectIgnoreOut = "ignore"

///|
#module("effect/Effect")
extern "js" fn ffi_with_execution_plan(
  effect : @ffi.Js,
  plan : ExecutionPlan,
  options : @ffi.Js,
) -> @ffi.Js = "withExecutionPlan"

///|
extern "js" fn ffi_opts_effect_options_3(defects_only : @ffi.Js) -> @ffi.Js =
  #| (defectsOnly) => {
  #|   const _o = {};
  #|   if (defectsOnly !== undefined) _o["defectsOnly"] = defectsOnly;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/Effect")
extern "js" fn ffi_with_error_reporting(
  effect_or_options : @ffi.Js,
  options : @ffi.Js,
) -> EffectWithErrorReportingOut = "withErrorReporting"

///|
#module("effect/Effect")
extern "js" fn ffi_first_success_of(effects : FixedArray[@ffi.Js]) -> @ffi.Js = "firstSuccessOf"

///|
#module("effect/Effect")
extern "js" fn ffi_timeout_2(self_ : @ffi.Js, duration : @ffi.Js) -> @ffi.Js = "timeout"

///|
#module("effect/Effect")
extern "js" fn ffi_race_all_first(
  all : FixedArray[@ffi.Js],
  options : @ffi.Js,
) -> @ffi.Js = "raceAllFirst"

///|
#module("effect/Effect")
extern "js" fn ffi_effect_race_first(
  self_ : @ffi.Js,
  that : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "raceFirst"

///|
#module("effect/Effect")
extern "js" fn ffi_filter(
  elements : FixedArray[@ffi.Js],
  refinement : Refinement,
) -> @ffi.Js = "filter"

///|
#module("effect/Effect")
extern "js" fn ffi_filter_map(
  elements : FixedArray[@ffi.Js],
  filter : Filter,
) -> @ffi.Js = "filterMap"

///|
#module("effect/Effect")
extern "js" fn ffi_filter_map_effect(
  elements : FixedArray[@ffi.Js],
  filter : FilterEffect,
  options : @ffi.Js,
) -> @ffi.Js = "filterMapEffect"

///|
#module("effect/Effect")
extern "js" fn ffi_effect_filter_or_else(
  self_ : @ffi.Js,
  refinement : Refinement,
  or_else : EffectOrElse,
) -> @ffi.Js = "filterOrElse"

///|
#module("effect/Effect")
extern "js" fn ffi_effect_filter_map_or_else(
  self_ : @ffi.Js,
  filter : Filter,
  or_else : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "filterMapOrElse"

///|
#module("effect/Effect")
extern "js" fn ffi_effect_filter_or_fail(
  self_ : @ffi.Js,
  refinement : Refinement,
  or_fail_with : EffectOrFailWith,
) -> @ffi.Js = "filterOrFail"

///|
#module("effect/Effect")
extern "js" fn ffi_effect_filter_map_or_fail(
  self_ : @ffi.Js,
  filter : Filter,
  or_fail_with : EffectOrFailWith,
) -> @ffi.Js = "filterMapOrFail"

///|
#module("effect/Effect")
extern "js" fn ffi_effect_match_eager(
  self_ : @ffi.Js,
  options : EffectOptions,
) -> @ffi.Js = "matchEager"

///|
#module("effect/Effect")
extern "js" fn ffi_effect_match_cause_eager(
  self_ : @ffi.Js,
  options : EffectOptions,
) -> @ffi.Js = "matchCauseEager"

///|
#module("effect/Effect")
extern "js" fn ffi_effect_match_cause_effect_eager(
  self_ : @ffi.Js,
  options : EffectOptions,
) -> @ffi.Js = "matchCauseEffectEager"

///|
#module("effect/Effect")
extern "js" fn ffi_effect_is_failure(self_ : @ffi.Js) -> @ffi.Js = "isFailure"

///|
#module("effect/Effect")
extern "js" fn ffi_effect_is_success(self_ : @ffi.Js) -> @ffi.Js = "isSuccess"

///|
#module("effect/Effect")
extern "js" fn ffi_context() -> @ffi.Js = "context"

///|
#module("effect/Effect")
extern "js" fn ffi_context_with(f : EffectF) -> @ffi.Js = "contextWith"

///|
#module("effect/Effect")
extern "js" fn ffi_effect_provide_context(
  self_ : @ffi.Js,
  context : Context,
) -> @ffi.Js = "provideContext"

///|
#module("effect/Effect")
extern "js" fn ffi_effect_set_context(
  self_ : @ffi.Js,
  context : Context,
) -> @ffi.Js = "setContext"

///|
#module("effect/Effect")
extern "js" fn ffi_service_option(key : Key) -> @ffi.Js = "serviceOption"

///|
#module("effect/Effect")
extern "js" fn ffi_effect_update_context(
  self_ : @ffi.Js,
  f : EffectF,
) -> @ffi.Js = "updateContext"

///|
#module("effect/Effect")
extern "js" fn ffi_effect_update_service(
  self_ : @ffi.Js,
  service : Key,
  f : EffectF,
) -> @ffi.Js = "updateService"

///|
#module("effect/Effect")
extern "js" fn ffi_update_service_scoped(
  service : Key,
  f : EffectF,
  options : @ffi.Js,
) -> @ffi.Js = "updateServiceScoped"

///|
#module("effect/Effect")
extern "js" fn ffi_effect_provide_service_effect(
  self_ : @ffi.Js,
  service : Key,
  acquire : @ffi.Js,
) -> @ffi.Js = "provideServiceEffect"

///|
#module("effect/Effect")
extern "js" fn ffi_scoped_2(self_ : @ffi.Js) -> @ffi.Js = "scoped"

///|
#module("effect/Effect")
extern "js" fn ffi_scoped_with(f : (@ffi.Js) -> @ffi.Js) -> @ffi.Js = "scopedWith"

///|
#module("effect/Effect")
extern "js" fn ffi_acquire_disposable(acquire : @ffi.Js) -> @ffi.Js = "acquireDisposable"

///|
#module("effect/Effect")
extern "js" fn ffi_acquire_use_release(
  acquire : @ffi.Js,
  use_ : EffectUse,
  release : EffectRelease,
) -> @ffi.Js = "acquireUseRelease"

///|
#module("effect/Effect")
extern "js" fn ffi_add_finalizer_2(finalizer : EffectFinalizer) -> @ffi.Js = "addFinalizer"

///|
#module("effect/Effect")
extern "js" fn ffi_effect_on_error(
  self_ : @ffi.Js,
  cleanup : EffectCleanup,
) -> @ffi.Js = "onError"

///|
#module("effect/Effect")
extern "js" fn ffi_effect_on_error_if(
  self_ : @ffi.Js,
  predicate : Predicate,
  f : EffectF,
) -> @ffi.Js = "onErrorIf"

///|
#module("effect/Effect")
extern "js" fn ffi_effect_on_error_filter(
  self_ : @ffi.Js,
  filter : Filter,
  f : EffectF,
) -> @ffi.Js = "onErrorFilter"

///|
#module("effect/Effect")
extern "js" fn ffi_effect_on_exit_primitive(
  self_ : @ffi.Js,
  f : @ffi.Js,
  interruptible : @ffi.Js,
) -> @ffi.Js = "onExitPrimitive"

///|
#module("effect/Effect")
extern "js" fn ffi_effect_on_exit(self_ : @ffi.Js, f : EffectF) -> @ffi.Js = "onExit"

///|
#module("effect/Effect")
extern "js" fn ffi_effect_on_exit_if(
  self_ : @ffi.Js,
  predicate : Predicate,
  f : EffectF,
) -> @ffi.Js = "onExitIf"

///|
#module("effect/Effect")
extern "js" fn ffi_effect_on_exit_filter(
  self_ : @ffi.Js,
  filter : Filter,
  f : EffectF,
) -> @ffi.Js = "onExitFilter"

///|
#module("effect/Effect")
extern "js" fn ffi_effect_cached(self_ : @ffi.Js) -> @ffi.Js = "cached"

///|
#module("effect/Effect")
extern "js" fn ffi_effect_cached_with_ttl(
  self_ : @ffi.Js,
  time_to_live : EffectTimeToLive,
) -> @ffi.Js = "cachedWithTTL"

///|
#module("effect/Effect")
extern "js" fn ffi_effect_cached_invalidate_with_ttl(
  self_ : @ffi.Js,
  time_to_live : EffectTimeToLive,
) -> @ffi.Js = "cachedInvalidateWithTTL"

///|
#module("effect/Effect")
extern "js" fn ffi_effect_interruptible(self_ : @ffi.Js) -> @ffi.Js = "interruptible"

///|
#module("effect/Effect")
extern "js" fn ffi_effect_uninterruptible(self_ : @ffi.Js) -> @ffi.Js = "uninterruptible"

///|
#module("effect/Effect")
extern "js" fn ffi_uninterruptible_mask(f : EffectF) -> @ffi.Js = "uninterruptibleMask"

///|
#module("effect/Effect")
extern "js" fn ffi_interruptible_mask(f : EffectF) -> @ffi.Js = "interruptibleMask"

///|
#module("effect/Effect")
extern "js" fn ffi_effect_repeat_or_else(
  self_ : @ffi.Js,
  schedule : EffectSchedule,
  or_else : EffectOrElse,
) -> @ffi.Js = "repeatOrElse"

///|
#module("effect/Effect")
extern "js" fn ffi_effect_replicate(self_ : @ffi.Js, n : Int32) -> @ffi.Js = "replicate"

///|
#module("effect/Effect")
extern "js" fn ffi_effect_replicate_effect(
  self_ : @ffi.Js,
  n : Int32,
  options : @ffi.Js,
) -> @ffi.Js = "replicateEffect"

///|
#module("effect/Effect")
extern "js" fn ffi_effect_schedule(
  self_ : @ffi.Js,
  schedule : EffectSchedule,
) -> @ffi.Js = "schedule"

///|
#module("effect/Effect")
extern "js" fn ffi_effect_schedule_from(
  self_ : @ffi.Js,
  initial : @ffi.Js,
  schedule : EffectSchedule,
) -> @ffi.Js = "scheduleFrom"

///|
#module("effect/Effect")
extern "js" fn ffi_with_tracer(effect : @ffi.Js, value : Tracer) -> @ffi.Js = "withTracer"

///|
#module("effect/Effect")
extern "js" fn ffi_with_tracer_enabled(
  effect : @ffi.Js,
  enabled : Bool,
) -> @ffi.Js = "withTracerEnabled"

///|
#module("effect/Effect")
extern "js" fn ffi_with_tracer_timing(
  effect : @ffi.Js,
  enabled : Bool,
) -> @ffi.Js = "withTracerTiming"

///|
#module("effect/Effect")
extern "js" fn ffi_annotate_spans(
  effect : @ffi.Js,
  key : String,
  value : EffectValue,
) -> @ffi.Js = "annotateSpans"

///|
#module("effect/Effect")
extern "js" fn ffi_annotate_current_span(
  key : String,
  value : EffectValue,
) -> @ffi.Js = "annotateCurrentSpan"

///|
#module("effect/Effect")
extern "js" fn ffi_effect_link_spans(
  self_ : @ffi.Js,
  span : EffectSpan,
  attributes : @ffi.Js,
) -> @ffi.Js = "linkSpans"

///|
extern "js" fn ffi_opts_effect_options_4(
  root : @ffi.Js,
  sampled : @ffi.Js,
) -> @ffi.Js =
  #| (root, sampled) => {
  #|   const _o = {};
  #|   if (root !== undefined) _o["root"] = root;
  #|   if (sampled !== undefined) _o["sampled"] = sampled;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/Effect")
extern "js" fn ffi_make_span(name : String, options : @ffi.Js) -> @ffi.Js = "makeSpan"

///|
extern "js" fn ffi_opts_effect_options_5(
  root : @ffi.Js,
  sampled : @ffi.Js,
) -> @ffi.Js =
  #| (root, sampled) => {
  #|   const _o = {};
  #|   if (root !== undefined) _o["root"] = root;
  #|   if (sampled !== undefined) _o["sampled"] = sampled;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/Effect")
extern "js" fn ffi_make_span_scoped(
  name : String,
  options : @ffi.Js,
) -> @ffi.Js = "makeSpanScoped"

///|
#module("effect/Effect")
extern "js" fn ffi_use_span(
  name : String,
  evaluate : EffectEvaluate,
) -> @ffi.Js = "useSpan"

///|
extern "js" fn ffi_opts_effect_options_6(
  root : @ffi.Js,
  sampled : @ffi.Js,
) -> @ffi.Js =
  #| (root, sampled) => {
  #|   const _o = {};
  #|   if (root !== undefined) _o["root"] = root;
  #|   if (sampled !== undefined) _o["sampled"] = sampled;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/Effect")
extern "js" fn ffi_effect_with_span(
  self_ : @ffi.Js,
  name : String,
  options : @ffi.Js,
) -> @ffi.Js = "withSpan"

///|
extern "js" fn ffi_opts_effect_options_7(
  root : @ffi.Js,
  sampled : @ffi.Js,
) -> @ffi.Js =
  #| (root, sampled) => {
  #|   const _o = {};
  #|   if (root !== undefined) _o["root"] = root;
  #|   if (sampled !== undefined) _o["sampled"] = sampled;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/Effect")
extern "js" fn ffi_effect_with_span_scoped(
  self_ : @ffi.Js,
  name : String,
  options : @ffi.Js,
) -> @ffi.Js = "withSpanScoped"

///|
#module("effect/Effect")
extern "js" fn ffi_effect_with_parent_span(
  self_ : @ffi.Js,
  value : AnySpan,
  options : @ffi.Js,
) -> @ffi.Js = "withParentSpan"

///|
#module("effect/Effect")
extern "js" fn ffi_request(self_ : @ffi.Js, resolver : @ffi.Js) -> @ffi.Js = "request"

///|
#module("effect/Effect")
extern "js" fn ffi_request_unsafe(
  self_ : @ffi.Js,
  options : EffectOptions,
) -> EffectRequestUnsafeOut = "requestUnsafe"

///|
extern "js" fn ffi_opts_effect_options_8(
  start_immediately : @ffi.Js,
) -> @ffi.Js =
  #| (startImmediately) => {
  #|   const _o = {};
  #|   if (startImmediately !== undefined) _o["startImmediately"] = startImmediately;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/Effect")
extern "js" fn ffi_effect_fork_in(
  self_ : @ffi.Js,
  scope : Scope,
  options : @ffi.Js,
) -> @ffi.Js = "forkIn"

///|
extern "js" fn ffi_opts_effect_options_9(
  start_immediately : @ffi.Js,
) -> @ffi.Js =
  #| (startImmediately) => {
  #|   const _o = {};
  #|   if (startImmediately !== undefined) _o["startImmediately"] = startImmediately;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/Effect")
extern "js" fn ffi_fork_scoped(
  effect_or_options : @ffi.Js,
  options : @ffi.Js,
) -> EffectForkScopedOut = "forkScoped"

///|
extern "js" fn ffi_opts_effect_options_10(
  start_immediately : @ffi.Js,
) -> @ffi.Js =
  #| (startImmediately) => {
  #|   const _o = {};
  #|   if (startImmediately !== undefined) _o["startImmediately"] = startImmediately;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/Effect")
extern "js" fn ffi_fork_detach(
  effect_or_options : @ffi.Js,
  options : @ffi.Js,
) -> EffectForkDetachOut = "forkDetach"

///|
#module("effect/Effect")
extern "js" fn ffi_effect_await_all_children(self_ : @ffi.Js) -> @ffi.Js = "awaitAllChildren"

///|
#module("effect/Effect")
extern "js" fn ffi_run_fork_with(context : Context) -> EffectRunForkWithOut = "runForkWith"

///|
#module("effect/Effect")
extern "js" fn ffi_run_callback_with(
  context : Context,
) -> EffectRunCallbackWithOut = "runCallbackWith"

///|
#module("effect/Effect")
extern "js" fn ffi_run_callback(
  effect : @ffi.Js,
  options : @ffi.Js,
) -> EffectRunCallbackOut = "runCallback"

///|
extern "js" fn ffi_opts_effect_options_11(uninterruptible : @ffi.Js) -> @ffi.Js =
  #| (uninterruptible) => {
  #|   const _o = {};
  #|   if (uninterruptible !== undefined) _o["uninterruptible"] = uninterruptible;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/Effect")
extern "js" fn ffi_run_promise(
  effect : @ffi.Js,
  options : @ffi.Js,
) -> EffectRunPromiseOut = "runPromise"

///|
#module("effect/Effect")
extern "js" fn ffi_run_promise_with(
  context : Context,
) -> EffectRunPromiseWithOut = "runPromiseWith"

///|
extern "js" fn ffi_opts_effect_options_12(uninterruptible : @ffi.Js) -> @ffi.Js =
  #| (uninterruptible) => {
  #|   const _o = {};
  #|   if (uninterruptible !== undefined) _o["uninterruptible"] = uninterruptible;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/Effect")
extern "js" fn ffi_run_promise_exit(
  effect : @ffi.Js,
  options : @ffi.Js,
) -> EffectRunPromiseExitOut = "runPromiseExit"

///|
#module("effect/Effect")
extern "js" fn ffi_run_promise_exit_with(
  context : Context,
) -> EffectRunPromiseExitWithOut = "runPromiseExitWith"

///|
#module("effect/Effect")
extern "js" fn ffi_run_sync_with(context : Context) -> EffectRunSyncWithOut = "runSyncWith"

///|
#module("effect/Effect")
extern "js" fn ffi_run_sync_exit_with(
  context : Context,
) -> EffectRunSyncExitWithOut = "runSyncExitWith"

///|
#module("effect/Effect")
extern "js" fn ffi_fn_(
  options : EffectOptions,
  body : EffectBody,
  a : EffectA,
  b : EffectB,
  c : EffectC,
  d : EffectD,
  e : EffectE,
  f : EffectF,
  g : EffectG,
  h : EffectH,
  i : EffectI,
  j : EffectJ,
  k : EffectK,
  l : EffectL,
  m : EffectM,
  n : EffectN,
  o : EffectO,
  p : EffectP,
  q : EffectQ,
  r : EffectR,
  s : EffectS,
  t : EffectT,
) -> EffectFnOut = "fn"

///|
#module("effect/Effect")
extern "js" fn ffi_fn_untraced(
  options : EffectOptions,
  body : EffectBody,
  a : EffectA,
  b : EffectB,
  c : EffectC,
  d : EffectD,
  e : EffectE,
  f : EffectF,
  g : EffectG,
  h : EffectH,
  i : EffectI,
  j : EffectJ,
  k : EffectK,
  l : EffectL,
  m : EffectM,
  n : EffectN,
  o : EffectO,
  p : EffectP,
  q : EffectQ,
  r : EffectR,
  s : EffectS,
  t : EffectT,
) -> EffectFnUntracedOut = "fnUntraced"

///|
#module("effect/Effect")
extern "js" fn ffi_clock_with(f : EffectF) -> @ffi.Js = "clockWith"

///|
#module("effect/Effect")
extern "js" fn ffi_log_with_level(level : @ffi.Js) -> EffectLogWithLevelOut = "logWithLevel"

///|
#module("effect/Effect")
extern "js" fn ffi_with_logger(effect : @ffi.Js, logger : Logger) -> @ffi.Js = "withLogger"

///|
#module("effect/Effect")
extern "js" fn ffi_annotate_logs(
  effect : @ffi.Js,
  key : String,
  value : EffectValue,
) -> @ffi.Js = "annotateLogs"

///|
#module("effect/Effect")
extern "js" fn ffi_annotate_logs_scoped(
  key : String,
  value : EffectValue,
) -> @ffi.Js = "annotateLogsScoped"

///|
#module("effect/Effect")
extern "js" fn ffi_with_log_span(effect : @ffi.Js, label : String) -> @ffi.Js = "withLogSpan"

///|
#module("effect/Effect")
extern "js" fn ffi_effect_track(
  self_ : @ffi.Js,
  metric : Metric,
  f : EffectF,
) -> @ffi.Js = "track"

///|
#module("effect/Effect")
extern "js" fn ffi_effect_track_successes(
  self_ : @ffi.Js,
  metric : Metric,
  f : EffectF,
) -> @ffi.Js = "trackSuccesses"

///|
#module("effect/Effect")
extern "js" fn ffi_effect_track_errors(
  self_ : @ffi.Js,
  metric : Metric,
  f : EffectF,
) -> @ffi.Js = "trackErrors"

///|
#module("effect/Effect")
extern "js" fn ffi_effect_track_defects(
  self_ : @ffi.Js,
  metric : Metric,
  f : EffectF,
) -> @ffi.Js = "trackDefects"

///|
#module("effect/Effect")
extern "js" fn ffi_effect_track_duration(
  self_ : @ffi.Js,
  metric : Metric,
  f : EffectF,
) -> @ffi.Js = "trackDuration"

///|
#module("effect/Effect")
extern "js" fn ffi_effectify(
  fn_ : @ffi.Js,
  on_error : EffectOnError,
  on_sync_error : EffectOnSyncError,
) -> Effectify = "effectify"

///|
#module("effect/Effect")
extern "js" fn ffi_satisfies_success_type() -> EffectSatisfiesSuccessTypeOut = "satisfiesSuccessType"

///|
#module("effect/Effect")
extern "js" fn ffi_satisfies_error_type() -> EffectSatisfiesErrorTypeOut = "satisfiesErrorType"

///|
#module("effect/Effect")
extern "js" fn ffi_satisfies_services_type() -> EffectSatisfiesServicesTypeOut = "satisfiesServicesType"

///|
#module("effect/Effect")
extern "js" fn ffi_effect_map_eager(self_ : @ffi.Js, f : EffectF) -> @ffi.Js = "mapEager"

///|
#module("effect/Effect")
extern "js" fn ffi_effect_map_error_eager(
  self_ : @ffi.Js,
  f : EffectF,
) -> @ffi.Js = "mapErrorEager"

///|
#module("effect/Effect")
extern "js" fn ffi_effect_map_both_eager(
  self_ : @ffi.Js,
  options : EffectOptions,
) -> @ffi.Js = "mapBothEager"

///|
#module("effect/Effect")
extern "js" fn ffi_effect_flat_map_eager(
  self_ : @ffi.Js,
  f : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "flatMapEager"

///|
#module("effect/Effect")
extern "js" fn ffi_effect_catch_eager(self_ : @ffi.Js, f : EffectF) -> @ffi.Js = "catchEager"

///|
#module("effect/Effect")
extern "js" fn ffi_fn_untraced_eager(
  options : EffectOptions,
  body : EffectBody,
  a : EffectA,
  b : EffectB,
  c : EffectC,
  d : EffectD,
  e : EffectE,
  f : EffectF,
  g : EffectG,
  h : EffectH,
  i : EffectI,
  j : EffectJ,
  k : EffectK,
  l : EffectL,
  m : EffectM,
  n : EffectN,
  o : EffectO,
  p : EffectP,
  q : EffectQ,
  r : EffectR,
  s : EffectS,
  t : EffectT,
) -> EffectFnUntracedEagerOut = "fnUntracedEager"

///|
#module("effect/Effect")
extern "js" fn ffi_effect_let_(
  self_ : @ffi.Js,
  name : @ffi.Js,
  f : EffectF,
) -> @ffi.Js = "let"

///|
#module("effect/ExecutionPlan")
extern "js" fn ffi_execution_plan_is_execution_plan(u : ExecutionPlanU) -> Bool = "isExecutionPlan"

///|
#module("effect/Exit")
extern "js" fn ffi_exit_is_exit(u : ExitU) -> Bool = "isExit"

///|
#module("effect/Exit")
extern "js" fn ffi_exit_interrupt(fiber_id : @ffi.Js) -> @ffi.Js = "interrupt"

///|
#module("effect/Exit")
extern "js" fn ffi_effect_exit_has_fails(self_ : EffectExit) -> Bool = "hasFails"

///|
#module("effect/Exit")
extern "js" fn ffi_effect_exit_has_dies(self_ : EffectExit) -> Bool = "hasDies"

///|
#module("effect/Exit")
extern "js" fn ffi_effect_exit_has_interrupts(self_ : EffectExit) -> Bool = "hasInterrupts"

///|
#module("effect/Exit")
extern "js" fn ffi_effect_exit_filter_success(self_ : EffectExit) -> @ffi.Js = "filterSuccess"

///|
#module("effect/Exit")
extern "js" fn ffi_effect_exit_filter_value(self_ : EffectExit) -> @ffi.Js = "filterValue"

///|
#module("effect/Exit")
extern "js" fn ffi_effect_exit_filter_failure(self_ : EffectExit) -> @ffi.Js = "filterFailure"

///|
#module("effect/Exit")
extern "js" fn ffi_effect_exit_filter_cause(self_ : EffectExit) -> @ffi.Js = "filterCause"

///|
#module("effect/Exit")
extern "js" fn ffi_exit_find_error(input : EffectExit) -> @ffi.Js = "findError"

///|
#module("effect/Exit")
extern "js" fn ffi_exit_find_defect(input : EffectExit) -> @ffi.Js = "findDefect"

///|
#module("effect/Exit")
extern "js" fn ffi_effect_exit_map_both(
  self_ : EffectExit,
  options : ExitOptions,
) -> @ffi.Js = "mapBoth"

///|
#module("effect/Exit")
extern "js" fn ffi_effect_exit_as_void(self_ : EffectExit) -> @ffi.Js = "asVoid"

///|
#module("effect/Exit")
extern "js" fn ffi_exit_as_void_all(exits : @ffi.Js) -> @ffi.Js = "asVoidAll"

///|
#module("effect/Exit")
extern "js" fn ffi_effect_exit_get_success(self_ : EffectExit) -> @ffi.Js = "getSuccess"

///|
#module("effect/Exit")
extern "js" fn ffi_effect_exit_get_cause(self_ : EffectExit) -> @ffi.Js = "getCause"

///|
#module("effect/Exit")
extern "js" fn ffi_effect_exit_find_error_option(self_ : EffectExit) -> @ffi.Js = "findErrorOption"

///|
#module("effect/Fiber")
extern "js" fn ffi_fiber_await_all(self_ : FixedArray[@ffi.Js]) -> @ffi.Js = "awaitAll"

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
  fiber_id : Int32,
) -> @ffi.Js = "interruptAllAs"

///|
#module("effect/Fiber")
extern "js" fn ffi_fiber_is_fiber(u : FiberU) -> Bool = "isFiber"

///|
#module("effect/Fiber")
extern "js" fn ffi_fiber_get_current() -> @ffi.Js = "getCurrent"

///|
#module("effect/Fiber")
extern "js" fn ffi_fiber_run_in(self_ : @ffi.Js, scope : Scope) -> @ffi.Js = "runIn"

///|
#module("effect/Fiber")
extern "js" fn ffi_fiber_await_(self_ : @ffi.Js) -> @ffi.Js = "await"

///|
#module("effect/FiberHandle")
extern "js" fn ffi_fiber_handle_is_fiber_handle(u : FiberHandleU) -> Bool = "isFiberHandle"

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
extern "js" fn ffi_opts_fiber_handle_options(
  only_if_missing : @ffi.Js,
  propagate_interruption : @ffi.Js,
) -> @ffi.Js =
  #| (onlyIfMissing, propagateInterruption) => {
  #|   const _o = {};
  #|   if (onlyIfMissing !== undefined) _o["onlyIfMissing"] = onlyIfMissing;
  #|   if (propagateInterruption !== undefined) _o["propagateInterruption"] = propagateInterruption;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/FiberHandle")
extern "js" fn ffi_fiber_handle_set_unsafe(
  self_ : FiberHandle,
  fiber : @ffi.Js,
  options : @ffi.Js,
) -> Unit = "setUnsafe"

///|
extern "js" fn ffi_opts_fiber_handle_options_2(
  only_if_missing : @ffi.Js,
  propagate_interruption : @ffi.Js,
) -> @ffi.Js =
  #| (onlyIfMissing, propagateInterruption) => {
  #|   const _o = {};
  #|   if (onlyIfMissing !== undefined) _o["onlyIfMissing"] = onlyIfMissing;
  #|   if (propagateInterruption !== undefined) _o["propagateInterruption"] = propagateInterruption;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/FiberHandle")
extern "js" fn ffi_fiber_handle_set(
  self_ : FiberHandle,
  fiber : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "set"

///|
#module("effect/FiberHandle")
extern "js" fn ffi_fiber_handle_get_unsafe(self_ : FiberHandle) -> @ffi.Js = "getUnsafe"

///|
#module("effect/FiberHandle")
extern "js" fn ffi_fiber_handle_get(self_ : FiberHandle) -> @ffi.Js = "get"

///|
#module("effect/FiberHandle")
extern "js" fn ffi_fiber_handle_clear(self_ : FiberHandle) -> @ffi.Js = "clear"

///|
extern "js" fn ffi_opts_fiber_handle_options_3(
  only_if_missing : @ffi.Js,
  propagate_interruption : @ffi.Js,
  start_immediately : @ffi.Js,
) -> @ffi.Js =
  #| (onlyIfMissing, propagateInterruption, startImmediately) => {
  #|   const _o = {};
  #|   if (onlyIfMissing !== undefined) _o["onlyIfMissing"] = onlyIfMissing;
  #|   if (propagateInterruption !== undefined) _o["propagateInterruption"] = propagateInterruption;
  #|   if (startImmediately !== undefined) _o["startImmediately"] = startImmediately;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/FiberHandle")
extern "js" fn ffi_fiber_handle_run(
  self_ : FiberHandle,
  effect : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "run"

///|
#module("effect/FiberHandle")
extern "js" fn ffi_fiber_handle_runtime(
  self_ : FiberHandle,
) -> FiberHandleRuntimeOut = "runtime"

///|
#module("effect/FiberHandle")
extern "js" fn ffi_fiber_handle_runtime_promise(
  self_ : FiberHandle,
) -> FiberHandleRuntimePromiseOut = "runtimePromise"

///|
#module("effect/FiberHandle")
extern "js" fn ffi_fiber_handle_join(self_ : FiberHandle) -> @ffi.Js = "join"

///|
#module("effect/FiberHandle")
extern "js" fn ffi_fiber_handle_await_empty(self_ : FiberHandle) -> @ffi.Js = "awaitEmpty"

///|
#module("effect/Layer")
extern "js" fn ffi_layer_is_layer(u : LayerU) -> Bool = "isLayer"

///|
#module("effect/Layer")
extern "js" fn ffi_layer_from_build(build : LayerBuild) -> @ffi.Js = "fromBuild"

///|
#module("effect/Layer")
extern "js" fn ffi_layer_from_build_memo(build : LayerBuild) -> @ffi.Js = "fromBuildMemo"

///|
#module("effect/Layer")
extern "js" fn ffi_layer_fork_memo_map_unsafe(parent : MemoMap) -> MemoMap = "forkMemoMapUnsafe"

///|
extern "js" fn ffi_svc_current_memo_map_get(
  self_ : CurrentMemoMap,
  layer : @ffi.Js,
  scope : Scope,
) -> @ffi.Js =
  #| (self_, layer, scope) => self_.get(layer, scope)

///|
extern "js" fn ffi_svc_current_memo_map_get_or_else_memoize(
  self_ : CurrentMemoMap,
  layer : @ffi.Js,
  scope : Scope,
  build : CurrentMemoMapGetOrElseMemoizeBuild,
) -> @ffi.Js =
  #| (self_, layer, scope, build) => self_.getOrElseMemoize(layer, scope, build)

///|
#module("effect/Layer")
extern "js" fn ffi_layer_build(self_ : @ffi.Js) -> @ffi.Js = "build"

///|
#module("effect/Layer")
extern "js" fn ffi_layer_build_with_scope(
  self_ : @ffi.Js,
  scope : Scope,
) -> @ffi.Js = "buildWithScope"

///|
#module("effect/Layer")
extern "js" fn ffi_layer_succeed_context(context : Context) -> @ffi.Js = "succeedContext"

///|
#module("effect/Layer")
extern "js" fn ffi_layer_sync_context(evaluate : LazyArg) -> @ffi.Js = "syncContext"

///|
#module("effect/Layer")
extern "js" fn ffi_layer_effect_context(effect : @ffi.Js) -> @ffi.Js = "effectContext"

///|
#module("effect/Layer")
extern "js" fn ffi_layer_suspend(evaluate : () -> @ffi.Js) -> @ffi.Js = "suspend"

///|
#module("effect/Layer")
extern "js" fn ffi_layer_merge(self_ : @ffi.Js, that : @ffi.Js) -> @ffi.Js = "merge"

///|
#module("effect/Layer")
extern "js" fn ffi_layer_flat_map(self_ : @ffi.Js, f : LayerF) -> @ffi.Js = "flatMap"

///|
#module("effect/Layer")
extern "js" fn ffi_layer_update_service(
  layer : @ffi.Js,
  service : Key,
  f : LayerF,
) -> @ffi.Js = "updateService"

///|
#module("effect/Layer")
extern "js" fn ffi_layer_satisfies_success_type() -> LayerSatisfiesSuccessTypeOut = "satisfiesSuccessType"

///|
#module("effect/Layer")
extern "js" fn ffi_layer_satisfies_error_type() -> LayerSatisfiesErrorTypeOut = "satisfiesErrorType"

///|
#module("effect/Layer")
extern "js" fn ffi_layer_satisfies_services_type() -> LayerSatisfiesServicesTypeOut = "satisfiesServicesType"

///|
extern "js" fn ffi_opts_layer_options(
  root : @ffi.Js,
  sampled : @ffi.Js,
) -> @ffi.Js =
  #| (root, sampled) => {
  #|   const _o = {};
  #|   if (root !== undefined) _o["root"] = root;
  #|   if (sampled !== undefined) _o["sampled"] = sampled;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/Layer")
extern "js" fn ffi_layer_span(name : String, options : @ffi.Js) -> @ffi.Js = "span"

///|
#module("effect/Layer")
extern "js" fn ffi_layer_parent_span(span : AnySpan) -> @ffi.Js = "parentSpan"

///|
extern "js" fn ffi_opts_layer_options_2(
  root : @ffi.Js,
  sampled : @ffi.Js,
) -> @ffi.Js =
  #| (root, sampled) => {
  #|   const _o = {};
  #|   if (root !== undefined) _o["root"] = root;
  #|   if (sampled !== undefined) _o["sampled"] = sampled;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/Layer")
extern "js" fn ffi_layer_with_span(
  self_ : @ffi.Js,
  name : String,
  options : @ffi.Js,
) -> @ffi.Js = "withSpan"

///|
#module("effect/Layer")
extern "js" fn ffi_layer_with_parent_span(
  self_ : @ffi.Js,
  span : AnySpan,
  options : @ffi.Js,
) -> @ffi.Js = "withParentSpan"

///|
#module("effect/LayerMap")
extern "js" fn ffi_layer_map_make(
  lookup : LayerMapLookup,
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
extern "js" fn ffi_layer_map_service() -> LayerMapServiceOut = "Service"

///|
extern "js" fn ffi_opts_layer_ref_options(
  idle_time_to_live : @ffi.Js,
) -> @ffi.Js =
  #| (idleTimeToLive) => {
  #|   const _o = {};
  #|   if (idleTimeToLive !== undefined) _o["idleTimeToLive"] = idleTimeToLive;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/LayerRef")
extern "js" fn ffi_layer_ref_make(
  layer : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "make"

///|
#module("effect/LayerRef")
extern "js" fn ffi_layer_ref_service() -> LayerRefServiceOut = "Service"

///|
#module("effect/ManagedRuntime")
extern "js" fn ffi_managed_runtime_is_managed_runtime(
  input : ManagedRuntimeInput,
) -> Bool = "isManagedRuntime"

///|
#module("effect/RcMap")
extern "js" fn ffi_rc_map_make(options : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/RcMap")
extern "js" fn ffi_rc_map_get(self_ : RcMap, key : @ffi.Js) -> @ffi.Js = "get"

///|
#module("effect/RcMap")
extern "js" fn ffi_rc_map_get_option(self_ : RcMap, key : @ffi.Js) -> @ffi.Js = "getOption"

///|
#module("effect/RcMap")
extern "js" fn ffi_rc_map_keys(self_ : RcMap) -> @ffi.Js = "keys"

///|
#module("effect/RcMap")
extern "js" fn ffi_rc_map_invalidate(self_ : RcMap, key : @ffi.Js) -> @ffi.Js = "invalidate"

///|
#module("effect/RcMap")
extern "js" fn ffi_rc_map_has(self_ : RcMap, key : @ffi.Js) -> @ffi.Js = "has"

///|
#module("effect/RcMap")
extern "js" fn ffi_rc_map_touch(self_ : RcMap, key : @ffi.Js) -> @ffi.Js = "touch"

///|
#module("effect/RcRef")
extern "js" fn ffi_rc_ref_make(options : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/RcRef")
extern "js" fn ffi_rc_ref_get(self_ : RcRef) -> @ffi.Js = "get"

///|
#module("effect/RcRef")
extern "js" fn ffi_rc_ref_invalidate(self_ : RcRef) -> @ffi.Js = "invalidate"

///|
#module("effect/Request")
extern "js" fn ffi_request_is_request(u : RequestU) -> Bool = "isRequest"

///|
#module("effect/Request")
extern "js" fn ffi_request_of() -> Constructor = "of"

///|
#module("effect/Request")
extern "js" fn ffi_request_tagged(tag : RequestTag) -> Constructor = "tagged"

///|
#module("effect/Request")
extern "js" fn ffi_request_tagged_class(tag : @ffi.Js) -> RequestTaggedClassOut = "TaggedClass"

///|
#module("effect/Request")
extern "js" fn ffi_entry_complete(self_ : Entry, result : @ffi.Js) -> @ffi.Js = "complete"

///|
#module("effect/Request")
extern "js" fn ffi_entry_complete_effect(
  self_ : Entry,
  effect : @ffi.Js,
) -> @ffi.Js = "completeEffect"

///|
#module("effect/Request")
extern "js" fn ffi_entry_fail(self_ : Entry, error : EffectError) -> @ffi.Js = "fail"

///|
#module("effect/Request")
extern "js" fn ffi_entry_fail_cause(
  self_ : Entry,
  cause : EffectCause,
) -> @ffi.Js = "failCause"

///|
#module("effect/Request")
extern "js" fn ffi_entry_succeed(self_ : Entry, value : Success) -> @ffi.Js = "succeed"

///|
#module("effect/Request")
extern "js" fn ffi_request_make_entry(options : RequestOptions) -> Entry = "makeEntry"

///|
#module("effect/RequestResolver")
extern "js" fn ffi_request_resolver_is_request_resolver(
  u : RequestResolverU,
) -> Bool = "isRequestResolver"

///|
#module("effect/RequestResolver")
extern "js" fn ffi_request_resolver_make_with(
  options : @ffi.Js,
) -> RequestResolver = "makeWith"

///|
#module("effect/RequestResolver")
extern "js" fn ffi_request_resolver_make(
  run_all : RequestResolverRunAll,
) -> RequestResolver = "make"

///|
#module("effect/RequestResolver")
extern "js" fn ffi_request_resolver_make_grouped(
  options : RequestResolverOptions,
) -> RequestResolver = "makeGrouped"

///|
#module("effect/RequestResolver")
extern "js" fn ffi_request_resolver_from_function(
  f : RequestResolverF,
) -> RequestResolver = "fromFunction"

///|
#module("effect/RequestResolver")
extern "js" fn ffi_request_resolver_from_function_batched(
  f : RequestResolverF,
) -> RequestResolver = "fromFunctionBatched"

///|
#module("effect/RequestResolver")
extern "js" fn ffi_request_resolver_from_effect(
  f : RequestResolverF,
) -> RequestResolver = "fromEffect"

///|
#module("effect/RequestResolver")
extern "js" fn ffi_request_resolver_from_effect_tagged() -> RequestResolverFromEffectTaggedOut = "fromEffectTagged"

///|
#module("effect/RequestResolver")
extern "js" fn ffi_request_resolver_set_delay_effect(
  self_ : RequestResolver,
  delay : @ffi.Js,
) -> RequestResolver = "setDelayEffect"

///|
#module("effect/RequestResolver")
extern "js" fn ffi_request_resolver_set_delay(
  self_ : RequestResolver,
  duration : @ffi.Js,
) -> RequestResolver = "setDelay"

///|
#module("effect/RequestResolver")
extern "js" fn ffi_request_resolver_around(
  self_ : RequestResolver,
  before : RequestResolverBefore,
  after : RequestResolverAfter,
) -> RequestResolver = "around"

///|
#module("effect/RequestResolver")
extern "js" fn ffi_request_resolver_batch_n(
  self_ : RequestResolver,
  n : Int32,
) -> RequestResolver = "batchN"

///|
#module("effect/RequestResolver")
extern "js" fn ffi_request_resolver_grouped(
  self_ : RequestResolver,
  f : RequestResolverF,
) -> RequestResolver = "grouped"

///|
#module("effect/RequestResolver")
extern "js" fn ffi_request_resolver_race(
  self_ : RequestResolver,
  that : RequestResolver,
) -> RequestResolver = "race"

///|
#module("effect/RequestResolver")
extern "js" fn ffi_request_resolver_with_span(
  self_ : RequestResolver,
  name : String,
  options : @ffi.Js,
) -> RequestResolver = "withSpan"

///|
#module("effect/RequestResolver")
extern "js" fn ffi_request_resolver_as_cache(
  self_ : RequestResolver,
  options : @ffi.Js,
) -> @ffi.Js = "asCache"

///|
#module("effect/RequestResolver")
extern "js" fn ffi_request_resolver_with_cache(
  self_ : RequestResolver,
  options : @ffi.Js,
) -> @ffi.Js = "withCache"

///|
#module("effect/RequestResolver")
extern "js" fn ffi_request_resolver_persisted(
  self_ : RequestResolver,
  options : @ffi.Js,
) -> @ffi.Js = "persisted"

///|
#module("effect/Resource")
extern "js" fn ffi_resource_is_resource(u : ResourceU) -> Bool = "isResource"

///|
#module("effect/Resource")
extern "js" fn ffi_resource_manual(acquire : @ffi.Js) -> @ffi.Js = "manual"

///|
#module("effect/Resource")
extern "js" fn ffi_resource_auto(
  acquire : @ffi.Js,
  policy : EffectSchedule,
) -> @ffi.Js = "auto"

///|
#module("effect/Resource")
extern "js" fn ffi_resource_get(self_ : Resource) -> @ffi.Js = "get"

///|
#module("effect/Resource")
extern "js" fn ffi_resource_refresh(self_ : Resource) -> @ffi.Js = "refresh"

///|
extern "js" fn ffi_svc_interrupt_exit_code_to_string(
  self_ : InterruptExitCode,
  radix : @ffi.Js,
) -> @ffi.Js =
  #| (self_, radix) => self_.toString(radix)

///|
extern "js" fn ffi_svc_interrupt_exit_code_to_fixed(
  self_ : InterruptExitCode,
  fraction_digits : @ffi.Js,
) -> @ffi.Js =
  #| (self_, fractionDigits) => self_.toFixed(fractionDigits)

///|
extern "js" fn ffi_svc_interrupt_exit_code_to_exponential(
  self_ : InterruptExitCode,
  fraction_digits : @ffi.Js,
) -> @ffi.Js =
  #| (self_, fractionDigits) => self_.toExponential(fractionDigits)

///|
extern "js" fn ffi_svc_interrupt_exit_code_to_precision(
  self_ : InterruptExitCode,
  precision : @ffi.Js,
) -> @ffi.Js =
  #| (self_, precision) => self_.toPrecision(precision)

///|
extern "js" fn ffi_svc_interrupt_exit_code_value_of(
  self_ : InterruptExitCode,
) -> @ffi.Js =
  #| (self_) => self_.valueOf()

///|
extern "js" fn ffi_svc_interrupt_exit_code_to_locale_string(
  self_ : InterruptExitCode,
  locales : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, locales, options) => self_.toLocaleString(locales, options)

///|
#module("effect/Runtime")
extern "js" fn ffi_runtime_default_teardown(
  exit : EffectExit,
  on_exit : (@ffi.Js) -> @ffi.Js,
) -> Unit = "defaultTeardown"

///|
#module("effect/Runtime")
extern "js" fn ffi_runtime_make_run_main(f : RuntimeF) -> RuntimeMakeRunMainOut = "makeRunMain"

///|
#module("effect/Runtime")
extern "js" fn ffi_runtime_get_error_exit_code(u : RuntimeU) -> Double = "getErrorExitCode"

///|
#module("effect/Runtime")
extern "js" fn ffi_runtime_get_error_reported(u : RuntimeU) -> Bool = "getErrorReported"

///|
#module("effect/Scope")
extern "js" fn ffi_scope_make(finalizer_strategy : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/Scope")
extern "js" fn ffi_scope_make_unsafe(finalizer_strategy : @ffi.Js) -> Closeable = "makeUnsafe"

///|
#module("effect/Scope")
extern "js" fn ffi_effect_provide(self_ : @ffi.Js, value : Scope) -> @ffi.Js = "provide"

///|
#module("effect/Scope")
extern "js" fn ffi_scope_add_finalizer_exit(
  scope : Scope,
  finalizer : ScopeFinalizer,
) -> @ffi.Js = "addFinalizerExit"

///|
#module("effect/Scope")
extern "js" fn ffi_scope_fork(
  scope : Scope,
  finalizer_strategy : @ffi.Js,
) -> @ffi.Js = "fork"

///|
#module("effect/Scope")
extern "js" fn ffi_scope_fork_unsafe(
  scope : Scope,
  finalizer_strategy : @ffi.Js,
) -> Closeable = "forkUnsafe"

///|
#module("effect/Scope")
extern "js" fn ffi_closeable_close(
  self_ : Closeable,
  exit : EffectExit,
) -> @ffi.Js = "close"

///|
#module("effect/Scope")
extern "js" fn ffi_closeable_close_unsafe(
  self_ : Closeable,
  exit : EffectExit,
) -> @ffi.Js = "closeUnsafe"

///|
#module("effect/ScopedRef")
extern "js" fn ffi_scoped_ref_from_acquire(acquire : @ffi.Js) -> @ffi.Js = "fromAcquire"

///|
#module("effect/ScopedRef")
extern "js" fn ffi_scoped_ref_get_unsafe(
  self_ : ScopedRef,
) -> ScopedRefGetUnsafeOut = "getUnsafe"

///|
#module("effect/ScopedRef")
extern "js" fn ffi_scoped_ref_get(self_ : ScopedRef) -> @ffi.Js = "get"

///|
#module("effect/ScopedRef")
extern "js" fn ffi_scoped_ref_make(evaluate : LazyArg) -> @ffi.Js = "make"

///|
#module("effect/ScopedRef")
extern "js" fn ffi_scoped_ref_set(
  self_ : ScopedRef,
  acquire : @ffi.Js,
) -> @ffi.Js = "set"
