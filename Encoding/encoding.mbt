///|
#derive(Eq, Debug)
pub(all) suberror EncodingError {
  EncodingError(message~ : String)
}

///|
pub extend EncodingError with Eq::{equal, not_equal}

///|
pub extend EncodingError with Debug::{to_repr}

///|
pub impl Show for EncodingError with fn output(self, logger) {
  let EncodingError(message~) = self
  logger.write_string(message)
}

///|
pub extend EncodingError with Show::{to_string, output}

///|
/// - **Extension**: MoonBit `suberror` / standard trait accessor helper.
pub fn EncodingError::message(self : EncodingError) -> String {
  let EncodingError(message~) = self
  message
}

///|
/// Full-fidelity decoder from a raw upstream `EncodingError` into MoonBit
/// `EncodingError`.
///
/// - **Extension**: MoonBit `suberror` raw error decoder in `opraying/effect/Encoding`.
pub fn EncodingError::from_raw(raw : @Effect.RawError) -> EncodingError {
  let e = @ffi.js(raw)
  if @ffi.ffi_is_mbt_error(e) {
    e.cast()
  } else {
    EncodingError(message=@ffi.ffi_error_message(e))
  }
}

///|
fn[T] decode_effect_result(res : @ffi.Js) -> T raise EncodingError {
  if ffi_result_is_success(res) {
    ffi_result_ok_val(res).cast()
  } else {
    raise EncodingError(message=ffi_result_err_msg(res))
  }
}

// ---- Base64, Base64Url, Hex -----------------------------------------------------

///|
/// - **Upstream**: `effect/encoding/Base64.encode`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/encoding/Base64#encode
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/encoding/Base64.ts#L45
pub fn base64_encode(data : Bytes) -> String {
  ffi_b64_encode_bytes(data)
}

///|
/// - **Upstream**: `effect/encoding/Base64.encode`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/encoding/Base64#encode
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/encoding/Base64.ts#L45
pub fn base64_encode_string(text : String) -> String {
  ffi_b64_encode_str(text)
}

///|
/// - **Upstream**: `effect/encoding/Base64.decode`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/encoding/Base64#decode
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/encoding/Base64.ts#L74
pub fn base64_decode(b64 : String) -> Bytes raise EncodingError {
  decode_effect_result(ffi_b64_decode(b64))
}

///|
/// - **Upstream**: `effect/encoding/Base64.decodeString`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/encoding/Base64#decodeString
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/encoding/Base64.ts#L171
pub fn base64_decode_string(b64 : String) -> String raise EncodingError {
  decode_effect_result(ffi_b64_decode_str(b64))
}

///|
/// - **Upstream**: `effect/encoding/Base64Url.encode`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/encoding/Base64Url#encode
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/encoding/Base64Url.ts#L44
pub fn base64url_encode(data : Bytes) -> String {
  ffi_b64u_encode_bytes(data)
}

///|
/// - **Upstream**: `effect/encoding/Base64Url.encode`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/encoding/Base64Url#encode
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/encoding/Base64Url.ts#L44
pub fn base64url_encode_string(text : String) -> String {
  ffi_b64u_encode_str(text)
}

///|
/// - **Upstream**: `effect/encoding/Base64Url.decode`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/encoding/Base64Url#decode
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/encoding/Base64Url.ts#L101
pub fn base64url_decode(b64 : String) -> Bytes raise EncodingError {
  decode_effect_result(ffi_b64u_decode(b64))
}

///|
/// - **Upstream**: `effect/encoding/Base64Url.decodeString`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/encoding/Base64Url#decodeString
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/encoding/Base64Url.ts#L268
pub fn base64url_decode_string(b64 : String) -> String raise EncodingError {
  decode_effect_result(ffi_b64u_decode_str(b64))
}

///|
/// - **Upstream**: `effect/encoding/Hex.encode`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/encoding/Hex#encode
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/encoding/Hex.ts#L39
pub fn hex_encode(data : Bytes) -> String {
  ffi_hex_encode(data)
}

///|
/// - **Upstream**: `effect/encoding/Hex.decode`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/encoding/Hex#decode
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/encoding/Hex.ts#L189
pub fn hex_decode(hex : String) -> Bytes raise EncodingError {
  decode_effect_result(ffi_hex_decode(hex))
}

// ---- Structured Config Formats (Toml, Yaml) -------------------------------------

///|
fn[T, Enc] decode_unknown_sync_as_encoding_error(
  raw : @Schema.Unknown,
  schema : @Schema.Schema[T, Enc],
) -> T raise EncodingError {
  try schema.decode_unknown_sync(raw) catch {
    @Schema.SchemaError(message~) => raise EncodingError(message~)
  } noraise {
    val => val
  }
}

///|
/// - **Upstream**: `effect/encoding/Toml.parse`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/encoding/Toml#parse
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/encoding/Toml.ts#L577
pub fn parse_toml(text : String) -> @Schema.Unknown raise EncodingError {
  decode_effect_result(ffi_toml_parse(text))
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Encoding`.
pub fn parse_toml_json(text : String) -> Json raise EncodingError {
  @Schema.unknown_to_json(parse_toml(text))
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Encoding`.
pub fn[T, Enc] decode_toml_sync(
  text : String,
  schema : @Schema.Schema[T, Enc],
) -> T raise EncodingError {
  decode_unknown_sync_as_encoding_error(parse_toml(text), schema)
}

///|
/// - **Upstream**: `effect/encoding/Toml.parse`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/encoding/Toml#parse
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/encoding/Toml.ts#L577
pub fn[T, Enc, R] decode_toml(
  text : String,
  schema : @Schema.Schema[T, Enc],
) -> @Effect.Effect[T, Error, R] {
  try parse_toml(text) catch {
    e => {
      let err : Error = e
      @Effect.fail(err)
    }
  } noraise {
    raw => schema.decode_unknown(raw).widen()
  }
}

///|
/// - **Upstream**: `effect/encoding/Yaml.parse`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/encoding/Yaml#parse
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/encoding/Yaml.ts#L718
pub fn parse_yaml(text : String) -> @Schema.Unknown raise EncodingError {
  let r = ffi_yaml_try_parse(ffi_yaml_parse_raw, text)
  let ok : Bool = @ffi.ffi_get(r, "ok").cast()
  if ok {
    @ffi.ffi_get(r, "value").cast()
  } else {
    let msg : String = @ffi.ffi_get(r, "error").cast()
    raise EncodingError(message=msg)
  }
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Encoding`.
pub fn parse_yaml_json(text : String) -> Json raise EncodingError {
  @Schema.unknown_to_json(parse_yaml(text))
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Encoding`.
pub fn[T, Enc] decode_yaml_sync(
  text : String,
  schema : @Schema.Schema[T, Enc],
) -> T raise EncodingError {
  decode_unknown_sync_as_encoding_error(parse_yaml(text), schema)
}

///|
/// - **Upstream**: `effect/encoding/Yaml.parse`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/encoding/Yaml#parse
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/encoding/Yaml.ts#L718
pub fn[T, Enc, R] decode_yaml(
  text : String,
  schema : @Schema.Schema[T, Enc],
) -> @Effect.Effect[T, Error, R] {
  try parse_yaml(text) catch {
    e => {
      let err : Error = e
      @Effect.fail(err)
    }
  } noraise {
    raw => schema.decode_unknown(raw).widen()
  }
}

///|
/// - **Upstream**: `effect/encoding/Ini.parse`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/encoding/Ini#parse
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/encoding/Ini.ts#L99
pub fn parse_ini(text : String) -> @Schema.Unknown raise EncodingError {
  let r = ffi_yaml_try_parse(ffi_ini_parse_raw, text)
  let ok : Bool = @ffi.ffi_get(r, "ok").cast()
  if ok {
    @ffi.ffi_get(r, "value").cast()
  } else {
    let msg : String = @ffi.ffi_get(r, "error").cast()
    raise EncodingError(message=msg)
  }
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Encoding`.
pub fn parse_ini_json(text : String) -> Json raise EncodingError {
  @Schema.unknown_to_json(parse_ini(text))
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Encoding`.
pub fn[T, Enc] decode_ini_sync(
  text : String,
  schema : @Schema.Schema[T, Enc],
) -> T raise EncodingError {
  decode_unknown_sync_as_encoding_error(parse_ini(text), schema)
}

///|
/// - **Upstream**: `effect/encoding/Ini.parse`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/encoding/Ini#parse
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/encoding/Ini.ts#L99
pub fn[T, Enc, R] decode_ini(
  text : String,
  schema : @Schema.Schema[T, Enc],
) -> @Effect.Effect[T, Error, R] {
  try parse_ini(text) catch {
    e => {
      let err : Error = e
      @Effect.fail(err)
    }
  } noraise {
    raw => schema.decode_unknown(raw).widen()
  }
}

///|
/// - **Upstream**: `effect/encoding/Json5.parse`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/encoding/Json5#parse
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/encoding/Json5.ts#L46
pub fn parse_json5(text : String) -> @Schema.Unknown raise EncodingError {
  decode_effect_result(ffi_json5_parse(text))
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Encoding`.
pub fn parse_json5_json(text : String) -> Json raise EncodingError {
  @Schema.unknown_to_json(parse_json5(text))
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Encoding`.
pub fn[T, Enc] decode_json5_sync(
  text : String,
  schema : @Schema.Schema[T, Enc],
) -> T raise EncodingError {
  decode_unknown_sync_as_encoding_error(parse_json5(text), schema)
}

///|
/// - **Upstream**: `effect/encoding/Json5.parse`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/encoding/Json5#parse
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/encoding/Json5.ts#L46
pub fn[T, Enc, R] decode_json5(
  text : String,
  schema : @Schema.Schema[T, Enc],
) -> @Effect.Effect[T, Error, R] {
  try parse_json5(text) catch {
    e => {
      let err : Error = e
      @Effect.fail(err)
    }
  } noraise {
    raw => schema.decode_unknown(raw).widen()
  }
}

///|
/// - **Upstream**: `effect/encoding/Jsonc.parse`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/encoding/Jsonc#parse
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/encoding/Jsonc.ts#L113
pub fn parse_jsonc(text : String) -> @Schema.Unknown raise EncodingError {
  decode_effect_result(ffi_jsonc_parse(text))
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Encoding`.
pub fn parse_jsonc_json(text : String) -> Json raise EncodingError {
  @Schema.unknown_to_json(parse_jsonc(text))
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Encoding`.
pub fn[T, Enc] decode_jsonc_sync(
  text : String,
  schema : @Schema.Schema[T, Enc],
) -> T raise EncodingError {
  decode_unknown_sync_as_encoding_error(parse_jsonc(text), schema)
}

///|
/// - **Upstream**: `effect/encoding/Jsonc.parse`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/encoding/Jsonc#parse
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/encoding/Jsonc.ts#L113
pub fn[T, Enc, R] decode_jsonc(
  text : String,
  schema : @Schema.Schema[T, Enc],
) -> @Effect.Effect[T, Error, R] {
  try parse_jsonc(text) catch {
    e => {
      let err : Error = e
      @Effect.fail(err)
    }
  } noraise {
    raw => schema.decode_unknown(raw).widen()
  }
}

// ---- Streaming Formats (Ndjson, Sse) --------------------------------------------

///|
/// - **Upstream**: `effect/encoding/Ndjson.encodeSchemaString`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/encoding/Ndjson#encodeSchemaString
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/encoding/Ndjson.ts#L183
pub fn[T, Enc, E, R] ndjson_encode(
  stream : @Stream.Stream[T, E, R],
  schema : @Schema.Schema[T, Enc],
) -> @Stream.Stream[String, Error, R] {
  let ch = ffi_ndjson_encode_schema_str(@ffi.js(schema))()
  let raw = ffi_pipe_through_channel(@ffi.js(stream), ch)
  @Stream.unsafe_from_js(
    @ffi.ffi_stream_map_error(raw, fn(e) {
      let err : Error = EncodingError(message=@ffi.ffi_error_message(e))
      @ffi.js(err)
    }),
  )
}

///|
/// - **Upstream**: `effect/encoding/Ndjson.decodeSchemaString`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/encoding/Ndjson#decodeSchemaString
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/encoding/Ndjson.ts#L467
pub fn[T, Enc, E, R] ndjson_decode(
  lines : @Stream.Stream[String, E, R],
  schema : @Schema.Schema[T, Enc],
) -> @Stream.Stream[T, Error, R] {
  let ch = ffi_ndjson_decode_schema_str(@ffi.js(schema))()
  let raw = ffi_pipe_through_channel(@ffi.js(lines), ch)
  @Stream.unsafe_from_js(
    @ffi.ffi_stream_map_error(raw, fn(e) {
      let err : Error = EncodingError(message=@ffi.ffi_error_message(e))
      @ffi.js(err)
    }),
  )
}

///|
#derive(Eq, Debug)
pub(all) struct SseEvent {
  event : String
  data : String
  id : String?
}

///|
pub extend SseEvent with Eq::{equal, not_equal}

///|
pub extend SseEvent with Debug::{to_repr}

///|
/// Parse one or more Server-Sent Event chunks synchronously (`Sse.makeParser`).
///
/// - **Upstream**: `effect/encoding/Sse.makeParser`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/encoding/Sse#makeParser
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/encoding/Sse.ts#L279
pub fn parse_sse(chunks : Array[String]) -> Array[SseEvent] {
  let out : Array[SseEvent] = []
  let parser = ffi_sse_make_parser(fn(ev) {
    out.push(SseEvent::{
      event: ffi_sse_ev_name(ev),
      data: ffi_sse_ev_data(ev),
      id: ffi_sse_ev_id(ev),
    })
  })
  for chunk in chunks {
    ffi_sse_feed(parser, chunk)
  }
  out
}

// ---- CSV Streaming Codecs (effect/encoding/Csv) ---------------------------------

///|
fn[Out, R] pipe_csv_channel(
  stream_js : @ffi.Js,
  build_channel : () -> @ffi.Js,
) -> @Stream.Stream[Out, Error, R] {
  let built = ffi_try_make_channel(build_channel)
  let ok : Bool = @ffi.ffi_get(built, "ok").cast()
  if !ok {
    let msg : String = @ffi.ffi_get(built, "error").cast()
    let err : Error = EncodingError(message=msg)
    return @Stream.Stream::fail(err)
  }
  let ch = @ffi.ffi_get(built, "value")
  let raw = ffi_pipe_through_channel(stream_js, ch)
  @Stream.unsafe_from_js(
    @ffi.ffi_stream_map_error(raw, fn(e) {
      let err : Error = EncodingError(message=@ffi.ffi_error_message(e))
      @ffi.js(err)
    }),
  )
}

///|
/// Encode a stream of string cell rows into RFC 4180 CSV text chunks (`Csv.encodeString`).
///
/// - **Upstream**: `effect/encoding/Csv.encodeString`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/encoding/Csv#encodeString
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/encoding/Csv.ts#L1015
pub fn[E, R] csv_encode_rows(
  rows : @Stream.Stream[Array[String], E, R],
  delimiter~ : String = ",",
  newline~ : String = "\n",
) -> @Stream.Stream[String, Error, R] {
  let fixed_rows = rows.map(fn(row) { FixedArray::from_array(row) })
  pipe_csv_channel(@ffi.js(fixed_rows), fn() {
    ffi_csv_encode_str(ffi_csv_encode_opts(delimiter, newline, false, false))
  })
}

///|
/// Decode a stream of CSV text chunks into rows of string cells (`Csv.decodeString`).
///
/// - **Upstream**: `effect/encoding/Csv.decodeString`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/encoding/Csv#decodeString
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/encoding/Csv.ts#L517
pub fn[E, R] csv_decode_rows(
  chunks : @Stream.Stream[String, E, R],
  delimiter~ : String = ",",
  ignore_empty_lines~ : Bool = false,
) -> @Stream.Stream[Array[String], Error, R] {
  let raw : @Stream.Stream[FixedArray[String], Error, R] = pipe_csv_channel(
    @ffi.js(chunks),
    fn() {
      ffi_csv_decode_str(
        ffi_csv_decode_opts(delimiter, false, ignore_empty_lines),
      )
    },
  )
  raw.map(fn(row) { Array::from_fixed_array(row) })
}

///|
/// Encode a stream of schema-typed records into CSV text chunks (`Csv.encodeSchemaString`).
///
/// - **Upstream**: `effect/encoding/Csv.encodeSchemaString`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/encoding/Csv#encodeSchemaString
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/encoding/Csv.ts#L1290
pub fn[T, Enc, E, R] csv_encode_schema(
  records : @Stream.Stream[T, E, R],
  schema : @Schema.Schema[T, Enc],
  headers~ : Bool = true,
  delimiter~ : String = ",",
  newline~ : String = "\n",
) -> @Stream.Stream[String, Error, R] {
  pipe_csv_channel(@ffi.js(records), fn() {
    ffi_csv_encode_schema_str(@ffi.js(schema))(
      ffi_csv_encode_opts(delimiter, newline, headers, true),
    )
  })
}

///|
/// Decode a stream of CSV text chunks into schema-typed records (`Csv.decodeSchemaString`).
///
/// - **Upstream**: `effect/encoding/Csv.decodeSchemaString`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/encoding/Csv#decodeSchemaString
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/encoding/Csv.ts#L877
pub fn[T, Enc, E, R] csv_decode_schema(
  chunks : @Stream.Stream[String, E, R],
  schema : @Schema.Schema[T, Enc],
  headers~ : Bool = true,
  delimiter~ : String = ",",
  ignore_empty_lines~ : Bool = false,
) -> @Stream.Stream[T, Error, R] {
  pipe_csv_channel(@ffi.js(chunks), fn() {
    ffi_csv_decode_schema_str(@ffi.js(schema))(
      ffi_csv_decode_opts(delimiter, headers, ignore_empty_lines),
    )
  })
}
