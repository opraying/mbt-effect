///|
/// A span of time (`effect/Duration`).
///
/// Functions taking a duration accept any `D : ToDuration`: an `Int` / `Int64`
/// / `Double` of milliseconds (`50`), a `Duration` (`@Effect.seconds(5)`), or
/// a human-readable string (`"250 millis"`, `"5 seconds"`, `"2 minutes"`).
#external
pub type Duration

///|
/// Zero duration (`0ms`).
///
/// - **Upstream**: `effect/Duration.zero`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Duration#zero
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Duration.ts#L679
pub fn Duration::zero() -> Duration {
  @ffi.ffi_duration_from_millis(0.0).cast()
}

///|
/// Infinite duration (`Duration.infinity`).
///
/// - **Upstream**: `effect/Duration.infinity`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Duration#infinity
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Duration.ts#L696
pub fn Duration::infinity() -> Duration {
  @ffi.ffi_duration_from_millis(@ffi.ffi_pos_infinity()).cast()
}

///|
/// - **Upstream**: `effect/Duration.millis`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Duration#millis
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Duration.ts#L764
pub fn Duration::millis(n : Int32) -> Duration {
  @ffi.ffi_duration_from_millis(n.to_double()).cast()
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Effect`.
pub fn Duration::millis_f(ms : Double) -> Duration {
  @ffi.ffi_duration_from_millis(ms).cast()
}

///|
/// Create a `Duration` from signed 64-bit nanoseconds (`Duration.nanos`).
/// Normalizes `Int64` to a signed 64-bit JS `BigInt` via `@ffi.ffi_i64_out`.
///
/// - **Upstream**: `effect/Duration.nanos`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Duration#nanos
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Duration.ts
pub fn Duration::nanos(ns : Int64) -> Duration {
  @ffi.ffi_duration_nanos_js(@ffi.ffi_i64_out(ns)).cast()
}

///|
/// Create a `Duration` from signed 64-bit microseconds (`Duration.micros`).
/// Normalizes `Int64` to a signed 64-bit JS `BigInt` via `@ffi.ffi_i64_out`.
///
/// - **Upstream**: `effect/Duration.micros`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Duration#micros
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Duration.ts
pub fn Duration::micros(us : Int64) -> Duration {
  @ffi.ffi_duration_micros_js(@ffi.ffi_i64_out(us)).cast()
}

///|
/// - **Upstream**: `effect/Duration.seconds`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Duration#seconds
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Duration.ts#L781
pub fn Duration::seconds(n : Int32) -> Duration {
  @ffi.ffi_duration_seconds(n.to_double()).cast()
}

///|
/// - **Upstream**: `effect/Duration.minutes`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Duration#minutes
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Duration.ts#L798
pub fn Duration::minutes(n : Int32) -> Duration {
  @ffi.ffi_duration_minutes(n.to_double()).cast()
}

///|
/// - **Upstream**: `effect/Duration.hours`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Duration#hours
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Duration.ts#L815
pub fn Duration::hours(n : Int32) -> Duration {
  @ffi.ffi_duration_hours(n.to_double()).cast()
}

///|
/// - **Upstream**: `effect/Duration.days`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Duration#days
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Duration.ts#L832
pub fn Duration::days(n : Int32) -> Duration {
  @ffi.ffi_duration_days(n.to_double()).cast()
}

///|
/// - **Upstream**: `effect/Duration.weeks`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Duration#weeks
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Duration.ts#L849
pub fn Duration::weeks(n : Int32) -> Duration {
  @ffi.ffi_duration_weeks(n.to_double()).cast()
}

///|
/// Parse a human-readable duration (`"100 millis"`, `"5 seconds"`, `"2 hours"`).
/// Returns `None` if the input string is invalid.
///
/// - **Upstream**: `effect/Duration.fromInput`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Duration#fromInput
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Duration.ts#L405
pub fn Duration::parse(s : String) -> Duration? {
  let o = @ffi.ffi_duration_from_input(@ffi.js(s))
  if @ffi.ffi_option_is_some(o) {
    Some(@ffi.ffi_option_value(o).cast())
  } else {
    None
  }
}

///|
/// Parse an ISO-8601 duration string (`"PT5S"`, `"P1DT2H"`).
///
/// - **Upstream**: `effect/Duration.fromIso`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Duration#fromIso
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Duration.ts#L2655
pub fn Duration::from_iso(iso : String) -> Duration? {
  let o = @ffi.ffi_duration_from_iso(iso)
  if @ffi.ffi_option_is_some(o) {
    Some(@ffi.ffi_option_value(o).cast())
  } else {
    None
  }
}

///|
/// - **Upstream**: `effect/Duration.format`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Duration#format
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Duration.ts#L2518
pub fn Duration::format(self : Duration) -> String {
  @ffi.ffi_duration_format(@ffi.js(self))
}

///|
/// - **Upstream**: `effect/Duration.formatIso`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Duration#formatIso
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Duration.ts#L2588
pub fn Duration::format_iso(self : Duration) -> String? {
  @ffi.ffi_duration_format_iso(@ffi.js(self), @ffi.ffi_duration_format_iso_raw)
}

///|
/// - **Upstream**: `effect/Duration.toMillis`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Duration#toMillis
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Duration.ts#L891
pub fn Duration::to_millis(self : Duration) -> Double {
  @ffi.ffi_duration_millis(@ffi.js(self))
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Effect`.
pub fn Duration::to_millis_int(self : Duration) -> Int32 {
  self.to_millis().to_int()
}

///|
/// - **Upstream**: `effect/Duration.toSeconds`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Duration#toSeconds
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Duration.ts#L915
pub fn Duration::to_seconds(self : Duration) -> Double {
  @ffi.ffi_duration_to_seconds(@ffi.js(self))
}

///|
/// - **Upstream**: `effect/Duration.toMinutes`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Duration#toMinutes
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Duration.ts#L939
pub fn Duration::to_minutes(self : Duration) -> Double {
  @ffi.ffi_duration_to_minutes(@ffi.js(self))
}

///|
/// - **Upstream**: `effect/Duration.toHours`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Duration#toHours
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Duration.ts#L963
pub fn Duration::to_hours(self : Duration) -> Double {
  @ffi.ffi_duration_to_hours(@ffi.js(self))
}

///|
/// - **Upstream**: `effect/Duration.toDays`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Duration#toDays
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Duration.ts#L987
pub fn Duration::to_days(self : Duration) -> Double {
  @ffi.ffi_duration_to_days(@ffi.js(self))
}

///|
/// - **Upstream**: `effect/Duration.isZero`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Duration#isZero
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Duration.ts#L535
pub fn Duration::is_zero(self : Duration) -> Bool {
  @ffi.ffi_duration_is_zero(@ffi.js(self))
}

///|
/// - **Upstream**: `effect/Duration.isFinite`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Duration#isFinite
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Duration.ts#L516
pub fn Duration::is_finite(self : Duration) -> Bool {
  @ffi.ffi_duration_is_finite(@ffi.js(self))
}

///|
/// - **Upstream**: `effect/Duration.sum`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Duration#sum
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Duration.ts#L2081
pub fn Duration::add(self : Duration, other : Duration) -> Duration {
  @ffi.ffi_duration_sum(@ffi.js(self), @ffi.js(other)).cast()
}

///|
/// - **Upstream**: `effect/Duration.subtract`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Duration#subtract
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Duration.ts#L1989
pub fn Duration::subtract(self : Duration, other : Duration) -> Duration {
  @ffi.ffi_duration_subtract(@ffi.js(self), @ffi.js(other)).cast()
}

///|
/// - **Upstream**: `effect/Duration.times`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Duration#times
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Duration.ts#L1890
pub fn Duration::times(self : Duration, factor : Double) -> Duration {
  @ffi.ffi_duration_times(@ffi.js(self), factor).cast()
}

///|
/// - **Upstream**: `effect/Duration.max`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Duration#max
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Duration.ts#L1566
pub fn Duration::max(self : Duration, other : Duration) -> Duration {
  @ffi.ffi_duration_max(@ffi.js(self), @ffi.js(other)).cast()
}

///|
/// - **Upstream**: `effect/Duration.min`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Duration#min
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Duration.ts#L1516
pub fn Duration::min(self : Duration, other : Duration) -> Duration {
  @ffi.ffi_duration_min(@ffi.js(self), @ffi.js(other)).cast()
}

///|
/// - **Upstream**: `effect/Duration.isLessThan`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Duration#isLessThan
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Duration.ts#L2168
pub fn Duration::compare_to(self : Duration, other : Duration) -> Int32 {
  if @ffi.ffi_duration_equals(@ffi.js(self), @ffi.js(other)) {
    0
  } else if @ffi.ffi_duration_less_than(@ffi.js(self), @ffi.js(other)) {
    -1
  } else {
    1
  }
}

///|
pub impl Eq for Duration with fn equal(self, other) {
  @ffi.ffi_duration_equals(@ffi.js(self), @ffi.js(other))
}

///|
pub extend Duration with Eq::{equal, not_equal}

///|
pub impl Compare for Duration with fn compare(self, other) {
  self.compare_to(other)
}

///|
pub extend Duration with Compare::{compare, op_lt, op_le, op_gt, op_ge}

///|
pub impl Add for Duration with fn add(self, other) {
  @ffi.ffi_duration_sum(@ffi.js(self), @ffi.js(other)).cast()
}

///|
pub impl Sub for Duration with fn sub(self, other) {
  @ffi.ffi_duration_subtract(@ffi.js(self), @ffi.js(other)).cast()
}

///|
pub extend Duration with Sub::{sub}

///|
pub impl Show for Duration with fn output(self, logger) {
  logger.write_string(self.format())
}

///|
pub extend Duration with Show::{to_string, output}

///|
pub impl @debug.Debug for Duration with fn to_repr(self) {
  @debug.Repr::literal(self.format())
}

///|
pub extend Duration with @debug.Debug::{to_repr}

///|
/// Shorthand constructor for `Duration::millis(n)`.
///
/// - **Upstream**: `effect/Duration.millis`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Duration#millis
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Duration.ts#L764
pub fn millis(n : Int32) -> Duration {
  Duration::millis(n)
}

///|
/// Shorthand constructor for `Duration::seconds(n)`.
///
/// - **Upstream**: `effect/Duration.seconds`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Duration#seconds
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Duration.ts#L781
pub fn seconds(n : Int32) -> Duration {
  Duration::seconds(n)
}

///|
/// Shorthand constructor for `Duration::minutes(n)`.
///
/// - **Upstream**: `effect/Duration.minutes`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Duration#minutes
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Duration.ts#L798
pub fn minutes(n : Int32) -> Duration {
  Duration::minutes(n)
}

///|
/// Shorthand constructor for `Duration::hours(n)`.
///
/// - **Upstream**: `effect/Duration.hours`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Duration#hours
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Duration.ts#L815
pub fn hours(n : Int32) -> Duration {
  Duration::hours(n)
}

///|
/// Shorthand constructor for `Duration::days(n)`.
///
/// - **Upstream**: `effect/Duration.days`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Duration#days
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Duration.ts#L832
pub fn days(n : Int32) -> Duration {
  Duration::days(n)
}

///|
/// Idiomatic conversion into an Effect `Duration` (`DurationInput` in TypeScript).
///
/// Implemented for `Duration`, `Int` (`Int32` millis), `Int64` (millis),
/// `Double` (millis), and `String` (`"100 millis"`, `"5 seconds"`, `"2 minutes"`).
pub(open) trait ToDuration {
  fn to_duration(Self) -> Duration
}

///|
pub impl ToDuration for Duration with fn to_duration(self) {
  self
}

///|
pub extend Duration with ToDuration::{to_duration}

///|
pub impl ToDuration for Int32 with fn to_duration(self) {
  Duration::millis(self)
}

///|
pub impl ToDuration for Int64 with fn to_duration(self) {
  // `Int64::to_double` preserves sign in MoonBit JS; for exact signed 64-bit
  // nanosecond durations, use `Duration::nanos(ns)` (normalized via `@ffi.ffi_i64_out`).
  Duration::millis_f(self.to_double())
}

///|
pub impl ToDuration for Double with fn to_duration(self) {
  Duration::millis_f(self)
}

///|
pub impl ToDuration for String with fn to_duration(self) {
  @ffi.ffi_duration_from_input_unsafe(@ffi.js(self)).cast()
}
