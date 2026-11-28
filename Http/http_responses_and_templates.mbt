// Typed bindings for HttpServerResponse HTML/keep-headers helpers, Template, and ProblemDetails.

// ---- TemplateArg & HttpServerResponse: setBodyKeepHeaders, html, htmlStream --

///|
/// Interpolated argument accepted by `Template` and `HttpServerResponse` HTML
/// helpers (plain values, `Effect`s, or `Stream`s).
///
/// - **Extension**: Typed interpolation wrapper for `effect/http/Template` and `effect/http/HttpServerResponse`.
#external
pub type TemplateArg

///|
/// Wrap a plain `String` as a `TemplateArg`.
///
/// - **Extension**: `TemplateArg` constructor for strings.
pub fn TemplateArg::text(value : String) -> TemplateArg {
  @ffi.js(value).cast()
}

///|
/// Wrap an arbitrary JS-compatible value as a `TemplateArg`.
///
/// - **Extension**: `TemplateArg` constructor for generic values.
pub fn[V] TemplateArg::from_value(value : V) -> TemplateArg {
  @ffi.js(value).cast()
}

///|
/// Wrap an `Effect` whose output renders into the template as a `TemplateArg`.
///
/// - **Extension**: `TemplateArg` constructor for `Effect` values.
pub fn[A, E, R] TemplateArg::from_effect(
  eff : @Effect.Effect[A, E, R],
) -> TemplateArg {
  @ffi.js(eff).cast()
}

///|
/// Wrap a `Stream` of chunks into a `TemplateArg` for `template_stream` /
/// `server_response_html_stream`.
///
/// - **Extension**: `TemplateArg` constructor for `Stream` values.
pub fn[A, E, R] TemplateArg::from_stream(
  stream : @Stream.Stream[A, E, R],
) -> TemplateArg {
  @ffi.js(stream).cast()
}

///|
/// Replace the response body while keeping existing headers unchanged
/// (`HttpServerResponse.setBodyKeepHeaders`).
///
/// - **Upstream**: `effect/http/HttpServerResponse.setBodyKeepHeaders`
pub fn HttpServerResponse::set_body_keep_headers(
  self : HttpServerResponse,
  body : HttpBody,
) -> HttpServerResponse {
  ffi_http_server_response_set_body_keep_headers(self, body)
}

///|
/// Create an HTML `HttpServerResponse` from a plain HTML string
/// (`HttpServerResponse.html`).
///
/// - **Upstream**: `effect/http/HttpServerResponse.html`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpServerResponse#html
pub fn server_response_html_text(html : String) -> HttpServerResponse {
  ffi_server_response_html_text(html)
}

///|
/// Render an interpolated HTML template into an `HttpServerResponse`
/// (`HttpServerResponse.html`).
///
/// - **Upstream**: `effect/http/HttpServerResponse.html`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpServerResponse#html
pub fn[R] server_response_html(
  strings : ArrayView[String],
  args : ArrayView[TemplateArg],
) -> @Effect.Effect[HttpServerResponse, @Effect.UpstreamError, R] {
  let s = FixedArray::from_array(strings)
  let raw = if args.length() == 0 {
    ffi_server_response_html_0(s)
  } else {
    let a = FixedArray::makei(args.length(), fn(i) { @ffi.js(args[i]) })
    ffi_mod_call_spread("effect/http/HttpServerResponse", "html", s, a)
  }
  @Effect.Effect::decode_upstream(@Effect.unsafe_from_js(raw))
}

///|
/// Stream an interpolated HTML template as an `HttpServerResponse`
/// (`HttpServerResponse.htmlStream`).
///
/// - **Upstream**: `effect/http/HttpServerResponse.htmlStream`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpServerResponse#htmlStream
pub fn[E, R] server_response_html_stream(
  strings : ArrayView[String],
  args : ArrayView[TemplateArg],
) -> @Effect.Effect[HttpServerResponse, E, R] {
  let s = FixedArray::from_array(strings)
  let raw = if args.length() == 0 {
    ffi_server_response_html_stream_0(s)
  } else {
    let a = FixedArray::makei(args.length(), fn(i) { @ffi.js(args[i]) })
    ffi_mod_call_spread("effect/http/HttpServerResponse", "htmlStream", s, a)
  }
  @Effect.unsafe_from_js(raw)
}

// ---- Template: make & stream ---------------------------------------------------

///|
/// Render an interpolated template string array and values/effects into a `String`
/// (`Template.make`).
///
/// - **Upstream**: `effect/http/Template.make`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/Template#make
pub fn[R] template_make(
  strings : ArrayView[String],
  args : ArrayView[TemplateArg],
) -> @Effect.Effect[String, @Effect.UpstreamError, R] {
  let s = FixedArray::from_array(strings)
  let raw = if args.length() == 0 {
    ffi_template_make_0(s)
  } else {
    let a = FixedArray::makei(args.length(), fn(i) { @ffi.js(args[i]) })
    ffi_mod_call_spread("effect/http/Template", "make", s, a)
  }
  @Effect.Effect::decode_upstream(@Effect.unsafe_from_js(raw))
}

///|
/// Stream rendered chunks of an interpolated template (`Template.stream`).
///
/// - **Upstream**: `effect/http/Template.stream`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/Template#stream
pub fn[R] template_stream(
  strings : ArrayView[String],
  args : ArrayView[TemplateArg],
) -> @Stream.Stream[String, @Effect.UpstreamError, R] {
  let s = FixedArray::from_array(strings)
  let raw = if args.length() == 0 {
    ffi_template_stream_0(s)
  } else {
    let a = FixedArray::makei(args.length(), fn(i) { @ffi.js(args[i]) })
    ffi_mod_call_spread("effect/http/Template", "stream", s, a)
  }
  @Stream.unsafe_from_js(
    @ffi.ffi_stream_map_error(raw, fn(e) {
      @ffi.js(@Effect.UpstreamError::from_raw(e.cast()))
    }),
  )
}

// ---- ProblemDetails ------------------------------------------------------------

///|
/// RFC 9457 Problem Details object (`effect/http/ProblemDetails.ProblemDetails`).
///
/// - **Upstream**: `effect/http/ProblemDetails.ProblemDetails`
#external
pub type ProblemDetails

///|
/// Media type for RFC 9457 Problem Details (`"application/problem+json"`).
///
/// - **Upstream**: `effect/http/ProblemDetails.contentType`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/ProblemDetails#contentType
pub fn problem_details_content_type() -> String {
  ffi_mod_export("effect/http/ProblemDetails", "contentType").cast()
}

///|
/// Default problem type URI assigned by RFC 9457 (`"about:blank"`).
///
/// - **Upstream**: `effect/http/ProblemDetails.blankType`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/ProblemDetails#blankType
pub fn problem_details_blank_type() -> String {
  ffi_mod_export("effect/http/ProblemDetails", "blankType").cast()
}

///|
/// Lenient RFC 9457 codec for `ProblemDetails` objects (`ProblemDetails.Schema`).
///
/// - **Upstream**: `effect/http/ProblemDetails.Schema`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/ProblemDetails#Schema
pub fn problem_details_schema() -> @Schema.Schema[
  ProblemDetails,
  @Schema.Unknown,
] {
  ffi_mod_export("effect/http/ProblemDetails", "Schema").cast()
}

///|
/// Create a required schema member that falls back to `value` on invalid input
/// (`ProblemDetails.fixedMember`).
///
/// - **Upstream**: `effect/http/ProblemDetails.fixedMember`
pub fn problem_details_fixed_member(
  value : String,
) -> @Schema.Schema[String, @Schema.Unknown] {
  ffi_problem_details_fixed_member(@ffi.js(value)).cast()
}

///|
/// Wrap a schema member so missing or ill-typed values are omitted rather than
/// failing RFC 9457 decoding (`ProblemDetails.optionalMember`).
///
/// - **Upstream**: `effect/http/ProblemDetails.optionalMember`
pub fn[A, I] problem_details_optional_member(
  schema : @Schema.Schema[A, I],
) -> @Schema.Schema[A, @Schema.Unknown] {
  ffi_problem_details_optional_member(@ffi.js(schema)).cast()
}

///|
/// Construct a `ProblemDetails` object directly in MoonBit.
///
/// - **Extension**: MoonBit constructor for `effect/http/ProblemDetails.ProblemDetails`.
pub fn ProblemDetails::make(
  type_~ : String = "about:blank",
  status? : Int32,
  title? : String,
  detail? : String,
  instance? : String,
) -> ProblemDetails {
  ffi_problem_details_make(
    type_,
    opt_js(status),
    opt_js(title),
    opt_js(detail),
    opt_js(instance),
  ).cast()
}

///|
/// Read the `type` URI of a `ProblemDetails` (`ProblemDetails.type`).
///
/// - **Upstream**: `effect/http/ProblemDetails.ProblemDetails.type`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/ProblemDetails#ProblemDetails
pub fn ProblemDetails::type_(self : ProblemDetails) -> String {
  @ffi.ffi_get(@ffi.js(self), "type").cast()
}

///|
/// Read the optional HTTP `status` code of a `ProblemDetails` (`ProblemDetails.status`).
///
/// - **Upstream**: `effect/http/ProblemDetails.ProblemDetails.status`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/ProblemDetails#ProblemDetails
pub fn ProblemDetails::status(self : ProblemDetails) -> Int32? {
  let v = @ffi.ffi_get(@ffi.js(self), "status")
  if @ffi.ffi_is_nullish(v) {
    None
  } else {
    Some(@ffi.ffi_to_int32(v))
  }
}

///|
/// Read the optional `title` summary of a `ProblemDetails` (`ProblemDetails.title`).
///
/// - **Upstream**: `effect/http/ProblemDetails.ProblemDetails.title`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/ProblemDetails#ProblemDetails
pub fn ProblemDetails::title(self : ProblemDetails) -> String? {
  let v = @ffi.ffi_get(@ffi.js(self), "title")
  if @ffi.ffi_is_nullish(v) {
    None
  } else {
    Some(v.cast())
  }
}

///|
/// Read the optional `detail` explanation of a `ProblemDetails` (`ProblemDetails.detail`).
///
/// - **Upstream**: `effect/http/ProblemDetails.ProblemDetails.detail`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/ProblemDetails#ProblemDetails
pub fn ProblemDetails::detail(self : ProblemDetails) -> String? {
  let v = @ffi.ffi_get(@ffi.js(self), "detail")
  if @ffi.ffi_is_nullish(v) {
    None
  } else {
    Some(v.cast())
  }
}

///|
/// Read the optional `instance` URI of a `ProblemDetails` (`ProblemDetails.instance`).
///
/// - **Upstream**: `effect/http/ProblemDetails.ProblemDetails.instance`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/ProblemDetails#ProblemDetails
pub fn ProblemDetails::instance(self : ProblemDetails) -> String? {
  let v = @ffi.ffi_get(@ffi.js(self), "instance")
  if @ffi.ffi_is_nullish(v) {
    None
  } else {
    Some(v.cast())
  }
}
