// Typed bindings for HttpIncomingMessage, HttpClientResponse, HttpServerRequest,
// HttpPlatform, HttpServer, HttpMethod, FindMyWay, HttpEffect, HttpMiddleware,
// HttpServerRespondable, and UrlParams.

// ---- HttpIncomingMessage -------------------------------------------------------

///|
/// Convert an `HttpClientResponse` into its `HttpIncomingMessage` base view.
///
/// - **Extension**: Upcast helper to `effect/http/HttpIncomingMessage.HttpIncomingMessage`.
pub fn HttpClientResponse::as_incoming_message(
  self : HttpClientResponse,
) -> HttpIncomingMessage {
  @ffi.js(self).cast()
}

///|
/// Convert an `HttpServerRequest` into its `HttpIncomingMessage` base view.
///
/// - **Extension**: Upcast helper to `effect/http/HttpIncomingMessage.HttpIncomingMessage`.
pub fn HttpServerRequest::as_incoming_message(
  self : HttpServerRequest,
) -> HttpIncomingMessage {
  @ffi.js(self).cast()
}

///|
/// Read the headers of an incoming HTTP message (`HttpIncomingMessage.headers`).
///
/// - **Upstream**: `effect/http/HttpIncomingMessage.HttpIncomingMessage.headers`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpIncomingMessage#HttpIncomingMessage
pub fn HttpIncomingMessage::headers(self : HttpIncomingMessage) -> Headers {
  @ffi.ffi_get(@ffi.js(self), "headers").cast()
}

///|
/// Read the optional remote address of an incoming HTTP message (`HttpIncomingMessage.remoteAddress`).
///
/// - **Upstream**: `effect/http/HttpIncomingMessage.HttpIncomingMessage.remoteAddress`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpIncomingMessage#HttpIncomingMessage
pub fn HttpIncomingMessage::remote_address(
  self : HttpIncomingMessage,
) -> String? {
  let o = @ffi.ffi_get(@ffi.js(self), "remoteAddress")
  if @ffi.ffi_option_is_some(o) {
    Some(@ffi.ffi_option_value(o).cast())
  } else {
    None
  }
}

///|
/// Read the incoming message body as text (`HttpIncomingMessage.text`).
///
/// - **Upstream**: `effect/http/HttpIncomingMessage.HttpIncomingMessage.text`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpIncomingMessage#HttpIncomingMessage
pub fn[R] HttpIncomingMessage::text(
  self : HttpIncomingMessage,
) -> @Effect.Effect[String, @Effect.UpstreamError, R] {
  @Effect.Effect::decode_upstream(
    @Effect.unsafe_from_js(@ffi.ffi_get(@ffi.js(self), "text")),
  )
}

///|
/// Read and parse the incoming message body as JSON (`HttpIncomingMessage.json`).
///
/// - **Upstream**: `effect/http/HttpIncomingMessage.HttpIncomingMessage.json`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpIncomingMessage#HttpIncomingMessage
pub fn[R] HttpIncomingMessage::json(
  self : HttpIncomingMessage,
) -> @Effect.Effect[Json, @Effect.UpstreamError, R] {
  let raw_eff : @Effect.Effect[@Schema.Unknown, @Effect.UpstreamError, R] = @Effect.Effect::decode_upstream(
    @Effect.unsafe_from_js(@ffi.ffi_get(@ffi.js(self), "json")),
  )
  raw_eff.flat_map(fn(v) {
    let serialized = ffi_json_stringify(@ffi.js(v))
    try @Schema.parse_json(serialized) catch {
      @Schema.SchemaError(message~) =>
        @Effect.Effect::decode_upstream(
          @Effect.unsafe_from_js(@ffi.ffi_fail(@ffi.js(message))),
        )
    } noraise {
      parsed => @Effect.succeed(parsed)
    }
  })
}

///|
/// Read the incoming message body as bytes (`HttpIncomingMessage.arrayBuffer`).
///
/// - **Upstream**: `effect/http/HttpIncomingMessage.HttpIncomingMessage.arrayBuffer`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpIncomingMessage#HttpIncomingMessage
pub fn[R] HttpIncomingMessage::array_buffer(
  self : HttpIncomingMessage,
) -> @Effect.Effect[Bytes, @Effect.UpstreamError, R] {
  @Effect.Effect::decode_upstream(
    @Effect.unsafe_from_js(
      @ffi.ffi_map(@ffi.ffi_get(@ffi.js(self), "arrayBuffer"), fn(ab) {
        @ffi.js(ffi_array_buffer_to_bytes(ab))
      }),
    ),
  )
}

///|
/// Read and parse a URL-encoded form body (`HttpIncomingMessage.urlParamsBody`).
///
/// - **Upstream**: `effect/http/HttpIncomingMessage.HttpIncomingMessage.urlParamsBody`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpIncomingMessage#HttpIncomingMessage
pub fn[R] HttpIncomingMessage::url_params_body(
  self : HttpIncomingMessage,
) -> @Effect.Effect[UrlParams, @Effect.UpstreamError, R] {
  @Effect.Effect::decode_upstream(
    @Effect.unsafe_from_js(@ffi.ffi_get(@ffi.js(self), "urlParamsBody")),
  )
}

///|
/// Stream the raw incoming message body chunks (`HttpIncomingMessage.stream`).
///
/// - **Upstream**: `effect/http/HttpIncomingMessage.HttpIncomingMessage.stream`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpIncomingMessage#HttpIncomingMessage
pub fn[R] HttpIncomingMessage::stream(
  self : HttpIncomingMessage,
) -> @Stream.Stream[Bytes, @Effect.UpstreamError, R] {
  @Stream.unsafe_from_js(
    @ffi.ffi_stream_map_error(@ffi.ffi_get(@ffi.js(self), "stream"), fn(e) {
      @ffi.js(@Effect.UpstreamError::from_raw(e.cast()))
    }),
  )
}

// ---- HttpClientResponse: formData & upgrade ------------------------------------

///|
/// Read the response body as a Web `FormData` (`HttpClientResponse.formData`).
///
/// - **Upstream**: `effect/http/HttpClientResponse.HttpClientResponse.formData`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpClientResponse#HttpClientResponse
pub fn[R] HttpClientResponse::form_data(
  self : HttpClientResponse,
) -> @Effect.Effect[FormData, HttpClientError, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map_error(
      @ffi.ffi_get(@ffi.js(self), "formData"),
      decode_http_error,
    ),
  )
}

///|
/// Upgrade a `101 Switching Protocols` client response into a `Socket` (`HttpClientResponse.upgrade`).
///
/// - **Upstream**: `effect/http/HttpClientResponse.HttpClientResponse.upgrade`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpClientResponse#HttpClientResponse
pub fn[R] HttpClientResponse::upgrade(
  self : HttpClientResponse,
) -> @Effect.Effect[@Socket.Socket, HttpClientError, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map_error(
      @ffi.ffi_get(@ffi.js(self), "upgrade"),
      decode_http_error,
    ),
  )
}

///|
/// Construct an empty Web `FormData` instance.
///
/// - **Extension**: Web `FormData` helper in `opraying/effect/Http`.
pub fn FormData::make() -> FormData {
  ffi_new_form_data().cast()
}

///|
/// Append a string field to a Web `FormData` instance.
///
/// - **Extension**: Web `FormData` helper in `opraying/effect/Http`.
pub fn FormData::append(self : FormData, key : String, value : String) -> Unit {
  ffi_form_data_append(@ffi.js(self), key, value)
}

///|
/// Get a string field value from a Web `FormData` instance.
///
/// - **Extension**: Web `FormData` helper in `opraying/effect/Http`.
pub fn FormData::get_string(self : FormData, key : String) -> String? {
  let v = ffi_form_data_get(@ffi.js(self), key)
  if @ffi.ffi_is_nullish(v) {
    None
  } else {
    Some(v.cast())
  }
}

// ---- HttpServerRequest: cookies, multipart, multipartStream, source, upgrade ---

///|
/// Parsed request cookies keyed by cookie name (`HttpServerRequest.cookies`).
///
/// - **Upstream**: `effect/http/HttpServerRequest.HttpServerRequest.cookies`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpServerRequest#HttpServerRequest
pub fn HttpServerRequest::cookies(
  self : HttpServerRequest,
) -> Map[String, String] {
  @ffi.ffi_record_to_map(@ffi.ffi_get(@ffi.js(self), "cookies"), fn(v) {
    v.cast()
  })
}

///|
/// Parse and persist a `multipart/form-data` request body into temporary storage (`HttpServerRequest.multipart`).
///
/// - **Upstream**: `effect/http/HttpServerRequest.HttpServerRequest.multipart`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpServerRequest#HttpServerRequest
pub fn[R : @FileSystem.HasFileSystem + @Path.HasPath + @Effect.HasScope] HttpServerRequest::multipart(
  self : HttpServerRequest,
) -> @Effect.Effect[Persisted, @Effect.UpstreamError, R] {
  let _cap_fs : (R) -> @Effect.Provided[@FileSystem.FileSystem] = @FileSystem.HasFileSystem::file_system_cap
  let _cap_path : (R) -> @Effect.Provided[@Path.Path] = @Path.HasPath::path_cap
  let _cap_scope : (R) -> @Effect.Provided[@Effect.Scope] = @Effect.HasScope::scope_cap
  ignore(_cap_fs)
  ignore(_cap_path)
  ignore(_cap_scope)
  @Effect.Effect::decode_upstream(
    @Effect.unsafe_from_js(@ffi.ffi_get(@ffi.js(self), "multipart")),
  )
}

///|
/// Stream parsed `Multipart.Part` entries from the request body (`HttpServerRequest.multipartStream`).
///
/// - **Upstream**: `effect/http/HttpServerRequest.HttpServerRequest.multipartStream`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpServerRequest#HttpServerRequest
pub fn[R] HttpServerRequest::multipart_stream(
  self : HttpServerRequest,
) -> @Stream.Stream[Part, @Effect.UpstreamError, R] {
  @Stream.unsafe_from_js(
    @ffi.ffi_stream_map_error(@ffi.ffi_get(@ffi.js(self), "multipartStream"), fn(
      e,
    ) {
      @ffi.js(@Effect.UpstreamError::from_raw(e.cast()))
    }),
  )
}

///|
/// Underlying platform request source object (`HttpServerRequest.source`).
///
/// - **Upstream**: `effect/http/HttpServerRequest.HttpServerRequest.source`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpServerRequest#HttpServerRequest
pub fn HttpServerRequest::source(self : HttpServerRequest) -> HttpObject {
  @ffi.ffi_get(@ffi.js(self), "source").cast()
}

///|
/// Upgrade an incoming server request into a bidirectional `Socket` (`HttpServerRequest.upgrade`).
///
/// - **Upstream**: `effect/http/HttpServerRequest.HttpServerRequest.upgrade`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpServerRequest#HttpServerRequest
pub fn[R] HttpServerRequest::upgrade(
  self : HttpServerRequest,
) -> @Effect.Effect[@Socket.Socket, @Effect.UpstreamError, R] {
  @Effect.Effect::decode_upstream(
    @Effect.unsafe_from_js(@ffi.ffi_get(@ffi.js(self), "upgrade")),
  )
}

// ---- HttpPlatform: compression & platform --------------------------------------

///|
/// Compression implementation exposed by `HttpPlatform` (`HttpPlatform.compression`).
///
/// - **Upstream**: `effect/http/HttpPlatform.HttpPlatform.compression`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpPlatform#HttpPlatform
pub fn HttpPlatform::compression(self : HttpPlatform) -> Compression {
  @ffi.ffi_get(@ffi.js(self), "compression").cast()
}

///|
/// Host runtime identifier (`"node" | "bun" | "deno" | "web"`) (`HttpPlatform.platform`).
///
/// - **Upstream**: `effect/http/HttpPlatform.HttpPlatform.platform`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpPlatform#HttpPlatform
pub fn HttpPlatform::platform(self : HttpPlatform) -> String {
  @ffi.ffi_get(@ffi.js(self), "platform").cast()
}

// ---- HttpServer: address, addressFormattedWith, withLogAddress, test client ----

///|
/// Opaque handle representing a bound `NetAddress.SocketAddress`.
///
/// - **Extension**: Opaque socket address handle for `effect/http/HttpServer.HttpServer.address`.
#external
pub type SocketAddress

///|
/// Format a `SocketAddress` into an HTTP URL or socket string.
///
/// - **Extension**: MoonBit formatter for `SocketAddress`.
pub fn SocketAddress::format(self : SocketAddress) -> String {
  ffi_http_server_format_address(@ffi.js(self))
}

///|
/// Bound listening address of `self` (`HttpServer.address`).
///
/// - **Upstream**: `effect/http/HttpServer.HttpServer.address`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpServer#HttpServer
pub fn HttpServer::address(self : HttpServer) -> SocketAddress {
  ffi_http_server_address(@ffi.js(self)).cast()
}

///|
/// Run `f` with the formatted listening address of the ambient `HttpServer`
/// (`HttpServer.addressFormattedWith`).
///
/// - **Upstream**: `effect/http/HttpServer.addressFormattedWith`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpServer#addressFormattedWith
pub fn[A, E, R : HasHttpServer] address_formatted_with(
  f : (String) -> @Effect.Effect[A, E, R],
) -> @Effect.Effect[A, E, R] {
  let _cap : (R) -> @Effect.Provided[HttpServer] = HasHttpServer::http_server_cap
  ignore(_cap)
  @Effect.unsafe_from_js(
    ffi_http_server_address_formatted_with(fn(addr) { @ffi.js(f(addr.cast())) }),
  )
}

///|
/// Log the listening address of the `HttpServer` provided by `layer`
/// (`HttpServer.withLogAddress`).
///
/// - **Upstream**: `effect/http/HttpServer.withLogAddress`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpServer#withLogAddress
pub fn[A, E, RIn] http_server_with_log_address(
  layer : @Effect.Layer[A, E, RIn],
) -> @Effect.Layer[A, E, RIn] {
  @Effect.unsafe_layer_from_js(ffi_http_server_with_log_address(@ffi.js(layer)))
}

///|
/// Build an `HttpClient` configured to send requests to the ambient `HttpServer`
/// (`HttpServer.makeTestClient`).
///
/// - **Upstream**: `effect/http/HttpServer.makeTestClient`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpServer#makeTestClient
pub fn[E, R : HasHttpServer + HasHttpClient] make_test_client() -> @Effect.Effect[
  HttpClient,
  E,
  R,
] {
  let _srv : (R) -> @Effect.Provided[HttpServer] = HasHttpServer::http_server_cap
  let _hc : (R) -> @Effect.Provided[HttpClient] = HasHttpClient::http_client_cap
  ignore(_srv)
  ignore(_hc)
  @Effect.unsafe_from_js(
    @ffi.ffi_flat_map(
      @ffi.ffi_promise(ffi_import_http_server_make_test_client),
      fn(eff) { eff },
    ),
  )
}

///|
/// Layer providing an `HttpClient` configured to target the ambient `HttpServer`
/// (`HttpServer.layerTestClient`).
///
/// - **Upstream**: `effect/http/HttpServer.layerTestClient`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpServer#layerTestClient
pub fn[E, RIn : HasHttpServer + HasHttpClient] layer_test_client() -> @Effect.Layer[
  @Effect.Provided[HttpClient],
  E,
  RIn,
] {
  let _srv : (RIn) -> @Effect.Provided[HttpServer] = HasHttpServer::http_server_cap
  let _hc : (RIn) -> @Effect.Provided[HttpClient] = HasHttpClient::http_client_cap
  ignore(_srv)
  ignore(_hc)
  @Effect.Layer::unsafe_from_promise(ffi_import_http_server_layer_test_client)
}

// ---- HttpMethod: all & allShort ------------------------------------------------

///|
/// Return the `ReadonlySet` of all standard `HttpMethod` strings (`HttpMethod.all`).
///
/// - **Upstream**: `effect/http/HttpMethod.all`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpMethod#all
pub fn method_all() -> ReadonlySet {
  ffi_mod_export("effect/http/HttpMethod", "all").cast()
}

///|
/// Check whether a method string is contained in a `ReadonlySet`.
///
/// - **Extension**: MoonBit accessor for `effect/http/HttpMethod.ReadonlySet`.
pub fn ReadonlySet::has(self : ReadonlySet, value : String) -> Bool {
  ffi_set_has(@ffi.js(self), value)
}

///|
/// Collect all strings from a `ReadonlySet` into an `Array[String]`.
///
/// - **Extension**: MoonBit accessor for `effect/http/HttpMethod.ReadonlySet`.
pub fn ReadonlySet::to_array(self : ReadonlySet) -> Array[String] {
  Array::from_fixed_array(ffi_set_to_array(@ffi.js(self)))
}

///|
/// Return `(HttpMethod, shortName)` pairs for all HTTP methods (`HttpMethod.allShort`).
///
/// - **Upstream**: `effect/http/HttpMethod.allShort`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpMethod#allShort
pub fn method_all_short() -> Array[(HttpMethod, String)] {
  let raw = ffi_array_to_fixed(
    ffi_mod_export("effect/http/HttpMethod", "allShort"),
  )
  Array::makei(raw.length(), fn(i) {
    let pair = raw[i]
    let method_str : String = ffi_pair_at(pair, 0).cast()
    let short_str : String = ffi_pair_at(pair, 1).cast()
    let m = match HttpMethod::from_string(method_str) {
      Some(v) => v
      None => abort("unknown HttpMethod: " + method_str)
    }
    (m, short_str)
  })
}

// ---- FindMyWay: strictConfig ---------------------------------------------------

///|
/// Opaque handle representing a `FindMyWay.RouterConfig` object.
///
/// - **Extension**: Router config handle for `effect/http/FindMyWay.strictConfig`.
#external
pub type RouterConfig

///|
/// Strict `FindMyWay` router configuration preset (`FindMyWay.strictConfig`).
///
/// - **Upstream**: `effect/http/FindMyWay.strictConfig`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/FindMyWay#strictConfig
pub fn find_my_way_strict_config() -> RouterConfig {
  ffi_mod_export("effect/http/FindMyWay", "strictConfig").cast()
}

///|
/// Construct a `FindMyWay` `Router` using a `RouterConfig` object.
///
/// - **Extension**: Config-object constructor for `effect/http/FindMyWay.make`.
pub fn Router::make_with_config(config : RouterConfig) -> Router {
  ffi_router_make(@ffi.js(config))
}

///|
/// Read the `caseSensitive` flag of a `RouterConfig`.
///
/// - **Extension**: MoonBit accessor for `RouterConfig`.
pub fn RouterConfig::case_sensitive(self : RouterConfig) -> Bool? {
  let v = @ffi.ffi_get(@ffi.js(self), "caseSensitive")
  if @ffi.ffi_is_nullish(v) {
    None
  } else {
    Some(v.cast())
  }
}

///|
/// Read the `ignoreTrailingSlash` flag of a `RouterConfig`.
///
/// - **Extension**: MoonBit accessor for `RouterConfig`.
pub fn RouterConfig::ignore_trailing_slash(self : RouterConfig) -> Bool? {
  let v = @ffi.ffi_get(@ffi.js(self), "ignoreTrailingSlash")
  if @ffi.ffi_is_nullish(v) {
    None
  } else {
    Some(v.cast())
  }
}

// ---- HttpEffect: toWebHandler --------------------------------------------------

///|
/// Opaque handle representing a Web `Request -> Promise<Response>` handler
/// produced by `HttpEffect.toWebHandler`.
///
/// - **Extension**: Web handler wrapper for `effect/http/HttpEffect.toWebHandler`.
#external
pub type HttpEffectToWebHandlerOut

///|
/// Convert an HTTP server `Effect` into a Web `Request -> Promise<Response>`
/// handler (`HttpEffect.toWebHandler`).
///
/// - **Upstream**: `effect/http/HttpEffect.toWebHandler`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpEffect#toWebHandler
pub fn[E, R] effect_to_web_handler(
  effect : @Effect.Effect[HttpServerResponse, E, R],
  middleware? : HttpMiddleware,
) -> HttpEffectToWebHandlerOut {
  ffi_effect_to_web_handler(@ffi.js(effect), opt_js(middleware)).cast()
}

///|
/// Invoke a Web handler produced by `effect_to_web_handler` with a Web `Request`.
///
/// - **Extension**: Effectful Web handler invoker in `opraying/effect/Http`.
pub fn HttpEffectToWebHandlerOut::invoke(
  self : HttpEffectToWebHandlerOut,
  request : Request,
  context? : @Effect.Context,
) -> @Effect.Effect[Response, @Effect.UpstreamError, @Effect.NoEnv] {
  @Effect.Effect::decode_upstream(
    @Effect.unsafe_from_js(
      @ffi.ffi_promise(fn() {
        ffi_call_web_handler(@ffi.js(self), @ffi.js(request), opt_js(context))
      }),
    ),
  )
}

///|
/// Construct a Web `Request` for testing `toWebHandler` and Web adapters.
///
/// - **Extension**: Web `Request` constructor helper in `opraying/effect/Http`.
pub fn Request::make(
  url : String,
  method_~ : String = "GET",
  headers? : Headers,
  body? : String,
) -> Request {
  ffi_new_web_request(url, method_, opt_js(headers), opt_js(body)).cast()
}

///|
/// Read the HTTP status code of a Web `Response`.
///
/// - **Extension**: Web `Response` status accessor in `opraying/effect/Http`.
pub fn Response::status(self : Response) -> Int32 {
  @ffi.ffi_to_int32(@ffi.ffi_get(@ffi.js(self), "status"))
}

///|
/// Read the body text of a Web `Response`.
///
/// - **Extension**: Web `Response` text reader in `opraying/effect/Http`.
pub fn Response::text(
  self : Response,
) -> @Effect.Effect[String, @Effect.UpstreamError, @Effect.NoEnv] {
  @Effect.Effect::decode_upstream(
    @Effect.unsafe_from_js(
      @ffi.ffi_promise(fn() { ffi_web_response_text_promise(@ffi.js(self)) }),
    ),
  )
}

// ---- HttpMiddleware: logger & tracer -------------------------------------------

///|
/// Middleware that logs HTTP requests and response statuses (`HttpMiddleware.logger`).
///
/// - **Upstream**: `effect/http/HttpMiddleware.logger`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpMiddleware#logger
pub fn[E, R] middleware_logger(
  http_app : @Effect.Effect[HttpServerResponse, E, R],
) -> @Effect.Effect[HttpServerResponse, E, R] {
  @Effect.unsafe_from_js(ffi_middleware_logger(@ffi.js(http_app)))
}

///|
/// Middleware that creates OpenTelemetry/Effect server spans for each request
/// (`HttpMiddleware.tracer`).
///
/// - **Upstream**: `effect/http/HttpMiddleware.tracer`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpMiddleware#tracer
pub fn[E, R] middleware_tracer(
  http_app : @Effect.Effect[HttpServerResponse, E, R],
) -> @Effect.Effect[HttpServerResponse, E, R] {
  @Effect.unsafe_from_js(ffi_middleware_tracer(@ffi.js(http_app)))
}

// ---- HttpServerRespondable: symbol ---------------------------------------------

///|
/// Property symbol key used by `Respondable` values (`HttpServerRespondable.symbol`).
///
/// - **Upstream**: `effect/http/HttpServerRespondable.symbol`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpServerRespondable#symbol
pub fn server_respondable_symbol() -> String {
  ffi_mod_export("effect/http/HttpServerRespondable", "symbol").cast()
}

// ---- UrlParams: params ---------------------------------------------------------

///|
/// Read the ordered raw `[key, value]` entries of `self` (`UrlParams.params`).
///
/// - **Upstream**: `effect/http/UrlParams.UrlParams.params`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/UrlParams#UrlParams
pub fn UrlParams::params(self : UrlParams) -> Array[UrlParamsParamsItem] {
  let raw = ffi_array_to_fixed(@ffi.ffi_get(@ffi.js(self), "params"))
  Array::makei(raw.length(), fn(i) { raw[i].cast() })
}

///|
/// Construct a `UrlParamsParamsItem` tuple `[key, value]`.
///
/// - **Extension**: Constructor helper for `UrlParamsParamsItem`.
pub fn UrlParamsParamsItem::from_pair(
  key : String,
  value : String,
) -> UrlParamsParamsItem {
  @ffi.ffi_pair(@ffi.js(key), @ffi.js(value)).cast()
}

///|
/// Read the parameter key of a `UrlParamsParamsItem`.
///
/// - **Extension**: Accessor helper for `UrlParamsParamsItem`.
pub fn UrlParamsParamsItem::key(self : UrlParamsParamsItem) -> String {
  ffi_pair_at(@ffi.js(self), 0).cast()
}

///|
/// Read the string value of a `UrlParamsParamsItem` (returning `None` if redacted).
///
/// - **Extension**: Accessor helper for `UrlParamsParamsItem`.
pub fn UrlParamsParamsItem::value_str(self : UrlParamsParamsItem) -> String? {
  let v = ffi_pair_at(@ffi.js(self), 1)
  if ffi_is_string(v) {
    Some(v.cast())
  } else {
    None
  }
}

///|
/// Percent-encode a URI path or query component (`encodeURIComponent`).
///
/// - **Extension**: Standard Web/JS URI component encoder in `opraying/effect/Http`.
pub fn encode_uri_component(value : String) -> String {
  ffi_encode_uri_component(value)
}

///|
/// Percent-decode a URI path or query component (`decodeURIComponent`),
/// returning `None` on malformed percent sequences instead of throwing.
///
/// - **Extension**: Safe Web/JS URI component decoder in `opraying/effect/Http`.
pub fn decode_uri_component(value : String) -> String? {
  ffi_decode_uri_component(value)
}
