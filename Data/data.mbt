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
/// - **Extension**: MoonBit `suberror` / standard trait accessor helper.
pub fn DataError::message(self : DataError) -> String {
  let DataError(message~) = self
  message
}

///|
let sample_data_error : DataError = DataError(message="")

///|
/// Full-fidelity decoder from a raw upstream `DataError` into MoonBit
/// `DataError`.
///
/// - **Extension**: MoonBit `suberror` raw error decoder in `opraying/effect/Data`.
pub fn DataError::from_raw(raw : @Effect.RawError) -> DataError {
  let e = @ffi.js(raw)
  if @ffi.ffi_same_proto(e, @ffi.js(sample_data_error)) {
    e.cast()
  } else {
    DataError(message=@ffi.ffi_error_message(e))
  }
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
///
/// - **Upstream**: `effect/JsonPatch.get`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/JsonPatch#get
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/JsonPatch.ts#L184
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
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Data`.
pub fn JsonPatch::to_json(self : JsonPatch) -> String {
  ffi_json_stringify(@ffi.js(self))
}

///|
/// Parse and validate an RFC 6902 `JsonPatch` document from JSON text.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Data`.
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
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Data`.
pub fn JsonPatch::is_empty(self : JsonPatch) -> Bool {
  ffi_json_patch_is_empty(@ffi.js(self))
}

///|
/// Number of operations in this patch.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Data`.
pub fn JsonPatch::length(self : JsonPatch) -> Int32 {
  ffi_json_patch_len(@ffi.js(self))
}

///|
/// Apply this `JsonPatch` to a JSON document string and return the resulting JSON string.
///
/// - **Upstream**: `effect/JsonPatch.apply`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/JsonPatch#apply
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/JsonPatch.ts#L287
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
///
/// - **Upstream**: `effect/JsonPatch.get`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/JsonPatch#get
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/JsonPatch.ts#L184
pub fn JsonPatch::diff_value(old_doc : Json, new_doc : Json) -> JsonPatch {
  ffi_json_patch_get(
    @ffi.js(@Schema.json_to_unknown(old_doc)),
    @ffi.js(@Schema.json_to_unknown(new_doc)),
  ).cast()
}

///|
/// Apply this `JsonPatch` to a MoonBit `Json` value and return the patched `Json`.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Data`.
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
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Data`.
pub fn JsonPatch::to_json_value(self : JsonPatch) -> Json {
  @Schema.unknown_to_json(@Schema.Unknown::from(self))
}

///|
/// Validate and construct a `JsonPatch` from a MoonBit `Json` value.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Data`.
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
///
/// - **Upstream**: `effect/JsonPatch.get`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/JsonPatch#get
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/JsonPatch.ts#L184
pub fn[T, Enc, R] JsonPatch::diff_schema(
  schema : @Schema.Schema[T, Enc],
  old_val : T,
  new_val : T,
) -> @Effect.Effect[JsonPatch, Error, R] {
  @Effect.gen(g => {
    let old_enc = schema.encode(old_val).widen().bind(g)
    let new_enc = schema.encode(new_val).widen().bind(g)
    ffi_json_patch_get(@ffi.js(old_enc), @ffi.js(new_enc)).cast()
  })
}

///|
/// Encode `val` with `schema`, apply this `JsonPatch`, and decode back through `schema`.
///
/// - **Upstream**: `effect/JsonPatch.apply`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/JsonPatch#apply
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/JsonPatch.ts#L287
pub fn[T, Enc, R] JsonPatch::apply_schema(
  self : JsonPatch,
  schema : @Schema.Schema[T, Enc],
  val : T,
) -> @Effect.Effect[T, Error, R] {
  @Effect.gen(g => {
    let enc = schema.encode(val).widen().bind(g)
    let r = ffi_json_patch_apply_val(
      ffi_json_patch_apply,
      @ffi.js(self),
      @ffi.js(enc),
    )
    if ffi_try_ok(r) {
      let patched : @Schema.Unknown = ffi_try_val(r).cast()
      schema.decode_unknown(patched).widen().bind(g)
    } else {
      let err : Error = DataError(message=ffi_try_err(r))
      @Effect.fail(err).bind(g)
    }
  })
}

///|
/// Escape a single RFC 6901 JSON Pointer reference token (`~` -> `~0`, `/` -> `~1`).
///
/// - **Upstream**: `effect/JsonPointer.escapeToken`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/JsonPointer#escapeToken
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/JsonPointer.ts#L44
pub fn json_pointer_escape(token : String) -> String {
  ffi_jp_escape(token)
}

///|
/// Unescape a single RFC 6901 JSON Pointer reference token (`~1` -> `/`, `~0` -> `~`).
///
/// - **Upstream**: `effect/JsonPointer.unescapeToken`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/JsonPointer#unescapeToken
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/JsonPointer.ts#L81
pub fn json_pointer_unescape(token : String) -> String {
  ffi_jp_unescape(token)
}

///|
/// Parse an RFC 6901 JSON Pointer (`"/a/b"` or URI fragment `"#/a/b"` / `""` / `"#"`)
/// into decoded path tokens.
///
/// - **Upstream**: `effect/JsonPointer.parseUriFragment`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/JsonPointer#parseUriFragment
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/JsonPointer.ts#L139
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
///
/// - **Upstream**: `effect/JsonPointer.formatUriFragment`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/JsonPointer#formatUriFragment
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/JsonPointer.ts#L173
pub fn json_pointer_format(tokens : ArrayView[String]) -> String {
  ffi_jp_format_uri(FixedArray::makei(tokens.length(), fn(i) { tokens[i] }))
}

// ---- Cron -----------------------------------------------------------------------

///|
/// Parsed cron schedule (`effect/Cron`).
#external
pub type Cron

///|
/// - **Upstream**: `effect/Cron.parse`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Cron#parse
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Cron.ts#L614
pub fn Cron::parse(expr : String, tz? : TimeZone) -> Cron raise DataError {
  let tz_js = match tz {
    Some(z) => @ffi.js(z)
    None => @ffi.ffi_undefined()
  }
  decode_data_result(ffi_cron_parse(expr, tz_js))
}

///|
/// - **Upstream**: `effect/Cron.format`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Cron#format
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Cron.ts#L719
pub fn Cron::format(self : Cron) -> String {
  ffi_cron_format(@ffi.js(self))
}

///|
/// - **Upstream**: `effect/Cron.match`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Cron#match
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Cron.ts#L791
pub fn Cron::matches_millis(self : Cron, epoch_millis : Double) -> Bool {
  ffi_cron_match(@ffi.js(self), epoch_millis)
}

///|
/// - **Upstream**: `effect/Cron.next`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Cron#next
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Cron.ts#L869
pub fn Cron::next_millis(self : Cron, after_epoch_millis : Double) -> Double {
  ffi_date_millis(ffi_cron_next(@ffi.js(self), after_epoch_millis))
}

///|
/// - **Upstream**: `effect/Cron.equals`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Cron#equals
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Cron.ts#L1326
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
/// - **Upstream**: `effect/SemVer.parse`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/SemVer#parse
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/SemVer.ts#L373
pub fn SemVer::parse(s : String) -> SemVer raise DataError {
  decode_data_result(ffi_semver_parse(s))
}

///|
/// - **Upstream**: `effect/SemVer.format`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/SemVer#format
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/SemVer.ts#L436
pub fn SemVer::format(self : SemVer) -> String {
  ffi_semver_format(@ffi.js(self))
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Data`.
pub fn SemVer::major(self : SemVer) -> Int32 {
  ffi_semver_major(@ffi.js(self))
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Data`.
pub fn SemVer::minor(self : SemVer) -> Int32 {
  ffi_semver_minor(@ffi.js(self))
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Data`.
pub fn SemVer::patch(self : SemVer) -> Int32 {
  ffi_semver_patch(@ffi.js(self))
}

///|
/// - **Upstream**: `effect/SemVer.bumpMajor`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/SemVer#bumpMajor
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/SemVer.ts#L914
pub fn SemVer::bump_major(self : SemVer) -> SemVer {
  ffi_semver_bump_major(@ffi.js(self)).cast()
}

///|
/// - **Upstream**: `effect/SemVer.bumpMinor`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/SemVer#bumpMinor
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/SemVer.ts#L936
pub fn SemVer::bump_minor(self : SemVer) -> SemVer {
  ffi_semver_bump_minor(@ffi.js(self)).cast()
}

///|
/// - **Upstream**: `effect/SemVer.bumpPatch`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/SemVer#bumpPatch
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/SemVer.ts#L958
pub fn SemVer::bump_patch(self : SemVer) -> SemVer {
  ffi_semver_bump_patch(@ffi.js(self)).cast()
}

///|
/// - **Upstream**: `effect/SemVer.Order`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/SemVer#Order
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/SemVer.ts#L512
pub fn SemVer::compare_to(self : SemVer, other : SemVer) -> Int32 {
  ffi_semver_order(@ffi.js(self), @ffi.js(other))
}

///|
/// - **Upstream**: `effect/SemVer.equals`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/SemVer#equals
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/SemVer.ts#L540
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
/// - **Upstream**: `effect/SemVerRange.parse`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/SemVerRange#parse
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/SemVerRange.ts#L228
pub fn SemVerRange::parse(s : String) -> SemVerRange raise DataError {
  decode_data_result(ffi_semver_range_parse(s))
}

///|
/// - **Upstream**: `effect/SemVerRange.format`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/SemVerRange#format
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/SemVerRange.ts#L455
pub fn SemVerRange::format(self : SemVerRange) -> String {
  ffi_semver_range_format(@ffi.js(self))
}

///|
/// - **Upstream**: `effect/SemVerRange.matches`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/SemVerRange#matches
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/SemVerRange.ts#L623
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
///
/// - **Upstream**: `effect/Clock.clockWith`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Clock#clockWith
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Clock.ts#L232
pub fn[E, R] DateTime::now() -> @Effect.Effect[Utc, E, R] {
  @Effect.unsafe_from_js(
    ffi_clock_with(fn(clock) {
      @ffi.ffi_map(ffi_clock_millis(clock), fn(ms) { ffi_dt_make_unsafe(ms) })
    }),
  )
}

///|
/// - **Upstream**: `effect/DateTime.makeUnsafe`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/DateTime#makeUnsafe
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/DateTime.ts#L734
pub fn Utc::from_epoch_millis(ms : Double) -> Utc {
  ffi_dt_make_unsafe(@ffi.js(ms)).cast()
}

///|
/// - **Upstream**: `effect/DateTime.make`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/DateTime#make
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/DateTime.ts#L878
pub fn Utc::from_iso(iso : String) -> Utc raise DataError {
  let opt = ffi_dt_make(@ffi.js(iso))
  if @ffi.ffi_option_is_some(opt) {
    @ffi.ffi_option_value(opt).cast()
  } else {
    raise DataError(message="Invalid ISO DateTime: " + iso)
  }
}

///|
/// - **Upstream**: `effect/DateTime.toEpochMillis`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/DateTime#toEpochMillis
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/DateTime.ts#L2264
pub fn Utc::to_epoch_millis(self : Utc) -> Double {
  ffi_dt_to_epoch_millis(@ffi.js(self))
}

///|
/// - **Upstream**: `effect/DateTime.formatIso`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/DateTime#formatIso
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/DateTime.ts#L4569
pub fn Utc::format_iso(self : Utc) -> String {
  ffi_dt_format_iso(@ffi.js(self))
}

///|
/// - **Upstream**: `effect/DateTime.formatIsoDateUtc`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/DateTime#formatIsoDateUtc
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/DateTime.ts#L4623
pub fn Utc::format_iso_date(self : Utc) -> String {
  ffi_dt_format_iso_date_utc(@ffi.js(self))
}

///|
/// - **Upstream**: `effect/DateTime.add`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/DateTime#add
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/DateTime.ts#L3737
pub fn Utc::add_millis(self : Utc, delta_ms : Double) -> Utc {
  ffi_dt_add(@ffi.js(self), ffi_dt_millis_parts(delta_ms)).cast()
}

///|
/// - **Upstream**: `effect/DateTime.setZone`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/DateTime#setZone
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/DateTime.ts#L1027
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
/// - **Upstream**: `effect/DateTime.zoneMakeOffset`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/DateTime#zoneMakeOffset
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/DateTime.ts#L1223
pub fn TimeZone::utc() -> TimeZone {
  ffi_tz_make_offset(0).cast()
}

///|
/// - **Upstream**: `effect/DateTime.zoneMakeNamed`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/DateTime#zoneMakeNamed
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/DateTime.ts#L1247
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
///
/// - **Upstream**: `effect/DateTime.formatIsoZoned`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/DateTime#formatIsoZoned
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/DateTime.ts#L4684
pub fn Zoned::format_iso(self : Zoned) -> String {
  ffi_dt_format_iso_zoned(@ffi.js(self))
}

///|
/// Format as ISO-8601 with numeric offset (`DateTime.formatIsoOffset`).
///
/// - **Upstream**: `effect/DateTime.formatIsoOffset`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/DateTime#formatIsoOffset
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/DateTime.ts#L4651
pub fn Zoned::format_iso_offset(self : Zoned) -> String {
  ffi_dt_format_iso_offset(@ffi.js(self))
}

///|
/// Format the wall-clock `YYYY-MM-DD` date in this `Zoned` time zone.
///
/// - **Upstream**: `effect/DateTime.formatIsoDate`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/DateTime#formatIsoDate
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/DateTime.ts#L4596
pub fn Zoned::format_iso_date(self : Zoned) -> String {
  ffi_dt_format_iso_date(@ffi.js(self))
}

///|
/// - **Upstream**: `effect/DateTime.toEpochMillis`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/DateTime#toEpochMillis
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/DateTime.ts#L2264
pub fn Zoned::to_epoch_millis(self : Zoned) -> Double {
  ffi_dt_to_epoch_millis(@ffi.js(self))
}

///|
/// - **Upstream**: `effect/DateTime.toUtc`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/DateTime#toUtc
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/DateTime.ts#L1007
pub fn Zoned::to_utc(self : Zoned) -> Utc {
  ffi_dt_to_utc(@ffi.js(self)).cast()
}

///|
pub impl Eq for Zoned with fn equal(self, other) {
  self.to_epoch_millis() == other.to_epoch_millis()
}

///|
pub extend Zoned with Eq::{equal, not_equal}

///|
pub impl Compare for Zoned with fn compare(self, other) {
  self.to_epoch_millis().compare(other.to_epoch_millis())
}

///|
pub extend Zoned with Compare::{compare, op_lt, op_le, op_gt, op_ge}

///|
pub impl Show for Zoned with fn output(self, logger) {
  logger.write_string(self.format_iso())
}

///|
pub extend Zoned with Show::{to_string, output}

///|
fn cron_int_field(cron : Cron, key : String) -> Array[Int32] {
  let raw = ffi_cron_int_set(@ffi.js(cron), key)
  Array::makei(raw.length(), fn(i) { @ffi.ffi_to_int32(raw[i]) })
}

///|
/// Return the matched second values (`0–59`) for this `Cron` schedule.
///
/// - **Upstream**: `effect/Cron.Cron.seconds`
pub fn Cron::seconds(self : Cron) -> Array[Int32] {
  cron_int_field(self, "seconds")
}

///|
/// Return the matched minute values (`0–59`) for this `Cron` schedule.
///
/// - **Upstream**: `effect/Cron.Cron.minutes`
pub fn Cron::minutes(self : Cron) -> Array[Int32] {
  cron_int_field(self, "minutes")
}

///|
/// Return the matched hour values (`0–23`) for this `Cron` schedule.
///
/// - **Upstream**: `effect/Cron.Cron.hours`
pub fn Cron::hours(self : Cron) -> Array[Int32] {
  cron_int_field(self, "hours")
}

///|
/// Return the matched day-of-month values (`1–31`) for this `Cron` schedule.
///
/// - **Upstream**: `effect/Cron.Cron.days`
pub fn Cron::days(self : Cron) -> Array[Int32] {
  cron_int_field(self, "days")
}

///|
/// Return the matched month values (`1–12`) for this `Cron` schedule.
///
/// - **Upstream**: `effect/Cron.Cron.months`
pub fn Cron::months(self : Cron) -> Array[Int32] {
  cron_int_field(self, "months")
}

///|
/// Return the matched day-of-week values (`0–6`) for this `Cron` schedule.
///
/// - **Upstream**: `effect/Cron.Cron.weekdays`
pub fn Cron::weekdays(self : Cron) -> Array[Int32] {
  cron_int_field(self, "weekdays")
}

///|
/// Return the optional `TimeZone` bound to this `Cron` schedule.
///
/// - **Upstream**: `effect/Cron.Cron.tz`
pub fn Cron::tz(self : Cron) -> TimeZone? {
  let opt = ffi_cron_tz(@ffi.js(self))
  if @ffi.ffi_option_is_some(opt) {
    Some(@ffi.ffi_option_value(opt).cast())
  } else {
    None
  }
}

///|
/// Return the pre-release identifier segments of a `SemVer` as strings.
///
/// - **Upstream**: `effect/SemVer.SemVer.prerelease`
pub fn SemVer::prerelease(self : SemVer) -> Array[String] {
  Array::from_fixed_array(ffi_semver_str_arr(@ffi.js(self), "prerelease"))
}

///|
/// Return the `+build` metadata segments of a `SemVer`.
///
/// - **Upstream**: `effect/SemVer.SemVer.build`
pub fn SemVer::build(self : SemVer) -> Array[String] {
  Array::from_fixed_array(ffi_semver_str_arr(@ffi.js(self), "build"))
}

///|
/// Compare `self` and `other` using SemVer 2.0.0 core precedence, ignoring build metadata.
///
/// - **Upstream**: `effect/SemVer.compareCore`
pub fn SemVer::compare_core(self : SemVer, other : SemVer) -> Int32 {
  @ffi.ffi_to_int32(ffi_semver_compare_core(@ffi.js(self), @ffi.js(other)))
}

///|
/// Return `true` when `self` and `other` match in major, minor, patch, and pre-release.
///
/// - **Upstream**: `effect/SemVer.sameCore`
pub fn SemVer::same_core(self : SemVer, other : SemVer) -> Bool {
  ffi_semver_same_core(@ffi.js(self), @ffi.js(other))
}

///|
/// Wildcard semantic version range matching any stable version (`*`).
///
/// - **Upstream**: `effect/SemVerRange.any`
pub fn SemVerRange::any() -> SemVerRange {
  ffi_semver_range_any().cast()
}

///|
/// Decode an RFC 6901 JSON Pointer URI fragment (`#/...`), raising `DataError` on malformed percent escapes.
///
/// - **Upstream**: `effect/JsonPointer.decodeUriFragment`
pub fn json_pointer_decode_uri_fragment(
  fragment : String,
) -> String raise DataError {
  let res = ffi_jp_decode_uri_fragment(fragment)
  if ffi_try_ok(res) {
    ffi_try_val(res).cast()
  } else {
    raise DataError(message=ffi_try_err(res))
  }
}

///|
/// Escape and percent-encode a single RFC 6901 JSON Pointer reference token for URI fragments.
///
/// - **Upstream**: `effect/JsonPointer.formatUriFragmentToken`
pub fn json_pointer_format_uri_fragment_token(token : String) -> String {
  ffi_jp_format_uri_fragment_token(token)
}

///|
/// Read the current wall-clock time as a JS `Date` and return its epoch milliseconds (`DateTime.nowAsDate`).
///
/// - **Upstream**: `effect/DateTime.nowAsDate`
pub fn[E, R] DateTime::now_as_date_epoch_millis() -> @Effect.Effect[
  Double,
  E,
  R,
] {
  @Effect.unsafe_from_js(ffi_dt_now_as_date_millis())
}

///|
/// Read the current `Zoned` date-time in the given `TimeZone` (`DateTime.nowInCurrentZone`).
///
/// - **Upstream**: `effect/DateTime.nowInCurrentZone`
pub fn[E, R] DateTime::now_in_zone(
  zone : TimeZone,
) -> @Effect.Effect[Zoned, E, R] {
  @Effect.unsafe_from_js(ffi_dt_now_in_zone(@ffi.js(zone)))
}

///|
/// Return the DST overlap resolution policy (`"earlier"` | `"later"`) of `self` (`Cron.onDstOverlap`).
///
/// - **Upstream**: `effect/Cron.Cron.onDstOverlap`
pub fn Cron::on_dst_overlap(self : Cron) -> String {
  ffi_cron_on_dst_overlap(@ffi.js(self))
}

///|
/// Parse error produced by `effect/Cron` (`Cron.CronParseError`).
#external
pub type CronParseError

///|
/// Construct a `CronParseError` instance (`Cron.CronParseError`).
///
/// - **Upstream**: `effect/Cron.CronParseError`
pub fn CronParseError::make(
  message~ : String,
  input? : String,
) -> CronParseError {
  ffi_cron_parse_error_make(
    message,
    match input {
      Some(s) => @ffi.js(s)
      None => @ffi.ffi_undefined()
    },
  ).cast()
}

///|
/// Read the `message` field of a `CronParseError`.
///
/// - **Extension**: MoonBit idiomatic accessor for `CronParseError` in `opraying/effect/Data`.
pub fn CronParseError::message(self : CronParseError) -> String {
  ffi_data_err_message(@ffi.js(self))
}

///|
/// Read the optional `input` field of a `CronParseError`.
///
/// - **Extension**: MoonBit idiomatic accessor for `CronParseError` in `opraying/effect/Data`.
pub fn CronParseError::input(self : CronParseError) -> String? {
  let raw = @ffi.js(self)
  if ffi_data_err_has_input(raw) {
    Some(ffi_data_err_input(raw))
  } else {
    None
  }
}

///|
pub impl Eq for CronParseError with fn equal(self, other) {
  self.message() == other.message() && self.input() == other.input()
}

///|
pub extend CronParseError with Eq::{equal, not_equal}

///|
pub impl Show for CronParseError with fn output(self, logger) {
  logger.write_string(self.message())
}

///|
pub extend CronParseError with Show::{to_string, output}

///|
/// Read the `message` field of a `SemVerError`.
///
/// - **Extension**: MoonBit idiomatic accessor for `SemVerError` in `opraying/effect/Data`.
pub fn SemVerError::message(self : SemVerError) -> String {
  ffi_data_err_message(@ffi.js(self))
}

///|
/// Read the optional `input` field of a `SemVerError`.
///
/// - **Extension**: MoonBit idiomatic accessor for `SemVerError` in `opraying/effect/Data`.
pub fn SemVerError::input(self : SemVerError) -> String? {
  let raw = @ffi.js(self)
  if ffi_data_err_has_input(raw) {
    Some(ffi_data_err_input(raw))
  } else {
    None
  }
}

///|
pub impl Show for SemVerError with fn output(self, logger) {
  logger.write_string(self.message())
}

///|
pub extend SemVerError with Show::{to_string, output}

///|
/// Raise a `DataError` via `effect/SemVer.invalid`.
///
/// - **Upstream**: `effect/SemVer.invalid`
pub fn sem_ver_invalid(message : String) -> Unit raise DataError {
  let r = ffi_semver_invalid_try(ffi_semver_invalid_raw, message)
  if !ffi_try_ok(r) {
    raise DataError(message=ffi_try_err(r))
  }
}

///|
/// Parse a strict non-negative integer SemVer component without leading zeros (`SemVer.parseComponent`).
///
/// - **Upstream**: `effect/SemVer.parseComponent`
pub fn sem_ver_parse_component(
  value : String,
  label : String,
) -> Double raise DataError {
  let r = ffi_semver_parse_component_try(
    ffi_semver_parse_component_raw, value, label,
  )
  if ffi_try_ok(r) {
    ffi_try_val(r).cast()
  } else {
    raise DataError(message=ffi_try_err(r))
  }
}

///|
/// Validate and normalize a SemVer pre-release identifier string (`SemVer.prereleaseIdentifier`).
///
/// - **Upstream**: `effect/SemVer.prereleaseIdentifier`
pub fn sem_ver_prerelease_identifier(
  identifier : String,
) -> String raise DataError {
  let r = ffi_semver_prerelease_id_try(ffi_semver_prerelease_id_raw, identifier)
  if ffi_try_ok(r) {
    ffi_try_val(r).cast()
  } else {
    raise DataError(message=ffi_try_err(r))
  }
}

///|
/// Run `parse(input)` and wrap any thrown `SemVerError` with `label` and `input` into `Result[A, SemVerError]` (`SemVer.tryParse`).
///
/// - **Upstream**: `effect/SemVer.tryParse`
pub fn[A] sem_ver_try_parse(
  label : String,
  input : String,
  parse : (String) -> A,
) -> Result[A, SemVerError] {
  let res = ffi_semver_try_parse(label, input, fn(s) { @ffi.js(parse(s)) })
  if @ffi.ffi_result_is_ok(res) {
    Ok(@ffi.ffi_result_ok(res).cast())
  } else {
    Err(@ffi.ffi_result_err(res).cast())
  }
}
