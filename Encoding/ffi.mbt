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
  #|   catch (e) {
  #|     let msg;
  #|     if (e && typeof e.message === "string") msg = e.message;
  #|     else {
  #|       try { msg = String(e); }
  #|       catch { msg = Object.prototype.toString.call(e); }
  #|     }
  #|     return { ok: false, error: msg };
  #|   }
  #| }

///|
extern "js" fn ffi_result_is_success(res : @ffi.Js) -> Bool =
  #| (res) => res._tag === "Success"

///|
extern "js" fn ffi_result_ok_val(res : @ffi.Js) -> @ffi.Js =
  #| (res) => res.success

///|
extern "js" fn ffi_result_err_msg(res : @ffi.Js) -> String =
  #| (res) => {
  #|   if (res && res.failure && typeof res.failure.message === "string") return res.failure.message;
  #|   try { return String(res && res.failure); }
  #|   catch { return Object.prototype.toString.call(res && res.failure); }
  #| }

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
  #|   catch (e) {
  #|     let msg;
  #|     if (e && typeof e.message === "string") msg = e.message;
  #|     else {
  #|       try { msg = String(e); }
  #|       catch { msg = Object.prototype.toString.call(e); }
  #|     }
  #|     return { ok: false, error: msg };
  #|   }
  #| }

///|
#module("effect/Stream")
extern "js" fn ffi_stream_from_iterable(items : FixedArray[@ffi.Js]) -> @ffi.Js = "fromIterable"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_run_collect(stream : @ffi.Js) -> @ffi.Js = "runCollect"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_map_effect(
  stream : @ffi.Js,
  f : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "mapEffect"

///|
extern "js" fn ffi_concat_bytes(chunks : @ffi.Js) -> Bytes =
  #| (chunks) => {
  #|   const arr = Array.from(chunks);
  #|   let total = 0;
  #|   for (const c of arr) total += c.length;
  #|   const out = new Uint8Array(total);
  #|   let off = 0;
  #|   for (const c of arr) { out.set(c, off); off += c.length; }
  #|   return out;
  #| }

///|
extern "js" fn ffi_archive_entry_path(entry : @ffi.Js) -> String =
  #| (entry) => String(entry.header.path)

///|
extern "js" fn ffi_archive_entry_body(entry : @ffi.Js) -> @ffi.Js =
  #| (entry) => entry.body

///|
extern "js" fn ffi_js_to_fixed(xs : @ffi.Js) -> FixedArray[@ffi.Js] =
  #| (xs) => Array.from(xs)

///|
extern "js" fn ffi_xml_event_tag(ev : @ffi.Js) -> String =
  #| (ev) => String(ev._tag)

///|
extern "js" fn ffi_xml_event_name(ev : @ffi.Js) -> String =
  #| (ev) => String(ev.name ?? "")

///|
extern "js" fn ffi_xml_event_text(ev : @ffi.Js) -> String =
  #| (ev) => String(ev.text ?? "")

///|
extern "js" fn ffi_xml_event_attrs(
  ev : @ffi.Js,
) -> FixedArray[FixedArray[String]] =
  #| (ev) => ev.attributes ? Object.entries(ev.attributes).map(([k, v]) => [String(k), String(v)]) : []

///|
extern "js" fn ffi_xml_make_start(
  name : String,
  attr_pairs : FixedArray[@ffi.Js],
) -> @ffi.Js =
  #| (name, pairs) => ({ _tag: "StartElement", name, attributes: Object.fromEntries(pairs) })

///|
extern "js" fn ffi_xml_make_end(name : String) -> @ffi.Js =
  #| (name) => ({ _tag: "EndElement", name })

///|
extern "js" fn ffi_xml_make_text(text : String) -> @ffi.Js =
  #| (text) => ({ _tag: "Text", text })

///|
extern "js" fn ffi_xml_make_comment(text : String) -> @ffi.Js =
  #| (text) => ({ _tag: "Comment", text })

///|
extern "js" fn ffi_join_strings(chunks : @ffi.Js) -> String =
  #| (chunks) => Array.from(chunks, String).join("")

///|
extern "js" fn ffi_invoke_channel0(factory : @ffi.Js) -> @ffi.Js =
  #| (fn_) => fn_()

///|
extern "js" fn ffi_invoke_channel_pointer(
  factory : @ffi.Js,
  pointer : String?,
) -> @ffi.Js =
  #| (fn_, pointer) => pointer === undefined ? fn_() : fn_({ pointer })

///|
extern "js" fn ffi_sse_make_event(
  event : String,
  data : String,
  id : String?,
) -> @ffi.Js =
  #| (event, data, id) => id === undefined ? { _tag: "Event", event, data } : { _tag: "Event", event, data, id }

///|
#module("effect/Schema")
extern "js" fn ffi_schema_encode_sync_fn(
  codec : @ffi.Js,
) -> (@ffi.Js) -> @ffi.Js = "encodeSync"

///|
#module("effect/Schema")
extern "js" fn ffi_schema_decode_sync_fn(
  codec : @ffi.Js,
) -> (@ffi.Js) -> @ffi.Js = "decodeSync"

///|
extern "js" fn ffi_try_codec_call(
  codec_fn : (@ffi.Js) -> @ffi.Js,
  input : @ffi.Js,
) -> @ffi.Js =
  #| (fn_, input) => {
  #|   try { return { ok: true, value: fn_(input) }; }
  #|   catch (e) {
  #|     let msg;
  #|     if (e && typeof e.message === "string") msg = e.message;
  #|     else {
  #|       try { msg = String(e); }
  #|       catch { msg = Object.prototype.toString.call(e); }
  #|     }
  #|     return { ok: false, error: msg };
  #|   }
  #| }

///|
#module("effect/encoding/SchemaBinary")
extern "js" fn ffi_sb_to_codec_direct(schema : @ffi.Js) -> @ffi.Js = "toCodecDirect"

///|
#module("effect/encoding/SchemaBinary")
extern "js" fn ffi_sb_to_codec_strict(schema : @ffi.Js) -> @ffi.Js = "toCodecStrict"

///|
#module("effect/encoding/SchemaBinary")
extern "js" fn ffi_sb_encode_unknown_sync(
  schema : @ffi.Js,
) -> (@ffi.Js) -> @ffi.Js = "encodeUnknownSync"

///|
#module("effect/encoding/SchemaBinary")
extern "js" fn ffi_sb_encode_many_unknown_sync(
  schema : @ffi.Js,
) -> (FixedArray[@ffi.Js]) -> @ffi.Js = "encodeManyUnknownSync"

///|
extern "js" fn ffi_try_encode_many_call(
  fn_ : (FixedArray[@ffi.Js]) -> @ffi.Js,
  items : FixedArray[@ffi.Js],
) -> @ffi.Js =
  #| (fn_, items) => {
  #|   try { return { ok: true, value: fn_(items) }; }
  #|   catch (e) {
  #|     let msg;
  #|     if (e && typeof e.message === "string") msg = e.message;
  #|     else { try { msg = String(e); } catch { msg = Object.prototype.toString.call(e); } }
  #|     return { ok: false, error: msg };
  #|   }
  #| }

///|
extern "js" fn ffi_enc_const(
  mod_name : String,
  export_name : String,
) -> @ffi.Js =
  #| (modName, exportName) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   return req("effect/encoding/" + modName)[exportName];
  #| }

///|
extern "js" fn ffi_sse_encoder_write_event(
  event : String,
  data : String,
  id : String?,
) -> String =
  #| (event, data, id) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   return req("effect/encoding/Sse").encoder.write({ _tag: "Event", event, data, id });
  #| }

///|
extern "js" fn ffi_sse_encoder_write_retry(retry_millis : Int32) -> String =
  #| (retryMillis) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   const Sse = req("effect/encoding/Sse");
  #|   const Duration = req("effect/Duration");
  #|   return Sse.encoder.write(new Sse.Retry({ duration: Duration.millis(retryMillis) }));
  #| }
