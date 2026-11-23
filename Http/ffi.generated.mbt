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
extern "js" fn ffi_cookies_from_iterable(
  cookies : FixedArray[@ffi.Js],
) -> Cookies = "fromIterable"

///|
#module("effect/http/Cookies")
extern "js" fn ffi_cookies_from_set_cookie(
  headers : FixedArray[@ffi.Js],
) -> Cookies = "fromSetCookie"

///|
#module("effect/http/Cookies")
extern "js" fn ffi_cookies_is_empty(self_ : Cookies) -> Bool = "isEmpty"

///|
extern "js" fn ffi_opts_cookies_options(
  domain : @ffi.Js,
  expires : @ffi.Js,
  max_age : @ffi.Js,
  path : @ffi.Js,
  http_only : @ffi.Js,
  secure : @ffi.Js,
  partitioned : @ffi.Js,
  host_only : @ffi.Js,
) -> @ffi.Js =
  #| (domain, expires, maxAge, path, httpOnly, secure, partitioned, hostOnly) => {
  #|   const _o = {};
  #|   if (domain !== undefined) _o["domain"] = domain;
  #|   if (expires !== undefined) _o["expires"] = expires;
  #|   if (maxAge !== undefined) _o["maxAge"] = maxAge;
  #|   if (path !== undefined) _o["path"] = path;
  #|   if (httpOnly !== undefined) _o["httpOnly"] = httpOnly;
  #|   if (secure !== undefined) _o["secure"] = secure;
  #|   if (partitioned !== undefined) _o["partitioned"] = partitioned;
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
extern "js" fn ffi_opts_cookies_options_2(
  domain : @ffi.Js,
  expires : @ffi.Js,
  max_age : @ffi.Js,
  path : @ffi.Js,
  http_only : @ffi.Js,
  secure : @ffi.Js,
  partitioned : @ffi.Js,
  host_only : @ffi.Js,
) -> @ffi.Js =
  #| (domain, expires, maxAge, path, httpOnly, secure, partitioned, hostOnly) => {
  #|   const _o = {};
  #|   if (domain !== undefined) _o["domain"] = domain;
  #|   if (expires !== undefined) _o["expires"] = expires;
  #|   if (maxAge !== undefined) _o["maxAge"] = maxAge;
  #|   if (path !== undefined) _o["path"] = path;
  #|   if (httpOnly !== undefined) _o["httpOnly"] = httpOnly;
  #|   if (secure !== undefined) _o["secure"] = secure;
  #|   if (partitioned !== undefined) _o["partitioned"] = partitioned;
  #|   if (hostOnly !== undefined) _o["hostOnly"] = hostOnly;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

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
  cookies : FixedArray[@ffi.Js],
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
extern "js" fn ffi_opts_cookies_options_3(
  domain : @ffi.Js,
  expires : @ffi.Js,
  max_age : @ffi.Js,
  path : @ffi.Js,
  http_only : @ffi.Js,
  secure : @ffi.Js,
  partitioned : @ffi.Js,
  host_only : @ffi.Js,
) -> @ffi.Js =
  #| (domain, expires, maxAge, path, httpOnly, secure, partitioned, hostOnly) => {
  #|   const _o = {};
  #|   if (domain !== undefined) _o["domain"] = domain;
  #|   if (expires !== undefined) _o["expires"] = expires;
  #|   if (maxAge !== undefined) _o["maxAge"] = maxAge;
  #|   if (path !== undefined) _o["path"] = path;
  #|   if (httpOnly !== undefined) _o["httpOnly"] = httpOnly;
  #|   if (secure !== undefined) _o["secure"] = secure;
  #|   if (partitioned !== undefined) _o["partitioned"] = partitioned;
  #|   if (hostOnly !== undefined) _o["hostOnly"] = hostOnly;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/http/Cookies")
extern "js" fn ffi_cookies_set(
  self_ : Cookies,
  name : String,
  value : String,
  options : @ffi.Js,
) -> @ffi.Js = "set"

///|
extern "js" fn ffi_opts_cookies_options_4(
  domain : @ffi.Js,
  expires : @ffi.Js,
  max_age : @ffi.Js,
  path : @ffi.Js,
  http_only : @ffi.Js,
  secure : @ffi.Js,
  partitioned : @ffi.Js,
  host_only : @ffi.Js,
) -> @ffi.Js =
  #| (domain, expires, maxAge, path, httpOnly, secure, partitioned, hostOnly) => {
  #|   const _o = {};
  #|   if (domain !== undefined) _o["domain"] = domain;
  #|   if (expires !== undefined) _o["expires"] = expires;
  #|   if (maxAge !== undefined) _o["maxAge"] = maxAge;
  #|   if (path !== undefined) _o["path"] = path;
  #|   if (httpOnly !== undefined) _o["httpOnly"] = httpOnly;
  #|   if (secure !== undefined) _o["secure"] = secure;
  #|   if (partitioned !== undefined) _o["partitioned"] = partitioned;
  #|   if (hostOnly !== undefined) _o["hostOnly"] = hostOnly;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/http/Cookies")
extern "js" fn ffi_cookies_set_unsafe(
  self_ : Cookies,
  name : String,
  value : String,
  options : @ffi.Js,
) -> Cookies = "setUnsafe"

///|
extern "js" fn ffi_opts_cookies_options_5(
  domain : @ffi.Js,
  path : @ffi.Js,
  http_only : @ffi.Js,
  secure : @ffi.Js,
  partitioned : @ffi.Js,
  host_only : @ffi.Js,
) -> @ffi.Js =
  #| (domain, path, httpOnly, secure, partitioned, hostOnly) => {
  #|   const _o = {};
  #|   if (domain !== undefined) _o["domain"] = domain;
  #|   if (path !== undefined) _o["path"] = path;
  #|   if (httpOnly !== undefined) _o["httpOnly"] = httpOnly;
  #|   if (secure !== undefined) _o["secure"] = secure;
  #|   if (partitioned !== undefined) _o["partitioned"] = partitioned;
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
extern "js" fn ffi_opts_cookies_options_6(
  domain : @ffi.Js,
  path : @ffi.Js,
  http_only : @ffi.Js,
  secure : @ffi.Js,
  partitioned : @ffi.Js,
  host_only : @ffi.Js,
) -> @ffi.Js =
  #| (domain, path, httpOnly, secure, partitioned, hostOnly) => {
  #|   const _o = {};
  #|   if (domain !== undefined) _o["domain"] = domain;
  #|   if (path !== undefined) _o["path"] = path;
  #|   if (httpOnly !== undefined) _o["httpOnly"] = httpOnly;
  #|   if (secure !== undefined) _o["secure"] = secure;
  #|   if (partitioned !== undefined) _o["partitioned"] = partitioned;
  #|   if (hostOnly !== undefined) _o["hostOnly"] = hostOnly;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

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
  self_ : FixedArray[@ffi.Js],
  url : String,
  cookies : Cookies,
  now : Int32,
) -> @ffi.Js = "mergeIntoArray"

///|
#module("effect/http/Cookies")
extern "js" fn ffi_cookies_to_request_cookie_header(
  self_ : FixedArray[@ffi.Js],
  url : String,
  now : Int32,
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
  info : Info,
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
extern "js" fn ffi_svc_stream_body_fallback_to_string(
  self_ : StreamBodyFallback,
) -> @ffi.Js =
  #| (self_) => self_.toString()

///|
extern "js" fn ffi_svc_stream_body_fallback_char_at(
  self_ : StreamBodyFallback,
  pos : Int32,
) -> @ffi.Js =
  #| (self_, pos) => self_.charAt(pos)

///|
extern "js" fn ffi_svc_stream_body_fallback_char_code_at(
  self_ : StreamBodyFallback,
  index : Int32,
) -> @ffi.Js =
  #| (self_, index) => self_.charCodeAt(index)

///|
extern "js" fn ffi_svc_stream_body_fallback_index_of(
  self_ : StreamBodyFallback,
  search_string : String,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.indexOf(searchString, position)

///|
extern "js" fn ffi_svc_stream_body_fallback_last_index_of(
  self_ : StreamBodyFallback,
  search_string : String,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.lastIndexOf(searchString, position)

///|
extern "js" fn ffi_svc_stream_body_fallback_locale_compare(
  self_ : StreamBodyFallback,
  that : String,
) -> @ffi.Js =
  #| (self_, that) => self_.localeCompare(that)

///|
extern "js" fn ffi_svc_stream_body_fallback_match_(
  self_ : StreamBodyFallback,
  regexp : StreamBodyFallbackMatchRegexp,
) -> @ffi.Js =
  #| (self_, regexp) => self_.match(regexp)

///|
extern "js" fn ffi_svc_stream_body_fallback_replace(
  self_ : StreamBodyFallback,
  search_value : StreamBodyFallbackReplaceSearchValue,
  replace_value : String,
) -> @ffi.Js =
  #| (self_, searchValue, replaceValue) => self_.replace(searchValue, replaceValue)

///|
extern "js" fn ffi_svc_stream_body_fallback_search(
  self_ : StreamBodyFallback,
  regexp : StreamBodyFallbackSearchRegexp,
) -> @ffi.Js =
  #| (self_, regexp) => self_.search(regexp)

///|
extern "js" fn ffi_svc_stream_body_fallback_slice(
  self_ : StreamBodyFallback,
  start : @ffi.Js,
  end : @ffi.Js,
) -> @ffi.Js =
  #| (self_, start, end) => self_.slice(start, end)

///|
extern "js" fn ffi_svc_stream_body_fallback_split(
  self_ : StreamBodyFallback,
  separator : StreamBodyFallbackSplitSeparator,
  limit : @ffi.Js,
) -> @ffi.Js =
  #| (self_, separator, limit) => self_.split(separator, limit)

///|
extern "js" fn ffi_svc_stream_body_fallback_substring(
  self_ : StreamBodyFallback,
  start : Int32,
  end : @ffi.Js,
) -> @ffi.Js =
  #| (self_, start, end) => self_.substring(start, end)

///|
extern "js" fn ffi_svc_stream_body_fallback_to_lower_case(
  self_ : StreamBodyFallback,
) -> @ffi.Js =
  #| (self_) => self_.toLowerCase()

///|
extern "js" fn ffi_svc_stream_body_fallback_to_locale_lower_case(
  self_ : StreamBodyFallback,
  locales : @ffi.Js,
) -> @ffi.Js =
  #| (self_, locales) => self_.toLocaleLowerCase(locales)

///|
extern "js" fn ffi_svc_stream_body_fallback_to_upper_case(
  self_ : StreamBodyFallback,
) -> @ffi.Js =
  #| (self_) => self_.toUpperCase()

///|
extern "js" fn ffi_svc_stream_body_fallback_to_locale_upper_case(
  self_ : StreamBodyFallback,
  locales : @ffi.Js,
) -> @ffi.Js =
  #| (self_, locales) => self_.toLocaleUpperCase(locales)

///|
extern "js" fn ffi_svc_stream_body_fallback_trim(
  self_ : StreamBodyFallback,
) -> @ffi.Js =
  #| (self_) => self_.trim()

///|
extern "js" fn ffi_svc_stream_body_fallback_substr(
  self_ : StreamBodyFallback,
  from : Int32,
  length : @ffi.Js,
) -> @ffi.Js =
  #| (self_, from, length) => self_.substr(from, length)

///|
extern "js" fn ffi_svc_stream_body_fallback_value_of(
  self_ : StreamBodyFallback,
) -> @ffi.Js =
  #| (self_) => self_.valueOf()

///|
extern "js" fn ffi_svc_stream_body_fallback_code_point_at(
  self_ : StreamBodyFallback,
  pos : Int32,
) -> @ffi.Js =
  #| (self_, pos) => self_.codePointAt(pos)

///|
extern "js" fn ffi_svc_stream_body_fallback_includes(
  self_ : StreamBodyFallback,
  search_string : String,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.includes(searchString, position)

///|
extern "js" fn ffi_svc_stream_body_fallback_ends_with(
  self_ : StreamBodyFallback,
  search_string : String,
  end_position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, endPosition) => self_.endsWith(searchString, endPosition)

///|
extern "js" fn ffi_svc_stream_body_fallback_normalize(
  self_ : StreamBodyFallback,
  form : String,
) -> @ffi.Js =
  #| (self_, form) => self_.normalize(form)

///|
extern "js" fn ffi_svc_stream_body_fallback_repeat(
  self_ : StreamBodyFallback,
  count : Int32,
) -> @ffi.Js =
  #| (self_, count) => self_.repeat(count)

///|
extern "js" fn ffi_svc_stream_body_fallback_starts_with(
  self_ : StreamBodyFallback,
  search_string : String,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.startsWith(searchString, position)

///|
extern "js" fn ffi_svc_stream_body_fallback_anchor(
  self_ : StreamBodyFallback,
  name : String,
) -> @ffi.Js =
  #| (self_, name) => self_.anchor(name)

///|
extern "js" fn ffi_svc_stream_body_fallback_big(
  self_ : StreamBodyFallback,
) -> @ffi.Js =
  #| (self_) => self_.big()

///|
extern "js" fn ffi_svc_stream_body_fallback_blink(
  self_ : StreamBodyFallback,
) -> @ffi.Js =
  #| (self_) => self_.blink()

///|
extern "js" fn ffi_svc_stream_body_fallback_bold(
  self_ : StreamBodyFallback,
) -> @ffi.Js =
  #| (self_) => self_.bold()

///|
extern "js" fn ffi_svc_stream_body_fallback_fixed(
  self_ : StreamBodyFallback,
) -> @ffi.Js =
  #| (self_) => self_.fixed()

///|
extern "js" fn ffi_svc_stream_body_fallback_fontcolor(
  self_ : StreamBodyFallback,
  color : String,
) -> @ffi.Js =
  #| (self_, color) => self_.fontcolor(color)

///|
extern "js" fn ffi_svc_stream_body_fallback_fontsize(
  self_ : StreamBodyFallback,
  size : Int32,
) -> @ffi.Js =
  #| (self_, size) => self_.fontsize(size)

///|
extern "js" fn ffi_svc_stream_body_fallback_italics(
  self_ : StreamBodyFallback,
) -> @ffi.Js =
  #| (self_) => self_.italics()

///|
extern "js" fn ffi_svc_stream_body_fallback_link(
  self_ : StreamBodyFallback,
  url : String,
) -> @ffi.Js =
  #| (self_, url) => self_.link(url)

///|
extern "js" fn ffi_svc_stream_body_fallback_small(
  self_ : StreamBodyFallback,
) -> @ffi.Js =
  #| (self_) => self_.small()

///|
extern "js" fn ffi_svc_stream_body_fallback_strike(
  self_ : StreamBodyFallback,
) -> @ffi.Js =
  #| (self_) => self_.strike()

///|
extern "js" fn ffi_svc_stream_body_fallback_sub(
  self_ : StreamBodyFallback,
) -> @ffi.Js =
  #| (self_) => self_.sub()

///|
extern "js" fn ffi_svc_stream_body_fallback_sup(
  self_ : StreamBodyFallback,
) -> @ffi.Js =
  #| (self_) => self_.sup()

///|
extern "js" fn ffi_svc_stream_body_fallback_iterator_281474976710661(
  self_ : StreamBodyFallback,
) -> @ffi.Js =
  #| (self_) => self_.__@iterator@281474976710661()

///|
extern "js" fn ffi_svc_stream_body_fallback_pad_start(
  self_ : StreamBodyFallback,
  target_length : Int32,
  pad_string : @ffi.Js,
) -> @ffi.Js =
  #| (self_, targetLength, padString) => self_.padStart(targetLength, padString)

///|
extern "js" fn ffi_svc_stream_body_fallback_pad_end(
  self_ : StreamBodyFallback,
  target_length : Int32,
  pad_string : @ffi.Js,
) -> @ffi.Js =
  #| (self_, targetLength, padString) => self_.padEnd(targetLength, padString)

///|
extern "js" fn ffi_svc_stream_body_fallback_trim_end(
  self_ : StreamBodyFallback,
) -> @ffi.Js =
  #| (self_) => self_.trimEnd()

///|
extern "js" fn ffi_svc_stream_body_fallback_trim_start(
  self_ : StreamBodyFallback,
) -> @ffi.Js =
  #| (self_) => self_.trimStart()

///|
extern "js" fn ffi_svc_stream_body_fallback_trim_left(
  self_ : StreamBodyFallback,
) -> @ffi.Js =
  #| (self_) => self_.trimLeft()

///|
extern "js" fn ffi_svc_stream_body_fallback_trim_right(
  self_ : StreamBodyFallback,
) -> @ffi.Js =
  #| (self_) => self_.trimRight()

///|
extern "js" fn ffi_svc_stream_body_fallback_match_all(
  self_ : StreamBodyFallback,
  regexp : RegExp,
) -> @ffi.Js =
  #| (self_, regexp) => self_.matchAll(regexp)

///|
extern "js" fn ffi_svc_stream_body_fallback_replace_all(
  self_ : StreamBodyFallback,
  search_value : StreamBodyFallbackReplaceAllSearchValue,
  replace_value : String,
) -> @ffi.Js =
  #| (self_, searchValue, replaceValue) => self_.replaceAll(searchValue, replaceValue)

///|
extern "js" fn ffi_svc_stream_body_fallback_at(
  self_ : StreamBodyFallback,
  index : Int32,
) -> @ffi.Js =
  #| (self_, index) => self_.at(index)

///|
extern "js" fn ffi_svc_stream_body_fallback_is_well_formed(
  self_ : StreamBodyFallback,
) -> @ffi.Js =
  #| (self_) => self_.isWellFormed()

///|
extern "js" fn ffi_svc_stream_body_fallback_to_well_formed(
  self_ : StreamBodyFallback,
) -> @ffi.Js =
  #| (self_) => self_.toWellFormed()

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
extern "js" fn ffi_headers_redact(self_ : Headers, key : HeadersKey) -> @ffi.Js = "redact"

///|
#module("effect/http/Headers")
extern "js" fn ffi_headers_is_redacted_name(
  name : String,
  patterns : FixedArray[@ffi.Js],
) -> Bool = "isRedactedName"

///|
extern "js" fn ffi_svc_current_redacted_names_to_string(
  self_ : CurrentRedactedNames,
) -> @ffi.Js =
  #| (self_) => self_.toString()

///|
extern "js" fn ffi_svc_current_redacted_names_to_locale_string(
  self_ : CurrentRedactedNames,
) -> @ffi.Js =
  #| (self_) => self_.toLocaleString()

///|
extern "js" fn ffi_svc_current_redacted_names_join(
  self_ : CurrentRedactedNames,
  separator : @ffi.Js,
) -> @ffi.Js =
  #| (self_, separator) => self_.join(separator)

///|
extern "js" fn ffi_svc_current_redacted_names_slice(
  self_ : CurrentRedactedNames,
  start : @ffi.Js,
  end : @ffi.Js,
) -> @ffi.Js =
  #| (self_, start, end) => self_.slice(start, end)

///|
extern "js" fn ffi_svc_current_redacted_names_index_of(
  self_ : CurrentRedactedNames,
  search_element : CurrentRedactedNamesIndexOfSearchElement,
  from_index : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchElement, fromIndex) => self_.indexOf(searchElement, fromIndex)

///|
extern "js" fn ffi_svc_current_redacted_names_last_index_of(
  self_ : CurrentRedactedNames,
  search_element : CurrentRedactedNamesLastIndexOfSearchElement,
  from_index : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchElement, fromIndex) => self_.lastIndexOf(searchElement, fromIndex)

///|
extern "js" fn ffi_svc_current_redacted_names_every(
  self_ : CurrentRedactedNames,
  predicate : CurrentRedactedNamesEveryPredicate,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, predicate, thisArg) => self_.every(predicate, thisArg)

///|
extern "js" fn ffi_svc_current_redacted_names_some(
  self_ : CurrentRedactedNames,
  predicate : CurrentRedactedNamesSomePredicate,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, predicate, thisArg) => self_.some(predicate, thisArg)

///|
extern "js" fn ffi_svc_current_redacted_names_for_each(
  self_ : CurrentRedactedNames,
  callbackfn : CurrentRedactedNamesForEachCallbackfn,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, callbackfn, thisArg) => self_.forEach(callbackfn, thisArg)

///|
extern "js" fn ffi_svc_current_redacted_names_map(
  self_ : CurrentRedactedNames,
  callbackfn : CurrentRedactedNamesMapCallbackfn,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, callbackfn, thisArg) => self_.map(callbackfn, thisArg)

///|
extern "js" fn ffi_svc_current_redacted_names_filter(
  self_ : CurrentRedactedNames,
  predicate : CurrentRedactedNamesFilterPredicate,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, predicate, thisArg) => self_.filter(predicate, thisArg)

///|
extern "js" fn ffi_svc_current_redacted_names_reduce(
  self_ : CurrentRedactedNames,
  callbackfn : CurrentRedactedNamesReduceCallbackfn,
) -> @ffi.Js =
  #| (self_, callbackfn) => self_.reduce(callbackfn)

///|
extern "js" fn ffi_svc_current_redacted_names_reduce_right(
  self_ : CurrentRedactedNames,
  callbackfn : CurrentRedactedNamesReduceRightCallbackfn,
) -> @ffi.Js =
  #| (self_, callbackfn) => self_.reduceRight(callbackfn)

///|
extern "js" fn ffi_svc_current_redacted_names_find(
  self_ : CurrentRedactedNames,
  predicate : CurrentRedactedNamesFindPredicate,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, predicate, thisArg) => self_.find(predicate, thisArg)

///|
extern "js" fn ffi_svc_current_redacted_names_find_index(
  self_ : CurrentRedactedNames,
  predicate : CurrentRedactedNamesFindIndexPredicate,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, predicate, thisArg) => self_.findIndex(predicate, thisArg)

///|
extern "js" fn ffi_svc_current_redacted_names_iterator_281474976710661(
  self_ : CurrentRedactedNames,
) -> @ffi.Js =
  #| (self_) => self_.__@iterator@281474976710661()

///|
extern "js" fn ffi_svc_current_redacted_names_entries(
  self_ : CurrentRedactedNames,
) -> @ffi.Js =
  #| (self_) => self_.entries()

///|
extern "js" fn ffi_svc_current_redacted_names_keys(
  self_ : CurrentRedactedNames,
) -> @ffi.Js =
  #| (self_) => self_.keys()

///|
extern "js" fn ffi_svc_current_redacted_names_values(
  self_ : CurrentRedactedNames,
) -> @ffi.Js =
  #| (self_) => self_.values()

///|
extern "js" fn ffi_svc_current_redacted_names_includes(
  self_ : CurrentRedactedNames,
  search_element : CurrentRedactedNamesIncludesSearchElement,
  from_index : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchElement, fromIndex) => self_.includes(searchElement, fromIndex)

///|
extern "js" fn ffi_svc_current_redacted_names_flat_map(
  self_ : CurrentRedactedNames,
  callback : CurrentRedactedNamesFlatMapCallback,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, callback, thisArg) => self_.flatMap(callback, thisArg)

///|
extern "js" fn ffi_svc_current_redacted_names_flat(
  self_ : CurrentRedactedNames,
  depth : @ffi.Js,
) -> @ffi.Js =
  #| (self_, depth) => self_.flat(depth)

///|
extern "js" fn ffi_svc_current_redacted_names_at(
  self_ : CurrentRedactedNames,
  index : Int32,
) -> @ffi.Js =
  #| (self_, index) => self_.at(index)

///|
extern "js" fn ffi_svc_current_redacted_names_find_last(
  self_ : CurrentRedactedNames,
  predicate : CurrentRedactedNamesFindLastPredicate,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, predicate, thisArg) => self_.findLast(predicate, thisArg)

///|
extern "js" fn ffi_svc_current_redacted_names_find_last_index(
  self_ : CurrentRedactedNames,
  predicate : CurrentRedactedNamesFindLastIndexPredicate,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, predicate, thisArg) => self_.findLastIndex(predicate, thisArg)

///|
extern "js" fn ffi_svc_current_redacted_names_to_reversed(
  self_ : CurrentRedactedNames,
) -> @ffi.Js =
  #| (self_) => self_.toReversed()

///|
extern "js" fn ffi_svc_current_redacted_names_to_sorted(
  self_ : CurrentRedactedNames,
  compare_fn : @ffi.Js,
) -> @ffi.Js =
  #| (self_, compareFn) => self_.toSorted(compareFn)

///|
extern "js" fn ffi_svc_current_redacted_names_with_(
  self_ : CurrentRedactedNames,
  index : Int32,
  value : CurrentRedactedNamesWithValue,
) -> @ffi.Js =
  #| (self_, index, value) => self_.with(index, value)

///|
#module("effect/http/Headers")
extern "js" fn ffi_headers_is_header_parse_error(u : @ffi.Js) -> Bool = "isHeaderParseError"

///|
#module("effect/http/Headers")
extern "js" fn ffi_headers_parse_http_date(input : String) -> @ffi.Js = "parseHttpDate"

///|
#module("effect/http/Headers")
extern "js" fn ffi_date_time_format_http_date(self_ : DateTime) -> String = "formatHttpDate"

///|
#module("effect/http/Headers")
extern "js" fn ffi_headers_retry_after_duration(input : @ffi.Js) -> RetryAfter = "retryAfterDuration"

///|
#module("effect/http/Headers")
extern "js" fn ffi_headers_retry_after_date_time(date_time : Utc) -> RetryAfter = "retryAfterDateTime"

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
  now : Int32,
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
extern "js" fn ffi_body_raw(body : @ffi.Js, options : @ffi.Js) -> Raw = "raw"

///|
#module("effect/http/HttpBody")
extern "js" fn ffi_body_uint8_array(
  body : Bytes,
  content_type : @ffi.Js,
) -> Bytes = "uint8Array"

///|
#module("effect/http/HttpBody")
extern "js" fn ffi_body_text(body : String, content_type : @ffi.Js) -> Bytes = "text"

///|
#module("effect/http/HttpBody")
extern "js" fn ffi_body_json_unsafe(
  body : @ffi.Js,
  content_type : @ffi.Js,
) -> Bytes = "jsonUnsafe"

///|
#module("effect/http/HttpBody")
extern "js" fn ffi_body_json(body : @ffi.Js, content_type : @ffi.Js) -> @ffi.Js = "json"

///|
extern "js" fn ffi_opts_http_body_options_2(
  disable_checks : @ffi.Js,
  report_input : @ffi.Js,
) -> @ffi.Js =
  #| (disableChecks, reportInput) => {
  #|   const _o = {};
  #|   if (disableChecks !== undefined) _o["disableChecks"] = disableChecks;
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
  url_params : @ffi.Js,
  content_type : @ffi.Js,
) -> Bytes = "urlParams"

///|
#module("effect/http/HttpBody")
extern "js" fn ffi_body_form_data(body : FormData) -> FormData = "formData"

///|
#module("effect/http/HttpBody")
extern "js" fn ffi_body_form_data_record(entries : FormDataInput) -> FormData = "formDataRecord"

///|
#module("effect/http/HttpBody")
extern "js" fn ffi_body_stream(
  body : @ffi.Js,
  content_type : @ffi.Js,
  content_length : @ffi.Js,
) -> HttpStream = "stream"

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
extern "js" fn ffi_opts_http_body_options_4(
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
extern "js" fn ffi_body_file_from_info(
  path : String,
  info : Info,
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
extern "js" fn ffi_client_get(
  url : HttpClientUrl,
  options : @ffi.Js,
) -> @ffi.Js = "get"

///|
extern "js" fn ffi_opts_http_client_options_2(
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
extern "js" fn ffi_client_query(
  url : HttpClientUrl,
  options : @ffi.Js,
) -> @ffi.Js = "query"

///|
extern "js" fn ffi_opts_http_client_options_3(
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
extern "js" fn ffi_client_head(
  url : HttpClientUrl,
  options : @ffi.Js,
) -> @ffi.Js = "head"

///|
extern "js" fn ffi_opts_http_client_options_4(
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
extern "js" fn ffi_client_post(
  url : HttpClientUrl,
  options : @ffi.Js,
) -> @ffi.Js = "post"

///|
extern "js" fn ffi_opts_http_client_options_5(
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
extern "js" fn ffi_client_patch(
  url : HttpClientUrl,
  options : @ffi.Js,
) -> @ffi.Js = "patch"

///|
extern "js" fn ffi_opts_http_client_options_6(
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
extern "js" fn ffi_client_put(
  url : HttpClientUrl,
  options : @ffi.Js,
) -> @ffi.Js = "put"

///|
extern "js" fn ffi_opts_http_client_options_7(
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
extern "js" fn ffi_client_del(
  url : HttpClientUrl,
  options : @ffi.Js,
) -> @ffi.Js = "del"

///|
extern "js" fn ffi_opts_http_client_options_8(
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
extern "js" fn ffi_client_options(
  url : HttpClientUrl,
  options : @ffi.Js,
) -> @ffi.Js = "options"

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_with_transform(self_ : With, f : HttpClientF) -> With = "transform"

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_with_transform_response(
  self_ : With,
  f : (@ffi.Js) -> @ffi.Js,
) -> With = "transformResponse"

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_with_catch_tag(
  self_ : With,
  tag : @ffi.Js,
  f : HttpClientF,
) -> With = "catchTag"

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_with_catch_tags(self_ : With, cases : @ffi.Js) -> With = "catchTags"

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_with_filter_or_else(
  self_ : With,
  refinement : Refinement,
  or_else : HttpClientOrElse,
) -> With = "filterOrElse"

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_with_filter_or_fail(
  self_ : With,
  refinement : Refinement,
  or_fail_with : (@ffi.Js) -> @ffi.Js,
) -> With = "filterOrFail"

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_with_filter_status(
  self_ : With,
  f : (@ffi.Js) -> Bool,
) -> With = "filterStatus"

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_client_make_with(
  postprocess : (@ffi.Js) -> @ffi.Js,
  preprocess : Preprocess,
) -> With = "makeWith"

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_with_map_request_effect(
  self_ : With,
  f : (@ffi.Js) -> @ffi.Js,
) -> With = "mapRequestEffect"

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
extern "js" fn ffi_opts_http_client_options_9(times : @ffi.Js) -> @ffi.Js =
  #| (times) => {
  #|   const _o = {};
  #|   if (times !== undefined) _o["times"] = times;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_with_retry_transient(
  self_ : With,
  options : @ffi.Js,
) -> With = "retryTransient"

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_with_timeout(self_ : With, duration : @ffi.Js) -> With = "timeout"

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_with_with_rate_limiter(
  self_ : With,
  options : Options,
) -> With = "withRateLimiter"

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_with_with_circuit_breaker(
  self_ : With,
  options : Options,
) -> With = "withCircuitBreaker"

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_client_circuit_breaker_classifier(exit : Exit) -> @ffi.Js = "circuitBreakerClassifier"

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_with_tap(self_ : With, f : (@ffi.Js) -> @ffi.Js) -> With = "tap"

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_with_tap_error(self_ : With, f : HttpClientF) -> With = "tapError"

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_with_tap_request(
  self_ : With,
  f : (@ffi.Js) -> @ffi.Js,
) -> With = "tapRequest"

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_with_with_cookies_ref(self_ : With, ref_ : @ffi.Js) -> With = "withCookiesRef"

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_with_with_scope(self_ : With) -> With = "withScope"

///|
extern "js" fn ffi_svc_tracer_propagation_enabled_value_of(
  self_ : TracerPropagationEnabled,
) -> @ffi.Js =
  #| (self_) => self_.valueOf()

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
  url_params : @ffi.Js,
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
extern "js" fn ffi_opts_http_client_request_options(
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
#module("effect/http/HttpClientRequest")
extern "js" fn ffi_client_request_query(
  url : HttpClientRequestUrl,
  options : @ffi.Js,
) -> HttpClientRequest = "query"

///|
extern "js" fn ffi_opts_http_client_request_options_2(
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
#module("effect/http/HttpClientRequest")
extern "js" fn ffi_client_request_trace(
  url : HttpClientRequestUrl,
  options : @ffi.Js,
) -> HttpClientRequest = "trace"

///|
#module("effect/http/HttpClientRequest")
extern "js" fn ffi_http_client_request_modify(
  self_ : HttpClientRequest,
  options : Options,
) -> HttpClientRequest = "modify"

///|
#module("effect/http/HttpClientRequest")
extern "js" fn ffi_http_client_request_set_method(
  self_ : HttpClientRequest,
  method_ : HttpMethod,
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
  url : HttpClientRequestUrl,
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
  input : @ffi.Js,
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
extern "js" fn ffi_opts_http_client_request_options_3(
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
  algorithm : CompressionAlgorithm,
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
  input : @ffi.Js,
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
extern "js" fn ffi_opts_http_client_request_options_4(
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
#module("effect/http/HttpClientRequest")
extern "js" fn ffi_http_client_request_body_stream(
  self_ : HttpClientRequest,
  body : @ffi.Js,
  options : @ffi.Js,
) -> HttpClientRequest = "bodyStream"

///|
extern "js" fn ffi_opts_http_client_request_options_5(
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
  schema : ConstraintCodec,
  options : @ffi.Js,
) -> HttpClientResponseSchemaJsonOut = "schemaJson"

///|
extern "js" fn ffi_opts_http_client_response_options(
  disable_checks : @ffi.Js,
  report_input : @ffi.Js,
) -> @ffi.Js =
  #| (disableChecks, reportInput) => {
  #|   const _o = {};
  #|   if (disableChecks !== undefined) _o["disableChecks"] = disableChecks;
  #|   if (reportInput !== undefined) _o["reportInput"] = reportInput;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/http/HttpClientResponse")
extern "js" fn ffi_client_response_schema_no_body(
  schema : Codec,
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
extern "js" fn ffi_opts_http_client_response_options_2(
  disable_checks : @ffi.Js,
  report_input : @ffi.Js,
) -> @ffi.Js =
  #| (disableChecks, reportInput) => {
  #|   const _o = {};
  #|   if (disableChecks !== undefined) _o["disableChecks"] = disableChecks;
  #|   if (reportInput !== undefined) _o["reportInput"] = reportInput;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/http/HttpClientResponse")
extern "js" fn ffi_client_response_schema_body_url_params(
  schema : ConstraintCodec,
  options : @ffi.Js,
) -> HttpClientResponseSchemaBodyUrlParamsOut = "schemaBodyUrlParams"

///|
extern "js" fn ffi_opts_http_client_response_options_3(
  disable_checks : @ffi.Js,
  report_input : @ffi.Js,
) -> @ffi.Js =
  #| (disableChecks, reportInput) => {
  #|   const _o = {};
  #|   if (disableChecks !== undefined) _o["disableChecks"] = disableChecks;
  #|   if (reportInput !== undefined) _o["reportInput"] = reportInput;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/http/HttpClientResponse")
extern "js" fn ffi_client_response_schema_headers(
  schema : ConstraintCodec,
  options : @ffi.Js,
) -> HttpClientResponseSchemaHeadersOut = "schemaHeaders"

///|
#module("effect/http/HttpEffect")
extern "js" fn ffi_effect_to_handled(
  self_ : @ffi.Js,
  handle_response : HttpEffectHandleResponse,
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
  context : Context,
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
  context : Context,
) -> HttpEffectToWebHandlerWithOut = "toWebHandlerWith"

///|
#module("effect/http/HttpEffect")
extern "js" fn ffi_effect_to_web_handler(
  self_ : @ffi.Js,
  middleware : @ffi.Js,
) -> HttpEffectToWebHandlerOut = "toWebHandler"

///|
#module("effect/http/HttpEffect")
extern "js" fn ffi_effect_to_web_handler_layer_with(
  layer : @ffi.Js,
  options : @ffi.Js,
) -> HttpEffectToWebHandlerLayerWithOut = "toWebHandlerLayerWith"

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
extern "js" fn ffi_opts_http_incoming_message_options(
  disable_checks : @ffi.Js,
  report_input : @ffi.Js,
) -> @ffi.Js =
  #| (disableChecks, reportInput) => {
  #|   const _o = {};
  #|   if (disableChecks !== undefined) _o["disableChecks"] = disableChecks;
  #|   if (reportInput !== undefined) _o["reportInput"] = reportInput;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/http/HttpIncomingMessage")
extern "js" fn ffi_incoming_message_schema_body_url_params(
  schema : ConstraintCodec,
  options : @ffi.Js,
) -> HttpIncomingMessageSchemaBodyUrlParamsOut = "schemaBodyUrlParams"

///|
extern "js" fn ffi_opts_http_incoming_message_options_2(
  disable_checks : @ffi.Js,
  report_input : @ffi.Js,
) -> @ffi.Js =
  #| (disableChecks, reportInput) => {
  #|   const _o = {};
  #|   if (disableChecks !== undefined) _o["disableChecks"] = disableChecks;
  #|   if (reportInput !== undefined) _o["reportInput"] = reportInput;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/http/HttpIncomingMessage")
extern "js" fn ffi_incoming_message_schema_headers(
  schema : ConstraintCodec,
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
extern "js" fn ffi_method_has_body(method_ : HttpMethod) -> Bool = "hasBody"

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
  urls : FixedArray[@ffi.Js],
) -> @ffi.Js = "layerTracerDisabledForUrls"

///|
#module("effect/http/HttpMiddleware")
extern "js" fn ffi_middleware_logger(http_app : @ffi.Js) -> @ffi.Js = "logger"

///|
#module("effect/http/HttpMiddleware")
extern "js" fn ffi_middleware_tracer(http_app : @ffi.Js) -> @ffi.Js = "tracer"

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
#module("effect/http/HttpMiddleware")
extern "js" fn ffi_middleware_compression(
  options : @ffi.Js,
) -> HttpMiddlewareCompressionOut = "compression"

///|
extern "js" fn ffi_opts_http_middleware_options_2(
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
extern "js" fn ffi_svc_client_abort_value_of(self_ : ClientAbort) -> @ffi.Js =
  #| (self_) => self_.valueOf()

///|
#module("effect/http/HttpServerError")
extern "js" fn ffi_server_error_cause_response(cause : Cause) -> @ffi.Js = "causeResponse"

///|
#module("effect/http/HttpServerError")
extern "js" fn ffi_server_error_cause_response_stripped(
  cause : Cause,
) -> HttpServerErrorCauseResponseStrippedOut = "causeResponseStripped"

///|
#module("effect/http/HttpServerError")
extern "js" fn ffi_server_error_exit_response(
  exit : Exit,
) -> HttpServerResponse = "exitResponse"

///|
extern "js" fn ffi_opts_http_server_request_upgrade_with_options(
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
extern "js" fn ffi_opts_http_server_request_modify_options(
  url : @ffi.Js,
  headers : @ffi.Js,
  remote_address : @ffi.Js,
  peer_address : @ffi.Js,
) -> @ffi.Js =
  #| (url, headers, remoteAddress, peerAddress) => {
  #|   const _o = {};
  #|   if (url !== undefined) _o["url"] = url;
  #|   if (headers !== undefined) _o["headers"] = headers;
  #|   if (remoteAddress !== undefined) _o["remoteAddress"] = remoteAddress;
  #|   if (peerAddress !== undefined) _o["peerAddress"] = peerAddress;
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
extern "js" fn ffi_svc_http_server_request_node_inspect_symbol_281474976710706(
  self_ : HttpServerRequest,
) -> @ffi.Js =
  #| (self_) => self_.__@NodeInspectSymbol@281474976710706()

///|
#module("effect/http/HttpServerRequest")
extern "js" fn ffi_server_request_search_params_from_url(
  url : String,
) -> @ffi.Js = "searchParamsFromURL"

///|
#module("effect/http/HttpServerRequest")
extern "js" fn ffi_server_request_upgrade_channel() -> Channel = "upgradeChannel"

///|
extern "js" fn ffi_opts_http_server_request_options(
  disable_checks : @ffi.Js,
  report_input : @ffi.Js,
) -> @ffi.Js =
  #| (disableChecks, reportInput) => {
  #|   const _o = {};
  #|   if (disableChecks !== undefined) _o["disableChecks"] = disableChecks;
  #|   if (reportInput !== undefined) _o["reportInput"] = reportInput;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/http/HttpServerRequest")
extern "js" fn ffi_server_request_schema_cookies(
  schema : ConstraintCodec,
  options : @ffi.Js,
) -> @ffi.Js = "schemaCookies"

///|
extern "js" fn ffi_opts_http_server_request_options_2(
  disable_checks : @ffi.Js,
  report_input : @ffi.Js,
) -> @ffi.Js =
  #| (disableChecks, reportInput) => {
  #|   const _o = {};
  #|   if (disableChecks !== undefined) _o["disableChecks"] = disableChecks;
  #|   if (reportInput !== undefined) _o["reportInput"] = reportInput;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/http/HttpServerRequest")
extern "js" fn ffi_server_request_schema_headers(
  schema : ConstraintCodec,
  options : @ffi.Js,
) -> @ffi.Js = "schemaHeaders"

///|
extern "js" fn ffi_opts_http_server_request_options_3(
  disable_checks : @ffi.Js,
  report_input : @ffi.Js,
) -> @ffi.Js =
  #| (disableChecks, reportInput) => {
  #|   const _o = {};
  #|   if (disableChecks !== undefined) _o["disableChecks"] = disableChecks;
  #|   if (reportInput !== undefined) _o["reportInput"] = reportInput;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/http/HttpServerRequest")
extern "js" fn ffi_server_request_schema_search_params(
  schema : ConstraintCodec,
  options : @ffi.Js,
) -> @ffi.Js = "schemaSearchParams"

///|
#module("effect/http/HttpServerRequest")
extern "js" fn ffi_server_request_schema_body_json(
  schema : ConstraintDecoder,
  options : @ffi.Js,
) -> @ffi.Js = "schemaBodyJson"

///|
extern "js" fn ffi_opts_http_server_request_options_4(
  disable_checks : @ffi.Js,
  report_input : @ffi.Js,
) -> @ffi.Js =
  #| (disableChecks, reportInput) => {
  #|   const _o = {};
  #|   if (disableChecks !== undefined) _o["disableChecks"] = disableChecks;
  #|   if (reportInput !== undefined) _o["reportInput"] = reportInput;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/http/HttpServerRequest")
extern "js" fn ffi_server_request_schema_body_form(
  schema : ConstraintCodec,
  options : @ffi.Js,
) -> @ffi.Js = "schemaBodyForm"

///|
extern "js" fn ffi_opts_http_server_request_options_5(
  disable_checks : @ffi.Js,
  report_input : @ffi.Js,
) -> @ffi.Js =
  #| (disableChecks, reportInput) => {
  #|   const _o = {};
  #|   if (disableChecks !== undefined) _o["disableChecks"] = disableChecks;
  #|   if (reportInput !== undefined) _o["reportInput"] = reportInput;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/http/HttpServerRequest")
extern "js" fn ffi_server_request_schema_body_url_params(
  schema : ConstraintCodec,
  options : @ffi.Js,
) -> @ffi.Js = "schemaBodyUrlParams"

///|
extern "js" fn ffi_opts_http_server_request_options_6(
  disable_checks : @ffi.Js,
  report_input : @ffi.Js,
) -> @ffi.Js =
  #| (disableChecks, reportInput) => {
  #|   const _o = {};
  #|   if (disableChecks !== undefined) _o["disableChecks"] = disableChecks;
  #|   if (reportInput !== undefined) _o["reportInput"] = reportInput;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/http/HttpServerRequest")
extern "js" fn ffi_server_request_schema_body_multipart(
  schema : ConstraintCodec,
  options : @ffi.Js,
) -> @ffi.Js = "schemaBodyMultipart"

///|
#module("effect/http/HttpServerRequest")
extern "js" fn ffi_server_request_schema_body_form_json(
  schema : ConstraintDecoder,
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
extern "js" fn ffi_opts_http_server_response_options_2(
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
extern "js" fn ffi_server_response_redirect(
  location : HttpServerResponseLocation,
  options : @ffi.Js,
) -> HttpServerResponse = "redirect"

///|
extern "js" fn ffi_opts_http_server_response_options_3(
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
extern "js" fn ffi_opts_http_server_response_options_4(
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
extern "js" fn ffi_server_response_text(
  body : String,
  options : @ffi.Js,
) -> HttpServerResponse = "text"

///|
extern "js" fn ffi_opts_http_server_response_options_5(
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
extern "js" fn ffi_server_response_json(
  body : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "json"

///|
extern "js" fn ffi_opts_http_server_response_options_6(
  disable_checks : @ffi.Js,
  report_input : @ffi.Js,
) -> @ffi.Js =
  #| (disableChecks, reportInput) => {
  #|   const _o = {};
  #|   if (disableChecks !== undefined) _o["disableChecks"] = disableChecks;
  #|   if (reportInput !== undefined) _o["reportInput"] = reportInput;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/http/HttpServerResponse")
extern "js" fn ffi_server_response_schema_json(
  schema : ConstraintCodec,
  options : @ffi.Js,
) -> HttpServerResponseSchemaJsonOut = "schemaJson"

///|
extern "js" fn ffi_opts_http_server_response_options_7(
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
extern "js" fn ffi_server_response_json_unsafe(
  body : @ffi.Js,
  options : @ffi.Js,
) -> HttpServerResponse = "jsonUnsafe"

///|
extern "js" fn ffi_opts_http_server_response_options_8(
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
extern "js" fn ffi_server_response_url_params(
  body : @ffi.Js,
  options : @ffi.Js,
) -> HttpServerResponse = "urlParams"

///|
extern "js" fn ffi_opts_http_server_response_options_9(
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
extern "js" fn ffi_opts_http_server_response_options_10(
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
extern "js" fn ffi_server_response_form_data(
  body : FormData,
  options : @ffi.Js,
) -> HttpServerResponse = "formData"

///|
extern "js" fn ffi_opts_http_server_response_options_11(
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
  input : @ffi.Js,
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
extern "js" fn ffi_opts_http_server_response_options_12(
  domain : @ffi.Js,
  expires : @ffi.Js,
  max_age : @ffi.Js,
  path : @ffi.Js,
  http_only : @ffi.Js,
  secure : @ffi.Js,
  partitioned : @ffi.Js,
  host_only : @ffi.Js,
) -> @ffi.Js =
  #| (domain, expires, maxAge, path, httpOnly, secure, partitioned, hostOnly) => {
  #|   const _o = {};
  #|   if (domain !== undefined) _o["domain"] = domain;
  #|   if (expires !== undefined) _o["expires"] = expires;
  #|   if (maxAge !== undefined) _o["maxAge"] = maxAge;
  #|   if (path !== undefined) _o["path"] = path;
  #|   if (httpOnly !== undefined) _o["httpOnly"] = httpOnly;
  #|   if (secure !== undefined) _o["secure"] = secure;
  #|   if (partitioned !== undefined) _o["partitioned"] = partitioned;
  #|   if (hostOnly !== undefined) _o["hostOnly"] = hostOnly;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/http/HttpServerResponse")
extern "js" fn ffi_http_server_response_set_cookie(
  self_ : HttpServerResponse,
  name : String,
  value : String,
  options : @ffi.Js,
) -> @ffi.Js = "setCookie"

///|
extern "js" fn ffi_opts_http_server_response_options_13(
  domain : @ffi.Js,
  path : @ffi.Js,
  http_only : @ffi.Js,
  secure : @ffi.Js,
  partitioned : @ffi.Js,
  host_only : @ffi.Js,
) -> @ffi.Js =
  #| (domain, path, httpOnly, secure, partitioned, hostOnly) => {
  #|   const _o = {};
  #|   if (domain !== undefined) _o["domain"] = domain;
  #|   if (path !== undefined) _o["path"] = path;
  #|   if (httpOnly !== undefined) _o["httpOnly"] = httpOnly;
  #|   if (secure !== undefined) _o["secure"] = secure;
  #|   if (partitioned !== undefined) _o["partitioned"] = partitioned;
  #|   if (hostOnly !== undefined) _o["hostOnly"] = hostOnly;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/http/HttpServerResponse")
extern "js" fn ffi_http_server_response_expire_cookie(
  self_ : HttpServerResponse,
  name : String,
  options : @ffi.Js,
) -> @ffi.Js = "expireCookie"

///|
extern "js" fn ffi_opts_http_server_response_options_14(
  domain : @ffi.Js,
  expires : @ffi.Js,
  max_age : @ffi.Js,
  path : @ffi.Js,
  http_only : @ffi.Js,
  secure : @ffi.Js,
  partitioned : @ffi.Js,
  host_only : @ffi.Js,
) -> @ffi.Js =
  #| (domain, expires, maxAge, path, httpOnly, secure, partitioned, hostOnly) => {
  #|   const _o = {};
  #|   if (domain !== undefined) _o["domain"] = domain;
  #|   if (expires !== undefined) _o["expires"] = expires;
  #|   if (maxAge !== undefined) _o["maxAge"] = maxAge;
  #|   if (path !== undefined) _o["path"] = path;
  #|   if (httpOnly !== undefined) _o["httpOnly"] = httpOnly;
  #|   if (secure !== undefined) _o["secure"] = secure;
  #|   if (partitioned !== undefined) _o["partitioned"] = partitioned;
  #|   if (hostOnly !== undefined) _o["hostOnly"] = hostOnly;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/http/HttpServerResponse")
extern "js" fn ffi_http_server_response_set_cookie_unsafe(
  self_ : HttpServerResponse,
  name : String,
  value : String,
  options : @ffi.Js,
) -> HttpServerResponse = "setCookieUnsafe"

///|
extern "js" fn ffi_opts_http_server_response_options_15(
  domain : @ffi.Js,
  path : @ffi.Js,
  http_only : @ffi.Js,
  secure : @ffi.Js,
  partitioned : @ffi.Js,
  host_only : @ffi.Js,
) -> @ffi.Js =
  #| (domain, path, httpOnly, secure, partitioned, hostOnly) => {
  #|   const _o = {};
  #|   if (domain !== undefined) _o["domain"] = domain;
  #|   if (path !== undefined) _o["path"] = path;
  #|   if (httpOnly !== undefined) _o["httpOnly"] = httpOnly;
  #|   if (secure !== undefined) _o["secure"] = secure;
  #|   if (partitioned !== undefined) _o["partitioned"] = partitioned;
  #|   if (hostOnly !== undefined) _o["hostOnly"] = hostOnly;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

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
  f : HttpServerResponseF,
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
extern "js" fn ffi_opts_http_server_response_options_16(
  without_body : @ffi.Js,
) -> @ffi.Js =
  #| (withoutBody) => {
  #|   const _o = {};
  #|   if (withoutBody !== undefined) _o["withoutBody"] = withoutBody;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/http/HttpServerResponse")
extern "js" fn ffi_server_response_to_web(
  response : HttpServerResponse,
  options : @ffi.Js,
) -> Response = "toWeb"

///|
extern "js" fn ffi_opts_http_server_response_options_17(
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
#module("effect/http/HttpStaticServer")
extern "js" fn ffi_static_server_make(options : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/http/HttpStaticServer")
extern "js" fn ffi_static_server_layer(options : @ffi.Js) -> @ffi.Js = "layer"

///|
#module("effect/http/HttpStatus")
extern "js" fn ffi_status_from_literal(
  literal : @ffi.Js,
) -> HttpStatusFromLiteralOut = "fromLiteral"

///|
#module("effect/http/HttpTraceContext")
extern "js" fn ffi_trace_context_to_headers(span : Span) -> Headers = "toHeaders"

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
  schema : ConstraintCodec,
) -> MultipartSchemaPersistedOut = "schemaPersisted"

///|
#module("effect/http/Multipart")
extern "js" fn ffi_multipart_schema_json(
  schema : ConstraintDecoder,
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
extern "js" fn ffi_channel_collect_uint8_array(self_ : Channel) -> @ffi.Js = "collectUint8Array"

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
extern "js" fn ffi_multipart_limits_services(options : @ffi.Js) -> Context = "limitsServices"

///|
extern "js" fn ffi_svc_max_field_size_to_string(
  self_ : MaxFieldSize,
  radix : @ffi.Js,
) -> @ffi.Js =
  #| (self_, radix) => self_.toString(radix)

///|
extern "js" fn ffi_svc_max_field_size_to_locale_string(
  self_ : MaxFieldSize,
  locales : LocalesArgument,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, locales, options) => self_.toLocaleString(locales, options)

///|
extern "js" fn ffi_svc_max_field_size_value_of(self_ : MaxFieldSize) -> @ffi.Js =
  #| (self_) => self_.valueOf()

///|
extern "js" fn ffi_svc_field_mime_types_to_string(
  self_ : FieldMimeTypes,
) -> @ffi.Js =
  #| (self_) => self_.toString()

///|
extern "js" fn ffi_svc_field_mime_types_to_locale_string(
  self_ : FieldMimeTypes,
) -> @ffi.Js =
  #| (self_) => self_.toLocaleString()

///|
extern "js" fn ffi_svc_field_mime_types_join(
  self_ : FieldMimeTypes,
  separator : @ffi.Js,
) -> @ffi.Js =
  #| (self_, separator) => self_.join(separator)

///|
extern "js" fn ffi_svc_field_mime_types_slice(
  self_ : FieldMimeTypes,
  start : @ffi.Js,
  end : @ffi.Js,
) -> @ffi.Js =
  #| (self_, start, end) => self_.slice(start, end)

///|
extern "js" fn ffi_svc_field_mime_types_index_of(
  self_ : FieldMimeTypes,
  search_element : String,
  from_index : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchElement, fromIndex) => self_.indexOf(searchElement, fromIndex)

///|
extern "js" fn ffi_svc_field_mime_types_last_index_of(
  self_ : FieldMimeTypes,
  search_element : String,
  from_index : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchElement, fromIndex) => self_.lastIndexOf(searchElement, fromIndex)

///|
extern "js" fn ffi_svc_field_mime_types_every(
  self_ : FieldMimeTypes,
  predicate : FieldMimeTypesEveryPredicate,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, predicate, thisArg) => self_.every(predicate, thisArg)

///|
extern "js" fn ffi_svc_field_mime_types_some(
  self_ : FieldMimeTypes,
  predicate : FieldMimeTypesSomePredicate,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, predicate, thisArg) => self_.some(predicate, thisArg)

///|
extern "js" fn ffi_svc_field_mime_types_for_each(
  self_ : FieldMimeTypes,
  callbackfn : FieldMimeTypesForEachCallbackfn,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, callbackfn, thisArg) => self_.forEach(callbackfn, thisArg)

///|
extern "js" fn ffi_svc_field_mime_types_map(
  self_ : FieldMimeTypes,
  callbackfn : FieldMimeTypesMapCallbackfn,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, callbackfn, thisArg) => self_.map(callbackfn, thisArg)

///|
extern "js" fn ffi_svc_field_mime_types_filter(
  self_ : FieldMimeTypes,
  predicate : FieldMimeTypesFilterPredicate,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, predicate, thisArg) => self_.filter(predicate, thisArg)

///|
extern "js" fn ffi_svc_field_mime_types_reduce(
  self_ : FieldMimeTypes,
  callbackfn : FieldMimeTypesReduceCallbackfn,
) -> @ffi.Js =
  #| (self_, callbackfn) => self_.reduce(callbackfn)

///|
extern "js" fn ffi_svc_field_mime_types_reduce_right(
  self_ : FieldMimeTypes,
  callbackfn : FieldMimeTypesReduceRightCallbackfn,
) -> @ffi.Js =
  #| (self_, callbackfn) => self_.reduceRight(callbackfn)

///|
extern "js" fn ffi_svc_field_mime_types_find(
  self_ : FieldMimeTypes,
  predicate : FieldMimeTypesFindPredicate,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, predicate, thisArg) => self_.find(predicate, thisArg)

///|
extern "js" fn ffi_svc_field_mime_types_find_index(
  self_ : FieldMimeTypes,
  predicate : FieldMimeTypesFindIndexPredicate,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, predicate, thisArg) => self_.findIndex(predicate, thisArg)

///|
extern "js" fn ffi_svc_field_mime_types_iterator_281474976710661(
  self_ : FieldMimeTypes,
) -> @ffi.Js =
  #| (self_) => self_.__@iterator@281474976710661()

///|
extern "js" fn ffi_svc_field_mime_types_entries(
  self_ : FieldMimeTypes,
) -> @ffi.Js =
  #| (self_) => self_.entries()

///|
extern "js" fn ffi_svc_field_mime_types_keys(self_ : FieldMimeTypes) -> @ffi.Js =
  #| (self_) => self_.keys()

///|
extern "js" fn ffi_svc_field_mime_types_values(
  self_ : FieldMimeTypes,
) -> @ffi.Js =
  #| (self_) => self_.values()

///|
extern "js" fn ffi_svc_field_mime_types_includes(
  self_ : FieldMimeTypes,
  search_element : String,
  from_index : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchElement, fromIndex) => self_.includes(searchElement, fromIndex)

///|
extern "js" fn ffi_svc_field_mime_types_flat_map(
  self_ : FieldMimeTypes,
  callback : FieldMimeTypesFlatMapCallback,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, callback, thisArg) => self_.flatMap(callback, thisArg)

///|
extern "js" fn ffi_svc_field_mime_types_flat(
  self_ : FieldMimeTypes,
  depth : @ffi.Js,
) -> @ffi.Js =
  #| (self_, depth) => self_.flat(depth)

///|
extern "js" fn ffi_svc_field_mime_types_at(
  self_ : FieldMimeTypes,
  index : Int32,
) -> @ffi.Js =
  #| (self_, index) => self_.at(index)

///|
extern "js" fn ffi_svc_field_mime_types_find_last(
  self_ : FieldMimeTypes,
  predicate : FieldMimeTypesFindLastPredicate,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, predicate, thisArg) => self_.findLast(predicate, thisArg)

///|
extern "js" fn ffi_svc_field_mime_types_find_last_index(
  self_ : FieldMimeTypes,
  predicate : FieldMimeTypesFindLastIndexPredicate,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, predicate, thisArg) => self_.findLastIndex(predicate, thisArg)

///|
extern "js" fn ffi_svc_field_mime_types_to_reversed(
  self_ : FieldMimeTypes,
) -> @ffi.Js =
  #| (self_) => self_.toReversed()

///|
extern "js" fn ffi_svc_field_mime_types_to_sorted(
  self_ : FieldMimeTypes,
  compare_fn : @ffi.Js,
) -> @ffi.Js =
  #| (self_, compareFn) => self_.toSorted(compareFn)

///|
extern "js" fn ffi_svc_field_mime_types_with_(
  self_ : FieldMimeTypes,
  index : Int32,
  value : String,
) -> @ffi.Js =
  #| (self_, index, value) => self_.with(index, value)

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
  self_ : String,
  f : (@ffi.Js) -> @ffi.Js,
) -> String = "mutate"

///|
#module("effect/http/Url")
extern "js" fn ffi_url_set_hash(url : String, hash : String) -> String = "setHash"

///|
#module("effect/http/Url")
extern "js" fn ffi_url_set_host(url : String, host : String) -> String = "setHost"

///|
#module("effect/http/Url")
extern "js" fn ffi_url_set_hostname(url : String, hostname : String) -> String = "setHostname"

///|
#module("effect/http/Url")
extern "js" fn ffi_url_set_href(url : String, href : String) -> String = "setHref"

///|
#module("effect/http/Url")
extern "js" fn ffi_url_set_password(
  url : String,
  password : RedactedSecret,
) -> String = "setPassword"

///|
#module("effect/http/Url")
extern "js" fn ffi_url_set_pathname(url : String, pathname : String) -> String = "setPathname"

///|
#module("effect/http/Url")
extern "js" fn ffi_url_set_port(url : String, port : UrlPort) -> String = "setPort"

///|
#module("effect/http/Url")
extern "js" fn ffi_url_set_protocol(url : String, protocol : String) -> String = "setProtocol"

///|
#module("effect/http/Url")
extern "js" fn ffi_url_set_search(url : String, search : String) -> String = "setSearch"

///|
#module("effect/http/Url")
extern "js" fn ffi_url_set_username(url : String, username : String) -> String = "setUsername"

///|
#module("effect/http/Url")
extern "js" fn ffi_url_set_url_params(
  url : String,
  url_params : @ffi.Js,
) -> String = "setUrlParams"

///|
#module("effect/http/Url")
extern "js" fn ffi_url_params(url : String) -> UrlParams = "urlParams"

///|
#module("effect/http/Url")
extern "js" fn ffi_url_modify_url_params(
  url : String,
  f : (@ffi.Js) -> @ffi.Js,
) -> String = "modifyUrlParams"

///|
#module("effect/http/UrlParams")
extern "js" fn ffi_url_params_is_url_params(u : @ffi.Js) -> Bool = "isUrlParams"

///|
#module("effect/http/UrlParams")
extern "js" fn ffi_url_params_make(params : UrlParamsParams) -> UrlParams = "make"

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
  f : UrlParamsF,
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
  key : UrlParamsKey,
) -> UrlParamsRedactOut = "redact"

///|
#module("effect/http/UrlParams")
extern "js" fn ffi_url_params_is_redacted_name(
  name : String,
  patterns : FixedArray[@ffi.Js],
) -> Bool = "isRedactedName"

///|
#module("effect/http/UrlParams")
extern "js" fn ffi_url_params_redact_url(
  url : String,
  redacted_names : @ffi.Js,
) -> String = "redactUrl"
