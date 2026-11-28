///|
#module("effect/SchemaRepresentation")
extern "js" fn ffi_from_representation(
  document : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "fromRepresentation"

///|
extern "js" fn ffi_primitive_document(tag : String) -> @ffi.Js =
  #| (tag) => ({ representation: { _tag: tag, checks: [] }, references: {} })

///|
extern "js" fn ffi_no_revivers() -> @ffi.Js =
  #| () => ({ revivers: [] })

///|
extern "js" fn ffi_check(schema : @ffi.Js, check : @ffi.Js) -> @ffi.Js =
  #| (schema, check) => schema.check(check)

///|
#module("effect/Schema")
extern "js" fn ffi_struct(fields : @ffi.Js) -> @ffi.Js = "Struct"

///|
#module("effect/Schema")
extern "js" fn ffi_union(members : FixedArray[@ffi.Js]) -> @ffi.Js = "Union"

///|
#module("effect/Schema")
extern "js" fn ffi_literal(value : String) -> @ffi.Js = "Literal"

///|
#module("effect/Schema")
extern "js" fn ffi_literals(values : FixedArray[String]) -> @ffi.Js = "Literals"

///|
#module("effect/Schema")
extern "js" fn ffi_array(item : @ffi.Js) -> @ffi.Js = "Array"

///|
#module("effect/Schema")
extern "js" fn ffi_optional(item : @ffi.Js) -> @ffi.Js = "optional"

///|
#module("effect/Schema")
extern "js" fn ffi_null_or(item : @ffi.Js) -> @ffi.Js = "NullOr"

///|
#module("effect/Schema")
extern "js" fn ffi_from_json_string(schema : @ffi.Js) -> @ffi.Js = "fromJsonString"

///|
#module("effect/Schema")
extern "js" fn ffi_declare(accepts : (@ffi.Js) -> Bool) -> @ffi.Js = "declare"

///|
#module("effect/Schema")
extern "js" fn ffi_decode_to(
  to : @ffi.Js,
  transformation : @ffi.Js,
) -> (@ffi.Js) -> @ffi.Js = "decodeTo"

///|
#module("effect/Schema")
extern "js" fn ffi_to_encoded(schema : @ffi.Js) -> @ffi.Js = "toEncoded"

///|
#module("effect/Schema")
extern "js" fn ffi_to_json_schema_document(schema : @ffi.Js) -> @ffi.Js = "toJsonSchemaDocument"

///|
#module("effect/Schema")
extern "js" fn ffi_decode_unknown_effect(
  schema : @ffi.Js,
) -> (@ffi.Js) -> @ffi.Js = "decodeUnknownEffect"

///|
#module("effect/Schema")
extern "js" fn ffi_decode_unknown_effect_opts(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> (@ffi.Js) -> @ffi.Js = "decodeUnknownEffect"

///|
#module("effect/Schema")
extern "js" fn ffi_encode_unknown_effect(
  schema : @ffi.Js,
) -> (@ffi.Js) -> @ffi.Js = "encodeUnknownEffect"

///|
#module("effect/Schema")
extern "js" fn ffi_encode_unknown_effect_opts(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> (@ffi.Js) -> @ffi.Js = "encodeUnknownEffect"

///|
#module("effect/SchemaTransformation")
extern "js" fn ffi_transform(options : @ffi.Js) -> @ffi.Js = "transform"

///|
#module("effect/SchemaTransformation")
extern "js" fn ffi_transform_effect(options : @ffi.Js) -> @ffi.Js = "transformEffect"

///|
#module("effect/SchemaTransformation")
extern "js" fn ffi_tr_trim() -> @ffi.Js = "trim"

///|
extern "js" fn ffi_transform_options(
  decode : (@ffi.Js) -> @ffi.Js,
  encode : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js =
  #| (decode, encode) => ({ decode, encode })

///|
extern "js" fn ffi_getter_pair(decode : @ffi.Js, encode : @ffi.Js) -> @ffi.Js =
  #| (decode, encode) => ({ decode, encode })

///|
extern "js" fn ffi_omit_sentinel() -> @ffi.Js =
  #| () => Symbol.for("opraying/effect/Schema.omit")

///|
extern "js" fn ffi_object(
  names : FixedArray[String],
  values : FixedArray[@ffi.Js],
) -> @ffi.Js =
  #| (names, values) => {
  #|   const omit = Symbol.for("opraying/effect/Schema.omit");
  #|   const out = {};
  #|   for (let i = 0; i < names.length; i++) {
  #|     if (values[i] !== omit) {
  #|       Object.defineProperty(out, names[i], {
  #|         value: values[i],
  #|         enumerable: true,
  #|         writable: true,
  #|         configurable: true,
  #|       });
  #|     }
  #|   }
  #|   return out;
  #| }

///|
fn ffi_field(object : @ffi.Js, name : String) -> @ffi.Js {
  @ffi.ffi_get(object, name)
}

///|
fn ffi_is_undefined(value : @ffi.Js) -> Bool {
  @ffi.ffi_is_undefined(value)
}

///|
extern "js" fn ffi_is_null(value : @ffi.Js) -> Bool =
  #| (value) => value === null

///|
fn ffi_null() -> @ffi.Js {
  @ffi.ffi_null()
}

///|
extern "js" fn ffi_json_schema_text(document : @ffi.Js) -> String =
  #| (document) => JSON.stringify(document.schema) ?? "null"

///|
extern "js" fn ffi_message(error : @ffi.Js) -> String =
  #| (error) => {
  #|   if (error !== null && typeof error === "object" && typeof error.message === "string") return error.message;
  #|   try { return String(error); } catch { return "[unprintable error]"; }
  #| }

///|
#module("effect/Schema")
extern "js" fn ffi_is_pattern(
  regex : @ffi.Js,
  annotations : @ffi.Js,
) -> @ffi.Js = "isPattern"

///|
extern "js" fn ffi_regex(pattern : String) -> @ffi.Js =
  #| (pattern) => new RegExp(pattern)

///|
extern "js" fn ffi_regex_flags(pattern : String, flags : String) -> @ffi.Js =
  #| (pattern, flags) => new RegExp(pattern, flags)

///|
#module("effect/Schema")
extern "js" fn ffi_make_filter(f : (@ffi.Js) -> @ffi.Js) -> @ffi.Js = "makeFilter"

///|
extern "js" fn ffi_wrap_i64_filter(
  mk : ((@ffi.Js) -> @ffi.Js, @ffi.Js, Bool) -> @ffi.Js,
  flt : @ffi.Js,
) -> @ffi.Js =
  #| (mk, flt) => mk((x, ast, opts) => flt.run(BigInt.asIntN(64, x), ast, opts), flt.annotations, Boolean(flt.aborted))

///|
extern "js" fn ffi_wrap_date_filter(
  mk : ((@ffi.Js) -> @ffi.Js, @ffi.Js, Bool) -> @ffi.Js,
  flt : @ffi.Js,
) -> @ffi.Js =
  #| (mk, flt) => mk((ms, ast, opts) => flt.run(new Date(ms), ast, opts), flt.annotations, Boolean(flt.aborted))

///|
#module("effect/Schema")
extern "js" fn ffi_tuple(elements : FixedArray[@ffi.Js]) -> @ffi.Js = "Tuple"

///|
#module("effect/Schema")
extern "js" fn ffi_record(key : @ffi.Js, value : @ffi.Js) -> @ffi.Js = "Record"

///|
fn ffi_tuple_at(tuple : @ffi.Js, index : Int32) -> @ffi.Js {
  @ffi.ffi_tuple_at(tuple, index)
}

///|
extern "js" fn ffi_entries(obj : @ffi.Js) -> FixedArray[@ffi.Js] =
  #| (obj) => Object.entries(obj)

///|
extern "js" fn ffi_entry_key(entry : @ffi.Js) -> String =
  #| (entry) => entry[0]

///|
extern "js" fn ffi_entry_val(entry : @ffi.Js) -> @ffi.Js =
  #| (entry) => entry[1]

///|
#module("effect/Schema")
extern "js" fn ffi_decode_unknown_sync(
  schema : @ffi.Js,
) -> (@ffi.Js) -> @ffi.Js = "decodeUnknownSync"

///|
#module("effect/Schema")
extern "js" fn ffi_encode_unknown_sync(
  schema : @ffi.Js,
) -> (@ffi.Js) -> @ffi.Js = "encodeUnknownSync"

///|
#module("effect/Schema")
extern "js" fn ffi_is_schema(schema : @ffi.Js) -> (@ffi.Js) -> Bool = "is"

///|
extern "js" fn ffi_try_sync(
  is_schema_err : (@ffi.Js) -> Bool,
  thunk : () -> @ffi.Js,
) -> @ffi.Js =
  #| (isSchemaErr, thunk) => {
  #|   const isStackOverflow = (x) =>
  #|     x instanceof RangeError && /call stack|recursion/i.test(String(x.message));
  #|   try { return { ok: true, value: thunk() } }
  #|   catch (e) {
  #|     if (isSchemaErr(e)) {
  #|       return { ok: false, error: (e && typeof e.message === "string") ? e.message : String(e) }
  #|     }
  #|     if (isStackOverflow(e)) {
  #|       return { ok: false, error: "Input too deeply nested (" + e.message + ")" }
  #|     }
  #|     const reasons = e && e.cause && Array.isArray(e.cause.reasons) ? e.cause.reasons : null;
  #|     if (reasons) {
  #|       for (let i = 0; i < reasons.length; i++) {
  #|         const r = reasons[i];
  #|         if (r && r._tag === "Die" && isStackOverflow(r.defect)) {
  #|           return { ok: false, error: "Input too deeply nested (" + r.defect.message + ")" }
  #|         }
  #|       }
  #|     }
  #|     throw e;
  #|   }
  #| }

///|
extern "js" fn ffi_sync_ok(res : @ffi.Js) -> Bool =
  #| (res) => res.ok === true

///|
extern "js" fn ffi_sync_val(res : @ffi.Js) -> @ffi.Js =
  #| (res) => res.value

///|
extern "js" fn ffi_sync_err(res : @ffi.Js) -> String =
  #| (res) => res.error

///|
extern "js" fn ffi_json_kind(v : @ffi.Js) -> Int32 =
  #| (v) => {
  #|   if (v === null || v === undefined) return 0;
  #|   if (v === true) return 1;
  #|   if (v === false) return 2;
  #|   if (typeof v === "number") return Number.isFinite(v) ? 3 : -1;
  #|   if (typeof v === "string") return 4;
  #|   if (Array.isArray(v)) return 5;
  #|   if (typeof v === "object") return 6;
  #|   return -1;
  #| }

///|
extern "js" fn ffi_is_json_wire(v : @ffi.Js) -> Bool =
  #| (v) => {
  #|   const seen = new Set();
  #|   const check = (x, depth) => {
  #|     if (depth > 64) return false;
  #|     if (x === null || typeof x === "boolean" || typeof x === "string") return true;
  #|     if (typeof x === "number") return Number.isFinite(x);
  #|     if (typeof x === "object") {
  #|       if (seen.has(x)) return false;
  #|       if (Array.isArray(x)) {
  #|         seen.add(x);
  #|         const ok = x.every((item) => check(item, depth + 1));
  #|         seen.delete(x);
  #|         return ok;
  #|       }
  #|       const p = Object.getPrototypeOf(x);
  #|       if (p !== Object.prototype && p !== null) return false;
  #|       seen.add(x);
  #|       const ok = Object.values(x).every((item) => check(item, depth + 1));
  #|       seen.delete(x);
  #|       return ok;
  #|     }
  #|     return false;
  #|   };
  #|   return check(v, 0);
  #| }

///|
extern "js" fn ffi_json_pretty(v : @ffi.Js, indent : Int32) -> String =
  #| (v, indent) => JSON.stringify(v, null, indent) ?? "null"

///|
extern "js" fn ffi_json_parse_try(s : String) -> @ffi.Js =
  #| (s) => {
  #|   try { return { ok: true, value: JSON.parse(s) } }
  #|   catch (e) { return { ok: false, error: (e && typeof e.message === "string") ? e.message : String(e) } }
  #| }

///|
extern "js" fn ffi_b64_encode(bytes : Bytes) -> String =
  #| (bytes) => {
  #|   const alpha = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/";
  #|   let out = "";
  #|   for (let i = 0; i < bytes.length; i += 3) {
  #|     const a = bytes[i], b = i + 1 < bytes.length ? bytes[i + 1] : 0, c = i + 2 < bytes.length ? bytes[i + 2] : 0;
  #|     const n = (a << 16) | (b << 8) | c;
  #|     out += alpha[(n >>> 18) & 63] + alpha[(n >>> 12) & 63] + (i + 1 < bytes.length ? alpha[(n >>> 6) & 63] : "=") + (i + 2 < bytes.length ? alpha[n & 63] : "=");
  #|   }
  #|   return out;
  #| }

///|
extern "js" fn ffi_b64_decode_try(s : String) -> @ffi.Js =
  #| (s) => {
  #|   const clean = s.replace(/\s+/g, "");
  #|   if (clean.length % 4 !== 0 || !/^[A-Za-z0-9+/]*={0,2}$/.test(clean)) return { ok: false, error: "Invalid base64" };
  #|   const map = new Int16Array(128).fill(-1);
  #|   const alpha = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/";
  #|   for (let i = 0; i < 64; i++) map[alpha.charCodeAt(i)] = i;
  #|   const pad = clean.endsWith("==") ? 2 : clean.endsWith("=") ? 1 : 0;
  #|   const out = new Uint8Array(clean.length ? (clean.length / 4) * 3 - pad : 0);
  #|   let o = 0;
  #|   for (let i = 0; i < clean.length; i += 4) {
  #|     const c0 = map[clean.charCodeAt(i)], c1 = map[clean.charCodeAt(i + 1)];
  #|     const c2 = clean[i + 2] === "=" ? 0 : map[clean.charCodeAt(i + 2)];
  #|     const c3 = clean[i + 3] === "=" ? 0 : map[clean.charCodeAt(i + 3)];
  #|     if (c0 < 0 || c1 < 0 || c2 < 0 || c3 < 0) return { ok: false, error: "Invalid base64" };
  #|     const n = (c0 << 18) | (c1 << 12) | (c2 << 6) | c3;
  #|     out[o++] = (n >>> 16) & 255;
  #|     if (o < out.length) out[o++] = (n >>> 8) & 255;
  #|     if (o < out.length) out[o++] = n & 255;
  #|   }
  #|   return { ok: true, value: out };
  #| }

///|
extern "js" fn ffi_hex_encode(bytes : Bytes) -> String =
  #| (bytes) => Array.from(bytes, (b) => b.toString(16).padStart(2, "0")).join("")

///|
extern "js" fn ffi_hex_decode_try(s : String) -> @ffi.Js =
  #| (s) => {
  #|   if (s.length % 2 !== 0 || /[^0-9a-fA-F]/.test(s)) return { ok: false, error: "Invalid hex string" };
  #|   const out = new Uint8Array(s.length / 2);
  #|   for (let i = 0; i < out.length; i++) out[i] = parseInt(s.slice(i * 2, i * 2 + 2), 16);
  #|   return { ok: true, value: out };
  #| }

// ---- Extended Schema Kernel FFI ----------------------------------------------

///|
#module("effect/Schema")
extern "js" fn ffi_optional_key_raw(item : @ffi.Js) -> @ffi.Js = "optionalKey"

///|
#module("effect/Schema")
extern "js" fn ffi_undefined_or_raw(item : @ffi.Js) -> @ffi.Js = "UndefinedOr"

///|
#module("effect/Schema")
extern "js" fn ffi_nullish_or_raw(item : @ffi.Js) -> @ffi.Js = "NullishOr"

///|
#module("effect/Schema")
extern "js" fn ffi_non_empty_array_raw(item : @ffi.Js) -> @ffi.Js = "NonEmptyArray"

///|
#module("effect/Schema")
extern "js" fn ffi_unique_array_raw(item : @ffi.Js) -> @ffi.Js = "UniqueArray"

///|
#module("effect/Schema")
extern "js" fn ffi_array_ensure_raw(item : @ffi.Js) -> @ffi.Js = "ArrayEnsure"

///|
#module("effect/Schema")
extern "js" fn ffi_suspend_raw(thunk : () -> @ffi.Js) -> @ffi.Js = "suspend"

///|
#module("effect/Schema")
extern "js" fn ffi_union_opts(
  members : FixedArray[@ffi.Js],
  options : @ffi.Js,
) -> @ffi.Js = "Union"

///|
#module("effect/Schema")
extern "js" fn ffi_flip_raw(schema : @ffi.Js) -> @ffi.Js = "flip"

///|
#module("effect/Schema")
extern "js" fn ffi_to_type_raw(schema : @ffi.Js) -> @ffi.Js = "toType"

///|
#module("effect/Schema")
extern "js" fn ffi_decode_to_passthrough(to : @ffi.Js) -> (@ffi.Js) -> @ffi.Js = "decodeTo"

///|
#module("effect/Schema")
extern "js" fn ffi_encode_to_passthrough(to : @ffi.Js) -> (@ffi.Js) -> @ffi.Js = "encodeTo"

///|
#module("effect/Schema")
extern "js" fn ffi_decode_self(tr : @ffi.Js) -> (@ffi.Js) -> @ffi.Js = "decode"

///|
#module("effect/Schema")
extern "js" fn ffi_to_codec_json_raw(schema : @ffi.Js) -> @ffi.Js = "toCodecJson"

///|
#module("effect/Schema")
extern "js" fn ffi_to_codec_go_json_raw(schema : @ffi.Js) -> @ffi.Js = "toCodecGoJson"

///|
#module("effect/Schema")
extern "js" fn ffi_to_equivalence_raw(
  schema : @ffi.Js,
) -> (@ffi.Js, @ffi.Js) -> Bool = "toEquivalence"

///|
#module("effect/Schema")
extern "js" fn ffi_to_formatter_raw(schema : @ffi.Js) -> (@ffi.Js) -> String = "toFormatter"

///|
#module("effect/Schema")
extern "js" fn ffi_make_filter_opts(
  f : (@ffi.Js) -> @ffi.Js,
  annotations : @ffi.Js,
  abort : Bool,
) -> @ffi.Js = "makeFilter"

///|
#module("effect/Schema")
extern "js" fn ffi_make_filter_group_raw(
  checks : FixedArray[@ffi.Js],
  annotations : @ffi.Js,
) -> @ffi.Js = "makeFilterGroup"

///|
#module("effect/Schema")
extern "js" fn ffi_annotate_encoded_raw(
  annotations : @ffi.Js,
) -> (@ffi.Js) -> @ffi.Js = "annotateEncoded"

///|
#module("effect/Schema")
extern "js" fn ffi_annotate_key_raw(
  annotations : @ffi.Js,
) -> (@ffi.Js) -> @ffi.Js = "annotateKey"

///|
#module("effect/Schema")
extern "js" fn ffi_catch_decoding_ctx_raw(
  f : (@ffi.Js) -> @ffi.Js,
) -> (@ffi.Js) -> @ffi.Js = "catchDecodingWithContext"

///|
#module("effect/Schema")
extern "js" fn ffi_catch_encoding_ctx_raw(
  f : (@ffi.Js) -> @ffi.Js,
) -> (@ffi.Js) -> @ffi.Js = "catchEncodingWithContext"

///|
#module("effect/Schema")
extern "js" fn ffi_middleware_decoding_raw(
  f : (@ffi.Js, @ffi.Js) -> @ffi.Js,
) -> (@ffi.Js) -> @ffi.Js = "middlewareDecoding"

///|
#module("effect/Schema")
extern "js" fn ffi_middleware_encoding_raw(
  f : (@ffi.Js, @ffi.Js) -> @ffi.Js,
) -> (@ffi.Js) -> @ffi.Js = "middlewareEncoding"

///|
#module("effect/Schema")
extern "js" fn ffi_with_decoding_default_raw(
  eff : @ffi.Js,
  opts : @ffi.Js,
) -> (@ffi.Js) -> @ffi.Js = "withDecodingDefault"

///|
#module("effect/Schema")
extern "js" fn ffi_with_decoding_default_key_raw(
  eff : @ffi.Js,
  opts : @ffi.Js,
) -> (@ffi.Js) -> @ffi.Js = "withDecodingDefaultKey"

///|
#module("effect/Schema")
extern "js" fn ffi_with_decoding_default_type_raw(
  eff : @ffi.Js,
  opts : @ffi.Js,
) -> (@ffi.Js) -> @ffi.Js = "withDecodingDefaultType"

///|
#module("effect/Schema")
extern "js" fn ffi_with_decoding_default_type_key_raw(
  eff : @ffi.Js,
  opts : @ffi.Js,
) -> (@ffi.Js) -> @ffi.Js = "withDecodingDefaultTypeKey"

///|
#module("effect/Schema")
extern "js" fn ffi_decode_unknown_sync_opts(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> (@ffi.Js) -> @ffi.Js = "decodeUnknownSync"

///|
#module("effect/Schema")
extern "js" fn ffi_encode_unknown_sync_opts(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> (@ffi.Js) -> @ffi.Js = "encodeUnknownSync"

///|
#module("effect/Schema")
extern "js" fn ffi_decode_unknown_result_opts(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> (@ffi.Js) -> @ffi.Js = "decodeUnknownResult"

///|
#module("effect/SchemaGetter")
extern "js" fn ffi_getter_number() -> @ffi.Js = "Number"

///|
#module("effect/SchemaGetter")
extern "js" fn ffi_getter_string() -> @ffi.Js = "String"

///|
#module("effect/SchemaGetter")
extern "js" fn ffi_getter_decode_base64() -> @ffi.Js = "decodeBase64String"

///|
#module("effect/SchemaGetter")
extern "js" fn ffi_getter_encode_base64() -> @ffi.Js = "encodeBase64"

///|
#module("effect/SchemaGetter")
extern "js" fn ffi_getter_decode_base64_url() -> @ffi.Js = "decodeBase64UrlString"

///|
#module("effect/SchemaGetter")
extern "js" fn ffi_getter_encode_base64_url() -> @ffi.Js = "encodeBase64Url"

///|
#module("effect/SchemaGetter")
extern "js" fn ffi_getter_decode_hex() -> @ffi.Js = "decodeHexString"

///|
#module("effect/SchemaGetter")
extern "js" fn ffi_getter_encode_hex() -> @ffi.Js = "encodeHex"

///|
#module("effect/SchemaGetter")
extern "js" fn ffi_getter_decode_uri_component() -> @ffi.Js = "decodeUriComponent"

///|
#module("effect/SchemaGetter")
extern "js" fn ffi_getter_encode_uri_component() -> @ffi.Js = "encodeUriComponent"

///|
#module("effect/SchemaIssue")
extern "js" fn ffi_issue_formatter_default() -> (@ffi.Js) -> String = "makeFormatterDefault"

///|
#module("effect/SchemaIssue")
extern "js" fn ffi_issue_formatter_std_v1() -> (@ffi.Js) -> @ffi.Js = "makeFormatterStandardSchemaV1"

///|
fn ffi_eff_succeed(value : @ffi.Js) -> @ffi.Js {
  @ffi.ffi_succeed(value)
}

///|
fn ffi_eff_fail(error : @ffi.Js) -> @ffi.Js {
  @ffi.ffi_fail(error)
}

///|
fn ffi_eff_sync(thunk : () -> @ffi.Js) -> @ffi.Js {
  @ffi.ffi_sync(thunk)
}

///|
fn ffi_opt_some(value : @ffi.Js) -> @ffi.Js {
  @ffi.ffi_option_some(value)
}

///|
extern "js" fn ffi_filter_and(a : @ffi.Js, b : @ffi.Js) -> @ffi.Js =
  #| (a, b) => a.and(b)

///|
extern "js" fn ffi_filter_abort(a : @ffi.Js) -> @ffi.Js =
  #| (a) => a.abort()

///|
extern "js" fn ffi_filter_annotate(a : @ffi.Js, ann : @ffi.Js) -> @ffi.Js =
  #| (a, ann) => a.annotate(ann)

///|
extern "js" fn ffi_schema_annotate(s : @ffi.Js, ann : @ffi.Js) -> @ffi.Js =
  #| (s, ann) => s.annotate(ann)

///|
extern "js" fn ffi_make_annotations(
  title : @ffi.Js,
  description : @ffi.Js,
  documentation : @ffi.Js,
  identifier : @ffi.Js,
  expected : @ffi.Js,
  message : @ffi.Js,
  format : @ffi.Js,
  read_only : @ffi.Js,
  write_only : @ffi.Js,
  message_missing_key : @ffi.Js,
) -> @ffi.Js =
  #| (title, description, documentation, identifier, expected, message, format, readOnly, writeOnly, messageMissingKey) => {
  #|   const a = {};
  #|   if (title !== undefined) a.title = title;
  #|   if (description !== undefined) a.description = description;
  #|   if (documentation !== undefined) a.documentation = documentation;
  #|   if (identifier !== undefined) a.identifier = identifier;
  #|   if (expected !== undefined) a.expected = expected;
  #|   if (message !== undefined) a.message = message;
  #|   if (format !== undefined) a.format = format;
  #|   if (readOnly !== undefined) a.readOnly = readOnly;
  #|   if (writeOnly !== undefined) a.writeOnly = writeOnly;
  #|   if (messageMissingKey !== undefined) a.messageMissingKey = messageMissingKey;
  #|   return a;
  #| }

///|
extern "js" fn ffi_parse_options_obj(
  errors : @ffi.Js,
  on_excess : @ffi.Js,
  disable_checks : @ffi.Js,
  concurrency : @ffi.Js,
  report_input : @ffi.Js,
) -> @ffi.Js =
  #| (errors, onExcessProperty, disableChecks, concurrency, reportInput) => {
  #|   const o = {};
  #|   if (errors !== undefined) o.errors = errors;
  #|   if (onExcessProperty !== undefined) o.onExcessProperty = onExcessProperty;
  #|   if (disableChecks !== undefined) o.disableChecks = disableChecks;
  #|   if (concurrency !== undefined) o.concurrency = concurrency;
  #|   if (reportInput !== undefined) o.reportInput = reportInput;
  #|   return o;
  #| }

///|
extern "js" fn ffi_decoding_default_opts(strategy : @ffi.Js) -> @ffi.Js =
  #| (encodingStrategy) => encodingStrategy === undefined ? undefined : { encodingStrategy }

///|
extern "js" fn ffi_union_mode_opts(mode : @ffi.Js) -> @ffi.Js =
  #| (mode) => mode === undefined ? undefined : { mode }

///|
extern "js" fn ffi_run_filter_issue(flt : @ffi.Js) -> @ffi.Js =
  #| (flt) => flt.run(undefined, undefined, {})

///|
extern "js" fn ffi_obj_has(o : @ffi.Js, name : String) -> Bool =
  #| (o, name) => Object.prototype.hasOwnProperty.call(o, name)

///|
extern "js" fn ffi_result_failure_issue(res : @ffi.Js) -> @ffi.Js =
  #| (res) => res.failure.issue

///|
extern "js" fn ffi_std_issues_list(formatted : @ffi.Js) -> FixedArray[@ffi.Js] =
  #| (f) => f.issues

///|
extern "js" fn ffi_std_issue_message(item : @ffi.Js) -> String =
  #| (item) => item.message

///|
extern "js" fn ffi_std_issue_path(item : @ffi.Js) -> FixedArray[String] =
  #| (item) => (item.path ?? []).map((seg) => typeof seg === "object" && seg !== null && "key" in seg ? String(seg.key) : String(seg))

///|
extern "js" fn ffi_b64url_encode(bytes : Bytes) -> String =
  #| (bytes) => {
  #|   const alpha = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-_";
  #|   let out = "";
  #|   for (let i = 0; i < bytes.length; i += 3) {
  #|     const a = bytes[i], b = i + 1 < bytes.length ? bytes[i + 1] : 0, c = i + 2 < bytes.length ? bytes[i + 2] : 0;
  #|     const n = (a << 16) | (b << 8) | c;
  #|     out += alpha[(n >>> 18) & 63] + alpha[(n >>> 12) & 63] + (i + 1 < bytes.length ? alpha[(n >>> 6) & 63] : "") + (i + 2 < bytes.length ? alpha[n & 63] : "");
  #|   }
  #|   return out;
  #| }

///|
extern "js" fn ffi_b64url_decode_try(s : String) -> @ffi.Js =
  #| (s) => {
  #|   const clean = s.replace(/\s+/g, "");
  #|   if (!/^[A-Za-z0-9\-_]*={0,2}$/.test(clean)) return { ok: false, error: "Invalid base64url" };
  #|   const std = clean.replace(/-/g, "+").replace(/_/g, "/");
  #|   const rem = std.length % 4;
  #|   if (rem === 1) return { ok: false, error: "Invalid base64url" };
  #|   const padded = rem === 0 ? std : std + "=".repeat(4 - rem);
  #|   const map = new Int16Array(128).fill(-1);
  #|   const alpha = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/";
  #|   for (let i = 0; i < 64; i++) map[alpha.charCodeAt(i)] = i;
  #|   const pad = padded.endsWith("==") ? 2 : padded.endsWith("=") ? 1 : 0;
  #|   const out = new Uint8Array(padded.length ? (padded.length / 4) * 3 - pad : 0);
  #|   let o = 0;
  #|   for (let i = 0; i < padded.length; i += 4) {
  #|     const c0 = map[padded.charCodeAt(i)], c1 = map[padded.charCodeAt(i + 1)];
  #|     const c2 = padded[i + 2] === "=" ? 0 : map[padded.charCodeAt(i + 2)];
  #|     const c3 = padded[i + 3] === "=" ? 0 : map[padded.charCodeAt(i + 3)];
  #|     if (c0 < 0 || c1 < 0 || c2 < 0 || c3 < 0) return { ok: false, error: "Invalid base64url" };
  #|     const n = (c0 << 18) | (c1 << 12) | (c2 << 6) | c3;
  #|     out[o++] = (n >>> 16) & 255;
  #|     if (o < out.length) out[o++] = (n >>> 8) & 255;
  #|     if (o < out.length) out[o++] = n & 255;
  #|   }
  #|   return { ok: true, value: out };
  #| }

// ---- Pillar 1-4: declare, Getter, Transformation, AST & Representation ------

///|
#module("effect/Schema")
extern "js" fn ffi_schema_make_from_ast(ast : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/Schema")
extern "js" fn ffi_declare_annotated(
  accepts : (@ffi.Js) -> Bool,
  annotations : @ffi.Js,
) -> @ffi.Js = "declare"

///|
#module("effect/SchemaGetter")
extern "js" fn ffi_sg_passthrough() -> @ffi.Js = "passthrough"

///|
#module("effect/SchemaGetter")
extern "js" fn ffi_sg_transform(f : (@ffi.Js) -> @ffi.Js) -> @ffi.Js = "transform"

///|
#module("effect/SchemaGetter")
extern "js" fn ffi_sg_transform_optional(f : (@ffi.Js) -> @ffi.Js) -> @ffi.Js = "transformOptional"

///|
#module("effect/SchemaGetter")
extern "js" fn ffi_sg_transform_effect(f : (@ffi.Js) -> @ffi.Js) -> @ffi.Js = "transformEffect"

///|
#module("effect/SchemaGetter")
extern "js" fn ffi_sg_transform_optional_effect(
  f : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "transformOptionalEffect"

///|
#module("effect/SchemaGetter")
extern "js" fn ffi_sg_succeed(value : @ffi.Js) -> @ffi.Js = "succeed"

///|
#module("effect/SchemaGetter")
extern "js" fn ffi_sg_omit() -> @ffi.Js = "omit"

///|
#module("effect/SchemaGetter")
extern "js" fn ffi_sg_with_default(eff : @ffi.Js) -> @ffi.Js = "withDefault"

///|
#module("effect/SchemaGetter")
extern "js" fn ffi_sg_compose(g1 : @ffi.Js, g2 : @ffi.Js) -> @ffi.Js = "compose"

///|
#module("effect/SchemaGetter")
extern "js" fn ffi_sg_run(
  getter : @ffi.Js,
  opt : @ffi.Js,
  opts : @ffi.Js,
) -> @ffi.Js = "run"

///|
#module("effect/SchemaTransformation")
extern "js" fn ffi_st_make(options : @ffi.Js) -> @ffi.Js = "makeTransformation"

///|
#module("effect/SchemaTransformation")
extern "js" fn ffi_st_transform_optional(options : @ffi.Js) -> @ffi.Js = "transformOptional"

///|
#module("effect/SchemaTransformation")
extern "js" fn ffi_st_compose(tr1 : @ffi.Js, tr2 : @ffi.Js) -> @ffi.Js = "composeTransformation"

///|
#module("effect/SchemaTransformation")
extern "js" fn ffi_st_to_lower_case() -> @ffi.Js = "toLowerCase"

///|
#module("effect/SchemaTransformation")
extern "js" fn ffi_st_to_upper_case() -> @ffi.Js = "toUpperCase"

///|
#module("effect/SchemaTransformation")
extern "js" fn ffi_st_capitalize() -> @ffi.Js = "capitalize"

///|
#module("effect/SchemaTransformation")
extern "js" fn ffi_st_uncapitalize() -> @ffi.Js = "uncapitalize"

///|
#module("effect/SchemaTransformation")
extern "js" fn ffi_st_snake_to_camel() -> @ffi.Js = "snakeToCamel"

///|
extern "js" fn ffi_st_flip(tr : @ffi.Js) -> @ffi.Js =
  #| (tr) => tr.flip()

///|
#module("effect/SchemaRepresentation")
extern "js" fn ffi_sr_to_representation(ast : @ffi.Js) -> @ffi.Js = "toRepresentation"

///|
#module("effect/SchemaRepresentation")
extern "js" fn ffi_sr_to_json(doc : @ffi.Js) -> @ffi.Js = "toJson"

///|
#module("effect/SchemaRepresentation")
extern "js" fn ffi_sr_from_json(json : @ffi.Js) -> @ffi.Js = "fromJson"

///|
#module("effect/SchemaRepresentation")
extern "js" fn ffi_sr_from_json_schema_doc(doc : @ffi.Js) -> @ffi.Js = "fromJsonSchemaDocument"

///|
extern "js" fn ffi_schema_ast(schema : @ffi.Js) -> @ffi.Js =
  #| (schema) => schema.ast

///|
extern "js" fn ffi_ast_tag(ast : @ffi.Js) -> String =
  #| (ast) => String(ast._tag ?? "")

///|
extern "js" fn ffi_ast_annotations(ast : @ffi.Js) -> @ffi.Js =
  #| (ast) => {
  #|   const ann = ast.annotations;
  #|   if (!ann || typeof ann !== "object") return {};
  #|   const out = {};
  #|   for (const k of Object.keys(ann)) {
  #|     const v = ann[k];
  #|     if (v === null || typeof v === "string" || typeof v === "number" || typeof v === "boolean") {
  #|       out[k] = v;
  #|     }
  #|   }
  #|   return out;
  #| }

///|
extern "js" fn ffi_parse_date_try(s : String) -> @ffi.Js =
  #| (s) => {
  #|   const ms = Date.parse(s);
  #|   if (Number.isNaN(ms)) return { ok: false, error: "Expected a valid ISO/date string" };
  #|   return { ok: true, value: ms };
  #| }

///|
extern "js" fn ffi_date_to_iso(ms : Double) -> @ffi.Js =
  #| (ms) => {
  #|   const d = new Date(ms);
  #|   if (Number.isNaN(d.getTime())) return { ok: false, error: "Expected a valid finite timestamp" };
  #|   return { ok: true, value: d.toISOString() };
  #| }

///|
extern "js" fn ffi_parse_url_try(s : String) -> @ffi.Js =
  #| (s) => {
  #|   try {
  #|     return { ok: true, value: new URL(s).toString() };
  #|   } catch {
  #|     return { ok: false, error: "Expected a valid URL string" };
  #|   }
  #| }

///|
extern "js" fn ffi_is_uint8_array(v : @ffi.Js) -> Bool =
  #| (v) => v instanceof Uint8Array

///|
#module("effect/SchemaRepresentation")
extern "js" fn ffi_sr_make_reviver_filter(
  id : String,
  payload_schema : @ffi.Js,
  revive : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "makeReviverFilter"

///|
extern "js" fn ffi_reviver_payload(input : @ffi.Js) -> @ffi.Js =
  #| (input) => input.payload

///|
extern "js" fn ffi_declare_guarded(
  declare_fn : ((@ffi.Js) -> Bool) -> @ffi.Js,
  pred : (@ffi.Js) -> Bool,
) -> @ffi.Js =
  #| (declareFn, pred) => declareFn((v) => {
  #|   try { return Boolean(pred(v)); } catch { return false; }
  #| })

///|
extern "js" fn ffi_to_representation_try(
  to_rep : (@ffi.Js) -> @ffi.Js,
  to_json : (@ffi.Js) -> @ffi.Js,
  ast : @ffi.Js,
) -> @ffi.Js =
  #| (toRep, toJson, ast) => {
  #|   try {
  #|     return { ok: true, value: toJson(toRep(ast)) };
  #|   } catch (e) {
  #|     return { ok: false, error: (e && typeof e === "object" && "message" in e) ? String(e.message) : String(e) };
  #|   }
  #| }

///|
extern "js" fn ffi_revive_representation_try(
  from_json : (@ffi.Js) -> @ffi.Js,
  from_rep : (@ffi.Js, @ffi.Js) -> @ffi.Js,
  revivers : FixedArray[@ffi.Js],
  doc_js : @ffi.Js,
) -> @ffi.Js =
  #| (fromJson, fromRep, revivers, docJs) => {
  #|   try {
  #|     const doc = fromJson(docJs);
  #|     return { ok: true, value: fromRep(doc, { revivers }) };
  #|   } catch (e) {
  #|     return { ok: false, error: (e && typeof e === "object" && "message" in e) ? String(e.message) : String(e) };
  #|   }
  #| }

///|
extern "js" fn ffi_from_json_schema_try(
  from_js_doc : (@ffi.Js) -> @ffi.Js,
  doc_js : @ffi.Js,
) -> @ffi.Js =
  #| (fromJsDoc, docJs) => {
  #|   try {
  #|     const normalized = (docJs && typeof docJs === "object" && "schema" in docJs && "dialect" in docJs)
  #|       ? docJs
  #|       : { dialect: "draft-2020-12", schema: docJs, definitions: {} };
  #|     return { ok: true, value: fromJsDoc(normalized) };
  #|   } catch (e) {
  #|     return { ok: false, error: (e && typeof e === "object" && "message" in e) ? String(e.message) : String(e) };
  #|   }
  #| }

// ---- Module Constant Accessors & Built-in Schema Functions -----------------

///|
extern "js" fn ffi_module_prop(module_id : String, name : String) -> @ffi.Js =
  #| (moduleId, name) => {
  #|   const cacheKey = Symbol.for("opraying/effect/Schema.moduleCache");
  #|   let cache = globalThis[cacheKey];
  #|   if (!cache) {
  #|     cache = Object.create(null);
  #|     globalThis[cacheKey] = cache;
  #|   }
  #|   let mod = cache[moduleId];
  #|   if (!mod) {
  #|     let req = typeof require === "function" ? require : null;
  #|     if (!req) {
  #|       const proc = globalThis.process;
  #|       const nodeMod = proc && typeof proc.getBuiltinModule === "function"
  #|         ? proc.getBuiltinModule("module")
  #|         : null;
  #|       if (!nodeMod || typeof nodeMod.createRequire !== "function") {
  #|         throw new Error("Cannot resolve module exports for " + moduleId);
  #|       }
  #|       const m = (new Error().stack || "").match(/file:\/\/[^\s)]+/);
  #|       const base = m ? m[0].replace(/:\d+:\d+$/, "") : (proc.cwd() + "/package.json");
  #|       req = nodeMod.createRequire(base);
  #|     }
  #|     mod = req(moduleId);
  #|     cache[moduleId] = mod;
  #|   }
  #|   const val = mod[name];
  #|   if (val === undefined) {
  #|     throw new Error("Missing export " + moduleId + "." + name);
  #|   }
  #|   return val;
  #| }

///|
#module("effect/Schema")
extern "js" fn ffi_link_decoding() -> SchemaLinkOut = "linkDecoding"

///|
#module("effect/Schema")
extern "js" fn ffi_make_class_trusted(
  self_ : @ffi.Js,
  fields : @ffi.Js,
) -> Unknown = "makeClassTrusted"

///|
#module("effect/Schema")
extern "js" fn ffi_with_array_length_constraints(
  self_ : @ffi.Js,
  minimum : @ffi.Js,
  maximum : @ffi.Js,
) -> @ffi.Js = "withArrayLengthConstraints"

///|
extern "js" fn ffi_js_bigint_to_i64(neg_one : @ffi.Js, v : @ffi.Js) -> @ffi.Js =
  #| (negOne, v) => {
  #|   if (typeof v !== "bigint") return { ok: false, error: "Expected a bigint" };
  #|   if (v < -9223372036854775808n || v > 9223372036854775807n) {
  #|     return { ok: false, error: "BigInt out of 64-bit signed integer range" };
  #|   }
  #|   if (typeof negOne === "bigint") {
  #|     return { ok: true, value: negOne < 0n ? BigInt.asIntN(64, v) : BigInt.asUintN(64, v) };
  #|   }
  #|   const u = BigInt.asUintN(64, v);
  #|   return { ok: true, value: { hi: Number((u >> 32n) & 0xffffffffn) | 0, lo: Number(u & 0xffffffffn) | 0 } };
  #| }

///|
extern "js" fn ffi_i64_is_signed_js_bigint(neg_one : @ffi.Js) -> Bool =
  #| (negOne) => typeof negOne === "bigint" && negOne < 0n
