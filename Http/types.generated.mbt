// Generated auxiliary types and named string-union enums by scripts/gen-effect.mjs for Http. Do not edit.

///|
/// - **Extension**: Generated opaque handle for `Http`.
#external
pub type BaseConfig

///|
/// - **Extension**: Generated opaque handle for `Http`.
#external
pub type Channel

///|
/// - **Extension**: Generated opaque handle for `Http`.
#external
pub type Compression

///|
/// - **Extension**: Generated opaque handle for `Http`.
#external
pub type Cookie

///|
/// Read the `name` field of `Cookie`.
///
/// - **Upstream**: `effect/http/Cookies.Cookie.name`
/// - **TS Signature**: `name: string`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/Cookies#Cookie
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http/Cookies.ts#L70
pub fn Cookie::name(self : Cookie) -> String {
  ffi_get_cookie_name(self)
}

///|
/// Read the `value` field of `Cookie`.
///
/// - **Upstream**: `effect/http/Cookies.Cookie.value`
/// - **TS Signature**: `value: string`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/Cookies#Cookie
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http/Cookies.ts#L71
pub fn Cookie::value(self : Cookie) -> String {
  ffi_get_cookie_value(self)
}

///|
/// Read the `valueEncoded` field of `Cookie`.
///
/// - **Upstream**: `effect/http/Cookies.Cookie.valueEncoded`
/// - **TS Signature**: `valueEncoded: string`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/Cookies#Cookie
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http/Cookies.ts#L72
pub fn Cookie::value_encoded(self : Cookie) -> String {
  ffi_get_cookie_value_encoded(self)
}

///|
/// - **Extension**: Generated opaque handle for `Http`.
#external
pub type Cookies

///|
/// Read the `cookies` field of `Cookies`.
///
/// - **Upstream**: `effect/http/Cookies.Cookies.cookies`
/// - **TS Signature**: `cookies: ReadonlyRecord<string, Cookie>`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/Cookies#Cookies
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http/Cookies.ts#L49
pub fn Cookies::cookies(self : Cookies) -> Map[String, Cookie] {
  @ffi.ffi_record_to_map(ffi_get_cookies_cookies(self), fn(_mv0) { _mv0.cast() })
}

///|
/// - **Extension**: Generated opaque handle for `Http`.
#external
pub type CookiesCookiesItem

///|
/// - **Extension**: Generated opaque handle for `Http`.
#external
pub type CookiesError

///|
/// - **Extension**: Generated opaque handle for `Http`.
#external
pub type Etag

///|
/// - **Extension**: Generated opaque handle for `Http`.
#external
pub type ExternalSpan

///|
/// Read the `_tag` field of `ExternalSpan`.
///
/// - **Upstream**: `effect/Tracer.ExternalSpan._tag`
/// - **TS Signature**: `_tag: "ExternalSpan"`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Tracer#ExternalSpan
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Tracer.ts#L208
pub fn ExternalSpan::tag(self : ExternalSpan) -> String {
  ffi_get_external_span_tag(self)
}

///|
/// Read the `spanId` field of `ExternalSpan`.
///
/// - **Upstream**: `effect/Tracer.ExternalSpan.spanId`
/// - **TS Signature**: `spanId: string`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Tracer#ExternalSpan
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Tracer.ts#L209
pub fn ExternalSpan::span_id(self : ExternalSpan) -> String {
  ffi_get_external_span_span_id(self)
}

///|
/// Read the `traceId` field of `ExternalSpan`.
///
/// - **Upstream**: `effect/Tracer.ExternalSpan.traceId`
/// - **TS Signature**: `traceId: string`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Tracer#ExternalSpan
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Tracer.ts#L210
pub fn ExternalSpan::trace_id(self : ExternalSpan) -> String {
  ffi_get_external_span_trace_id(self)
}

///|
/// Read the `sampled` field of `ExternalSpan`.
///
/// - **Upstream**: `effect/Tracer.ExternalSpan.sampled`
/// - **TS Signature**: `sampled: boolean`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Tracer#ExternalSpan
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Tracer.ts#L211
pub fn ExternalSpan::sampled(self : ExternalSpan) -> Bool {
  @ffi.ffi_to_bool(ffi_get_external_span_sampled(self))
}

///|
/// Read the `annotations` field of `ExternalSpan`.
///
/// - **Upstream**: `effect/Tracer.ExternalSpan.annotations`
/// - **TS Signature**: `annotations: Context<never>`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Tracer#ExternalSpan
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Tracer.ts#L212
pub fn ExternalSpan::annotations(self : ExternalSpan) -> @Effect.Context {
  ffi_get_external_span_annotations(self).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Http`.
#external
pub type File

///|
/// - **Extension**: Generated opaque handle for `Http`.
#external
pub type FileLike

///|
/// - **Extension**: Generated opaque handle for `Http`.
#external
pub type FormData

///|
/// - **Extension**: Generated opaque handle for `Http`.
#external
pub type FormDataInput

///|
/// - **Extension**: Generated opaque handle for `Http`.
#external
pub type HeaderParseError

///|
/// - **Extension**: Generated opaque handle for `Http`.
#external
pub type HeadersRedactOutVal

///|
/// - **Extension**: Generated opaque handle for `Http`.
#external
pub type HttpBody

///|
/// - **Extension**: Generated opaque handle for `Http`.
#external
pub type HttpBodyJsonSchemaOut

///|
/// - **Extension**: Generated opaque handle for `Http`.
#external
pub type HttpClientOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `Http`.
#external
pub type HttpClientRequestMakeOut

///|
/// - **Extension**: Generated opaque handle for `Http`.
#external
pub type HttpClientRequestOptions

///|
/// Construct a `HttpClientRequestOptions` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn HttpClientRequestOptions::from_json(
  json : Json,
) -> HttpClientRequestOptions {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Http`.
#external
pub type HttpClientRequestOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `Http`.
#external
pub type HttpClientResponseMatchStatusOut

///|
/// - **Extension**: Generated opaque handle for `Http`.
#external
pub type HttpClientResponseSchemaBodyUrlParamsOut

///|
/// - **Extension**: Generated opaque handle for `Http`.
#external
pub type HttpClientResponseSchemaHeadersOut

///|
/// - **Extension**: Generated opaque handle for `Http`.
#external
pub type HttpClientResponseSchemaJsonOut

///|
/// - **Extension**: Generated opaque handle for `Http`.
#external
pub type HttpClientResponseSchemaNoBodyOut

///|
/// - **Extension**: Generated opaque handle for `Http`.
#external
pub type HttpConfig

///|
/// - **Extension**: Generated opaque handle for `Http`.
#external
pub type HttpEffectHandler

///|
/// - **Extension**: Generated opaque handle for `Http`.
#external
pub type HttpEffectOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `Http`.
#external
pub type HttpEffectToWebHandlerLayerOut

///|
/// - **Extension**: Generated opaque handle for `Http`.
#external
pub type HttpEffectToWebHandlerLayerWithOut

///|
/// - **Extension**: Generated opaque handle for `Http`.
#external
pub type HttpEffectToWebHandlerWithOut

///|
/// - **Extension**: Generated opaque handle for `Http`.
#external
pub type HttpIncomingMessage

///|
/// - **Extension**: Generated opaque handle for `Http`.
#external
pub type HttpIncomingMessageSchemaBodyJsonOut

///|
/// - **Extension**: Generated opaque handle for `Http`.
#external
pub type HttpIncomingMessageSchemaBodyUrlParamsOut

///|
/// - **Extension**: Generated opaque handle for `Http`.
#external
pub type HttpIncomingMessageSchemaHeadersOut

///|
/// - **Extension**: Generated opaque handle for `Http`.
#external
pub type HttpMiddleware

///|
/// - **Extension**: Generated opaque handle for `Http`.
#external
pub type HttpMiddlewareCompressionOut

///|
/// - **Extension**: Generated opaque handle for `Http`.
#external
pub type HttpMiddlewareCorsOut

///|
/// - **Extension**: Generated opaque handle for `Http`.
#external
pub type HttpMiddlewareDecompressionOut

///|
/// - **Extension**: Generated opaque handle for `Http`.
#external
pub type HttpMiddlewareXForwardedHeadersOut

///|
/// - **Extension**: Generated opaque handle for `Http`.
#external
pub type HttpObject

///|
/// - **Extension**: Generated opaque handle for `Http`.
#external
pub type HttpPlatformCompressionTransformWebOut

///|
/// - **Extension**: Generated opaque handle for `Http`.
#external
pub type HttpPlatformImpl

///|
/// - **Extension**: Generated opaque handle for `Http`.
#external
pub type HttpPlatformMakeResult

///|
/// - **Extension**: Generated opaque handle for `Http`.
#external
pub type HttpPlatformOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `Http`.
#external
pub type HttpServerError

///|
/// - **Extension**: Generated opaque handle for `Http`.
#external
pub type HttpServerErrorCauseResponseResult

///|
/// - **Extension**: Generated opaque handle for `Http`.
#external
pub type HttpServerErrorCauseResponseStrippedOut

///|
/// - **Extension**: Generated opaque handle for `Http`.
#external
pub type HttpServerRequestOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `Http`.
#external
pub type HttpServerRequestSchemaBodyFormJsonOut

///|
/// - **Extension**: Generated opaque handle for `Http`.
#external
pub type HttpServerResponse

///|
/// Read the `status` field of `HttpServerResponse`.
///
/// - **Upstream**: `effect/http/HttpServerResponse.HttpServerResponse.status`
/// - **TS Signature**: `status: number`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpServerResponse#HttpServerResponse
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http/HttpServerResponse.ts#L61
pub fn HttpServerResponse::status(self : HttpServerResponse) -> Int32 {
  @ffi.ffi_to_int32(ffi_get_http_server_response_status(self))
}

///|
/// Read the `statusText` field of `HttpServerResponse`.
///
/// - **Upstream**: `effect/http/HttpServerResponse.HttpServerResponse.statusText`
/// - **TS Signature**: `statusText?: string | undefined`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpServerResponse#HttpServerResponse
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http/HttpServerResponse.ts#L62
pub fn HttpServerResponse::status_text(self : HttpServerResponse) -> String? {
  let _jo0 = ffi_get_http_server_response_status_text(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `headers` field of `HttpServerResponse`.
///
/// - **Upstream**: `effect/http/HttpServerResponse.HttpServerResponse.headers`
/// - **TS Signature**: `headers: Headers`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpServerResponse#HttpServerResponse
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http/HttpServerResponse.ts#L63
pub fn HttpServerResponse::headers(self : HttpServerResponse) -> Headers {
  ffi_get_http_server_response_headers(self)
}

///|
/// Read the `cookies` field of `HttpServerResponse`.
///
/// - **Upstream**: `effect/http/HttpServerResponse.HttpServerResponse.cookies`
/// - **TS Signature**: `cookies: Cookies`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpServerResponse#HttpServerResponse
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http/HttpServerResponse.ts#L64
pub fn HttpServerResponse::cookies(self : HttpServerResponse) -> Cookies {
  ffi_get_http_server_response_cookies(self)
}

///|
/// Read the `body` field of `HttpServerResponse`.
///
/// - **Upstream**: `effect/http/HttpServerResponse.HttpServerResponse.body`
/// - **TS Signature**: `body: HttpBody`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpServerResponse#HttpServerResponse
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http/HttpServerResponse.ts#L65
pub fn HttpServerResponse::body(self : HttpServerResponse) -> HttpBody {
  ffi_get_http_server_response_body(self)
}

///|
/// - **Extension**: Generated opaque handle for `Http`.
#external
pub type HttpServerResponseCookiesItem

///|
/// - **Extension**: Generated opaque handle for `Http`.
#external
pub type HttpServerResponseSchemaJsonOut

///|
/// - **Extension**: Generated opaque handle for `Http`.
#external
pub type HttpStatusFromLiteralOut

///|
/// - **Extension**: Generated opaque handle for `Http`.
#external
pub type IllegalArgumentError

///|
/// - **Extension**: Generated opaque handle for `Http`.
#external
pub type MultipartError

///|
/// - **Extension**: Generated opaque handle for `Http`.
#external
pub type MultipartSchemaJsonOut

///|
/// - **Extension**: Generated opaque handle for `Http`.
#external
pub type MultipartSchemaPersistedOut

///|
/// - **Extension**: Generated opaque handle for `Http`.
#external
pub type Outcome

///|
/// - **Extension**: Generated opaque handle for `Http`.
#external
pub type Parser

///|
/// - **Extension**: Generated opaque handle for `Http`.
#external
pub type Part

///|
/// - **Extension**: Generated opaque handle for `Http`.
#external
pub type PartInfo

///|
/// Construct a `PartInfo` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn PartInfo::from_json(json : Json) -> PartInfo {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Http`.
#external
pub type Persisted

///|
/// - **Extension**: Generated opaque handle for `Http`.
#external
pub type Preprocess

///|
/// - **Extension**: Generated opaque handle for `Http`.
#external
pub type PreResponseHandler

///|
/// - **Extension**: Generated opaque handle for `Http`.
#external
pub type ProblemDetails

///|
/// - **Extension**: Generated opaque handle for `Http`.
#external
pub type Provided

///|
/// - **Extension**: Generated opaque handle for `Http`.
#external
pub type ReadonlySet

///|
/// - **Extension**: Generated opaque handle for `Http`.
#external
pub type RedactedSecret

///|
/// - **Extension**: Generated opaque handle for `Http`.
#external
pub type Request

///|
/// - **Extension**: Generated opaque handle for `Http`.
#external
pub type RequestError

///|
/// - **Extension**: Generated opaque handle for `Http`.
#external
pub type Respondable

///|
/// - **Extension**: Generated opaque handle for `Http`.
#external
pub type Response

///|
/// - **Extension**: Generated opaque handle for `Http`.
#external
pub type RetryAfter

///|
/// - **Extension**: Generated opaque handle for `Http`.
#external
pub type Router

///|
/// - **Extension**: Generated opaque handle for `Http`.
#external
pub type TrustedProxyOptions

///|
/// - **Extension**: Generated opaque handle for `Http`.
#external
pub type UrlError

///|
/// - **Extension**: Generated opaque handle for `Http`.
#external
pub type UrlParamsFItem

///|
/// - **Extension**: Generated opaque handle for `Http`.
#external
pub type UrlParamsParamsItem

///|
/// - **Extension**: Generated opaque handle for `Http`.
#external
pub type UrlParamsRedactOut

///|
/// - **Extension**: Generated opaque handle for `Http`.
#external
pub type With

///|
/// String-literal union `CompressionAlgorithm` from `effect/http/HttpClientRequest`.
///
/// - **Extension**: Generated named string-union enum for `Http`.
#derive(Eq)
pub(all) enum CompressionAlgorithm {
  Deflate
  Gzip
}

///|
pub extend CompressionAlgorithm with Eq::{equal, not_equal}

///|
pub impl Show for CompressionAlgorithm with fn output(self, logger) {
  let s = match self {
    Deflate => "deflate"
    Gzip => "gzip"
  }
  logger.write_string(s)
}

///|
pub extend CompressionAlgorithm with Show::{to_string, output}

///|
/// Parse an upstream string literal into `CompressionAlgorithm`.
///
/// - **Extension**: Generated enum string parser.
pub fn CompressionAlgorithm::from_string(s : String) -> CompressionAlgorithm? {
  match s {
    "deflate" => Some(Deflate)
    "gzip" => Some(Gzip)
    _ => None
  }
}

///|
/// String-literal union `HttpMethod` from `effect/http/HttpMethod`.
///
/// - **Extension**: Generated named string-union enum for `Http`.
#derive(Eq)
pub(all) enum HttpMethod {
  DELETE
  GET
  HEAD
  OPTIONS
  PATCH
  POST
  PUT
  QUERY
  TRACE
}

///|
pub extend HttpMethod with Eq::{equal, not_equal}

///|
pub impl Show for HttpMethod with fn output(self, logger) {
  let s = match self {
    DELETE => "DELETE"
    GET => "GET"
    HEAD => "HEAD"
    OPTIONS => "OPTIONS"
    PATCH => "PATCH"
    POST => "POST"
    PUT => "PUT"
    QUERY => "QUERY"
    TRACE => "TRACE"
  }
  logger.write_string(s)
}

///|
pub extend HttpMethod with Show::{to_string, output}

///|
/// Parse an upstream string literal into `HttpMethod`.
///
/// - **Extension**: Generated enum string parser.
pub fn HttpMethod::from_string(s : String) -> HttpMethod? {
  match s {
    "DELETE" => Some(DELETE)
    "GET" => Some(GET)
    "HEAD" => Some(HEAD)
    "OPTIONS" => Some(OPTIONS)
    "PATCH" => Some(PATCH)
    "POST" => Some(POST)
    "PUT" => Some(PUT)
    "QUERY" => Some(QUERY)
    "TRACE" => Some(TRACE)
    _ => None
  }
}
