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
extern "js" fn ffi_fail_transport_http_error(
  req : @ffi.Js,
  description : String,
) -> @ffi.Js =
  #| (request, description) => import("effect/http/HttpClientError").then((M) => new M.HttpClientError({ reason: new M.TransportError({ request, description }) }))

///|
extern "js" fn ffi_req_empty() -> @ffi.Js =
  #| () => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   return req("effect/http/HttpClientRequest").empty;
  #| }

///|
extern "js" fn ffi_req_hash(req : @ffi.Js) -> @ffi.Js =
  #| (r) => r.hash

///|
extern "js" fn ffi_req_body(req : @ffi.Js) -> @ffi.Js =
  #| (r) => r.body

///|
extern "js" fn ffi_res_cookies(res : @ffi.Js) -> @ffi.Js =
  #| (r) => r.cookies

///|
extern "js" fn ffi_res_request(res : @ffi.Js) -> @ffi.Js =
  #| (r) => r.request

///|
extern "js" fn ffi_srv_req_original_url(req : @ffi.Js) -> String =
  #| (r) => String(r.originalUrl ?? "")

///|
extern "js" fn ffi_srv_req_protocol(req : @ffi.Js) -> @ffi.Js =
  #| (r) => typeof r.protocol === "string" ? r.protocol : undefined

///|
extern "js" fn ffi_srv_req_peer_address(req : @ffi.Js) -> @ffi.Js =
  #| (r) => r.peerAddress

///|
extern "js" fn ffi_http_server_log_address() -> @ffi.Js =
  #| () => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   return req("effect/http/HttpServer").logAddress;
  #| }

// ---- Parity Completion FFI (Phase 12) -----------------------------------------

///|
extern "js" fn ffi_mod_export(mod_spec : String, name : String) -> @ffi.Js =
  #| (modSpec, name) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   return req(modSpec)[name];
  #| }

///|
extern "js" fn ffi_mod_new1(
  mod_spec : String,
  class_name : String,
  arg : @ffi.Js,
) -> @ffi.Js =
  #| (modSpec, className, arg) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   const C = req(modSpec)[className];
  #|   return new C(arg);
  #| }

///|
extern "js" fn ffi_mod_new3(
  mod_spec : String,
  class_name : String,
  a0 : @ffi.Js,
  a1 : @ffi.Js,
  a2 : @ffi.Js,
) -> @ffi.Js =
  #| (modSpec, className, a0, a1, a2) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   const C = req(modSpec)[className];
  #|   return new C(a0, a1, a2);
  #| }

///|
extern "js" fn ffi_mod_new4(
  mod_spec : String,
  class_name : String,
  a0 : @ffi.Js,
  a1 : @ffi.Js,
  a2 : @ffi.Js,
  a3 : @ffi.Js,
) -> @ffi.Js =
  #| (modSpec, className, a0, a1, a2, a3) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   const C = req(modSpec)[className];
  #|   return new C(a0, a1, a2, a3);
  #| }

///|
extern "js" fn ffi_mod_call_spread(
  mod_spec : String,
  fn_name : String,
  strings : FixedArray[String],
  args : FixedArray[@ffi.Js],
) -> @ffi.Js =
  #| (modSpec, fnName, strings, args) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   return req(modSpec)[fnName](strings, ...args);
  #| }

///|
extern "js" fn ffi_make_error_props(
  tag : String,
  input : @ffi.Js,
  cause : @ffi.Js,
) -> @ffi.Js =
  #| (tag, input, cause) => {
  #|   const o = { _tag: tag };
  #|   if (input !== undefined) o.input = input;
  #|   if (cause !== undefined) o.cause = cause;
  #|   return o;
  #| }

///|
extern "js" fn ffi_make_hce_props(
  request : @ffi.Js,
  response : @ffi.Js,
  description : @ffi.Js,
  cause : @ffi.Js,
) -> @ffi.Js =
  #| (request, response, description, cause) => {
  #|   const o = { request };
  #|   if (response !== undefined) o.response = response;
  #|   if (description !== undefined) o.description = description;
  #|   if (cause !== undefined) o.cause = cause;
  #|   return o;
  #| }

///|
extern "js" fn ffi_make_hse_props(
  request : @ffi.Js,
  response : @ffi.Js,
  reason : @ffi.Js,
  description : @ffi.Js,
  cause : @ffi.Js,
) -> @ffi.Js =
  #| (request, response, reason, description, cause) => {
  #|   const o = {};
  #|   if (request !== undefined) o.request = request;
  #|   if (response !== undefined) o.response = response;
  #|   if (reason !== undefined) o.reason = reason;
  #|   if (description !== undefined) o.description = description;
  #|   if (cause !== undefined) o.cause = cause;
  #|   return o;
  #| }

///|
extern "js" fn ffi_make_http_body_error_props(
  reason_tag : String,
  issue : @ffi.Js,
  cause : @ffi.Js,
) -> @ffi.Js =
  #| (reasonTag, issue, cause) => {
  #|   const reason = issue !== undefined ? { _tag: reasonTag, issue } : { _tag: reasonTag };
  #|   const o = { reason };
  #|   if (cause !== undefined) o.cause = cause;
  #|   return o;
  #| }

///|
extern "js" fn ffi_hce_schema_from_error(
  request : @ffi.Js,
  reason : @ffi.Js,
) -> @ffi.Js =
  #| (request, reason) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   const M = req("effect/http/HttpClientError");
  #|   const err = new M.HttpClientError({ reason: reason ?? new M.TransportError({ request }) });
  #|   return M.HttpClientErrorSchema.fromHttpClientError(err);
  #| }

///|
extern "js" fn ffi_hce_schema_props(kind : String, cause : @ffi.Js) -> @ffi.Js =
  #| (kind, cause) => cause === undefined ? { kind } : { kind, cause }

///|
#module("effect/http/HttpClientError")
extern "js" fn ffi_client_error_add_failure_redacted_names(
  cause : @ffi.Js,
  names : FixedArray[String],
) -> Unit = "addFailureRedactedNames"

///|
#module("effect/http/HttpClientError")
extern "js" fn ffi_client_error_add_response_redacted_names(
  response : HttpClientResponse,
  names : FixedArray[String],
) -> Unit = "addResponseRedactedNames"

///|
extern "js" fn ffi_find_my_way_make_raw(options : @ffi.Js) -> @ffi.Js =
  #| (options) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   return req("effect/http/FindMyWay").make(options);
  #| }

///|
#module("effect/http/HttpEffect")
extern "js" fn ffi_effect_to_web_handler(
  effect : @ffi.Js,
  middleware : @ffi.Js,
) -> @ffi.Js = "toWebHandler"

///|
extern "js" fn ffi_call_web_handler(
  handler : @ffi.Js,
  request : @ffi.Js,
  context : @ffi.Js,
) -> @ffi.Js =
  #| (handler, request, context) => context === undefined ? handler(request) : handler(request, context)

///|
extern "js" fn ffi_new_web_request(
  url : String,
  method_ : String,
  headers : @ffi.Js,
  body : @ffi.Js,
) -> @ffi.Js =
  #| (url, method, headers, body) => {
  #|   const init = { method };
  #|   if (headers !== undefined) init.headers = headers;
  #|   if (body !== undefined) init.body = body;
  #|   return new Request(url, init);
  #| }

///|
extern "js" fn ffi_web_response_text_promise(res : @ffi.Js) -> @ffi.Js =
  #| (res) => res.text()

///|
extern "js" fn ffi_is_string(v : @ffi.Js) -> Bool =
  #| (v) => typeof v === "string"

///|
#module("effect/http/HttpMiddleware")
extern "js" fn ffi_middleware_logger(http_app : @ffi.Js) -> @ffi.Js = "logger"

///|
#module("effect/http/HttpMiddleware")
extern "js" fn ffi_middleware_tracer(http_app : @ffi.Js) -> @ffi.Js = "tracer"

///|
#module("effect/http/HttpServer")
extern "js" fn ffi_http_server_address_formatted_with(
  f : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "addressFormattedWith"

///|
#module("effect/http/HttpServer")
extern "js" fn ffi_http_server_with_log_address(layer : @ffi.Js) -> @ffi.Js = "withLogAddress"

///|
extern "js" fn ffi_import_http_server_layer_test_client() -> @ffi.Js =
  #| () => import("effect/http/HttpServer").then((m) => m.layerTestClient)

///|
extern "js" fn ffi_import_http_server_make_test_client() -> @ffi.Js =
  #| () => import("effect/http/HttpServer").then((m) => m.makeTestClient)

///|
#module("effect/http/HttpServerResponse")
extern "js" fn ffi_http_server_response_set_body_keep_headers(
  self_ : HttpServerResponse,
  body : HttpBody,
) -> HttpServerResponse = "setBodyKeepHeaders"

///|
#module("effect/http/HttpServerResponse")
extern "js" fn ffi_server_response_html_text(
  html : String,
) -> HttpServerResponse = "html"

///|
#module("effect/http/HttpServerResponse")
extern "js" fn ffi_server_response_html_0(
  strings : FixedArray[String],
) -> @ffi.Js = "html"

///|
#module("effect/http/HttpServerResponse")
extern "js" fn ffi_server_response_html_stream_0(
  strings : FixedArray[String],
) -> @ffi.Js = "htmlStream"

///|
#module("effect/http/Template")
extern "js" fn ffi_template_make_0(strings : FixedArray[String]) -> @ffi.Js = "make"

///|
#module("effect/http/Template")
extern "js" fn ffi_template_stream_0(strings : FixedArray[String]) -> @ffi.Js = "stream"

///|
#module("effect/http/ProblemDetails")
extern "js" fn ffi_problem_details_fixed_member(value : @ffi.Js) -> @ffi.Js = "fixedMember"

///|
#module("effect/http/ProblemDetails")
extern "js" fn ffi_problem_details_optional_member(schema : @ffi.Js) -> @ffi.Js = "optionalMember"

///|
extern "js" fn ffi_problem_details_make(
  type_ : String,
  status : @ffi.Js,
  title : @ffi.Js,
  detail : @ffi.Js,
  instance : @ffi.Js,
) -> @ffi.Js =
  #| (type, status, title, detail, instance) => {
  #|   const o = { type };
  #|   if (status !== undefined) o.status = status;
  #|   if (title !== undefined) o.title = title;
  #|   if (detail !== undefined) o.detail = detail;
  #|   if (instance !== undefined) o.instance = instance;
  #|   return o;
  #| }

///|
extern "js" fn ffi_json_stringify(v : @ffi.Js) -> String =
  #| (v) => JSON.stringify(v) ?? "null"

///|
extern "js" fn ffi_set_has(s : @ffi.Js, v : String) -> Bool =
  #| (s, v) => s.has(v)

///|
extern "js" fn ffi_set_to_array(s : @ffi.Js) -> FixedArray[String] =
  #| (s) => Array.from(s)

///|
extern "js" fn ffi_array_to_fixed(arr : @ffi.Js) -> FixedArray[@ffi.Js] =
  #| (arr) => Array.isArray(arr) ? arr : Array.from(arr)

///|
extern "js" fn ffi_pair_at(pair : @ffi.Js, idx : Int32) -> @ffi.Js =
  #| (pair, idx) => pair[idx]

///|
extern "js" fn ffi_new_form_data() -> @ffi.Js =
  #| () => new FormData()

///|
extern "js" fn ffi_form_data_append(
  fd : @ffi.Js,
  key : String,
  value : String,
) -> Unit =
  #| (fd, key, value) => { fd.append(key, value); }

///|
extern "js" fn ffi_form_data_get(fd : @ffi.Js, key : String) -> @ffi.Js =
  #| (fd, key) => fd.get(key)
