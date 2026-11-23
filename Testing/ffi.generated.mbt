// Generated FFI declarations by scripts/gen-effect.mjs for Testing. Do not edit.

///|
#module("effect/Arbitrary")
extern "js" fn ffi_arbitrary_is_arbitrary(u : @ffi.Js) -> @ffi.Js = "isArbitrary"

///|
#module("effect/Arbitrary")
extern "js" fn ffi_arbitrary_configure_global(options : @ffi.Js) -> @ffi.Js = "configureGlobal"

///|
#module("effect/Arbitrary")
extern "js" fn ffi_arbitrary_filter_map(
  self_ : @ffi.Js,
  f : @ffi.Js,
) -> @ffi.Js = "filterMap"

///|
#module("effect/Arbitrary")
extern "js" fn ffi_arbitrary_all(input : @ffi.Js) -> @ffi.Js = "all"

///|
extern "js" fn ffi_svc_console_clear(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.clear()

///|
extern "js" fn ffi_svc_console_count(
  self_ : @ffi.Js,
  label : @ffi.Js,
) -> @ffi.Js =
  #| (self_, label) => self_.count(label)

///|
extern "js" fn ffi_svc_console_count_reset(
  self_ : @ffi.Js,
  label : @ffi.Js,
) -> @ffi.Js =
  #| (self_, label) => self_.countReset(label)

///|
extern "js" fn ffi_svc_console_dir(
  self_ : @ffi.Js,
  item : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, item, options) => self_.dir(item, options)

///|
extern "js" fn ffi_svc_console_group_end(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.groupEnd()

///|
extern "js" fn ffi_svc_console_table(
  self_ : @ffi.Js,
  tabular_data : @ffi.Js,
  properties : @ffi.Js,
) -> @ffi.Js =
  #| (self_, tabularData, properties) => self_.table(tabularData, properties)

///|
extern "js" fn ffi_svc_console_time(
  self_ : @ffi.Js,
  label : @ffi.Js,
) -> @ffi.Js =
  #| (self_, label) => self_.time(label)

///|
extern "js" fn ffi_svc_console_time_end(
  self_ : @ffi.Js,
  label : @ffi.Js,
) -> @ffi.Js =
  #| (self_, label) => self_.timeEnd(label)

///|
#module("effect/Console")
extern "js" fn ffi_console_with(f : @ffi.Js) -> @ffi.Js = "consoleWith"

///|
#module("effect/Console")
extern "js" fn ffi_console_count(label : @ffi.Js) -> @ffi.Js = "count"

///|
#module("effect/Console")
extern "js" fn ffi_console_count_reset(label : @ffi.Js) -> @ffi.Js = "countReset"

///|
#module("effect/Console")
extern "js" fn ffi_console_dir(item : @ffi.Js, options : @ffi.Js) -> @ffi.Js = "dir"

///|
#module("effect/Console")
extern "js" fn ffi_console_group(options : @ffi.Js) -> @ffi.Js = "group"

///|
#module("effect/Console")
extern "js" fn ffi_console_table(
  tabular_data : @ffi.Js,
  properties : @ffi.Js,
) -> @ffi.Js = "table"

///|
#module("effect/Console")
extern "js" fn ffi_console_time(label : @ffi.Js) -> @ffi.Js = "time"

///|
#module("effect/Console")
extern "js" fn ffi_console_with_group(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "withGroup"

///|
#module("effect/Console")
extern "js" fn ffi_console_with_time(
  self_ : @ffi.Js,
  label : @ffi.Js,
) -> @ffi.Js = "withTime"

///|
#module("effect/testing/TestClock")
extern "js" fn ffi_test_clock_make(options : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/testing/TestClock")
extern "js" fn ffi_test_clock_with(f : @ffi.Js) -> @ffi.Js = "testClockWith"
