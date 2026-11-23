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
pub fn Duration::zero() -> Duration {
  @ffi.ffi_duration_from_millis(0.0).cast()
}

///|
/// Infinite duration (`Duration.infinity`).
pub fn Duration::infinity() -> Duration {
  @ffi.ffi_duration_from_millis(@ffi.ffi_pos_infinity()).cast()
}

///|
pub fn Duration::millis(n : Int32) -> Duration {
  @ffi.ffi_duration_from_millis(n.to_double()).cast()
}

///|
pub fn Duration::millis_f(ms : Double) -> Duration {
  @ffi.ffi_duration_from_millis(ms).cast()
}

///|
pub fn Duration::seconds(n : Int32) -> Duration {
  @ffi.ffi_duration_seconds(n.to_double()).cast()
}

///|
pub fn Duration::minutes(n : Int32) -> Duration {
  @ffi.ffi_duration_minutes(n.to_double()).cast()
}

///|
pub fn Duration::hours(n : Int32) -> Duration {
  @ffi.ffi_duration_hours(n.to_double()).cast()
}

///|
pub fn Duration::days(n : Int32) -> Duration {
  @ffi.ffi_duration_days(n.to_double()).cast()
}

///|
pub fn Duration::weeks(n : Int32) -> Duration {
  @ffi.ffi_duration_weeks(n.to_double()).cast()
}

///|
/// Parse a human-readable duration (`"100 millis"`, `"5 seconds"`, `"2 hours"`).
/// Returns `None` if the input string is invalid.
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
pub fn Duration::from_iso(iso : String) -> Duration? {
  let o = @ffi.ffi_duration_from_iso(iso)
  if @ffi.ffi_option_is_some(o) {
    Some(@ffi.ffi_option_value(o).cast())
  } else {
    None
  }
}

///|
pub fn Duration::format(self : Duration) -> String {
  @ffi.ffi_duration_format(@ffi.js(self))
}

///|
pub fn Duration::format_iso(self : Duration) -> String? {
  @ffi.ffi_duration_format_iso(@ffi.js(self), @ffi.ffi_duration_format_iso_raw)
}

///|
pub fn Duration::to_millis(self : Duration) -> Double {
  @ffi.ffi_duration_millis(@ffi.js(self))
}

///|
pub fn Duration::to_millis_int(self : Duration) -> Int32 {
  self.to_millis().to_int()
}

///|
pub fn Duration::to_seconds(self : Duration) -> Double {
  @ffi.ffi_duration_to_seconds(@ffi.js(self))
}

///|
pub fn Duration::to_minutes(self : Duration) -> Double {
  @ffi.ffi_duration_to_minutes(@ffi.js(self))
}

///|
pub fn Duration::to_hours(self : Duration) -> Double {
  @ffi.ffi_duration_to_hours(@ffi.js(self))
}

///|
pub fn Duration::to_days(self : Duration) -> Double {
  @ffi.ffi_duration_to_days(@ffi.js(self))
}

///|
pub fn Duration::is_zero(self : Duration) -> Bool {
  @ffi.ffi_duration_is_zero(@ffi.js(self))
}

///|
pub fn Duration::is_finite(self : Duration) -> Bool {
  @ffi.ffi_duration_is_finite(@ffi.js(self))
}

///|
pub fn Duration::add(self : Duration, other : Duration) -> Duration {
  @ffi.ffi_duration_sum(@ffi.js(self), @ffi.js(other)).cast()
}

///|
pub fn Duration::subtract(self : Duration, other : Duration) -> Duration {
  @ffi.ffi_duration_subtract(@ffi.js(self), @ffi.js(other)).cast()
}

///|
pub fn Duration::times(self : Duration, factor : Double) -> Duration {
  @ffi.ffi_duration_times(@ffi.js(self), factor).cast()
}

///|
pub fn Duration::max(self : Duration, other : Duration) -> Duration {
  @ffi.ffi_duration_max(@ffi.js(self), @ffi.js(other)).cast()
}

///|
pub fn Duration::min(self : Duration, other : Duration) -> Duration {
  @ffi.ffi_duration_min(@ffi.js(self), @ffi.js(other)).cast()
}

///|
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
pub impl Add for Duration with fn add(self, other) {
  @ffi.ffi_duration_sum(@ffi.js(self), @ffi.js(other)).cast()
}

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
pub fn millis(n : Int32) -> Duration {
  Duration::millis(n)
}

///|
/// Shorthand constructor for `Duration::seconds(n)`.
pub fn seconds(n : Int32) -> Duration {
  Duration::seconds(n)
}

///|
/// Shorthand constructor for `Duration::minutes(n)`.
pub fn minutes(n : Int32) -> Duration {
  Duration::minutes(n)
}

///|
/// Shorthand constructor for `Duration::hours(n)`.
pub fn hours(n : Int32) -> Duration {
  Duration::hours(n)
}

///|
/// Shorthand constructor for `Duration::days(n)`.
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
