// Hand-written JS FFI declarations for Vitest.

///|
extern "js" fn ffi_curated_vitest_import_prop(name : String) -> () -> @ffi.Js =
  #| (name) => () => import("@effect/vitest").then((m) => m[name])

///|
extern "js" fn ffi_curated_vitest_utils_2(
  fn_name : String,
  a : @ffi.Js,
  b : @ffi.Js,
  c : @ffi.Js,
) -> () -> @ffi.Js =
  #| (fnName, a, b, c) => () =>
  #|   import("@effect/vitest/utils").then((u) => {
  #|     if (c !== undefined) u[fnName](a, b, c);
  #|     else u[fnName](a, b);
  #|   })

///|
extern "js" fn ffi_curated_vitest_utils_1(
  fn_name : String,
  a : @ffi.Js,
  b : @ffi.Js,
) -> () -> @ffi.Js =
  #| (fnName, a, b) => () =>
  #|   import("@effect/vitest/utils").then((u) => {
  #|     if (b !== undefined) u[fnName](a, b);
  #|     else u[fnName](a);
  #|   })

///|
extern "js" fn ffi_curated_vitest_utils_does_not_throw(
  thunk : () -> Unit,
  message : @ffi.Js,
) -> () -> @ffi.Js =
  #| (thunk, message) => () =>
  #|   import("@effect/vitest/utils").then((u) => {
  #|     if (message !== undefined) u.doesNotThrow(thunk, message);
  #|     else u.doesNotThrow(thunk);
  #|   })

///|
extern "js" fn ffi_curated_vitest_utils_throws(
  thunk : () -> Unit,
  expected_err : @ffi.Js,
) -> () -> @ffi.Js =
  #| (thunk, expectedErr) => () =>
  #|   import("@effect/vitest/utils").then((u) => {
  #|     if (expectedErr !== undefined) u.throws(thunk, expectedErr);
  #|     else u.throws(thunk);
  #|   })

///|
#module("effect/Effect")
extern "js" fn ffi_vitest_effect_run_promise(eff : @ffi.Js) -> @ffi.Js = "runPromise"

///|
#module("effect/Option")
extern "js" fn ffi_vitest_option_some(value : @ffi.Js) -> @ffi.Js = "some"

///|
#module("effect/Option")
extern "js" fn ffi_vitest_option_none() -> @ffi.Js = "none"

///|
#module("effect/Result")
extern "js" fn ffi_vitest_result_succeed(value : @ffi.Js) -> @ffi.Js = "succeed"

///|
#module("effect/Result")
extern "js" fn ffi_vitest_result_fail(err : @ffi.Js) -> @ffi.Js = "fail"

///|
#module("effect/Exit")
extern "js" fn ffi_vitest_exit_succeed(value : @ffi.Js) -> @ffi.Js = "succeed"

///|
#module("effect/Exit")
extern "js" fn ffi_vitest_exit_fail_cause(cause : @ffi.Js) -> @ffi.Js = "failCause"

///|
#module("effect/Cause")
extern "js" fn ffi_vitest_cause_fail(err : @ffi.Js) -> @ffi.Js = "fail"

///|
#module("effect/Cause")
extern "js" fn ffi_vitest_cause_die(defect : @ffi.Js) -> @ffi.Js = "die"

///|
#module("effect/Cause")
extern "js" fn ffi_vitest_cause_interrupt() -> @ffi.Js = "interrupt"

///|
fn mk_vitest_cause(tag : Int32, payload : @ffi.Js) -> @ffi.Js {
  if tag == 0 {
    ffi_vitest_cause_fail(payload)
  } else if tag == 1 {
    ffi_vitest_cause_die(payload)
  } else {
    ffi_vitest_cause_interrupt()
  }
}

///|
extern "js" fn ffi_curated_vitest_utils_throws_async_raw(
  run_thunk : () -> @ffi.Js,
  expected_err : @ffi.Js,
) -> @ffi.Js =
  #| (runThunk, expectedErr) =>
  #|   import("@effect/vitest/utils").then((u) => u.throwsAsync(runThunk, expectedErr))

///|
fn ffi_curated_vitest_utils_throws_async(
  effect_thunk : () -> @ffi.Js,
  expected_err : @ffi.Js,
) -> () -> @ffi.Js {
  fn() {
    ffi_curated_vitest_utils_throws_async_raw(
      fn() { ffi_vitest_effect_run_promise(effect_thunk()) },
      expected_err,
    )
  }
}

///|
extern "js" fn ffi_curated_vitest_utils_assert_match(
  actual : String,
  pattern : String,
) -> () -> @ffi.Js =
  #| (actual, pattern) => () =>
  #|   import("@effect/vitest/utils").then((u) => {
  #|     u.assertMatch(actual, new RegExp(pattern));
  #|   })

///|
extern "js" fn ffi_curated_vitest_utils_assert_none_raw(
  opt : @ffi.Js,
) -> @ffi.Js =
  #| (opt) => import("@effect/vitest/utils").then((u) => { u.assertNone(opt); })

///|
fn ffi_curated_vitest_utils_assert_none(
  is_some : Bool,
  value : @ffi.Js,
) -> () -> @ffi.Js {
  fn() {
    let opt = if is_some {
      ffi_vitest_option_some(value)
    } else {
      ffi_vitest_option_none()
    }
    ffi_curated_vitest_utils_assert_none_raw(opt)
  }
}

///|
extern "js" fn ffi_curated_vitest_utils_assert_some_raw(
  opt : @ffi.Js,
  expected : @ffi.Js,
) -> @ffi.Js =
  #| (opt, expected) => import("@effect/vitest/utils").then((u) => { u.assertSome(opt, expected); })

///|
fn ffi_curated_vitest_utils_assert_some(
  is_some : Bool,
  value : @ffi.Js,
  expected : @ffi.Js,
) -> () -> @ffi.Js {
  fn() {
    let opt = if is_some {
      ffi_vitest_option_some(value)
    } else {
      ffi_vitest_option_none()
    }
    ffi_curated_vitest_utils_assert_some_raw(opt, expected)
  }
}

///|
extern "js" fn ffi_curated_vitest_utils_assert_result_raw(
  fn_name : String,
  res : @ffi.Js,
  expected : @ffi.Js,
) -> @ffi.Js =
  #| (fnName, res, expected) => import("@effect/vitest/utils").then((u) => { u[fnName](res, expected); })

///|
fn ffi_curated_vitest_utils_assert_result(
  fn_name : String,
  is_ok : Bool,
  payload : @ffi.Js,
  expected : @ffi.Js,
) -> () -> @ffi.Js {
  fn() {
    let res = if is_ok {
      ffi_vitest_result_succeed(payload)
    } else {
      ffi_vitest_result_fail(payload)
    }
    ffi_curated_vitest_utils_assert_result_raw(fn_name, res, expected)
  }
}

///|
extern "js" fn ffi_curated_vitest_utils_assert_exit_success_raw(
  ex : @ffi.Js,
  expected : @ffi.Js,
) -> @ffi.Js =
  #| (ex, expected) => import("@effect/vitest/utils").then((u) => { u.assertExitSuccess(ex, expected); })

///|
fn ffi_curated_vitest_utils_assert_exit_success(
  is_ok : Bool,
  ok_val : @ffi.Js,
  err_tag : Int32,
  err_payload : @ffi.Js,
  expected : @ffi.Js,
) -> () -> @ffi.Js {
  fn() {
    let ex = if is_ok {
      ffi_vitest_exit_succeed(ok_val)
    } else {
      ffi_vitest_exit_fail_cause(mk_vitest_cause(err_tag, err_payload))
    }
    ffi_curated_vitest_utils_assert_exit_success_raw(ex, expected)
  }
}

///|
extern "js" fn ffi_curated_vitest_utils_assert_exit_failure_raw(
  ex : @ffi.Js,
  expected_cause : @ffi.Js,
) -> @ffi.Js =
  #| (ex, expectedCause) => import("@effect/vitest/utils").then((u) => { u.assertExitFailure(ex, expectedCause); })

///|
fn ffi_curated_vitest_utils_assert_exit_failure(
  is_ok : Bool,
  ok_val : @ffi.Js,
  err_tag : Int32,
  err_payload : @ffi.Js,
  exp_tag : Int32,
  exp_payload : @ffi.Js,
) -> () -> @ffi.Js {
  fn() {
    let ex = if is_ok {
      ffi_vitest_exit_succeed(ok_val)
    } else {
      ffi_vitest_exit_fail_cause(mk_vitest_cause(err_tag, err_payload))
    }
    let expected_cause = mk_vitest_cause(exp_tag, exp_payload)
    ffi_curated_vitest_utils_assert_exit_failure_raw(ex, expected_cause)
  }
}
