// Generated FFI declarations by scripts/gen-effect.mjs for Encoding. Do not edit.

///|
#module("effect/encoding/Base64")
extern "js" fn ffi_base64_encode_unpadded(input : @ffi.Js) -> @ffi.Js = "encodeUnpadded"

///|
#module("effect/encoding/Base64")
extern "js" fn ffi_base64_decode_lenient(str : @ffi.Js) -> @ffi.Js = "decodeLenient"

///|
#module("effect/encoding/Base64Url")
extern "js" fn ffi_base64_url_encode_padded(input : @ffi.Js) -> @ffi.Js = "encodePadded"

///|
#module("effect/encoding/Csv")
extern "js" fn ffi_csv_is_csv_error(u : @ffi.Js) -> @ffi.Js = "isCsvError"

///|
#module("effect/encoding/Csv")
extern "js" fn ffi_csv_decode(options : @ffi.Js) -> @ffi.Js = "decode"

///|
#module("effect/encoding/Csv")
extern "js" fn ffi_csv_decode_schema_2(schema : @ffi.Js) -> @ffi.Js = "decodeSchema"

///|
#module("effect/encoding/Csv")
extern "js" fn ffi_csv_encode(options : @ffi.Js) -> @ffi.Js = "encode"

///|
#module("effect/encoding/Csv")
extern "js" fn ffi_csv_encode_schema_2(schema : @ffi.Js) -> @ffi.Js = "encodeSchema"

///|
#module("effect/encoding/Hex")
extern "js" fn ffi_hex_random(length : @ffi.Js) -> @ffi.Js = "random"

///|
#module("effect/encoding/Hex")
extern "js" fn ffi_hex_decode_string(str : @ffi.Js) -> @ffi.Js = "decodeString"

///|
#module("effect/encoding/JsonArray")
extern "js" fn ffi_json_array_is_json_array_error(u : @ffi.Js) -> @ffi.Js = "isJsonArrayError"

///|
#module("effect/encoding/JsonArray")
extern "js" fn ffi_json_array_decode_string(options : @ffi.Js) -> @ffi.Js = "decodeString"

///|
#module("effect/encoding/JsonArray")
extern "js" fn ffi_json_array_decode(options : @ffi.Js) -> @ffi.Js = "decode"

///|
#module("effect/encoding/JsonArray")
extern "js" fn ffi_json_array_decode_schema_string(schema : @ffi.Js) -> @ffi.Js = "decodeSchemaString"

///|
#module("effect/encoding/JsonArray")
extern "js" fn ffi_json_array_decode_schema(schema : @ffi.Js) -> @ffi.Js = "decodeSchema"

///|
#module("effect/encoding/JsonArray")
extern "js" fn ffi_json_array_encode_string() -> @ffi.Js = "encodeString"

///|
#module("effect/encoding/JsonArray")
extern "js" fn ffi_json_array_encode() -> @ffi.Js = "encode"

///|
#module("effect/encoding/JsonArray")
extern "js" fn ffi_json_array_encode_schema_string(schema : @ffi.Js) -> @ffi.Js = "encodeSchemaString"

///|
#module("effect/encoding/JsonArray")
extern "js" fn ffi_json_array_encode_schema(schema : @ffi.Js) -> @ffi.Js = "encodeSchema"

///|
#module("effect/encoding/Ndjson")
extern "js" fn ffi_ndjson_is_ndjson_error(u : @ffi.Js) -> @ffi.Js = "isNdjsonError"

///|
#module("effect/encoding/Ndjson")
extern "js" fn ffi_ndjson_encode_string() -> @ffi.Js = "encodeString"

///|
#module("effect/encoding/Ndjson")
extern "js" fn ffi_ndjson_encode_2() -> @ffi.Js = "encode"

///|
#module("effect/encoding/Ndjson")
extern "js" fn ffi_ndjson_encode_schema(schema : @ffi.Js) -> @ffi.Js = "encodeSchema"

///|
#module("effect/encoding/Ndjson")
extern "js" fn ffi_ndjson_decode_string(options : @ffi.Js) -> @ffi.Js = "decodeString"

///|
#module("effect/encoding/Ndjson")
extern "js" fn ffi_ndjson_decode_2(options : @ffi.Js) -> @ffi.Js = "decode"

///|
#module("effect/encoding/Ndjson")
extern "js" fn ffi_ndjson_decode_schema(schema : @ffi.Js) -> @ffi.Js = "decodeSchema"

///|
#module("effect/encoding/Ndjson")
extern "js" fn ffi_ndjson_duplex(self_ : @ffi.Js, options : @ffi.Js) -> @ffi.Js = "duplex"

///|
#module("effect/encoding/Ndjson")
extern "js" fn ffi_ndjson_duplex_string(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "duplexString"

///|
#module("effect/encoding/Ndjson")
extern "js" fn ffi_ndjson_duplex_schema(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "duplexSchema"

///|
#module("effect/encoding/Ndjson")
extern "js" fn ffi_ndjson_duplex_schema_string(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "duplexSchemaString"

///|
#module("effect/encoding/SchemaBinary")
extern "js" fn ffi_schema_binary_to_codec(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "toCodec"

///|
#module("effect/encoding/SchemaBinary")
extern "js" fn ffi_schema_binary_parser(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "parser"

///|
#module("effect/encoding/SchemaBinary")
extern "js" fn ffi_schema_binary_encoder(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "encoder"

///|
#module("effect/encoding/SchemaBinary")
extern "js" fn ffi_schema_binary_encode(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "encode"

///|
#module("effect/encoding/SchemaBinary")
extern "js" fn ffi_schema_binary_decode(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "decode"

///|
#module("effect/encoding/SchemaBinary")
extern "js" fn ffi_schema_binary_duplex(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "duplex"

///|
#module("effect/encoding/SchemaBinary")
extern "js" fn ffi_schema_binary_field_id(id : @ffi.Js) -> @ffi.Js = "fieldId"

///|
#module("effect/encoding/Sse")
extern "js" fn ffi_sse_decode(options : @ffi.Js) -> @ffi.Js = "decode"

///|
#module("effect/encoding/Sse")
extern "js" fn ffi_sse_decode_schema(
  schema : @ffi.Js,
  options : @ffi.Js,
  parse_options : @ffi.Js,
) -> @ffi.Js = "decodeSchema"

///|
#module("effect/encoding/Sse")
extern "js" fn ffi_sse_decode_data_schema(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "decodeDataSchema"

///|
#module("effect/encoding/Sse")
extern "js" fn ffi_sse_encode() -> @ffi.Js = "encode"

///|
#module("effect/encoding/Sse")
extern "js" fn ffi_sse_encode_schema(schema : @ffi.Js) -> @ffi.Js = "encodeSchema"

///|
#module("effect/encoding/Tar")
extern "js" fn ffi_tar_is_tar_error(u : @ffi.Js) -> @ffi.Js = "isTarError"

///|
#module("effect/encoding/Tar")
extern "js" fn ffi_tar_file(
  path : @ffi.Js,
  content : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "file"

///|
#module("effect/encoding/Tar")
extern "js" fn ffi_tar_file_stream(
  path : @ffi.Js,
  size : @ffi.Js,
  body : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "fileStream"

///|
#module("effect/encoding/Tar")
extern "js" fn ffi_tar_directory(path : @ffi.Js, options : @ffi.Js) -> @ffi.Js = "directory"

///|
#module("effect/encoding/Tar")
extern "js" fn ffi_tar_symlink(
  path : @ffi.Js,
  target : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "symlink"

///|
#module("effect/encoding/Tar")
extern "js" fn ffi_tar_hardlink(
  path : @ffi.Js,
  target : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "hardlink"

///|
#module("effect/encoding/Tar")
extern "js" fn ffi_tar_decode() -> @ffi.Js = "decode"

///|
#module("effect/encoding/Tar")
extern "js" fn ffi_tar_encode() -> @ffi.Js = "encode"

///|
#module("effect/encoding/Xml")
extern "js" fn ffi_xml_is_xml_error(u : @ffi.Js) -> @ffi.Js = "isXmlError"

///|
#module("effect/encoding/Xml")
extern "js" fn ffi_xml_decode_string(options : @ffi.Js) -> @ffi.Js = "decodeString"

///|
#module("effect/encoding/Xml")
extern "js" fn ffi_xml_decode(options : @ffi.Js) -> @ffi.Js = "decode"

///|
#module("effect/encoding/Xml")
extern "js" fn ffi_xml_elements(path : @ffi.Js, options : @ffi.Js) -> @ffi.Js = "elements"

///|
#module("effect/encoding/Xml")
extern "js" fn ffi_xml_encode_string() -> @ffi.Js = "encodeString"

///|
#module("effect/encoding/Xml")
extern "js" fn ffi_xml_encode() -> @ffi.Js = "encode"

///|
#module("effect/encoding/Xml")
extern "js" fn ffi_xml_to_events(element : @ffi.Js) -> @ffi.Js = "toEvents"

///|
#module("effect/encoding/Zip")
extern "js" fn ffi_zip_is_zip_error(u : @ffi.Js) -> @ffi.Js = "isZipError"

///|
#module("effect/encoding/Zip")
extern "js" fn ffi_zip_file(
  path : @ffi.Js,
  content : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "file"

///|
#module("effect/encoding/Zip")
extern "js" fn ffi_zip_file_stream(
  path : @ffi.Js,
  body : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "fileStream"

///|
#module("effect/encoding/Zip")
extern "js" fn ffi_zip_directory(path : @ffi.Js, options : @ffi.Js) -> @ffi.Js = "directory"

///|
#module("effect/encoding/Zip")
extern "js" fn ffi_zip_decode() -> @ffi.Js = "decode"

///|
#module("effect/encoding/Zip")
extern "js" fn ffi_zip_encode() -> @ffi.Js = "encode"
