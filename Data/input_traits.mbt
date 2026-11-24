// ---- DateTime Input Trait & Parts -----------------------------------------------

///|
/// Opaque converted `effect/DateTime.DateTime.Input` value accepted by
/// `DateTime` constructors and zoned helpers (`Utc`, `Zoned`, `DateTime`,
/// epoch-millisecond `Double`, parseable `String`, or `DateTimeParts`).
#external
pub type DateTimeInput

///|
/// Partial calendar and time components for constructing a `DateTime`
/// (`Partial<DateTime.Parts>` in `effect/DateTime`, with 1-based `month`).
#derive(Eq, Debug)
pub(all) struct DateTimeParts {
  year : Int32?
  month : Int32?
  day : Int32?
  hours : Int32?
  minutes : Int32?
  seconds : Int32?
  millis : Int32?
}

///|
pub extend DateTimeParts with Eq::{equal, not_equal}

///|
pub extend DateTimeParts with Debug::{to_repr}

///|
/// Build a `DateTimeParts` record using optional labelled fields.
///
/// - **Extension**: MoonBit idiomatic `DateTime.Parts` constructor in `opraying/effect/Data`.
pub fn DateTimeParts::new(
  year? : Int32,
  month? : Int32,
  day? : Int32,
  hours? : Int32,
  minutes? : Int32,
  seconds? : Int32,
  millis? : Int32,
) -> DateTimeParts {
  { year, month, day, hours, minutes, seconds, millis, }
}

///|
fn opt_int32_to_js(v : Int32?) -> @ffi.Js {
  match v {
    Some(n) => @ffi.js(n)
    None => @ffi.ffi_undefined()
  }
}

///|
extern "js" fn ffi_bigint_to_number(n : @ffi.Js) -> Double =
  #| (n) => Number(n)

///|
/// Idiomatic conversion into `effect/DateTime.DateTime.Input`.
///
/// Implemented for `DateTimeInput`, `Utc`, `Zoned`, `DateTime`, `Double`
/// (epoch milliseconds), `Int64` (signed epoch milliseconds via
/// `@ffi.ffi_i64_out`), `String` (ISO / RFC date string), and `DateTimeParts`.
pub(open) trait ToDateTimeInput {
  fn to_date_time_input(Self) -> DateTimeInput
}

///|
/// Convert any `ToDateTimeInput` value into a concrete `DateTimeInput`
/// (useful for optional `DateTimeInput?` parameters).
///
/// - **Extension**: MoonBit idiomatic input trait helper in `opraying/effect/Data`.
pub fn[T : ToDateTimeInput] DateTimeInput::from(value : T) -> DateTimeInput {
  value.to_date_time_input()
}

///|
pub impl ToDateTimeInput for DateTimeInput with fn to_date_time_input(self) {
  self
}

///|
pub extend DateTimeInput with ToDateTimeInput::{to_date_time_input}

///|
pub impl ToDateTimeInput for Utc with fn to_date_time_input(self) {
  @ffi.js(self).cast()
}

///|
pub extend Utc with ToDateTimeInput::{to_date_time_input}

///|
pub impl ToDateTimeInput for Zoned with fn to_date_time_input(self) {
  @ffi.js(self).cast()
}

///|
pub extend Zoned with ToDateTimeInput::{to_date_time_input}

///|
pub impl ToDateTimeInput for DateTime with fn to_date_time_input(self) {
  @ffi.js(self).cast()
}

///|
pub extend DateTime with ToDateTimeInput::{to_date_time_input}

///|
pub impl ToDateTimeInput for Double with fn to_date_time_input(self) {
  @ffi.js(self).cast()
}

///|
pub impl ToDateTimeInput for Int64 with fn to_date_time_input(self) {
  @ffi.js(ffi_bigint_to_number(@ffi.ffi_i64_out(self))).cast()
}

///|
pub impl ToDateTimeInput for String with fn to_date_time_input(self) {
  @ffi.js(self).cast()
}

///|
pub impl ToDateTimeInput for DateTimeParts with fn to_date_time_input(self) {
  @ffi.ffi_date_time_parts(
    opt_int32_to_js(self.year),
    opt_int32_to_js(self.month),
    opt_int32_to_js(self.day),
    opt_int32_to_js(self.hours),
    opt_int32_to_js(self.minutes),
    opt_int32_to_js(self.seconds),
    opt_int32_to_js(self.millis),
  ).cast()
}

///|
pub extend DateTimeParts with ToDateTimeInput::{to_date_time_input}

// ---- Utc / Zoned -> DateTime Upcasts --------------------------------------------

///|
/// Upcast a `Utc` timestamp to `DateTime` (zero-cost identity: in Effect v4
/// `DateTime = Utc | Zoned`).
///
/// - **Extension**: MoonBit zero-cost `DateTime` upcast in `opraying/effect/Data`.
pub fn Utc::to_date_time(self : Utc) -> DateTime {
  @ffi.js(self).cast()
}

///|
/// Upcast a `Zoned` timestamp to `DateTime` (zero-cost identity: in Effect v4
/// `DateTime = Utc | Zoned`).
///
/// - **Extension**: MoonBit zero-cost `DateTime` upcast in `opraying/effect/Data`.
pub fn Zoned::to_date_time(self : Zoned) -> DateTime {
  @ffi.js(self).cast()
}

///|
/// Construct a `DateTime` from a `Utc` timestamp (zero-cost identity: in Effect
/// v4 `DateTime = Utc | Zoned`).
///
/// - **Extension**: MoonBit zero-cost `DateTime` upcast in `opraying/effect/Data`.
pub fn DateTime::from_utc(utc : Utc) -> DateTime {
  @ffi.js(utc).cast()
}

///|
/// Construct a `DateTime` from a `Zoned` timestamp (zero-cost identity: in
/// Effect v4 `DateTime = Utc | Zoned`).
///
/// - **Extension**: MoonBit zero-cost `DateTime` upcast in `opraying/effect/Data`.
pub fn DateTime::from_zoned(zoned : Zoned) -> DateTime {
  @ffi.js(zoned).cast()
}
