///|
fn js_to_json(v : @ffi.Js) -> Json {
  match ffi_json_kind(v) {
    0 => Json::null()
    1 => Json::boolean(true)
    2 => Json::boolean(false)
    3 => Json::number(v.cast())
    4 => Json::string(v.cast())
    5 => {
      let raw : FixedArray[@ffi.Js] = v.cast()
      let out : Array[Json] = Array::makei(raw.length(), fn(i) {
        js_to_json(raw[i])
      })
      Json::array(out)
    }
    _ => {
      let out : Map[String, Json] = Map([])
      for entry in ffi_entries(v) {
        out[ffi_entry_key(entry)] = js_to_json(ffi_entry_val(entry))
      }
      Json::object(out)
    }
  }
}

///|
fn json_to_js(j : Json) -> @ffi.Js {
  match j {
    Null => ffi_null()
    True => @ffi.js(true)
    False => @ffi.js(false)
    Number(n, ..) => @ffi.js(n)
    String(s) => @ffi.js(s)
    Array(xs) => {
      let arr : FixedArray[@ffi.Js] = FixedArray::makei(xs.length(), fn(i) {
        json_to_js(xs[i])
      })
      @ffi.js(arr)
    }
    Object(m) => {
      let obj = @ffi.ffi_obj_new()
      for k, v in m {
        @ffi.ffi_obj_set(obj, k, json_to_js(v))
      }
      obj
    }
  }
}

///|
fn parse_i64_decimal(s : String) -> Int64? {
  let len = s.length()
  if len == 0 {
    return None
  }
  let mut neg = false
  let mut idx = 0
  let first = s.code_unit_at(0)
  if first == '-' {
    neg = true
    idx = 1
  } else if first == '+' {
    idx = 1
  }
  if idx >= len {
    return None
  }
  let limit : UInt64 = if neg {
    9223372036854775808UL
  } else {
    9223372036854775807UL
  }
  let mut acc : UInt64 = 0UL
  while idx < len {
    let ch = s.code_unit_at(idx)
    if ch < '0' || ch > '9' {
      return None
    }
    let digit = (ch.to_int() - '0'.to_int()).to_uint64()
    if acc > (limit - digit) / 10UL {
      return None
    }
    acc = acc * 10UL + digit
    idx += 1
  }
  if neg {
    if acc == 9223372036854775808UL {
      Some(-9223372036854775808L)
    } else {
      Some(-acc.reinterpret_as_int64())
    }
  } else {
    Some(acc.reinterpret_as_int64())
  }
}

///|
/// Convert a JSON-like `@Schema.Unknown` value into MoonBit's native `Json`.
///
/// - **Extension**: MoonBit typed Schema codec / constructor helper in `opraying/effect/Schema`.
pub fn unknown_to_json(v : Unknown) -> Json {
  js_to_json(@ffi.js(v))
}

///|
/// Convert a MoonBit `Json` value into `@Schema.Unknown` (its plain JavaScript representation).
///
/// - **Extension**: MoonBit typed Schema codec / constructor helper in `opraying/effect/Schema`.
pub fn json_to_unknown(j : Json) -> Unknown {
  json_to_js(j).cast()
}

///|
/// Parse a JSON string directly into MoonBit's built-in `Json` value, raising `SchemaError` on invalid JSON.
///
/// - **Extension**: MoonBit typed Schema codec / constructor helper in `opraying/effect/Schema`.
pub fn parse_json(json_text : String) -> Json raise SchemaError {
  let res = ffi_json_parse_try(json_text)
  if ffi_sync_ok(res) {
    js_to_json(ffi_sync_val(res))
  } else {
    raise SchemaError(message=ffi_sync_err(res))
  }
}

///|
/// Serialize a MoonBit `Json` value into a JSON string (compact by default, or indented when `indent` is given).
///
/// - **Extension**: MoonBit typed Schema codec / constructor helper in `opraying/effect/Schema`.
pub fn stringify_json(value : Json, indent? : Int32) -> String {
  match indent {
    None => value.stringify()
    Some(spaces) => ffi_json_pretty(json_to_js(value), spaces)
  }
}

///|
/// Schema for MoonBit's built-in `Json` type (`Null | True | False | Number | String | Array | Object`).
///
/// - **Upstream**: `effect/Schema.Json`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#Json
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L19098
pub fn json() -> Schema[Json, Unknown] {
  let base = unknown().filter(fn(u) {
    if ffi_is_json_wire(@ffi.js(u)) {
      None
    } else {
      Some("Expected a valid JSON value")
    }
  })
  base.transform(fn(u) { js_to_json(@ffi.js(u)) }, fn(j) {
    json_to_js(j).cast()
  })
}

///|
/// Lossless 64-bit signed integer (`Int64`) encoded as a decimal `String` on JSON wires.
/// Uses single-pass fallible decoding (`transform_decode_try`).
///
/// - **Extension**: MoonBit typed Schema codec / constructor helper in `opraying/effect/Schema`.
pub fn int64() -> Schema[Int64, String] {
  string().transform_decode_try(
    s => {
      match parse_i64_decimal(s) {
        Some(v) => v
        None =>
          raise SchemaError(
            message="Expected a valid 64-bit signed integer string",
          )
      }
    },
    fn(n) { @ffi.ffi_to_string(@ffi.ffi_i64_out(n)) },
  )
}

///|
/// Binary `Bytes` encoded as standard Base64 `String` on JSON wires.
/// Uses single-pass fallible decoding (`transform_decode_try`).
///
/// - **Upstream**: `effect/Schema.Uint8ArrayFromBase64`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#Uint8ArrayFromBase64
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L10743
pub fn bytes_base64() -> Schema[Bytes, String] {
  string().transform_decode_try(
    s => {
      let res = ffi_b64_decode_try(s)
      if ffi_sync_ok(res) {
        ffi_sync_val(res).cast()
      } else {
        raise SchemaError(message=ffi_sync_err(res))
      }
    },
    fn(b) { ffi_b64_encode(b) },
  )
}

///|
/// Binary `Bytes` encoded as Base64URL `String` on JSON wires (`Schema.Uint8ArrayFromBase64Url`).
///
/// - **Upstream**: `effect/Schema.Uint8ArrayFromBase64Url`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#Uint8ArrayFromBase64Url
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts
pub fn bytes_base64_url() -> Schema[Bytes, String] {
  string().transform_decode_try(
    s => {
      let res = ffi_b64url_decode_try(s)
      if ffi_sync_ok(res) {
        ffi_sync_val(res).cast()
      } else {
        raise SchemaError(message=ffi_sync_err(res))
      }
    },
    fn(b) { ffi_b64url_encode(b) },
  )
}

///|
/// Binary `Bytes` encoded as lowercase hexadecimal `String` on JSON wires.
/// Uses single-pass fallible decoding (`transform_decode_try`).
///
/// - **Upstream**: `effect/Schema.Uint8ArrayFromHex`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#Uint8ArrayFromHex
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L10806
pub fn bytes_hex() -> Schema[Bytes, String] {
  string().transform_decode_try(
    s => {
      let res = ffi_hex_decode_try(s)
      if ffi_sync_ok(res) {
        ffi_sync_val(res).cast()
      } else {
        raise SchemaError(message=ffi_sync_err(res))
      }
    },
    fn(b) { ffi_hex_encode(b) },
  )
}

///|
/// Fixed-length 4-element tuple on the wire (`[EA, EB, EC, ED]`), `(A, B, C, D)` in MoonBit.
///
/// - **Upstream**: `effect/Schema.Tuple`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#Tuple
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L4296
pub fn[A, EA, B, EB, C, EC, D, ED] tuple4(
  first : Schema[A, EA],
  second : Schema[B, EB],
  third : Schema[C, EC],
  fourth : Schema[D, ED],
) -> Schema[(A, B, C, D), Wire] {
  let raw = ffi_tuple([
    @ffi.js(first),
    @ffi.js(second),
    @ffi.js(third),
    @ffi.js(fourth),
  ])
  let target = ffi_declare(fn(v) { !ffi_is_null(v) && !ffi_is_undefined(v) })
  let tr = ffi_transform(
    ffi_transform_options(
      fn(arr) {
        let a : A = ffi_tuple_at(arr, 0).cast()
        let b : B = ffi_tuple_at(arr, 1).cast()
        let c : C = ffi_tuple_at(arr, 2).cast()
        let d : D = ffi_tuple_at(arr, 3).cast()
        @ffi.js((a, b, c, d))
      },
      fn(quad) {
        let (a, b, c, d) : (A, B, C, D) = quad.cast()
        let out : FixedArray[@ffi.Js] = [
          @ffi.js(a),
          @ffi.js(b),
          @ffi.js(c),
          @ffi.js(d),
        ]
        @ffi.js(out)
      },
    ),
  )
  make(ffi_decode_to(target, tr)(raw))
}

// ---- Synchronous & JSON convenience methods on Schema[T, Enc] ------------------

///|
/// Synchronously validate and decode an unknown input (`Schema.decodeUnknownSync`).
/// Raises `SchemaError` for schema validation failures; programming defects and
/// async-effect schemas propagate as uncaught JS exceptions instead of being
/// disguised as `SchemaError`.
///
/// - **Upstream**: `effect/Schema.decodeUnknownSync`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#decodeUnknownSync
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L1884
pub fn[T, Enc, X] Schema::decode_unknown_sync(
  self : Schema[T, Enc],
  input : X,
  errors? : ParseErrors,
  on_excess_property? : ExcessProperty,
  disable_checks? : Bool,
  report_input? : Bool,
) -> T raise SchemaError {
  let opts = build_parse_options(
    errors,
    on_excess_property,
    disable_checks,
    None,
    report_input,
  )
  let res = ffi_try_sync(ffi_is_schema_error, fn() {
    match opts {
      None => ffi_decode_unknown_sync(@ffi.js(self))(@ffi.js(input))
      Some(o) => ffi_decode_unknown_sync_opts(@ffi.js(self), o)(@ffi.js(input))
    }
  })
  if ffi_sync_ok(res) {
    ffi_sync_val(res).cast()
  } else {
    raise SchemaError(message=ffi_sync_err(res))
  }
}

///|
/// Synchronously decode an `Enc` value (`Schema.decodeSync`).
/// Raises `SchemaError` for schema validation failures; programming defects and
/// async-effect schemas propagate as uncaught JS exceptions instead of being
/// disguised as `SchemaError`.
///
/// - **Upstream**: `effect/Schema.decodeSync`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#decodeSync
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L1908
pub fn[T, Enc] Schema::decode_sync(
  self : Schema[T, Enc],
  input : Enc,
  errors? : ParseErrors,
  on_excess_property? : ExcessProperty,
  disable_checks? : Bool,
  report_input? : Bool,
) -> T raise SchemaError {
  self.decode_unknown_sync(
    input,
    errors?,
    on_excess_property?,
    disable_checks?,
    report_input?,
  )
}

///|
/// Synchronously validate and encode `value` (`Schema.encodeSync`).
///
/// - **Upstream**: `effect/Schema.encodeUnknownSync`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#encodeUnknownSync
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L2288
pub fn[T, Enc] Schema::encode_sync(
  self : Schema[T, Enc],
  value : T,
  errors? : ParseErrors,
  on_excess_property? : ExcessProperty,
  disable_checks? : Bool,
  report_input? : Bool,
) -> Enc raise SchemaError {
  let opts = build_parse_options(
    errors,
    on_excess_property,
    disable_checks,
    None,
    report_input,
  )
  let res = ffi_try_sync(ffi_is_schema_error, fn() {
    match opts {
      None => ffi_encode_unknown_sync(@ffi.js(self))(@ffi.js(value))
      Some(o) => ffi_encode_unknown_sync_opts(@ffi.js(self), o)(@ffi.js(value))
    }
  })
  if ffi_sync_ok(res) {
    ffi_sync_val(res).cast()
  } else {
    raise SchemaError(message=ffi_sync_err(res))
  }
}

///|
/// Decode `input` into `Some(t)` or `None` without raising (`Schema.decodeUnknownOption`).
///
/// - **Upstream**: `effect/Schema.decodeUnknownOption`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#decodeUnknownOption
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L1664
pub fn[T, Enc, X] Schema::decode_option(self : Schema[T, Enc], input : X) -> T? {
  let res = ffi_try_sync(ffi_is_schema_error, fn() {
    ffi_decode_unknown_sync(@ffi.js(self))(@ffi.js(input))
  })
  if ffi_sync_ok(res) {
    Some(ffi_sync_val(res).cast())
  } else {
    None
  }
}

///|
/// Check whether `value` conforms to the decoded side of `self` (`Schema.is`).
///
/// - **Upstream**: `effect/Schema.is`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#is
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L1462
pub fn[T, Enc, X] Schema::is_valid(self : Schema[T, Enc], value : X) -> Bool {
  ffi_is_schema(@ffi.js(self))(@ffi.js(value))
}

///|
/// Decode directly from a JSON text string without wrapping `from_json_string(self)`.
///
/// - **Upstream**: `effect/Schema.fromJsonString`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#fromJsonString
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L9895
pub fn[T, Enc, R] Schema::decode_json(
  self : Schema[T, Enc],
  json_text : String,
  errors? : ParseErrors,
  on_excess_property? : ExcessProperty,
  disable_checks? : Bool,
  concurrency? : @Effect.Concurrency,
  report_input? : Bool,
) -> @Effect.Effect[T, SchemaError, R] {
  from_json_string(self).decode(
    json_text,
    errors?,
    on_excess_property?,
    disable_checks?,
    concurrency?,
    report_input?,
  )
}

///|
/// Encode directly to a JSON text string without wrapping `from_json_string(self)`.
///
/// - **Upstream**: `effect/Schema.fromJsonString`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#fromJsonString
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L9895
pub fn[T, Enc, R] Schema::encode_json(
  self : Schema[T, Enc],
  value : T,
) -> @Effect.Effect[String, SchemaError, R] {
  from_json_string(self).encode(value)
}

///|
/// Synchronously parse and decode a JSON text string.
///
/// - **Extension**: Synchronous JSON text decode helper in `opraying/effect/Schema`.
pub fn[T, Enc] Schema::decode_json_sync(
  self : Schema[T, Enc],
  json_text : String,
  errors? : ParseErrors,
  on_excess_property? : ExcessProperty,
  disable_checks? : Bool,
  report_input? : Bool,
) -> T raise SchemaError {
  from_json_string(self).decode_sync(
    json_text,
    errors?,
    on_excess_property?,
    disable_checks?,
    report_input?,
  )
}

///|
/// Synchronously encode `value` into a JSON text string (with optional `indent`).
///
/// - **Extension**: Synchronous JSON text encode helper in `opraying/effect/Schema`.
pub fn[T, Enc] Schema::encode_json_sync(
  self : Schema[T, Enc],
  value : T,
  indent? : Int32,
) -> String raise SchemaError {
  match indent {
    None => from_json_string(self).encode_sync(value)
    Some(spaces) => {
      let enc = self.encode_sync(value)
      ffi_json_pretty(@ffi.js(enc), spaces)
    }
  }
}

///|
/// Decode directly from a MoonBit `Json` value.
///
/// - **Extension**: Effectful `Json` AST decode helper in `opraying/effect/Schema`.
pub fn[T, Enc, R] Schema::decode_json_value(
  self : Schema[T, Enc],
  value : Json,
  errors? : ParseErrors,
  on_excess_property? : ExcessProperty,
  disable_checks? : Bool,
  concurrency? : @Effect.Concurrency,
  report_input? : Bool,
) -> @Effect.Effect[T, SchemaError, R] {
  self.decode_unknown(
    json_to_js(value),
    errors?,
    on_excess_property?,
    disable_checks?,
    concurrency?,
    report_input?,
  )
}

///|
/// Synchronously decode from a MoonBit `Json` value.
///
/// - **Extension**: Synchronous `Json` AST decode helper in `opraying/effect/Schema`.
pub fn[T, Enc] Schema::decode_json_value_sync(
  self : Schema[T, Enc],
  value : Json,
  errors? : ParseErrors,
  on_excess_property? : ExcessProperty,
  disable_checks? : Bool,
  report_input? : Bool,
) -> T raise SchemaError {
  self.decode_unknown_sync(
    json_to_js(value),
    errors?,
    on_excess_property?,
    disable_checks?,
    report_input?,
  )
}

///|
/// Encode `value` into a MoonBit `Json` value.
///
/// - **Extension**: Effectful `Json` AST encode helper in `opraying/effect/Schema`.
pub fn[T, Enc, R] Schema::encode_json_value(
  self : Schema[T, Enc],
  value : T,
) -> @Effect.Effect[Json, SchemaError, R] {
  self.encode(value).map(fn(enc) { js_to_json(@ffi.js(enc)) })
}

///|
/// Synchronously encode `value` into a MoonBit `Json` value.
///
/// - **Extension**: Synchronous `Json` AST encode helper in `opraying/effect/Schema`.
pub fn[T, Enc] Schema::encode_json_value_sync(
  self : Schema[T, Enc],
  value : T,
) -> Json raise SchemaError {
  let enc = self.encode_sync(value)
  js_to_json(@ffi.js(enc))
}
