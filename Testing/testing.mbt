// ---- Property-Based Testing (`Arbitrary`) ---------------------------------------

///|
/// Failure emitted by `Arbitrary::check` when a property is falsified or exhausted.
#derive(Eq, Debug)
pub(all) suberror PropertyFailure {
  PropertyFailure(message~ : String, runs~ : Int32, shrinks~ : Int32)
}

///|
pub extend PropertyFailure with Eq::{equal, not_equal}

///|
pub extend PropertyFailure with Debug::{to_repr}

///|
pub impl Show for PropertyFailure with fn output(self, logger) {
  let PropertyFailure(message~, ..) = self
  logger.write_string(message)
}

///|
pub extend PropertyFailure with Show::{to_string, output}

///|
/// - **Extension**: MoonBit `suberror` / standard trait accessor helper.
pub fn PropertyFailure::message(self : PropertyFailure) -> String {
  let PropertyFailure(message~, ..) = self
  message
}

///|
/// - **Extension**: MoonBit testing / mock convenience helper in `opraying/effect/Testing`.
pub fn PropertyFailure::runs(self : PropertyFailure) -> Int32 {
  let PropertyFailure(runs~, ..) = self
  runs
}

///|
/// - **Extension**: MoonBit testing / mock convenience helper in `opraying/effect/Testing`.
pub fn PropertyFailure::shrinks(self : PropertyFailure) -> Int32 {
  let PropertyFailure(shrinks~, ..) = self
  shrinks
}

///|
/// Typed counterexample captured by `Arbitrary::find_counterexample`.
pub(all) struct Counterexample[A] {
  initial : A
  shrunk : A
  runs : Int32
  shrinks : Int32
  message : String
}

///|
/// Pure generator & shrinker description (`effect/Arbitrary.Arbitrary<A>`).
#external
pub type Arbitrary[A]

///|
/// Derive an `Arbitrary[A]` from `@Schema.Schema[A, Enc]` (including MoonBit
/// struct, enum, tuple, option, and refinement schemas).
///
/// - **Upstream**: `effect/Arbitrary.schema`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Arbitrary#schema
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Arbitrary.ts#L478
pub fn[A, Enc] Arbitrary::from_schema(
  schema : @Schema.Schema[A, Enc],
) -> Arbitrary[A] {
  ffi_arb_derive_with_fallback(
    @ffi.js(schema),
    ffi_arb_schema,
    ffi_schema_to_encoded,
    ffi_schema_decode_sync,
    ffi_arb_filter_map,
    ffi_res_succeed,
    ffi_res_fail,
  ).cast()
}

///|
/// Create an `Arbitrary[A]` that always produces `value` with no shrink candidates.
///
/// - **Upstream**: `effect/Arbitrary.Constant`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Arbitrary#Constant
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Arbitrary.ts#L501
pub fn[A] Arbitrary::constant(value : A) -> Arbitrary[A] {
  ffi_arb_constant(@ffi.js(value)).cast()
}

///|
/// Transform generated values and their shrink candidates (`Arbitrary.map`).
///
/// - **Upstream**: `effect/Arbitrary.map`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Arbitrary#map
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Arbitrary.ts#L566
pub fn[A, B] Arbitrary::map(self : Arbitrary[A], f : (A) -> B) -> Arbitrary[B] {
  ffi_arb_map(@ffi.js(self), fn(a) { @ffi.js(f(a.cast())) }).cast()
}

///|
/// Dependent generator composition (`Arbitrary.flatMap`).
///
/// - **Upstream**: `effect/Arbitrary.flatMap`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Arbitrary#flatMap
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Arbitrary.ts#L773
pub fn[A, B] Arbitrary::flat_map(
  self : Arbitrary[A],
  f : (A) -> Arbitrary[B],
) -> Arbitrary[B] {
  ffi_arb_flat_map(@ffi.js(self), fn(a) { @ffi.js(f(a.cast())) }).cast()
}

///|
/// Retain only generated values and shrink candidates satisfying `pred` (`Arbitrary.filter`).
///
/// - **Upstream**: `effect/Arbitrary.filter`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Arbitrary#filter
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Arbitrary.ts#L612
pub fn[A] Arbitrary::filter(
  self : Arbitrary[A],
  pred : (A) -> Bool,
) -> Arbitrary[A] {
  ffi_arb_filter(@ffi.js(self), fn(a) { pred(a.cast()) }).cast()
}

///|
/// Generate variable-length MoonBit `Array[A]` values with block & element shrinking (`Arbitrary.array`).
///
/// - **Upstream**: `effect/Arbitrary.array`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Arbitrary#array
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Arbitrary.ts#L552
pub fn[A] Arbitrary::array(
  self : Arbitrary[A],
  min_length? : Int32,
  max_length? : Int32,
) -> Arbitrary[Array[A]] {
  let raw_arr = ffi_arb_array(
    @ffi.js(self),
    ffi_arb_array_opts(min_length, max_length),
  )
  ffi_arb_map(raw_arr, fn(xs) {
    let fixed : FixedArray[A] = xs.cast()
    @ffi.js(Array::from_fixed_array(fixed))
  }).cast()
}

///|
/// Sample `count` generated examples from `self` (`Arbitrary.sampleEffect`).
///
/// - **Upstream**: `effect/Arbitrary.sampleEffect`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Arbitrary#sampleEffect
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Arbitrary.ts#L877
pub fn[A, E, R] Arbitrary::sample(
  self : Arbitrary[A],
  count~ : Int32 = 10,
  seed? : Int32,
) -> @Effect.Effect[Array[A], E, R] {
  let raw = ffi_arb_sample_effect(
    @ffi.js(self),
    ffi_arb_sample_opts(count, seed),
  )
  let infallible = @ffi.ffi_catch(raw, fn(e) {
    @ffi.ffi_die(@ffi.ffi_new_error(@ffi.ffi_error_message(e)))
  })
  @Effect.unsafe_from_js(
    @ffi.ffi_map(infallible, fn(xs) {
      let fixed : FixedArray[A] = xs.cast()
      @ffi.js(Array::from_fixed_array(fixed))
    }),
  )
}

///|
/// Check an effectful property across generated inputs, shrinking the first
/// falsification and failing with `PropertyFailure` if falsified or exhausted.
///
/// - **Upstream**: `effect/Arbitrary.formatCheckFailure`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Arbitrary#formatCheckFailure
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Arbitrary.ts#L416
pub fn[A, E, R] Arbitrary::check(
  self : Arbitrary[A],
  prop : (A) -> @Effect.Effect[Bool, E, R],
  runs? : Int32,
  seed? : Int32,
) -> @Effect.Effect[Unit, PropertyFailure, R] {
  let raw = ffi_arb_check_effect(
    @ffi.js(self),
    fn(a) { @ffi.js(prop(a.cast())) },
    ffi_arb_check_opts(runs, seed),
  )
  @Effect.unsafe_from_js(
    @ffi.ffi_flat_map(raw, fn(res) {
      if ffi_check_tag(res) == "Passed" {
        @ffi.ffi_succeed(@ffi.js(()))
      } else {
        let msg = match ffi_arb_format_failure(res) {
          Some(m) => m
          None => "Property check failed"
        }
        let failure = PropertyFailure(
          message=msg,
          runs=ffi_check_runs(res),
          shrinks=ffi_check_shrinks(res),
        )
        @ffi.ffi_fail(@ffi.js(failure))
      }
    }),
  )
}

///|
/// Check a pure predicate `(A) -> Bool` across generated inputs (`Arbitrary.checkEffect`).
///
/// - **Upstream**: `effect/Arbitrary.checkEffect`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Arbitrary#checkEffect
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Arbitrary.ts#L912
pub fn[A, R] Arbitrary::check_pure(
  self : Arbitrary[A],
  prop : (A) -> Bool,
  runs? : Int32,
  seed? : Int32,
) -> @Effect.Effect[Unit, PropertyFailure, R] {
  let eff_prop : (A) -> @Effect.Effect[Bool, @Effect.NoError, R] = fn(a) {
    @Effect.succeed(prop(a))
  }
  self.check(eff_prop, runs?, seed?)
}

///|
/// Run property checking and return `Some(Counterexample[A])` with the typed
/// shrunk input if falsified, or `None` if all runs pass.
///
/// - **Upstream**: `effect/Arbitrary.formatCheckFailure`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Arbitrary#formatCheckFailure
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Arbitrary.ts#L416
pub fn[A, E, E2, R] Arbitrary::find_counterexample(
  self : Arbitrary[A],
  prop : (A) -> @Effect.Effect[Bool, E, R],
  runs? : Int32,
  seed? : Int32,
) -> @Effect.Effect[Counterexample[A]?, E2, R] {
  let raw = ffi_arb_check_effect(
    @ffi.js(self),
    fn(a) { @ffi.js(prop(a.cast())) },
    ffi_arb_check_opts(runs, seed),
  )
  @Effect.unsafe_from_js(
    @ffi.ffi_map(raw, fn(res) {
      let out : Counterexample[A]? = if ffi_check_tag(res) == "Falsified" {
        let msg = match ffi_arb_format_failure(res) {
          Some(m) => m
          None => "Property falsified"
        }
        Some({
          initial: ffi_check_initial(res).cast(),
          shrunk: ffi_check_shrunk(res).cast(),
          runs: ffi_check_runs(res),
          shrinks: ffi_check_shrinks(res),
          message: msg,
        })
      } else {
        None
      }
      @ffi.js(out)
    }),
  )
}

// ---- TestConsole & Console ------------------------------------------------------

///|
/// Run `effect` against a fresh in-memory `TestConsole` (`effect/Console` reference),
/// capturing all `console_*` output deterministically (compatible with `run_sync` and `wait`).
///
/// - **Upstream**: `effect/testing/TestConsole.testConsoleWith`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/testing/TestConsole#testConsoleWith
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/testing/TestConsole.ts#L291
pub fn[A, E, R] with_test_console(
  effect : @Effect.Effect[A, E, R],
) -> @Effect.Effect[A, E, R] {
  let ref_key = @ffi.ffi_reference_key_cached(
    "effect/Console", ffi_default_console,
  )
  @Effect.unsafe_from_js(
    @ffi.ffi_suspend(fn() {
      @ffi.ffi_provide_service(
        @ffi.js(effect),
        ref_key,
        ffi_make_sync_test_console(@ffi.ffi_sync),
      )
    }),
  )
}

///|
/// Load Effect's `TestConsole.layer` (`effect/testing/TestConsole.layer`).
///
/// - **Upstream**: `effect/testing/TestConsole.layer`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/testing/TestConsole#layer
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/testing/TestConsole.ts#L330
pub fn[E, RIn] test_console_layer_async() -> @Effect.Layer[
  @Effect.NoEnv,
  E,
  RIn,
] {
  @Effect.Layer::unsafe_from_promise(ffi_import_test_console_layer)
}

///|
/// - **Upstream**: `effect/Console.log`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Console#log
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Console.ts#L550
pub fn[E, R] console_log(msg : String) -> @Effect.Effect[Unit, E, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(ffi_console_log(msg), fn(_) { @ffi.js(()) }),
  )
}

///|
/// - **Upstream**: `effect/Console.error`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Console#error
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Console.ts#L413
pub fn[E, R] console_error(msg : String) -> @Effect.Effect[Unit, E, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(ffi_console_error(msg), fn(_) { @ffi.js(()) }),
  )
}

///|
/// - **Upstream**: `effect/Console.warn`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Console#warn
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Console.ts#L749
pub fn[E, R] console_warn(msg : String) -> @Effect.Effect[Unit, E, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(ffi_console_warn(msg), fn(_) { @ffi.js(()) }),
  )
}

///|
/// - **Upstream**: `effect/Console.info`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Console#info
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Console.ts#L512
pub fn[E, R] console_info(msg : String) -> @Effect.Effect[Unit, E, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(ffi_console_info(msg), fn(_) { @ffi.js(()) }),
  )
}

///|
fn[E, R] read_tc_lines(field : String) -> @Effect.Effect[Array[String], E, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(ffi_test_console_with(fn(tc) { ffi_tc_field(tc, field) }), fn(
      raw,
    ) {
      @ffi.js(Array::from_fixed_array(ffi_to_string_array(raw)))
    }),
  )
}

///|
/// Read all lines captured via `console_log` on the active `TestConsole`.
///
/// - **Upstream**: `effect/testing/TestConsole.logLines`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/testing/TestConsole#logLines
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/testing/TestConsole.ts#L367
pub fn[E, R] log_lines() -> @Effect.Effect[Array[String], E, R] {
  read_tc_lines("logLines")
}

///|
/// Read all lines captured via `console_error` on the active `TestConsole`.
///
/// - **Upstream**: `effect/testing/TestConsole.errorLines`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/testing/TestConsole#errorLines
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/testing/TestConsole.ts#L406
pub fn[E, R] error_lines() -> @Effect.Effect[Array[String], E, R] {
  read_tc_lines("errorLines")
}

///|
/// Read all lines captured via `console_warn` on the active `TestConsole`.
///
/// - **Upstream**: `effect/testing/TestConsole.warnLines`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/testing/TestConsole#warnLines
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/testing/TestConsole.ts#L426
pub fn[E, R] warn_lines() -> @Effect.Effect[Array[String], E, R] {
  read_tc_lines("warnLines")
}

///|
/// Read all lines captured via `console_info` on the active `TestConsole`.
///
/// - **Upstream**: `effect/testing/TestConsole.infoLines`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/testing/TestConsole#infoLines
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/testing/TestConsole.ts#L446
pub fn[E, R] info_lines() -> @Effect.Effect[Array[String], E, R] {
  read_tc_lines("infoLines")
}
