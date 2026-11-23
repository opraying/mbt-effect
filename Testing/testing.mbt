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
pub fn PropertyFailure::message(self : PropertyFailure) -> String {
  let PropertyFailure(message~, ..) = self
  message
}

///|
pub fn PropertyFailure::runs(self : PropertyFailure) -> Int32 {
  let PropertyFailure(runs~, ..) = self
  runs
}

///|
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
pub fn[A] Arbitrary::constant(value : A) -> Arbitrary[A] {
  ffi_arb_constant(@ffi.js(value)).cast()
}

///|
/// Transform generated values and their shrink candidates (`Arbitrary.map`).
pub fn[A, B] Arbitrary::map(self : Arbitrary[A], f : (A) -> B) -> Arbitrary[B] {
  ffi_arb_map(@ffi.js(self), fn(a) { @ffi.js(f(a.cast())) }).cast()
}

///|
/// Dependent generator composition (`Arbitrary.flatMap`).
pub fn[A, B] Arbitrary::flat_map(
  self : Arbitrary[A],
  f : (A) -> Arbitrary[B],
) -> Arbitrary[B] {
  ffi_arb_flat_map(@ffi.js(self), fn(a) { @ffi.js(f(a.cast())) }).cast()
}

///|
/// Retain only generated values and shrink candidates satisfying `pred` (`Arbitrary.filter`).
pub fn[A] Arbitrary::filter(
  self : Arbitrary[A],
  pred : (A) -> Bool,
) -> Arbitrary[A] {
  ffi_arb_filter(@ffi.js(self), fn(a) { pred(a.cast()) }).cast()
}

///|
/// Generate variable-length MoonBit `Array[A]` values with block & element shrinking (`Arbitrary.array`).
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
pub fn[E, RIn] test_console_layer_async() -> @Effect.Layer[
  @Effect.NoEnv,
  E,
  RIn,
] {
  @Effect.Layer::unsafe_from_promise(ffi_import_test_console_layer)
}

///|
pub fn[E, R] console_log(msg : String) -> @Effect.Effect[Unit, E, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(ffi_console_log(msg), fn(_) { @ffi.js(()) }),
  )
}

///|
pub fn[E, R] console_error(msg : String) -> @Effect.Effect[Unit, E, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(ffi_console_error(msg), fn(_) { @ffi.js(()) }),
  )
}

///|
pub fn[E, R] console_warn(msg : String) -> @Effect.Effect[Unit, E, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(ffi_console_warn(msg), fn(_) { @ffi.js(()) }),
  )
}

///|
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
pub fn[E, R] log_lines() -> @Effect.Effect[Array[String], E, R] {
  read_tc_lines("logLines")
}

///|
/// Read all lines captured via `console_error` on the active `TestConsole`.
pub fn[E, R] error_lines() -> @Effect.Effect[Array[String], E, R] {
  read_tc_lines("errorLines")
}

///|
/// Read all lines captured via `console_warn` on the active `TestConsole`.
pub fn[E, R] warn_lines() -> @Effect.Effect[Array[String], E, R] {
  read_tc_lines("warnLines")
}

///|
/// Read all lines captured via `console_info` on the active `TestConsole`.
pub fn[E, R] info_lines() -> @Effect.Effect[Array[String], E, R] {
  read_tc_lines("infoLines")
}

// ---- DevTools Layers (`effect/devtools/DevTools`) -------------------------------

///|
/// Install Effect's DevTools telemetry tracer over a WebSocket URL
/// (`DevTools.layerWebSocket`, defaulting to `ws://localhost:34437`).
pub fn[E, RIn : @Socket.HasWebSocketConstructor] devtools_websocket_layer(
  url? : String,
) -> @Effect.Layer[@Effect.NoEnv, E, RIn] {
  let _cap : (RIn) -> @Effect.Provided[@Socket.WebSocketConstructor] = @Socket.HasWebSocketConstructor::web_socket_constructor_cap
  @Effect.unsafe_layer_from_js(ffi_devtools_layer_ws(url))
}

///|
/// Install Effect's DevTools telemetry tracer over an existing `@Socket.Socket`
/// in context (`DevTools.layerSocket`).
pub fn[E, RIn : @Socket.HasSocket] devtools_socket_layer_async() -> @Effect.Layer[
  @Effect.NoEnv,
  E,
  RIn,
] {
  let _cap : (RIn) -> @Effect.Provided[@Socket.Socket] = @Socket.HasSocket::socket_cap
  @Effect.Layer::unsafe_from_promise(ffi_import_devtools_layer_socket)
}
