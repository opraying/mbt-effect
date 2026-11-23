///|
#module("effect/Cron")
extern "js" fn ffi_cron_parse(expr : String, tz : String?) -> @ffi.Js = "parse"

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
