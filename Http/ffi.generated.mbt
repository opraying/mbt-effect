// Generated FFI declarations by scripts/gen-effect.mjs for Http. Do not edit.

///|
#module("effect/http/Cookies")
extern "js" fn ffi_cookies_is_cookies(u : @ffi.Js) -> Bool = "isCookies"

///|
#module("effect/http/Cookies")
extern "js" fn ffi_cookies_is_cookie(u : @ffi.Js) -> Bool = "isCookie"

///|
#module("effect/http/Cookies")
extern "js" fn ffi_cookies_is_cookies_error(u : @ffi.Js) -> Bool = "isCookiesError"

///|
#module("effect/http/Cookies")
extern "js" fn ffi_cookies_from_readonly_record(cookies : @ffi.Js) -> Cookies = "fromReadonlyRecord"

///|
#module("effect/http/Cookies")
extern "js" fn ffi_cookies_from_iterable(cookies : @ffi.Js) -> Cookies = "fromIterable"

///|
#module("effect/http/Cookies")
extern "js" fn ffi_cookies_from_set_cookie(headers : @ffi.Js) -> Cookies = "fromSetCookie"

///|
#module("effect/http/Cookies")
extern "js" fn ffi_cookies_is_empty(self_ : Cookies) -> Bool = "isEmpty"

///|
extern "js" fn ffi_opts_cookies_options(
  domain : @ffi.Js,
  expires : @ffi.Js,
  max_age : @ffi.Js,
  path : @ffi.Js,
  priority : @ffi.Js,
  http_only : @ffi.Js,
  secure : @ffi.Js,
  partitioned : @ffi.Js,
  same_site : @ffi.Js,
  host_only : @ffi.Js,
) -> @ffi.Js =
  #| (domain, expires, maxAge, path, priority, httpOnly, secure, partitioned, sameSite, hostOnly) => {
  #|   const _o = {};
  #|   if (domain !== undefined) _o["domain"] = domain;
  #|   if (expires !== undefined) _o["expires"] = expires;
  #|   if (maxAge !== undefined) _o["maxAge"] = maxAge;
  #|   if (path !== undefined) _o["path"] = path;
  #|   if (priority !== undefined) _o["priority"] = priority;
  #|   if (httpOnly !== undefined) _o["httpOnly"] = httpOnly;
  #|   if (secure !== undefined) _o["secure"] = secure;
  #|   if (partitioned !== undefined) _o["partitioned"] = partitioned;
  #|   if (sameSite !== undefined) _o["sameSite"] = sameSite;
  #|   if (hostOnly !== undefined) _o["hostOnly"] = hostOnly;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/http/Cookies")
extern "js" fn ffi_cookies_make_cookie(
  name : String,
  value : String,
  options : @ffi.Js,
) -> @ffi.Js = "makeCookie"

///|
#module("effect/http/Cookies")
extern "js" fn ffi_cookies_make_cookie_unsafe(
  name : String,
  value : String,
  options : @ffi.Js,
) -> Cookie = "makeCookieUnsafe"

///|
#module("effect/http/Cookies")
extern "js" fn ffi_cookies_set_cookie(
  self_ : Cookies,
  cookie : Cookie,
) -> Cookies = "setCookie"

///|
#module("effect/http/Cookies")
extern "js" fn ffi_cookies_set_all_cookie(
  self_ : Cookies,
  cookies : @ffi.Js,
) -> Cookies = "setAllCookie"

///|
#module("effect/http/Cookies")
extern "js" fn ffi_cookies_merge(self_ : Cookies, that : Cookies) -> Cookies = "merge"

///|
#module("effect/http/Cookies")
extern "js" fn ffi_cookies_remove(self_ : Cookies, name : String) -> Cookies = "remove"

///|
#module("effect/http/Cookies")
extern "js" fn ffi_cookies_get(self_ : Cookies, name : String) -> @ffi.Js = "get"

///|
#module("effect/http/Cookies")
extern "js" fn ffi_cookies_get_value(self_ : Cookies, name : String) -> @ffi.Js = "getValue"

///|
#module("effect/http/Cookies")
extern "js" fn ffi_cookies_set(
  self_ : Cookies,
  name : String,
  value : String,
  options : @ffi.Js,
) -> @ffi.Js = "set"

///|
#module("effect/http/Cookies")
extern "js" fn ffi_cookies_set_unsafe(
  self_ : Cookies,
  name : String,
  value : String,
  options : @ffi.Js,
) -> Cookies = "setUnsafe"

///|
extern "js" fn ffi_opts_cookies_options_2(
  domain : @ffi.Js,
  path : @ffi.Js,
  priority : @ffi.Js,
  http_only : @ffi.Js,
  secure : @ffi.Js,
  partitioned : @ffi.Js,
  same_site : @ffi.Js,
  host_only : @ffi.Js,
) -> @ffi.Js =
  #| (domain, path, priority, httpOnly, secure, partitioned, sameSite, hostOnly) => {
  #|   const _o = {};
  #|   if (domain !== undefined) _o["domain"] = domain;
  #|   if (path !== undefined) _o["path"] = path;
  #|   if (priority !== undefined) _o["priority"] = priority;
  #|   if (httpOnly !== undefined) _o["httpOnly"] = httpOnly;
  #|   if (secure !== undefined) _o["secure"] = secure;
  #|   if (partitioned !== undefined) _o["partitioned"] = partitioned;
  #|   if (sameSite !== undefined) _o["sameSite"] = sameSite;
  #|   if (hostOnly !== undefined) _o["hostOnly"] = hostOnly;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/http/Cookies")
extern "js" fn ffi_cookies_expire_cookie(
  self_ : Cookies,
  name : String,
  options : @ffi.Js,
) -> @ffi.Js = "expireCookie"

///|
#module("effect/http/Cookies")
extern "js" fn ffi_cookies_expire_cookie_unsafe(
  self_ : Cookies,
  name : String,
  options : @ffi.Js,
) -> Cookies = "expireCookieUnsafe"

///|
#module("effect/http/Cookies")
extern "js" fn ffi_cookies_set_all(
  self_ : Cookies,
  cookies : @ffi.Js,
) -> @ffi.Js = "setAll"

///|
#module("effect/http/Cookies")
extern "js" fn ffi_cookies_set_all_unsafe(
  self_ : Cookies,
  cookies : @ffi.Js,
) -> Cookies = "setAllUnsafe"

///|
#module("effect/http/Cookies")
extern "js" fn ffi_cookie_serialize_cookie(self_ : Cookie) -> String = "serializeCookie"

///|
#module("effect/http/Cookies")
extern "js" fn ffi_cookies_to_cookie_header(self_ : Cookies) -> String = "toCookieHeader"

///|
#module("effect/http/Cookies")
extern "js" fn ffi_cookies_to_record(self_ : Cookies) -> @ffi.Js = "toRecord"

///|
#module("effect/http/Cookies")
extern "js" fn ffi_cookies_to_set_cookie_headers(self_ : Cookies) -> @ffi.Js = "toSetCookieHeaders"

///|
#module("effect/http/Cookies")
extern "js" fn ffi_cookies_merge_into_array(
  self_ : @ffi.Js,
  url : String,
  cookies : Cookies,
  now : Double,
) -> @ffi.Js = "mergeIntoArray"

///|
#module("effect/http/Cookies")
extern "js" fn ffi_cookies_to_request_cookie_header(
  self_ : @ffi.Js,
  url : String,
  now : Double,
) -> @ffi.Js = "toRequestCookieHeader"

///|
#module("effect/http/Cookies")
extern "js" fn ffi_cookies_parse_header(header : String) -> @ffi.Js = "parseHeader"

///|
#module("effect/http/Etag")
extern "js" fn ffi_etag_to_string(self_ : Etag) -> String = "toString"

///|
extern "js" fn ffi_svc_generator_from_file_info(
  self_ : Generator,
  info : @ffi.Js,
) -> @ffi.Js =
  #| (self_, info) => self_.fromFileInfo(info)

///|
extern "js" fn ffi_svc_generator_from_file_web(
  self_ : Generator,
  file : FileLike,
) -> @ffi.Js =
  #| (self_, file) => self_.fromFileWeb(file)

///|
extern "js" fn ffi_etag_layer() -> @ffi.Js =
  #| () => import("effect/http/Etag").then((m) => m.layer)

///|
extern "js" fn ffi_etag_layer_weak() -> @ffi.Js =
  #| () => import("effect/http/Etag").then((m) => m.layerWeak)

///|
extern "js" fn ffi_opts_find_my_way_options(
  ignore_trailing_slash : @ffi.Js,
  ignore_duplicate_slashes : @ffi.Js,
  case_sensitive : @ffi.Js,
  max_param_length : @ffi.Js,
  use_semicolon_delimiter : @ffi.Js,
  decode_static_path : @ffi.Js,
) -> @ffi.Js =
  #| (ignoreTrailingSlash, ignoreDuplicateSlashes, caseSensitive, maxParamLength, useSemicolonDelimiter, decodeStaticPath) => {
  #|   const _o = {};
  #|   if (ignoreTrailingSlash !== undefined) _o["ignoreTrailingSlash"] = ignoreTrailingSlash;
  #|   if (ignoreDuplicateSlashes !== undefined) _o["ignoreDuplicateSlashes"] = ignoreDuplicateSlashes;
  #|   if (caseSensitive !== undefined) _o["caseSensitive"] = caseSensitive;
  #|   if (maxParamLength !== undefined) _o["maxParamLength"] = maxParamLength;
  #|   if (useSemicolonDelimiter !== undefined) _o["useSemicolonDelimiter"] = useSemicolonDelimiter;
  #|   if (decodeStaticPath !== undefined) _o["decodeStaticPath"] = decodeStaticPath;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/http/FindMyWay")
extern "js" fn ffi_find_my_way_make(options : @ffi.Js) -> Router = "make"

///|
#module("effect/http/Headers")
extern "js" fn ffi_headers_is_headers(u : @ffi.Js) -> Bool = "isHeaders"

///|
#module("effect/http/Headers")
extern "js" fn ffi_headers_equivalence(self_ : Headers, that : Headers) -> Bool = "Equivalence"

///|
#module("effect/http/Headers")
extern "js" fn ffi_headers_from_record_unsafe(input : @ffi.Js) -> Headers = "fromRecordUnsafe"

///|
#module("effect/http/Headers")
extern "js" fn ffi_headers_redact(self_ : Headers, key : String) -> @ffi.Js = "redact"

///|
#module("effect/http/Headers")
extern "js" fn ffi_headers_is_redacted_name(
  name : String,
  patterns : @ffi.Js,
) -> Bool = "isRedactedName"

///|
#module("effect/http/Headers")
extern "js" fn ffi_headers_is_header_parse_error(u : @ffi.Js) -> Bool = "isHeaderParseError"

///|
#module("effect/http/Headers")
extern "js" fn ffi_headers_parse_http_date(input : String) -> @ffi.Js = "parseHttpDate"

///|
#module("effect/http/Headers")
extern "js" fn ffi_headers_format_http_date(self_ : @ffi.Js) -> String = "formatHttpDate"

///|
#module("effect/http/Headers")
extern "js" fn ffi_headers_retry_after_duration(input : @ffi.Js) -> RetryAfter = "retryAfterDuration"

///|
#module("effect/http/Headers")
extern "js" fn ffi_headers_retry_after_date_time(
  date_time : @ffi.Js,
) -> RetryAfter = "retryAfterDateTime"

///|
#module("effect/http/Headers")
extern "js" fn ffi_headers_parse_retry_after(input : String) -> @ffi.Js = "parseRetryAfter"

///|
#module("effect/http/Headers")
extern "js" fn ffi_retry_after_format_retry_after(self_ : RetryAfter) -> String = "formatRetryAfter"

///|
#module("effect/http/Headers")
extern "js" fn ffi_retry_after_retry_after_delay(
  self_ : RetryAfter,
  now : Double,
) -> @ffi.Js = "retryAfterDelay"

///|
#module("effect/http/Headers")
extern "js" fn ffi_retry_after_retry_after_equivalence(
  self_ : RetryAfter,
  that : RetryAfter,
) -> Bool = "RetryAfterEquivalence"

///|
#module("effect/http/HttpBody")
extern "js" fn ffi_body_is_http_body(u : @ffi.Js) -> Bool = "isHttpBody"

///|
#module("effect/http/HttpBody")
extern "js" fn ffi_body_is_http_body_error(u : @ffi.Js) -> Bool = "isHttpBodyError"

///|
extern "js" fn ffi_opts_http_body_options(
  content_type : @ffi.Js,
  content_length : @ffi.Js,
) -> @ffi.Js =
  #| (contentType, contentLength) => {
  #|   const _o = {};
  #|   if (contentType !== undefined) _o["contentType"] = contentType;
  #|   if (contentLength !== undefined) _o["contentLength"] = contentLength;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/http/HttpBody")
extern "js" fn ffi_body_raw(body : @ffi.Js, options : @ffi.Js) -> HttpBody = "raw"

///|
#module("effect/http/HttpBody")
extern "js" fn ffi_body_uint8_array(
  body : Bytes,
  content_type : @ffi.Js,
) -> HttpBody = "uint8Array"

///|
#module("effect/http/HttpBody")
extern "js" fn ffi_body_text(body : String, content_type : @ffi.Js) -> HttpBody = "text"

///|
#module("effect/http/HttpBody")
extern "js" fn ffi_body_json_unsafe(
  body : @ffi.Js,
  content_type : @ffi.Js,
) -> HttpBody = "jsonUnsafe"

///|
#module("effect/http/HttpBody")
extern "js" fn ffi_body_json(body : @ffi.Js, content_type : @ffi.Js) -> @ffi.Js = "json"

///|
extern "js" fn ffi_opts_http_body_options_2(
  errors : @ffi.Js,
  on_excess_property : @ffi.Js,
  disable_checks : @ffi.Js,
  concurrency : @ffi.Js,
  report_input : @ffi.Js,
) -> @ffi.Js =
  #| (errors, onExcessProperty, disableChecks, concurrency, reportInput) => {
  #|   const _o = {};
  #|   if (errors !== undefined) _o["errors"] = errors;
  #|   if (onExcessProperty !== undefined) _o["onExcessProperty"] = onExcessProperty;
  #|   if (disableChecks !== undefined) _o["disableChecks"] = disableChecks;
  #|   if (concurrency !== undefined) _o["concurrency"] = concurrency;
  #|   if (reportInput !== undefined) _o["reportInput"] = reportInput;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/http/HttpBody")
extern "js" fn ffi_body_json_schema(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> HttpBodyJsonSchemaOut = "jsonSchema"

///|
#module("effect/http/HttpBody")
extern "js" fn ffi_body_url_params(
  url_params : UrlParams,
  content_type : @ffi.Js,
) -> HttpBody = "urlParams"

///|
#module("effect/http/HttpBody")
extern "js" fn ffi_body_form_data(body : FormData) -> HttpBody = "formData"

///|
#module("effect/http/HttpBody")
extern "js" fn ffi_body_form_data_record(entries : FormDataInput) -> HttpBody = "formDataRecord"

///|
#module("effect/http/HttpBody")
extern "js" fn ffi_body_stream(
  body : @ffi.Js,
  content_type : @ffi.Js,
  content_length : @ffi.Js,
) -> HttpBody = "stream"

///|
extern "js" fn ffi_opts_http_body_options_3(
  bytes_to_read : @ffi.Js,
  chunk_size : @ffi.Js,
  offset : @ffi.Js,
  content_type : @ffi.Js,
) -> @ffi.Js =
  #| (bytesToRead, chunkSize, offset, contentType) => {
  #|   const _o = {};
  #|   if (bytesToRead !== undefined) _o["bytesToRead"] = bytesToRead;
  #|   if (chunkSize !== undefined) _o["chunkSize"] = chunkSize;
  #|   if (offset !== undefined) _o["offset"] = offset;
  #|   if (contentType !== undefined) _o["contentType"] = contentType;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/http/HttpBody")
extern "js" fn ffi_body_file(path : String, options : @ffi.Js) -> @ffi.Js = "file"

///|
#module("effect/http/HttpBody")
extern "js" fn ffi_body_file_from_info(
  path : String,
  info : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "fileFromInfo"

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_client_is_http_client(u : @ffi.Js) -> Bool = "isHttpClient"

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_client_execute(request : HttpClientRequest) -> @ffi.Js = "execute"

///|
extern "js" fn ffi_opts_http_client_options(
  url_params : @ffi.Js,
  hash : @ffi.Js,
  headers : @ffi.Js,
  accept : @ffi.Js,
  accept_json : @ffi.Js,
) -> @ffi.Js =
  #| (urlParams, hash, headers, accept, acceptJson) => {
  #|   const _o = {};
  #|   if (urlParams !== undefined) _o["urlParams"] = urlParams;
  #|   if (hash !== undefined) _o["hash"] = hash;
  #|   if (headers !== undefined) _o["headers"] = headers;
  #|   if (accept !== undefined) _o["accept"] = accept;
  #|   if (acceptJson !== undefined) _o["acceptJson"] = acceptJson;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_client_get(url : String, options : @ffi.Js) -> @ffi.Js = "get"

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_client_query(url : String, options : @ffi.Js) -> @ffi.Js = "query"

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_client_head(url : String, options : @ffi.Js) -> @ffi.Js = "head"

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_client_post(url : String, options : @ffi.Js) -> @ffi.Js = "post"

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_client_patch(url : String, options : @ffi.Js) -> @ffi.Js = "patch"

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_client_put(url : String, options : @ffi.Js) -> @ffi.Js = "put"

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_client_del(url : String, options : @ffi.Js) -> @ffi.Js = "del"

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_client_options(url : String, options : @ffi.Js) -> @ffi.Js = "options"

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_with_transform(
  self_ : With,
  f : (@ffi.Js, @ffi.Js) -> @ffi.Js,
) -> With = "transform"

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_with_transform_response(
  self_ : With,
  f : (@ffi.Js) -> @ffi.Js,
) -> With = "transformResponse"

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_with_catch_tags(self_ : With, cases : @ffi.Js) -> With = "catchTags"

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_with_filter_or_fail(
  self_ : With,
  refinement : (@ffi.Js) -> Bool,
  or_fail_with : (@ffi.Js) -> @ffi.Js,
) -> With = "filterOrFail"

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_client_make_with(
  postprocess : (@ffi.Js) -> @ffi.Js,
  preprocess : Preprocess,
) -> With = "makeWith"

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_with_map_request_input(
  self_ : With,
  f : (@ffi.Js) -> @ffi.Js,
) -> With = "mapRequestInput"

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_with_map_request_input_effect(
  self_ : With,
  f : (@ffi.Js) -> @ffi.Js,
) -> With = "mapRequestInputEffect"

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_with_retry(self_ : With, options : @ffi.Js) -> With = "retry"

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_with_timeout(self_ : With, duration : @ffi.Js) -> With = "timeout"

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_with_with_rate_limiter(
  self_ : With,
  options : HttpClientOptionsHandle,
) -> With = "withRateLimiter"

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_with_with_circuit_breaker(
  self_ : With,
  options : HttpClientOptionsHandle,
) -> With = "withCircuitBreaker"

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_client_circuit_breaker_classifier(exit : @ffi.Js) -> @ffi.Js = "circuitBreakerClassifier"

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_with_tap(self_ : With, f : (@ffi.Js) -> @ffi.Js) -> With = "tap"

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_with_tap_error(
  self_ : With,
  f : (@ffi.Js) -> @ffi.Js,
) -> With = "tapError"

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_with_with_cookies_ref(self_ : With, ref_ : @ffi.Js) -> With = "withCookiesRef"

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_with_with_scope(self_ : With) -> With = "withScope"

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_client_layer_merged_context(effect : @ffi.Js) -> @ffi.Js = "layerMergedContext"

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_client_is_transient_error(error : @ffi.Js) -> Bool = "isTransientError"

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_client_is_transient_response(
  response : HttpClientResponse,
) -> Bool = "isTransientResponse"

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_with_catch_(self_ : With, f : (@ffi.Js) -> @ffi.Js) -> With = "catch"

///|
#module("effect/http/HttpClientError")
extern "js" fn ffi_client_error_is_http_client_error(u : @ffi.Js) -> Bool = "isHttpClientError"

///|
#module("effect/http/HttpClientRequest")
extern "js" fn ffi_client_request_is_http_client_request(u : @ffi.Js) -> Bool = "isHttpClientRequest"

///|
#module("effect/http/HttpClientRequest")
extern "js" fn ffi_client_request_make_with(
  method_ : String,
  url : String,
  url_params : UrlParams,
  hash : @ffi.Js,
  headers : Headers,
  body : HttpBody,
) -> HttpClientRequest = "makeWith"

///|
#module("effect/http/HttpClientRequest")
extern "js" fn ffi_client_request_make(
  method_ : @ffi.Js,
) -> HttpClientRequestMakeOut = "make"

///|
#module("effect/http/HttpClientRequest")
extern "js" fn ffi_client_request_query(
  url : String,
  options : @ffi.Js,
) -> HttpClientRequest = "query"

///|
#module("effect/http/HttpClientRequest")
extern "js" fn ffi_client_request_trace(
  url : String,
  options : @ffi.Js,
) -> HttpClientRequest = "trace"

///|
#module("effect/http/HttpClientRequest")
extern "js" fn ffi_http_client_request_modify(
  self_ : HttpClientRequest,
  options : HttpClientRequestOptions,
) -> HttpClientRequest = "modify"

///|
#module("effect/http/HttpClientRequest")
extern "js" fn ffi_http_client_request_set_method(
  self_ : HttpClientRequest,
  method_ : @ffi.Js,
) -> HttpClientRequest = "setMethod"

///|
#module("effect/http/HttpClientRequest")
extern "js" fn ffi_http_client_request_update_headers(
  self_ : HttpClientRequest,
  f : (@ffi.Js) -> @ffi.Js,
) -> HttpClientRequest = "updateHeaders"

///|
#module("effect/http/HttpClientRequest")
extern "js" fn ffi_http_client_request_remove_header(
  self_ : HttpClientRequest,
  key : String,
) -> HttpClientRequest = "removeHeader"

///|
#module("effect/http/HttpClientRequest")
extern "js" fn ffi_http_client_request_accept(
  self_ : HttpClientRequest,
  media_type : String,
) -> HttpClientRequest = "accept"

///|
#module("effect/http/HttpClientRequest")
extern "js" fn ffi_http_client_request_upgrade(
  self_ : HttpClientRequest,
  protocol : String,
) -> HttpClientRequest = "upgrade"

///|
#module("effect/http/HttpClientRequest")
extern "js" fn ffi_http_client_request_set_url(
  self_ : HttpClientRequest,
  url : String,
) -> HttpClientRequest = "setUrl"

///|
#module("effect/http/HttpClientRequest")
extern "js" fn ffi_http_client_request_update_url(
  self_ : HttpClientRequest,
  f : (@ffi.Js) -> @ffi.Js,
) -> HttpClientRequest = "updateUrl"

///|
#module("effect/http/HttpClientRequest")
extern "js" fn ffi_http_client_request_append_url_param(
  self_ : HttpClientRequest,
  key : String,
  value : RedactedSecret,
) -> HttpClientRequest = "appendUrlParam"

///|
#module("effect/http/HttpClientRequest")
extern "js" fn ffi_http_client_request_append_url_params(
  self_ : HttpClientRequest,
  input : UrlParams,
) -> HttpClientRequest = "appendUrlParams"

///|
#module("effect/http/HttpClientRequest")
extern "js" fn ffi_http_client_request_set_hash(
  self_ : HttpClientRequest,
  hash : String,
) -> HttpClientRequest = "setHash"

///|
#module("effect/http/HttpClientRequest")
extern "js" fn ffi_http_client_request_remove_hash(
  self_ : HttpClientRequest,
) -> HttpClientRequest = "removeHash"

///|
#module("effect/http/HttpClientRequest")
extern "js" fn ffi_http_client_request_set_body(
  self_ : HttpClientRequest,
  body : HttpBody,
) -> HttpClientRequest = "setBody"

///|
extern "js" fn ffi_opts_http_client_request_options(
  min_size : @ffi.Js,
) -> @ffi.Js =
  #| (minSize) => {
  #|   const _o = {};
  #|   if (minSize !== undefined) _o["minSize"] = minSize;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/http/HttpClientRequest")
extern "js" fn ffi_http_client_request_compress_body(
  self_ : HttpClientRequest,
  algorithm : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "compressBody"

///|
#module("effect/http/HttpClientRequest")
extern "js" fn ffi_http_client_request_body_json(
  self_ : HttpClientRequest,
  body : @ffi.Js,
) -> @ffi.Js = "bodyJson"

///|
#module("effect/http/HttpClientRequest")
extern "js" fn ffi_http_client_request_body_json_unsafe(
  self_ : HttpClientRequest,
  body : @ffi.Js,
) -> HttpClientRequest = "bodyJsonUnsafe"

///|
#module("effect/http/HttpClientRequest")
extern "js" fn ffi_http_client_request_body_url_params(
  self_ : HttpClientRequest,
  input : UrlParams,
) -> HttpClientRequest = "bodyUrlParams"

///|
#module("effect/http/HttpClientRequest")
extern "js" fn ffi_http_client_request_body_form_data(
  self_ : HttpClientRequest,
  body : FormData,
) -> HttpClientRequest = "bodyFormData"

///|
#module("effect/http/HttpClientRequest")
extern "js" fn ffi_http_client_request_body_form_data_record(
  self_ : HttpClientRequest,
  entries : FormDataInput,
) -> HttpClientRequest = "bodyFormDataRecord"

///|
#module("effect/http/HttpClientRequest")
extern "js" fn ffi_http_client_request_body_stream(
  self_ : HttpClientRequest,
  body : @ffi.Js,
  options : @ffi.Js,
) -> HttpClientRequest = "bodyStream"

///|
#module("effect/http/HttpClientRequest")
extern "js" fn ffi_http_client_request_body_file(
  self_ : HttpClientRequest,
  path : String,
  options : @ffi.Js,
) -> @ffi.Js = "bodyFile"

///|
#module("effect/http/HttpClientRequest")
extern "js" fn ffi_http_client_request_to_url(
  self_ : HttpClientRequest,
) -> @ffi.Js = "toUrl"

///|
#module("effect/http/HttpClientRequest")
extern "js" fn ffi_client_request_from_web(
  request : Request,
) -> HttpClientRequest = "fromWeb"

///|
extern "js" fn ffi_opts_http_client_request_options_2(
  context : @ffi.Js,
) -> @ffi.Js =
  #| (context) => {
  #|   const _o = {};
  #|   if (context !== undefined) _o["context"] = context;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/http/HttpClientRequest")
extern "js" fn ffi_http_client_request_to_web_result(
  self_ : HttpClientRequest,
  options : @ffi.Js,
) -> @ffi.Js = "toWebResult"

///|
#module("effect/http/HttpClientRequest")
extern "js" fn ffi_http_client_request_to_web(
  self_ : HttpClientRequest,
  options : @ffi.Js,
) -> @ffi.Js = "toWeb"

///|
#module("effect/http/HttpClientResponse")
extern "js" fn ffi_http_client_response_to_web(
  self_ : HttpClientResponse,
) -> @ffi.Js = "toWeb"

///|
#module("effect/http/HttpClientResponse")
extern "js" fn ffi_client_response_schema_json(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> HttpClientResponseSchemaJsonOut = "schemaJson"

///|
#module("effect/http/HttpClientResponse")
extern "js" fn ffi_client_response_schema_no_body(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> HttpClientResponseSchemaNoBodyOut = "schemaNoBody"

///|
#module("effect/http/HttpClientResponse")
extern "js" fn ffi_http_client_response_match_status(
  self_ : HttpClientResponse,
  cases : @ffi.Js,
) -> HttpClientResponseMatchStatusOut = "matchStatus"

///|
#module("effect/http/HttpClientResponse")
extern "js" fn ffi_http_client_response_filter_status(
  self_ : HttpClientResponse,
  f : (@ffi.Js) -> Bool,
) -> @ffi.Js = "filterStatus"

///|
#module("effect/http/HttpClientResponse")
extern "js" fn ffi_client_response_schema_body_url_params(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> HttpClientResponseSchemaBodyUrlParamsOut = "schemaBodyUrlParams"

///|
#module("effect/http/HttpClientResponse")
extern "js" fn ffi_client_response_schema_headers(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> HttpClientResponseSchemaHeadersOut = "schemaHeaders"

///|
#module("effect/http/HttpEffect")
extern "js" fn ffi_effect_to_handled(
  self_ : @ffi.Js,
  handle_response : (@ffi.Js, @ffi.Js) -> @ffi.Js,
  middleware : @ffi.Js,
) -> @ffi.Js = "toHandled"

///|
#module("effect/http/HttpEffect")
extern "js" fn ffi_effect_scope_disable_close(scope : @ffi.Js) -> Unit = "scopeDisableClose"

///|
#module("effect/http/HttpEffect")
extern "js" fn ffi_effect_scope_transfer_to_stream(
  response : HttpServerResponse,
) -> HttpServerResponse = "scopeTransferToStream"

///|
#module("effect/http/HttpEffect")
extern "js" fn ffi_effect_append_pre_response_handler(
  handler : PreResponseHandler,
) -> @ffi.Js = "appendPreResponseHandler"

///|
#module("effect/http/HttpEffect")
extern "js" fn ffi_effect_append_pre_response_handler_unsafe(
  context : @ffi.Js,
  handler : PreResponseHandler,
) -> Unit = "appendPreResponseHandlerUnsafe"

///|
#module("effect/http/HttpEffect")
extern "js" fn ffi_effect_with_pre_response_handler(
  self_ : @ffi.Js,
  handler : PreResponseHandler,
) -> @ffi.Js = "withPreResponseHandler"

///|
#module("effect/http/HttpEffect")
extern "js" fn ffi_effect_to_web_handler_with(
  context : @ffi.Js,
) -> HttpEffectToWebHandlerWithOut = "toWebHandlerWith"

///|
#module("effect/http/HttpEffect")
extern "js" fn ffi_effect_to_web_handler_layer_with(
  layer : @ffi.Js,
  options : @ffi.Js,
) -> HttpEffectToWebHandlerLayerWithOut = "toWebHandlerLayerWith"

///|
extern "js" fn ffi_opts_http_effect_options(memo_map : @ffi.Js) -> @ffi.Js =
  #| (memoMap) => {
  #|   const _o = {};
  #|   if (memoMap !== undefined) _o["memoMap"] = memoMap;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/http/HttpEffect")
extern "js" fn ffi_effect_to_web_handler_layer(
  self_ : @ffi.Js,
  layer : @ffi.Js,
  options : @ffi.Js,
) -> HttpEffectToWebHandlerLayerOut = "toWebHandlerLayer"

///|
#module("effect/http/HttpEffect")
extern "js" fn ffi_effect_from_web_handler(
  handler : HttpEffectHandler,
) -> @ffi.Js = "fromWebHandler"

///|
#module("effect/http/HttpIncomingMessage")
extern "js" fn ffi_incoming_message_is_http_incoming_message(
  u : @ffi.Js,
) -> Bool = "isHttpIncomingMessage"

///|
#module("effect/http/HttpIncomingMessage")
extern "js" fn ffi_incoming_message_schema_body_json(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> HttpIncomingMessageSchemaBodyJsonOut = "schemaBodyJson"

///|
#module("effect/http/HttpIncomingMessage")
extern "js" fn ffi_incoming_message_schema_body_url_params(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> HttpIncomingMessageSchemaBodyUrlParamsOut = "schemaBodyUrlParams"

///|
#module("effect/http/HttpIncomingMessage")
extern "js" fn ffi_incoming_message_schema_headers(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> HttpIncomingMessageSchemaHeadersOut = "schemaHeaders"

///|
#module("effect/http/HttpIncomingMessage")
extern "js" fn ffi_http_incoming_message_inspect(
  self_ : HttpIncomingMessage,
  that : HttpObject,
) -> HttpObject = "inspect"

///|
#module("effect/http/HttpMethod")
extern "js" fn ffi_method_has_body(method_ : @ffi.Js) -> Bool = "hasBody"

///|
#module("effect/http/HttpMethod")
extern "js" fn ffi_method_is_http_method(u : @ffi.Js) -> Bool = "isHttpMethod"

///|
#module("effect/http/HttpMiddleware")
extern "js" fn ffi_middleware_make(middleware : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/http/HttpMiddleware")
extern "js" fn ffi_middleware_with_logger_disabled(self_ : @ffi.Js) -> @ffi.Js = "withLoggerDisabled"

///|
#module("effect/http/HttpMiddleware")
extern "js" fn ffi_middleware_layer_tracer_disabled_for_urls(
  urls : @ffi.Js,
) -> @ffi.Js = "layerTracerDisabledForUrls"

///|
#module("effect/http/HttpMiddleware")
extern "js" fn ffi_middleware_x_forwarded_headers(
  options : TrustedProxyOptions,
) -> HttpMiddlewareXForwardedHeadersOut = "xForwardedHeaders"

///|
#module("effect/http/HttpMiddleware")
extern "js" fn ffi_middleware_search_params_parser(
  http_app : @ffi.Js,
) -> @ffi.Js = "searchParamsParser"

///|
extern "js" fn ffi_opts_http_middleware_options(
  allowed_methods : @ffi.Js,
  allowed_headers : @ffi.Js,
  exposed_headers : @ffi.Js,
  max_age : @ffi.Js,
  credentials : @ffi.Js,
) -> @ffi.Js =
  #| (allowedMethods, allowedHeaders, exposedHeaders, maxAge, credentials) => {
  #|   const _o = {};
  #|   if (allowedMethods !== undefined) _o["allowedMethods"] = allowedMethods;
  #|   if (allowedHeaders !== undefined) _o["allowedHeaders"] = allowedHeaders;
  #|   if (exposedHeaders !== undefined) _o["exposedHeaders"] = exposedHeaders;
  #|   if (maxAge !== undefined) _o["maxAge"] = maxAge;
  #|   if (credentials !== undefined) _o["credentials"] = credentials;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/http/HttpMiddleware")
extern "js" fn ffi_middleware_cors(options : @ffi.Js) -> HttpMiddlewareCorsOut = "cors"

///|
extern "js" fn ffi_opts_http_middleware_options_2(
  algorithms : @ffi.Js,
  min_size : @ffi.Js,
) -> @ffi.Js =
  #| (algorithms, minSize) => {
  #|   const _o = {};
  #|   if (algorithms !== undefined) _o["algorithms"] = algorithms;
  #|   if (minSize !== undefined) _o["minSize"] = minSize;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/http/HttpMiddleware")
extern "js" fn ffi_middleware_compression(
  options : @ffi.Js,
) -> HttpMiddlewareCompressionOut = "compression"

///|
extern "js" fn ffi_opts_http_middleware_options_3(
  max_decompressed_size : @ffi.Js,
) -> @ffi.Js =
  #| (maxDecompressedSize) => {
  #|   const _o = {};
  #|   if (maxDecompressedSize !== undefined) _o["maxDecompressedSize"] = maxDecompressedSize;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/http/HttpMiddleware")
extern "js" fn ffi_middleware_decompression(
  options : @ffi.Js,
) -> HttpMiddlewareDecompressionOut = "decompression"

///|
extern "js" fn ffi_opts_http_platform_options(
  status : @ffi.Js,
  status_text : @ffi.Js,
  headers : @ffi.Js,
  content_type : @ffi.Js,
  bytes_to_read : @ffi.Js,
  chunk_size : @ffi.Js,
  offset : @ffi.Js,
) -> @ffi.Js =
  #| (status, statusText, headers, contentType, bytesToRead, chunkSize, offset) => {
  #|   const _o = {};
  #|   if (status !== undefined) _o["status"] = status;
  #|   if (statusText !== undefined) _o["statusText"] = statusText;
  #|   if (headers !== undefined) _o["headers"] = headers;
  #|   if (contentType !== undefined) _o["contentType"] = contentType;
  #|   if (bytesToRead !== undefined) _o["bytesToRead"] = bytesToRead;
  #|   if (chunkSize !== undefined) _o["chunkSize"] = chunkSize;
  #|   if (offset !== undefined) _o["offset"] = offset;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_svc_http_platform_file_response(
  self_ : HttpPlatform,
  path : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, path, options) => self_.fileResponse(path, options)

///|
extern "js" fn ffi_svc_http_platform_file_web_response(
  self_ : HttpPlatform,
  file : FileLike,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, file, options) => self_.fileWebResponse(file, options)

///|
#module("effect/http/HttpPlatform")
extern "js" fn ffi_platform_make(impl_ : @ffi.Js) -> @ffi.Js = "make"

///|
extern "js" fn ffi_platform_layer() -> @ffi.Js =
  #| () => import("effect/http/HttpPlatform").then((m) => m.layer)

///|
#module("effect/http/HttpPlatform")
extern "js" fn ffi_platform_compression_transform_web(
  format : String,
) -> HttpPlatformCompressionTransformWebOut = "compressionTransformWeb"

///|
#module("effect/http/HttpPlatform")
extern "js" fn ffi_platform_make_compression_web(
  options : @ffi.Js,
) -> Compression = "makeCompressionWeb"

///|
#module("effect/http/HttpServerError")
extern "js" fn ffi_server_error_is_http_server_error(u : @ffi.Js) -> Bool = "isHttpServerError"

///|
#module("effect/http/HttpServerError")
extern "js" fn ffi_server_error_cause_response(cause : @ffi.Js) -> @ffi.Js = "causeResponse"

///|
#module("effect/http/HttpServerError")
extern "js" fn ffi_server_error_cause_response_stripped(
  cause : @ffi.Js,
) -> HttpServerErrorCauseResponseStrippedOut = "causeResponseStripped"

///|
#module("effect/http/HttpServerError")
extern "js" fn ffi_server_error_exit_response(
  exit : @ffi.Js,
) -> HttpServerResponse = "exitResponse"

///|
extern "js" fn ffi_opts_http_server_request_options(
  headers : @ffi.Js,
) -> @ffi.Js =
  #| (headers) => {
  #|   const _o = {};
  #|   if (headers !== undefined) _o["headers"] = headers;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_svc_http_server_request_upgrade_with(
  self_ : HttpServerRequest,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.upgradeWith(options)

///|
extern "js" fn ffi_opts_http_server_request_options_2(
  url : @ffi.Js,
  headers : @ffi.Js,
  remote_address : @ffi.Js,
  peer_address : @ffi.Js,
  protocol : @ffi.Js,
) -> @ffi.Js =
  #| (url, headers, remoteAddress, peerAddress, protocol) => {
  #|   const _o = {};
  #|   if (url !== undefined) _o["url"] = url;
  #|   if (headers !== undefined) _o["headers"] = headers;
  #|   if (remoteAddress !== undefined) _o["remoteAddress"] = remoteAddress;
  #|   if (peerAddress !== undefined) _o["peerAddress"] = peerAddress;
  #|   if (protocol !== undefined) _o["protocol"] = protocol;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_svc_http_server_request_modify(
  self_ : HttpServerRequest,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.modify(options)

///|
extern "js" fn ffi_svc_http_server_request_to_string(
  self_ : HttpServerRequest,
) -> @ffi.Js =
  #| (self_) => self_.toString()

///|
extern "js" fn ffi_svc_http_server_request_to_json(
  self_ : HttpServerRequest,
) -> @ffi.Js =
  #| (self_) => self_.toJSON()

///|
#module("effect/http/HttpServerRequest")
extern "js" fn ffi_server_request_search_params_from_url(
  url : @ffi.Js,
) -> @ffi.Js = "searchParamsFromURL"

///|
extern "js" fn ffi_gen_ensure_array(v : @ffi.Js) -> @ffi.Js =
  #| (v) => Array.isArray(v) ? v : [v]

///|
#module("effect/http/HttpServerRequest")
extern "js" fn ffi_server_request_upgrade_channel() -> Channel = "upgradeChannel"

///|
#module("effect/http/HttpServerRequest")
extern "js" fn ffi_server_request_schema_cookies(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "schemaCookies"

///|
#module("effect/http/HttpServerRequest")
extern "js" fn ffi_server_request_schema_headers(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "schemaHeaders"

///|
#module("effect/http/HttpServerRequest")
extern "js" fn ffi_server_request_schema_search_params(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "schemaSearchParams"

///|
#module("effect/http/HttpServerRequest")
extern "js" fn ffi_server_request_schema_body_json(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "schemaBodyJson"

///|
fn _gen_try_decode_union_a0c506d4(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "SchemaError" => {
      let _e : Error = @Schema.SchemaError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
#module("effect/http/HttpServerRequest")
extern "js" fn ffi_server_request_schema_body_form(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "schemaBodyForm"

///|
#module("effect/http/HttpServerRequest")
extern "js" fn ffi_server_request_schema_body_url_params(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "schemaBodyUrlParams"

///|
#module("effect/http/HttpServerRequest")
extern "js" fn ffi_server_request_schema_body_multipart(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "schemaBodyMultipart"

///|
#module("effect/http/HttpServerRequest")
extern "js" fn ffi_server_request_schema_body_form_json(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> HttpServerRequestSchemaBodyFormJsonOut = "schemaBodyFormJson"

///|
#module("effect/http/HttpServerRequest")
extern "js" fn ffi_server_request_from_client_request(
  request : HttpClientRequest,
) -> HttpServerRequest = "fromClientRequest"

///|
#module("effect/http/HttpServerRequest")
extern "js" fn ffi_server_request_from_web(
  request : Request,
) -> HttpServerRequest = "fromWeb"

///|
#module("effect/http/HttpServerRequest")
extern "js" fn ffi_server_request_to_client_request(
  request : HttpServerRequest,
) -> HttpClientRequest = "toClientRequest"

///|
#module("effect/http/HttpServerRequest")
extern "js" fn ffi_http_server_request_to_url(
  self_ : HttpServerRequest,
) -> @ffi.Js = "toURL"

///|
#module("effect/http/HttpServerRequest")
extern "js" fn ffi_http_server_request_to_web_result(
  self_ : HttpServerRequest,
  options : @ffi.Js,
) -> @ffi.Js = "toWebResult"

///|
#module("effect/http/HttpServerRequest")
extern "js" fn ffi_http_server_request_to_web(
  self_ : HttpServerRequest,
  options : @ffi.Js,
) -> @ffi.Js = "toWeb"

///|
#module("effect/http/HttpServerRespondable")
extern "js" fn ffi_server_respondable_is_respondable(u : @ffi.Js) -> Bool = "isRespondable"

///|
#module("effect/http/HttpServerRespondable")
extern "js" fn ffi_respondable_to_response(self_ : Respondable) -> @ffi.Js = "toResponse"

///|
#module("effect/http/HttpServerRespondable")
extern "js" fn ffi_server_respondable_to_response_or_else(
  u : @ffi.Js,
  or_else : HttpServerResponse,
) -> @ffi.Js = "toResponseOrElse"

///|
#module("effect/http/HttpServerRespondable")
extern "js" fn ffi_server_respondable_to_response_or_else_defect(
  u : @ffi.Js,
  or_else : HttpServerResponse,
) -> @ffi.Js = "toResponseOrElseDefect"

///|
#module("effect/http/HttpServerResponse")
extern "js" fn ffi_server_response_is_http_server_response(u : @ffi.Js) -> Bool = "isHttpServerResponse"

///|
extern "js" fn ffi_opts_http_server_response_options(
  status : @ffi.Js,
  status_text : @ffi.Js,
  headers : @ffi.Js,
) -> @ffi.Js =
  #| (status, statusText, headers) => {
  #|   const _o = {};
  #|   if (status !== undefined) _o["status"] = status;
  #|   if (statusText !== undefined) _o["statusText"] = statusText;
  #|   if (headers !== undefined) _o["headers"] = headers;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/http/HttpServerResponse")
extern "js" fn ffi_server_response_empty(
  options : @ffi.Js,
) -> HttpServerResponse = "empty"

///|
#module("effect/http/HttpServerResponse")
extern "js" fn ffi_server_response_redirect(
  location : String,
  options : @ffi.Js,
) -> HttpServerResponse = "redirect"

///|
extern "js" fn ffi_opts_http_server_response_options_2(
  status : @ffi.Js,
  status_text : @ffi.Js,
  headers : @ffi.Js,
  content_type : @ffi.Js,
) -> @ffi.Js =
  #| (status, statusText, headers, contentType) => {
  #|   const _o = {};
  #|   if (status !== undefined) _o["status"] = status;
  #|   if (statusText !== undefined) _o["statusText"] = statusText;
  #|   if (headers !== undefined) _o["headers"] = headers;
  #|   if (contentType !== undefined) _o["contentType"] = contentType;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/http/HttpServerResponse")
extern "js" fn ffi_server_response_uint8_array(
  body : Bytes,
  options : @ffi.Js,
) -> HttpServerResponse = "uint8Array"

///|
#module("effect/http/HttpServerResponse")
extern "js" fn ffi_server_response_text(
  body : String,
  options : @ffi.Js,
) -> HttpServerResponse = "text"

///|
#module("effect/http/HttpServerResponse")
extern "js" fn ffi_server_response_json(
  body : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "json"

///|
#module("effect/http/HttpServerResponse")
extern "js" fn ffi_server_response_schema_json(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> HttpServerResponseSchemaJsonOut = "schemaJson"

///|
#module("effect/http/HttpServerResponse")
extern "js" fn ffi_server_response_json_unsafe(
  body : @ffi.Js,
  options : @ffi.Js,
) -> HttpServerResponse = "jsonUnsafe"

///|
#module("effect/http/HttpServerResponse")
extern "js" fn ffi_server_response_url_params(
  body : UrlParams,
  options : @ffi.Js,
) -> HttpServerResponse = "urlParams"

///|
extern "js" fn ffi_opts_http_server_response_options_3(
  status : @ffi.Js,
  status_text : @ffi.Js,
  headers : @ffi.Js,
  content_type : @ffi.Js,
  content_length : @ffi.Js,
) -> @ffi.Js =
  #| (status, statusText, headers, contentType, contentLength) => {
  #|   const _o = {};
  #|   if (status !== undefined) _o["status"] = status;
  #|   if (statusText !== undefined) _o["statusText"] = statusText;
  #|   if (headers !== undefined) _o["headers"] = headers;
  #|   if (contentType !== undefined) _o["contentType"] = contentType;
  #|   if (contentLength !== undefined) _o["contentLength"] = contentLength;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/http/HttpServerResponse")
extern "js" fn ffi_server_response_raw(
  body : @ffi.Js,
  options : @ffi.Js,
) -> HttpServerResponse = "raw"

///|
#module("effect/http/HttpServerResponse")
extern "js" fn ffi_server_response_form_data(
  body : FormData,
  options : @ffi.Js,
) -> HttpServerResponse = "formData"

///|
#module("effect/http/HttpServerResponse")
extern "js" fn ffi_server_response_stream(
  body : @ffi.Js,
  options : @ffi.Js,
) -> HttpServerResponse = "stream"

///|
#module("effect/http/HttpServerResponse")
extern "js" fn ffi_server_response_file(
  path : String,
  options : @ffi.Js,
) -> @ffi.Js = "file"

///|
#module("effect/http/HttpServerResponse")
extern "js" fn ffi_server_response_file_web(
  file : FileLike,
  options : @ffi.Js,
) -> @ffi.Js = "fileWeb"

///|
#module("effect/http/HttpServerResponse")
extern "js" fn ffi_http_server_response_set_header(
  self_ : HttpServerResponse,
  key : String,
  value : String,
) -> HttpServerResponse = "setHeader"

///|
#module("effect/http/HttpServerResponse")
extern "js" fn ffi_http_server_response_remove_header(
  self_ : HttpServerResponse,
  key : String,
) -> HttpServerResponse = "removeHeader"

///|
#module("effect/http/HttpServerResponse")
extern "js" fn ffi_http_server_response_set_headers(
  self_ : HttpServerResponse,
  input : Headers,
) -> HttpServerResponse = "setHeaders"

///|
#module("effect/http/HttpServerResponse")
extern "js" fn ffi_http_server_response_remove_cookie(
  self_ : HttpServerResponse,
  name : String,
) -> HttpServerResponse = "removeCookie"

///|
#module("effect/http/HttpServerResponse")
extern "js" fn ffi_http_server_response_replace_cookies(
  self_ : HttpServerResponse,
  cookies : Cookies,
) -> HttpServerResponse = "replaceCookies"

///|
#module("effect/http/HttpServerResponse")
extern "js" fn ffi_http_server_response_set_cookie(
  self_ : HttpServerResponse,
  name : String,
  value : String,
  options : @ffi.Js,
) -> @ffi.Js = "setCookie"

///|
#module("effect/http/HttpServerResponse")
extern "js" fn ffi_http_server_response_expire_cookie(
  self_ : HttpServerResponse,
  name : String,
  options : @ffi.Js,
) -> @ffi.Js = "expireCookie"

///|
#module("effect/http/HttpServerResponse")
extern "js" fn ffi_http_server_response_set_cookie_unsafe(
  self_ : HttpServerResponse,
  name : String,
  value : String,
  options : @ffi.Js,
) -> HttpServerResponse = "setCookieUnsafe"

///|
#module("effect/http/HttpServerResponse")
extern "js" fn ffi_http_server_response_expire_cookie_unsafe(
  self_ : HttpServerResponse,
  name : String,
  options : @ffi.Js,
) -> HttpServerResponse = "expireCookieUnsafe"

///|
#module("effect/http/HttpServerResponse")
extern "js" fn ffi_http_server_response_update_cookies(
  self_ : HttpServerResponse,
  f : (@ffi.Js) -> @ffi.Js,
) -> HttpServerResponse = "updateCookies"

///|
#module("effect/http/HttpServerResponse")
extern "js" fn ffi_http_server_response_merge_cookies(
  self_ : HttpServerResponse,
  cookies : Cookies,
) -> HttpServerResponse = "mergeCookies"

///|
#module("effect/http/HttpServerResponse")
extern "js" fn ffi_http_server_response_set_cookies(
  self_ : HttpServerResponse,
  cookies : @ffi.Js,
) -> @ffi.Js = "setCookies"

///|
#module("effect/http/HttpServerResponse")
extern "js" fn ffi_http_server_response_set_cookies_unsafe(
  self_ : HttpServerResponse,
  cookies : @ffi.Js,
) -> HttpServerResponse = "setCookiesUnsafe"

///|
#module("effect/http/HttpServerResponse")
extern "js" fn ffi_http_server_response_set_body(
  self_ : HttpServerResponse,
  body : HttpBody,
) -> HttpServerResponse = "setBody"

///|
#module("effect/http/HttpServerResponse")
extern "js" fn ffi_http_server_response_set_status(
  self_ : HttpServerResponse,
  status : Int32,
  status_text : @ffi.Js,
) -> HttpServerResponse = "setStatus"

///|
#module("effect/http/HttpServerResponse")
extern "js" fn ffi_server_response_omits_body(
  response : HttpServerResponse,
  without_body : @ffi.Js,
) -> Bool = "omitsBody"

///|
extern "js" fn ffi_opts_http_server_response_options_4(
  without_body : @ffi.Js,
  context : @ffi.Js,
) -> @ffi.Js =
  #| (withoutBody, context) => {
  #|   const _o = {};
  #|   if (withoutBody !== undefined) _o["withoutBody"] = withoutBody;
  #|   if (context !== undefined) _o["context"] = context;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/http/HttpServerResponse")
extern "js" fn ffi_server_response_to_web(
  response : HttpServerResponse,
  options : @ffi.Js,
) -> Response = "toWeb"

///|
extern "js" fn ffi_opts_http_server_response_options_5(
  request : @ffi.Js,
) -> @ffi.Js =
  #| (request) => {
  #|   const _o = {};
  #|   if (request !== undefined) _o["request"] = request;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/http/HttpServerResponse")
extern "js" fn ffi_server_response_to_client_response(
  response : HttpServerResponse,
  options : @ffi.Js,
) -> HttpClientResponse = "toClientResponse"

///|
#module("effect/http/HttpServerResponse")
extern "js" fn ffi_server_response_from_client_response(
  response : HttpClientResponse,
) -> HttpServerResponse = "fromClientResponse"

///|
#module("effect/http/HttpServerResponse")
extern "js" fn ffi_server_response_from_web(
  response : Response,
) -> HttpServerResponse = "fromWeb"

///|
extern "js" fn ffi_opts_http_static_server_options(
  root : @ffi.Js,
  index : @ffi.Js,
  spa : @ffi.Js,
  cache_control : @ffi.Js,
  mime_types : @ffi.Js,
) -> @ffi.Js =
  #| (root, index, spa, cacheControl, mimeTypes) => {
  #|   const _o = {};
  #|   if (root !== undefined) _o["root"] = root;
  #|   if (index !== undefined) _o["index"] = index;
  #|   if (spa !== undefined) _o["spa"] = spa;
  #|   if (cacheControl !== undefined) _o["cacheControl"] = cacheControl;
  #|   if (mimeTypes !== undefined) _o["mimeTypes"] = mimeTypes;
  #|   return _o;
  #| }

///|
#module("effect/http/HttpStaticServer")
extern "js" fn ffi_static_server_make(options : @ffi.Js) -> @ffi.Js = "make"

///|
extern "js" fn ffi_opts_http_static_server_options_2(
  root : @ffi.Js,
  index : @ffi.Js,
  spa : @ffi.Js,
  cache_control : @ffi.Js,
  mime_types : @ffi.Js,
  prefix : @ffi.Js,
) -> @ffi.Js =
  #| (root, index, spa, cacheControl, mimeTypes, prefix) => {
  #|   const _o = {};
  #|   if (root !== undefined) _o["root"] = root;
  #|   if (index !== undefined) _o["index"] = index;
  #|   if (spa !== undefined) _o["spa"] = spa;
  #|   if (cacheControl !== undefined) _o["cacheControl"] = cacheControl;
  #|   if (mimeTypes !== undefined) _o["mimeTypes"] = mimeTypes;
  #|   if (prefix !== undefined) _o["prefix"] = prefix;
  #|   return _o;
  #| }

///|
#module("effect/http/HttpStaticServer")
extern "js" fn ffi_static_server_layer(options : @ffi.Js) -> @ffi.Js = "layer"

///|
#module("effect/http/HttpStatus")
extern "js" fn ffi_status_from_literal(
  literal : String,
) -> HttpStatusFromLiteralOut = "fromLiteral"

///|
#module("effect/http/HttpTraceContext")
extern "js" fn ffi_trace_context_to_headers(span : @ffi.Js) -> Headers = "toHeaders"

///|
#module("effect/http/HttpTraceContext")
extern "js" fn ffi_trace_context_from_headers(headers : Headers) -> @ffi.Js = "fromHeaders"

///|
#module("effect/http/HttpTraceContext")
extern "js" fn ffi_trace_context_b3(headers : Headers) -> @ffi.Js = "b3"

///|
#module("effect/http/HttpTraceContext")
extern "js" fn ffi_trace_context_xb3(headers : Headers) -> @ffi.Js = "xb3"

///|
#module("effect/http/HttpTraceContext")
extern "js" fn ffi_trace_context_w3c(headers : Headers) -> @ffi.Js = "w3c"

///|
#module("effect/http/Mime")
extern "js" fn ffi_mime_get_type(path : String) -> @ffi.Js = "getType"

///|
#module("effect/http/Mime")
extern "js" fn ffi_mime_get_extension(type_ : String) -> @ffi.Js = "getExtension"

///|
#module("effect/http/Mime")
extern "js" fn ffi_mime_get_all_extensions(type_ : String) -> @ffi.Js = "getAllExtensions"

///|
#module("effect/http/Multipart")
extern "js" fn ffi_multipart_is_part(u : @ffi.Js) -> Bool = "isPart"

///|
#module("effect/http/Multipart")
extern "js" fn ffi_multipart_is_stream_part(u : @ffi.Js) -> Bool = "isStreamPart"

///|
#module("effect/http/Multipart")
extern "js" fn ffi_multipart_is_field(u : @ffi.Js) -> Bool = "isField"

///|
#module("effect/http/Multipart")
extern "js" fn ffi_multipart_is_file(u : @ffi.Js) -> Bool = "isFile"

///|
#module("effect/http/Multipart")
extern "js" fn ffi_multipart_is_persisted_file(u : @ffi.Js) -> Bool = "isPersistedFile"

///|
#module("effect/http/Multipart")
extern "js" fn ffi_multipart_is_multipart_error(u : @ffi.Js) -> Bool = "isMultipartError"

///|
#module("effect/http/Multipart")
extern "js" fn ffi_multipart_schema_persisted(
  schema : @ffi.Js,
) -> MultipartSchemaPersistedOut = "schemaPersisted"

///|
#module("effect/http/Multipart")
extern "js" fn ffi_multipart_schema_json(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> MultipartSchemaJsonOut = "schemaJson"

///|
#module("effect/http/Multipart")
extern "js" fn ffi_multipart_make_config(headers : @ffi.Js) -> @ffi.Js = "makeConfig"

///|
#module("effect/http/Multipart")
extern "js" fn ffi_multipart_make_channel(headers : @ffi.Js) -> Channel = "makeChannel"

///|
#module("effect/http/Multipart")
extern "js" fn ffi_multipart_collect_uint8_array(self_ : Channel) -> @ffi.Js = "collectUint8Array"

///|
#module("effect/http/Multipart")
extern "js" fn ffi_multipart_to_persisted(
  stream : @ffi.Js,
  write_file : @ffi.Js,
) -> @ffi.Js = "toPersisted"

///|
extern "js" fn ffi_opts_multipart_options(
  max_parts : @ffi.Js,
  max_field_size : @ffi.Js,
  max_file_size : @ffi.Js,
  max_total_size : @ffi.Js,
  field_mime_types : @ffi.Js,
) -> @ffi.Js =
  #| (maxParts, maxFieldSize, maxFileSize, maxTotalSize, fieldMimeTypes) => {
  #|   const _o = {};
  #|   if (maxParts !== undefined) _o["maxParts"] = maxParts;
  #|   if (maxFieldSize !== undefined) _o["maxFieldSize"] = maxFieldSize;
  #|   if (maxFileSize !== undefined) _o["maxFileSize"] = maxFileSize;
  #|   if (maxTotalSize !== undefined) _o["maxTotalSize"] = maxTotalSize;
  #|   if (fieldMimeTypes !== undefined) _o["fieldMimeTypes"] = fieldMimeTypes;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/http/Multipart")
extern "js" fn ffi_multipart_limits_services(options : @ffi.Js) -> @ffi.Js = "limitsServices"

///|
#module("effect/http/MultipartParser")
extern "js" fn ffi_multipart_parser_make(options : HttpConfig) -> Parser = "make"

///|
#module("effect/http/MultipartParser")
extern "js" fn ffi_multipart_parser_default_is_file(info : PartInfo) -> Bool = "defaultIsFile"

///|
#module("effect/http/MultipartParser")
extern "js" fn ffi_multipart_parser_decode_field(
  info : PartInfo,
  value : Bytes,
) -> String = "decodeField"

///|
#module("effect/http/ProblemDetails")
extern "js" fn ffi_problem_details_to_response(
  problem : ProblemDetails,
) -> HttpServerResponse = "toResponse"

///|
#module("effect/http/Url")
extern "js" fn ffi_url_make(
  url : String,
  params : UrlParams,
  hash : @ffi.Js,
) -> @ffi.Js = "make"

///|
#module("effect/http/Url")
extern "js" fn ffi_url_from_string(url : String, base : @ffi.Js) -> @ffi.Js = "fromString"

///|
#module("effect/http/Url")
extern "js" fn ffi_url_mutate(
  self_ : @ffi.Js,
  f : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "mutate"

///|
#module("effect/http/Url")
extern "js" fn ffi_url_set_hash(url : @ffi.Js, hash : String) -> @ffi.Js = "setHash"

///|
#module("effect/http/Url")
extern "js" fn ffi_url_set_host(url : @ffi.Js, host : String) -> @ffi.Js = "setHost"

///|
#module("effect/http/Url")
extern "js" fn ffi_url_set_hostname(
  url : @ffi.Js,
  hostname : String,
) -> @ffi.Js = "setHostname"

///|
#module("effect/http/Url")
extern "js" fn ffi_url_set_href(url : @ffi.Js, href : String) -> @ffi.Js = "setHref"

///|
#module("effect/http/Url")
extern "js" fn ffi_url_set_password(
  url : @ffi.Js,
  password : RedactedSecret,
) -> @ffi.Js = "setPassword"

///|
#module("effect/http/Url")
extern "js" fn ffi_url_set_pathname(
  url : @ffi.Js,
  pathname : String,
) -> @ffi.Js = "setPathname"

///|
#module("effect/http/Url")
extern "js" fn ffi_url_set_port(url : @ffi.Js, port : String) -> @ffi.Js = "setPort"

///|
#module("effect/http/Url")
extern "js" fn ffi_url_set_protocol(
  url : @ffi.Js,
  protocol : String,
) -> @ffi.Js = "setProtocol"

///|
#module("effect/http/Url")
extern "js" fn ffi_url_set_search(url : @ffi.Js, search : String) -> @ffi.Js = "setSearch"

///|
#module("effect/http/Url")
extern "js" fn ffi_url_set_username(
  url : @ffi.Js,
  username : String,
) -> @ffi.Js = "setUsername"

///|
#module("effect/http/Url")
extern "js" fn ffi_url_set_url_params(
  url : @ffi.Js,
  url_params : UrlParams,
) -> @ffi.Js = "setUrlParams"

///|
#module("effect/http/Url")
extern "js" fn ffi_url_params(url : @ffi.Js) -> UrlParams = "urlParams"

///|
#module("effect/http/Url")
extern "js" fn ffi_url_modify_url_params(
  url : @ffi.Js,
  f : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "modifyUrlParams"

///|
#module("effect/http/UrlParams")
extern "js" fn ffi_url_params_is_url_params(u : @ffi.Js) -> Bool = "isUrlParams"

///|
#module("effect/http/UrlParams")
extern "js" fn ffi_url_params_make(params : @ffi.Js) -> UrlParams = "make"

///|
#module("effect/http/UrlParams")
extern "js" fn ffi_url_params_equivalence(
  self_ : UrlParams,
  that : UrlParams,
) -> Bool = "Equivalence"

///|
#module("effect/http/UrlParams")
extern "js" fn ffi_url_params_transform(
  self_ : UrlParams,
  f : @ffi.Js,
) -> UrlParams = "transform"

///|
#module("effect/http/UrlParams")
extern "js" fn ffi_url_params_to_record(self_ : UrlParams) -> @ffi.Js = "toRecord"

///|
#module("effect/http/UrlParams")
extern "js" fn ffi_url_params_to_readonly_record(self_ : UrlParams) -> @ffi.Js = "toReadonlyRecord"

///|
#module("effect/http/UrlParams")
extern "js" fn ffi_url_params_redact(
  self_ : UrlParams,
  key : String,
) -> UrlParamsRedactOut = "redact"

///|
#module("effect/http/UrlParams")
extern "js" fn ffi_url_params_is_redacted_name(
  name : String,
  patterns : @ffi.Js,
) -> Bool = "isRedactedName"

///|
#module("effect/http/UrlParams")
extern "js" fn ffi_url_params_redact_url(
  url : String,
  redacted_names : @ffi.Js,
) -> String = "redactUrl"

///|
extern "js" fn ffi_get_cookie_name(self_ : Cookie) -> String =
  #| (self_) => self_.name

///|
extern "js" fn ffi_get_cookie_value(self_ : Cookie) -> String =
  #| (self_) => self_.value

///|
extern "js" fn ffi_get_cookie_value_encoded(self_ : Cookie) -> String =
  #| (self_) => self_.valueEncoded

///|
extern "js" fn ffi_get_cookies_cookies(self_ : Cookies) -> @ffi.Js =
  #| (self_) => self_.cookies

///|
extern "js" fn ffi_get_external_span_tag(self_ : ExternalSpan) -> String =
  #| (self_) => self_._tag

///|
extern "js" fn ffi_get_external_span_span_id(self_ : ExternalSpan) -> String =
  #| (self_) => self_.spanId

///|
extern "js" fn ffi_get_external_span_trace_id(self_ : ExternalSpan) -> String =
  #| (self_) => self_.traceId

///|
extern "js" fn ffi_get_external_span_sampled(self_ : ExternalSpan) -> @ffi.Js =
  #| (self_) => self_.sampled

///|
extern "js" fn ffi_get_external_span_annotations(
  self_ : ExternalSpan,
) -> @ffi.Js =
  #| (self_) => self_.annotations

///|
extern "js" fn ffi_get_http_server_response_status(
  self_ : HttpServerResponse,
) -> @ffi.Js =
  #| (self_) => self_.status

///|
extern "js" fn ffi_get_http_server_response_status_text(
  self_ : HttpServerResponse,
) -> @ffi.Js =
  #| (self_) => self_.statusText

///|
extern "js" fn ffi_get_http_server_response_headers(
  self_ : HttpServerResponse,
) -> Headers =
  #| (self_) => self_.headers

///|
extern "js" fn ffi_get_http_server_response_cookies(
  self_ : HttpServerResponse,
) -> Cookies =
  #| (self_) => self_.cookies

///|
extern "js" fn ffi_get_http_server_response_body(
  self_ : HttpServerResponse,
) -> HttpBody =
  #| (self_) => self_.body
