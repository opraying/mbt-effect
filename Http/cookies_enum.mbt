// ---- Curated HTTP Cookie Enums --------------------------------------------------

///|
/// `SameSite` cookie attribute (`"lax" | "strict" | "none"`).
#derive(Eq, @debug.Debug)
pub(all) enum SameSite {
  Lax
  Strict
  None_
}

///|
pub extend SameSite with Eq::{equal, not_equal}

///|
pub extend SameSite with @debug.Debug::{to_repr}

///|
pub impl Show for SameSite with fn output(self, logger) {
  let s = match self {
    Lax => "lax"
    Strict => "strict"
    None_ => "none"
  }
  logger.write_string(s)
}

///|
pub extend SameSite with Show::{to_string, output}

///|
/// Parse a cookie `SameSite` attribute string (`"lax"`, `"strict"`, `"none"`).
///
/// - **Extension**: MoonBit curated enum helper in `opraying/effect/Http`.
pub fn SameSite::from_string(s : String) -> SameSite? {
  match s {
    "lax" => Some(Lax)
    "strict" => Some(Strict)
    "none" => Some(None_)
    _ => None
  }
}

///|
/// `Priority` cookie attribute (`"high" | "medium" | "low"`).
#derive(Eq, @debug.Debug)
pub(all) enum CookiePriority {
  High
  Medium
  Low
}

///|
pub extend CookiePriority with Eq::{equal, not_equal}

///|
pub extend CookiePriority with @debug.Debug::{to_repr}

///|
pub impl Show for CookiePriority with fn output(self, logger) {
  let s = match self {
    High => "high"
    Medium => "medium"
    Low => "low"
  }
  logger.write_string(s)
}

///|
pub extend CookiePriority with Show::{to_string, output}

///|
/// Parse a cookie `Priority` attribute string (`"high"`, `"medium"`, `"low"`).
///
/// - **Extension**: MoonBit curated enum helper in `opraying/effect/Http`.
pub fn CookiePriority::from_string(s : String) -> CookiePriority? {
  match s {
    "high" => Some(High)
    "medium" => Some(Medium)
    "low" => Some(Low)
    _ => None
  }
}
