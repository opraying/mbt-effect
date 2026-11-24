// Generated FFI declarations by scripts/gen-effect.mjs for Vitest. Do not edit.

///|
extern "js" fn ffi_add_equality_testers_run() -> @ffi.Js =
  #| () => import("@effect/vitest").then((m) => m.addEqualityTesters())

///|
extern "js" fn ffi_before_all_run(
  fn_ : () -> @ffi.Js,
  timeout : @ffi.Js,
) -> @ffi.Js =
  #| (arg_fn, timeout) => import("@effect/vitest").then((m) => m.beforeAll(arg_fn, timeout))

///|
extern "js" fn ffi_before_each_run(
  fn_ : () -> @ffi.Js,
  timeout : @ffi.Js,
) -> @ffi.Js =
  #| (arg_fn, timeout) => import("@effect/vitest").then((m) => m.beforeEach(arg_fn, timeout))

///|
extern "js" fn ffi_effect_run(
  name : @ffi.Js,
  self_ : () -> @ffi.Js,
  timeout : @ffi.Js,
) -> @ffi.Js =
  #| (name, arg_self, timeout) => import("@effect/vitest").then((m) => m.effect(name, arg_self, timeout))

///|
extern "js" fn ffi_live_run(
  name : @ffi.Js,
  self_ : () -> @ffi.Js,
  timeout : @ffi.Js,
) -> @ffi.Js =
  #| (name, arg_self, timeout) => import("@effect/vitest").then((m) => m.live(name, arg_self, timeout))

///|
extern "js" fn ffi_opts_vitest_options(
  concurrent : @ffi.Js,
  memo_map : @ffi.Js,
  timeout : @ffi.Js,
  exclude_test_services : @ffi.Js,
  build_per_test : @ffi.Js,
) -> @ffi.Js =
  #| (concurrent, memoMap, timeout, excludeTestServices, buildPerTest) => {
  #|   const _o = {};
  #|   if (concurrent !== undefined) _o["concurrent"] = concurrent;
  #|   if (memoMap !== undefined) _o["memoMap"] = memoMap;
  #|   if (timeout !== undefined) _o["timeout"] = timeout;
  #|   if (excludeTestServices !== undefined) _o["excludeTestServices"] = excludeTestServices;
  #|   if (buildPerTest !== undefined) _o["buildPerTest"] = buildPerTest;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_layer_run(layer : @ffi.Js, options : @ffi.Js) -> @ffi.Js =
  #| (layer_, options) => import("@effect/vitest").then((m) => m.layer(layer_, options))

///|
extern "js" fn ffi_prop_run(
  name : @ffi.Js,
  arbitraries : @ffi.Js,
  self_ : @ffi.Js,
  timeout : @ffi.Js,
) -> @ffi.Js =
  #| (name, arbitraries, arg_self, timeout) => import("@effect/vitest").then((m) => m.prop(name, arbitraries, arg_self, timeout))

///|
extern "js" fn ffi_it_run(
  name : @ffi.Js,
  fn_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (name, arg_fn, options) => import("@effect/vitest").then((m) => m.it(name, arg_fn, options))

///|
extern "js" fn ffi_make_methods_run(it : @ffi.Js) -> @ffi.Js =
  #| (it) => import("@effect/vitest").then((m) => m.makeMethods(it))

///|
extern "js" fn ffi_describe_wrapped_run(
  name : @ffi.Js,
  f : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js =
  #| (name, f) => import("@effect/vitest").then((m) => m.describeWrapped(name, f))

///|
extern "js" fn ffi_after_all_run(
  fn_ : () -> @ffi.Js,
  timeout : @ffi.Js,
) -> @ffi.Js =
  #| (arg_fn, timeout) => import("@effect/vitest").then((m) => m.afterAll(arg_fn, timeout))

///|
extern "js" fn ffi_after_each_run(
  fn_ : () -> @ffi.Js,
  timeout : @ffi.Js,
) -> @ffi.Js =
  #| (arg_fn, timeout) => import("@effect/vitest").then((m) => m.afterEach(arg_fn, timeout))

///|
extern "js" fn ffi_around_all_run(
  fn_ : () -> @ffi.Js,
  timeout : @ffi.Js,
) -> @ffi.Js =
  #| (arg_fn, timeout) => import("@effect/vitest").then((m) => m.aroundAll(arg_fn, timeout))

///|
extern "js" fn ffi_around_each_run(
  fn_ : () -> @ffi.Js,
  timeout : @ffi.Js,
) -> @ffi.Js =
  #| (arg_fn, timeout) => import("@effect/vitest").then((m) => m.aroundEach(arg_fn, timeout))

///|
extern "js" fn ffi_on_test_failed_run(
  fn_ : () -> @ffi.Js,
  timeout : @ffi.Js,
) -> @ffi.Js =
  #| (arg_fn, timeout) => import("@effect/vitest").then((m) => m.onTestFailed(arg_fn, timeout))

///|
extern "js" fn ffi_on_test_finished_run(
  fn_ : () -> @ffi.Js,
  timeout : @ffi.Js,
) -> @ffi.Js =
  #| (arg_fn, timeout) => import("@effect/vitest").then((m) => m.onTestFinished(arg_fn, timeout))

///|
extern "js" fn ffi_expect_type_of_run(actual : @ffi.Js) -> @ffi.Js =
  #| (actual) => import("@effect/vitest").then((m) => m.expectTypeOf(actual))

///|
extern "js" fn ffi_assert__run(
  expression : @ffi.Js,
  message : @ffi.Js,
) -> @ffi.Js =
  #| (expression, message) => import("@effect/vitest").then((m) => m.assert(expression, message))

///|
extern "js" fn ffi_assert_type_run(value : @ffi.Js) -> @ffi.Js =
  #| (value) => import("@effect/vitest").then((m) => m.assertType(value))

///|
extern "js" fn ffi_create_expect_run(test_ : @ffi.Js) -> @ffi.Js =
  #| (arg_test) => import("@effect/vitest").then((m) => m.createExpect(arg_test))

///|
extern "js" fn ffi_describe_run(
  name : @ffi.Js,
  fn_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (name, arg_fn, options) => import("@effect/vitest").then((m) => m.describe(name, arg_fn, options))

///|
extern "js" fn ffi_expect_run(val : @ffi.Js, message : @ffi.Js) -> @ffi.Js =
  #| (val, message) => import("@effect/vitest").then((m) => m.expect(val, message))

///|
extern "js" fn ffi_inject_run(key : @ffi.Js) -> @ffi.Js =
  #| (key) => import("@effect/vitest").then((m) => m.inject(key))

///|
extern "js" fn ffi_record_artifact_run(
  task : @ffi.Js,
  artifact : @ffi.Js,
) -> @ffi.Js =
  #| (task, artifact) => import("@effect/vitest").then((m) => m.recordArtifact(task, artifact))

///|
extern "js" fn ffi_should_run() -> @ffi.Js =
  #| () => import("@effect/vitest").then((m) => m.should())

///|
extern "js" fn ffi_suite_run(
  name : @ffi.Js,
  fn_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (name, arg_fn, options) => import("@effect/vitest").then((m) => m.suite(name, arg_fn, options))

///|
extern "js" fn ffi_test__run(
  name : @ffi.Js,
  fn_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (name, arg_fn, options) => import("@effect/vitest").then((m) => m.test(name, arg_fn, options))

///|
extern "js" fn ffi_utils_fail_run(message : @ffi.Js) -> @ffi.Js =
  #| (message) => import("@effect/vitest/utils").then((m) => m.fail(message))
