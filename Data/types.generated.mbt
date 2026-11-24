// Generated auxiliary types and named string-union enums by scripts/gen-effect.mjs for Data. Do not edit.

///|
/// - **Extension**: Generated opaque handle for `Data`.
#external
pub type Components

///|
/// Construct a `Components` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn Components::from_json(json : Json) -> Components {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Data`.
#external
pub type CronValues

///|
/// - **Extension**: Generated opaque handle for `Data`.
#external
pub type DateTimeClampOut

///|
/// - **Extension**: Generated opaque handle for `Data`.
#external
pub type DateTimeFormat

///|
/// - **Extension**: Generated opaque handle for `Data`.
#external
pub type DateTimeMatchOut

///|
/// - **Extension**: Generated opaque handle for `Data`.
#external
pub type DateTimeMaxOut

///|
/// - **Extension**: Generated opaque handle for `Data`.
#external
pub type DateTimeMinOut

///|
/// - **Extension**: Generated opaque handle for `Data`.
#external
pub type DateTimePartsRaw

///|
/// Construct a `DateTimePartsRaw` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn DateTimePartsRaw::from_json(json : Json) -> DateTimePartsRaw {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Data`.
#external
pub type IterableIterator

///|
/// - **Extension**: Generated opaque handle for `Data`.
#external
pub type Named

///|
/// Read the `_tag` field of `Named`.
///
/// - **Extension**: Generated data-record field getter for `effect/DateTime.zoneMakeNamedUnsafe` (`_tag: "Named"`).
pub fn Named::tag(self : Named) -> String {
  ffi_get_named_tag(self)
}

///|
/// Read the `id` field of `Named`.
///
/// - **Extension**: Generated data-record field getter for `effect/DateTime.zoneMakeNamedUnsafe` (`id: string`).
pub fn Named::id(self : Named) -> String {
  ffi_get_named_id(self)
}

///|
/// - **Extension**: Generated opaque handle for `Data`.
#external
pub type Ordering

///|
/// - **Extension**: Generated opaque handle for `Data`.
#external
pub type PartsWithWeekday

///|
/// Read the `millisecond` field of `PartsWithWeekday`.
///
/// - **Extension**: Generated data-record field getter for `effect/DateTime.toParts` (`millisecond: number`).
pub fn PartsWithWeekday::millisecond(self : PartsWithWeekday) -> Int32 {
  @ffi.ffi_to_int32(ffi_get_parts_with_weekday_millisecond(self))
}

///|
/// Read the `second` field of `PartsWithWeekday`.
///
/// - **Extension**: Generated data-record field getter for `effect/DateTime.toParts` (`second: number`).
pub fn PartsWithWeekday::second(self : PartsWithWeekday) -> Int32 {
  @ffi.ffi_to_int32(ffi_get_parts_with_weekday_second(self))
}

///|
/// Read the `minute` field of `PartsWithWeekday`.
///
/// - **Extension**: Generated data-record field getter for `effect/DateTime.toParts` (`minute: number`).
pub fn PartsWithWeekday::minute(self : PartsWithWeekday) -> Int32 {
  @ffi.ffi_to_int32(ffi_get_parts_with_weekday_minute(self))
}

///|
/// Read the `hour` field of `PartsWithWeekday`.
///
/// - **Extension**: Generated data-record field getter for `effect/DateTime.toParts` (`hour: number`).
pub fn PartsWithWeekday::hour(self : PartsWithWeekday) -> Int32 {
  @ffi.ffi_to_int32(ffi_get_parts_with_weekday_hour(self))
}

///|
/// Read the `day` field of `PartsWithWeekday`.
///
/// - **Extension**: Generated data-record field getter for `effect/DateTime.toParts` (`day: number`).
pub fn PartsWithWeekday::day(self : PartsWithWeekday) -> Int32 {
  @ffi.ffi_to_int32(ffi_get_parts_with_weekday_day(self))
}

///|
/// Read the `weekDay` field of `PartsWithWeekday`.
///
/// - **Extension**: Generated data-record field getter for `effect/DateTime.toParts` (`weekDay: number`).
pub fn PartsWithWeekday::week_day(self : PartsWithWeekday) -> Int32 {
  @ffi.ffi_to_int32(ffi_get_parts_with_weekday_week_day(self))
}

///|
/// Read the `month` field of `PartsWithWeekday`.
///
/// - **Extension**: Generated data-record field getter for `effect/DateTime.toParts` (`month: number`).
pub fn PartsWithWeekday::month(self : PartsWithWeekday) -> Int32 {
  @ffi.ffi_to_int32(ffi_get_parts_with_weekday_month(self))
}

///|
/// Read the `year` field of `PartsWithWeekday`.
///
/// - **Extension**: Generated data-record field getter for `effect/DateTime.toParts` (`year: number`).
pub fn PartsWithWeekday::year(self : PartsWithWeekday) -> Int32 {
  @ffi.ffi_to_int32(ffi_get_parts_with_weekday_year(self))
}

///|
/// - **Extension**: Generated opaque handle for `Data`.
#external
pub type SemVerError

///|
/// String-literal union `Disambiguation` from `effect/DateTime`.
///
/// - **Extension**: Generated named string-union enum for `Data`.
#derive(Eq)
pub(all) enum Disambiguation {
  Compatible
  Earlier
  Later
  Reject
}

///|
pub extend Disambiguation with Eq::{equal, not_equal}

///|
pub impl Show for Disambiguation with fn output(self, logger) {
  let s = match self {
    Compatible => "compatible"
    Earlier => "earlier"
    Later => "later"
    Reject => "reject"
  }
  logger.write_string(s)
}

///|
pub extend Disambiguation with Show::{to_string, output}

///|
/// Parse an upstream string literal into `Disambiguation`.
///
/// - **Extension**: Generated enum string parser.
pub fn Disambiguation::from_string(s : String) -> Disambiguation? {
  match s {
    "compatible" => Some(Compatible)
    "earlier" => Some(Earlier)
    "later" => Some(Later)
    "reject" => Some(Reject)
    _ => None
  }
}

///|
/// String-literal union `DstOverlapPolicy` from `effect/Cron`.
///
/// - **Extension**: Generated named string-union enum for `Data`.
#derive(Eq)
pub(all) enum DstOverlapPolicy {
  Both
  Earlier
  Later
}

///|
pub extend DstOverlapPolicy with Eq::{equal, not_equal}

///|
pub impl Show for DstOverlapPolicy with fn output(self, logger) {
  let s = match self {
    Both => "both"
    Earlier => "earlier"
    Later => "later"
  }
  logger.write_string(s)
}

///|
pub extend DstOverlapPolicy with Show::{to_string, output}

///|
/// Parse an upstream string literal into `DstOverlapPolicy`.
///
/// - **Extension**: Generated enum string parser.
pub fn DstOverlapPolicy::from_string(s : String) -> DstOverlapPolicy? {
  match s {
    "both" => Some(Both)
    "earlier" => Some(Earlier)
    "later" => Some(Later)
    _ => None
  }
}

///|
/// String-literal union `ReleaseType` from `effect/SemVer`.
///
/// - **Extension**: Generated named string-union enum for `Data`.
#derive(Eq)
pub(all) enum ReleaseType {
  Major
  Minor
  Patch
  Premajor
  Preminor
  Prepatch
  Prerelease
}

///|
pub extend ReleaseType with Eq::{equal, not_equal}

///|
pub impl Show for ReleaseType with fn output(self, logger) {
  let s = match self {
    Major => "major"
    Minor => "minor"
    Patch => "patch"
    Premajor => "premajor"
    Preminor => "preminor"
    Prepatch => "prepatch"
    Prerelease => "prerelease"
  }
  logger.write_string(s)
}

///|
pub extend ReleaseType with Show::{to_string, output}

///|
/// Parse an upstream string literal into `ReleaseType`.
///
/// - **Extension**: Generated enum string parser.
pub fn ReleaseType::from_string(s : String) -> ReleaseType? {
  match s {
    "major" => Some(Major)
    "minor" => Some(Minor)
    "patch" => Some(Patch)
    "premajor" => Some(Premajor)
    "preminor" => Some(Preminor)
    "prepatch" => Some(Prepatch)
    "prerelease" => Some(Prerelease)
    _ => None
  }
}

///|
/// String-literal union `UnitSingular` from `effect/DateTime`.
///
/// - **Extension**: Generated named string-union enum for `Data`.
#derive(Eq)
pub(all) enum UnitSingular {
  Day
  Hour
  Millisecond
  Minute
  Month
  Second
  Week
  Year
}

///|
pub extend UnitSingular with Eq::{equal, not_equal}

///|
pub impl Show for UnitSingular with fn output(self, logger) {
  let s = match self {
    Day => "day"
    Hour => "hour"
    Millisecond => "millisecond"
    Minute => "minute"
    Month => "month"
    Second => "second"
    Week => "week"
    Year => "year"
  }
  logger.write_string(s)
}

///|
pub extend UnitSingular with Show::{to_string, output}

///|
/// Parse an upstream string literal into `UnitSingular`.
///
/// - **Extension**: Generated enum string parser.
pub fn UnitSingular::from_string(s : String) -> UnitSingular? {
  match s {
    "day" => Some(Day)
    "hour" => Some(Hour)
    "millisecond" => Some(Millisecond)
    "minute" => Some(Minute)
    "month" => Some(Month)
    "second" => Some(Second)
    "week" => Some(Week)
    "year" => Some(Year)
    _ => None
  }
}
