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
extern "js" fn ffi_curated_vitest_utils_throws_async(
  effect_thunk : () -> @ffi.Js,
  expected_err : @ffi.Js,
) -> () -> @ffi.Js =
  #| (effectThunk, expectedErr) => () =>
  #|   Promise.all([
  #|     import("@effect/vitest/utils"),
  #|     import("effect/Effect"),
  #|   ]).then(([u, Effect]) =>
  #|     u.throwsAsync(() => Effect.runPromise(effectThunk()), expectedErr)
  #|   )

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
extern "js" fn ffi_curated_vitest_utils_assert_none(
  is_some : Bool,
  value : @ffi.Js,
) -> () -> @ffi.Js =
  #| (isSome, value) => () =>
  #|   Promise.all([
  #|     import("@effect/vitest/utils"),
  #|     import("effect/Option"),
  #|   ]).then(([u, Option]) => {
  #|     u.assertNone(isSome ? Option.some(value) : Option.none());
  #|   })

///|
extern "js" fn ffi_curated_vitest_utils_assert_some(
  is_some : Bool,
  value : @ffi.Js,
  expected : @ffi.Js,
) -> () -> @ffi.Js =
  #| (isSome, value, expected) => () =>
  #|   Promise.all([
  #|     import("@effect/vitest/utils"),
  #|     import("effect/Option"),
  #|   ]).then(([u, Option]) => {
  #|     u.assertSome(isSome ? Option.some(value) : Option.none(), expected);
  #|   })

///|
extern "js" fn ffi_curated_vitest_utils_assert_result(
  fn_name : String,
  is_ok : Bool,
  payload : @ffi.Js,
  expected : @ffi.Js,
) -> () -> @ffi.Js =
  #| (fnName, isOk, payload, expected) => () =>
  #|   Promise.all([
  #|     import("@effect/vitest/utils"),
  #|     import("effect/Result"),
  #|   ]).then(([u, Result]) => {
  #|     const r = isOk ? Result.succeed(payload) : Result.fail(payload);
  #|     u[fnName](r, expected);
  #|   })

///|
extern "js" fn ffi_curated_vitest_utils_assert_exit_success(
  is_ok : Bool,
  ok_val : @ffi.Js,
  err_tag : Int32,
  err_payload : @ffi.Js,
  expected : @ffi.Js,
) -> () -> @ffi.Js =
  #| (isOk, okVal, errTag, errPayload, expected) => () =>
  #|   Promise.all([
  #|     import("@effect/vitest/utils"),
  #|     import("effect/Exit"),
  #|     import("effect/Cause"),
  #|   ]).then(([u, Exit, Cause]) => {
  #|     const mkCause = (tag, payload) => {
  #|       if (tag === 0) return Cause.fail(payload);
  #|       if (tag === 1) return Cause.die(payload);
  #|       return Cause.interrupt();
  #|     };
  #|     const ex = isOk ? Exit.succeed(okVal) : Exit.failCause(mkCause(errTag, errPayload));
  #|     u.assertExitSuccess(ex, expected);
  #|   })

///|
extern "js" fn ffi_curated_vitest_utils_assert_exit_failure(
  is_ok : Bool,
  ok_val : @ffi.Js,
  err_tag : Int32,
  err_payload : @ffi.Js,
  exp_tag : Int32,
  exp_payload : @ffi.Js,
) -> () -> @ffi.Js =
  #| (isOk, okVal, errTag, errPayload, expTag, expPayload) => () =>
  #|   Promise.all([
  #|     import("@effect/vitest/utils"),
  #|     import("effect/Exit"),
  #|     import("effect/Cause"),
  #|   ]).then(([u, Exit, Cause]) => {
  #|     const mkCause = (tag, payload) => {
  #|       if (tag === 0) return Cause.fail(payload);
  #|       if (tag === 1) return Cause.die(payload);
  #|       return Cause.interrupt();
  #|     };
  #|     const ex = isOk ? Exit.succeed(okVal) : Exit.failCause(mkCause(errTag, errPayload));
  #|     u.assertExitFailure(ex, mkCause(expTag, expPayload));
  #|   })
