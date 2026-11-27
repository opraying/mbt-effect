///|
#module("effect/Cron")
extern "js" fn ffi_cron_parse_raw(expr : String, tz : @ffi.Js) -> @ffi.Js = "parse"

///|
extern "js" fn ffi_cron_parse(
  expr : String,
  tz : @ffi.Js,
  parse_fn : (String, @ffi.Js) -> @ffi.Js,
) -> @ffi.Js =
  #| (expr, tz, parseFn) => {
  #|   try {
  #|     return parseFn(expr, tz);
  #|   } catch (e) {
  #|     return { _tag: "Failure", failure: e };
  #|   }
  #| }

///|
extern "js" fn ffi_cron_ok(res : @ffi.Js) -> Bool =
  #| (res) => res._tag === "Success"

///|
extern "js" fn ffi_cron_val(res : @ffi.Js) -> @ffi.Js =
  #| (res) => res.success

///|
extern "js" fn ffi_cron_err(res : @ffi.Js) -> @ffi.Js =
  #| (res) => res.failure

///|
#module("effect/Schedule")
extern "js" fn ffi_schedule_cron(cron : @ffi.Js) -> @ffi.Js = "cron"

///|
#module("effect/Schedule")
extern "js" fn ffi_schedule_from_step(step : @ffi.Js) -> @ffi.Js = "fromStep"

///|
#module("effect/Schedule")
extern "js" fn ffi_schedule_from_step_with_metadata(step : @ffi.Js) -> @ffi.Js = "fromStepWithMetadata"

///|
#module("effect/Schedule")
extern "js" fn ffi_schedule_identity() -> @ffi.Js = "identity"

///|
#module("effect/Schedule")
extern "js" fn ffi_schedule_passthrough(schedule : @ffi.Js) -> @ffi.Js = "passthrough"

///|
#module("effect/Schedule")
extern "js" fn ffi_schedule_up_to(
  schedule : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "upTo"

///|
extern "js" fn ffi_up_to_options(duration : @ffi.Js) -> @ffi.Js =
  #| (duration) => ({ duration })

///|
#module("effect/Schedule")
extern "js" fn ffi_schedule_add_delay(
  schedule : @ffi.Js,
  f : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "addDelay"

///|
#module("effect/Schedule")
extern "js" fn ffi_schedule_map(
  schedule : @ffi.Js,
  f : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "map"

///|
#module("effect/Schedule")
extern "js" fn ffi_schedule_tap(
  schedule : @ffi.Js,
  f : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "tap"

///|
extern "js" fn ffi_metadata_elapsed(metadata : @ffi.Js) -> Double =
  #| (metadata) => metadata.elapsed

///|
extern "js" fn ffi_metadata_duration(metadata : @ffi.Js) -> @ffi.Js =
  #| (metadata) => metadata.duration

///|
#module("effect/Schedule")
extern "js" fn ffi_schedule_concat(self_ : @ffi.Js, other : @ffi.Js) -> @ffi.Js = "concat"

///|
#module("effect/Schedule")
extern "js" fn ffi_schedule_concat_result(
  self_ : @ffi.Js,
  other : @ffi.Js,
) -> @ffi.Js = "concatResult"

///|
#module("effect/Schedule")
extern "js" fn ffi_schedule_modify_delay(
  self_ : @ffi.Js,
  f : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "modifyDelay"

///|
extern "js" fn ffi_sched_res_is_success(r : @ffi.Js) -> Bool =
  #| (r) => Boolean(r && r._tag === "Success")

///|
extern "js" fn ffi_sched_res_val(r : @ffi.Js) -> @ffi.Js =
  #| (r) => r._tag === "Success" ? r.success : r.failure
