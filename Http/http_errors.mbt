// Typed bindings for Http error/reason classes, HttpBody classes, and Multipart schemas.

///|
fn[A] opt_js(v : A?) -> @ffi.Js {
  match v {
    Some(x) => @ffi.js(x)
    None => @ffi.ffi_undefined()
  }
}

// ---- Cookies: empty & CookiesErrorReason ---------------------------------------

///|
/// An empty `Cookies` collection (`Cookies.empty`).
///
/// - **Upstream**: `effect/http/Cookies.empty`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/Cookies#empty
pub fn Cookies::empty() -> Cookies {
  cookies_from_readonly_record(Map([]))
}

///|
/// Reason payload carried by `CookiesError` (`Cookies.CookiesErrorReason`).
///
/// - **Upstream**: `effect/http/Cookies.CookiesErrorReason`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/Cookies#CookiesErrorReason
#external
pub type CookiesErrorReason

///|
/// Construct a `CookiesErrorReason` with `_tag` (one of `"InvalidCookieName"`,
/// `"InvalidCookieValue"`, `"InvalidCookieDomain"`, `"InvalidCookiePath"`,
/// `"CookieInfinityMaxAge"`) and an optional `cause`.
///
/// - **Upstream**: `effect/http/Cookies.CookiesErrorReason`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/Cookies#CookiesErrorReason
pub fn CookiesErrorReason::make(
  tag : String,
  cause? : @Schema.Unknown,
) -> CookiesErrorReason {
  ffi_mod_new1(
    "effect/http/Cookies",
    "CookiesErrorReason",
    ffi_make_error_props(tag, @ffi.ffi_undefined(), opt_js(cause)),
  ).cast()
}

///|
/// Read the `_tag` discriminant of a `CookiesErrorReason`.
///
/// - **Extension**: MoonBit accessor for `effect/http/Cookies.CookiesErrorReason`.
pub fn CookiesErrorReason::tag(self : CookiesErrorReason) -> String {
  @ffi.ffi_get_string(@ffi.js(self), "_tag")
}

///|
/// Read the `reason` field of a `CookiesError`.
///
/// - **Extension**: MoonBit accessor for `effect/http/Cookies.CookiesError`.
pub fn CookiesError::reason(self : CookiesError) -> CookiesErrorReason {
  @ffi.ffi_get(@ffi.js(self), "reason").cast()
}

// ---- Headers: HeaderParseErrorReason -------------------------------------------

///|
/// Reason payload carried by `HeaderParseError` (`Headers.HeaderParseErrorReason`).
///
/// - **Upstream**: `effect/http/Headers.HeaderParseErrorReason`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/Headers#HeaderParseErrorReason
#external
pub type HeaderParseErrorReason

///|
/// Construct a `HeaderParseErrorReason` with `_tag` (`"InvalidHttpDate"` or
/// `"InvalidRetryAfter"`) and the rejected `input` string.
///
/// - **Upstream**: `effect/http/Headers.HeaderParseErrorReason`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/Headers#HeaderParseErrorReason
pub fn HeaderParseErrorReason::make(
  tag : String,
  input : String,
) -> HeaderParseErrorReason {
  ffi_mod_new1(
    "effect/http/Headers",
    "HeaderParseErrorReason",
    ffi_make_error_props(tag, @ffi.js(input), @ffi.ffi_undefined()),
  ).cast()
}

///|
/// Read the `_tag` discriminant of a `HeaderParseErrorReason`.
///
/// - **Extension**: MoonBit accessor for `effect/http/Headers.HeaderParseErrorReason`.
pub fn HeaderParseErrorReason::tag(self : HeaderParseErrorReason) -> String {
  @ffi.ffi_get_string(@ffi.js(self), "_tag")
}

///|
/// Read the rejected `input` string of a `HeaderParseErrorReason`.
///
/// - **Extension**: MoonBit accessor for `effect/http/Headers.HeaderParseErrorReason`.
pub fn HeaderParseErrorReason::input(self : HeaderParseErrorReason) -> String {
  @ffi.ffi_get_string(@ffi.js(self), "input")
}

///|
/// Read the `reason` field of a `HeaderParseError`.
///
/// - **Extension**: MoonBit accessor for `effect/http/Headers.HeaderParseError`.
pub fn HeaderParseError::reason(
  self : HeaderParseError,
) -> HeaderParseErrorReason {
  @ffi.ffi_get(@ffi.js(self), "reason").cast()
}

// ---- HttpBody: empty, Empty, Raw, Uint8Array, Stream, HttpBodyError ------------

///|
/// Empty HTTP body singleton (`HttpBody.empty`).
///
/// - **Upstream**: `effect/http/HttpBody.empty`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpBody#empty
pub fn body_empty() -> HttpBody {
  ffi_mod_export("effect/http/HttpBody", "empty").cast()
}

///|
/// Construct an empty `HttpBody` instance (`new HttpBody.Empty()`).
///
/// - **Upstream**: `effect/http/HttpBody.Empty`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpBody#Empty
pub fn body_new_empty() -> HttpBody {
  ffi_mod_new1("effect/http/HttpBody", "Empty", @ffi.ffi_undefined()).cast()
}

///|
/// Construct a raw `HttpBody` instance (`new HttpBody.Raw(...)`).
///
/// - **Upstream**: `effect/http/HttpBody.Raw`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpBody#Raw
pub fn[V] body_new_raw(
  body : V,
  content_type? : String,
  content_length? : Double,
) -> HttpBody {
  ffi_mod_new3(
    "effect/http/HttpBody",
    "Raw",
    @ffi.js(body),
    opt_js(content_type),
    opt_js(content_length),
  ).cast()
}

///|
/// Construct a byte-array `HttpBody` instance (`new HttpBody.Uint8Array(...)`).
///
/// - **Upstream**: `effect/http/HttpBody.Uint8Array`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpBody#Uint8Array
pub fn body_new_uint8_array(
  body : Bytes?,
  content_type : String,
  content_length : Double,
  text? : String,
) -> HttpBody {
  ffi_mod_new4(
    "effect/http/HttpBody",
    "Uint8Array",
    opt_js(body),
    @ffi.js(content_type),
    @ffi.js(content_length),
    opt_js(text),
  ).cast()
}

///|
/// Construct a streaming `HttpBody` instance (`new HttpBody.Stream(...)`).
///
/// - **Upstream**: `effect/http/HttpBody.Stream`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpBody#Stream
pub fn[E] body_new_stream(
  stream : @Stream.Stream[Bytes, E, @Effect.NoEnv],
  content_type : String,
  content_length? : Double,
) -> HttpBody {
  ffi_mod_new3(
    "effect/http/HttpBody",
    "Stream",
    @ffi.js(stream),
    @ffi.js(content_type),
    opt_js(content_length),
  ).cast()
}

///|
/// Error raised when serializing an `HttpBody` fails (`HttpBody.HttpBodyError`).
///
/// - **Upstream**: `effect/http/HttpBody.HttpBodyError`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpBody#HttpBodyError
#external
pub type HttpBodyError

///|
/// Construct an `HttpBodyError` (`new HttpBody.HttpBodyError(...)`).
///
/// - **Upstream**: `effect/http/HttpBody.HttpBodyError`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpBody#HttpBodyError
pub fn HttpBodyError::make(
  reason_tag : String,
  issue? : @Schema.Unknown,
  cause? : @Schema.Unknown,
) -> HttpBodyError {
  ffi_mod_new1(
    "effect/http/HttpBody",
    "HttpBodyError",
    ffi_make_http_body_error_props(reason_tag, opt_js(issue), opt_js(cause)),
  ).cast()
}

///|
/// Read the `reason._tag` discriminant of an `HttpBodyError`.
///
/// - **Extension**: MoonBit accessor for `effect/http/HttpBody.HttpBodyError`.
pub fn HttpBodyError::reason_tag(self : HttpBodyError) -> String {
  @ffi.ffi_get_string(@ffi.ffi_get(@ffi.js(self), "reason"), "_tag")
}

// ---- HttpClientError: classes and redaction helpers ----------------------------

///|
/// Transport failure reason (`HttpClientError.TransportError`).
///
/// - **Upstream**: `effect/http/HttpClientError.TransportError`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpClientError#TransportError
#external
pub type TransportError

///|
/// Construct a `TransportError` (`new HttpClientError.TransportError(...)`).
///
/// - **Upstream**: `effect/http/HttpClientError.TransportError`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpClientError#TransportError
pub fn TransportError::make(
  request : HttpClientRequest,
  description? : String,
  cause? : @Schema.Unknown,
) -> TransportError {
  ffi_mod_new1(
    "effect/http/HttpClientError",
    "TransportError",
    ffi_make_hce_props(
      @ffi.js(request),
      @ffi.ffi_undefined(),
      opt_js(description),
      opt_js(cause),
    ),
  ).cast()
}

///|
/// Read the formatted message of a `TransportError`.
///
/// - **Extension**: MoonBit accessor for `effect/http/HttpClientError.TransportError`.
pub fn TransportError::message(self : TransportError) -> String {
  @ffi.ffi_get_string(@ffi.js(self), "message")
}

///|
/// Request encoding failure reason (`HttpClientError.EncodeError`).
///
/// - **Upstream**: `effect/http/HttpClientError.EncodeError`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpClientError#EncodeError
#external
pub type EncodeError

///|
/// Construct an `EncodeError` (`new HttpClientError.EncodeError(...)`).
///
/// - **Upstream**: `effect/http/HttpClientError.EncodeError`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpClientError#EncodeError
pub fn EncodeError::make(
  request : HttpClientRequest,
  description? : String,
  cause? : @Schema.Unknown,
) -> EncodeError {
  ffi_mod_new1(
    "effect/http/HttpClientError",
    "EncodeError",
    ffi_make_hce_props(
      @ffi.js(request),
      @ffi.ffi_undefined(),
      opt_js(description),
      opt_js(cause),
    ),
  ).cast()
}

///|
/// Read the formatted message of an `EncodeError`.
///
/// - **Extension**: MoonBit accessor for `effect/http/HttpClientError.EncodeError`.
pub fn EncodeError::message(self : EncodeError) -> String {
  @ffi.ffi_get_string(@ffi.js(self), "message")
}

///|
/// Invalid URL failure reason (`HttpClientError.InvalidUrlError`).
///
/// - **Upstream**: `effect/http/HttpClientError.InvalidUrlError`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpClientError#InvalidUrlError
#external
pub type InvalidUrlError

///|
/// Construct an `InvalidUrlError` (`new HttpClientError.InvalidUrlError(...)`).
///
/// - **Upstream**: `effect/http/HttpClientError.InvalidUrlError`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpClientError#InvalidUrlError
pub fn InvalidUrlError::make(
  request : HttpClientRequest,
  description? : String,
  cause? : @Schema.Unknown,
) -> InvalidUrlError {
  ffi_mod_new1(
    "effect/http/HttpClientError",
    "InvalidUrlError",
    ffi_make_hce_props(
      @ffi.js(request),
      @ffi.ffi_undefined(),
      opt_js(description),
      opt_js(cause),
    ),
  ).cast()
}

///|
/// Read the formatted message of an `InvalidUrlError`.
///
/// - **Extension**: MoonBit accessor for `effect/http/HttpClientError.InvalidUrlError`.
pub fn InvalidUrlError::message(self : InvalidUrlError) -> String {
  @ffi.ffi_get_string(@ffi.js(self), "message")
}

///|
/// Non-2xx status code failure reason (`HttpClientError.StatusCodeError`).
///
/// - **Upstream**: `effect/http/HttpClientError.StatusCodeError`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpClientError#StatusCodeError
#external
pub type StatusCodeError

///|
/// Construct a `StatusCodeError` (`new HttpClientError.StatusCodeError(...)`).
///
/// - **Upstream**: `effect/http/HttpClientError.StatusCodeError`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpClientError#StatusCodeError
pub fn StatusCodeError::make(
  request : HttpClientRequest,
  response : HttpClientResponse,
  description? : String,
  cause? : @Schema.Unknown,
) -> StatusCodeError {
  ffi_mod_new1(
    "effect/http/HttpClientError",
    "StatusCodeError",
    ffi_make_hce_props(
      @ffi.js(request),
      @ffi.js(response),
      opt_js(description),
      opt_js(cause),
    ),
  ).cast()
}

///|
/// Read the formatted message of a `StatusCodeError`.
///
/// - **Extension**: MoonBit accessor for `effect/http/HttpClientError.StatusCodeError`.
pub fn StatusCodeError::message(self : StatusCodeError) -> String {
  @ffi.ffi_get_string(@ffi.js(self), "message")
}

///|
/// Response decoding failure reason (`HttpClientError.DecodeError`).
///
/// - **Upstream**: `effect/http/HttpClientError.DecodeError`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpClientError#DecodeError
#external
pub type DecodeError

///|
/// Construct a `DecodeError` (`new HttpClientError.DecodeError(...)`).
///
/// - **Upstream**: `effect/http/HttpClientError.DecodeError`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpClientError#DecodeError
pub fn DecodeError::make(
  request : HttpClientRequest,
  response : HttpClientResponse,
  description? : String,
  cause? : @Schema.Unknown,
) -> DecodeError {
  ffi_mod_new1(
    "effect/http/HttpClientError",
    "DecodeError",
    ffi_make_hce_props(
      @ffi.js(request),
      @ffi.js(response),
      opt_js(description),
      opt_js(cause),
    ),
  ).cast()
}

///|
/// Read the formatted message of a `DecodeError`.
///
/// - **Extension**: MoonBit accessor for `effect/http/HttpClientError.DecodeError`.
pub fn DecodeError::message(self : DecodeError) -> String {
  @ffi.ffi_get_string(@ffi.js(self), "message")
}

///|
/// Empty response body failure reason (`HttpClientError.EmptyBodyError`).
///
/// - **Upstream**: `effect/http/HttpClientError.EmptyBodyError`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpClientError#EmptyBodyError
#external
pub type EmptyBodyError

///|
/// Construct an `EmptyBodyError` (`new HttpClientError.EmptyBodyError(...)`).
///
/// - **Upstream**: `effect/http/HttpClientError.EmptyBodyError`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpClientError#EmptyBodyError
pub fn EmptyBodyError::make(
  request : HttpClientRequest,
  response : HttpClientResponse,
  description? : String,
  cause? : @Schema.Unknown,
) -> EmptyBodyError {
  ffi_mod_new1(
    "effect/http/HttpClientError",
    "EmptyBodyError",
    ffi_make_hce_props(
      @ffi.js(request),
      @ffi.js(response),
      opt_js(description),
      opt_js(cause),
    ),
  ).cast()
}

///|
/// Read the formatted message of an `EmptyBodyError`.
///
/// - **Extension**: MoonBit accessor for `effect/http/HttpClientError.EmptyBodyError`.
pub fn EmptyBodyError::message(self : EmptyBodyError) -> String {
  @ffi.ffi_get_string(@ffi.js(self), "message")
}

///|
/// Serializable schema error representation for `HttpClientError`
/// (`HttpClientError.HttpClientErrorSchema`).
///
/// - **Upstream**: `effect/http/HttpClientError.HttpClientErrorSchema`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpClientError#HttpClientErrorSchema
#external
pub type HttpClientErrorSchema

///|
/// Construct an `HttpClientErrorSchema` with `kind` (`"EncodeError"`,
/// `"DecodeError"`, `"TransportError"`, `"InvalidUrlError"`, `"StatusCodeError"`,
/// or `"EmptyBodyError"`) and optional `cause`.
///
/// - **Upstream**: `effect/http/HttpClientError.HttpClientErrorSchema`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpClientError#HttpClientErrorSchema
pub fn HttpClientErrorSchema::make(
  kind : String,
  cause? : @Schema.Unknown,
) -> HttpClientErrorSchema {
  ffi_mod_new1(
    "effect/http/HttpClientError",
    "HttpClientErrorSchema",
    ffi_hce_schema_props(kind, opt_js(cause)),
  ).cast()
}

///|
/// Convert a `request` and upstream client error reason (or default
/// `TransportError`) into an `HttpClientErrorSchema`.
///
/// - **Extension**: MoonBit bridge for `HttpClientErrorSchema.fromHttpClientError`.
pub fn HttpClientErrorSchema::from_transport(
  request : HttpClientRequest,
  reason? : TransportError,
) -> HttpClientErrorSchema {
  ffi_hce_schema_from_error(@ffi.js(request), opt_js(reason)).cast()
}

///|
/// Read the `kind` tag of an `HttpClientErrorSchema`.
///
/// - **Extension**: MoonBit accessor for `effect/http/HttpClientError.HttpClientErrorSchema`.
pub fn HttpClientErrorSchema::kind(self : HttpClientErrorSchema) -> String {
  @ffi.ffi_get_string(@ffi.js(self), "kind")
}

///|
/// Read the formatted message of an `HttpClientErrorSchema`.
///
/// - **Extension**: MoonBit accessor for `effect/http/HttpClientError.HttpClientErrorSchema`.
pub fn HttpClientErrorSchema::message(self : HttpClientErrorSchema) -> String {
  @ffi.ffi_get_string(@ffi.js(self), "message")
}

///|
/// Add redacted query parameter names to any `HttpClientError` inside `cause`
/// (`HttpClientError.addFailureRedactedNames`).
///
/// - **Upstream**: `effect/http/HttpClientError.addFailureRedactedNames`
pub fn client_error_add_failure_redacted_names(
  cause : @Effect.CauseRaw,
  names : ArrayView[String],
) -> Unit {
  ffi_client_error_add_failure_redacted_names(
    @ffi.js(cause),
    FixedArray::from_array(names),
  )
}

///|
/// Associate redacted query parameter names with an `HttpClientResponse`
/// (`HttpClientError.addResponseRedactedNames`).
///
/// - **Upstream**: `effect/http/HttpClientError.addResponseRedactedNames`
pub fn client_error_add_response_redacted_names(
  response : HttpClientResponse,
  names : ArrayView[String],
) -> Unit {
  ffi_client_error_add_response_redacted_names(
    response,
    FixedArray::from_array(names),
  )
}

// ---- HttpServerError: error classes --------------------------------------------

///|
/// Server request parse error (`HttpServerError.RequestParseError`).
///
/// - **Upstream**: `effect/http/HttpServerError.RequestParseError`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpServerError#RequestParseError
#external
pub type RequestParseError

///|
/// Construct a `RequestParseError` (`new HttpServerError.RequestParseError(...)`).
///
/// - **Upstream**: `effect/http/HttpServerError.RequestParseError`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpServerError#RequestParseError
pub fn RequestParseError::make(
  request : HttpServerRequest,
  reason? : String,
  description? : String,
  cause? : @Schema.Unknown,
) -> RequestParseError {
  ffi_mod_new1(
    "effect/http/HttpServerError",
    "RequestParseError",
    ffi_make_hse_props(
      @ffi.js(request),
      @ffi.ffi_undefined(),
      opt_js(reason),
      opt_js(description),
      opt_js(cause),
    ),
  ).cast()
}

///|
/// Convert a `RequestParseError` into a `Respondable` handle.
///
/// - **Extension**: MoonBit `Respondable` view for `RequestParseError`.
pub fn RequestParseError::as_respondable(
  self : RequestParseError,
) -> Respondable {
  @ffi.js(self).cast()
}

///|
/// Server route-not-found error (`HttpServerError.RouteNotFound`).
///
/// - **Upstream**: `effect/http/HttpServerError.RouteNotFound`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpServerError#RouteNotFound
#external
pub type RouteNotFound

///|
/// Construct a `RouteNotFound` error (`new HttpServerError.RouteNotFound(...)`).
///
/// - **Upstream**: `effect/http/HttpServerError.RouteNotFound`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpServerError#RouteNotFound
pub fn RouteNotFound::make(
  request : HttpServerRequest,
  description? : String,
  cause? : @Schema.Unknown,
) -> RouteNotFound {
  ffi_mod_new1(
    "effect/http/HttpServerError",
    "RouteNotFound",
    ffi_make_hse_props(
      @ffi.js(request),
      @ffi.ffi_undefined(),
      @ffi.ffi_undefined(),
      opt_js(description),
      opt_js(cause),
    ),
  ).cast()
}

///|
/// Convert a `RouteNotFound` into a `Respondable` handle.
///
/// - **Extension**: MoonBit `Respondable` view for `RouteNotFound`.
pub fn RouteNotFound::as_respondable(self : RouteNotFound) -> Respondable {
  @ffi.js(self).cast()
}

///|
/// Server internal error (`HttpServerError.InternalError`).
///
/// - **Upstream**: `effect/http/HttpServerError.InternalError`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpServerError#InternalError
#external
pub type InternalError

///|
/// Construct an `InternalError` (`new HttpServerError.InternalError(...)`).
///
/// - **Upstream**: `effect/http/HttpServerError.InternalError`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpServerError#InternalError
pub fn InternalError::make(
  request : HttpServerRequest,
  description? : String,
  cause? : @Schema.Unknown,
) -> InternalError {
  ffi_mod_new1(
    "effect/http/HttpServerError",
    "InternalError",
    ffi_make_hse_props(
      @ffi.js(request),
      @ffi.ffi_undefined(),
      @ffi.ffi_undefined(),
      opt_js(description),
      opt_js(cause),
    ),
  ).cast()
}

///|
/// Convert an `InternalError` into a `Respondable` handle.
///
/// - **Extension**: MoonBit `Respondable` view for `InternalError`.
pub fn InternalError::as_respondable(self : InternalError) -> Respondable {
  @ffi.js(self).cast()
}

///|
/// Server response error (`HttpServerError.ResponseError`).
///
/// - **Upstream**: `effect/http/HttpServerError.ResponseError`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpServerError#ResponseError
#external
pub type ResponseError

///|
/// Construct a `ResponseError` (`new HttpServerError.ResponseError(...)`).
///
/// - **Upstream**: `effect/http/HttpServerError.ResponseError`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpServerError#ResponseError
pub fn ResponseError::make(
  request : HttpServerRequest,
  response : HttpServerResponse,
  description? : String,
  cause? : @Schema.Unknown,
) -> ResponseError {
  ffi_mod_new1(
    "effect/http/HttpServerError",
    "ResponseError",
    ffi_make_hse_props(
      @ffi.js(request),
      @ffi.js(response),
      @ffi.ffi_undefined(),
      opt_js(description),
      opt_js(cause),
    ),
  ).cast()
}

///|
/// Convert a `ResponseError` into a `Respondable` handle.
///
/// - **Extension**: MoonBit `Respondable` view for `ResponseError`.
pub fn ResponseError::as_respondable(self : ResponseError) -> Respondable {
  @ffi.js(self).cast()
}

///|
/// Server startup / bind error (`HttpServerError.ServeError`).
///
/// - **Upstream**: `effect/http/HttpServerError.ServeError`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpServerError#ServeError
#external
pub type ServeError

///|
/// Construct a `ServeError` (`new HttpServerError.ServeError(...)`).
///
/// - **Upstream**: `effect/http/HttpServerError.ServeError`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpServerError#ServeError
pub fn[V] ServeError::make(cause : V) -> ServeError {
  ffi_mod_new1(
    "effect/http/HttpServerError",
    "ServeError",
    ffi_make_hse_props(
      @ffi.ffi_undefined(),
      @ffi.ffi_undefined(),
      @ffi.ffi_undefined(),
      @ffi.ffi_undefined(),
      @ffi.js(cause),
    ),
  ).cast()
}

// ---- Multipart: MultipartErrorReason and PersistedFile schemas -----------------

///|
/// Reason payload carried by `MultipartError` (`Multipart.MultipartErrorReason`).
///
/// - **Upstream**: `effect/http/Multipart.MultipartErrorReason`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/Multipart#MultipartErrorReason
#external
pub type MultipartErrorReason

///|
/// Construct a `MultipartErrorReason` with `_tag` (one of `"FileTooLarge"`,
/// `"FieldTooLarge"`, `"BodyTooLarge"`, `"TooManyParts"`, `"InternalError"`,
/// `"Parse"`) and optional `cause`.
///
/// - **Upstream**: `effect/http/Multipart.MultipartErrorReason`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/Multipart#MultipartErrorReason
pub fn MultipartErrorReason::make(
  tag : String,
  cause? : @Schema.Unknown,
) -> MultipartErrorReason {
  ffi_mod_new1(
    "effect/http/Multipart",
    "MultipartErrorReason",
    ffi_make_error_props(tag, @ffi.ffi_undefined(), opt_js(cause)),
  ).cast()
}

///|
/// Read the `_tag` discriminant of a `MultipartErrorReason`.
///
/// - **Extension**: MoonBit accessor for `effect/http/Multipart.MultipartErrorReason`.
pub fn MultipartErrorReason::tag(self : MultipartErrorReason) -> String {
  @ffi.ffi_get_string(@ffi.js(self), "_tag")
}

///|
/// Read the `reason` field of a `MultipartError`.
///
/// - **Extension**: MoonBit accessor for `effect/http/Multipart.MultipartError`.
pub fn MultipartError::reason(self : MultipartError) -> MultipartErrorReason {
  @ffi.ffi_get(@ffi.js(self), "reason").cast()
}

///|
/// Persisted uploaded file metadata (`Multipart.PersistedFile`).
///
/// - **Extension**: Opaque handle for `effect/http/Multipart.PersistedFile`.
#external
pub type PersistedFile

///|
/// Read the form field key of a `PersistedFile`.
///
/// - **Extension**: MoonBit accessor for `effect/http/Multipart.PersistedFile`.
pub fn PersistedFile::key(self : PersistedFile) -> String {
  @ffi.ffi_get_string(@ffi.js(self), "key")
}

///|
/// Read the uploaded filename of a `PersistedFile`.
///
/// - **Extension**: MoonBit accessor for `effect/http/Multipart.PersistedFile`.
pub fn PersistedFile::name(self : PersistedFile) -> String {
  @ffi.ffi_get_string(@ffi.js(self), "name")
}

///|
/// Read the MIME `contentType` of a `PersistedFile`.
///
/// - **Extension**: MoonBit accessor for `effect/http/Multipart.PersistedFile`.
pub fn PersistedFile::content_type(self : PersistedFile) -> String {
  @ffi.ffi_get_string(@ffi.js(self), "contentType")
}

///|
/// Read the temporary file `path` on disk of a `PersistedFile`.
///
/// - **Extension**: MoonBit accessor for `effect/http/Multipart.PersistedFile`.
pub fn PersistedFile::path(self : PersistedFile) -> String {
  @ffi.ffi_get_string(@ffi.js(self), "path")
}

///|
/// Schema for validating a single persisted multipart file (`Multipart.PersistedFileSchema`).
///
/// - **Upstream**: `effect/http/Multipart.PersistedFileSchema`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/Multipart#PersistedFileSchema
pub fn multipart_persisted_file_schema() -> @Schema.Schema[
  PersistedFile,
  @Schema.Unknown,
] {
  ffi_mod_export("effect/http/Multipart", "PersistedFileSchema").cast()
}

///|
/// Schema for validating an array of persisted multipart files (`Multipart.FilesSchema`).
///
/// - **Upstream**: `effect/http/Multipart.FilesSchema`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/Multipart#FilesSchema
pub fn multipart_files_schema() -> @Schema.Schema[
  Array[PersistedFile],
  @Schema.Unknown,
] {
  ffi_mod_export("effect/http/Multipart", "FilesSchema").cast()
}

///|
/// Schema that decodes an array of persisted multipart files to a single file (`Multipart.SingleFileSchema`).
///
/// - **Upstream**: `effect/http/Multipart.SingleFileSchema`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/Multipart#SingleFileSchema
pub fn multipart_single_file_schema() -> @Schema.Schema[
  PersistedFile,
  @Schema.Unknown,
] {
  ffi_mod_export("effect/http/Multipart", "SingleFileSchema").cast()
}
