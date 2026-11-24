// Generated auxiliary types and named string-union enums by scripts/gen-effect.mjs for Data. Do not edit.

///|
/// - **Extension**: Generated opaque handle for `Data`.
#external
pub type Components

///|
/// - **Extension**: Generated opaque handle for `Data`.
#external
pub type CronTz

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
pub type DateTimeOptions

///|
/// - **Extension**: Generated opaque handle for `Data`.
#external
pub type DateTimeParts

///|
/// - **Extension**: Generated opaque handle for `Data`.
#external
pub type Duration

///|
/// - **Extension**: Generated opaque handle for `Data`.
#external
pub type Input

///|
/// - **Extension**: Generated opaque handle for `Data`.
#external
pub type IterableIterator

///|
/// - **Extension**: Generated opaque handle for `Data`.
#external
pub type Named

///|
/// - **Extension**: Generated opaque handle for `Data`.
#external
pub type NoInfer

///|
/// - **Extension**: Generated opaque handle for `Data`.
#external
pub type Ordering

///|
/// - **Extension**: Generated opaque handle for `Data`.
#external
pub type PartsWithWeekday

///|
/// - **Extension**: Generated opaque handle for `Data`.
#external
pub type SemVerError

///|
/// - **Extension**: Generated opaque handle for `Data`.
#external
pub type SemVerOptions

///|
/// - **Extension**: Generated opaque handle for `Data`.
#external
pub type SemVerPrereleaseItem

///|
/// - **Extension**: Generated opaque handle for `Data`.
#external
pub type SemVerRangeOptions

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
