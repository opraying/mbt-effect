// Generated auxiliary types and named string-union enums by scripts/gen-effect.mjs for Encoding. Do not edit.

///|
/// - **Extension**: Generated opaque handle for `Encoding`.
#external
pub type Channel

///|
/// - **Extension**: Generated opaque handle for `Encoding`.
#external
pub type ContentEntry

///|
/// Read the `content` field of `ContentEntry`.
///
/// - **Upstream**: `effect/encoding/Zip.ContentEntry.content`
/// - **TS Signature**: `content: Uint8Array<ArrayBufferLike>`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/encoding/Zip#ContentEntry
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/encoding/Zip.ts#L152
pub fn ContentEntry::content(self : ContentEntry) -> Bytes {
  ffi_get_content_entry_content(self)
}

///|
/// - **Extension**: Generated opaque handle for `Encoding`.
#external
pub type CsvDecodeSchemaOut

///|
/// - **Extension**: Generated opaque handle for `Encoding`.
#external
pub type CsvEncodeSchemaOut

///|
/// - **Extension**: Generated opaque handle for `Encoding`.
#external
pub type CsvOptions

///|
/// Construct a `CsvOptions` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn CsvOptions::from_json(json : Json) -> CsvOptions {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Encoding`.
#external
pub type Element

///|
/// Construct a `Element` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn Element::from_json(json : Json) -> Element {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Encoding`.
#external
pub type Encoder

///|
/// - **Extension**: Generated opaque handle for `Encoding`.
#external
pub type Entry

///|
/// - **Extension**: Generated opaque handle for `Encoding`.
#external
pub type Event

///|
/// - **Extension**: Generated opaque handle for `Encoding`.
#external
pub type JsonArrayDecodeSchemaOut

///|
/// - **Extension**: Generated opaque handle for `Encoding`.
#external
pub type JsonArrayDecodeSchemaStringOut

///|
/// - **Extension**: Generated opaque handle for `Encoding`.
#external
pub type JsonArrayEncodeSchemaOut

///|
/// - **Extension**: Generated opaque handle for `Encoding`.
#external
pub type JsonArrayEncodeSchemaStringOut

///|
/// - **Extension**: Generated opaque handle for `Encoding`.
#external
pub type NdjsonDecodeSchemaOut

///|
/// - **Extension**: Generated opaque handle for `Encoding`.
#external
pub type NdjsonEncodeSchemaOut

///|
/// - **Extension**: Generated opaque handle for `Encoding`.
#external
pub type Parser

///|
/// - **Extension**: Generated opaque handle for `Encoding`.
#external
pub type SchemaBinaryDecodeOut

///|
/// - **Extension**: Generated opaque handle for `Encoding`.
#external
pub type SchemaBinaryEncodeOut

///|
/// - **Extension**: Generated opaque handle for `Encoding`.
#external
pub type SchemaBinaryFieldIdOut

///|
/// - **Extension**: Generated opaque handle for `Encoding`.
#external
pub type SchemaBinaryOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `Encoding`.
#external
pub type ToCodec

///|
/// String-literal union `Method` from `effect/encoding/Zip`.
///
/// - **Extension**: Generated named string-union enum for `Encoding`.
#derive(Eq)
pub(all) enum Method {
  Deflate
  Store
}

///|
pub extend Method with Eq::{equal, not_equal}

///|
pub impl Show for Method with fn output(self, logger) {
  let s = match self {
    Deflate => "Deflate"
    Store => "Store"
  }
  logger.write_string(s)
}

///|
pub extend Method with Show::{to_string, output}

///|
/// Parse an upstream string literal into `Method`.
///
/// - **Extension**: Generated enum string parser.
pub fn Method::from_string(s : String) -> Method? {
  match s {
    "Deflate" => Some(Deflate)
    "Store" => Some(Store)
    _ => None
  }
}
