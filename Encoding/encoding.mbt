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
let sample_encoding_error : EncodingError = EncodingError(message="")

///|
/// Full-fidelity decoder from a raw upstream `EncodingError` into MoonBit
/// `EncodingError`.
///
/// - **Extension**: MoonBit `suberror` raw error decoder in `opraying/effect/Encoding`.
pub fn EncodingError::from_raw(raw : @Effect.RawError) -> EncodingError {
  let e = @ffi.js(raw)
  if @ffi.ffi_same_proto(e, @ffi.js(sample_encoding_error)) {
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
pub fn parse_sse(chunks : ArrayView[String]) -> Array[SseEvent] {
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

// ---- Tar & Zip Archives (effect/encoding/Tar, effect/encoding/Zip) --------------

///|
/// Encode in-memory `(path, content)` file entries into a USTAR/PAX tar archive.
///
/// - **Extension**: Typed tar archive encoder in `opraying/effect/Encoding`.
pub fn[R] tar_encode_files(
  files : ArrayView[(String, Bytes)],
) -> @Effect.Effect[Bytes, EncodingError, R] {
  let entries : FixedArray[@ffi.Js] = FixedArray::makei(files.length(), fn(i) {
    let (path, content) = files[i]
    let body : @Stream.Stream[Bytes, @Effect.NoError, @Effect.NoEnv] = @Stream.Stream::from_array([
        content,
      ],
    )
    @ffi.js(tar_file_stream(path, content.length().to_double(), body))
  })
  let encoded = ffi_pipe_through_channel(
    ffi_stream_from_iterable(entries),
    @ffi.js(tar_encode()),
  )
  @Effect.Effect::decode_error_raw(
    @Effect.unsafe_from_js(
      @ffi.ffi_map(ffi_stream_run_collect(encoded), fn(chunks) {
        @ffi.js(ffi_concat_bytes(chunks))
      }),
    ),
    EncodingError::from_raw,
  )
}

///|
/// Decode a tar archive into `(path, content)` pairs.
///
/// - **Extension**: Typed tar archive decoder in `opraying/effect/Encoding`.
pub fn[R] tar_decode_files(
  archive : Bytes,
) -> @Effect.Effect[Array[(String, Bytes)], EncodingError, R] {
  let input = ffi_stream_from_iterable(
    FixedArray::from_array([@ffi.js(archive)]),
  )
  let decoded = ffi_pipe_through_channel(input, @ffi.js(tar_decode()))
  let collected = ffi_stream_map_effect(decoded, fn(entry) {
    let path = ffi_archive_entry_path(entry)
    @ffi.ffi_map(ffi_stream_run_collect(ffi_archive_entry_body(entry)), fn(
      chunks,
    ) {
      let pair : (String, Bytes) = (path, ffi_concat_bytes(chunks))
      @ffi.js(pair)
    })
  })
  @Effect.Effect::decode_error_raw(
    @Effect.unsafe_from_js(
      @ffi.ffi_map(ffi_stream_run_collect(collected), fn(items) {
        let fixed = ffi_js_to_fixed(items)
        let out : Array[(String, Bytes)] = []
        for i in 0..<fixed.length() {
          out.push(fixed[i].cast())
        }
        @ffi.js(out)
      }),
    ),
    EncodingError::from_raw,
  )
}

///|
/// Encode in-memory `(path, content)` file entries into a ZIP archive.
///
/// - **Extension**: Typed ZIP archive encoder in `opraying/effect/Encoding`.
pub fn[R] zip_encode_files(
  files : ArrayView[(String, Bytes)],
) -> @Effect.Effect[Bytes, EncodingError, R] {
  let entries : FixedArray[@ffi.Js] = FixedArray::makei(files.length(), fn(i) {
    let (path, content) = files[i]
    let body : @Stream.Stream[Bytes, @Effect.NoError, @Effect.NoEnv] = @Stream.Stream::from_array([
        content,
      ],
    )
    @ffi.js(zip_file_stream(path, body))
  })
  let encoded = ffi_pipe_through_channel(
    ffi_stream_from_iterable(entries),
    @ffi.js(zip_encode()),
  )
  @Effect.Effect::decode_error_raw(
    @Effect.unsafe_from_js(
      @ffi.ffi_map(ffi_stream_run_collect(encoded), fn(chunks) {
        @ffi.js(ffi_concat_bytes(chunks))
      }),
    ),
    EncodingError::from_raw,
  )
}

///|
/// Decode a ZIP archive into `(path, content)` pairs.
///
/// - **Extension**: Typed ZIP archive decoder in `opraying/effect/Encoding`.
pub fn[R] zip_decode_files(
  archive : Bytes,
) -> @Effect.Effect[Array[(String, Bytes)], EncodingError, R] {
  let input = ffi_stream_from_iterable(
    FixedArray::from_array([@ffi.js(archive)]),
  )
  let decoded = ffi_pipe_through_channel(input, @ffi.js(zip_decode()))
  let collected = ffi_stream_map_effect(decoded, fn(entry) {
    let path = ffi_archive_entry_path(entry)
    @ffi.ffi_map(ffi_stream_run_collect(ffi_archive_entry_body(entry)), fn(
      chunks,
    ) {
      let pair : (String, Bytes) = (path, ffi_concat_bytes(chunks))
      @ffi.js(pair)
    })
  })
  @Effect.Effect::decode_error_raw(
    @Effect.unsafe_from_js(
      @ffi.ffi_map(ffi_stream_run_collect(collected), fn(items) {
        let fixed = ffi_js_to_fixed(items)
        let out : Array[(String, Bytes)] = []
        for i in 0..<fixed.length() {
          out.push(fixed[i].cast())
        }
        @ffi.js(out)
      }),
    ),
    EncodingError::from_raw,
  )
}

// ---- XML Event Parser & Encoder (effect/encoding/Xml) ---------------------------

///|
/// Typed XML streaming event produced by `xml_parse` and consumed by `xml_encode`.
#derive(Eq, Debug)
pub(all) enum XmlEvent {
  StartElement(name~ : String, attributes~ : Map[String, String])
  EndElement(name~ : String)
  Text(String)
  Comment(String)
}

///|
pub extend XmlEvent with Eq::{equal, not_equal}

///|
pub extend XmlEvent with Debug::{to_repr}

///|
/// Parse an XML document string into a sequence of typed `XmlEvent` values.
///
/// - **Extension**: Typed XML event parser in `opraying/effect/Encoding`.
pub fn[R] xml_parse(
  xml : String,
) -> @Effect.Effect[Array[XmlEvent], EncodingError, R] {
  let input = ffi_stream_from_iterable(FixedArray::from_array([@ffi.js(xml)]))
  let decoded = ffi_pipe_through_channel(input, @ffi.js(xml_decode_string()))
  @Effect.Effect::decode_error_raw(
    @Effect.unsafe_from_js(
      @ffi.ffi_map(ffi_stream_run_collect(decoded), fn(items) {
        let fixed = ffi_js_to_fixed(items)
        let out : Array[XmlEvent] = []
        for i in 0..<fixed.length() {
          let ev = fixed[i]
          match ffi_xml_event_tag(ev) {
            "StartElement" => {
              let attrs : Map[String, String] = Map([])
              for kv in ffi_xml_event_attrs(ev) {
                attrs[kv[0]] = kv[1]
              }
              out.push(
                StartElement(name=ffi_xml_event_name(ev), attributes=attrs),
              )
            }
            "EndElement" => out.push(EndElement(name=ffi_xml_event_name(ev)))
            "Text" => out.push(Text(ffi_xml_event_text(ev)))
            "Comment" => out.push(Comment(ffi_xml_event_text(ev)))
            _ => ()
          }
        }
        @ffi.js(out)
      }),
    ),
    EncodingError::from_raw,
  )
}

///|
/// Encode a sequence of `XmlEvent` values into an XML document string
/// (`effect/encoding/Xml.encode`).
///
/// - **Upstream**: `effect/encoding/Xml.encode`
pub fn[R] xml_encode(
  events : ArrayView[XmlEvent],
) -> @Effect.Effect[String, EncodingError, R] {
  let raw_events : FixedArray[@ffi.Js] = FixedArray::makei(events.length(), fn(
    i,
  ) {
    match events[i] {
      StartElement(name~, attributes~) => {
        let pairs : Array[@ffi.Js] = []
        for k, v in attributes {
          pairs.push(@ffi.ffi_pair(@ffi.js(k), @ffi.js(v)))
        }
        ffi_xml_make_start(name, FixedArray::from_array(pairs))
      }
      EndElement(name~) => ffi_xml_make_end(name)
      Text(t) => ffi_xml_make_text(t)
      Comment(c) => ffi_xml_make_comment(c)
    }
  })
  let encoded = ffi_pipe_through_channel(
    ffi_stream_from_iterable(raw_events),
    @ffi.js(xml_encode_string()),
  )
  @Effect.Effect::decode_error_raw(
    @Effect.unsafe_from_js(
      @ffi.ffi_map(ffi_stream_run_collect(encoded), fn(chunks) {
        @ffi.js(ffi_join_strings(chunks))
      }),
    ),
    EncodingError::from_raw,
  )
}

// ---- Streaming JSON Array (effect/encoding/JsonArray) ---------------------------

///|
/// Encode a stream of schema-typed elements into JSON array text chunks
/// (`effect/encoding/JsonArray.encode`).
///
/// - **Upstream**: `effect/encoding/JsonArray.encode`
pub fn[T, Enc, E, R] json_array_encode(
  stream : @Stream.Stream[T, E, R],
  schema : @Schema.Schema[T, Enc],
) -> @Stream.Stream[String, EncodingError, R] {
  let factory = @ffi.js(json_array_encode_schema_string(schema))
  let ch = ffi_invoke_channel0(factory)
  let raw = ffi_pipe_through_channel(@ffi.js(stream), ch)
  @Stream.unsafe_from_js(
    @ffi.ffi_stream_map_error(raw, fn(e) {
      @ffi.js(EncodingError::from_raw(e.cast()))
    }),
  )
}

///|
/// Decode a stream of JSON text chunks into schema-typed array elements
/// (`effect/encoding/JsonArray.decode`), optionally targeting a nested array
/// via RFC 6901 `pointer` (e.g. `"/items"`).
///
/// - **Upstream**: `effect/encoding/JsonArray.decode`
pub fn[T, Enc, E, R] json_array_decode(
  chunks : @Stream.Stream[String, E, R],
  schema : @Schema.Schema[T, Enc],
  pointer? : String,
) -> @Stream.Stream[T, EncodingError, R] {
  let factory = @ffi.js(json_array_decode_schema_string(schema))
  let built = ffi_try_make_channel(fn() {
    ffi_invoke_channel_pointer(factory, pointer)
  })
  let ok : Bool = @ffi.ffi_get(built, "ok").cast()
  if !ok {
    let msg : String = @ffi.ffi_get(built, "error").cast()
    return @Stream.Stream::fail(EncodingError(message=msg))
  }
  let ch = @ffi.ffi_get(built, "value")
  let raw = ffi_pipe_through_channel(@ffi.js(chunks), ch)
  @Stream.unsafe_from_js(
    @ffi.ffi_stream_map_error(raw, fn(e) {
      @ffi.js(EncodingError::from_raw(e.cast()))
    }),
  )
}

// ---- Streaming Server-Sent Events (effect/encoding/Sse) -------------------------

///|
/// Encode a stream of `SseEvent` values into Server-Sent Events wire text chunks.
///
/// - **Extension**: Typed streaming SSE encoder in `opraying/effect/Encoding`.
pub fn[E, R] sse_encode_events(
  events : @Stream.Stream[SseEvent, E, R],
) -> @Stream.Stream[String, EncodingError, R] {
  let raw_events = events.map(fn(ev) {
    ffi_sse_make_event(ev.event, ev.data, ev.id)
  })
  let raw = ffi_pipe_through_channel(@ffi.js(raw_events), @ffi.js(sse_encode()))
  @Stream.unsafe_from_js(
    @ffi.ffi_stream_map_error(raw, fn(e) {
      @ffi.js(EncodingError::from_raw(e.cast()))
    }),
  )
}

///|
/// Decode a stream of Server-Sent Events wire text chunks into `SseEvent` values.
///
/// - **Extension**: Typed streaming SSE decoder in `opraying/effect/Encoding`.
pub fn[E, R] sse_decode_events(
  chunks : @Stream.Stream[String, E, R],
) -> @Stream.Stream[SseEvent, EncodingError, R] {
  let raw = ffi_pipe_through_channel(@ffi.js(chunks), @ffi.js(sse_decode()))
  let decoded : @Stream.Stream[@ffi.Js, EncodingError, R] = @Stream.unsafe_from_js(
    @ffi.ffi_stream_map_error(raw, fn(e) {
      @ffi.js(EncodingError::from_raw(e.cast()))
    }),
  )
  decoded.map(fn(ev) {
    SseEvent::{
      event: ffi_sse_ev_name(ev),
      data: ffi_sse_ev_data(ev),
      id: ffi_sse_ev_id(ev),
    }
  })
}

// ---- Binary Schema Wire Codec (effect/encoding/SchemaBinary) --------------------

///|
fn unwrap_binary_bytes_result(res : @ffi.Js) -> Bytes raise EncodingError {
  let ok : Bool = @ffi.ffi_get(res, "ok").cast()
  if ok {
    @ffi.ffi_get(res, "value").cast()
  } else {
    raise EncodingError(message=@ffi.ffi_get(res, "error").cast())
  }
}

///|
/// Encode `value` into compact binary bytes using `SchemaBinary.toCodec(schema)`
/// (`effect/encoding/SchemaBinary.encode`).
///
/// - **Upstream**: `effect/encoding/SchemaBinary.encode`
pub fn[A, I] schema_binary_encode(
  schema : @Schema.Schema[A, I],
  value : A,
) -> Bytes raise EncodingError {
  let codec = @ffi.js(schema_binary_to_codec(schema))
  unwrap_binary_bytes_result(
    ffi_try_codec_call(ffi_schema_encode_sync_fn(codec), @ffi.js(value)),
  )
}

///|
/// Decode compact binary `bytes` into `A` using `SchemaBinary.toCodec(schema)`
/// (`effect/encoding/SchemaBinary.decode`).
///
/// - **Upstream**: `effect/encoding/SchemaBinary.decode`
pub fn[A, I] schema_binary_decode(
  schema : @Schema.Schema[A, I],
  bytes : Bytes,
) -> A raise EncodingError {
  let codec = @ffi.js(schema_binary_to_codec(schema))
  let res = ffi_try_codec_call(ffi_schema_decode_sync_fn(codec), @ffi.js(bytes))
  let ok : Bool = @ffi.ffi_get(res, "ok").cast()
  if ok {
    @ffi.ffi_get(res, "value").cast()
  } else {
    raise EncodingError(message=@ffi.ffi_get(res, "error").cast())
  }
}

///|
/// Compile `schema` into a direct `Schema[A, Bytes]` binary codec
/// (`SchemaBinary.toCodecDirect`).
///
/// - **Upstream**: `effect/encoding/SchemaBinary.toCodecDirect`
pub fn[A, I] schema_binary_to_codec_direct(
  schema : @Schema.Schema[A, I],
) -> @Schema.Schema[A, Bytes] {
  ffi_sb_to_codec_direct(@ffi.js(schema)).cast()
}

///|
/// Compile `schema` into a strict `Schema[A, Bytes]` binary codec that rejects
/// unknown fields (`SchemaBinary.toCodecStrict`).
///
/// - **Upstream**: `effect/encoding/SchemaBinary.toCodecStrict`
pub fn[A, I] schema_binary_to_codec_strict(
  schema : @Schema.Schema[A, I],
) -> @Schema.Schema[A, Bytes] {
  ffi_sb_to_codec_strict(@ffi.js(schema)).cast()
}

///|
/// Encode a runtime `Unknown` value directly into binary bytes using
/// `SchemaBinary.encodeUnknownSync`.
///
/// - **Upstream**: `effect/encoding/SchemaBinary.encodeUnknownSync`
pub fn[A, I] schema_binary_encode_unknown_sync(
  schema : @Schema.Schema[A, I],
  value : @Schema.Unknown,
) -> Bytes raise EncodingError {
  unwrap_binary_bytes_result(
    ffi_try_codec_call(
      ffi_sb_encode_unknown_sync(@ffi.js(schema)),
      @ffi.js(value),
    ),
  )
}

///|
/// Encode a batch of runtime `Unknown` values into concatenated binary frames
/// using `SchemaBinary.encodeManyUnknownSync`.
///
/// - **Upstream**: `effect/encoding/SchemaBinary.encodeManyUnknownSync`
pub fn[A, I] schema_binary_encode_many_unknown_sync(
  schema : @Schema.Schema[A, I],
  values : ArrayView[@Schema.Unknown],
) -> Bytes raise EncodingError {
  let fixed = FixedArray::makei(values.length(), fn(i) { @ffi.js(values[i]) })
  unwrap_binary_bytes_result(
    ffi_try_encode_many_call(
      ffi_sb_encode_many_unknown_sync(@ffi.js(schema)),
      fixed,
    ),
  )
}

///|
/// Construct an `EncodingError` representing a CSV parse/format failure (`effect/encoding/Csv.CsvError`).
///
/// - **Upstream**: `effect/encoding/Csv.CsvError`
pub fn EncodingError::csv(message : String) -> EncodingError {
  EncodingError(message~)
}

///|
/// Construct an `EncodingError` representing a streaming `JsonArray` failure (`effect/encoding/JsonArray.JsonArrayError`).
///
/// - **Upstream**: `effect/encoding/JsonArray.JsonArrayError`
pub fn EncodingError::json_array(message : String) -> EncodingError {
  EncodingError(message~)
}

///|
/// Construct an `EncodingError` representing an NDJSON failure (`effect/encoding/Ndjson.NdjsonError`).
///
/// - **Upstream**: `effect/encoding/Ndjson.NdjsonError`
pub fn EncodingError::ndjson(message : String) -> EncodingError {
  EncodingError(message~)
}

///|
/// Construct an `EncodingError` representing a TAR archive failure (`effect/encoding/Tar.TarError`).
///
/// - **Upstream**: `effect/encoding/Tar.TarError`
pub fn EncodingError::tar(message : String) -> EncodingError {
  EncodingError(message~)
}

///|
/// Construct an `EncodingError` representing an XML failure (`effect/encoding/Xml.XmlError`).
///
/// - **Upstream**: `effect/encoding/Xml.XmlError`
pub fn EncodingError::xml(message : String) -> EncodingError {
  EncodingError(message~)
}

///|
/// Construct an `EncodingError` representing a ZIP archive failure (`effect/encoding/Zip.ZipError`).
///
/// - **Upstream**: `effect/encoding/Zip.ZipError`
pub fn EncodingError::zip(message : String) -> EncodingError {
  EncodingError(message~)
}

///|
/// Construct an `EncodingError` representing an SSE stream failure (`effect/encoding/Sse.SseError`).
///
/// - **Upstream**: `effect/encoding/Sse.SseError`
pub fn EncodingError::sse(message : String) -> EncodingError {
  EncodingError(message~)
}

///|
/// Construct an `EncodingError` representing an oversized SSE event (`effect/encoding/Sse.EventTooLarge`).
///
/// - **Upstream**: `effect/encoding/Sse.EventTooLarge`
pub fn EncodingError::sse_event_too_large(message : String) -> EncodingError {
  EncodingError(message~)
}

///|
/// Format a single `SseEvent` into wire SSE text using `Sse.encoder` (`effect/encoding/Sse.encoder`).
///
/// - **Upstream**: `effect/encoding/Sse.encoder`
pub fn SseEvent::encode_wire(self : SseEvent) -> String {
  ffi_sse_encoder_write_event(self.event, self.data, self.id)
}

///|
/// Format an SSE `retry:` directive frame in milliseconds (`effect/encoding/Sse.Retry`).
///
/// - **Upstream**: `effect/encoding/Sse.Retry`
pub fn sse_encode_retry(retry_millis : Int32) -> String {
  ffi_sse_encoder_write_retry(retry_millis)
}

///|
/// Schema for an encoded SSE `Event` (`effect/encoding/Sse.EventEncoded`).
///
/// - **Upstream**: `effect/encoding/Sse.EventEncoded`
pub fn sse_event_encoded_schema() -> @Schema.Schema[Json, @Schema.Unknown] {
  @Schema.unsafe_from_js(ffi_enc_const("Sse", "EventEncoded"))
}

///|
/// Transformation normalizing raw SSE event fields into a tagged SSE `Event` (`effect/encoding/Sse.transformEvent`).
///
/// - **Upstream**: `effect/encoding/Sse.transformEvent`
pub fn sse_transform_event() -> @Schema.Transformation[
  @Schema.Unknown,
  @Schema.Unknown,
  @Effect.NoEnv,
  @Effect.NoEnv,
] {
  ffi_enc_const("Sse", "transformEvent").cast()
}

///|
/// Binary wire schema for signed 32-bit integers (`effect/encoding/SchemaBinary.int32`).
///
/// - **Upstream**: `effect/encoding/SchemaBinary.int32`
pub fn schema_binary_int32() -> @Schema.Schema[Int32, Int32] {
  @Schema.unsafe_from_js(ffi_enc_const("SchemaBinary", "int32"))
}

///|
/// Binary wire schema for unsigned 32-bit integers (`effect/encoding/SchemaBinary.uint32`).
///
/// - **Upstream**: `effect/encoding/SchemaBinary.uint32`
pub fn schema_binary_uint32() -> @Schema.Schema[Int32, Int32] {
  @Schema.unsafe_from_js(ffi_enc_const("SchemaBinary", "uint32"))
}

///|
/// Binary wire schema for signed 64-bit `BigInt` integers (`effect/encoding/SchemaBinary.int64`).
///
/// - **Upstream**: `effect/encoding/SchemaBinary.int64`
pub fn schema_binary_int64() -> @Schema.Schema[@Schema.Unknown, @Schema.Unknown] {
  @Schema.unsafe_from_js(ffi_enc_const("SchemaBinary", "int64"))
}

///|
/// Binary wire schema for unsigned 64-bit `BigInt` integers (`effect/encoding/SchemaBinary.uint64`).
///
/// - **Upstream**: `effect/encoding/SchemaBinary.uint64`
pub fn schema_binary_uint64() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  @Schema.unsafe_from_js(ffi_enc_const("SchemaBinary", "uint64"))
}
