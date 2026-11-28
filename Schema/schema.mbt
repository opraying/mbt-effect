///|
/// An Effect schema without services: `Schema.Codec<T, Enc, never, never>`.
/// `T` is the decoded MoonBit value, `Enc` what it encodes to.
///
/// Schemas are built with the functions of this package, in MoonBit; the
/// value is a real Effect schema, so everything that takes one in Effect
/// (JSON Schema generation, `fromJsonString`, rpc and AI tool definitions)
/// accepts it.
#external
pub type Schema[T, Enc]

///|
/// A schema whose decoding / encoding needs services (`RD`, `RE`, proof
/// bundles like the `R` of an effect). Only JavaScript can make one.
#external
pub type SchemaWith[T, Enc, RD, RE]

///|
/// What a record or union built here encodes to: a plain JSON-like
/// JavaScript value. `from_json_string` turns it into a `String`.
#external
pub type Wire

///|
/// A JavaScript value of unknown shape (a parsed JSON, an input to validate).
#external
pub type Unknown

///|
/// - **Extension**: MoonBit typed Schema codec / constructor helper in `opraying/effect/Schema`.
pub fn[X] Unknown::from(value : X) -> Unknown = "%identity"

///|
/// Erase a schema's encoded type to `Wire` (zero-cost) for heterogeneous containers
/// such as `union([...])`.
///
/// - **Extension**: Zero-cost encoded-type widening in `opraying/effect/Schema`.
pub fn[T, Enc] Schema::as_wire(self : Schema[T, Enc]) -> Schema[T, Wire] = "%identity"

///|
/// A typed validation filter or filter group (`SchemaAST.Check<T>`) attachable
/// to `Schema[T, Enc]` via `Schema::check`.
#external
pub type Filter[T]

///|
/// Sealed witness trait for JS values exposing a `.length` property (`String`, `FixedArray[T]`).
/// MoonBit's growable `Array[T]` does not expose `.length` in JS (`{ buf, len }`),
/// so length-based Effect filters apply to `String` and `FixedArray[T]` only.
pub trait HasLength {
  fn _has_length_witness(Self) -> Unit = _
}

///|
impl HasLength with fn _has_length_witness(_) {
  ()
}

///|
pub impl HasLength for String

///|
pub impl[T] HasLength for FixedArray[T]

///|
/// Union matching mode (`"anyOf"` vs `"oneOf"`).
#derive(Eq, @debug.Debug)
pub(all) enum UnionMode {
  AnyOf
  OneOf
}

///|
pub extend UnionMode with Eq::{equal, not_equal}

///|
pub extend UnionMode with @debug.Debug::{to_repr}

///|
/// Encoding strategy for `with_decoding_default*` (`"passthrough"` vs `"omit"`).
#derive(Eq, @debug.Debug)
pub(all) enum EncodingStrategy {
  Passthrough
  Omit
}

///|
pub extend EncodingStrategy with Eq::{equal, not_equal}

///|
pub extend EncodingStrategy with @debug.Debug::{to_repr}

///|
/// Controls whether parsing stops at the first issue or collects every issue.
#derive(Eq, @debug.Debug)
pub(all) enum ParseErrors {
  First
  All
}

///|
pub extend ParseErrors with Eq::{equal, not_equal}

///|
pub extend ParseErrors with @debug.Debug::{to_repr}

///|
pub impl Show for ParseErrors with fn output(self, logger) {
  let s = match self {
    First => "first"
    All => "all"
  }
  logger.write_string(s)
}

///|
pub extend ParseErrors with Show::{to_string, output}

///|
/// Parse an upstream `errors` option string (`"first"` or `"all"`) into `ParseErrors`.
///
/// - **Extension**: MoonBit enum parser for `Schema.ParseErrors`.
pub fn ParseErrors::from_string(s : String) -> ParseErrors? {
  match s {
    "first" => Some(First)
    "all" => Some(All)
    _ => None
  }
}

///|
/// Controls how unknown object keys are handled during decoding/encoding.
#derive(Eq, @debug.Debug)
pub(all) enum ExcessProperty {
  Ignore
  Error
}

///|
pub extend ExcessProperty with Eq::{equal, not_equal}

///|
pub extend ExcessProperty with @debug.Debug::{to_repr}

///|
pub impl Show for ExcessProperty with fn output(self, logger) {
  let s = match self {
    Ignore => "ignore"
    Error => "error"
  }
  logger.write_string(s)
}

///|
pub extend ExcessProperty with Show::{to_string, output}

///|
/// Parse an upstream `onExcessProperty` option string (`"ignore"` or `"error"`) into `ExcessProperty`.
///
/// - **Extension**: MoonBit enum parser for `Schema.ExcessProperty`.
pub fn ExcessProperty::from_string(s : String) -> ExcessProperty? {
  match s {
    "ignore" => Some(Ignore)
    "error" => Some(Error)
    _ => None
  }
}

///|
/// One flattened validation issue entry with its property path and message.
#derive(Eq, @debug.Debug)
pub struct IssueEntry {
  path : Array[String]
  message : String
}

///|
pub extend IssueEntry with Eq::{equal, not_equal}

///|
pub extend IssueEntry with @debug.Debug::{to_repr}

///|
/// - **Extension**: MoonBit accessor for `IssueEntry`.
pub fn IssueEntry::path(self : IssueEntry) -> Array[String] {
  self.path
}

///|
/// - **Extension**: MoonBit accessor for `IssueEntry`.
pub fn IssueEntry::message(self : IssueEntry) -> String {
  self.message
}

///|
/// Why a value does not fit a schema.
#derive(Eq, @debug.Debug)
pub(all) suberror SchemaError {
  SchemaError(message~ : String)
}

///|
pub extend SchemaError with Eq::{equal, not_equal}

///|
pub extend SchemaError with @debug.Debug::{to_repr}

///|
pub impl Show for SchemaError with fn output(self, logger) {
  let SchemaError(message~) = self
  logger.write_string(message)
}

///|
pub extend SchemaError with Show::{to_string, output}

///|
/// - **Extension**: MoonBit `suberror` / standard trait accessor helper.
pub fn SchemaError::message(self : SchemaError) -> String {
  let SchemaError(message~) = self
  message
}

///|
let sample_schema_error : SchemaError = SchemaError(message="")

///|
fn decode_schema_error_val(e : @ffi.Js) -> SchemaError {
  if @ffi.ffi_same_proto(e, @ffi.js(sample_schema_error)) {
    e.cast()
  } else {
    SchemaError(message=ffi_message(e))
  }
}

///|
/// Full-fidelity decoder from a raw upstream `SchemaError` into MoonBit
/// `SchemaError`.
///
/// - **Extension**: MoonBit `suberror` raw error decoder in `opraying/effect/Schema`.
pub fn SchemaError::from_raw(raw : @Effect.RawError) -> SchemaError {
  decode_schema_error_val(@ffi.js(raw))
}

///|
fn schema_error(e : @ffi.Js) -> @ffi.Js {
  @ffi.js(decode_schema_error_val(e))
}

///|
/// View a JavaScript value as a schema. Unchecked: how a binding states the
/// types of a schema made elsewhere.
///
/// - **Extension**: MoonBit JS FFI / `ServiceTag` capability bridge.
pub fn[V, T, Enc] unsafe_from_js(value : V) -> Schema[T, Enc] = "%identity"

///|
/// View a JavaScript value as a service-requiring schema (`SchemaWith`). Unchecked.
///
/// - **Extension**: MoonBit JS FFI / `ServiceTag` capability bridge.
pub fn[V, T, Enc, RD, RE] unsafe_with_from_js(
  value : V,
) -> SchemaWith[T, Enc, RD, RE] = "%identity"

///|
fn[T, Enc] make(value : @ffi.Js) -> Schema[T, Enc] = "%identity"

///|
/// `make` under another name: the record builders have a parameter called `make`.
fn[T, Enc] make_schema(value : @ffi.Js) -> Schema[T, Enc] = "%identity"

///|
fn[T] make_filter_val(value : @ffi.Js) -> Filter[T] = "%identity"

///|
fn wrap_i64_filter(raw : @ffi.Js) -> Filter[Int64] {
  make_filter_val(ffi_wrap_i64_filter(ffi_make_filter_opts, raw))
}

///|
fn wrap_date_filter(raw : @ffi.Js) -> Filter[Double] {
  make_filter_val(ffi_wrap_date_filter(ffi_make_filter_opts, raw))
}

///|
fn[T, Enc, RD, RE] make_with(value : @ffi.Js) -> SchemaWith[T, Enc, RD, RE] = "%identity"

///|
fn make_invalid_value_issue(message : String) -> @ffi.Js {
  ffi_run_filter_issue(ffi_make_filter(fn(_) { @ffi.js(message) }))
}

///|
fn build_parse_options(
  errors : ParseErrors?,
  on_excess_property : ExcessProperty?,
  disable_checks : Bool?,
  concurrency : @Effect.Concurrency?,
  report_input : Bool?,
) -> @ffi.Js? {
  if errors is None &&
    on_excess_property is None &&
    disable_checks is None &&
    concurrency is None &&
    report_input is None {
    return None
  }
  let e_js = match errors {
    Some(First) => @ffi.js("first")
    Some(All) => @ffi.js("all")
    None => @ffi.ffi_undefined()
  }
  let x_js = match on_excess_property {
    Some(Ignore) => @ffi.js("ignore")
    Some(Error) => @ffi.js("error")
    None => @ffi.ffi_undefined()
  }
  let d_js = match disable_checks {
    Some(b) => @ffi.js(b)
    None => @ffi.ffi_undefined()
  }
  let c_js = match concurrency {
    Some(@Effect.Concurrency::Bounded(n)) => @ffi.js(n)
    Some(@Effect.Concurrency::Unbounded) => @ffi.js("unbounded")
    Some(@Effect.Concurrency::Inherit) => @ffi.js("inherit")
    None => @ffi.ffi_undefined()
  }
  let r_js = match report_input {
    Some(b) => @ffi.js(b)
    None => @ffi.ffi_undefined()
  }
  Some(ffi_parse_options_obj(e_js, x_js, d_js, c_js, r_js))
}

///|
fn build_annotations_obj(
  title : String?,
  description : String?,
  documentation : String?,
  identifier : String?,
  expected : String?,
  message : String?,
  format : String?,
  read_only : Bool?,
  write_only : Bool?,
  message_missing_key : String?,
) -> @ffi.Js {
  ffi_make_annotations(
    match title {
      Some(v) => @ffi.js(v)
      None => @ffi.ffi_undefined()
    },
    match description {
      Some(v) => @ffi.js(v)
      None => @ffi.ffi_undefined()
    },
    match documentation {
      Some(v) => @ffi.js(v)
      None => @ffi.ffi_undefined()
    },
    match identifier {
      Some(v) => @ffi.js(v)
      None => @ffi.ffi_undefined()
    },
    match expected {
      Some(v) => @ffi.js(v)
      None => @ffi.ffi_undefined()
    },
    match message {
      Some(v) => @ffi.js(v)
      None => @ffi.ffi_undefined()
    },
    match format {
      Some(v) => @ffi.js(v)
      None => @ffi.ffi_undefined()
    },
    match read_only {
      Some(v) => @ffi.js(v)
      None => @ffi.ffi_undefined()
    },
    match write_only {
      Some(v) => @ffi.js(v)
      None => @ffi.ffi_undefined()
    },
    match message_missing_key {
      Some(v) => @ffi.js(v)
      None => @ffi.ffi_undefined()
    },
  )
}

// ---- primitives -------------------------------------------------------------
// `effect/Schema` exports its primitives as values, which MoonBit cannot import.
// `SchemaRepresentation.fromRepresentation` builds them from data and returns the
// same AST singletons (`Schema.String.ast` etc.).

///|
fn primitive(tag : String) -> @ffi.Js {
  ffi_from_representation(ffi_primitive_document(tag), ffi_no_revivers())
}

///|
/// - **Upstream**: `effect/Schema.String`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#String
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L3114
pub fn string() -> Schema[String, String] {
  make(primitive("String"))
}

///|
/// Any JavaScript number.
///
/// - **Upstream**: `effect/Schema.Number`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#Number
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L3184
pub fn number() -> Schema[Double, Double] {
  make(primitive("Number"))
}

///|
/// A 32-bit signed integer (`-2147483648..2147483647`), matching MoonBit `Int32` bounds
/// so decoded values never silently overflow `Int32`.
///
/// - **Upstream**: `effect/Schema.Int`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#Int
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts
pub fn int() -> Schema[Int32, Int32] {
  make(ffi_check(primitive("Number"), @ffi.js(is_int32())))
}

///|
/// A 32-bit signed integer (`-2147483648..2147483647`), matching MoonBit `Int32` bounds exactly.
///
/// - **Extension**: 32-bit signed integer codec backed by `effect/Schema.isInt32` in `opraying/effect/Schema`.
pub fn int32() -> Schema[Int32, Int32] {
  make(ffi_check(primitive("Number"), @ffi.js(is_int32())))
}

///|
/// A finite IEEE-754 number (rejects `NaN`, `Infinity`, `-Infinity`).
///
/// - **Upstream**: `effect/Schema.Finite`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#Finite
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts
pub fn finite() -> Schema[Double, Double] {
  make(ffi_check(primitive("Number"), @ffi.js(is_finite())))
}

///|
/// A non-negative 32-bit integer (`>= 0`).
///
/// - **Upstream**: `effect/Schema.Natural`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#Natural
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts
pub fn natural() -> Schema[Int32, Int32] {
  make(
    ffi_check(
      ffi_check(primitive("Number"), @ffi.js(is_int32())),
      @ffi.js(is_greater_than_or_equal_to(0.0)),
    ),
  )
}

///|
/// A non-empty string (`Schema.NonEmptyString`).
///
/// - **Upstream**: `effect/Schema.NonEmptyString`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#NonEmptyString
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts
pub fn non_empty_string() -> Schema[String, String] {
  let flt : Filter[String] = is_non_empty()
  make(ffi_check(primitive("String"), @ffi.js(flt)))
}

///|
/// A string with no leading or trailing whitespace (`Schema.Trimmed`).
///
/// - **Upstream**: `effect/Schema.Trimmed`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#Trimmed
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts
pub fn trimmed_string() -> Schema[String, String] {
  make(ffi_check(primitive("String"), @ffi.js(is_trimmed())))
}

///|
/// A string schema that trims whitespace during decoding (`Schema.Trim`).
///
/// - **Upstream**: `effect/Schema.Trim`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#Trim
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts
pub fn trim() -> Schema[String, String] {
  make(ffi_decode_self(ffi_tr_trim())(primitive("String")))
}

///|
/// - **Upstream**: `effect/Schema.Boolean`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#Boolean
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L3208
pub fn bool() -> Schema[Bool, Bool] {
  make(primitive("Boolean"))
}

///|
/// - **Upstream**: `effect/Schema.Unknown`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#Unknown
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L3058
pub fn unknown() -> Schema[Unknown, Unknown] {
  make(primitive("Unknown"))
}

///|
/// - **Upstream**: `effect/Schema.Null`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#Null
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts
pub fn null_() -> Schema[Unit, Unknown] {
  let target = ffi_declare(fn(v) { ffi_is_undefined(v) })
  let tr = ffi_transform(
    ffi_transform_options(fn(_) { @ffi.ffi_undefined() }, fn(_) { ffi_null() }),
  )
  make(ffi_decode_to(target, tr)(primitive("Null")))
}

///|
/// - **Upstream**: `effect/Schema.Undefined`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#Undefined
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts
pub fn undefined_() -> Schema[Unit, Unit] {
  make(primitive("Undefined"))
}

///|
/// - **Upstream**: `effect/Schema.Void`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#Void
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts
pub fn void_() -> Schema[Unit, Unit] {
  make(primitive("Void"))
}

///|
/// - **Upstream**: `effect/Schema.Never`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#Never
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts
pub fn never_() -> Schema[Unknown, Unknown] {
  make(primitive("Never"))
}

///|
/// Decodes a numeric string to `Double` and encodes back to `String` (`Schema.NumberFromString`).
///
/// - **Upstream**: `effect/Schema.NumberFromString`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#NumberFromString
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts
pub fn number_from_string() -> Schema[Double, String] {
  make(
    ffi_decode_to(
      primitive("Number"),
      ffi_getter_pair(ffi_getter_number(), ffi_getter_string()),
    )(primitive("String")),
  )
}

///|
/// Decodes a finite numeric string to `Double` (`Schema.FiniteFromString`).
///
/// - **Upstream**: `effect/Schema.FiniteFromString`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#FiniteFromString
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts
pub fn finite_from_string() -> Schema[Double, String] {
  make(
    ffi_decode_to(
      ffi_check(primitive("Number"), @ffi.js(is_finite())),
      ffi_getter_pair(ffi_getter_number(), ffi_getter_string()),
    )(primitive("String")),
  )
}

///|
/// Decodes an integer string to `Int32` and encodes back to `String`.
///
/// - **Extension**: MoonBit typed string-to-int32 codec in `opraying/effect/Schema`.
pub fn int_from_string() -> Schema[Int32, String] {
  make(
    ffi_decode_to(
      ffi_check(primitive("Number"), @ffi.js(is_int32())),
      ffi_getter_pair(ffi_getter_number(), ffi_getter_string()),
    )(primitive("String")),
  )
}

///|
/// Decodes `0` / `1` to `Bool` (`Schema.BooleanFromBit`).
///
/// - **Upstream**: `effect/Schema.BooleanFromBit`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#BooleanFromBit
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts
pub fn boolean_from_bit() -> Schema[Bool, Int32] {
  int32().transform_decode_try(
    n => {
      if n == 0 {
        false
      } else if n == 1 {
        true
      } else {
        raise SchemaError(message="Expected 0 or 1")
      }
    },
    fn(b) { if b { 1 } else { 0 } },
  )
}

///|
/// Decodes a Base64-encoded UTF-8 string (`Schema.StringFromBase64`).
///
/// - **Upstream**: `effect/Schema.StringFromBase64`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#StringFromBase64
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts
pub fn string_from_base64() -> Schema[String, String] {
  make(
    ffi_decode_to(
      primitive("String"),
      ffi_getter_pair(ffi_getter_decode_base64(), ffi_getter_encode_base64()),
    )(primitive("String")),
  )
}

///|
/// Decodes a Base64URL-encoded UTF-8 string (`Schema.StringFromBase64Url`).
///
/// - **Upstream**: `effect/Schema.StringFromBase64Url`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#StringFromBase64Url
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts
pub fn string_from_base64_url() -> Schema[String, String] {
  make(
    ffi_decode_to(
      primitive("String"),
      ffi_getter_pair(
        ffi_getter_decode_base64_url(),
        ffi_getter_encode_base64_url(),
      ),
    )(primitive("String")),
  )
}

///|
/// Decodes a Hex-encoded UTF-8 string (`Schema.StringFromHex`).
///
/// - **Upstream**: `effect/Schema.StringFromHex`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#StringFromHex
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts
pub fn string_from_hex() -> Schema[String, String] {
  make(
    ffi_decode_to(
      primitive("String"),
      ffi_getter_pair(ffi_getter_decode_hex(), ffi_getter_encode_hex()),
    )(primitive("String")),
  )
}

///|
/// Decodes a URI-component-encoded string (`Schema.StringFromUriComponent`).
///
/// - **Upstream**: `effect/Schema.StringFromUriComponent`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#StringFromUriComponent
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts
pub fn string_from_uri_component() -> Schema[String, String] {
  make(
    ffi_decode_to(
      primitive("String"),
      ffi_getter_pair(
        ffi_getter_decode_uri_component(),
        ffi_getter_encode_uri_component(),
      ),
    )(primitive("String")),
  )
}

///|
/// Decodes an ISO-8601 / date string into epoch milliseconds (`Double`) and
/// encodes back to an ISO-8601 string (`Schema.DateFromString`).
///
/// - **Upstream**: `effect/Schema.DateFromString`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#DateFromString
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts
pub fn date_from_string() -> Schema[Double, String] {
  string().transform_try(
    s => {
      let res = ffi_parse_date_try(s)
      if ffi_sync_ok(res) {
        ffi_sync_val(res).cast()
      } else {
        raise SchemaError(message=ffi_sync_err(res))
      }
    },
    ms => {
      let res = ffi_date_to_iso(ms)
      if ffi_sync_ok(res) {
        ffi_sync_val(res).cast()
      } else {
        raise SchemaError(message=ffi_sync_err(res))
      }
    },
  )
}

///|
/// Validates a finite epoch millisecond timestamp (`Schema.DateFromMillis`).
///
/// - **Upstream**: `effect/Schema.DateFromMillis`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#DateFromMillis
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts
pub fn date_from_millis() -> Schema[Double, Double] {
  finite().check(
    is_between(minimum=-8640000000000000.0, maximum=8640000000000000.0),
  )
}

///|
/// Validates and normalizes a URL string using the platform `URL` parser (`Schema.URLFromString`).
///
/// - **Upstream**: `effect/Schema.URLFromString`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#URLFromString
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts
pub fn url_from_string() -> Schema[String, String] {
  string().transform_decode_try(
    s => {
      let res = ffi_parse_url_try(s)
      if ffi_sync_ok(res) {
        ffi_sync_val(res).cast()
      } else {
        raise SchemaError(message=ffi_sync_err(res))
      }
    },
    fn(s) { s },
  )
}

///|
/// A single UTF-16 character string (`Schema.Char`, exact JS `.length == 1`, matching upstream Effect).
///
/// - **Upstream**: `effect/Schema.Char`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#Char
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts
pub fn char() -> Schema[String, String] {
  let flt : Filter[String] = is_between_length(1, 1)
  string().check(flt)
}

///|
/// A raw JS `Uint8Array` / MoonBit `Bytes` schema (`Schema.Uint8Array`, zero-copy).
///
/// - **Upstream**: `effect/Schema.Uint8Array`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#Uint8Array
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts
pub fn uint8_array() -> Schema[Bytes, Bytes] {
  declare_type(fn(u) { ffi_is_uint8_array(@ffi.js(u)) }, expected="Uint8Array")
}

///|
/// A JSON object (`Record<string, Json>`, `Schema.JsonObject`).
///
/// - **Upstream**: `effect/Schema.JsonObject`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#JsonObject
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts
pub fn json_object() -> Schema[Map[String, Json], Wire] {
  record_map(json())
}

///|
/// Decodes a base-10 integer string into `Int64` and encodes back to string
/// (`Schema.BigIntFromString`, exact 64-bit signed range).
///
/// - **Upstream**: `effect/Schema.BigIntFromString`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#BigIntFromString
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts
pub fn big_int_from_string() -> Schema[Int64, String] {
  int64()
}

///|
/// Parses a JSON string into an `Unknown` JS value and stringifies back (`Schema.UnknownFromJsonString`).
///
/// - **Upstream**: `effect/Schema.UnknownFromJsonString`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#UnknownFromJsonString
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts
pub fn unknown_from_json_string() -> Schema[Unknown, String] {
  from_json_string(unknown())
}

///|
/// Bridge any MoonBit type implementing built-in `#derive(ToJson, FromJson)` directly
/// into an Effect `Schema[T, Json]` with zero boilerplate and full IDE sync.
///
/// - **Extension**: Bridge from MoonBit `#derive(ToJson, FromJson)` to `opraying/effect/Schema`.
pub fn[T : @json.FromJson + ToJson] from_json_codec() -> Schema[T, Unknown] {
  json().transform_decode_try(
    j => {
      @json.from_json(j) catch {
        err => raise SchemaError(message=err.to_string())
      }
    },
    fn(v) { ToJson::to_json(v) },
  )
}

///|
/// Exactly this string.
///
/// - **Upstream**: `effect/Schema.Literal`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#Literal
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L2718
pub fn literal(value : String) -> Schema[String, String] {
  make(ffi_literal(value))
}

///|
/// One of these strings.
///
/// - **Upstream**: `effect/Schema.Literals`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#Literals
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L5045
pub fn literals(values : ArrayView[String]) -> Schema[String, String] {
  make(ffi_literals(FixedArray::makei(values.length(), fn(i) { values[i] })))
}

///|
/// Schema for a closed MoonBit enum encoded as one of the given wire string literals.
/// Produces an exact JSON Schema `"enum": [...]` while decoding directly into `T`.
///
/// - **Extension**: MoonBit typed enum codec in `opraying/effect/Schema`.
pub fn[T] enum_string(
  variants : ArrayView[(String, T)],
  to_str : (T) -> String,
) -> Schema[T, String] {
  if variants.is_empty() {
    abort("Schema.enum_string requires at least one variant")
  }
  let keys = Array::makei(variants.length(), fn(i) { variants[i].0 })
  let lookup : Map[String, T] = Map([])
  for p in variants {
    lookup[p.0] = p.1
  }
  let fallback = variants[0].1
  literals(keys).transform_guarded(
    fn(s) {
      match lookup.get(s) {
        Some(v) => v
        None => fallback
      }
    },
    to_str,
    fn(u) { !ffi_is_null(@ffi.js(u)) && !ffi_is_undefined(@ffi.js(u)) },
  )
}

// ---- containers ---------------------------------------------------------------

///|
/// A JavaScript array, as a `FixedArray` (no copy).
///
/// - **Upstream**: `effect/Schema.Array`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#Array
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts
pub fn[T, E] array(item : Schema[T, E]) -> Schema[FixedArray[T], FixedArray[E]] {
  make(ffi_array(@ffi.js(item)))
}

///|
/// A JavaScript array, as a growable `Array` (copied on decode and encode).
///
/// - **Upstream**: `effect/Schema.Array`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#Array
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts
pub fn[T, E] array_of(item : Schema[T, E]) -> Schema[Array[T], FixedArray[E]] {
  let plain = ffi_array(@ffi.js(item))
  let target = ffi_declare(fn(v) { !ffi_is_null(v) && !ffi_is_undefined(v) })
  let tr = ffi_transform(
    ffi_transform_options(
      fn(xs) {
        let xs : FixedArray[T] = xs.cast()
        @ffi.js(Array::from_fixed_array(xs))
      },
      fn(xs) {
        let xs : Array[T] = xs.cast()
        @ffi.js(FixedArray::from_array(xs))
      },
    ),
  )
  make(ffi_decode_to(target, tr)(plain))
}

///|
/// `T | null` on the wire, `T?` in MoonBit (the option is built here, so it
/// is right for every `T`, also the ones MoonBit boxes).
///
/// - **Upstream**: `effect/Schema.NullOr`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#NullOr
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L5120
pub fn[T, E] nullable(item : Schema[T, E]) -> Schema[T?, Wire] {
  let plain = ffi_null_or(@ffi.js(item))
  let target = ffi_declare(fn(_) { true })
  let tr = ffi_transform(
    ffi_transform_options(
      fn(v) {
        let r : T? = if ffi_is_null(v) { None } else { Some(v.cast()) }
        @ffi.js(r)
      },
      fn(v) {
        let v : T? = v.cast()
        match v {
          Some(a) => @ffi.js(a)
          None => ffi_null()
        }
      },
    ),
  )
  make(ffi_decode_to(target, tr)(plain))
}

///|
/// The same schema over JSON text: decode parses, encode stringifies.
///
/// - **Upstream**: `effect/Schema.fromJsonString`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#fromJsonString
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L9895
pub fn[T, E] from_json_string(schema : Schema[T, E]) -> Schema[T, String] {
  make(ffi_from_json_string(@ffi.js(schema)))
}

// ---- refinements, transforms & additional containers -------------------------

///|
/// Create a regex pattern filter for `String` (`Schema.isPattern`).
///
/// - **Upstream**: `effect/Schema.isPattern`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#isPattern
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L6944
pub fn is_pattern(
  regex_pattern : String,
  title? : String,
  description? : String,
  expected? : String,
  message? : String,
) -> Filter[String] {
  let ann = build_annotations_obj(
    title,
    description,
    None,
    None,
    expected,
    message,
    None,
    None,
    None,
    None,
  )
  make_filter_val(ffi_is_pattern(ffi_regex(regex_pattern), ann))
}

///|
/// Convenience helper applying `is_non_empty()` to a string schema.
///
/// - **Extension**: String check shorthand in `opraying/effect/Schema`.
pub fn[Enc] non_empty(schema : Schema[String, Enc]) -> Schema[String, Enc] {
  let flt : Filter[String] = is_non_empty()
  schema.check(flt)
}

///|
/// Convenience helper applying `is_min_length(n)` to a string schema.
///
/// - **Extension**: String check shorthand in `opraying/effect/Schema`.
pub fn[Enc] min_length(
  schema : Schema[String, Enc],
  n : Int32,
) -> Schema[String, Enc] {
  let flt : Filter[String] = is_min_length(n)
  schema.check(flt)
}

///|
/// Convenience helper applying `is_max_length(n)` to a string schema.
///
/// - **Extension**: String check shorthand in `opraying/effect/Schema`.
pub fn[Enc] max_length(
  schema : Schema[String, Enc],
  n : Int32,
) -> Schema[String, Enc] {
  let flt : Filter[String] = is_max_length(n)
  schema.check(flt)
}

///|
/// Convenience helper applying `is_trimmed()` to a string schema.
///
/// - **Extension**: String check shorthand in `opraying/effect/Schema`.
pub fn[Enc] trimmed(schema : Schema[String, Enc]) -> Schema[String, Enc] {
  schema.check(is_trimmed())
}

///|
/// Convenience helper applying `is_pattern(...)` to a string schema.
///
/// - **Extension**: String check shorthand in `opraying/effect/Schema`.
pub fn[Enc] pattern(
  schema : Schema[String, Enc],
  regex_pattern : String,
) -> Schema[String, Enc] {
  schema.check(is_pattern(regex_pattern))
}

///|
/// Convenience helper applying `is_between(min, max)` to a `Double` schema.
///
/// - **Extension**: Numeric check shorthand in `opraying/effect/Schema`.
pub fn[Enc] between(
  schema : Schema[Double, Enc],
  min : Double,
  max : Double,
) -> Schema[Double, Enc] {
  schema.check(is_between(minimum=min, maximum=max))
}

///|
/// Convenience helper applying `is_greater_than(0.0)` to a `Double` schema.
///
/// - **Extension**: Numeric check shorthand in `opraying/effect/Schema`.
pub fn[Enc] positive(schema : Schema[Double, Enc]) -> Schema[Double, Enc] {
  schema.check(is_greater_than(0.0))
}

///|
/// Convenience helper applying `is_between(min, max)` to an `Int32` schema.
///
/// - **Extension**: Numeric check shorthand in `opraying/effect/Schema`.
pub fn[Enc] int_between(
  schema : Schema[Int32, Enc],
  min : Int32,
  max : Int32,
) -> Schema[Int32, Enc] {
  schema.check(
    is_between(minimum=min.to_double(), maximum=max.to_double()).for_int(),
  )
}

///|
/// Attach a typed `Filter[T]` (built-in or custom) to validate decoded values.
///
/// - **Upstream**: `effect/Schema.check`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#check
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L5188
pub fn[T, Enc] Schema::check(
  self : Schema[T, Enc],
  filter : Filter[T],
) -> Schema[T, Enc] {
  make(ffi_check(@ffi.js(self), @ffi.js(filter)))
}

///|
/// Combine two filters into a `FilterGroup` (`filter.and(other)`).
///
/// - **Extension**: MoonBit typed Filter combinator in `opraying/effect/Schema`.
pub fn[T] Filter::and_(self : Filter[T], other : Filter[T]) -> Filter[T] {
  make_filter_val(ffi_filter_and(@ffi.js(self), @ffi.js(other)))
}

///|
/// Mark a filter as aborting so subsequent checks stop when it fails.
///
/// - **Extension**: MoonBit typed Filter combinator in `opraying/effect/Schema`.
pub fn[T] Filter::abort(self : Filter[T]) -> Filter[T] {
  make_filter_val(ffi_filter_abort(@ffi.js(self)))
}

///|
/// Attach annotations (`message`, `expected`, `title`, `description`, etc.) to a filter.
///
/// - **Extension**: MoonBit typed Filter combinator in `opraying/effect/Schema`.
pub fn[T] Filter::annotate(
  self : Filter[T],
  title? : String,
  description? : String,
  documentation? : String,
  identifier? : String,
  expected? : String,
  message? : String,
  format? : String,
) -> Filter[T] {
  let ann = build_annotations_obj(
    title,
    description,
    documentation,
    identifier,
    expected,
    message,
    format,
    None,
    None,
    None,
  )
  make_filter_val(ffi_filter_annotate(@ffi.js(self), ann))
}

///|
/// Adapt a numeric `Filter[Double]` (such as `is_greater_than` or `is_multiple_of`)
/// for use on `Schema[Int32, Enc]`. Zero-cost because both are JS numbers.
///
/// - **Extension**: MoonBit numeric Filter adapter in `opraying/effect/Schema`.
pub fn Filter::for_int(self : Filter[Double]) -> Filter[Int32] = "%identity"

///|
/// Create a reusable typed `Filter[T]` from a validation predicate returning `None`
/// when valid or `Some(message)` when invalid.
///
/// - **Upstream**: `effect/Schema.makeFilter`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#makeFilter
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L6771
pub fn[T] make_filter(
  predicate : (T) -> String?,
  title? : String,
  description? : String,
  expected? : String,
  message? : String,
  abort? : Bool,
) -> Filter[T] {
  let ann = build_annotations_obj(
    title,
    description,
    None,
    None,
    expected,
    message,
    None,
    None,
    None,
    None,
  )
  make_filter_val(
    ffi_make_filter_opts(
      fn(v) {
        match predicate(v.cast()) {
          None => @ffi.ffi_undefined()
          Some(msg) => @ffi.js(msg)
        }
      },
      ann,
      abort.unwrap_or(false),
    ),
  )
}

///|
/// Group multiple `Filter[T]` checks into a single composite filter (`Schema.makeFilterGroup`).
///
/// - **Upstream**: `effect/Schema.makeFilterGroup`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#makeFilterGroup
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts
pub fn[T] make_filter_group(
  checks : ArrayView[Filter[T]],
  title? : String,
  description? : String,
  expected? : String,
  message? : String,
) -> Filter[T] {
  let ann = build_annotations_obj(
    title,
    description,
    None,
    None,
    expected,
    message,
    None,
    None,
    None,
    None,
  )
  let arr : FixedArray[@ffi.Js] = FixedArray::makei(checks.length(), fn(i) {
    @ffi.js(checks[i])
  })
  make_filter_val(ffi_make_filter_group_raw(arr, ann))
}

///|
/// Attach metadata annotations (`title`, `description`, `identifier`, `message`, etc.)
/// to the decoded (Type) side of a schema.
///
/// - **Upstream**: `effect/Schema.annotate`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#annotate
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L676
pub fn[T, Enc] Schema::annotate(
  self : Schema[T, Enc],
  title? : String,
  description? : String,
  documentation? : String,
  identifier? : String,
  expected? : String,
  message? : String,
  format? : String,
  read_only? : Bool,
  write_only? : Bool,
) -> Schema[T, Enc] {
  let ann = build_annotations_obj(
    title,
    description,
    documentation,
    identifier,
    expected,
    message,
    format,
    read_only,
    write_only,
    None,
  )
  make(ffi_schema_annotate(@ffi.js(self), ann))
}

///|
/// Attach metadata annotations to the encoded side of a schema (`Schema.annotateEncoded`).
///
/// - **Upstream**: `effect/Schema.annotateEncoded`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#annotateEncoded
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L709
pub fn[T, Enc] Schema::annotate_encoded(
  self : Schema[T, Enc],
  title? : String,
  description? : String,
  documentation? : String,
  identifier? : String,
  expected? : String,
  message? : String,
  format? : String,
  read_only? : Bool,
  write_only? : Bool,
) -> Schema[T, Enc] {
  let ann = build_annotations_obj(
    title,
    description,
    documentation,
    identifier,
    expected,
    message,
    format,
    read_only,
    write_only,
    None,
  )
  make(ffi_annotate_encoded_raw(ann)(@ffi.js(self)))
}

///|
/// Attach key-level annotations (`description`, `message_missing_key`, etc.) to a field schema.
///
/// - **Upstream**: `effect/Schema.annotateKey`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#annotateKey
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L744
pub fn[T, Enc] Schema::annotate_key(
  self : Schema[T, Enc],
  title? : String,
  description? : String,
  documentation? : String,
  message? : String,
  message_missing_key? : String,
) -> Schema[T, Enc] {
  let ann = build_annotations_obj(
    title,
    description,
    documentation,
    None,
    None,
    message,
    None,
    None,
    None,
    message_missing_key,
  )
  make(ffi_annotate_key_raw(ann)(@ffi.js(self)))
}

///|
/// Attach a custom validation predicate (`Schema.makeFilter`): return `None`
/// when `value` is valid, or `Some(message)` to fail with `SchemaError`.
///
/// - **Extension**: MoonBit inline filter helper in `opraying/effect/Schema`.
pub fn[T, Enc] Schema::filter(
  self : Schema[T, Enc],
  check_fn : (T) -> String?,
) -> Schema[T, Enc] {
  let flt = ffi_make_filter(fn(v) {
    match check_fn(v.cast()) {
      None => @ffi.ffi_undefined()
      Some(msg) => @ffi.js(msg)
    }
  })
  make(ffi_check(@ffi.js(self), flt))
}

///|
/// Pure total isomorphism on the decoded side (`SchemaTransformation.transform`).
/// Supports any MoonBit target type including `Unit` and `Option`.
///
/// - **Extension**: Pure total isomorphism combinator in `opraying/effect/Schema`.
pub fn[A, B, Enc] Schema::transform(
  self : Schema[A, Enc],
  decode : (A) -> B,
  encode : (B) -> A,
) -> Schema[B, Enc] {
  let target = ffi_declare(fn(_) { true })
  let tr = ffi_transform(
    ffi_transform_options(fn(a) { @ffi.js(decode(a.cast())) }, fn(b) {
      @ffi.js(encode(b.cast()))
    }),
  )
  make(ffi_decode_to(target, tr)(@ffi.js(self)))
}

///|
/// Fixed-length 2-element tuple on the wire (`[EA, EB]`), `(A, B)` in MoonBit.
///
/// - **Upstream**: `effect/Schema.Tuple`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#Tuple
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L4296
pub fn[A, EA, B, EB] tuple2(
  first : Schema[A, EA],
  second : Schema[B, EB],
) -> Schema[(A, B), Wire] {
  let raw = ffi_tuple([@ffi.js(first), @ffi.js(second)])
  let target = ffi_declare(fn(v) { !ffi_is_null(v) && !ffi_is_undefined(v) })
  let tr = ffi_transform(
    ffi_transform_options(
      fn(arr) {
        let a : A = ffi_tuple_at(arr, 0).cast()
        let b : B = ffi_tuple_at(arr, 1).cast()
        @ffi.js((a, b))
      },
      fn(pair) {
        let (a, b) : (A, B) = pair.cast()
        let out : FixedArray[@ffi.Js] = [@ffi.js(a), @ffi.js(b)]
        @ffi.js(out)
      },
    ),
  )
  make(ffi_decode_to(target, tr)(raw))
}

///|
/// Fixed-length 3-element tuple on the wire (`[EA, EB, EC]`), `(A, B, C)` in MoonBit.
///
/// - **Upstream**: `effect/Schema.Tuple`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#Tuple
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L4296
pub fn[A, EA, B, EB, C, EC] tuple3(
  first : Schema[A, EA],
  second : Schema[B, EB],
  third : Schema[C, EC],
) -> Schema[(A, B, C), Wire] {
  let raw = ffi_tuple([@ffi.js(first), @ffi.js(second), @ffi.js(third)])
  let target = ffi_declare(fn(v) { !ffi_is_null(v) && !ffi_is_undefined(v) })
  let tr = ffi_transform(
    ffi_transform_options(
      fn(arr) {
        let a : A = ffi_tuple_at(arr, 0).cast()
        let b : B = ffi_tuple_at(arr, 1).cast()
        let c : C = ffi_tuple_at(arr, 2).cast()
        @ffi.js((a, b, c))
      },
      fn(triple) {
        let (a, b, c) : (A, B, C) = triple.cast()
        let out : FixedArray[@ffi.Js] = [@ffi.js(a), @ffi.js(b), @ffi.js(c)]
        @ffi.js(out)
      },
    ),
  )
  make(ffi_decode_to(target, tr)(raw))
}

///|
/// JSON object with string keys (`Schema.Record(Schema.String, value)`),
/// decoded into a MoonBit `Map[String, V]`.
///
/// - **Upstream**: `effect/Schema.Record`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#Record
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L3822
pub fn[V, EV] record_map(value : Schema[V, EV]) -> Schema[Map[String, V], Wire] {
  let raw = ffi_record(primitive("String"), @ffi.js(value))
  let target = ffi_declare(fn(v) { !ffi_is_null(v) && !ffi_is_undefined(v) })
  let tr = ffi_transform(
    ffi_transform_options(
      fn(obj) {
        let out : Map[String, V] = Map([])
        for entry in ffi_entries(obj) {
          out[ffi_entry_key(entry)] = ffi_entry_val(entry).cast()
        }
        @ffi.js(out)
      },
      fn(m) {
        let m : Map[String, V] = m.cast()
        let names : Array[String] = []
        let vals : Array[@ffi.Js] = []
        for k, v in m {
          names.push(k)
          vals.push(@ffi.js(v))
        }
        ffi_object(FixedArray::from_array(names), FixedArray::from_array(vals))
      },
    ),
  )
  make(ffi_decode_to(target, tr)(raw))
}

// ---- use ----------------------------------------------------------------------

///|
/// Decode an encoded value. The effect needs nothing, so it fits any `R`.
///
/// - **Upstream**: `effect/Schema.decodeEffect`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#decodeEffect
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L1558
pub fn[T, Enc, R] Schema::decode(
  self : Schema[T, Enc],
  input : Enc,
  errors? : ParseErrors,
  on_excess_property? : ExcessProperty,
  disable_checks? : Bool,
  concurrency? : @Effect.Concurrency,
  report_input? : Bool,
) -> @Effect.Effect[T, SchemaError, R] {
  self.decode_unknown(
    input,
    errors?,
    on_excess_property?,
    disable_checks?,
    concurrency?,
    report_input?,
  )
}

///|
/// Validate and decode any value.
///
/// - **Upstream**: `effect/Schema.decodeUnknownEffect`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#decodeUnknownEffect
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L1536
pub fn[T, Enc, X, R] Schema::decode_unknown(
  self : Schema[T, Enc],
  input : X,
  errors? : ParseErrors,
  on_excess_property? : ExcessProperty,
  disable_checks? : Bool,
  concurrency? : @Effect.Concurrency,
  report_input? : Bool,
) -> @Effect.Effect[T, SchemaError, R] {
  let raw = match
    build_parse_options(
      errors, on_excess_property, disable_checks, concurrency, report_input,
    ) {
    None => ffi_decode_unknown_effect(@ffi.js(self))(@ffi.js(input))
    Some(opts) =>
      ffi_decode_unknown_effect_opts(@ffi.js(self), opts)(@ffi.js(input))
  }
  @Effect.unsafe_from_js(@ffi.ffi_map_error(raw, schema_error))
}

///|
/// Validate and encode.
///
/// - **Upstream**: `effect/Schema.encodeUnknownEffect`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#encodeUnknownEffect
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L1953
pub fn[T, Enc, R] Schema::encode(
  self : Schema[T, Enc],
  value : T,
  errors? : ParseErrors,
  on_excess_property? : ExcessProperty,
  disable_checks? : Bool,
  concurrency? : @Effect.Concurrency,
  report_input? : Bool,
) -> @Effect.Effect[Enc, SchemaError, R] {
  let raw = match
    build_parse_options(
      errors, on_excess_property, disable_checks, concurrency, report_input,
    ) {
    None => ffi_encode_unknown_effect(@ffi.js(self))(@ffi.js(value))
    Some(opts) =>
      ffi_encode_unknown_effect_opts(@ffi.js(self), opts)(@ffi.js(value))
  }
  @Effect.unsafe_from_js(@ffi.ffi_map_error(raw, schema_error))
}

///|
/// Validate an unknown input synchronously and return structured path+message
/// issues (empty array when valid). Useful for form validation and diagnostics.
///
/// - **Extension**: Structured `SchemaIssue` diagnostic helper in `opraying/effect/Schema`.
pub fn[T, Enc, X] Schema::decode_issues(
  self : Schema[T, Enc],
  input : X,
  errors? : ParseErrors,
  on_excess_property? : ExcessProperty,
  disable_checks? : Bool,
  report_input? : Bool,
) -> Array[IssueEntry] {
  let opts = match
    build_parse_options(
      errors,
      on_excess_property,
      disable_checks,
      None,
      report_input,
    ) {
    None => @ffi.ffi_undefined()
    Some(o) => o
  }
  let res = ffi_decode_unknown_result_opts(@ffi.js(self), opts)(@ffi.js(input))
  if @ffi.ffi_result_is_ok(res) {
    []
  } else {
    let issue = ffi_result_failure_issue(res)
    let formatted = ffi_issue_formatter_std_v1()(issue)
    let items = ffi_std_issues_list(formatted)
    Array::makei(items.length(), fn(i) {
      let item = items[i]
      {
        path: Array::from_fixed_array(ffi_std_issue_path(item)),
        message: ffi_std_issue_message(item),
      }
    })
  }
}

///|
/// The JSON Schema (draft 2020-12) of the encoded side, as JSON text: what
/// a tool definition or a settings file format needs.
///
/// - **Upstream**: `effect/Schema.toJsonSchemaDocument`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#toJsonSchemaDocument
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L18430
pub fn[T, Enc] Schema::to_json_schema(self : Schema[T, Enc]) -> String {
  ffi_json_schema_text(
    ffi_to_json_schema_document(ffi_to_encoded(@ffi.js(self))),
  )
}

///|
/// The full JSON Schema document (`{ dialect, schema, definitions }`) of the
/// encoded side as a MoonBit `Json` value, preserving `$defs` for recursive or
/// identified sub-schemas.
///
/// - **Extension**: Full JSON Schema document helper in `opraying/effect/Schema`.
pub fn[T, Enc] Schema::to_json_schema_document(self : Schema[T, Enc]) -> Json {
  js_to_json(ffi_to_json_schema_document(ffi_to_encoded(@ffi.js(self))))
}

///|
/// A schema with services seen as a plain one, when both bundles are `NoEnv`.
///
/// - **Extension**: MoonBit typed Schema codec / constructor helper in `opraying/effect/Schema`.
pub fn[T, Enc] SchemaWith::plain(
  self : SchemaWith[T, Enc, @Effect.NoEnv, @Effect.NoEnv],
) -> Schema[T, Enc] = "%identity"

///|
/// - **Upstream**: `effect/Schema.decodeUnknownEffect`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#decodeUnknownEffect
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L1536
pub fn[T, Enc, RD, RE, X] SchemaWith::decode_unknown_in(
  self : SchemaWith[T, Enc, RD, RE],
  input : X,
  errors? : ParseErrors,
  on_excess_property? : ExcessProperty,
  disable_checks? : Bool,
  concurrency? : @Effect.Concurrency,
  report_input? : Bool,
) -> @Effect.Effect[T, SchemaError, RD] {
  let raw = match
    build_parse_options(
      errors, on_excess_property, disable_checks, concurrency, report_input,
    ) {
    None => ffi_decode_unknown_effect(@ffi.js(self))(@ffi.js(input))
    Some(opts) =>
      ffi_decode_unknown_effect_opts(@ffi.js(self), opts)(@ffi.js(input))
  }
  @Effect.unsafe_from_js(@ffi.ffi_map_error(raw, schema_error))
}

///|
/// - **Upstream**: `effect/Schema.encodeUnknownEffect`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#encodeUnknownEffect
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L1953
pub fn[T, Enc, RD, RE] SchemaWith::encode_in(
  self : SchemaWith[T, Enc, RD, RE],
  value : T,
  errors? : ParseErrors,
  on_excess_property? : ExcessProperty,
  disable_checks? : Bool,
  concurrency? : @Effect.Concurrency,
  report_input? : Bool,
) -> @Effect.Effect[Enc, SchemaError, RE] {
  let raw = match
    build_parse_options(
      errors, on_excess_property, disable_checks, concurrency, report_input,
    ) {
    None => ffi_encode_unknown_effect(@ffi.js(self))(@ffi.js(value))
    Some(opts) =>
      ffi_encode_unknown_effect_opts(@ffi.js(self), opts)(@ffi.js(value))
  }
  @Effect.unsafe_from_js(@ffi.ffi_map_error(raw, schema_error))
}
