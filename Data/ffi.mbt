// ---- Shared Result / Try helpers ------------------------------------------------

///|
extern "js" fn ffi_result_is_success(res : @ffi.Js) -> Bool =
  #| (res) => res._tag === "Success"

///|
extern "js" fn ffi_result_ok_val(res : @ffi.Js) -> @ffi.Js =
  #| (res) => res.success

///|
extern "js" fn ffi_result_err_msg(res : @ffi.Js) -> String =
  #| (res) => (res.failure && typeof res.failure.message === "string") ? res.failure.message : String(res.failure)

///|
extern "js" fn ffi_try_ok(res : @ffi.Js) -> Bool =
  #| (res) => res.ok === true

///|
extern "js" fn ffi_try_val(res : @ffi.Js) -> @ffi.Js =
  #| (res) => res.value

///|
extern "js" fn ffi_try_err(res : @ffi.Js) -> String =
  #| (res) => res.error

// ---- JsonPatch & JsonPointer ----------------------------------------------------

///|
#module("effect/JsonPatch")
extern "js" fn ffi_json_patch_get(
  old_val : @ffi.Js,
  new_val : @ffi.Js,
) -> @ffi.Js = "get"

///|
#module("effect/JsonPatch")
extern "js" fn ffi_json_patch_apply(patch : @ffi.Js, doc : @ffi.Js) -> @ffi.Js = "apply"

///|
extern "js" fn ffi_json_parse_pair(
  old_json : String,
  new_json : String,
) -> @ffi.Js =
  #| (oldJson, newJson) => {
  #|   try {
  #|     return { ok: true, oldVal: JSON.parse(oldJson), newVal: JSON.parse(newJson) };
  #|   } catch (e) {
  #|     return { ok: false, error: (e && typeof e.message === "string") ? e.message : String(e) };
  #|   }
  #| }

///|
extern "js" fn ffi_json_stringify(val : @ffi.Js) -> String =
  #| (val) => JSON.stringify(val)

///|
extern "js" fn ffi_json_patch_parse(json : String) -> @ffi.Js =
  #| (json) => {
  #|   try {
  #|     const parsed = JSON.parse(json);
  #|     if (!Array.isArray(parsed)) {
  #|       return { ok: false, error: "JsonPatch must be a JSON array" };
  #|     }
  #|     for (let i = 0; i < parsed.length; i++) {
  #|       const op = parsed[i];
  #|       if (op === null || typeof op !== "object" || Array.isArray(op) || typeof op.path !== "string") {
  #|         return { ok: false, error: "Invalid JsonPatch operation at index " + i };
  #|       }
  #|       if (op.op === "remove") continue;
  #|       if ((op.op === "add" || op.op === "replace") && Object.hasOwn(op, "value")) continue;
  #|       return { ok: false, error: "Invalid JsonPatch op at index " + i + ": " + String(op.op) };
  #|     }
  #|     return { ok: true, value: parsed };
  #|   } catch (e) {
  #|     return { ok: false, error: (e && typeof e.message === "string") ? e.message : String(e) };
  #|   }
  #| }

///|
extern "js" fn ffi_json_patch_validate(parsed : @ffi.Js) -> @ffi.Js =
  #| (parsed) => {
  #|   if (!Array.isArray(parsed)) {
  #|     return { ok: false, error: "JsonPatch must be a JSON array" };
  #|   }
  #|   for (let i = 0; i < parsed.length; i++) {
  #|     const op = parsed[i];
  #|     if (op === null || typeof op !== "object" || Array.isArray(op) || typeof op.path !== "string") {
  #|       return { ok: false, error: "Invalid JsonPatch operation at index " + i };
  #|     }
  #|     if (op.op === "remove") continue;
  #|     if ((op.op === "add" || op.op === "replace") && Object.hasOwn(op, "value")) continue;
  #|     return { ok: false, error: "Invalid JsonPatch op at index " + i + ": " + String(op.op) };
  #|   }
  #|   return { ok: true, value: parsed };
  #| }

///|
extern "js" fn ffi_json_patch_is_empty(patch : @ffi.Js) -> Bool =
  #| (patch) => patch.length === 0

///|
extern "js" fn ffi_json_patch_len(patch : @ffi.Js) -> Int32 =
  #| (patch) => patch.length | 0

///|
extern "js" fn ffi_json_patch_apply_str(
  apply_fn : (@ffi.Js, @ffi.Js) -> @ffi.Js,
  patch : @ffi.Js,
  doc_json : String,
) -> @ffi.Js =
  #| (applyFn, patch, docJson) => {
  #|   try {
  #|     const doc = JSON.parse(docJson);
  #|     const out = applyFn(patch, doc);
  #|     return { ok: true, value: JSON.stringify(out) };
  #|   } catch (e) {
  #|     return { ok: false, error: (e && typeof e.message === "string") ? e.message : String(e) };
  #|   }
  #| }

///|
extern "js" fn ffi_json_patch_apply_val(
  apply_fn : (@ffi.Js, @ffi.Js) -> @ffi.Js,
  patch : @ffi.Js,
  doc : @ffi.Js,
) -> @ffi.Js =
  #| (applyFn, patch, doc) => {
  #|   try {
  #|     return { ok: true, value: applyFn(patch, doc) };
  #|   } catch (e) {
  #|     return { ok: false, error: (e && typeof e.message === "string") ? e.message : String(e) };
  #|   }
  #| }

///|
#module("effect/JsonPointer")
extern "js" fn ffi_jp_escape(token : String) -> String = "escapeToken"

///|
#module("effect/JsonPointer")
extern "js" fn ffi_jp_unescape(token : String) -> String = "unescapeToken"

///|
#module("effect/JsonPointer")
extern "js" fn ffi_jp_parse_uri(fragment : String) -> @ffi.Js = "parseUriFragment"

///|
#module("effect/JsonPointer")
extern "js" fn ffi_jp_format_uri(tokens : FixedArray[String]) -> String = "formatUriFragment"

///|
extern "js" fn ffi_jp_parse_any(
  ptr : String,
  parse_uri : (String) -> @ffi.Js,
  unescape_fn : (String) -> String,
) -> @ffi.Js =
  #| (ptr, parseUri, unescapeFn) => {
  #|   if (ptr === "" || ptr.startsWith("#")) {
  #|     return parseUri(ptr);
  #|   }
  #|   if (ptr.startsWith("/") && !/~(?:[^01]|$)/.test(ptr)) {
  #|     return ptr.slice(1).split("/").map((t) => unescapeFn(t));
  #|   }
  #|   return undefined;
  #| }

// ---- Cron -----------------------------------------------------------------------

///|
#module("effect/Cron")
extern "js" fn ffi_cron_parse(expr : String, tz : @ffi.Js) -> @ffi.Js = "parse"

///|
#module("effect/Cron")
extern "js" fn ffi_cron_format(cron : @ffi.Js) -> String = "format"

///|
#module("effect/Cron")
extern "js" fn ffi_cron_match(cron : @ffi.Js, epoch_millis : Double) -> Bool = "match"

///|
#module("effect/Cron")
extern "js" fn ffi_cron_next(cron : @ffi.Js, after_millis : Double) -> @ffi.Js = "next"

///|
#module("effect/Cron")
extern "js" fn ffi_cron_equals(a : @ffi.Js, b : @ffi.Js) -> Bool = "equals"

///|
extern "js" fn ffi_date_millis(d : @ffi.Js) -> Double =
  #| (d) => d.getTime()

// ---- SemVer & SemVerRange -------------------------------------------------------

///|
#module("effect/SemVer")
extern "js" fn ffi_semver_parse(s : String) -> @ffi.Js = "parse"

///|
#module("effect/SemVer")
extern "js" fn ffi_semver_format(v : @ffi.Js) -> String = "format"

///|
extern "js" fn ffi_semver_major(v : @ffi.Js) -> Int32 =
  #| (v) => v.major | 0

///|
extern "js" fn ffi_semver_minor(v : @ffi.Js) -> Int32 =
  #| (v) => v.minor | 0

///|
extern "js" fn ffi_semver_patch(v : @ffi.Js) -> Int32 =
  #| (v) => v.patch | 0

///|
#module("effect/SemVer")
extern "js" fn ffi_semver_bump_major(v : @ffi.Js) -> @ffi.Js = "bumpMajor"

///|
#module("effect/SemVer")
extern "js" fn ffi_semver_bump_minor(v : @ffi.Js) -> @ffi.Js = "bumpMinor"

///|
#module("effect/SemVer")
extern "js" fn ffi_semver_bump_patch(v : @ffi.Js) -> @ffi.Js = "bumpPatch"

///|
#module("effect/SemVer")
extern "js" fn ffi_semver_order(a : @ffi.Js, b : @ffi.Js) -> Int32 = "Order"

///|
#module("effect/SemVer")
extern "js" fn ffi_semver_equals(a : @ffi.Js, b : @ffi.Js) -> Bool = "equals"

///|
#module("effect/SemVerRange")
extern "js" fn ffi_semver_range_parse(s : String) -> @ffi.Js = "parse"

///|
#module("effect/SemVerRange")
extern "js" fn ffi_semver_range_format(r : @ffi.Js) -> String = "format"

///|
#module("effect/SemVerRange")
extern "js" fn ffi_semver_range_matches(r : @ffi.Js, v : @ffi.Js) -> Bool = "matches"

// ---- DateTime -------------------------------------------------------------------

///|
#module("effect/Clock")
extern "js" fn ffi_clock_with(f : (@ffi.Js) -> @ffi.Js) -> @ffi.Js = "clockWith"

///|
extern "js" fn ffi_clock_millis(clock : @ffi.Js) -> @ffi.Js =
  #| (clock) => clock.currentTimeMillis

///|
#module("effect/DateTime")
extern "js" fn ffi_dt_make(input : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/DateTime")
extern "js" fn ffi_dt_make_unsafe(input : @ffi.Js) -> @ffi.Js = "makeUnsafe"

///|
#module("effect/DateTime")
extern "js" fn ffi_dt_to_epoch_millis(dt : @ffi.Js) -> Double = "toEpochMillis"

///|
#module("effect/DateTime")
extern "js" fn ffi_dt_to_utc(dt : @ffi.Js) -> @ffi.Js = "toUtc"

///|
#module("effect/DateTime")
extern "js" fn ffi_dt_format_iso(dt : @ffi.Js) -> String = "formatIso"

///|
#module("effect/DateTime")
extern "js" fn ffi_dt_format_iso_date(dt : @ffi.Js) -> String = "formatIsoDate"

///|
#module("effect/DateTime")
extern "js" fn ffi_dt_format_iso_date_utc(dt : @ffi.Js) -> String = "formatIsoDateUtc"

///|
#module("effect/DateTime")
extern "js" fn ffi_dt_format_iso_offset(dt : @ffi.Js) -> String = "formatIsoOffset"

///|
#module("effect/DateTime")
extern "js" fn ffi_dt_format_iso_zoned(dt : @ffi.Js) -> String = "formatIsoZoned"

///|
#module("effect/DateTime")
extern "js" fn ffi_dt_add(dt : @ffi.Js, parts : @ffi.Js) -> @ffi.Js = "add"

///|
extern "js" fn ffi_dt_millis_parts(delta_ms : Double) -> @ffi.Js =
  #| (milliseconds) => ({ milliseconds })

///|
#module("effect/DateTime")
extern "js" fn ffi_dt_set_zone(dt : @ffi.Js, tz : @ffi.Js) -> @ffi.Js = "setZone"

///|
#module("effect/DateTime")
extern "js" fn ffi_tz_make_offset(offset_ms : Int32) -> @ffi.Js = "zoneMakeOffset"

///|
#module("effect/DateTime")
extern "js" fn ffi_tz_make_named(iana : String) -> @ffi.Js = "zoneMakeNamed"

///|
#module("effect/DateTime")
extern "js" fn ffi_tz_to_string(tz : @ffi.Js) -> String = "zoneToString"
