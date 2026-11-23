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
#module("effect/Schema")
extern "js" fn ffi_is_int() -> @ffi.Js = "isInt"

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
extern "js" fn ffi_encode_unknown_effect(
  schema : @ffi.Js,
) -> (@ffi.Js) -> @ffi.Js = "encodeUnknownEffect"

///|
#module("effect/SchemaTransformation")
extern "js" fn ffi_transform(options : @ffi.Js) -> @ffi.Js = "transform"

///|
extern "js" fn ffi_transform_options(
  decode : (@ffi.Js) -> @ffi.Js,
  encode : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js =
  #| (decode, encode) => ({ decode, encode })

///|
extern "js" fn ffi_object(
  names : FixedArray[String],
  values : FixedArray[@ffi.Js],
) -> @ffi.Js =
  #| (names, values) => Object.fromEntries(names.map((n, i) => [n, values[i]]))

///|
extern "js" fn ffi_field(object : @ffi.Js, name : String) -> @ffi.Js =
  #| (object, name) => object[name]

///|
extern "js" fn ffi_is_undefined(value : @ffi.Js) -> Bool =
  #| (value) => value === undefined

///|
extern "js" fn ffi_is_null(value : @ffi.Js) -> Bool =
  #| (value) => value === null

///|
extern "js" fn ffi_null() -> @ffi.Js =
  #| () => null

///|
extern "js" fn ffi_json_schema_text(document : @ffi.Js) -> String =
  #| (document) => JSON.stringify(document.schema)

///|
extern "js" fn ffi_message(error : @ffi.Js) -> String =
  #| (error) => (error !== null && typeof error === "object" && typeof error.message === "string") ? error.message : String(error)

///|
#module("effect/Schema")
extern "js" fn ffi_is_non_empty() -> @ffi.Js = "isNonEmpty"

///|
#module("effect/Schema")
extern "js" fn ffi_is_min_length(n : Int32) -> @ffi.Js = "isMinLength"

///|
#module("effect/Schema")
extern "js" fn ffi_is_max_length(n : Int32) -> @ffi.Js = "isMaxLength"

///|
#module("effect/Schema")
extern "js" fn ffi_is_trimmed() -> @ffi.Js = "isTrimmed"

///|
#module("effect/Schema")
extern "js" fn ffi_is_pattern(regex : @ffi.Js) -> @ffi.Js = "isPattern"

///|
extern "js" fn ffi_regex(pattern : String) -> @ffi.Js =
  #| (pattern) => new RegExp(pattern)

///|
#module("effect/Schema")
extern "js" fn ffi_is_between(options : @ffi.Js) -> @ffi.Js = "isBetween"

///|
extern "js" fn ffi_between_options(min : Double, max : Double) -> @ffi.Js =
  #| (minimum, maximum) => ({ minimum, maximum })

///|
#module("effect/Schema")
extern "js" fn ffi_is_greater_than(min : Double) -> @ffi.Js = "isGreaterThan"

///|
#module("effect/Schema")
extern "js" fn ffi_make_filter(f : (@ffi.Js) -> @ffi.Js) -> @ffi.Js = "makeFilter"

///|
#module("effect/Schema")
extern "js" fn ffi_tuple(elements : FixedArray[@ffi.Js]) -> @ffi.Js = "Tuple"

///|
#module("effect/Schema")
extern "js" fn ffi_record(key : @ffi.Js, value : @ffi.Js) -> @ffi.Js = "Record"

///|
extern "js" fn ffi_tuple_at(tuple : @ffi.Js, index : Int32) -> @ffi.Js =
  #| (tuple, index) => tuple[index]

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
extern "js" fn ffi_try_sync(thunk : () -> @ffi.Js) -> @ffi.Js =
  #| (thunk) => {
  #|   try { return { ok: true, value: thunk() } }
  #|   catch (e) { return { ok: false, error: (e && typeof e.message === "string") ? e.message : String(e) } }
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
  #|   const check = (x) => {
  #|     if (x === null || typeof x === "boolean" || typeof x === "string") return true;
  #|     if (typeof x === "number") return Number.isFinite(x);
  #|     if (Array.isArray(x)) return x.every(check);
  #|     if (typeof x === "object") {
  #|       const p = Object.getPrototypeOf(x);
  #|       if (p !== Object.prototype && p !== null) return false;
  #|       return Object.values(x).every(check);
  #|     }
  #|     return false;
  #|   };
  #|   return check(v);
  #| }

///|
extern "js" fn ffi_json_pretty(v : @ffi.Js, indent : Int32) -> String =
  #| (v, indent) => JSON.stringify(v, null, indent)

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
  #|   if (clean.length % 4 !== 0 || /[^A-Za-z0-9+/=]/.test(clean)) return { ok: false, error: "Invalid base64" };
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
