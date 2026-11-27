///|
/// Deterministic `TestClock` layer (`effect/testing/TestClock.layer()`).
/// Under this layer, `sleep`, `timeout`, and `Schedule` waits advance instantly
/// when `test_clock_adjust` or `test_clock_set_time` is called.
///
/// - **Upstream**: `effect/testing/TestClock.layer` (`v4.1.5`)
pub fn[E, RIn] test_clock_layer() -> @Effect.Layer[@Effect.NoEnv, E, RIn] {
  @Effect.unsafe_layer_from_js(ffi_test_clock_layer())
}

///|
/// Advance the active `TestClock` by `duration` (`Int` millis, `Duration`, or `"5 seconds"`).
///
/// - **Upstream**: `effect/testing/TestClock.adjust` (`v4.1.5`)
pub fn[D : @Effect.ToDuration, E, R] test_clock_adjust(
  duration : D,
) -> @Effect.Effect[Unit, E, R] {
  let d = duration.to_duration()
  @Effect.unsafe_from_js(
    @ffi.ffi_map(ffi_test_clock_adjust(@ffi.js(d)), fn(_) { @ffi.js(()) }),
  )
}

///|
/// Set the active `TestClock` to `timestamp` milliseconds.
///
/// - **Upstream**: `effect/testing/TestClock.setTime` (`v4.1.5`)
pub fn[E, R] test_clock_set_time(
  timestamp : Double,
) -> @Effect.Effect[Unit, E, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(ffi_test_clock_set_time(timestamp), fn(_) { @ffi.js(()) }),
  )
}

///|
/// Run `effect` against the live system clock even inside a `TestClock` layer.
///
/// - **Upstream**: `effect/testing/TestClock.withLive` (`v4.1.5`)
pub fn[A, E, R] with_live_clock(
  effect : @Effect.Effect[A, E, R],
) -> @Effect.Effect[A, E, R] {
  @Effect.unsafe_from_js(ffi_test_clock_with_live(@ffi.js(effect)))
}

///|
/// Advance this `TestClock` instance by `duration` (`TestClock.adjust`).
///
/// - **Extension**: Typed `TestClock` handle method in `opraying/effect/Testing`.
pub fn[D : @Effect.ToDuration, E, R] TestClock::adjust(
  self : TestClock,
  duration : D,
) -> @Effect.Effect[Unit, E, R] {
  let d = duration.to_duration()
  @Effect.unsafe_from_js(
    @ffi.ffi_map(ffi_tc_adjust(@ffi.js(self), @ffi.js(d)), fn(_) { @ffi.js(()) }),
  )
}

///|
/// Set this `TestClock` instance to `timestamp` milliseconds (`TestClock.setTime`).
///
/// - **Extension**: Typed `TestClock` handle method in `opraying/effect/Testing`.
pub fn[E, R] TestClock::set_time(
  self : TestClock,
  timestamp : Double,
) -> @Effect.Effect[Unit, E, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(ffi_tc_set_time(@ffi.js(self), timestamp), fn(_) {
      @ffi.js(())
    }),
  )
}

///|
/// Read the current timestamp in milliseconds from this `TestClock` instance.
///
/// - **Extension**: Typed `TestClock` handle method in `opraying/effect/Testing`.
pub fn[E, R] TestClock::current_time_millis(
  self : TestClock,
) -> @Effect.Effect[Double, E, R] {
  @Effect.unsafe_from_js(ffi_tc_current_time_millis(@ffi.js(self)))
}
