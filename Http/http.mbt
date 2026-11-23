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
pub(all) suberror HttpClientError {
  HttpClientError(reason~ : HttpErrorReason, message~ : String)
}

///|
pub impl Show for HttpClientError with fn output(self, logger) {
  let HttpClientError(message~, ..) = self
  logger.write_string(message)
}

///|
pub extend HttpClientError with Show::{to_string, output}

///|
fn decode_http_error(e : @ffi.Js) -> @ffi.Js {
  let reason = match ffi_http_err_reason_tag(e) {
    "TransportError" => Transport
    "StatusCodeError" => StatusCode(ffi_http_err_status(e))
    "DecodeError" => Decode
    "EncodeError" => Encode
    "InvalidUrlError" => InvalidUrl
    "EmptyBodyError" => EmptyBody
    _ => Unknown
  }
  @ffi.js(HttpClientError(reason~, message=@ffi.ffi_error_message(e)))
}

///|
fn decode_http_or_schema_error(e : @ffi.Js) -> @ffi.Js {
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
pub fn Headers::empty() -> Headers {
  ffi_headers_from_record(ffi_pairs_obj([])).cast()
}

///|
pub fn Headers::from_map(entries : Map[String, String]) -> Headers {
  let pairs : Array[@ffi.Js] = []
  for k, v in entries {
    pairs.push(@ffi.ffi_pair(@ffi.js(k), @ffi.js(v)))
  }
  ffi_headers_from_record(ffi_pairs_obj(FixedArray::from_array(pairs))).cast()
}

///|
pub fn Headers::get(self : Headers, key : String) -> String? {
  let o = ffi_headers_get(@ffi.js(self), key)
  if @ffi.ffi_option_is_some(o) {
    Some(@ffi.ffi_option_value(o).cast())
  } else {
    None
  }
}

///|
pub fn Headers::has(self : Headers, key : String) -> Bool {
  ffi_headers_has(@ffi.js(self), key)
}

///|
pub fn Headers::set(self : Headers, key : String, value : String) -> Headers {
  ffi_headers_set(@ffi.js(self), key, value).cast()
}

///|
pub fn Headers::remove(self : Headers, key : String) -> Headers {
  ffi_headers_remove(@ffi.js(self), key).cast()
}

///|
#external
pub type UrlParams

///|
pub fn UrlParams::empty() -> UrlParams {
  ffi_url_params_from_input(@ffi.js(([] : FixedArray[@ffi.Js]))).cast()
}

///|
pub fn UrlParams::from_map(entries : Map[String, String]) -> UrlParams {
  let pairs : Array[@ffi.Js] = []
  for k, v in entries {
    pairs.push(@ffi.ffi_pair(@ffi.js(k), @ffi.js(v)))
  }
  ffi_url_params_from_input(@ffi.js(FixedArray::from_array(pairs))).cast()
}

///|
pub fn UrlParams::set(
  self : UrlParams,
  key : String,
  value : String,
) -> UrlParams {
  ffi_url_params_set(@ffi.js(self), key, value).cast()
}

///|
pub fn UrlParams::append(
  self : UrlParams,
  key : String,
  value : String,
) -> UrlParams {
  ffi_url_params_append(@ffi.js(self), key, value).cast()
}

///|
pub fn UrlParams::get_first(self : UrlParams, key : String) -> String? {
  let o = ffi_url_params_get_first(@ffi.js(self), key)
  if @ffi.ffi_option_is_some(o) {
    Some(@ffi.ffi_option_value(o).cast())
  } else {
    None
  }
}

///|
pub fn UrlParams::to_query_string(self : UrlParams) -> String {
  ffi_url_params_to_string(@ffi.js(self))
}

// ---- HttpClientRequest ----------------------------------------------------------

///|
#external
pub type HttpClientRequest

///|
pub fn HttpClientRequest::get(url : String) -> HttpClientRequest {
  ffi_req_get(url).cast()
}

///|
pub fn HttpClientRequest::post(url : String) -> HttpClientRequest {
  ffi_req_post(url).cast()
}

///|
pub fn HttpClientRequest::put(url : String) -> HttpClientRequest {
  ffi_req_put(url).cast()
}

///|
pub fn HttpClientRequest::patch(url : String) -> HttpClientRequest {
  ffi_req_patch(url).cast()
}

///|
pub fn HttpClientRequest::del(url : String) -> HttpClientRequest {
  ffi_req_delete(url).cast()
}

///|
pub fn HttpClientRequest::head(url : String) -> HttpClientRequest {
  ffi_req_head(url).cast()
}

///|
pub fn HttpClientRequest::options(url : String) -> HttpClientRequest {
  ffi_req_options(url).cast()
}

///|
pub fn HttpClientRequest::method_(self : HttpClientRequest) -> String {
  @ffi.ffi_get(@ffi.js(self), "method").cast()
}

///|
pub fn HttpClientRequest::url(self : HttpClientRequest) -> String {
  @ffi.ffi_get(@ffi.js(self), "url").cast()
}

///|
pub fn HttpClientRequest::headers(self : HttpClientRequest) -> Headers {
  @ffi.ffi_get(@ffi.js(self), "headers").cast()
}

///|
pub fn HttpClientRequest::url_params(self : HttpClientRequest) -> UrlParams {
  @ffi.ffi_get(@ffi.js(self), "urlParams").cast()
}

///|
pub fn HttpClientRequest::set_header(
  self : HttpClientRequest,
  key : String,
  value : String,
) -> HttpClientRequest {
  ffi_req_set_header(@ffi.js(self), key, value).cast()
}

///|
pub fn HttpClientRequest::bearer_token(
  self : HttpClientRequest,
  token : String,
) -> HttpClientRequest {
  ffi_req_bearer_token(@ffi.js(self), token).cast()
}

///|
pub fn HttpClientRequest::accept_json(
  self : HttpClientRequest,
) -> HttpClientRequest {
  ffi_req_accept_json(@ffi.js(self)).cast()
}

///|
pub fn HttpClientRequest::prepend_url(
  self : HttpClientRequest,
  prefix : String,
) -> HttpClientRequest {
  ffi_req_prepend_url(@ffi.js(self), prefix).cast()
}

///|
pub fn HttpClientRequest::append_url(
  self : HttpClientRequest,
  suffix : String,
) -> HttpClientRequest {
  ffi_req_append_url(@ffi.js(self), suffix).cast()
}

///|
pub fn HttpClientRequest::set_url_param(
  self : HttpClientRequest,
  key : String,
  value : String,
) -> HttpClientRequest {
  ffi_req_set_url_param(@ffi.js(self), key, value).cast()
}

///|
pub fn HttpClientRequest::body_text(
  self : HttpClientRequest,
  body : String,
  content_type? : String,
) -> HttpClientRequest {
  ffi_req_body_text(@ffi.js(self), body, content_type).cast()
}

///|
pub fn HttpClientRequest::body_bytes(
  self : HttpClientRequest,
  body : Bytes,
  content_type? : String,
) -> HttpClientRequest {
  ffi_req_body_uint8_array(@ffi.js(self), body, content_type).cast()
}

///|
/// Encode `payload` with `schema` as the JSON request body (`HttpClientRequest.schemaBodyJson`).
pub fn[T, Enc, R] HttpClientRequest::body_json_schema(
  self : HttpClientRequest,
  schema : @Schema.Schema[T, Enc],
  payload : T,
) -> @Effect.Effect[HttpClientRequest, @Schema.SchemaError, R] {
  let encode_body = ffi_req_schema_body_json(@ffi.js(schema))
  @Effect.unsafe_from_js(
    @ffi.ffi_map_error(
      encode_body(@ffi.js(self), @ffi.js(payload)),
      fn(e) { @ffi.js(@Schema.SchemaError(message=@ffi.ffi_error_message(e))) },
    ),
  )
}

// ---- HttpClientResponse ---------------------------------------------------------

///|
#external
pub type HttpClientResponse

///|
pub fn HttpClientResponse::status(self : HttpClientResponse) -> Int32 {
  let n : Double = @ffi.ffi_get(@ffi.js(self), "status").cast()
  n.to_int()
}

///|
pub fn HttpClientResponse::url(self : HttpClientResponse) -> String {
  @ffi.ffi_get(@ffi.js(self), "url").cast()
}

///|
pub fn HttpClientResponse::headers(self : HttpClientResponse) -> Headers {
  @ffi.ffi_get(@ffi.js(self), "headers").cast()
}

///|
pub fn[R] HttpClientResponse::text(
  self : HttpClientResponse,
) -> @Effect.Effect[String, HttpClientError, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map_error(
      @ffi.ffi_get(@ffi.js(self), "text"),
      decode_http_error,
    ),
  )
}

///|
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
/// Read and decode the JSON body with `schema` (`HttpClientResponse.schemaBodyJson`),
/// widening `HttpClientError | SchemaError` into open `Error`.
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
pub fn[E, R : HasHttpClient] http_client() -> @Effect.Effect[HttpClient, E, R] {
  @Effect.service(HasHttpClient::http_client_cap)
}

///|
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
pub fn HttpClient::filter_status_ok(self : HttpClient) -> HttpClient {
  ffi_client_filter_status_ok(@ffi.js(self)).cast()
}

///|
pub fn HttpClient::map_request(
  self : HttpClient,
  f : (HttpClientRequest) -> HttpClientRequest,
) -> HttpClient {
  ffi_client_map_request(@ffi.js(self), fn(r) { @ffi.js(f(r.cast())) }).cast()
}

///|
pub fn HttpClient::follow_redirects(
  self : HttpClient,
  max_redirects? : Int32,
) -> HttpClient {
  ffi_client_follow_redirects(@ffi.js(self), max_redirects).cast()
}

///|
/// Create a custom `HttpClient` from a request handler (`HttpClient.make`).
pub fn HttpClient::make(
  handler : (HttpClientRequest) -> Result[HttpClientResponse, String],
) -> HttpClient {
  ffi_client_make(fn(raw_req) {
    @ffi.ffi_suspend(fn() {
      let req : HttpClientRequest = raw_req.cast()
      match handler(req) {
        Ok(res) => @ffi.ffi_succeed(@ffi.js(res))
        Err(msg) =>
          @ffi.ffi_fail(
            ffi_make_transport_http_error(
              ffi_http_client_error, ffi_transport_error, raw_req, msg,
            ),
          )
      }
    })
  }).cast()
}

///|
pub fn[E, RIn] layer(
  client : HttpClient,
) -> @Effect.Layer[@Effect.Provided[HttpClient], E, RIn] {
  @Effect.Layer::succeed(client)
}

///|
/// Web `fetch`-backed `HttpClient` layer (`FetchHttpClient.layer`).
pub fn[E, RIn] fetch_layer_async() -> @Effect.Layer[
  @Effect.Provided[HttpClient],
  E,
  RIn,
] {
  @Effect.Layer::unsafe_from_promise(ffi_import_fetch_layer)
}
