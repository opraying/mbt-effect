// ---- Headers & UrlParams --------------------------------------------------------

///|
#module("effect/http/Headers")
extern "js" fn ffi_headers_from_input(input : @ffi.Js) -> @ffi.Js = "fromInput"

///|
#module("effect/http/Headers")
extern "js" fn ffi_headers_get(headers : @ffi.Js, key : String) -> @ffi.Js = "get"

///|
#module("effect/http/Headers")
extern "js" fn ffi_headers_set(
  headers : @ffi.Js,
  key : String,
  value : String,
) -> @ffi.Js = "set"

///|
#module("effect/http/Headers")
extern "js" fn ffi_headers_set_all(
  headers : @ffi.Js,
  input : @ffi.Js,
) -> @ffi.Js = "setAll"

///|
#module("effect/http/Headers")
extern "js" fn ffi_headers_merge(a : @ffi.Js, b : @ffi.Js) -> @ffi.Js = "merge"

///|
#module("effect/http/Headers")
extern "js" fn ffi_headers_has(headers : @ffi.Js, key : String) -> Bool = "has"

///|
#module("effect/http/Headers")
extern "js" fn ffi_headers_remove(headers : @ffi.Js, key : String) -> @ffi.Js = "remove"

///|
#module("effect/http/Headers")
extern "js" fn ffi_headers_remove_many(
  headers : @ffi.Js,
  keys : FixedArray[String],
) -> @ffi.Js = "removeMany"

///|
extern "js" fn ffi_headers_entries(
  headers : @ffi.Js,
) -> FixedArray[FixedArray[String]] =
  #| (h) => Object.entries(h)

///|
extern "js" fn ffi_headers_count(headers : @ffi.Js) -> Int32 =
  #| (h) => Object.keys(h).length | 0

///|
#module("effect/http/UrlParams")
extern "js" fn ffi_url_params_from_input(input : @ffi.Js) -> @ffi.Js = "fromInput"

///|
#module("effect/http/UrlParams")
extern "js" fn ffi_url_params_set(
  params : @ffi.Js,
  key : String,
  value : String,
) -> @ffi.Js = "set"

///|
#module("effect/http/UrlParams")
extern "js" fn ffi_url_params_set_all(
  params : @ffi.Js,
  input : @ffi.Js,
) -> @ffi.Js = "setAll"

///|
#module("effect/http/UrlParams")
extern "js" fn ffi_url_params_append(
  params : @ffi.Js,
  key : String,
  value : String,
) -> @ffi.Js = "append"

///|
#module("effect/http/UrlParams")
extern "js" fn ffi_url_params_append_all(
  params : @ffi.Js,
  input : @ffi.Js,
) -> @ffi.Js = "appendAll"

///|
#module("effect/http/UrlParams")
extern "js" fn ffi_url_params_get_all(
  params : @ffi.Js,
  key : String,
) -> FixedArray[String] = "getAll"

///|
#module("effect/http/UrlParams")
extern "js" fn ffi_url_params_get_first(
  params : @ffi.Js,
  key : String,
) -> @ffi.Js = "getFirst"

///|
#module("effect/http/UrlParams")
extern "js" fn ffi_url_params_get_last(
  params : @ffi.Js,
  key : String,
) -> @ffi.Js = "getLast"

///|
#module("effect/http/UrlParams")
extern "js" fn ffi_url_params_remove(params : @ffi.Js, key : String) -> @ffi.Js = "remove"

///|
#module("effect/http/UrlParams")
extern "js" fn ffi_url_params_to_string(params : @ffi.Js) -> String = "toString"

///|
extern "js" fn ffi_url_params_entries(
  params : @ffi.Js,
) -> FixedArray[FixedArray[String]] =
  #| (p) => p.params.map(([k, v]) => [k, typeof v === "string" ? v : String(v.value ?? v)])

///|
extern "js" fn ffi_url_params_len(params : @ffi.Js) -> Int32 =
  #| (p) => p.params.length | 0

///|
extern "js" fn ffi_url_params_has(params : @ffi.Js, key : String) -> Bool =
  #| (p, key) => p.params.some(([k]) => k === key)

// ---- HttpClientRequest ----------------------------------------------------------

///|
#module("effect/http/HttpClientRequest")
extern "js" fn ffi_req_get(url : String) -> @ffi.Js = "get"

///|
#module("effect/http/HttpClientRequest")
extern "js" fn ffi_req_post(url : String) -> @ffi.Js = "post"

///|
#module("effect/http/HttpClientRequest")
extern "js" fn ffi_req_put(url : String) -> @ffi.Js = "put"

///|
#module("effect/http/HttpClientRequest")
extern "js" fn ffi_req_patch(url : String) -> @ffi.Js = "patch"

///|
#module("effect/http/HttpClientRequest")
extern "js" fn ffi_req_delete(url : String) -> @ffi.Js = "delete"

///|
#module("effect/http/HttpClientRequest")
extern "js" fn ffi_req_head(url : String) -> @ffi.Js = "head"

///|
#module("effect/http/HttpClientRequest")
extern "js" fn ffi_req_options(url : String) -> @ffi.Js = "options"

///|
#module("effect/http/HttpClientRequest")
extern "js" fn ffi_req_set_header(
  req : @ffi.Js,
  key : String,
  value : String,
) -> @ffi.Js = "setHeader"

///|
#module("effect/http/HttpClientRequest")
extern "js" fn ffi_req_set_headers(req : @ffi.Js, input : @ffi.Js) -> @ffi.Js = "setHeaders"

///|
#module("effect/http/HttpClientRequest")
extern "js" fn ffi_req_basic_auth(
  req : @ffi.Js,
  username : String,
  password : String,
) -> @ffi.Js = "basicAuth"

///|
#module("effect/http/HttpClientRequest")
extern "js" fn ffi_req_bearer_token(req : @ffi.Js, token : String) -> @ffi.Js = "bearerToken"

///|
#module("effect/http/HttpClientRequest")
extern "js" fn ffi_req_accept_json(req : @ffi.Js) -> @ffi.Js = "acceptJson"

///|
#module("effect/http/HttpClientRequest")
extern "js" fn ffi_req_prepend_url(req : @ffi.Js, prefix : String) -> @ffi.Js = "prependUrl"

///|
#module("effect/http/HttpClientRequest")
extern "js" fn ffi_req_append_url(req : @ffi.Js, suffix : String) -> @ffi.Js = "appendUrl"

///|
#module("effect/http/HttpClientRequest")
extern "js" fn ffi_req_set_url_param(
  req : @ffi.Js,
  key : String,
  value : String,
) -> @ffi.Js = "setUrlParam"

///|
#module("effect/http/HttpClientRequest")
extern "js" fn ffi_req_set_url_params(
  req : @ffi.Js,
  input : @ffi.Js,
) -> @ffi.Js = "setUrlParams"

///|
#module("effect/http/HttpClientRequest")
extern "js" fn ffi_req_body_text(
  req : @ffi.Js,
  body : String,
  content_type : String?,
) -> @ffi.Js = "bodyText"

///|
#module("effect/http/HttpClientRequest")
extern "js" fn ffi_req_body_uint8_array(
  req : @ffi.Js,
  body : Bytes,
  content_type : String?,
) -> @ffi.Js = "bodyUint8Array"

///|
#module("effect/http/HttpClientRequest")
extern "js" fn ffi_req_schema_body_json(
  schema : @ffi.Js,
) -> (@ffi.Js, @ffi.Js) -> @ffi.Js = "schemaBodyJson"

// ---- HttpClientResponse ---------------------------------------------------------

///|
#module("effect/http/HttpClientResponse")
extern "js" fn ffi_res_from_web(req : @ffi.Js, web_res : @ffi.Js) -> @ffi.Js = "fromWeb"

///|
#module("effect/http/HttpClientResponse")
extern "js" fn ffi_res_schema_body_json(
  schema : @ffi.Js,
) -> (@ffi.Js) -> @ffi.Js = "schemaBodyJson"

///|
#module("effect/http/HttpClientResponse")
extern "js" fn ffi_res_filter_status_ok(res : @ffi.Js) -> @ffi.Js = "filterStatusOk"

///|
extern "js" fn ffi_new_web_response(
  body : String,
  status : Int32,
  header_pairs : FixedArray[@ffi.Js],
) -> @ffi.Js =
  #| (body, status, headerPairs) => new Response(body, { status, headers: Object.fromEntries(headerPairs) })

///|
extern "js" fn ffi_array_buffer_to_bytes(ab : @ffi.Js) -> Bytes =
  #| (ab) => new Uint8Array(ab)

// ---- HttpClient -----------------------------------------------------------------

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_client_make(execute : (@ffi.Js) -> @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_client_filter_status_ok(client : @ffi.Js) -> @ffi.Js = "filterStatusOk"

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_client_map_request(
  client : @ffi.Js,
  f : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "mapRequest"

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_client_follow_redirects(
  client : @ffi.Js,
  max_redirects : Int32?,
) -> @ffi.Js = "followRedirects"

///|
extern "js" fn ffi_client_exec(client : @ffi.Js, req : @ffi.Js) -> @ffi.Js =
  #| (client, req) => client.execute(req)

///|
extern "js" fn ffi_client_method(
  client : @ffi.Js,
  verb : String,
  url : String,
) -> @ffi.Js =
  #| (client, verb, url) => client[verb](url)

///|
extern "js" fn ffi_import_fetch_layer() -> @ffi.Js =
  #| () => import("effect/http/FetchHttpClient").then((m) => m.layer)

///|
extern "js" fn ffi_http_err_reason_tag(e : @ffi.Js) -> String =
  #| (e) => (e && e.reason && typeof e.reason._tag === "string") ? e.reason._tag : (e && typeof e._tag === "string") ? e._tag : "Unknown"

///|
extern "js" fn ffi_http_err_status(e : @ffi.Js) -> Int32 =
  #| (e) => (e && e.reason && e.reason.response && typeof e.reason.response.status === "number") ? (e.reason.response.status | 0) : (e && e.response && typeof e.response.status === "number") ? (e.response.status | 0) : 0

///|
#module("effect/http/HttpClientError")
extern "js" fn ffi_transport_error(props : @ffi.Js) -> @ffi.Js = "TransportError"

///|
#module("effect/http/HttpClientError")
extern "js" fn ffi_http_client_error(props : @ffi.Js) -> @ffi.Js = "HttpClientError"

///|
extern "js" fn ffi_make_transport_http_error(
  make_http_err : (@ffi.Js) -> @ffi.Js,
  make_transport : (@ffi.Js) -> @ffi.Js,
  req : @ffi.Js,
  description : String,
) -> @ffi.Js =
  #| (HttpClientErr, TransportErr, request, description) => new HttpClientErr({ reason: new TransportErr({ request, description }) })
