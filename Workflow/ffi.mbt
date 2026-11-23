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
extern "js" fn ffi_wf_import_memory_layer() -> @ffi.Js =
  #| () => import("effect/workflow/WorkflowEngine").then((M) => M.layerMemory)
