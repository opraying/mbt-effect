///|
fn make_lazy_vitest_suite(
  expr : Bool,
  actual : Int32,
  layer : @Effect.Layer[@Effect.NoEnv, @Effect.NoError, @Effect.NoEnv],
) -> @Effect.Effect[Unit, @Effect.NoError, @Effect.NoEnv] {
  let _assert : @Effect.Effect[Unit, @Effect.NoError, @Effect.NoEnv] = @Vitest.assert_(
    expr,
    message="expected truthy",
  )
  let _expect : @Effect.Effect[
    @Vitest.Assertion,
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @Vitest.expect(expr)
  let _expect_type : @Effect.Effect[
    @Vitest.PositiveExpectTypeOf,
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @Vitest.expect_type_of(actual)
  let _layer : @Effect.Effect[
    @Vitest.VitestLayerOut,
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @Vitest.layer(layer)
  let _testers : @Effect.Effect[Unit, @Effect.NoError, @Effect.NoEnv] = @Vitest.add_equality_testers()
  let _fail : @Effect.Effect[Unit, @Effect.NoError, @Effect.NoEnv] = @Vitest.utils_fail(
    "fail",
  )
  @Effect.succeed(())
}

///|
test "Vitest: typed Effect construction is lazy without vitest installed" {
  let lazy_check : @Effect.Effect[Unit, @Effect.NoError, @Effect.NoEnv] = @Vitest.add_equality_testers()
  let _lazy_should : @Effect.Effect[
    @Vitest.Should,
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @Vitest.should()
  let _lazy_fail : @Effect.Effect[Unit, @Effect.NoError, @Effect.NoEnv] = @Vitest.utils_fail(
    "unused",
  )
  let _builder = make_lazy_vitest_suite
  ignore(lazy_check)
  let ok : @Effect.Effect[Int32, @Effect.NoError, @Effect.NoEnv] = @Effect.succeed(
    42,
  )
  assert_eq(ok.run_sync(), 42)
}

///|
extern "js" fn ffi_mock_vitest_api(
  on_call : (String) -> Unit,
) -> @Vitest.VitestApi =
  #| (push) => {
  #|   const api = {
  #|     effect: (name, fn) => { push("effect:" + name); fn(); },
  #|     live: (name, fn) => { push("live:" + name); fn(); },
  #|     describe: (name, fn) => { push("describe:" + name); fn(); },
  #|     layer: (_layer, _opts) => (name, fn) => {
  #|       push("layer:" + name);
  #|       fn({ effect: (n, f) => { push("suite.effect:" + n); f(); } });
  #|     },
  #|     flakyTest: (eff) => eff,
  #|   };
  #|   return api;
  #| }

///|
test "Vitest: curated VitestApi & LayerSuite call exact @effect/vitest v4 methods" {
  let calls : Array[String] = []
  let api = ffi_mock_vitest_api(fn(s) { calls.push(s) })
  let noop : @Effect.Effect[Unit, @Effect.NoError, @Effect.NoEnv] = @Effect.unit()
  let noop_scoped : @Effect.Effect[
    Unit,
    @Effect.NoError,
    @Effect.Provided[@Effect.Scope],
  ] = @Effect.unit()
  let empty_layer : @Effect.Layer[@Effect.NoEnv, @Effect.NoError, @Effect.NoEnv] = @Effect.Layer::empty()
  api.describe("grp", fn() {
    api.test_effect("t1", fn() { noop })
    api.test_scoped("t2", fn() { noop_scoped })
    api.test_live("t3", fn() { noop })
    api.test_scoped_live("t4", fn() { noop_scoped })
    api.with_layer(empty_layer, name="L", fn(suite) {
      suite.test_effect("s1", fn() { noop })
      suite.test_scoped("s2", fn() { noop_scoped }, fn(_r, s) { s })
    })
  })
  assert_eq(calls, [
    "describe:grp", "effect:t1", "effect:t2", "live:t3", "live:t4", "layer:L", "suite.effect:s1",
    "suite.effect:s2",
  ])
}

///|
extern "js" fn ffi_vitest_test_throw_js(msg : String) -> Unit =
  #| (msg) => { throw new Error(msg); }

///|
extern "js" fn ffi_vitest_test_new_error(msg : String) -> @Effect.RawError =
  #| (msg) => new Error(msg)

///|
extern "js" fn ffi_vitest_test_error_ctor() -> @ffi.Js =
  #| () => Error

///|
async test "Vitest: @effect/vitest exports and @effect/vitest/utils assertions run live" {
  let _em = @Vitest.evaluated_modules() |> @Async.wait
  let _chai = @Vitest.chai() |> @Async.wait
  let _exp = @Vitest.experimental() |> @Async.wait
  let _snaps = @Vitest.snapshots() |> @Async.wait
  let _runner = @Vitest.test_runner() |> @Async.wait
  let _vi = @Vitest.vi() |> @Async.wait
  let _vitest = @Vitest.vitest() |> @Async.wait

  @Vitest.utils_deep_strict_equal(1, 1) |> @Async.wait
  @Vitest.utils_not_deep_strict_equal(1, 2) |> @Async.wait
  @Vitest.utils_strict_equal("a", "a") |> @Async.wait
  @Vitest.utils_assert_equals(42, 42) |> @Async.wait
  @Vitest.utils_does_not_throw(fn() { () }) |> @Async.wait
  @Vitest.utils_assert_instance_of(
    ffi_vitest_test_new_error("x"),
    ffi_vitest_test_error_ctor(),
  )
  |> @Async.wait
  @Vitest.utils_assert_true(true) |> @Async.wait
  @Vitest.utils_assert_false(false) |> @Async.wait
  @Vitest.utils_assert_include(Some("hello vitest"), "vitest") |> @Async.wait
  @Vitest.utils_assert_match("abc-123", "^abc-\\d+$") |> @Async.wait
  @Vitest.utils_throws(fn() { ffi_vitest_test_throw_js("boom") }) |> @Async.wait
  @Vitest.utils_throws_async(fn() {
    (@Effect.fail("async-boom") : @Effect.Effect[Unit, String, @Effect.NoEnv])
  })
  |> @Async.wait
  let none_int : Int32? = None
  @Vitest.utils_assert_none(none_int) |> @Async.wait
  @Vitest.utils_assert_defined(Some("ok")) |> @Async.wait
  @Vitest.utils_assert_undefined(none_int) |> @Async.wait
  @Vitest.utils_assert_some(Some(7), 7) |> @Async.wait
  let ok_res : Result[Int32, String] = Ok(10)
  let err_res : Result[Int32, String] = Err("bad")
  @Vitest.utils_assert_success(ok_res, 10) |> @Async.wait
  @Vitest.utils_assert_failure(err_res, "bad") |> @Async.wait

  let ok_exit_eff : @Effect.Effect[
    @Effect.Exit[Int32, String],
    Error,
    @Effect.NoEnv,
  ] = (@Effect.succeed(9) : @Effect.Effect[Int32, String, @Effect.NoEnv]).exit()
  let ok_exit = ok_exit_eff |> @Async.wait
  @Vitest.utils_assert_exit_success(ok_exit, 9) |> @Async.wait

  let err_exit_eff : @Effect.Effect[
    @Effect.Exit[Int32, String],
    Error,
    @Effect.NoEnv,
  ] = (@Effect.fail("nope") : @Effect.Effect[Int32, String, @Effect.NoEnv]).exit()
  let err_exit = err_exit_eff |> @Async.wait
  match err_exit {
    Failure(cause) =>
      @Vitest.utils_assert_exit_failure(err_exit, cause) |> @Async.wait
    Success(_) => fail("expected Failure exit")
  }
}
