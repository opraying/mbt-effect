// Curated synchronous, typed Vitest test-registration API for @effect/vitest v4.
// Note: Vitest collects tests synchronously during JS module evaluation, so
// host test files should `await` loading `@effect/vitest` (e.g. top-level await
// of `load_vitest()` via an Effect runtime) before calling `test_effect` /
// `with_layer`. In `@effect/vitest@4.x`, `effect` and `live` already supply
// `Scope` directly.

///|
/// Preloaded handle to the `@effect/vitest` module.
#external
pub type VitestApi

///|
/// Shared-layer Vitest suite handle whose tests receive environment `R`
/// (and `Scope` per test via `it.effect`).
#external
pub type LayerSuite[R]

///|
extern "js" fn ffi_vitest_load() -> @ffi.Js =
  #| () => import("@effect/vitest")

///|
#module("effect/Effect")
extern "js" fn ffi_vitest_try_promise_opts(opts : @ffi.Js) -> @ffi.Js = "tryPromise"

///|
extern "js" fn ffi_vitest_try_opts(load : () -> @ffi.Js) -> @ffi.Js =
  #| (load) => ({ try: () => Promise.resolve().then(load), catch: (e) => e })

///|
extern "js" fn ffi_vitest_effect(
  api : @ffi.Js,
  name : String,
  body : () -> @ffi.Js,
  timeout : Int32?,
) -> Unit =
  #| (api, name, body, timeout) => timeout === undefined ? api.effect(name, body) : api.effect(name, body, timeout)

///|
extern "js" fn ffi_vitest_live(
  api : @ffi.Js,
  name : String,
  body : () -> @ffi.Js,
  timeout : Int32?,
) -> Unit =
  #| (api, name, body, timeout) => timeout === undefined ? api.live(name, body) : api.live(name, body, timeout)

///|
extern "js" fn ffi_vitest_describe(
  api : @ffi.Js,
  name : String,
  body : () -> Unit,
) -> Unit =
  #| (api, name, body) => api.describe(name, body)

///|
extern "js" fn ffi_vitest_layer(
  api : @ffi.Js,
  layer : @ffi.Js,
  name : String,
  body : (@ffi.Js) -> Unit,
  build_per_test : @ffi.Js,
  exclude_test_services : @ffi.Js,
) -> Unit =
  #| (api, layer, name, body, buildPerTest, excludeTestServices) => {
  #|   const opts = {};
  #|   if (buildPerTest !== undefined) opts.buildPerTest = buildPerTest;
  #|   if (excludeTestServices !== undefined) opts.excludeTestServices = excludeTestServices;
  #|   api.layer(layer, opts)(name, (it) => body(it));
  #| }

///|
extern "js" fn ffi_vitest_flaky(
  api : @ffi.Js,
  eff : @ffi.Js,
  timeout : @ffi.Js,
) -> @ffi.Js =
  #| (api, eff, timeout) => timeout === undefined ? api.flakyTest(eff) : api.flakyTest(eff, timeout)

///|
fn opt_bool_js(v : Bool?) -> @ffi.Js {
  match v {
    Some(b) => @ffi.js(b)
    None => @ffi.ffi_undefined()
  }
}

///|
/// Dynamically import `@effect/vitest` once and return a synchronous `VitestApi`
/// handle (keeping `vitest` an optional peer dependency). Host Vitest test
/// modules should resolve this via top-level `await` before registering suites.
///
/// - **Extension**: Lazy peer loader for synchronous Vitest registration in `opraying/effect/Vitest`.
pub fn[R] load_vitest() -> @Effect.Effect[VitestApi, @Effect.UpstreamError, R] {
  let raw : @Effect.Effect[VitestApi, @Effect.RawError, R] = @Effect.unsafe_from_js(
    ffi_vitest_try_promise_opts(ffi_vitest_try_opts(ffi_vitest_load)),
  )
  raw.map_error(fn(e) {
    @Effect.UpstreamError(
      tag=e.tag(),
      reason=e.reason_tag(),
      message=e.message(),
      raw=e,
    )
  })
}

///|
/// Register a Vitest test running an `Effect[Unit, E, NoEnv]` under test services
/// (`api.effect`).
///
/// - **Extension**: Synchronous Vitest wrapper in `opraying/effect/Vitest`.
pub fn[E] VitestApi::test_effect(
  self : VitestApi,
  name : String,
  body : () -> @Effect.Effect[Unit, E, @Effect.NoEnv],
  timeout_ms? : Int32,
) -> Unit {
  ffi_vitest_effect(@ffi.js(self), name, fn() { @ffi.js(body()) }, timeout_ms)
}

///|
/// Register a scoped Vitest test running an `Effect[Unit, E, Provided[Scope]]`
/// under test services (`@effect/vitest@4.x` provides `Scope` via `api.effect`).
///
/// - **Extension**: Synchronous Vitest wrapper in `opraying/effect/Vitest`.
pub fn[E] VitestApi::test_scoped(
  self : VitestApi,
  name : String,
  body : () -> @Effect.Effect[Unit, E, @Effect.Provided[@Effect.Scope]],
  timeout_ms? : Int32,
) -> Unit {
  ffi_vitest_effect(@ffi.js(self), name, fn() { @ffi.js(body()) }, timeout_ms)
}

///|
/// Register a Vitest test running an `Effect[Unit, E, NoEnv]` under live services
/// (`api.live`).
///
/// - **Extension**: Synchronous Vitest wrapper in `opraying/effect/Vitest`.
pub fn[E] VitestApi::test_live(
  self : VitestApi,
  name : String,
  body : () -> @Effect.Effect[Unit, E, @Effect.NoEnv],
  timeout_ms? : Int32,
) -> Unit {
  ffi_vitest_live(@ffi.js(self), name, fn() { @ffi.js(body()) }, timeout_ms)
}

///|
/// Register a scoped Vitest test under live services (`@effect/vitest@4.x`
/// provides `Scope` via `api.live`).
///
/// - **Extension**: Synchronous Vitest wrapper in `opraying/effect/Vitest`.
pub fn[E] VitestApi::test_scoped_live(
  self : VitestApi,
  name : String,
  body : () -> @Effect.Effect[Unit, E, @Effect.Provided[@Effect.Scope]],
  timeout_ms? : Int32,
) -> Unit {
  ffi_vitest_live(@ffi.js(self), name, fn() { @ffi.js(body()) }, timeout_ms)
}

///|
/// Register a Vitest `describe` suite synchronously.
///
/// - **Extension**: Synchronous Vitest wrapper in `opraying/effect/Vitest`.
pub fn VitestApi::describe(
  self : VitestApi,
  name : String,
  body : () -> Unit,
) -> Unit {
  ffi_vitest_describe(@ffi.js(self), name, body)
}

///|
/// Register a shared-layer Vitest suite whose tests run with `R` already provided.
///
/// - **Extension**: Synchronous Vitest wrapper in `opraying/effect/Vitest`.
pub fn[R, E] VitestApi::with_layer(
  self : VitestApi,
  layer : @Effect.Layer[R, E, @Effect.NoEnv],
  name~ : String,
  body : (LayerSuite[R]) -> Unit,
  build_per_test? : Bool,
  exclude_test_services? : Bool,
) -> Unit {
  ffi_vitest_layer(
    @ffi.js(self),
    @ffi.js(layer),
    name,
    fn(it) { body(it.cast()) },
    opt_bool_js(build_per_test),
    opt_bool_js(exclude_test_services),
  )
}

///|
/// Wrap a potentially flaky Effect with `@effect/vitest.flakyTest` retries.
///
/// - **Extension**: Synchronous Vitest wrapper in `opraying/effect/Vitest`.
pub fn[A, E, EOut, R] VitestApi::flaky_test(
  self : VitestApi,
  effect : @Effect.Effect[A, E, R],
  timeout? : @Effect.Duration,
) -> @Effect.Effect[A, EOut, R] {
  let t = match timeout {
    Some(d) => @ffi.js(d)
    None => @ffi.ffi_undefined()
  }
  @Effect.unsafe_from_js(ffi_vitest_flaky(@ffi.js(self), @ffi.js(effect), t))
}

///|
/// Register a test inside a `LayerSuite[R]` consuming the shared layer `R`.
///
/// - **Extension**: Shared-layer Vitest test helper in `opraying/effect/Vitest`.
pub fn[R, E] LayerSuite::test_effect(
  self : LayerSuite[R],
  name : String,
  body : () -> @Effect.Effect[Unit, E, R],
  timeout_ms? : Int32,
) -> Unit {
  ffi_vitest_effect(@ffi.js(self), name, fn() { @ffi.js(body()) }, timeout_ms)
}

///|
/// Register a scoped test inside a `LayerSuite[R]` receiving both `R` and `Scope`
/// (`@effect/vitest@4.x` provides `Scope` directly via `it.effect`).
///
/// - **Extension**: Shared-layer scoped Vitest test helper in `opraying/effect/Vitest`.
pub fn[R, RFull, E] LayerSuite::test_scoped(
  self : LayerSuite[R],
  name : String,
  body : () -> @Effect.Effect[Unit, E, RFull],
  proof : (R, @Effect.Provided[@Effect.Scope]) -> RFull,
  timeout_ms? : Int32,
) -> Unit {
  ignore(proof)
  ffi_vitest_effect(@ffi.js(self), name, fn() { @ffi.js(body()) }, timeout_ms)
}

///|
/// Vitest `EvaluatedModules` class handle (`@effect/vitest.EvaluatedModules`).
#external
pub type EvaluatedModules

///|
/// Vitest `chai` assertion module handle (`@effect/vitest.chai`).
#external
pub type Chai

///|
/// Vitest `Experimental` namespace handle (`@effect/vitest.Experimental`).
#external
pub type ExperimentalApi

///|
/// Vitest `Snapshots` matcher utilities handle (`@effect/vitest.Snapshots`).
#external
pub type SnapshotsApi

///|
/// Vitest `TestRunner` class handle (`@effect/vitest.TestRunner`).
#external
pub type TestRunner

///|
/// Vitest `vi` / `vitest` utility handle (`@effect/vitest.vi`, `@effect/vitest.vitest`).
#external
pub type VitestUtils

///|
fn[A, R] run_vitest_try_promise(
  load : () -> @ffi.Js,
) -> @Effect.Effect[A, @Effect.UpstreamError, R] {
  let raw : @Effect.Effect[A, @Effect.RawError, R] = @Effect.unsafe_from_js(
    ffi_vitest_try_promise_opts(ffi_vitest_try_opts(load)),
  )
  raw.map_error(fn(e) {
    @Effect.UpstreamError(
      tag=e.tag(),
      reason=e.reason_tag(),
      message=e.message(),
      raw=e,
    )
  })
}

///|
/// Load `EvaluatedModules` from `@effect/vitest` (`@effect/vitest.EvaluatedModules`).
///
/// - **Upstream**: `@effect/vitest.EvaluatedModules`
pub fn[R] evaluated_modules() -> @Effect.Effect[
  EvaluatedModules,
  @Effect.UpstreamError,
  R,
] {
  run_vitest_try_promise(ffi_curated_vitest_import_prop("EvaluatedModules"))
}

///|
/// Load `chai` from `@effect/vitest` (`@effect/vitest.chai`).
///
/// - **Upstream**: `@effect/vitest.chai`
pub fn[R] chai() -> @Effect.Effect[Chai, @Effect.UpstreamError, R] {
  run_vitest_try_promise(ffi_curated_vitest_import_prop("chai"))
}

///|
/// Load `Experimental` from `@effect/vitest` (`None` if not exported at runtime,
/// `@effect/vitest.Experimental`).
///
/// - **Upstream**: `@effect/vitest.Experimental`
pub fn[R] experimental() -> @Effect.Effect[
  ExperimentalApi?,
  @Effect.UpstreamError,
  R,
] {
  let raw : @Effect.Effect[@ffi.Js, @Effect.UpstreamError, R] = run_vitest_try_promise(
    ffi_curated_vitest_import_prop("Experimental"),
  )
  raw.map(fn(v) { if @ffi.ffi_is_nullish(v) { None } else { Some(v.cast()) } })
}

///|
/// Load `Snapshots` from `@effect/vitest` (`@effect/vitest.Snapshots`).
///
/// - **Upstream**: `@effect/vitest.Snapshots`
pub fn[R] snapshots() -> @Effect.Effect[SnapshotsApi, @Effect.UpstreamError, R] {
  run_vitest_try_promise(ffi_curated_vitest_import_prop("Snapshots"))
}

///|
/// Load `TestRunner` from `@effect/vitest` (`@effect/vitest.TestRunner`).
///
/// - **Upstream**: `@effect/vitest.TestRunner`
pub fn[R] test_runner() -> @Effect.Effect[TestRunner, @Effect.UpstreamError, R] {
  run_vitest_try_promise(ffi_curated_vitest_import_prop("TestRunner"))
}

///|
/// Load the `vi` helper object from `@effect/vitest` (`@effect/vitest.vi`).
///
/// - **Upstream**: `@effect/vitest.vi`
pub fn[R] vi() -> @Effect.Effect[VitestUtils, @Effect.UpstreamError, R] {
  run_vitest_try_promise(ffi_curated_vitest_import_prop("vi"))
}

///|
/// Load the `vitest` helper object from `@effect/vitest` (`@effect/vitest.vitest`).
///
/// - **Upstream**: `@effect/vitest.vitest`
pub fn[R] vitest() -> @Effect.Effect[VitestUtils, @Effect.UpstreamError, R] {
  run_vitest_try_promise(ffi_curated_vitest_import_prop("vitest"))
}

///|
/// Assert deep strict equality using `@effect/vitest/utils.deepStrictEqual`.
///
/// - **Upstream**: `@effect/vitest/utils.deepStrictEqual`
pub fn[A, R] utils_deep_strict_equal(
  actual : A,
  expected : A,
  message? : String,
) -> @Effect.Effect[Unit, @Effect.UpstreamError, R] {
  let msg = match message {
    Some(m) => @ffi.js(m)
    None => @ffi.ffi_undefined()
  }
  run_vitest_try_promise(
    ffi_curated_vitest_utils_2(
      "deepStrictEqual",
      @ffi.js(actual),
      @ffi.js(expected),
      msg,
    ),
  )
}

///|
/// Assert deep strict inequality using `@effect/vitest/utils.notDeepStrictEqual`.
///
/// - **Upstream**: `@effect/vitest/utils.notDeepStrictEqual`
pub fn[A, R] utils_not_deep_strict_equal(
  actual : A,
  expected : A,
  message? : String,
) -> @Effect.Effect[Unit, @Effect.UpstreamError, R] {
  let msg = match message {
    Some(m) => @ffi.js(m)
    None => @ffi.ffi_undefined()
  }
  run_vitest_try_promise(
    ffi_curated_vitest_utils_2(
      "notDeepStrictEqual",
      @ffi.js(actual),
      @ffi.js(expected),
      msg,
    ),
  )
}

///|
/// Assert strict equality using `@effect/vitest/utils.strictEqual`.
///
/// - **Upstream**: `@effect/vitest/utils.strictEqual`
pub fn[A, R] utils_strict_equal(
  actual : A,
  expected : A,
  message? : String,
) -> @Effect.Effect[Unit, @Effect.UpstreamError, R] {
  let msg = match message {
    Some(m) => @ffi.js(m)
    None => @ffi.ffi_undefined()
  }
  run_vitest_try_promise(
    ffi_curated_vitest_utils_2(
      "strictEqual",
      @ffi.js(actual),
      @ffi.js(expected),
      msg,
    ),
  )
}

///|
/// Assert equality via Effect's `Equal.equals` using `@effect/vitest/utils.assertEquals`.
///
/// - **Upstream**: `@effect/vitest/utils.assertEquals`
pub fn[A, R] utils_assert_equals(
  actual : A,
  expected : A,
  message? : String,
) -> @Effect.Effect[Unit, @Effect.UpstreamError, R] {
  let msg = match message {
    Some(m) => @ffi.js(m)
    None => @ffi.ffi_undefined()
  }
  run_vitest_try_promise(
    ffi_curated_vitest_utils_2(
      "assertEquals",
      @ffi.js(actual),
      @ffi.js(expected),
      msg,
    ),
  )
}

///|
/// Assert that invoking `thunk` does not throw (`@effect/vitest/utils.doesNotThrow`).
///
/// - **Upstream**: `@effect/vitest/utils.doesNotThrow`
pub fn[R] utils_does_not_throw(
  thunk : () -> Unit,
  message? : String,
) -> @Effect.Effect[Unit, @Effect.UpstreamError, R] {
  let msg = match message {
    Some(m) => @ffi.js(m)
    None => @ffi.ffi_undefined()
  }
  run_vitest_try_promise(ffi_curated_vitest_utils_does_not_throw(thunk, msg))
}

///|
/// Assert that `value` is an instance of `ctor`
/// (`@effect/vitest/utils.assertInstanceOf`).
///
/// - **Upstream**: `@effect/vitest/utils.assertInstanceOf`
pub fn[A, C, R] utils_assert_instance_of(
  value : A,
  ctor : C,
  message? : String,
) -> @Effect.Effect[Unit, @Effect.UpstreamError, R] {
  let msg = match message {
    Some(m) => @ffi.js(m)
    None => @ffi.ffi_undefined()
  }
  run_vitest_try_promise(
    ffi_curated_vitest_utils_2(
      "assertInstanceOf",
      @ffi.js(value),
      @ffi.js(ctor),
      msg,
    ),
  )
}

///|
/// Assert that `value` is strictly `true` (`@effect/vitest/utils.assertTrue`).
///
/// - **Upstream**: `@effect/vitest/utils.assertTrue`
pub fn[A, R] utils_assert_true(
  value : A,
  message? : String,
) -> @Effect.Effect[Unit, @Effect.UpstreamError, R] {
  let msg = match message {
    Some(m) => @ffi.js(m)
    None => @ffi.ffi_undefined()
  }
  run_vitest_try_promise(
    ffi_curated_vitest_utils_1("assertTrue", @ffi.js(value), msg),
  )
}

///|
/// Assert that `value` is strictly `false` (`@effect/vitest/utils.assertFalse`).
///
/// - **Upstream**: `@effect/vitest/utils.assertFalse`
pub fn[R] utils_assert_false(
  value : Bool,
  message? : String,
) -> @Effect.Effect[Unit, @Effect.UpstreamError, R] {
  let msg = match message {
    Some(m) => @ffi.js(m)
    None => @ffi.ffi_undefined()
  }
  run_vitest_try_promise(
    ffi_curated_vitest_utils_1("assertFalse", @ffi.js(value), msg),
  )
}

///|
/// Assert that `actual` string includes `expected` (`@effect/vitest/utils.assertInclude`).
///
/// - **Upstream**: `@effect/vitest/utils.assertInclude`
pub fn[R] utils_assert_include(
  actual : String?,
  expected : String,
) -> @Effect.Effect[Unit, @Effect.UpstreamError, R] {
  let act = match actual {
    Some(s) => @ffi.js(s)
    None => @ffi.ffi_undefined()
  }
  run_vitest_try_promise(
    ffi_curated_vitest_utils_2(
      "assertInclude",
      act,
      @ffi.js(expected),
      @ffi.ffi_undefined(),
    ),
  )
}

///|
/// Assert that `actual` matches regex `pattern` (`@effect/vitest/utils.assertMatch`).
///
/// - **Upstream**: `@effect/vitest/utils.assertMatch`
pub fn[R] utils_assert_match(
  actual : String,
  pattern : String,
) -> @Effect.Effect[Unit, @Effect.UpstreamError, R] {
  run_vitest_try_promise(ffi_curated_vitest_utils_assert_match(actual, pattern))
}

///|
/// Assert that invoking `thunk` throws synchronously (`@effect/vitest/utils.throws`).
///
/// - **Upstream**: `@effect/vitest/utils.throws`
pub fn[R] utils_throws(
  thunk : () -> Unit,
  expected_error? : @Effect.RawError,
) -> @Effect.Effect[Unit, @Effect.UpstreamError, R] {
  let err = match expected_error {
    Some(e) => @ffi.js(e)
    None => @ffi.ffi_undefined()
  }
  run_vitest_try_promise(ffi_curated_vitest_utils_throws(thunk, err))
}

///|
/// Assert that running the Effect returned by `thunk` rejects
/// (`@effect/vitest/utils.throwsAsync`).
///
/// - **Upstream**: `@effect/vitest/utils.throwsAsync`
pub fn[A, E, R] utils_throws_async(
  thunk : () -> @Effect.Effect[A, E, @Effect.NoEnv],
  expected_error? : @Effect.RawError,
) -> @Effect.Effect[Unit, @Effect.UpstreamError, R] {
  let err = match expected_error {
    Some(e) => @ffi.js(e)
    None => @ffi.ffi_undefined()
  }
  run_vitest_try_promise(
    ffi_curated_vitest_utils_throws_async(fn() { @ffi.js(thunk()) }, err),
  )
}

///|
/// Assert that an `Option` is `None` (`@effect/vitest/utils.assertNone`).
///
/// - **Upstream**: `@effect/vitest/utils.assertNone`
pub fn[A, R] utils_assert_none(
  option : A?,
) -> @Effect.Effect[Unit, @Effect.UpstreamError, R] {
  match option {
    None =>
      run_vitest_try_promise(
        ffi_curated_vitest_utils_assert_none(false, @ffi.ffi_undefined()),
      )
    Some(v) =>
      run_vitest_try_promise(
        ffi_curated_vitest_utils_assert_none(true, @ffi.js(v)),
      )
  }
}

///|
/// Assert that an optional value is defined (`Some`, `@effect/vitest/utils.assertDefined`).
///
/// - **Upstream**: `@effect/vitest/utils.assertDefined`
pub fn[A, R] utils_assert_defined(
  value : A?,
) -> @Effect.Effect[Unit, @Effect.UpstreamError, R] {
  let js = match value {
    Some(v) => @ffi.js(v)
    None => @ffi.ffi_undefined()
  }
  run_vitest_try_promise(
    ffi_curated_vitest_utils_1("assertDefined", js, @ffi.ffi_undefined()),
  )
}

///|
/// Assert that an optional value is undefined (`None`, `@effect/vitest/utils.assertUndefined`).
///
/// - **Upstream**: `@effect/vitest/utils.assertUndefined`
pub fn[A, R] utils_assert_undefined(
  value : A?,
) -> @Effect.Effect[Unit, @Effect.UpstreamError, R] {
  let js = match value {
    Some(v) => @ffi.js(v)
    None => @ffi.ffi_undefined()
  }
  run_vitest_try_promise(
    ffi_curated_vitest_utils_1("assertUndefined", js, @ffi.ffi_undefined()),
  )
}

///|
/// Assert that an `Option` is `Some(expected)` (`@effect/vitest/utils.assertSome`).
///
/// - **Upstream**: `@effect/vitest/utils.assertSome`
pub fn[A, R] utils_assert_some(
  option : A?,
  expected : A,
) -> @Effect.Effect[Unit, @Effect.UpstreamError, R] {
  match option {
    None =>
      run_vitest_try_promise(
        ffi_curated_vitest_utils_assert_some(
          false,
          @ffi.ffi_undefined(),
          @ffi.js(expected),
        ),
      )
    Some(v) =>
      run_vitest_try_promise(
        ffi_curated_vitest_utils_assert_some(
          true,
          @ffi.js(v),
          @ffi.js(expected),
        ),
      )
  }
}

///|
/// Assert that a `Result` is `Ok(expected)` (`@effect/vitest/utils.assertSuccess`).
///
/// - **Upstream**: `@effect/vitest/utils.assertSuccess`
pub fn[A, E, R] utils_assert_success(
  result : Result[A, E],
  expected : A,
) -> @Effect.Effect[Unit, @Effect.UpstreamError, R] {
  match result {
    Ok(v) =>
      run_vitest_try_promise(
        ffi_curated_vitest_utils_assert_result(
          "assertSuccess",
          true,
          @ffi.js(v),
          @ffi.js(expected),
        ),
      )
    Err(e) =>
      run_vitest_try_promise(
        ffi_curated_vitest_utils_assert_result(
          "assertSuccess",
          false,
          @ffi.js(e),
          @ffi.js(expected),
        ),
      )
  }
}

///|
/// Assert that a `Result` is `Err(expected)` (`@effect/vitest/utils.assertFailure`).
///
/// - **Upstream**: `@effect/vitest/utils.assertFailure`
pub fn[A, E, R] utils_assert_failure(
  result : Result[A, E],
  expected : E,
) -> @Effect.Effect[Unit, @Effect.UpstreamError, R] {
  match result {
    Ok(v) =>
      run_vitest_try_promise(
        ffi_curated_vitest_utils_assert_result(
          "assertFailure",
          true,
          @ffi.js(v),
          @ffi.js(expected),
        ),
      )
    Err(e) =>
      run_vitest_try_promise(
        ffi_curated_vitest_utils_assert_result(
          "assertFailure",
          false,
          @ffi.js(e),
          @ffi.js(expected),
        ),
      )
  }
}

///|
fn[E] cause_tag_and_payload(cause : @Effect.Cause[E]) -> (Int32, @ffi.Js) {
  match cause {
    Fail(e) => (0, @ffi.js(e))
    Die(d) => (1, @ffi.js(d))
    Interrupt => (2, @ffi.ffi_undefined())
  }
}

///|
/// Assert that an `@Effect.Exit` is `Success(expected)`
/// (`@effect/vitest/utils.assertExitSuccess`).
///
/// - **Upstream**: `@effect/vitest/utils.assertExitSuccess`
pub fn[A, E, R] utils_assert_exit_success(
  exit : @Effect.Exit[A, E],
  expected : A,
) -> @Effect.Effect[Unit, @Effect.UpstreamError, R] {
  match exit {
    Success(v) =>
      run_vitest_try_promise(
        ffi_curated_vitest_utils_assert_exit_success(
          true,
          @ffi.js(v),
          0,
          @ffi.ffi_undefined(),
          @ffi.js(expected),
        ),
      )
    Failure(c) => {
      let (tag, payload) = cause_tag_and_payload(c)
      run_vitest_try_promise(
        ffi_curated_vitest_utils_assert_exit_success(
          false,
          @ffi.ffi_undefined(),
          tag,
          payload,
          @ffi.js(expected),
        ),
      )
    }
  }
}

///|
/// Assert that an `@Effect.Exit` is `Failure` with `expected` cause
/// (`@effect/vitest/utils.assertExitFailure`).
///
/// - **Upstream**: `@effect/vitest/utils.assertExitFailure`
pub fn[A, E, R] utils_assert_exit_failure(
  exit : @Effect.Exit[A, E],
  expected : @Effect.Cause[E],
) -> @Effect.Effect[Unit, @Effect.UpstreamError, R] {
  let (exp_tag, exp_payload) = cause_tag_and_payload(expected)
  match exit {
    Success(v) =>
      run_vitest_try_promise(
        ffi_curated_vitest_utils_assert_exit_failure(
          true,
          @ffi.js(v),
          0,
          @ffi.ffi_undefined(),
          exp_tag,
          exp_payload,
        ),
      )
    Failure(c) => {
      let (err_tag, err_payload) = cause_tag_and_payload(c)
      run_vitest_try_promise(
        ffi_curated_vitest_utils_assert_exit_failure(
          false,
          @ffi.ffi_undefined(),
          err_tag,
          err_payload,
          exp_tag,
          exp_payload,
        ),
      )
    }
  }
}
