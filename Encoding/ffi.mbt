///|
#module("effect/encoding/Base64")
extern "js" fn ffi_b64_encode_bytes(data : Bytes) -> String = "encode"

///|
#module("effect/encoding/Base64")
extern "js" fn ffi_b64_encode_str(data : String) -> String = "encode"

///|
#module("effect/encoding/Base64")
extern "js" fn ffi_b64_decode(b64 : String) -> @ffi.Js = "decode"

///|
#module("effect/encoding/Base64")
extern "js" fn ffi_b64_decode_str(b64 : String) -> @ffi.Js = "decodeString"

///|
#module("effect/encoding/Base64Url")
extern "js" fn ffi_b64u_encode_bytes(data : Bytes) -> String = "encode"

///|
#module("effect/encoding/Base64Url")
extern "js" fn ffi_b64u_encode_str(data : String) -> String = "encode"

///|
#module("effect/encoding/Base64Url")
extern "js" fn ffi_b64u_decode(b64 : String) -> @ffi.Js = "decode"

///|
#module("effect/encoding/Base64Url")
extern "js" fn ffi_b64u_decode_str(b64 : String) -> @ffi.Js = "decodeString"

///|
#module("effect/encoding/Hex")
extern "js" fn ffi_hex_encode(data : Bytes) -> String = "encode"

///|
#module("effect/encoding/Hex")
extern "js" fn ffi_hex_decode(hex : String) -> @ffi.Js = "decode"

///|
#module("effect/encoding/Toml")
extern "js" fn ffi_toml_parse(text : String) -> @ffi.Js = "parse"

///|
#module("effect/encoding/Yaml")
extern "js" fn ffi_yaml_parse_raw(text : String) -> @ffi.Js = "parse"

///|
#module("effect/encoding/Ini")
extern "js" fn ffi_ini_parse_raw(text : String) -> @ffi.Js = "parse"

///|
#module("effect/encoding/Json5")
extern "js" fn ffi_json5_parse(text : String) -> @ffi.Js = "parse"

///|
#module("effect/encoding/Jsonc")
extern "js" fn ffi_jsonc_parse(text : String) -> @ffi.Js = "parse"

///|
extern "js" fn ffi_yaml_try_parse(
  parse_fn : (String) -> @ffi.Js,
  text : String,
) -> @ffi.Js =
  #| (parseFn, text) => {
  #|   try { return { ok: true, value: parseFn(text) } }
  #|   catch (e) { return { ok: false, error: (e && typeof e.message === "string") ? e.message : String(e) } }
  #| }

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
#module("effect/Stream")
extern "js" fn ffi_pipe_through_channel(
  stream : @ffi.Js,
  channel : @ffi.Js,
) -> @ffi.Js = "pipeThroughChannelOrFail"

///|
#module("effect/encoding/Ndjson")
extern "js" fn ffi_ndjson_encode_schema_str(schema : @ffi.Js) -> () -> @ffi.Js = "encodeSchemaString"

///|
#module("effect/encoding/Ndjson")
extern "js" fn ffi_ndjson_decode_schema_str(schema : @ffi.Js) -> () -> @ffi.Js = "decodeSchemaString"

///|
#module("effect/encoding/Sse")
extern "js" fn ffi_sse_make_parser(on_event : (@ffi.Js) -> Unit) -> @ffi.Js = "makeParser"

///|
extern "js" fn ffi_sse_feed(parser : @ffi.Js, chunk : String) -> Unit =
  #| (parser, chunk) => { parser.feed(chunk) }

///|
extern "js" fn ffi_sse_ev_name(ev : @ffi.Js) -> String =
  #| (ev) => (typeof ev.event === "string" ? ev.event : String(ev._tag ?? "message"))

///|
extern "js" fn ffi_sse_ev_data(ev : @ffi.Js) -> String =
  #| (ev) => (typeof ev.data === "string" ? ev.data : "")

///|
extern "js" fn ffi_sse_ev_id(ev : @ffi.Js) -> String? =
  #| (ev) => (typeof ev.id === "string" ? ev.id : undefined)

///|
#module("effect/encoding/Csv")
extern "js" fn ffi_csv_encode_str(options : @ffi.Js) -> @ffi.Js = "encodeString"

///|
#module("effect/encoding/Csv")
extern "js" fn ffi_csv_decode_str(options : @ffi.Js) -> @ffi.Js = "decodeString"

///|
#module("effect/encoding/Csv")
extern "js" fn ffi_csv_encode_schema_str(
  schema : @ffi.Js,
) -> (@ffi.Js) -> @ffi.Js = "encodeSchemaString"

///|
#module("effect/encoding/Csv")
extern "js" fn ffi_csv_decode_schema_str(
  schema : @ffi.Js,
) -> (@ffi.Js) -> @ffi.Js = "decodeSchemaString"

///|
extern "js" fn ffi_csv_encode_opts(
  delimiter : String,
  newline : String,
  headers : Bool,
  include_headers : Bool,
) -> @ffi.Js =
  #| (delimiter, newline, headers, includeHeaders) => (
  #|   includeHeaders ? { delimiter, newline, headers } : { delimiter, newline }
  #| )

///|
extern "js" fn ffi_csv_decode_opts(
  delimiter : String,
  headers : Bool,
  ignore_empty_lines : Bool,
) -> @ffi.Js =
  #| (delimiter, headers, ignoreEmptyLines) => ({ delimiter, headers, ignoreEmptyLines })

///|
extern "js" fn ffi_try_make_channel(build : () -> @ffi.Js) -> @ffi.Js =
  #| (build) => {
  #|   try { return { ok: true, value: build() }; }
  #|   catch (e) { return { ok: false, error: (e && typeof e.message === "string") ? e.message : String(e) }; }
  #| }
