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
pub fn parse_toml(text : String) -> @Schema.Unknown raise EncodingError {
  decode_effect_result(ffi_toml_parse(text))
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
