///|
#derive(Eq, Debug)
pub(all) suberror DataError {
  DataError(message~ : String)
}

///|
pub extend DataError with Eq::{equal, not_equal}

///|
pub extend DataError with Debug::{to_repr}

///|
pub impl Show for DataError with fn output(self, logger) {
  let DataError(message~) = self
  logger.write_string(message)
}

///|
pub extend DataError with Show::{to_string, output}

///|
pub fn DataError::message(self : DataError) -> String {
  let DataError(message~) = self
  message
}

///|
fn[T] decode_data_result(res : @ffi.Js) -> T raise DataError {
  if ffi_result_is_success(res) {
    ffi_result_ok_val(res).cast()
  } else {
    raise DataError(message=ffi_result_err_msg(res))
  }
}

// ---- RFC 6902 JsonPatch & RFC 6901 JsonPointer ----------------------------------

///|
/// An ordered sequence of RFC 6902 JSON Patch operations (`effect/JsonPatch`).
#external
pub type JsonPatch

///|
/// Compute a deterministic RFC 6902 JSON Patch transforming `old_json` into `new_json`.
pub fn json_diff(
  old_json : String,
  new_json : String,
) -> JsonPatch raise DataError {
  let parsed = ffi_json_parse_pair(old_json, new_json)
  if ffi_try_ok(parsed) {
    let old_val = @ffi.ffi_get(parsed, "oldVal")
    let new_val = @ffi.ffi_get(parsed, "newVal")
    ffi_json_patch_get(old_val, new_val).cast()
  } else {
    raise DataError(message=ffi_try_err(parsed))
  }
}

///|
/// Serialize a `JsonPatch` document as JSON text.
pub fn JsonPatch::to_json(self : JsonPatch) -> String {
  ffi_json_stringify(@ffi.js(self))
}

///|
/// Parse and validate an RFC 6902 `JsonPatch` document from JSON text.
pub fn JsonPatch::from_json(json : String) -> JsonPatch raise DataError {
  let r = ffi_json_patch_parse(json)
  if ffi_try_ok(r) {
    ffi_try_val(r).cast()
  } else {
    raise DataError(message=ffi_try_err(r))
  }
}

///|
/// Return `true` when this patch contains no operations.
pub fn JsonPatch::is_empty(self : JsonPatch) -> Bool {
  ffi_json_patch_is_empty(@ffi.js(self))
}

///|
/// Number of operations in this patch.
pub fn JsonPatch::length(self : JsonPatch) -> Int32 {
  ffi_json_patch_len(@ffi.js(self))
}

///|
/// Apply this `JsonPatch` to a JSON document string and return the resulting JSON string.
pub fn JsonPatch::apply_json(
  self : JsonPatch,
  doc_json : String,
) -> String raise DataError {
  let r = ffi_json_patch_apply_str(
    ffi_json_patch_apply,
    @ffi.js(self),
    doc_json,
  )
  if ffi_try_ok(r) {
    ffi_try_val(r).cast()
  } else {
    raise DataError(message=ffi_try_err(r))
  }
}

///|
/// Compute a deterministic RFC 6902 `JsonPatch` between two MoonBit `Json` values.
pub fn JsonPatch::diff_value(old_doc : Json, new_doc : Json) -> JsonPatch {
  ffi_json_patch_get(
    @ffi.js(@Schema.json_to_unknown(old_doc)),
    @ffi.js(@Schema.json_to_unknown(new_doc)),
  ).cast()
}

///|
/// Apply this `JsonPatch` to a MoonBit `Json` value and return the patched `Json`.
pub fn JsonPatch::apply_value(
  self : JsonPatch,
  doc : Json,
) -> Json raise DataError {
  let r = ffi_json_patch_apply_val(
    ffi_json_patch_apply,
    @ffi.js(self),
    @ffi.js(@Schema.json_to_unknown(doc)),
  )
  if ffi_try_ok(r) {
    @Schema.unknown_to_json(ffi_try_val(r).cast())
  } else {
    raise DataError(message=ffi_try_err(r))
  }
}

///|
/// Convert this `JsonPatch` into its MoonBit `Json` array representation.
pub fn JsonPatch::to_json_value(self : JsonPatch) -> Json {
  @Schema.unknown_to_json(@Schema.Unknown::from(self))
}

///|
/// Validate and construct a `JsonPatch` from a MoonBit `Json` value.
pub fn JsonPatch::from_json_value(raw : Json) -> JsonPatch raise DataError {
  let r = ffi_json_patch_validate(@ffi.js(@Schema.json_to_unknown(raw)))
  if ffi_try_ok(r) {
    ffi_try_val(r).cast()
  } else {
    raise DataError(message=ffi_try_err(r))
  }
}

///|
/// Encode `old_val` and `new_val` with `schema` and compute their structural `JsonPatch`.
pub fn[T, Enc, R] JsonPatch::diff_schema(
  schema : @Schema.Schema[T, Enc],
  old_val : T,
  new_val : T,
) -> @Effect.Effect[JsonPatch, Error, R] {
  schema
  .encode(old_val)
  .widen()
  .flat_map(fn(old_enc) {
    schema
    .encode(new_val)
    .widen()
    .map(fn(new_enc) {
      ffi_json_patch_get(@ffi.js(old_enc), @ffi.js(new_enc)).cast()
    })
  })
}

///|
/// Encode `val` with `schema`, apply this `JsonPatch`, and decode back through `schema`.
pub fn[T, Enc, R] JsonPatch::apply_schema(
  self : JsonPatch,
  schema : @Schema.Schema[T, Enc],
  val : T,
) -> @Effect.Effect[T, Error, R] {
  schema
  .encode(val)
  .widen()
  .flat_map(fn(enc) {
    let r = ffi_json_patch_apply_val(
      ffi_json_patch_apply,
      @ffi.js(self),
      @ffi.js(enc),
    )
    if ffi_try_ok(r) {
      let patched : @Schema.Unknown = ffi_try_val(r).cast()
      schema.decode_unknown(patched).widen()
    } else {
      let err : Error = DataError(message=ffi_try_err(r))
      @Effect.fail(err)
    }
  })
}

///|
/// Escape a single RFC 6901 JSON Pointer reference token (`~` -> `~0`, `/` -> `~1`).
pub fn json_pointer_escape(token : String) -> String {
  ffi_jp_escape(token)
}

///|
/// Unescape a single RFC 6901 JSON Pointer reference token (`~1` -> `/`, `~0` -> `~`).
pub fn json_pointer_unescape(token : String) -> String {
  ffi_jp_unescape(token)
}

///|
/// Parse an RFC 6901 JSON Pointer (`"/a/b"` or URI fragment `"#/a/b"` / `""` / `"#"`)
/// into decoded path tokens.
pub fn json_pointer_parse(ptr : String) -> Array[String] raise DataError {
  let raw = ffi_jp_parse_any(ptr, ffi_jp_parse_uri, ffi_jp_unescape)
  if @ffi.ffi_is_undefined(raw) {
    raise DataError(message="Invalid JSON Pointer: " + ptr)
  } else {
    let arr : FixedArray[String] = raw.cast()
    Array::from_fixed_array(arr)
  }
}

///|
/// Format path tokens as an RFC 6901 JSON Pointer URI fragment (`JsonPointer.formatUriFragment`).
pub fn json_pointer_format(tokens : Array[String]) -> String {
  ffi_jp_format_uri(FixedArray::from_array(tokens))
}

// ---- Cron -----------------------------------------------------------------------

///|
/// Parsed cron schedule (`effect/Cron`).
#external
pub type Cron

///|
pub fn Cron::parse(expr : String, tz? : TimeZone) -> Cron raise DataError {
  let tz_js = match tz {
    Some(z) => @ffi.js(z)
    None => @ffi.ffi_undefined()
  }
  decode_data_result(ffi_cron_parse(expr, tz_js))
}

///|
pub fn Cron::format(self : Cron) -> String {
  ffi_cron_format(@ffi.js(self))
}

///|
pub fn Cron::matches_millis(self : Cron, epoch_millis : Double) -> Bool {
  ffi_cron_match(@ffi.js(self), epoch_millis)
}

///|
pub fn Cron::next_millis(self : Cron, after_epoch_millis : Double) -> Double {
  ffi_date_millis(ffi_cron_next(@ffi.js(self), after_epoch_millis))
}

///|
pub fn Cron::equals(self : Cron, other : Cron) -> Bool {
  ffi_cron_equals(@ffi.js(self), @ffi.js(other))
}

///|
pub impl Eq for Cron with fn equal(self, other) {
  self.equals(other)
}

///|
pub extend Cron with Eq::{equal, not_equal}

///|
pub impl Show for Cron with fn output(self, logger) {
  logger.write_string(self.format())
}

///|
pub extend Cron with Show::{to_string, output}

// ---- SemVer & SemVerRange -------------------------------------------------------

///|
/// Strict Semantic Versioning 2.0.0 value (`effect/SemVer`).
#external
pub type SemVer

///|
pub fn SemVer::parse(s : String) -> SemVer raise DataError {
  decode_data_result(ffi_semver_parse(s))
}

///|
pub fn SemVer::format(self : SemVer) -> String {
  ffi_semver_format(@ffi.js(self))
}

///|
pub fn SemVer::major(self : SemVer) -> Int32 {
  ffi_semver_major(@ffi.js(self))
}

///|
pub fn SemVer::minor(self : SemVer) -> Int32 {
  ffi_semver_minor(@ffi.js(self))
}

///|
pub fn SemVer::patch(self : SemVer) -> Int32 {
  ffi_semver_patch(@ffi.js(self))
}

///|
pub fn SemVer::bump_major(self : SemVer) -> SemVer {
  ffi_semver_bump_major(@ffi.js(self)).cast()
}

///|
pub fn SemVer::bump_minor(self : SemVer) -> SemVer {
  ffi_semver_bump_minor(@ffi.js(self)).cast()
}

///|
pub fn SemVer::bump_patch(self : SemVer) -> SemVer {
  ffi_semver_bump_patch(@ffi.js(self)).cast()
}

///|
pub fn SemVer::compare_to(self : SemVer, other : SemVer) -> Int32 {
  ffi_semver_order(@ffi.js(self), @ffi.js(other))
}

///|
pub fn SemVer::equals(self : SemVer, other : SemVer) -> Bool {
  ffi_semver_equals(@ffi.js(self), @ffi.js(other))
}

///|
pub impl Eq for SemVer with fn equal(self, other) {
  self.equals(other)
}

///|
pub extend SemVer with Eq::{equal, not_equal}

///|
pub impl Compare for SemVer with fn compare(self, other) {
  self.compare_to(other)
}

///|
pub extend SemVer with Compare::{compare, op_lt, op_le, op_gt, op_ge}

///|
pub impl Show for SemVer with fn output(self, logger) {
  logger.write_string(self.format())
}

///|
pub extend SemVer with Show::{to_string, output}

///|
/// npm-style version range over `SemVer` (`effect/SemVerRange`).
#external
pub type SemVerRange

///|
pub fn SemVerRange::parse(s : String) -> SemVerRange raise DataError {
  decode_data_result(ffi_semver_range_parse(s))
}

///|
pub fn SemVerRange::format(self : SemVerRange) -> String {
  ffi_semver_range_format(@ffi.js(self))
}

///|
pub fn SemVerRange::matches(self : SemVerRange, ver : SemVer) -> Bool {
  ffi_semver_range_matches(@ffi.js(self), @ffi.js(ver))
}

///|
pub impl Show for SemVerRange with fn output(self, logger) {
  logger.write_string(self.format())
}

///|
pub extend SemVerRange with Show::{to_string, output}

// ---- DateTime (Utc, Zoned, TimeZone) --------------------------------------------

///|
/// Companion handle for `effect/DateTime` effects.
#external
pub type DateTime

///|
/// Absolute UTC instant (`DateTime.Utc`).
#external
pub type Utc

///|
/// Zoned date-time (`DateTime.Zoned`).
#external
pub type Zoned

///|
/// Fixed-offset or named IANA time zone (`DateTime.TimeZone`).
#external
pub type TimeZone

///|
/// Read the current `Utc` instant from the fiber's `Clock` (`DateTime.now`).
pub fn[E, R] DateTime::now() -> @Effect.Effect[Utc, E, R] {
  @Effect.unsafe_from_js(
    ffi_clock_with(fn(clock) {
      @ffi.ffi_map(ffi_clock_millis(clock), fn(ms) { ffi_dt_make_unsafe(ms) })
    }),
  )
}

///|
pub fn Utc::from_epoch_millis(ms : Double) -> Utc {
  ffi_dt_make_unsafe(@ffi.js(ms)).cast()
}

///|
pub fn Utc::from_iso(iso : String) -> Utc raise DataError {
  let opt = ffi_dt_make(@ffi.js(iso))
  if @ffi.ffi_option_is_some(opt) {
    @ffi.ffi_option_value(opt).cast()
  } else {
    raise DataError(message="Invalid ISO DateTime: " + iso)
  }
}

///|
pub fn Utc::to_epoch_millis(self : Utc) -> Double {
  ffi_dt_to_epoch_millis(@ffi.js(self))
}

///|
pub fn Utc::format_iso(self : Utc) -> String {
  ffi_dt_format_iso(@ffi.js(self))
}

///|
pub fn Utc::format_iso_date(self : Utc) -> String {
  ffi_dt_format_iso_date_utc(@ffi.js(self))
}

///|
pub fn Utc::add_millis(self : Utc, delta_ms : Double) -> Utc {
  ffi_dt_add(@ffi.js(self), ffi_dt_millis_parts(delta_ms)).cast()
}

///|
pub fn Utc::to_zoned(self : Utc, tz : TimeZone) -> Zoned {
  ffi_dt_set_zone(@ffi.js(self), @ffi.js(tz)).cast()
}

///|
pub impl Eq for Utc with fn equal(self, other) {
  self.to_epoch_millis() == other.to_epoch_millis()
}

///|
pub extend Utc with Eq::{equal, not_equal}

///|
pub impl Compare for Utc with fn compare(self, other) {
  self.to_epoch_millis().compare(other.to_epoch_millis())
}

///|
pub extend Utc with Compare::{compare, op_lt, op_le, op_gt, op_ge}

///|
pub impl Show for Utc with fn output(self, logger) {
  logger.write_string(self.format_iso())
}

///|
pub extend Utc with Show::{to_string, output}

///|
pub fn TimeZone::utc() -> TimeZone {
  ffi_tz_make_offset(0).cast()
}

///|
pub fn TimeZone::named(iana : String) -> TimeZone raise DataError {
  let opt = ffi_tz_make_named(iana)
  if @ffi.ffi_option_is_some(opt) {
    @ffi.ffi_option_value(opt).cast()
  } else {
    raise DataError(message="Invalid IANA time zone: " + iana)
  }
}

///|
pub impl Show for TimeZone with fn output(self, logger) {
  logger.write_string(ffi_tz_to_string(@ffi.js(self)))
}

///|
pub extend TimeZone with Show::{to_string, output}

///|
/// Format as ISO-8601 with offset and bracketed IANA zone (`DateTime.formatIsoZoned`).
pub fn Zoned::format_iso(self : Zoned) -> String {
  ffi_dt_format_iso_zoned(@ffi.js(self))
}

///|
/// Format as ISO-8601 with numeric offset (`DateTime.formatIsoOffset`).
pub fn Zoned::format_iso_offset(self : Zoned) -> String {
  ffi_dt_format_iso_offset(@ffi.js(self))
}

///|
/// Format the wall-clock `YYYY-MM-DD` date in this `Zoned` time zone.
pub fn Zoned::format_iso_date(self : Zoned) -> String {
  ffi_dt_format_iso_date(@ffi.js(self))
}

///|
pub fn Zoned::to_epoch_millis(self : Zoned) -> Double {
  ffi_dt_to_epoch_millis(@ffi.js(self))
}

///|
pub fn Zoned::to_utc(self : Zoned) -> Utc {
  ffi_dt_to_utc(@ffi.js(self)).cast()
}

///|
pub impl Show for Zoned with fn output(self, logger) {
  logger.write_string(self.format_iso())
}

///|
pub extend Zoned with Show::{to_string, output}
