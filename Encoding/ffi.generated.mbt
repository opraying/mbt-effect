// Generated FFI declarations by scripts/gen-effect.mjs for Encoding. Do not edit.

///|
#module("effect/encoding/Base64")
extern "js" fn ffi_base64_encode_unpadded(input : String) -> String = "encodeUnpadded"

///|
#module("effect/encoding/Base64")
extern "js" fn ffi_base64_decode_lenient(str : String) -> @ffi.Js = "decodeLenient"

///|
#module("effect/encoding/Base64Url")
extern "js" fn ffi_base64_url_encode_padded(input : String) -> String = "encodePadded"

///|
#module("effect/encoding/Csv")
extern "js" fn ffi_csv_is_csv_error(u : @ffi.Js) -> Bool = "isCsvError"

///|
#module("effect/encoding/Csv")
extern "js" fn ffi_csv_decode(options : CsvOptions) -> Channel = "decode"

///|
#module("effect/encoding/Csv")
extern "js" fn ffi_csv_decode_schema_2(schema : @ffi.Js) -> CsvDecodeSchemaOut = "decodeSchema"

///|
#module("effect/encoding/Csv")
extern "js" fn ffi_csv_encode(options : CsvOptions) -> Channel = "encode"

///|
#module("effect/encoding/Csv")
extern "js" fn ffi_csv_encode_schema_2(schema : @ffi.Js) -> CsvEncodeSchemaOut = "encodeSchema"

///|
#module("effect/encoding/Hex")
extern "js" fn ffi_hex_random(length : Int32) -> String = "random"

///|
#module("effect/encoding/Hex")
extern "js" fn ffi_hex_decode_string(str : String) -> @ffi.Js = "decodeString"

///|
#module("effect/encoding/JsonArray")
extern "js" fn ffi_json_array_is_json_array_error(u : @ffi.Js) -> Bool = "isJsonArrayError"

///|
extern "js" fn ffi_opts_json_array_options(
  pointer : @ffi.Js,
  max_depth : @ffi.Js,
  max_element_size : @ffi.Js,
) -> @ffi.Js =
  #| (pointer, maxDepth, maxElementSize) => {
  #|   const _o = {};
  #|   if (pointer !== undefined) _o["pointer"] = pointer;
  #|   if (maxDepth !== undefined) _o["maxDepth"] = maxDepth;
  #|   if (maxElementSize !== undefined) _o["maxElementSize"] = maxElementSize;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/encoding/JsonArray")
extern "js" fn ffi_json_array_decode_string(options : @ffi.Js) -> Channel = "decodeString"

///|
extern "js" fn ffi_opts_json_array_options_2(
  pointer : @ffi.Js,
  max_depth : @ffi.Js,
  max_element_size : @ffi.Js,
) -> @ffi.Js =
  #| (pointer, maxDepth, maxElementSize) => {
  #|   const _o = {};
  #|   if (pointer !== undefined) _o["pointer"] = pointer;
  #|   if (maxDepth !== undefined) _o["maxDepth"] = maxDepth;
  #|   if (maxElementSize !== undefined) _o["maxElementSize"] = maxElementSize;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/encoding/JsonArray")
extern "js" fn ffi_json_array_decode(options : @ffi.Js) -> Channel = "decode"

///|
#module("effect/encoding/JsonArray")
extern "js" fn ffi_json_array_decode_schema_string(
  schema : @ffi.Js,
) -> JsonArrayDecodeSchemaStringOut = "decodeSchemaString"

///|
#module("effect/encoding/JsonArray")
extern "js" fn ffi_json_array_decode_schema(
  schema : @ffi.Js,
) -> JsonArrayDecodeSchemaOut = "decodeSchema"

///|
#module("effect/encoding/JsonArray")
extern "js" fn ffi_json_array_encode_string() -> Channel = "encodeString"

///|
#module("effect/encoding/JsonArray")
extern "js" fn ffi_json_array_encode() -> Channel = "encode"

///|
#module("effect/encoding/JsonArray")
extern "js" fn ffi_json_array_encode_schema_string(
  schema : @ffi.Js,
) -> JsonArrayEncodeSchemaStringOut = "encodeSchemaString"

///|
#module("effect/encoding/JsonArray")
extern "js" fn ffi_json_array_encode_schema(
  schema : @ffi.Js,
) -> JsonArrayEncodeSchemaOut = "encodeSchema"

///|
#module("effect/encoding/Ndjson")
extern "js" fn ffi_ndjson_is_ndjson_error(u : @ffi.Js) -> Bool = "isNdjsonError"

///|
#module("effect/encoding/Ndjson")
extern "js" fn ffi_ndjson_encode_string() -> Channel = "encodeString"

///|
#module("effect/encoding/Ndjson")
extern "js" fn ffi_ndjson_encode_2() -> Channel = "encode"

///|
#module("effect/encoding/Ndjson")
extern "js" fn ffi_ndjson_encode_schema(
  schema : @ffi.Js,
) -> NdjsonEncodeSchemaOut = "encodeSchema"

///|
extern "js" fn ffi_opts_ndjson_options(ignore_empty_lines : @ffi.Js) -> @ffi.Js =
  #| (ignoreEmptyLines) => {
  #|   const _o = {};
  #|   if (ignoreEmptyLines !== undefined) _o["ignoreEmptyLines"] = ignoreEmptyLines;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/encoding/Ndjson")
extern "js" fn ffi_ndjson_decode_string(options : @ffi.Js) -> Channel = "decodeString"

///|
extern "js" fn ffi_opts_ndjson_options_2(
  ignore_empty_lines : @ffi.Js,
  max_line_bytes : @ffi.Js,
) -> @ffi.Js =
  #| (ignoreEmptyLines, maxLineBytes) => {
  #|   const _o = {};
  #|   if (ignoreEmptyLines !== undefined) _o["ignoreEmptyLines"] = ignoreEmptyLines;
  #|   if (maxLineBytes !== undefined) _o["maxLineBytes"] = maxLineBytes;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/encoding/Ndjson")
extern "js" fn ffi_ndjson_decode_2(options : @ffi.Js) -> Channel = "decode"

///|
#module("effect/encoding/Ndjson")
extern "js" fn ffi_ndjson_decode_schema(
  schema : @ffi.Js,
) -> NdjsonDecodeSchemaOut = "decodeSchema"

///|
extern "js" fn ffi_opts_ndjson_options_3(
  ignore_empty_lines : @ffi.Js,
  max_line_bytes : @ffi.Js,
) -> @ffi.Js =
  #| (ignoreEmptyLines, maxLineBytes) => {
  #|   const _o = {};
  #|   if (ignoreEmptyLines !== undefined) _o["ignoreEmptyLines"] = ignoreEmptyLines;
  #|   if (maxLineBytes !== undefined) _o["maxLineBytes"] = maxLineBytes;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/encoding/Ndjson")
extern "js" fn ffi_channel_duplex(
  self_ : Channel,
  options : @ffi.Js,
) -> Channel = "duplex"

///|
extern "js" fn ffi_opts_ndjson_options_4(
  ignore_empty_lines : @ffi.Js,
) -> @ffi.Js =
  #| (ignoreEmptyLines) => {
  #|   const _o = {};
  #|   if (ignoreEmptyLines !== undefined) _o["ignoreEmptyLines"] = ignoreEmptyLines;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/encoding/Ndjson")
extern "js" fn ffi_channel_duplex_string(
  self_ : Channel,
  options : @ffi.Js,
) -> Channel = "duplexString"

///|
#module("effect/encoding/Ndjson")
extern "js" fn ffi_channel_duplex_schema(
  self_ : Channel,
  options : @ffi.Js,
) -> Channel = "duplexSchema"

///|
#module("effect/encoding/Ndjson")
extern "js" fn ffi_channel_duplex_schema_string(
  self_ : Channel,
  options : @ffi.Js,
) -> Channel = "duplexSchemaString"

///|
extern "js" fn ffi_opts_schema_binary_options(fingerprint : @ffi.Js) -> @ffi.Js =
  #| (fingerprint) => {
  #|   const _o = {};
  #|   if (fingerprint !== undefined) _o["fingerprint"] = fingerprint;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/encoding/SchemaBinary")
extern "js" fn ffi_schema_binary_to_codec(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> ToCodec = "toCodec"

///|
#module("effect/encoding/SchemaBinary")
extern "js" fn ffi_schema_binary_parser(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> Parser = "parser"

///|
#module("effect/encoding/SchemaBinary")
extern "js" fn ffi_schema_binary_encoder(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> Encoder = "encoder"

///|
#module("effect/encoding/SchemaBinary")
extern "js" fn ffi_schema_binary_encode(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> SchemaBinaryEncodeOut = "encode"

///|
#module("effect/encoding/SchemaBinary")
extern "js" fn ffi_schema_binary_decode(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> SchemaBinaryDecodeOut = "decode"

///|
#module("effect/encoding/SchemaBinary")
extern "js" fn ffi_schema_binary_duplex(
  self_ : Channel,
  options : @ffi.Js,
) -> Channel = "duplex"

///|
#module("effect/encoding/SchemaBinary")
extern "js" fn ffi_schema_binary_field_id(id : Int32) -> SchemaBinaryFieldIdOut = "fieldId"

///|
extern "js" fn ffi_opts_sse_options(
  max_event_size : @ffi.Js,
  dispatch_empty_named_events : @ffi.Js,
) -> @ffi.Js =
  #| (maxEventSize, dispatchEmptyNamedEvents) => {
  #|   const _o = {};
  #|   if (maxEventSize !== undefined) _o["maxEventSize"] = maxEventSize;
  #|   if (dispatchEmptyNamedEvents !== undefined) _o["dispatchEmptyNamedEvents"] = dispatchEmptyNamedEvents;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/encoding/Sse")
extern "js" fn ffi_sse_decode(options : @ffi.Js) -> Channel = "decode"

///|
extern "js" fn ffi_opts_sse_options_2(
  max_event_size : @ffi.Js,
  dispatch_empty_named_events : @ffi.Js,
) -> @ffi.Js =
  #| (maxEventSize, dispatchEmptyNamedEvents) => {
  #|   const _o = {};
  #|   if (maxEventSize !== undefined) _o["maxEventSize"] = maxEventSize;
  #|   if (dispatchEmptyNamedEvents !== undefined) _o["dispatchEmptyNamedEvents"] = dispatchEmptyNamedEvents;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_opts_sse_parse_options(
  disable_checks : @ffi.Js,
  report_input : @ffi.Js,
) -> @ffi.Js =
  #| (disableChecks, reportInput) => {
  #|   const _o = {};
  #|   if (disableChecks !== undefined) _o["disableChecks"] = disableChecks;
  #|   if (reportInput !== undefined) _o["reportInput"] = reportInput;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/encoding/Sse")
extern "js" fn ffi_sse_decode_schema(
  schema : @ffi.Js,
  options : @ffi.Js,
  parse_options : @ffi.Js,
) -> Channel = "decodeSchema"

///|
extern "js" fn ffi_opts_sse_options_3(
  max_event_size : @ffi.Js,
  dispatch_empty_named_events : @ffi.Js,
) -> @ffi.Js =
  #| (maxEventSize, dispatchEmptyNamedEvents) => {
  #|   const _o = {};
  #|   if (maxEventSize !== undefined) _o["maxEventSize"] = maxEventSize;
  #|   if (dispatchEmptyNamedEvents !== undefined) _o["dispatchEmptyNamedEvents"] = dispatchEmptyNamedEvents;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/encoding/Sse")
extern "js" fn ffi_sse_decode_data_schema(
  schema : ConstraintDecoder,
  options : @ffi.Js,
) -> Channel = "decodeDataSchema"

///|
#module("effect/encoding/Sse")
extern "js" fn ffi_sse_encode() -> Channel = "encode"

///|
#module("effect/encoding/Sse")
extern "js" fn ffi_sse_encode_schema(schema : @ffi.Js) -> Channel = "encodeSchema"

///|
#module("effect/encoding/Tar")
extern "js" fn ffi_tar_is_tar_error(u : @ffi.Js) -> Bool = "isTarError"

///|
extern "js" fn ffi_opts_tar_options(
  mode : @ffi.Js,
  uid : @ffi.Js,
  gid : @ffi.Js,
  uname : @ffi.Js,
  gname : @ffi.Js,
  mtime : @ffi.Js,
) -> @ffi.Js =
  #| (mode, uid, gid, uname, gname, mtime) => {
  #|   const _o = {};
  #|   if (mode !== undefined) _o["mode"] = mode;
  #|   if (uid !== undefined) _o["uid"] = uid;
  #|   if (gid !== undefined) _o["gid"] = gid;
  #|   if (uname !== undefined) _o["uname"] = uname;
  #|   if (gname !== undefined) _o["gname"] = gname;
  #|   if (mtime !== undefined) _o["mtime"] = mtime;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/encoding/Tar")
extern "js" fn ffi_tar_file(
  path : String,
  content : String,
  options : @ffi.Js,
) -> Entry = "file"

///|
extern "js" fn ffi_opts_tar_options_2(
  mode : @ffi.Js,
  uid : @ffi.Js,
  gid : @ffi.Js,
  uname : @ffi.Js,
  gname : @ffi.Js,
  mtime : @ffi.Js,
) -> @ffi.Js =
  #| (mode, uid, gid, uname, gname, mtime) => {
  #|   const _o = {};
  #|   if (mode !== undefined) _o["mode"] = mode;
  #|   if (uid !== undefined) _o["uid"] = uid;
  #|   if (gid !== undefined) _o["gid"] = gid;
  #|   if (uname !== undefined) _o["uname"] = uname;
  #|   if (gname !== undefined) _o["gname"] = gname;
  #|   if (mtime !== undefined) _o["mtime"] = mtime;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/encoding/Tar")
extern "js" fn ffi_tar_file_stream(
  path : String,
  size : Int32,
  body : @ffi.Js,
  options : @ffi.Js,
) -> Entry = "fileStream"

///|
extern "js" fn ffi_opts_tar_options_3(
  mode : @ffi.Js,
  uid : @ffi.Js,
  gid : @ffi.Js,
  uname : @ffi.Js,
  gname : @ffi.Js,
  mtime : @ffi.Js,
) -> @ffi.Js =
  #| (mode, uid, gid, uname, gname, mtime) => {
  #|   const _o = {};
  #|   if (mode !== undefined) _o["mode"] = mode;
  #|   if (uid !== undefined) _o["uid"] = uid;
  #|   if (gid !== undefined) _o["gid"] = gid;
  #|   if (uname !== undefined) _o["uname"] = uname;
  #|   if (gname !== undefined) _o["gname"] = gname;
  #|   if (mtime !== undefined) _o["mtime"] = mtime;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/encoding/Tar")
extern "js" fn ffi_tar_directory(path : String, options : @ffi.Js) -> Entry = "directory"

///|
extern "js" fn ffi_opts_tar_options_4(
  mode : @ffi.Js,
  uid : @ffi.Js,
  gid : @ffi.Js,
  uname : @ffi.Js,
  gname : @ffi.Js,
  mtime : @ffi.Js,
) -> @ffi.Js =
  #| (mode, uid, gid, uname, gname, mtime) => {
  #|   const _o = {};
  #|   if (mode !== undefined) _o["mode"] = mode;
  #|   if (uid !== undefined) _o["uid"] = uid;
  #|   if (gid !== undefined) _o["gid"] = gid;
  #|   if (uname !== undefined) _o["uname"] = uname;
  #|   if (gname !== undefined) _o["gname"] = gname;
  #|   if (mtime !== undefined) _o["mtime"] = mtime;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/encoding/Tar")
extern "js" fn ffi_tar_symlink(
  path : String,
  target : String,
  options : @ffi.Js,
) -> Entry = "symlink"

///|
extern "js" fn ffi_opts_tar_options_5(
  mode : @ffi.Js,
  uid : @ffi.Js,
  gid : @ffi.Js,
  uname : @ffi.Js,
  gname : @ffi.Js,
  mtime : @ffi.Js,
) -> @ffi.Js =
  #| (mode, uid, gid, uname, gname, mtime) => {
  #|   const _o = {};
  #|   if (mode !== undefined) _o["mode"] = mode;
  #|   if (uid !== undefined) _o["uid"] = uid;
  #|   if (gid !== undefined) _o["gid"] = gid;
  #|   if (uname !== undefined) _o["uname"] = uname;
  #|   if (gname !== undefined) _o["gname"] = gname;
  #|   if (mtime !== undefined) _o["mtime"] = mtime;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/encoding/Tar")
extern "js" fn ffi_tar_hardlink(
  path : String,
  target : String,
  options : @ffi.Js,
) -> Entry = "hardlink"

///|
#module("effect/encoding/Tar")
extern "js" fn ffi_tar_decode() -> Channel = "decode"

///|
#module("effect/encoding/Tar")
extern "js" fn ffi_tar_encode() -> Channel = "encode"

///|
#module("effect/encoding/Xml")
extern "js" fn ffi_xml_is_xml_error(u : @ffi.Js) -> Bool = "isXmlError"

///|
extern "js" fn ffi_opts_xml_options(
  max_token_size : @ffi.Js,
  max_depth : @ffi.Js,
  positions : @ffi.Js,
  namespaces : @ffi.Js,
) -> @ffi.Js =
  #| (maxTokenSize, maxDepth, positions, namespaces) => {
  #|   const _o = {};
  #|   if (maxTokenSize !== undefined) _o["maxTokenSize"] = maxTokenSize;
  #|   if (maxDepth !== undefined) _o["maxDepth"] = maxDepth;
  #|   if (positions !== undefined) _o["positions"] = positions;
  #|   if (namespaces !== undefined) _o["namespaces"] = namespaces;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/encoding/Xml")
extern "js" fn ffi_xml_decode_string(options : @ffi.Js) -> Channel = "decodeString"

///|
extern "js" fn ffi_opts_xml_options_2(
  max_token_size : @ffi.Js,
  max_depth : @ffi.Js,
  positions : @ffi.Js,
  namespaces : @ffi.Js,
) -> @ffi.Js =
  #| (maxTokenSize, maxDepth, positions, namespaces) => {
  #|   const _o = {};
  #|   if (maxTokenSize !== undefined) _o["maxTokenSize"] = maxTokenSize;
  #|   if (maxDepth !== undefined) _o["maxDepth"] = maxDepth;
  #|   if (positions !== undefined) _o["positions"] = positions;
  #|   if (namespaces !== undefined) _o["namespaces"] = namespaces;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/encoding/Xml")
extern "js" fn ffi_xml_decode(options : @ffi.Js) -> Channel = "decode"

///|
extern "js" fn ffi_opts_xml_options_3(max_element_size : @ffi.Js) -> @ffi.Js =
  #| (maxElementSize) => {
  #|   const _o = {};
  #|   if (maxElementSize !== undefined) _o["maxElementSize"] = maxElementSize;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/encoding/Xml")
extern "js" fn ffi_xml_elements(
  path : FixedArray[@ffi.Js],
  options : @ffi.Js,
) -> Channel = "elements"

///|
#module("effect/encoding/Xml")
extern "js" fn ffi_xml_encode_string() -> Channel = "encodeString"

///|
#module("effect/encoding/Xml")
extern "js" fn ffi_xml_encode() -> Channel = "encode"

///|
#module("effect/encoding/Xml")
extern "js" fn ffi_xml_to_events(element : Element) -> @ffi.Js = "toEvents"

///|
#module("effect/encoding/Zip")
extern "js" fn ffi_zip_is_zip_error(u : @ffi.Js) -> Bool = "isZipError"

///|
extern "js" fn ffi_opts_zip_options(mtime : @ffi.Js, mode : @ffi.Js) -> @ffi.Js =
  #| (mtime, mode) => {
  #|   const _o = {};
  #|   if (mtime !== undefined) _o["mtime"] = mtime;
  #|   if (mode !== undefined) _o["mode"] = mode;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/encoding/Zip")
extern "js" fn ffi_zip_file(
  path : String,
  content : String,
  options : @ffi.Js,
) -> ContentEntry = "file"

///|
extern "js" fn ffi_opts_zip_options_2(
  mtime : @ffi.Js,
  mode : @ffi.Js,
  size : @ffi.Js,
) -> @ffi.Js =
  #| (mtime, mode, size) => {
  #|   const _o = {};
  #|   if (mtime !== undefined) _o["mtime"] = mtime;
  #|   if (mode !== undefined) _o["mode"] = mode;
  #|   if (size !== undefined) _o["size"] = size;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/encoding/Zip")
extern "js" fn ffi_zip_file_stream(
  path : String,
  body : @ffi.Js,
  options : @ffi.Js,
) -> Entry = "fileStream"

///|
extern "js" fn ffi_opts_zip_options_3(
  mtime : @ffi.Js,
  mode : @ffi.Js,
) -> @ffi.Js =
  #| (mtime, mode) => {
  #|   const _o = {};
  #|   if (mtime !== undefined) _o["mtime"] = mtime;
  #|   if (mode !== undefined) _o["mode"] = mode;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/encoding/Zip")
extern "js" fn ffi_zip_directory(
  path : String,
  options : @ffi.Js,
) -> ContentEntry = "directory"

///|
#module("effect/encoding/Zip")
extern "js" fn ffi_zip_decode() -> Channel = "decode"

///|
#module("effect/encoding/Zip")
extern "js" fn ffi_zip_encode() -> Channel = "encode"
