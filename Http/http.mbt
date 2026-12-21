// ---- Errors ---------------------------------------------------------------------

///|
#derive(Eq, Debug)
pub(all) enum HttpErrorReason {
  Transport
  StatusCode(Int32)
  Decode
  Encode
  InvalidUrl
  EmptyBody
  Unknown
}

///|
pub extend HttpErrorReason with Eq::{equal, not_equal}

///|
pub extend HttpErrorReason with Debug::{to_repr}

///|
pub impl Show for HttpErrorReason with fn output(self, logger) {
  let s = match self {
    Transport => "TransportError"
    StatusCode(code) => "StatusCodeError(\{code})"
    Decode => "DecodeError"
    Encode => "EncodeError"
    InvalidUrl => "InvalidUrlError"
    EmptyBody => "EmptyBodyError"
    Unknown => "Unknown"
  }
  logger.write_string(s)
}

///|
pub extend HttpErrorReason with Show::{to_string, output}

///|
#derive(Eq, @debug.Debug)
pub(all) suberror HttpClientError {
  HttpClientError(reason~ : HttpErrorReason, message~ : String)
}

///|
pub extend HttpClientError with Eq::{equal, not_equal}

///|
pub extend HttpClientError with @debug.Debug::{to_repr}

///|
pub impl Show for HttpClientError with fn output(self, logger) {
  let HttpClientError(message~, ..) = self
  logger.write_string(message)
}

///|
pub extend HttpClientError with Show::{to_string, output}

///|
/// - **Extension**: MoonBit `suberror` / standard trait accessor helper.
pub fn HttpClientError::reason(self : HttpClientError) -> HttpErrorReason {
  let HttpClientError(reason~, ..) = self
  reason
}

///|
/// - **Extension**: MoonBit `suberror` / standard trait accessor helper.
pub fn HttpClientError::message(self : HttpClientError) -> String {
  let HttpClientError(message~, ..) = self
  message
}

///|
let sample_http_client_error : HttpClientError = HttpClientError(
  reason=Unknown,
  message="",
)

///|
fn decode_http_error_val(e : @ffi.Js) -> HttpClientError {
  if @ffi.ffi_same_proto(e, @ffi.js(sample_http_client_error)) {
    return e.cast()
  }
  let reason = match ffi_http_err_reason_tag(e) {
    "TransportError" => Transport
    "StatusCodeError" => StatusCode(ffi_http_err_status(e))
    "DecodeError" => Decode
    "EncodeError" => Encode
    "InvalidUrlError" => InvalidUrl
    "EmptyBodyError" => EmptyBody
    _ => Unknown
  }
  HttpClientError(reason~, message=@ffi.ffi_error_message(e))
}

///|
/// Full-fidelity decoder from a raw upstream `HttpClientError` into MoonBit
/// `HttpClientError` (preserving real `StatusCode(code)` and reason variants).
///
/// - **Extension**: MoonBit `suberror` raw error decoder in `opraying/effect/Http`.
pub fn HttpClientError::from_raw(raw : @Effect.RawError) -> HttpClientError {
  decode_http_error_val(@ffi.js(raw))
}

///|
fn decode_http_error(e : @ffi.Js) -> @ffi.Js {
  @ffi.js(decode_http_error_val(e))
}

///|
fn decode_http_or_schema_error(e : @ffi.Js) -> @ffi.Js {
  if @ffi.ffi_is_mbt_error(e) {
    return e
  }
  match @ffi.ffi_error_tag(e) {
    Some("HttpClientError")
    | Some("TransportError")
    | Some("StatusCodeError")
    | Some("DecodeError")
    | Some("EncodeError")
    | Some("InvalidUrlError")
    | Some("EmptyBodyError") => decode_http_error(e)
    _ => @ffi.js(@Schema.SchemaError(message=@ffi.ffi_error_message(e)))
  }
}

// ---- Headers & UrlParams --------------------------------------------------------

///|
#external
pub type Headers

///|
/// - **Upstream**: `effect/http/Headers.fromInput`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/Headers#fromInput
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http/Headers.ts#L164
pub fn Headers::empty() -> Headers {
  ffi_headers_from_input(@ffi.js(([] : FixedArray[@ffi.Js]))).cast()
}

///|
/// - **Upstream**: `effect/http/Headers.fromInput`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/Headers#fromInput
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http/Headers.ts#L164
pub fn Headers::from_map(entries : Map[String, String]) -> Headers {
  let pairs : Array[@ffi.Js] = []
  for k, v in entries {
    pairs.push(@ffi.ffi_pair(@ffi.js(k), @ffi.js(v)))
  }
  ffi_headers_from_input(@ffi.js(FixedArray::from_array(pairs))).cast()
}

///|
/// - **Upstream**: `effect/http/Headers.fromInput`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/Headers#fromInput
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http/Headers.ts#L164
pub fn Headers::from_pairs(pairs : ArrayView[(String, String)]) -> Headers {
  let raw = FixedArray::makei(pairs.length(), fn(i) {
    let (k, v) = pairs[i]
    @ffi.ffi_pair(@ffi.js(k), @ffi.js(v))
  })
  ffi_headers_from_input(@ffi.js(raw)).cast()
}

///|
/// - **Upstream**: `effect/http/Headers.fromInput`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/Headers#fromInput
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http/Headers.ts#L164
pub fn Headers::from_iter(entries : Iter2[String, String]) -> Headers {
  let pairs : Array[@ffi.Js] = []
  for k, v in entries {
    pairs.push(@ffi.ffi_pair(@ffi.js(k), @ffi.js(v)))
  }
  ffi_headers_from_input(@ffi.js(FixedArray::from_array(pairs))).cast()
}

///|
/// - **Upstream**: `effect/http/Headers.get`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/Headers#get
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http/Headers.ts#L252
pub fn Headers::get(self : Headers, key : String) -> String? {
  let o = ffi_headers_get(@ffi.js(self), key)
  if @ffi.ffi_option_is_some(o) {
    Some(@ffi.ffi_option_value(o).cast())
  } else {
    None
  }
}

///|
/// Index a header value case-insensitively (`headers["content-type"]`).
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Http`.
#alias("_[_]")
pub fn Headers::op_index(self : Headers, name : String) -> String? {
  self.get(name)
}

///|
/// - **Upstream**: `effect/http/Headers.has`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/Headers#has
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http/Headers.ts#L211
pub fn Headers::has(self : Headers, key : String) -> Bool {
  ffi_headers_has(@ffi.js(self), key)
}

///|
/// - **Upstream**: `effect/http/Headers.set`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/Headers#set
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http/Headers.ts#L293
pub fn Headers::set(self : Headers, key : String, value : String) -> Headers {
  ffi_headers_set(@ffi.js(self), key, value).cast()
}

///|
/// - **Upstream**: `effect/http/Headers.setAll`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/Headers#setAll
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http/Headers.ts#L338
pub fn Headers::set_all(
  self : Headers,
  entries : Map[String, String],
) -> Headers {
  ffi_headers_set_all(@ffi.js(self), @ffi.js(Headers::from_map(entries))).cast()
}

///|
/// - **Upstream**: `effect/http/Headers.merge`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/Headers#merge
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http/Headers.ts#L383
pub fn Headers::merge(self : Headers, other : Headers) -> Headers {
  ffi_headers_merge(@ffi.js(self), @ffi.js(other)).cast()
}

///|
/// - **Upstream**: `effect/http/Headers.remove`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/Headers#remove
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http/Headers.ts#L428
pub fn Headers::remove(self : Headers, key : String) -> Headers {
  ffi_headers_remove(@ffi.js(self), key).cast()
}

///|
/// - **Upstream**: `effect/http/Headers.removeMany`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/Headers#removeMany
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http/Headers.ts#L473
pub fn Headers::remove_many(
  self : Headers,
  keys : ArrayView[String],
) -> Headers {
  ffi_headers_remove_many(
    @ffi.js(self),
    FixedArray::makei(keys.length(), fn(i) { keys[i] }),
  ).cast()
}

///|
/// - **Extension**: MoonBit idiomatic length helper in `opraying/effect/Http`.
pub fn Headers::length(self : Headers) -> Int32 {
  ffi_headers_count(@ffi.js(self))
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Http`.
pub fn Headers::is_empty(self : Headers) -> Bool {
  self.length() == 0
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Http`.
pub fn Headers::to_array(self : Headers) -> Array[(String, String)] {
  let raw = ffi_headers_entries(@ffi.js(self))
  Array::makei(raw.length(), fn(i) { (raw[i][0], raw[i][1]) })
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Http`.
pub fn Headers::to_map(self : Headers) -> Map[String, String] {
  let out : Map[String, String] = Map([])
  for pair in ffi_headers_entries(@ffi.js(self)) {
    out[pair[0]] = pair[1]
  }
  out
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Http`.
pub fn Headers::iter(self : Headers) -> Iter[(String, String)] {
  self.to_array().iter()
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Http`.
pub fn Headers::iter2(self : Headers) -> Iter2[String, String] {
  let pairs = self.to_array()
  let mut idx = 0
  Iter2(
    Iter(fn() {
      if idx < pairs.length() {
        let item = pairs[idx]
        idx += 1
        Some(item)
      } else {
        None
      }
    }),
  )
}

///|
pub impl Eq for Headers with fn equal(self, other) {
  self.to_map() == other.to_map()
}

///|
pub extend Headers with Eq::{equal, not_equal}

///|
pub impl Show for Headers with fn output(self, logger) {
  let pairs = self.to_array()
  pairs.sort_by(fn(a, b) { a.0.compare(b.0) })
  logger.write_string("Headers({")
  for i in 0..<pairs.length() {
    if i > 0 {
      logger.write_string(", ")
    }
    let (k, v) = pairs[i]
    logger.write_string(k)
    logger.write_string(": ")
    logger.write_string(v)
  }
  logger.write_string("})")
}

///|
pub extend Headers with Show::{to_string, output}

///|
pub impl @debug.Debug for Headers with fn to_repr(self) {
  @debug.Repr::literal(self.to_string())
}

///|
pub extend Headers with @debug.Debug::{to_repr}

///|
#external
pub type UrlParams

///|
/// - **Upstream**: `effect/http/UrlParams.fromInput`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/UrlParams#fromInput
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http/UrlParams.ts#L180
pub fn UrlParams::empty() -> UrlParams {
  ffi_url_params_from_input(@ffi.js(([] : FixedArray[@ffi.Js]))).cast()
}

///|
/// - **Upstream**: `effect/http/UrlParams.fromInput`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/UrlParams#fromInput
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http/UrlParams.ts#L180
pub fn UrlParams::from_map(entries : Map[String, String]) -> UrlParams {
  let pairs : Array[@ffi.Js] = []
  for k, v in entries {
    pairs.push(@ffi.ffi_pair(@ffi.js(k), @ffi.js(v)))
  }
  ffi_url_params_from_input(@ffi.js(FixedArray::from_array(pairs))).cast()
}

///|
/// - **Upstream**: `effect/http/UrlParams.fromInput`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/UrlParams#fromInput
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http/UrlParams.ts#L180
pub fn UrlParams::from_pairs(pairs : ArrayView[(String, String)]) -> UrlParams {
  let raw = FixedArray::makei(pairs.length(), fn(i) {
    let (k, v) = pairs[i]
    @ffi.ffi_pair(@ffi.js(k), @ffi.js(v))
  })
  ffi_url_params_from_input(@ffi.js(raw)).cast()
}

///|
/// - **Upstream**: `effect/http/UrlParams.fromInput`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/UrlParams#fromInput
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http/UrlParams.ts#L180
pub fn UrlParams::from_iter(entries : Iter2[String, String]) -> UrlParams {
  let pairs : Array[@ffi.Js] = []
  for k, v in entries {
    pairs.push(@ffi.ffi_pair(@ffi.js(k), @ffi.js(v)))
  }
  ffi_url_params_from_input(@ffi.js(FixedArray::from_array(pairs))).cast()
}

///|
/// - **Upstream**: `effect/http/UrlParams.set`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/UrlParams#set
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http/UrlParams.ts#L426
pub fn UrlParams::set(
  self : UrlParams,
  key : String,
  value : String,
) -> UrlParams {
  ffi_url_params_set(@ffi.js(self), key, value).cast()
}

///|
/// - **Upstream**: `effect/http/UrlParams.setAll`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/UrlParams#setAll
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http/UrlParams.ts#L514
pub fn UrlParams::set_all(
  self : UrlParams,
  entries : Map[String, String],
) -> UrlParams {
  ffi_url_params_set_all(@ffi.js(self), @ffi.js(UrlParams::from_map(entries))).cast()
}

///|
/// - **Upstream**: `effect/http/UrlParams.append`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/UrlParams#append
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http/UrlParams.ts#L561
pub fn UrlParams::append(
  self : UrlParams,
  key : String,
  value : String,
) -> UrlParams {
  ffi_url_params_append(@ffi.js(self), key, value).cast()
}

///|
/// - **Upstream**: `effect/http/UrlParams.appendAll`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/UrlParams#appendAll
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http/UrlParams.ts#L595
pub fn UrlParams::append_all(
  self : UrlParams,
  entries : ArrayView[(String, String)],
) -> UrlParams {
  ffi_url_params_append_all(
    @ffi.js(self),
    @ffi.js(UrlParams::from_pairs(entries)),
  ).cast()
}

///|
/// - **Upstream**: `effect/http/UrlParams.getAll`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/UrlParams#getAll
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http/UrlParams.ts#L263
pub fn UrlParams::get_all(self : UrlParams, key : String) -> Array[String] {
  Array::from_fixed_array(ffi_url_params_get_all(@ffi.js(self), key))
}

///|
/// - **Upstream**: `effect/http/UrlParams.getFirst`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/UrlParams#getFirst
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http/UrlParams.ts#L315
pub fn UrlParams::get_first(self : UrlParams, key : String) -> String? {
  let o = ffi_url_params_get_first(@ffi.js(self), key)
  if @ffi.ffi_option_is_some(o) {
    Some(@ffi.ffi_option_value(o).cast())
  } else {
    None
  }
}

///|
/// - **Upstream**: `effect/http/UrlParams.getLast`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/UrlParams#getLast
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http/UrlParams.ts#L374
pub fn UrlParams::get_last(self : UrlParams, key : String) -> String? {
  let o = ffi_url_params_get_last(@ffi.js(self), key)
  if @ffi.ffi_option_is_some(o) {
    Some(@ffi.ffi_option_value(o).cast())
  } else {
    None
  }
}

///|
/// Index the first value for `key` (`params["page"]`).
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Http`.
#alias("_[_]")
pub fn UrlParams::op_index(self : UrlParams, key : String) -> String? {
  self.get_first(key)
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Http`.
pub fn UrlParams::has(self : UrlParams, key : String) -> Bool {
  ffi_url_params_has(@ffi.js(self), key)
}

///|
/// - **Upstream**: `effect/http/UrlParams.remove`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/UrlParams#remove
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http/UrlParams.ts#L629
pub fn UrlParams::remove(self : UrlParams, key : String) -> UrlParams {
  ffi_url_params_remove(@ffi.js(self), key).cast()
}

///|
/// - **Extension**: MoonBit idiomatic length helper in `opraying/effect/Http`.
pub fn UrlParams::length(self : UrlParams) -> Int32 {
  ffi_url_params_len(@ffi.js(self))
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Http`.
pub fn UrlParams::is_empty(self : UrlParams) -> Bool {
  self.length() == 0
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Http`.
pub fn UrlParams::to_array(self : UrlParams) -> Array[(String, String)] {
  let raw = ffi_url_params_entries(@ffi.js(self))
  Array::makei(raw.length(), fn(i) { (raw[i][0], raw[i][1]) })
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Http`.
pub fn UrlParams::to_map(self : UrlParams) -> Map[String, String] {
  let out : Map[String, String] = Map([])
  for pair in ffi_url_params_entries(@ffi.js(self)) {
    out[pair[0]] = pair[1]
  }
  out
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Http`.
pub fn UrlParams::iter(self : UrlParams) -> Iter[(String, String)] {
  self.to_array().iter()
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Http`.
pub fn UrlParams::iter2(self : UrlParams) -> Iter2[String, String] {
  let pairs = self.to_array()
  let mut idx = 0
  Iter2(
    Iter(fn() {
      if idx < pairs.length() {
        let item = pairs[idx]
        idx += 1
        Some(item)
      } else {
        None
      }
    }),
  )
}

///|
/// - **Upstream**: `effect/http/UrlParams.toString`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/UrlParams#toString
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http/UrlParams.ts#L659
pub fn UrlParams::to_query_string(self : UrlParams) -> String {
  ffi_url_params_to_string(@ffi.js(self))
}

///|
pub impl Eq for UrlParams with fn equal(self, other) {
  self.to_array() == other.to_array()
}

///|
pub extend UrlParams with Eq::{equal, not_equal}

///|
pub impl Show for UrlParams with fn output(self, logger) {
  logger.write_string(self.to_query_string())
}

///|
pub extend UrlParams with Show::{to_string, output}

///|
pub impl @debug.Debug for UrlParams with fn to_repr(self) {
  @debug.Repr::literal("UrlParams(\{self.to_query_string()})")
}

///|
pub extend UrlParams with @debug.Debug::{to_repr}

// ---- HttpClientRequest ----------------------------------------------------------

///|
#external
pub type HttpClientRequest

///|
/// - **Upstream**: `effect/http/HttpClientRequest.get`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpClientRequest#get
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http/HttpClientRequest.ts#L193
pub fn HttpClientRequest::get(url : String) -> HttpClientRequest {
  ffi_req_get(url).cast()
}

///|
/// - **Upstream**: `effect/http/HttpClientRequest.post`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpClientRequest#post
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http/HttpClientRequest.ts#L211
pub fn HttpClientRequest::post(url : String) -> HttpClientRequest {
  ffi_req_post(url).cast()
}

///|
/// - **Upstream**: `effect/http/HttpClientRequest.put`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpClientRequest#put
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http/HttpClientRequest.ts#L229
pub fn HttpClientRequest::put(url : String) -> HttpClientRequest {
  ffi_req_put(url).cast()
}

///|
/// - **Upstream**: `effect/http/HttpClientRequest.patch`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpClientRequest#patch
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http/HttpClientRequest.ts#L220
pub fn HttpClientRequest::patch(url : String) -> HttpClientRequest {
  ffi_req_patch(url).cast()
}

///|
/// - **Upstream**: `effect/http/HttpClientRequest.delete`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpClientRequest#delete
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http/HttpClientRequest.ts
pub fn HttpClientRequest::del(url : String) -> HttpClientRequest {
  ffi_req_delete(url).cast()
}

///|
/// - **Upstream**: `effect/http/HttpClientRequest.head`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpClientRequest#head
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http/HttpClientRequest.ts#L254
pub fn HttpClientRequest::head(url : String) -> HttpClientRequest {
  ffi_req_head(url).cast()
}

///|
/// - **Upstream**: `effect/http/HttpClientRequest.options`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpClientRequest#options
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http/HttpClientRequest.ts#L263
pub fn HttpClientRequest::options(url : String) -> HttpClientRequest {
  ffi_req_options(url).cast()
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Http`.
pub fn HttpClientRequest::method_(self : HttpClientRequest) -> String {
  @ffi.ffi_get(@ffi.js(self), "method").cast()
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Http`.
pub fn HttpClientRequest::url(self : HttpClientRequest) -> String {
  @ffi.ffi_get(@ffi.js(self), "url").cast()
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Http`.
pub fn HttpClientRequest::headers(self : HttpClientRequest) -> Headers {
  @ffi.ffi_get(@ffi.js(self), "headers").cast()
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Http`.
pub fn HttpClientRequest::url_params(self : HttpClientRequest) -> UrlParams {
  @ffi.ffi_get(@ffi.js(self), "urlParams").cast()
}

///|
/// - **Upstream**: `effect/http/HttpClientRequest.setHeader`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpClientRequest#setHeader
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http/HttpClientRequest.ts#L366
pub fn HttpClientRequest::set_header(
  self : HttpClientRequest,
  key : String,
  value : String,
) -> HttpClientRequest {
  ffi_req_set_header(@ffi.js(self), key, value).cast()
}

///|
/// - **Upstream**: `effect/http/HttpClientRequest.setHeaders`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpClientRequest#setHeaders
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http/HttpClientRequest.ts#L400
pub fn HttpClientRequest::set_headers(
  self : HttpClientRequest,
  headers : Map[String, String],
) -> HttpClientRequest {
  ffi_req_set_headers(@ffi.js(self), @ffi.js(Headers::from_map(headers))).cast()
}

///|
/// - **Upstream**: `effect/http/HttpClientRequest.basicAuth`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpClientRequest#basicAuth
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http/HttpClientRequest.ts#L498
pub fn HttpClientRequest::basic_auth(
  self : HttpClientRequest,
  username : String,
  password : String,
) -> HttpClientRequest {
  ffi_req_basic_auth(@ffi.js(self), username, password).cast()
}

///|
/// - **Upstream**: `effect/http/HttpClientRequest.bearerToken`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpClientRequest#bearerToken
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http/HttpClientRequest.ts#L542
pub fn HttpClientRequest::bearer_token(
  self : HttpClientRequest,
  token : String,
) -> HttpClientRequest {
  ffi_req_bearer_token(@ffi.js(self), token).cast()
}

///|
/// - **Upstream**: `effect/http/HttpClientRequest.acceptJson`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpClientRequest#acceptJson
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http/HttpClientRequest.ts#L598
pub fn HttpClientRequest::accept_json(
  self : HttpClientRequest,
) -> HttpClientRequest {
  ffi_req_accept_json(@ffi.js(self)).cast()
}

///|
/// - **Upstream**: `effect/http/HttpClientRequest.prependUrl`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpClientRequest#prependUrl
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http/HttpClientRequest.ts#L787
pub fn HttpClientRequest::prepend_url(
  self : HttpClientRequest,
  prefix : String,
) -> HttpClientRequest {
  ffi_req_prepend_url(@ffi.js(self), prefix).cast()
}

///|
/// - **Upstream**: `effect/http/HttpClientRequest.appendUrl`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpClientRequest#appendUrl
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http/HttpClientRequest.ts#L823
pub fn HttpClientRequest::append_url(
  self : HttpClientRequest,
  suffix : String,
) -> HttpClientRequest {
  ffi_req_append_url(@ffi.js(self), suffix).cast()
}

///|
/// - **Upstream**: `effect/http/HttpClientRequest.setUrlParam`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpClientRequest#setUrlParam
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http/HttpClientRequest.ts#L909
pub fn HttpClientRequest::set_url_param(
  self : HttpClientRequest,
  key : String,
  value : String,
) -> HttpClientRequest {
  ffi_req_set_url_param(@ffi.js(self), key, value).cast()
}

///|
/// - **Upstream**: `effect/http/HttpClientRequest.setUrlParams`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpClientRequest#setUrlParams
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http/HttpClientRequest.ts#L951
pub fn HttpClientRequest::set_url_params(
  self : HttpClientRequest,
  params : Map[String, String],
) -> HttpClientRequest {
  ffi_req_set_url_params(@ffi.js(self), @ffi.js(UrlParams::from_map(params))).cast()
}

///|
/// - **Upstream**: `effect/http/HttpClientRequest.bodyText`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpClientRequest#bodyText
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http/HttpClientRequest.ts#L1330
pub fn HttpClientRequest::body_text(
  self : HttpClientRequest,
  body : String,
  content_type? : String,
) -> HttpClientRequest {
  ffi_req_body_text(@ffi.js(self), body, content_type).cast()
}

///|
/// Serialize a MoonBit `Json` value as the request body with `content-type: application/json`.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Http`.
pub fn HttpClientRequest::body_json_value(
  self : HttpClientRequest,
  value : Json,
) -> HttpClientRequest {
  self.body_text(value.stringify(), content_type="application/json")
}

///|
/// - **Upstream**: `effect/http/HttpClientRequest.bodyUint8Array`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpClientRequest#bodyUint8Array
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http/HttpClientRequest.ts#L1300
pub fn HttpClientRequest::body_bytes(
  self : HttpClientRequest,
  body : Bytes,
  content_type? : String,
) -> HttpClientRequest {
  ffi_req_body_uint8_array(@ffi.js(self), body, content_type).cast()
}

///|
/// Encode `payload` with `schema` as the JSON request body (`HttpClientRequest.schemaBodyJson`).
///
/// - **Upstream**: `effect/http/HttpClientRequest.schemaBodyJson`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpClientRequest#schemaBodyJson
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http/HttpClientRequest.ts#L1443
pub fn[T, Enc, R] HttpClientRequest::body_json_schema(
  self : HttpClientRequest,
  schema : @Schema.Schema[T, Enc],
  payload : T,
) -> @Effect.Effect[HttpClientRequest, @Schema.SchemaError, R] {
  let encode_body = ffi_req_schema_body_json(@ffi.js(schema))
  @Effect.unsafe_from_js(
    @ffi.ffi_map_error(encode_body(@ffi.js(self), @ffi.js(payload)), fn(e) {
      @ffi.js(@Schema.SchemaError(message=@ffi.ffi_error_message(e)))
    }),
  )
}

// ---- HttpClientResponse ---------------------------------------------------------

///|
#external
pub type HttpClientResponse

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Http`.
pub fn HttpClientResponse::status(self : HttpClientResponse) -> Int32 {
  let n : Double = @ffi.ffi_get(@ffi.js(self), "status").cast()
  n.to_int()
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Http`.
pub fn HttpClientResponse::url(self : HttpClientResponse) -> String {
  @ffi.ffi_get(@ffi.js(self), "url").cast()
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Http`.
pub fn HttpClientResponse::headers(self : HttpClientResponse) -> Headers {
  @ffi.ffi_get(@ffi.js(self), "headers").cast()
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Http`.
pub fn[R] HttpClientResponse::text(
  self : HttpClientResponse,
) -> @Effect.Effect[String, HttpClientError, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map_error(@ffi.ffi_get(@ffi.js(self), "text"), decode_http_error),
  )
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Http`.
pub fn[R] HttpClientResponse::bytes(
  self : HttpClientResponse,
) -> @Effect.Effect[Bytes, HttpClientError, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(
      @ffi.ffi_map_error(
        @ffi.ffi_get(@ffi.js(self), "arrayBuffer"),
        decode_http_error,
      ),
      fn(ab) { @ffi.js(ffi_array_buffer_to_bytes(ab)) },
    ),
  )
}

///|
/// - **Upstream**: `effect/http/HttpClientResponse.stream`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpClientResponse#stream
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http/HttpClientResponse.ts#L220
pub fn[R] HttpClientResponse::stream(
  self : HttpClientResponse,
) -> @Stream.Stream[Bytes, HttpClientError, R] {
  @Stream.unsafe_from_js(
    @ffi.ffi_stream_map_error(
      @ffi.ffi_get(@ffi.js(self), "stream"),
      decode_http_error,
    ),
  )
}

///|
/// Require status `2xx`, failing with `HttpClientError(reason=StatusCode(..))` otherwise.
///
/// - **Upstream**: `effect/http/HttpClientResponse.filterStatusOk`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpClientResponse#filterStatusOk
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http/HttpClientResponse.ts#L338
pub fn[R] HttpClientResponse::filter_status_ok(
  self : HttpClientResponse,
) -> @Effect.Effect[HttpClientResponse, HttpClientError, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map_error(
      ffi_res_filter_status_ok(@ffi.js(self)),
      decode_http_error,
    ),
  )
}

///|
/// Parse the response body text into MoonBit's native `Json`, failing with `HttpClientError(reason=Decode, ..)` on invalid JSON.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Http`.
pub fn[R] HttpClientResponse::json_value(
  self : HttpClientResponse,
) -> @Effect.Effect[Json, HttpClientError, R] {
  @Effect.gen(g => {
    let body_text = self.text().bind(g)
    try @Schema.parse_json(body_text) catch {
      @Schema.SchemaError(message~) =>
        @Effect.fail(HttpClientError(reason=Decode, message~)).bind(g)
    } noraise {
      val => val
    }
  })
}

///|
/// Read and decode the JSON body with `schema` (`HttpClientResponse.schemaBodyJson`),
/// widening `HttpClientError | SchemaError` into open `Error`.
///
/// - **Upstream**: `effect/http/HttpClientResponse.schemaBodyJson`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpClientResponse#schemaBodyJson
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http/HttpClientResponse.ts
pub fn[T, Enc, R] HttpClientResponse::json_schema(
  self : HttpClientResponse,
  schema : @Schema.Schema[T, Enc],
) -> @Effect.Effect[T, Error, R] {
  let decode = ffi_res_schema_body_json(@ffi.js(schema))
  @Effect.unsafe_from_js(
    @ffi.ffi_map_error(decode(@ffi.js(self)), decode_http_or_schema_error),
  )
}

///|
/// Construct a synthetic `HttpClientResponse` backed by Web `Response` (for mock clients & tests).
///
/// - **Upstream**: `effect/http/HttpClientResponse.fromWeb`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpClientResponse#fromWeb
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http/HttpClientResponse.ts#L115
pub fn HttpClientResponse::mock(
  request : HttpClientRequest,
  status~ : Int32 = 200,
  headers~ : Map[String, String] = Map([]),
  body~ : String = "",
) -> HttpClientResponse {
  let pairs : Array[@ffi.Js] = []
  for k, v in headers {
    pairs.push(@ffi.ffi_pair(@ffi.js(k), @ffi.js(v)))
  }
  ffi_res_from_web(
    @ffi.js(request),
    ffi_new_web_response(body, status, FixedArray::from_array(pairs)),
  ).cast()
}

// ---- HttpClient Service ---------------------------------------------------------

///|
#external
pub type HttpClient

///|
pub impl @Effect.ServiceTag for HttpClient with fn service_id() {
  "effect/HttpClient"
}

///|
pub extend HttpClient with @Effect.ServiceTag::{service_id}

///|
pub(open) trait HasHttpClient {
  fn http_client_cap(Self) -> @Effect.Provided[HttpClient]
}

///|
pub impl HasHttpClient for @Effect.Provided[HttpClient] with fn http_client_cap(
  self,
) {
  self
}

///|
/// - **Upstream**: `effect/http/HttpClient.HttpClient`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpClient#HttpClient
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http/HttpClient.ts#L72
pub fn[E, R : HasHttpClient] http_client() -> @Effect.Effect[HttpClient, E, R] {
  @Effect.service(HasHttpClient::http_client_cap)
}

///|
/// - **Upstream**: `effect/http/HttpClient.HttpClient.execute`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpClient#HttpClient
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http/HttpClient.ts#L72
pub fn[R] HttpClient::execute(
  self : HttpClient,
  request : HttpClientRequest,
) -> @Effect.Effect[HttpClientResponse, HttpClientError, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map_error(
      ffi_client_exec(@ffi.js(self), @ffi.js(request)),
      decode_http_error,
    ),
  )
}

///|
/// - **Upstream**: `effect/http/HttpClient.HttpClient.get`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpClient#HttpClient
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http/HttpClient.ts#L72
pub fn[R] HttpClient::get(
  self : HttpClient,
  url : String,
) -> @Effect.Effect[HttpClientResponse, HttpClientError, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map_error(
      ffi_client_method(@ffi.js(self), "get", url),
      decode_http_error,
    ),
  )
}

///|
/// - **Upstream**: `effect/http/HttpClient.HttpClient.post`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpClient#HttpClient
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http/HttpClient.ts#L72
pub fn[R] HttpClient::post(
  self : HttpClient,
  url : String,
) -> @Effect.Effect[HttpClientResponse, HttpClientError, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map_error(
      ffi_client_method(@ffi.js(self), "post", url),
      decode_http_error,
    ),
  )
}

///|
/// - **Upstream**: `effect/http/HttpClient.HttpClient.put`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpClient#HttpClient
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http/HttpClient.ts#L72
pub fn[R] HttpClient::put(
  self : HttpClient,
  url : String,
) -> @Effect.Effect[HttpClientResponse, HttpClientError, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map_error(
      ffi_client_method(@ffi.js(self), "put", url),
      decode_http_error,
    ),
  )
}

///|
/// - **Upstream**: `effect/http/HttpClient.HttpClient.patch`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpClient#HttpClient
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http/HttpClient.ts#L72
pub fn[R] HttpClient::patch(
  self : HttpClient,
  url : String,
) -> @Effect.Effect[HttpClientResponse, HttpClientError, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map_error(
      ffi_client_method(@ffi.js(self), "patch", url),
      decode_http_error,
    ),
  )
}

///|
/// - **Upstream**: `effect/http/HttpClient.HttpClient.del`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpClient#HttpClient
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http/HttpClient.ts#L72
pub fn[R] HttpClient::del(
  self : HttpClient,
  url : String,
) -> @Effect.Effect[HttpClientResponse, HttpClientError, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map_error(
      ffi_client_method(@ffi.js(self), "del", url),
      decode_http_error,
    ),
  )
}

///|
/// - **Upstream**: `effect/http/HttpClient.HttpClient.head`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpClient#HttpClient
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http/HttpClient.ts#L72
pub fn[R] HttpClient::head(
  self : HttpClient,
  url : String,
) -> @Effect.Effect[HttpClientResponse, HttpClientError, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map_error(
      ffi_client_method(@ffi.js(self), "head", url),
      decode_http_error,
    ),
  )
}

///|
/// - **Upstream**: `effect/http/HttpClient.filterStatusOk`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpClient#filterStatusOk
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http/HttpClient.ts#L758
pub fn HttpClient::filter_status_ok(self : HttpClient) -> HttpClient {
  ffi_client_filter_status_ok(@ffi.js(self)).cast()
}

///|
/// - **Upstream**: `effect/http/HttpClient.mapRequest`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpClient#mapRequest
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http/HttpClient.ts#L942
pub fn HttpClient::map_request(
  self : HttpClient,
  f : (HttpClientRequest) -> HttpClientRequest,
) -> HttpClient {
  ffi_client_map_request(@ffi.js(self), fn(r) { @ffi.js(f(r.cast())) }).cast()
}

///|
/// - **Upstream**: `effect/http/HttpClient.followRedirects`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpClient#followRedirects
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http/HttpClient.ts#L2858
pub fn HttpClient::follow_redirects(
  self : HttpClient,
  max_redirects? : Int32,
) -> HttpClient {
  ffi_client_follow_redirects(@ffi.js(self), max_redirects).cast()
}

///|
/// Create a custom `HttpClient` from a request handler (`HttpClient.make`).
///
/// - **Upstream**: `effect/http/HttpClient.make`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpClient#make
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http/HttpClient.ts#L820
pub fn HttpClient::make(
  handler : (HttpClientRequest) -> Result[HttpClientResponse, String],
) -> HttpClient {
  ffi_client_make(fn(raw_req) {
    @ffi.ffi_suspend(fn() {
      let req : HttpClientRequest = raw_req.cast()
      match handler(req) {
        Ok(res) => @ffi.ffi_succeed(@ffi.js(res))
        Err(msg) =>
          @ffi.ffi_flat_map(
            @ffi.ffi_promise(fn() {
              ffi_fail_transport_http_error(raw_req, msg)
            }),
            @ffi.ffi_fail,
          )
      }
    })
  }).cast()
}

///|
/// - **Upstream**: `effect/http/FetchHttpClient.layer`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/FetchHttpClient#layer
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http/FetchHttpClient.ts#L254
pub fn[E, RIn] layer(
  client : HttpClient,
) -> @Effect.Layer[@Effect.Provided[HttpClient], E, RIn] {
  @Effect.Layer::succeed(client)
}

///|
/// Web `fetch`-backed `HttpClient` layer (`FetchHttpClient.layer`).
///
/// - **Upstream**: `effect/http/FetchHttpClient.layer`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/FetchHttpClient#layer
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http/FetchHttpClient.ts#L254
pub fn[E, RIn] fetch_layer_async() -> @Effect.Layer[
  @Effect.Provided[HttpClient],
  E,
  RIn,
] {
  @Effect.Layer::unsafe_from_promise(ffi_import_fetch_layer)
}

///|
/// An empty `GET` `HttpClientRequest` with no URL, query parameters, hash, headers, or body.
///
/// - **Upstream**: `effect/http/HttpClientRequest.empty`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpClientRequest#empty
pub fn HttpClientRequest::empty() -> HttpClientRequest {
  ffi_req_empty().cast()
}

///|
/// Return the URL hash fragment of an `HttpClientRequest`, if set.
///
/// - **Upstream**: `effect/http/HttpClientRequest.HttpClientRequest.hash`
pub fn HttpClientRequest::hash(self : HttpClientRequest) -> String? {
  let o = ffi_req_hash(@ffi.js(self))
  if @ffi.ffi_option_is_some(o) {
    Some(@ffi.ffi_option_value(o).cast())
  } else {
    None
  }
}

///|
/// Return the structured `HttpBody` attached to this `HttpClientRequest`.
///
/// - **Upstream**: `effect/http/HttpClientRequest.HttpClientRequest.body`
pub fn HttpClientRequest::body(self : HttpClientRequest) -> HttpBody {
  ffi_req_body(@ffi.js(self)).cast()
}

///|
/// Return the parsed `Cookies` jar carried on this `HttpClientResponse`.
///
/// - **Upstream**: `effect/http/HttpClientResponse.HttpClientResponse.cookies`
pub fn HttpClientResponse::cookies(self : HttpClientResponse) -> Cookies {
  ffi_res_cookies(@ffi.js(self)).cast()
}

///|
/// Return the `HttpClientRequest` associated with this `HttpClientResponse`.
///
/// - **Upstream**: `effect/http/HttpClientResponse.HttpClientResponse.request`
pub fn HttpClientResponse::request(
  self : HttpClientResponse,
) -> HttpClientRequest {
  ffi_res_request(@ffi.js(self)).cast()
}

///|
/// Return the original pre-rewrite URL string from an `HttpServerRequest`.
///
/// - **Upstream**: `effect/http/HttpServerRequest.HttpServerRequest.originalUrl`
pub fn HttpServerRequest::original_url(self : HttpServerRequest) -> String {
  ffi_srv_req_original_url(@ffi.js(self))
}

///|
/// Return the request protocol (`"http"` or `"https"`), if known on this `HttpServerRequest`.
///
/// - **Upstream**: `effect/http/HttpServerRequest.HttpServerRequest.protocol`
pub fn HttpServerRequest::protocol(self : HttpServerRequest) -> String? {
  let raw = ffi_srv_req_protocol(@ffi.js(self))
  if @ffi.ffi_is_undefined(raw) {
    None
  } else {
    Some(raw.cast())
  }
}

///|
/// Return the peer network address reported for this `HttpServerRequest`, if available.
///
/// - **Upstream**: `effect/http/HttpServerRequest.HttpServerRequest.peerAddress`
pub fn HttpServerRequest::peer_address(self : HttpServerRequest) -> String? {
  let o = ffi_srv_req_peer_address(@ffi.js(self))
  if @ffi.ffi_option_is_some(o) {
    Some(@ffi.ffi_option_value(o).cast())
  } else {
    None
  }
}

///|
/// Log the bound address of the ambient `HttpServer` service (`HttpServer.logAddress`).
///
/// - **Upstream**: `effect/http/HttpServer.logAddress`
pub fn[E, R : HasHttpServer] http_server_log_address() -> @Effect.Effect[
  Unit,
  E,
  R,
] {
  let _cap : (R) -> @Effect.Provided[HttpServer] = HasHttpServer::http_server_cap
  ignore(_cap)
  @Effect.unsafe_from_js(ffi_http_server_log_address())
}
