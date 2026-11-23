// Generated FFI declarations by scripts/gen-effect.mjs for Testing. Do not edit.

///|
#module("effect/Arbitrary")
extern "js" fn ffi_arbitrary_is_arbitrary(u : @ffi.Js) -> Bool = "isArbitrary"

///|
#module("effect/Arbitrary")
extern "js" fn ffi_arbitrary_configure_global(options : GlobalOptions) -> Unit = "configureGlobal"

///|
#module("effect/Arbitrary")
extern "js" fn ffi_testing_arbitrary_filter_map(
  self_ : TestingArbitrary,
  f : Filter,
) -> TestingArbitrary = "filterMap"

///|
#module("effect/Arbitrary")
extern "js" fn ffi_arbitrary_all(input : @ffi.Js) -> TestingArbitrary = "all"

///|
extern "js" fn ffi_svc_console_clear(self_ : Console) -> @ffi.Js =
  #| (self_) => self_.clear()

///|
extern "js" fn ffi_svc_console_count(
  self_ : Console,
  label : @ffi.Js,
) -> @ffi.Js =
  #| (self_, label) => self_.count(label)

///|
extern "js" fn ffi_svc_console_count_reset(
  self_ : Console,
  label : @ffi.Js,
) -> @ffi.Js =
  #| (self_, label) => self_.countReset(label)

///|
extern "js" fn ffi_svc_console_dir(
  self_ : Console,
  item : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, item, options) => self_.dir(item, options)

///|
extern "js" fn ffi_svc_console_group_end(self_ : Console) -> @ffi.Js =
  #| (self_) => self_.groupEnd()

///|
extern "js" fn ffi_svc_console_table(
  self_ : Console,
  tabular_data : @ffi.Js,
  properties : @ffi.Js,
) -> @ffi.Js =
  #| (self_, tabularData, properties) => self_.table(tabularData, properties)

///|
extern "js" fn ffi_svc_console_time(
  self_ : Console,
  label : @ffi.Js,
) -> @ffi.Js =
  #| (self_, label) => self_.time(label)

///|
extern "js" fn ffi_svc_console_time_end(
  self_ : Console,
  label : @ffi.Js,
) -> @ffi.Js =
  #| (self_, label) => self_.timeEnd(label)

///|
#module("effect/Console")
extern "js" fn ffi_console_with(f : (@ffi.Js) -> @ffi.Js) -> @ffi.Js = "consoleWith"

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
extern "js" fn ffi_opts_console_options(
  label : @ffi.Js,
  collapsed : @ffi.Js,
) -> @ffi.Js =
  #| (label, collapsed) => {
  #|   const _o = {};
  #|   if (label !== undefined) _o["label"] = label;
  #|   if (collapsed !== undefined) _o["collapsed"] = collapsed;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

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
extern "js" fn ffi_opts_console_options_2(
  label : @ffi.Js,
  collapsed : @ffi.Js,
) -> @ffi.Js =
  #| (label, collapsed) => {
  #|   const _o = {};
  #|   if (label !== undefined) _o["label"] = label;
  #|   if (collapsed !== undefined) _o["collapsed"] = collapsed;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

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
extern "js" fn ffi_opts_test_clock_options(warning_delay : @ffi.Js) -> @ffi.Js =
  #| (warningDelay) => {
  #|   const _o = {};
  #|   if (warningDelay !== undefined) _o["warningDelay"] = warningDelay;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/testing/TestClock")
extern "js" fn ffi_test_clock_make(options : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/testing/TestClock")
extern "js" fn ffi_test_clock_with(f : TestClockF) -> @ffi.Js = "testClockWith"
