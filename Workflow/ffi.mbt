///|
#module("effect/workflow/Workflow")
extern "js" fn ffi_wf_make(tag : String, options : @ffi.Js) -> @ffi.Js = "make"

///|
extern "js" fn ffi_wf_options(
  payload : @ffi.Js,
  success : @ffi.Js,
  error : @ffi.Js,
  idempotency_key : (@ffi.Js) -> String,
) -> @ffi.Js =
  #| (payload, success, error, idempotencyKey) => (error === undefined ? { payload, success, idempotencyKey } : { payload, success, error, idempotencyKey })

///|
extern "js" fn ffi_wf_to_layer(
  wf : @ffi.Js,
  execute : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js =
  #| (wf, execute) => wf.toLayer((payload) => execute(payload))

///|
extern "js" fn ffi_wf_execute(wf : @ffi.Js, payload : @ffi.Js) -> @ffi.Js =
  #| (wf, payload) => wf.execute(payload)

///|
#module("effect/workflow/Activity")
extern "js" fn ffi_activity_make(options : @ffi.Js) -> @ffi.Js = "make"

///|
extern "js" fn ffi_activity_options(
  name : String,
  success : @ffi.Js,
  error : @ffi.Js,
  execute : @ffi.Js,
) -> @ffi.Js =
  #| (name, success, error, execute) => (error === undefined ? { name, success, execute } : { name, success, error, execute })

///|
#module("effect/workflow/DurableClock")
extern "js" fn ffi_durable_clock_sleep(options : @ffi.Js) -> @ffi.Js = "sleep"

///|
extern "js" fn ffi_durable_clock_opts(name : String, millis : Int32) -> @ffi.Js =
  #| (name, duration) => ({ name, duration })

///|
#module("effect/workflow/DurableDeferred")
extern "js" fn ffi_durable_deferred_make(
  name : String,
  options : @ffi.Js,
) -> @ffi.Js = "make"

///|
extern "js" fn ffi_durable_deferred_opts(
  success : @ffi.Js,
  error : @ffi.Js,
) -> @ffi.Js =
  #| (success, error) => (error === undefined ? { success } : { success, error })

///|
#module("effect/workflow/DurableDeferred")
extern "js" fn ffi_durable_deferred_token(dd : @ffi.Js) -> @ffi.Js = "token"

///|
#module("effect/workflow/DurableDeferred")
extern "js" fn ffi_durable_deferred_await(dd : @ffi.Js) -> @ffi.Js = "await"

///|
#module("effect/workflow/DurableDeferred")
extern "js" fn ffi_durable_deferred_succeed(
  dd : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "succeed"

///|
extern "js" fn ffi_durable_deferred_succeed_opts(
  token : String,
  value : @ffi.Js,
) -> @ffi.Js =
  #| (token, value) => ({ token, value })

///|
#module("effect/workflow/Workflow")
extern "js" fn ffi_wf_with_compensation(
  effect : @ffi.Js,
  compensation : (@ffi.Js, @ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "withCompensation"

///|
extern "js" fn ffi_wf_execution_id(wf : @ffi.Js, payload : @ffi.Js) -> @ffi.Js =
  #| (wf, payload) => wf.executionId(payload)

///|
extern "js" fn ffi_wf_interrupt(wf : @ffi.Js, exec_id : String) -> @ffi.Js =
  #| (wf, execId) => wf.interrupt(execId)

///|
#module("effect/workflow/DurableDeferred")
extern "js" fn ffi_dd_fail_typed(dd : @ffi.Js, options : @ffi.Js) -> @ffi.Js = "fail"

///|
extern "js" fn ffi_durable_deferred_fail_opts(
  token : String,
  error : @ffi.Js,
) -> @ffi.Js =
  #| (token, error) => ({ token, error })

///|
extern "js" fn ffi_wf_import_memory_layer() -> @ffi.Js =
  #| () => import("effect/workflow/WorkflowEngine").then((M) => M.layerMemory)

///|
extern "js" fn ffi_wf_name(wf : @ffi.Js) -> String =
  #| (wf) => String(wf._tag ?? wf.name ?? "")

///|
extern "js" fn ffi_wf_idempotency_key(
  wf : @ffi.Js,
  payload : @ffi.Js,
) -> String =
  #| (wf, payload) => String(wf.idempotencyKey(payload))

///|
extern "js" fn ffi_wf_payload_schema(wf : @ffi.Js) -> @ffi.Js =
  #| (wf) => wf.payloadSchema

///|
extern "js" fn ffi_wf_success_schema(wf : @ffi.Js) -> @ffi.Js =
  #| (wf) => wf.successSchema

///|
extern "js" fn ffi_wf_error_schema(wf : @ffi.Js) -> @ffi.Js =
  #| (wf) => wf.errorSchema

///|
extern "js" fn ffi_wf_poll(wf : @ffi.Js, execution_id : String) -> @ffi.Js =
  #| (wf, id) => wf.poll(id)

///|
extern "js" fn ffi_wf_result_is_complete(res : @ffi.Js) -> Bool =
  #| (res) => res !== null && typeof res === "object" && res._tag === "Complete" && res.exit !== null && typeof res.exit === "object"

///|
extern "js" fn ffi_wf_result_exit(res : @ffi.Js) -> @ffi.Js =
  #| (res) => res.exit

///|
extern "js" fn ffi_wf_resume(wf : @ffi.Js, execution_id : String) -> @ffi.Js =
  #| (wf, id) => wf.resume(id)

///|
extern "js" fn ffi_dd_name(dd : @ffi.Js) -> String =
  #| (dd) => String(dd.name ?? "")

///|
extern "js" fn ffi_dd_success_schema(dd : @ffi.Js) -> @ffi.Js =
  #| (dd) => dd.successSchema

///|
extern "js" fn ffi_dd_error_schema(dd : @ffi.Js) -> @ffi.Js =
  #| (dd) => dd.errorSchema

///|
extern "js" fn ffi_dd_with_activity_attempt(dd : @ffi.Js) -> @ffi.Js =
  #| (dd) => dd.withActivityAttempt

///|
extern "js" fn ffi_wf_export(spec : String, name : String) -> @ffi.Js =
  #| (spec, name) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   return req(spec)[name];
  #| }

///|
extern "js" fn ffi_wf_annotation_key(name : String) -> @ffi.Js =
  #| (name) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   return req("effect/Context").Service(name);
  #| }

///|
extern "js" fn ffi_wf_exit_succeed(value : @ffi.Js) -> @ffi.Js =
  #| (value) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   return req("effect/Exit").succeed(value);
  #| }

///|
extern "js" fn ffi_wf_exit_fail(error : @ffi.Js) -> @ffi.Js =
  #| (error) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   return req("effect/Exit").fail(error);
  #| }

///|
extern "js" fn ffi_activity_typed_make(
  name : String,
  success : @ffi.Js,
  error : @ffi.Js,
  execute : @ffi.Js,
) -> @ffi.Js =
  #| (name, success, error, execute) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   return req("effect/workflow/Activity").make({ name, success, error, execute });
  #| }

///|
extern "js" fn ffi_activity_name(act : @ffi.Js) -> String =
  #| (act) => String(act.name ?? "")

///|
extern "js" fn ffi_activity_success_schema(act : @ffi.Js) -> @ffi.Js =
  #| (act) => act.successSchema

///|
extern "js" fn ffi_activity_error_schema(act : @ffi.Js) -> @ffi.Js =
  #| (act) => act.errorSchema

///|
extern "js" fn ffi_activity_exit_schema(act : @ffi.Js) -> @ffi.Js =
  #| (act) => act.exitSchema

///|
extern "js" fn ffi_activity_exit_schema_partial(act : @ffi.Js) -> @ffi.Js =
  #| (act) => act.exitSchemaPartial

///|
extern "js" fn ffi_activity_annotations(act : @ffi.Js) -> @ffi.Js =
  #| (act) => act.annotations

///|
extern "js" fn ffi_activity_annotate(
  act : @ffi.Js,
  key : @ffi.Js,
  value : @ffi.Js,
) -> @ffi.Js =
  #| (act, key, value) => act.annotate(key, value)

///|
extern "js" fn ffi_activity_annotate_merge(
  act : @ffi.Js,
  annotations : @ffi.Js,
) -> @ffi.Js =
  #| (act, annotations) => act.annotateMerge(annotations)

///|
extern "js" fn ffi_activity_execute_prop(act : @ffi.Js) -> @ffi.Js =
  #| (act) => act.execute

///|
extern "js" fn ffi_activity_execute_encoded(act : @ffi.Js) -> @ffi.Js =
  #| (act) => act.executeEncoded

///|
extern "js" fn ffi_dc_deferred(dc : @ffi.Js) -> @ffi.Js =
  #| (dc) => dc.deferred

///|
extern "js" fn ffi_dd_exit_schema(dd : @ffi.Js) -> @ffi.Js =
  #| (dd) => dd.exitSchema

///|
extern "js" fn ffi_dd_into(eff : @ffi.Js, dd : @ffi.Js) -> @ffi.Js =
  #| (eff, dd) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   return req("effect/workflow/DurableDeferred").into(eff, dd);
  #| }

///|
extern "js" fn ffi_tp_make(
  wf_name : String,
  exec_id : String,
  def_name : String,
) -> @ffi.Js =
  #| (workflowName, executionId, deferredName) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   const TokenParsed = req("effect/workflow/DurableDeferred").TokenParsed;
  #|   return new TokenParsed({ workflowName, executionId, deferredName });
  #| }

///|
extern "js" fn ffi_tp_from_string_schema() -> @ffi.Js =
  #| () => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   return req("effect/workflow/DurableDeferred").TokenParsed.FromString;
  #| }

///|
extern "js" fn ffi_tp_workflow_name(tp : @ffi.Js) -> String =
  #| (tp) => String(tp.workflowName ?? "")

///|
extern "js" fn ffi_tp_execution_id(tp : @ffi.Js) -> String =
  #| (tp) => String(tp.executionId ?? "")

///|
extern "js" fn ffi_tp_deferred_name(tp : @ffi.Js) -> String =
  #| (tp) => String(tp.deferredName ?? "")

///|
extern "js" fn ffi_dq_typed_make(
  name : String,
  payload : @ffi.Js,
  idempotency_key : (@ffi.Js) -> String,
) -> @ffi.Js =
  #| (name, payload, idempotencyKey) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   return req("effect/workflow/DurableQueue").make({
  #|     name,
  #|     payload,
  #|     idempotencyKey: (p) => idempotencyKey(p),
  #|   });
  #| }

///|
extern "js" fn ffi_dq_name(dq : @ffi.Js) -> String =
  #| (dq) => String(dq.name ?? "")

///|
extern "js" fn ffi_dq_payload_schema(dq : @ffi.Js) -> @ffi.Js =
  #| (dq) => dq.payloadSchema

///|
extern "js" fn ffi_dq_idempotency_key(
  dq : @ffi.Js,
  payload : @ffi.Js,
) -> String =
  #| (dq, payload) => String(dq.idempotencyKey(payload))

///|
extern "js" fn ffi_dq_deferred(dq : @ffi.Js) -> @ffi.Js =
  #| (dq) => dq.deferred

///|
extern "js" fn ffi_wf_annotations(wf : @ffi.Js) -> @ffi.Js =
  #| (wf) => wf.annotations

///|
extern "js" fn ffi_wf_annotate(
  wf : @ffi.Js,
  key : @ffi.Js,
  value : @ffi.Js,
) -> @ffi.Js =
  #| (wf, key, value) => wf.annotate(key, value)

///|
extern "js" fn ffi_wf_annotate_merge(
  wf : @ffi.Js,
  annotations : @ffi.Js,
) -> @ffi.Js =
  #| (wf, annotations) => wf.annotateMerge(annotations)

///|
extern "js" fn ffi_wf_suspended_retry_schedule(wf : @ffi.Js) -> @ffi.Js =
  #| (wf) => wf.suspendedRetrySchedule

///|
extern "js" fn ffi_wf_complete_make(exit : @ffi.Js) -> @ffi.Js =
  #| (exit) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   const Complete = req("effect/workflow/Workflow").Complete;
  #|   return new Complete({ exit });
  #| }

///|
extern "js" fn ffi_wf_complete_schema(
  success : @ffi.Js,
  error : @ffi.Js,
) -> @ffi.Js =
  #| (success, error) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   return req("effect/workflow/Workflow").Complete.Schema({ success, error });
  #| }

///|
extern "js" fn ffi_wf_complete_exit(comp : @ffi.Js) -> @ffi.Js =
  #| (comp) => comp.exit

///|
extern "js" fn ffi_wf_suspended_make(
  cause : @ffi.Js,
  failed : @ffi.Js,
) -> @ffi.Js =
  #| (cause, failed) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   const Suspended = req("effect/workflow/Workflow").Suspended;
  #|   const opts = {};
  #|   if (cause !== undefined) opts.cause = cause;
  #|   if (failed !== undefined) opts.failed = failed;
  #|   return new Suspended(opts);
  #| }

///|
extern "js" fn ffi_wf_suspended_cause(susp : @ffi.Js) -> @ffi.Js =
  #| (susp) => susp.cause

///|
extern "js" fn ffi_wf_suspended_failed(susp : @ffi.Js) -> Bool =
  #| (susp) => Boolean(susp.failed)

///|
extern "js" fn ffi_we_register(
  engine : @ffi.Js,
  wf : @ffi.Js,
  execute : (@ffi.Js, @ffi.Js) -> @ffi.Js,
) -> @ffi.Js =
  #| (engine, wf, execute) => engine.register(wf, (payload, execId) => execute(payload, execId))

///|
extern "js" fn ffi_we_poll(
  engine : @ffi.Js,
  wf : @ffi.Js,
  execution_id : String,
) -> @ffi.Js =
  #| (engine, wf, executionId) => engine.poll(wf, executionId)

///|
extern "js" fn ffi_we_interrupt(
  engine : @ffi.Js,
  wf : @ffi.Js,
  execution_id : String,
) -> @ffi.Js =
  #| (engine, wf, executionId) => engine.interrupt(wf, executionId)

///|
extern "js" fn ffi_we_interrupt_unsafe(
  engine : @ffi.Js,
  wf : @ffi.Js,
  execution_id : String,
) -> @ffi.Js =
  #| (engine, wf, executionId) => engine.interruptUnsafe(wf, executionId)

///|
extern "js" fn ffi_we_resume(
  engine : @ffi.Js,
  wf : @ffi.Js,
  execution_id : String,
) -> @ffi.Js =
  #| (engine, wf, executionId) => engine.resume(wf, executionId)

///|
extern "js" fn ffi_we_activity_execute(
  engine : @ffi.Js,
  activity : @ffi.Js,
  attempt : Int32,
) -> @ffi.Js =
  #| (engine, activity, attempt) => engine.activityExecute(activity, attempt)

///|
extern "js" fn ffi_we_deferred_result(
  engine : @ffi.Js,
  deferred : @ffi.Js,
) -> @ffi.Js =
  #| (engine, deferred) => engine.deferredResult(deferred)

///|
extern "js" fn ffi_we_deferred_done(
  engine : @ffi.Js,
  deferred : @ffi.Js,
  workflow_name : String,
  execution_id : String,
  deferred_name : String,
  exit : @ffi.Js,
) -> @ffi.Js =
  #| (engine, deferred, workflowName, executionId, deferredName, exit) =>
  #|   engine.deferredDone(deferred, { workflowName, executionId, deferredName, exit })

///|
extern "js" fn ffi_we_schedule_clock(
  engine : @ffi.Js,
  wf : @ffi.Js,
  execution_id : String,
  clock : @ffi.Js,
) -> @ffi.Js =
  #| (engine, wf, executionId, clock) =>
  #|   engine.scheduleClock(wf, { executionId, clock })

///|
extern "js" fn ffi_wi_execution_id(wi : @ffi.Js) -> String =
  #| (wi) => String(wi.executionId ?? "")

///|
extern "js" fn ffi_wi_workflow(wi : @ffi.Js) -> @ffi.Js =
  #| (wi) => wi.workflow

///|
extern "js" fn ffi_wi_scope(wi : @ffi.Js) -> @ffi.Js =
  #| (wi) => wi.scope

///|
extern "js" fn ffi_wi_suspended(wi : @ffi.Js) -> Bool =
  #| (wi) => Boolean(wi.suspended)

///|
extern "js" fn ffi_wi_interrupted(wi : @ffi.Js) -> Bool =
  #| (wi) => Boolean(wi.interrupted)

///|
extern "js" fn ffi_wi_abandoned(wi : @ffi.Js) -> Bool =
  #| (wi) => Boolean(wi.abandoned)

///|
extern "js" fn ffi_wi_cause(wi : @ffi.Js) -> @ffi.Js =
  #| (wi) => wi.cause

///|
extern "js" fn ffi_wi_failed(wi : @ffi.Js) -> Bool =
  #| (wi) => Boolean(wi.failed)

///|
extern "js" fn ffi_wi_awaited_deferreds(wi : @ffi.Js) -> @ffi.Js =
  #| (wi) => Array.from(wi.awaitedDeferreds ?? [], ([k, v]) => [String(k), v])

///|
extern "js" fn ffi_wi_awaited_entry_key(entry : @ffi.Js) -> String =
  #| (entry) => String(entry[0] ?? "")

///|
extern "js" fn ffi_wi_awaited_entry_count(entry : @ffi.Js) -> @ffi.Js =
  #| (entry) => entry[1] ?? 0

///|
extern "js" fn ffi_wi_completed_deferreds(wi : @ffi.Js) -> @ffi.Js =
  #| (wi) => Array.from(wi.completedDeferreds ?? [], (k) => String(k))

///|
extern "js" fn ffi_wi_activity_state_count(wi : @ffi.Js) -> @ffi.Js =
  #| (wi) => wi.activityState?.count ?? 0

///|
extern "js" fn ffi_wi_activity_state_latch(wi : @ffi.Js) -> @ffi.Js =
  #| (wi) => wi.activityState?.latch
