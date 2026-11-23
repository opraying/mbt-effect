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
pub fn EncodingError::message(self : EncodingError) -> String {
  let EncodingError(message~) = self
  message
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
pub fn base64_encode(data : Bytes) -> String {
  ffi_b64_encode_bytes(data)
}

///|
pub fn base64_encode_string(text : String) -> String {
  ffi_b64_encode_str(text)
}

///|
pub fn base64_decode(b64 : String) -> Bytes raise EncodingError {
  decode_effect_result(ffi_b64_decode(b64))
}

///|
pub fn base64_decode_string(b64 : String) -> String raise EncodingError {
  decode_effect_result(ffi_b64_decode_str(b64))
}

///|
pub fn base64url_encode(data : Bytes) -> String {
  ffi_b64u_encode_bytes(data)
}

///|
pub fn base64url_encode_string(text : String) -> String {
  ffi_b64u_encode_str(text)
}

///|
pub fn base64url_decode(b64 : String) -> Bytes raise EncodingError {
  decode_effect_result(ffi_b64u_decode(b64))
}

///|
pub fn base64url_decode_string(b64 : String) -> String raise EncodingError {
  decode_effect_result(ffi_b64u_decode_str(b64))
}

///|
pub fn hex_encode(data : Bytes) -> String {
  ffi_hex_encode(data)
}

///|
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
pub fn parse_toml(text : String) -> @Schema.Unknown raise EncodingError {
  decode_effect_result(ffi_toml_parse(text))
}

///|
pub fn parse_toml_json(text : String) -> Json raise EncodingError {
  @Schema.unknown_to_json(parse_toml(text))
}

///|
pub fn[T, Enc] decode_toml_sync(
  text : String,
  schema : @Schema.Schema[T, Enc],
) -> T raise EncodingError {
  decode_unknown_sync_as_encoding_error(parse_toml(text), schema)
}

///|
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
pub fn parse_yaml_json(text : String) -> Json raise EncodingError {
  @Schema.unknown_to_json(parse_yaml(text))
}

///|
pub fn[T, Enc] decode_yaml_sync(
  text : String,
  schema : @Schema.Schema[T, Enc],
) -> T raise EncodingError {
  decode_unknown_sync_as_encoding_error(parse_yaml(text), schema)
}

///|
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
pub fn parse_ini_json(text : String) -> Json raise EncodingError {
  @Schema.unknown_to_json(parse_ini(text))
}

///|
pub fn[T, Enc] decode_ini_sync(
  text : String,
  schema : @Schema.Schema[T, Enc],
) -> T raise EncodingError {
  decode_unknown_sync_as_encoding_error(parse_ini(text), schema)
}

///|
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
pub fn parse_json5(text : String) -> @Schema.Unknown raise EncodingError {
  decode_effect_result(ffi_json5_parse(text))
}

///|
pub fn parse_json5_json(text : String) -> Json raise EncodingError {
  @Schema.unknown_to_json(parse_json5(text))
}

///|
pub fn[T, Enc] decode_json5_sync(
  text : String,
  schema : @Schema.Schema[T, Enc],
) -> T raise EncodingError {
  decode_unknown_sync_as_encoding_error(parse_json5(text), schema)
}

///|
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
pub fn parse_jsonc(text : String) -> @Schema.Unknown raise EncodingError {
  decode_effect_result(ffi_jsonc_parse(text))
}

///|
pub fn parse_jsonc_json(text : String) -> Json raise EncodingError {
  @Schema.unknown_to_json(parse_jsonc(text))
}

///|
pub fn[T, Enc] decode_jsonc_sync(
  text : String,
  schema : @Schema.Schema[T, Enc],
) -> T raise EncodingError {
  decode_unknown_sync_as_encoding_error(parse_jsonc(text), schema)
}

///|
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
