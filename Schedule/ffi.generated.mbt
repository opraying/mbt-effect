// Generated FFI declarations by scripts/gen-effect.mjs for Schedule. Do not edit.

///|
#module("effect/Schedule")
extern "js" fn ffi_is_schedule(u : ScheduleU) -> Bool = "isSchedule"

///|
#module("effect/Schedule")
extern "js" fn ffi_to_step(schedule : @ffi.Js) -> @ffi.Js = "toStep"

///|
#module("effect/Schedule")
extern "js" fn ffi_to_step_with_metadata(schedule : @ffi.Js) -> @ffi.Js = "toStepWithMetadata"

///|
#module("effect/Schedule")
extern "js" fn ffi_to_step_with_sleep(schedule : @ffi.Js) -> @ffi.Js = "toStepWithSleep"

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
extern "js" fn ffi_duration(duration_input : @ffi.Js) -> @ffi.Js = "duration"

///|
#module("effect/Schedule")
extern "js" fn ffi_during(duration : @ffi.Js) -> @ffi.Js = "during"

///|
#module("effect/Schedule")
extern "js" fn ffi_fibonacci(one : @ffi.Js) -> @ffi.Js = "fibonacci"

///|
#module("effect/Schedule")
extern "js" fn ffi_schedule_modify_delay(
  self_ : @ffi.Js,
  f : ScheduleF,
) -> @ffi.Js = "modifyDelay"

///|
#module("effect/Schedule")
extern "js" fn ffi_schedule_tap_2(self_ : @ffi.Js, f : ScheduleF) -> @ffi.Js = "tap"

///|
#module("effect/Schedule")
extern "js" fn ffi_windowed(interval : @ffi.Js) -> @ffi.Js = "windowed"

///|
#module("effect/Schedule")
extern "js" fn ffi_set_input_type() -> ScheduleSetInputTypeOut = "setInputType"
