// Hand-written metadata getters for HttpBody (Phase 11A.2).

///|
extern "js" fn ffi_http_body_tag(body : HttpBody) -> String =
  #| (b) => b._tag

///|
extern "js" fn ffi_http_body_content_type(body : HttpBody) -> @ffi.Js =
  #| (b) => b.contentType

///|
extern "js" fn ffi_http_body_content_length(body : HttpBody) -> @ffi.Js =
  #| (b) => (b && typeof b.contentLength === "number" && Number.isFinite(b.contentLength)) ? b.contentLength : undefined

///|
/// Variant tag of this `HttpBody` (`"Empty"`, `"Raw"`, `"Uint8Array"`,
/// `"FormData"`, or `"Stream"`) (`body._tag`).
///
/// - **Extension**: MoonBit union-tag getter for `effect/http/HttpBody.HttpBody`.
pub fn HttpBody::tag(self : HttpBody) -> String {
  ffi_http_body_tag(self)
}

///|
/// Optional MIME `Content-Type` carried by this `HttpBody` (`body.contentType`).
///
/// - **Extension**: MoonBit metadata getter for `effect/http/HttpBody.HttpBody`.
pub fn HttpBody::content_type(self : HttpBody) -> String? {
  let v = ffi_http_body_content_type(self)
  if @ffi.ffi_is_nullish(v) {
    None
  } else {
    Some(v.cast())
  }
}

///|
/// Optional byte length carried by this `HttpBody` (`body.contentLength`).
///
/// - **Extension**: MoonBit metadata getter for `effect/http/HttpBody.HttpBody`.
pub fn HttpBody::content_length(self : HttpBody) -> Double? {
  let v = ffi_http_body_content_length(self)
  if @ffi.ffi_is_nullish(v) {
    None
  } else {
    Some(v.cast())
  }
}
