// Generated FFI declarations by scripts/gen-effect.mjs for Http. Do not edit.

///|
#module("effect/http/Cookies")
extern "js" fn ffi_cookies_is_cookies(u : @ffi.Js) -> @ffi.Js = "isCookies"

///|
#module("effect/http/Cookies")
extern "js" fn ffi_cookies_is_cookie(u : @ffi.Js) -> @ffi.Js = "isCookie"

///|
#module("effect/http/Cookies")
extern "js" fn ffi_cookies_is_cookies_error(u : @ffi.Js) -> @ffi.Js = "isCookiesError"

///|
#module("effect/http/Cookies")
extern "js" fn ffi_cookies_from_readonly_record(cookies : @ffi.Js) -> @ffi.Js = "fromReadonlyRecord"

///|
#module("effect/http/Cookies")
extern "js" fn ffi_cookies_from_iterable(cookies : @ffi.Js) -> @ffi.Js = "fromIterable"

///|
#module("effect/http/Cookies")
extern "js" fn ffi_cookies_from_set_cookie(headers : @ffi.Js) -> @ffi.Js = "fromSetCookie"

///|
#module("effect/http/Cookies")
extern "js" fn ffi_cookies_is_empty(self_ : @ffi.Js) -> @ffi.Js = "isEmpty"

///|
#module("effect/http/Cookies")
extern "js" fn ffi_cookies_make_cookie(
  name : @ffi.Js,
  value : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "makeCookie"

///|
#module("effect/http/Cookies")
extern "js" fn ffi_cookies_make_cookie_unsafe(
  name : @ffi.Js,
  value : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "makeCookieUnsafe"

///|
#module("effect/http/Cookies")
extern "js" fn ffi_cookies_set_cookie(
  self_ : @ffi.Js,
  cookie : @ffi.Js,
) -> @ffi.Js = "setCookie"

///|
#module("effect/http/Cookies")
extern "js" fn ffi_cookies_set_all_cookie(
  self_ : @ffi.Js,
  cookies : @ffi.Js,
) -> @ffi.Js = "setAllCookie"

///|
#module("effect/http/Cookies")
extern "js" fn ffi_cookies_merge(self_ : @ffi.Js, that : @ffi.Js) -> @ffi.Js = "merge"

///|
#module("effect/http/Cookies")
extern "js" fn ffi_cookies_remove(self_ : @ffi.Js, name : @ffi.Js) -> @ffi.Js = "remove"

///|
#module("effect/http/Cookies")
extern "js" fn ffi_cookies_get(self_ : @ffi.Js, name : @ffi.Js) -> @ffi.Js = "get"

///|
#module("effect/http/Cookies")
extern "js" fn ffi_cookies_get_value(
  self_ : @ffi.Js,
  name : @ffi.Js,
) -> @ffi.Js = "getValue"

///|
#module("effect/http/Cookies")
extern "js" fn ffi_cookies_set(
  self_ : @ffi.Js,
  name : @ffi.Js,
  value : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "set"

///|
#module("effect/http/Cookies")
extern "js" fn ffi_cookies_set_unsafe(
  self_ : @ffi.Js,
  name : @ffi.Js,
  value : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "setUnsafe"

///|
#module("effect/http/Cookies")
extern "js" fn ffi_cookies_expire_cookie(
  self_ : @ffi.Js,
  name : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "expireCookie"

///|
#module("effect/http/Cookies")
extern "js" fn ffi_cookies_expire_cookie_unsafe(
  self_ : @ffi.Js,
  name : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "expireCookieUnsafe"

///|
#module("effect/http/Cookies")
extern "js" fn ffi_cookies_set_all(
  self_ : @ffi.Js,
  cookies : @ffi.Js,
) -> @ffi.Js = "setAll"

///|
#module("effect/http/Cookies")
extern "js" fn ffi_cookies_set_all_unsafe(
  self_ : @ffi.Js,
  cookies : @ffi.Js,
) -> @ffi.Js = "setAllUnsafe"

///|
#module("effect/http/Cookies")
extern "js" fn ffi_cookies_serialize_cookie(self_ : @ffi.Js) -> @ffi.Js = "serializeCookie"

///|
#module("effect/http/Cookies")
extern "js" fn ffi_cookies_to_cookie_header(self_ : @ffi.Js) -> @ffi.Js = "toCookieHeader"

///|
#module("effect/http/Cookies")
extern "js" fn ffi_cookies_to_record(self_ : @ffi.Js) -> @ffi.Js = "toRecord"

///|
#module("effect/http/Cookies")
extern "js" fn ffi_cookies_to_set_cookie_headers(self_ : @ffi.Js) -> @ffi.Js = "toSetCookieHeaders"

///|
#module("effect/http/Cookies")
extern "js" fn ffi_cookies_merge_into_array(
  self_ : @ffi.Js,
  url : @ffi.Js,
  cookies : @ffi.Js,
  now : @ffi.Js,
) -> @ffi.Js = "mergeIntoArray"

///|
#module("effect/http/Cookies")
extern "js" fn ffi_cookies_to_request_cookie_header(
  self_ : @ffi.Js,
  url : @ffi.Js,
  now : @ffi.Js,
) -> @ffi.Js = "toRequestCookieHeader"

///|
#module("effect/http/Cookies")
extern "js" fn ffi_cookies_parse_header(header : @ffi.Js) -> @ffi.Js = "parseHeader"

///|
#module("effect/http/Etag")
extern "js" fn ffi_etag_to_string(self_ : @ffi.Js) -> @ffi.Js = "toString"

///|
extern "js" fn ffi_svc_generator_from_file_info(
  self_ : @ffi.Js,
  info : @ffi.Js,
) -> @ffi.Js =
  #| (self_, info) => self_.fromFileInfo(info)

///|
extern "js" fn ffi_svc_generator_from_file_web(
  self_ : @ffi.Js,
  file : @ffi.Js,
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
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.toString()

///|
extern "js" fn ffi_svc_stream_body_fallback_char_at(
  self_ : @ffi.Js,
  pos : @ffi.Js,
) -> @ffi.Js =
  #| (self_, pos) => self_.charAt(pos)

///|
extern "js" fn ffi_svc_stream_body_fallback_char_code_at(
  self_ : @ffi.Js,
  index : @ffi.Js,
) -> @ffi.Js =
  #| (self_, index) => self_.charCodeAt(index)

///|
extern "js" fn ffi_svc_stream_body_fallback_index_of(
  self_ : @ffi.Js,
  search_string : @ffi.Js,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.indexOf(searchString, position)

///|
extern "js" fn ffi_svc_stream_body_fallback_last_index_of(
  self_ : @ffi.Js,
  search_string : @ffi.Js,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.lastIndexOf(searchString, position)

///|
extern "js" fn ffi_svc_stream_body_fallback_locale_compare(
  self_ : @ffi.Js,
  that : @ffi.Js,
) -> @ffi.Js =
  #| (self_, that) => self_.localeCompare(that)

///|
extern "js" fn ffi_svc_stream_body_fallback_match_(
  self_ : @ffi.Js,
  regexp : @ffi.Js,
) -> @ffi.Js =
  #| (self_, regexp) => self_.match(regexp)

///|
extern "js" fn ffi_svc_stream_body_fallback_replace(
  self_ : @ffi.Js,
  search_value : @ffi.Js,
  replace_value : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchValue, replaceValue) => self_.replace(searchValue, replaceValue)

///|
extern "js" fn ffi_svc_stream_body_fallback_search(
  self_ : @ffi.Js,
  regexp : @ffi.Js,
) -> @ffi.Js =
  #| (self_, regexp) => self_.search(regexp)

///|
extern "js" fn ffi_svc_stream_body_fallback_slice(
  self_ : @ffi.Js,
  start : @ffi.Js,
  end : @ffi.Js,
) -> @ffi.Js =
  #| (self_, start, end) => self_.slice(start, end)

///|
extern "js" fn ffi_svc_stream_body_fallback_split(
  self_ : @ffi.Js,
  separator : @ffi.Js,
  limit : @ffi.Js,
) -> @ffi.Js =
  #| (self_, separator, limit) => self_.split(separator, limit)

///|
extern "js" fn ffi_svc_stream_body_fallback_substring(
  self_ : @ffi.Js,
  start : @ffi.Js,
  end : @ffi.Js,
) -> @ffi.Js =
  #| (self_, start, end) => self_.substring(start, end)

///|
extern "js" fn ffi_svc_stream_body_fallback_to_lower_case(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.toLowerCase()

///|
extern "js" fn ffi_svc_stream_body_fallback_to_locale_lower_case(
  self_ : @ffi.Js,
  locales : @ffi.Js,
) -> @ffi.Js =
  #| (self_, locales) => self_.toLocaleLowerCase(locales)

///|
extern "js" fn ffi_svc_stream_body_fallback_to_upper_case(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.toUpperCase()

///|
extern "js" fn ffi_svc_stream_body_fallback_to_locale_upper_case(
  self_ : @ffi.Js,
  locales : @ffi.Js,
) -> @ffi.Js =
  #| (self_, locales) => self_.toLocaleUpperCase(locales)

///|
extern "js" fn ffi_svc_stream_body_fallback_trim(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.trim()

///|
extern "js" fn ffi_svc_stream_body_fallback_substr(
  self_ : @ffi.Js,
  from : @ffi.Js,
  length : @ffi.Js,
) -> @ffi.Js =
  #| (self_, from, length) => self_.substr(from, length)

///|
extern "js" fn ffi_svc_stream_body_fallback_value_of(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.valueOf()

///|
extern "js" fn ffi_svc_stream_body_fallback_code_point_at(
  self_ : @ffi.Js,
  pos : @ffi.Js,
) -> @ffi.Js =
  #| (self_, pos) => self_.codePointAt(pos)

///|
extern "js" fn ffi_svc_stream_body_fallback_includes(
  self_ : @ffi.Js,
  search_string : @ffi.Js,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.includes(searchString, position)

///|
extern "js" fn ffi_svc_stream_body_fallback_ends_with(
  self_ : @ffi.Js,
  search_string : @ffi.Js,
  end_position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, endPosition) => self_.endsWith(searchString, endPosition)

///|
extern "js" fn ffi_svc_stream_body_fallback_normalize(
  self_ : @ffi.Js,
  form : @ffi.Js,
) -> @ffi.Js =
  #| (self_, form) => self_.normalize(form)

///|
extern "js" fn ffi_svc_stream_body_fallback_repeat(
  self_ : @ffi.Js,
  count : @ffi.Js,
) -> @ffi.Js =
  #| (self_, count) => self_.repeat(count)

///|
extern "js" fn ffi_svc_stream_body_fallback_starts_with(
  self_ : @ffi.Js,
  search_string : @ffi.Js,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.startsWith(searchString, position)

///|
extern "js" fn ffi_svc_stream_body_fallback_anchor(
  self_ : @ffi.Js,
  name : @ffi.Js,
) -> @ffi.Js =
  #| (self_, name) => self_.anchor(name)

///|
extern "js" fn ffi_svc_stream_body_fallback_big(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.big()

///|
extern "js" fn ffi_svc_stream_body_fallback_blink(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.blink()

///|
extern "js" fn ffi_svc_stream_body_fallback_bold(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.bold()

///|
extern "js" fn ffi_svc_stream_body_fallback_fixed(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.fixed()

///|
extern "js" fn ffi_svc_stream_body_fallback_fontcolor(
  self_ : @ffi.Js,
  color : @ffi.Js,
) -> @ffi.Js =
  #| (self_, color) => self_.fontcolor(color)

///|
extern "js" fn ffi_svc_stream_body_fallback_fontsize(
  self_ : @ffi.Js,
  size : @ffi.Js,
) -> @ffi.Js =
  #| (self_, size) => self_.fontsize(size)

///|
extern "js" fn ffi_svc_stream_body_fallback_italics(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.italics()

///|
extern "js" fn ffi_svc_stream_body_fallback_link(
  self_ : @ffi.Js,
  url : @ffi.Js,
) -> @ffi.Js =
  #| (self_, url) => self_.link(url)

///|
extern "js" fn ffi_svc_stream_body_fallback_small(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.small()

///|
extern "js" fn ffi_svc_stream_body_fallback_strike(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.strike()

///|
extern "js" fn ffi_svc_stream_body_fallback_sub(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.sub()

///|
extern "js" fn ffi_svc_stream_body_fallback_sup(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.sup()

///|
extern "js" fn ffi_svc_stream_body_fallback_iterator_281474976710661(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.__@iterator@281474976710661()

///|
extern "js" fn ffi_svc_stream_body_fallback_pad_start(
  self_ : @ffi.Js,
  target_length : @ffi.Js,
  pad_string : @ffi.Js,
) -> @ffi.Js =
  #| (self_, targetLength, padString) => self_.padStart(targetLength, padString)

///|
extern "js" fn ffi_svc_stream_body_fallback_pad_end(
  self_ : @ffi.Js,
  target_length : @ffi.Js,
  pad_string : @ffi.Js,
) -> @ffi.Js =
  #| (self_, targetLength, padString) => self_.padEnd(targetLength, padString)

///|
extern "js" fn ffi_svc_stream_body_fallback_trim_end(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.trimEnd()

///|
extern "js" fn ffi_svc_stream_body_fallback_trim_start(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.trimStart()

///|
extern "js" fn ffi_svc_stream_body_fallback_trim_left(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.trimLeft()

///|
extern "js" fn ffi_svc_stream_body_fallback_trim_right(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.trimRight()

///|
extern "js" fn ffi_svc_stream_body_fallback_match_all(
  self_ : @ffi.Js,
  regexp : @ffi.Js,
) -> @ffi.Js =
  #| (self_, regexp) => self_.matchAll(regexp)

///|
extern "js" fn ffi_svc_stream_body_fallback_replace_all(
  self_ : @ffi.Js,
  search_value : @ffi.Js,
  replace_value : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchValue, replaceValue) => self_.replaceAll(searchValue, replaceValue)

///|
extern "js" fn ffi_svc_stream_body_fallback_at(
  self_ : @ffi.Js,
  index : @ffi.Js,
) -> @ffi.Js =
  #| (self_, index) => self_.at(index)

///|
extern "js" fn ffi_svc_stream_body_fallback_is_well_formed(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.isWellFormed()

///|
extern "js" fn ffi_svc_stream_body_fallback_to_well_formed(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.toWellFormed()

///|
#module("effect/http/FindMyWay")
extern "js" fn ffi_find_my_way_make(options : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/http/Headers")
extern "js" fn ffi_headers_is_headers(u : @ffi.Js) -> @ffi.Js = "isHeaders"

///|
#module("effect/http/Headers")
extern "js" fn ffi_headers_equivalence(
  self_ : @ffi.Js,
  that : @ffi.Js,
) -> @ffi.Js = "Equivalence"

///|
#module("effect/http/Headers")
extern "js" fn ffi_headers_from_record_unsafe(input : @ffi.Js) -> @ffi.Js = "fromRecordUnsafe"

///|
#module("effect/http/Headers")
extern "js" fn ffi_headers_redact(self_ : @ffi.Js, key : @ffi.Js) -> @ffi.Js = "redact"

///|
#module("effect/http/Headers")
extern "js" fn ffi_headers_is_redacted_name(
  name : @ffi.Js,
  patterns : @ffi.Js,
) -> @ffi.Js = "isRedactedName"

///|
extern "js" fn ffi_svc_current_redacted_names_to_string(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.toString()

///|
extern "js" fn ffi_svc_current_redacted_names_to_locale_string(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.toLocaleString()

///|
extern "js" fn ffi_svc_current_redacted_names_join(
  self_ : @ffi.Js,
  separator : @ffi.Js,
) -> @ffi.Js =
  #| (self_, separator) => self_.join(separator)

///|
extern "js" fn ffi_svc_current_redacted_names_slice(
  self_ : @ffi.Js,
  start : @ffi.Js,
  end : @ffi.Js,
) -> @ffi.Js =
  #| (self_, start, end) => self_.slice(start, end)

///|
extern "js" fn ffi_svc_current_redacted_names_index_of(
  self_ : @ffi.Js,
  search_element : @ffi.Js,
  from_index : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchElement, fromIndex) => self_.indexOf(searchElement, fromIndex)

///|
extern "js" fn ffi_svc_current_redacted_names_last_index_of(
  self_ : @ffi.Js,
  search_element : @ffi.Js,
  from_index : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchElement, fromIndex) => self_.lastIndexOf(searchElement, fromIndex)

///|
extern "js" fn ffi_svc_current_redacted_names_every(
  self_ : @ffi.Js,
  predicate : @ffi.Js,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, predicate, thisArg) => self_.every(predicate, thisArg)

///|
extern "js" fn ffi_svc_current_redacted_names_some(
  self_ : @ffi.Js,
  predicate : @ffi.Js,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, predicate, thisArg) => self_.some(predicate, thisArg)

///|
extern "js" fn ffi_svc_current_redacted_names_for_each(
  self_ : @ffi.Js,
  callbackfn : @ffi.Js,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, callbackfn, thisArg) => self_.forEach(callbackfn, thisArg)

///|
extern "js" fn ffi_svc_current_redacted_names_map(
  self_ : @ffi.Js,
  callbackfn : @ffi.Js,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, callbackfn, thisArg) => self_.map(callbackfn, thisArg)

///|
extern "js" fn ffi_svc_current_redacted_names_filter(
  self_ : @ffi.Js,
  predicate : @ffi.Js,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, predicate, thisArg) => self_.filter(predicate, thisArg)

///|
extern "js" fn ffi_svc_current_redacted_names_reduce(
  self_ : @ffi.Js,
  callbackfn : @ffi.Js,
) -> @ffi.Js =
  #| (self_, callbackfn) => self_.reduce(callbackfn)

///|
extern "js" fn ffi_svc_current_redacted_names_reduce_right(
  self_ : @ffi.Js,
  callbackfn : @ffi.Js,
) -> @ffi.Js =
  #| (self_, callbackfn) => self_.reduceRight(callbackfn)

///|
extern "js" fn ffi_svc_current_redacted_names_find(
  self_ : @ffi.Js,
  predicate : @ffi.Js,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, predicate, thisArg) => self_.find(predicate, thisArg)

///|
extern "js" fn ffi_svc_current_redacted_names_find_index(
  self_ : @ffi.Js,
  predicate : @ffi.Js,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, predicate, thisArg) => self_.findIndex(predicate, thisArg)

///|
extern "js" fn ffi_svc_current_redacted_names_iterator_281474976710661(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.__@iterator@281474976710661()

///|
extern "js" fn ffi_svc_current_redacted_names_entries(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.entries()

///|
extern "js" fn ffi_svc_current_redacted_names_keys(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.keys()

///|
extern "js" fn ffi_svc_current_redacted_names_values(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.values()

///|
extern "js" fn ffi_svc_current_redacted_names_includes(
  self_ : @ffi.Js,
  search_element : @ffi.Js,
  from_index : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchElement, fromIndex) => self_.includes(searchElement, fromIndex)

///|
extern "js" fn ffi_svc_current_redacted_names_flat_map(
  self_ : @ffi.Js,
  callback : @ffi.Js,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, callback, thisArg) => self_.flatMap(callback, thisArg)

///|
extern "js" fn ffi_svc_current_redacted_names_flat(
  self_ : @ffi.Js,
  depth : @ffi.Js,
) -> @ffi.Js =
  #| (self_, depth) => self_.flat(depth)

///|
extern "js" fn ffi_svc_current_redacted_names_at(
  self_ : @ffi.Js,
  index : @ffi.Js,
) -> @ffi.Js =
  #| (self_, index) => self_.at(index)

///|
extern "js" fn ffi_svc_current_redacted_names_find_last(
  self_ : @ffi.Js,
  predicate : @ffi.Js,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, predicate, thisArg) => self_.findLast(predicate, thisArg)

///|
extern "js" fn ffi_svc_current_redacted_names_find_last_index(
  self_ : @ffi.Js,
  predicate : @ffi.Js,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, predicate, thisArg) => self_.findLastIndex(predicate, thisArg)

///|
extern "js" fn ffi_svc_current_redacted_names_to_reversed(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.toReversed()

///|
extern "js" fn ffi_svc_current_redacted_names_to_sorted(
  self_ : @ffi.Js,
  compare_fn : @ffi.Js,
) -> @ffi.Js =
  #| (self_, compareFn) => self_.toSorted(compareFn)

///|
extern "js" fn ffi_svc_current_redacted_names_with_(
  self_ : @ffi.Js,
  index : @ffi.Js,
  value : @ffi.Js,
) -> @ffi.Js =
  #| (self_, index, value) => self_.with(index, value)

///|
#module("effect/http/Headers")
extern "js" fn ffi_headers_is_header_parse_error(u : @ffi.Js) -> @ffi.Js = "isHeaderParseError"

///|
#module("effect/http/Headers")
extern "js" fn ffi_headers_parse_http_date(input : @ffi.Js) -> @ffi.Js = "parseHttpDate"

///|
#module("effect/http/Headers")
extern "js" fn ffi_headers_format_http_date(self_ : @ffi.Js) -> @ffi.Js = "formatHttpDate"

///|
#module("effect/http/Headers")
extern "js" fn ffi_headers_retry_after_duration(input : @ffi.Js) -> @ffi.Js = "retryAfterDuration"

///|
#module("effect/http/Headers")
extern "js" fn ffi_headers_retry_after_date_time(
  date_time : @ffi.Js,
) -> @ffi.Js = "retryAfterDateTime"

///|
#module("effect/http/Headers")
extern "js" fn ffi_headers_parse_retry_after(input : @ffi.Js) -> @ffi.Js = "parseRetryAfter"

///|
#module("effect/http/Headers")
extern "js" fn ffi_headers_format_retry_after(self_ : @ffi.Js) -> @ffi.Js = "formatRetryAfter"

///|
#module("effect/http/Headers")
extern "js" fn ffi_headers_retry_after_delay(
  self_ : @ffi.Js,
  now : @ffi.Js,
) -> @ffi.Js = "retryAfterDelay"

///|
#module("effect/http/Headers")
extern "js" fn ffi_headers_retry_after_equivalence(
  self_ : @ffi.Js,
  that : @ffi.Js,
) -> @ffi.Js = "RetryAfterEquivalence"

///|
#module("effect/http/HttpBody")
extern "js" fn ffi_body_is_http_body(u : @ffi.Js) -> @ffi.Js = "isHttpBody"

///|
#module("effect/http/HttpBody")
extern "js" fn ffi_body_is_http_body_error(u : @ffi.Js) -> @ffi.Js = "isHttpBodyError"

///|
#module("effect/http/HttpBody")
extern "js" fn ffi_body_raw(body : @ffi.Js, options : @ffi.Js) -> @ffi.Js = "raw"

///|
#module("effect/http/HttpBody")
extern "js" fn ffi_body_uint8_array(
  body : @ffi.Js,
  content_type : @ffi.Js,
) -> @ffi.Js = "uint8Array"

///|
#module("effect/http/HttpBody")
extern "js" fn ffi_body_text(body : @ffi.Js, content_type : @ffi.Js) -> @ffi.Js = "text"

///|
#module("effect/http/HttpBody")
extern "js" fn ffi_body_json_unsafe(
  body : @ffi.Js,
  content_type : @ffi.Js,
) -> @ffi.Js = "jsonUnsafe"

///|
#module("effect/http/HttpBody")
extern "js" fn ffi_body_json(body : @ffi.Js, content_type : @ffi.Js) -> @ffi.Js = "json"

///|
#module("effect/http/HttpBody")
extern "js" fn ffi_body_json_schema(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "jsonSchema"

///|
#module("effect/http/HttpBody")
extern "js" fn ffi_body_url_params(
  url_params : @ffi.Js,
  content_type : @ffi.Js,
) -> @ffi.Js = "urlParams"

///|
#module("effect/http/HttpBody")
extern "js" fn ffi_body_form_data(body : @ffi.Js) -> @ffi.Js = "formData"

///|
#module("effect/http/HttpBody")
extern "js" fn ffi_body_form_data_record(entries : @ffi.Js) -> @ffi.Js = "formDataRecord"

///|
#module("effect/http/HttpBody")
extern "js" fn ffi_body_stream(
  body : @ffi.Js,
  content_type : @ffi.Js,
  content_length : @ffi.Js,
) -> @ffi.Js = "stream"

///|
#module("effect/http/HttpBody")
extern "js" fn ffi_body_file(path : @ffi.Js, options : @ffi.Js) -> @ffi.Js = "file"

///|
#module("effect/http/HttpBody")
extern "js" fn ffi_body_file_from_info(
  path : @ffi.Js,
  info : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "fileFromInfo"

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_client_is_http_client(u : @ffi.Js) -> @ffi.Js = "isHttpClient"

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_client_execute(request : @ffi.Js) -> @ffi.Js = "execute"

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_client_get(url : @ffi.Js, options : @ffi.Js) -> @ffi.Js = "get"

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_client_query(url : @ffi.Js, options : @ffi.Js) -> @ffi.Js = "query"

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_client_head(url : @ffi.Js, options : @ffi.Js) -> @ffi.Js = "head"

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_client_post(url : @ffi.Js, options : @ffi.Js) -> @ffi.Js = "post"

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_client_patch(url : @ffi.Js, options : @ffi.Js) -> @ffi.Js = "patch"

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_client_put(url : @ffi.Js, options : @ffi.Js) -> @ffi.Js = "put"

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_client_del(url : @ffi.Js, options : @ffi.Js) -> @ffi.Js = "del"

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_client_options(url : @ffi.Js, options : @ffi.Js) -> @ffi.Js = "options"

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_client_transform(self_ : @ffi.Js, f : @ffi.Js) -> @ffi.Js = "transform"

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_client_transform_response(
  self_ : @ffi.Js,
  f : @ffi.Js,
) -> @ffi.Js = "transformResponse"

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_client_catch_tag(
  self_ : @ffi.Js,
  tag : @ffi.Js,
  f : @ffi.Js,
) -> @ffi.Js = "catchTag"

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_client_catch_tags(
  self_ : @ffi.Js,
  cases : @ffi.Js,
) -> @ffi.Js = "catchTags"

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_client_filter_or_else(
  self_ : @ffi.Js,
  refinement : @ffi.Js,
  or_else : @ffi.Js,
) -> @ffi.Js = "filterOrElse"

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_client_filter_or_fail(
  self_ : @ffi.Js,
  refinement : @ffi.Js,
  or_fail_with : @ffi.Js,
) -> @ffi.Js = "filterOrFail"

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_client_filter_status(
  self_ : @ffi.Js,
  f : @ffi.Js,
) -> @ffi.Js = "filterStatus"

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_client_make_with(
  postprocess : @ffi.Js,
  preprocess : @ffi.Js,
) -> @ffi.Js = "makeWith"

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_client_map_request_effect(
  self_ : @ffi.Js,
  f : @ffi.Js,
) -> @ffi.Js = "mapRequestEffect"

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_client_map_request_input(
  self_ : @ffi.Js,
  f : @ffi.Js,
) -> @ffi.Js = "mapRequestInput"

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_client_map_request_input_effect(
  self_ : @ffi.Js,
  f : @ffi.Js,
) -> @ffi.Js = "mapRequestInputEffect"

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_client_retry(self_ : @ffi.Js, options : @ffi.Js) -> @ffi.Js = "retry"

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_client_retry_transient(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "retryTransient"

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_client_timeout(
  self_ : @ffi.Js,
  duration : @ffi.Js,
) -> @ffi.Js = "timeout"

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_client_with_rate_limiter(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "withRateLimiter"

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_client_with_circuit_breaker(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "withCircuitBreaker"

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_client_circuit_breaker_classifier(exit : @ffi.Js) -> @ffi.Js = "circuitBreakerClassifier"

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_client_tap(self_ : @ffi.Js, f : @ffi.Js) -> @ffi.Js = "tap"

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_client_tap_error(self_ : @ffi.Js, f : @ffi.Js) -> @ffi.Js = "tapError"

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_client_tap_request(self_ : @ffi.Js, f : @ffi.Js) -> @ffi.Js = "tapRequest"

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_client_with_cookies_ref(
  self_ : @ffi.Js,
  ref_ : @ffi.Js,
) -> @ffi.Js = "withCookiesRef"

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_client_with_scope(self_ : @ffi.Js) -> @ffi.Js = "withScope"

///|
extern "js" fn ffi_svc_tracer_propagation_enabled_value_of(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.valueOf()

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_client_layer_merged_context(effect : @ffi.Js) -> @ffi.Js = "layerMergedContext"

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_client_is_transient_error(error : @ffi.Js) -> @ffi.Js = "isTransientError"

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_client_is_transient_response(response : @ffi.Js) -> @ffi.Js = "isTransientResponse"

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_client_catch_(self_ : @ffi.Js, f : @ffi.Js) -> @ffi.Js = "catch"

///|
#module("effect/http/HttpClientError")
extern "js" fn ffi_client_error_is_http_client_error(u : @ffi.Js) -> @ffi.Js = "isHttpClientError"

///|
#module("effect/http/HttpClientRequest")
extern "js" fn ffi_client_request_is_http_client_request(
  u : @ffi.Js,
) -> @ffi.Js = "isHttpClientRequest"

///|
#module("effect/http/HttpClientRequest")
extern "js" fn ffi_client_request_make_with(
  method_ : @ffi.Js,
  url : @ffi.Js,
  url_params : @ffi.Js,
  hash : @ffi.Js,
  headers : @ffi.Js,
  body : @ffi.Js,
) -> @ffi.Js = "makeWith"

///|
#module("effect/http/HttpClientRequest")
extern "js" fn ffi_client_request_make(method_ : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/http/HttpClientRequest")
extern "js" fn ffi_client_request_query(
  url : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "query"

///|
#module("effect/http/HttpClientRequest")
extern "js" fn ffi_client_request_trace(
  url : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "trace"

///|
#module("effect/http/HttpClientRequest")
extern "js" fn ffi_client_request_modify(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "modify"

///|
#module("effect/http/HttpClientRequest")
extern "js" fn ffi_client_request_set_method(
  self_ : @ffi.Js,
  method_ : @ffi.Js,
) -> @ffi.Js = "setMethod"

///|
#module("effect/http/HttpClientRequest")
extern "js" fn ffi_client_request_update_headers(
  self_ : @ffi.Js,
  f : @ffi.Js,
) -> @ffi.Js = "updateHeaders"

///|
#module("effect/http/HttpClientRequest")
extern "js" fn ffi_client_request_remove_header(
  self_ : @ffi.Js,
  key : @ffi.Js,
) -> @ffi.Js = "removeHeader"

///|
#module("effect/http/HttpClientRequest")
extern "js" fn ffi_client_request_accept(
  self_ : @ffi.Js,
  media_type : @ffi.Js,
) -> @ffi.Js = "accept"

///|
#module("effect/http/HttpClientRequest")
extern "js" fn ffi_client_request_upgrade(
  self_ : @ffi.Js,
  protocol : @ffi.Js,
) -> @ffi.Js = "upgrade"

///|
#module("effect/http/HttpClientRequest")
extern "js" fn ffi_client_request_set_url(
  self_ : @ffi.Js,
  url : @ffi.Js,
) -> @ffi.Js = "setUrl"

///|
#module("effect/http/HttpClientRequest")
extern "js" fn ffi_client_request_update_url(
  self_ : @ffi.Js,
  f : @ffi.Js,
) -> @ffi.Js = "updateUrl"

///|
#module("effect/http/HttpClientRequest")
extern "js" fn ffi_client_request_append_url_param(
  self_ : @ffi.Js,
  key : @ffi.Js,
  value : @ffi.Js,
) -> @ffi.Js = "appendUrlParam"

///|
#module("effect/http/HttpClientRequest")
extern "js" fn ffi_client_request_append_url_params(
  self_ : @ffi.Js,
  input : @ffi.Js,
) -> @ffi.Js = "appendUrlParams"

///|
#module("effect/http/HttpClientRequest")
extern "js" fn ffi_client_request_set_hash(
  self_ : @ffi.Js,
  hash : @ffi.Js,
) -> @ffi.Js = "setHash"

///|
#module("effect/http/HttpClientRequest")
extern "js" fn ffi_client_request_remove_hash(self_ : @ffi.Js) -> @ffi.Js = "removeHash"

///|
#module("effect/http/HttpClientRequest")
extern "js" fn ffi_client_request_set_body(
  self_ : @ffi.Js,
  body : @ffi.Js,
) -> @ffi.Js = "setBody"

///|
#module("effect/http/HttpClientRequest")
extern "js" fn ffi_client_request_compress_body(
  self_ : @ffi.Js,
  algorithm : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "compressBody"

///|
#module("effect/http/HttpClientRequest")
extern "js" fn ffi_client_request_body_json(
  self_ : @ffi.Js,
  body : @ffi.Js,
) -> @ffi.Js = "bodyJson"

///|
#module("effect/http/HttpClientRequest")
extern "js" fn ffi_client_request_body_json_unsafe(
  self_ : @ffi.Js,
  body : @ffi.Js,
) -> @ffi.Js = "bodyJsonUnsafe"

///|
#module("effect/http/HttpClientRequest")
extern "js" fn ffi_client_request_body_url_params(
  self_ : @ffi.Js,
  input : @ffi.Js,
) -> @ffi.Js = "bodyUrlParams"

///|
#module("effect/http/HttpClientRequest")
extern "js" fn ffi_client_request_body_form_data(
  self_ : @ffi.Js,
  body : @ffi.Js,
) -> @ffi.Js = "bodyFormData"

///|
#module("effect/http/HttpClientRequest")
extern "js" fn ffi_client_request_body_form_data_record(
  self_ : @ffi.Js,
  entries : @ffi.Js,
) -> @ffi.Js = "bodyFormDataRecord"

///|
#module("effect/http/HttpClientRequest")
extern "js" fn ffi_client_request_body_stream(
  self_ : @ffi.Js,
  body : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "bodyStream"

///|
#module("effect/http/HttpClientRequest")
extern "js" fn ffi_client_request_body_file(
  self_ : @ffi.Js,
  path : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "bodyFile"

///|
#module("effect/http/HttpClientRequest")
extern "js" fn ffi_client_request_to_url(self_ : @ffi.Js) -> @ffi.Js = "toUrl"

///|
#module("effect/http/HttpClientRequest")
extern "js" fn ffi_client_request_from_web(request : @ffi.Js) -> @ffi.Js = "fromWeb"

///|
#module("effect/http/HttpClientRequest")
extern "js" fn ffi_client_request_to_web_result(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "toWebResult"

///|
#module("effect/http/HttpClientRequest")
extern "js" fn ffi_client_request_to_web(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "toWeb"

///|
#module("effect/http/HttpClientResponse")
extern "js" fn ffi_client_response_to_web(self_ : @ffi.Js) -> @ffi.Js = "toWeb"

///|
#module("effect/http/HttpClientResponse")
extern "js" fn ffi_client_response_schema_json(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "schemaJson"

///|
#module("effect/http/HttpClientResponse")
extern "js" fn ffi_client_response_schema_no_body(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "schemaNoBody"

///|
#module("effect/http/HttpClientResponse")
extern "js" fn ffi_client_response_match_status(
  self_ : @ffi.Js,
  cases : @ffi.Js,
) -> @ffi.Js = "matchStatus"

///|
#module("effect/http/HttpClientResponse")
extern "js" fn ffi_client_response_filter_status(
  self_ : @ffi.Js,
  f : @ffi.Js,
) -> @ffi.Js = "filterStatus"

///|
#module("effect/http/HttpClientResponse")
extern "js" fn ffi_client_response_schema_body_url_params(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "schemaBodyUrlParams"

///|
#module("effect/http/HttpClientResponse")
extern "js" fn ffi_client_response_schema_headers(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "schemaHeaders"

///|
#module("effect/http/HttpEffect")
extern "js" fn ffi_effect_to_handled(
  self_ : @ffi.Js,
  handle_response : @ffi.Js,
  middleware : @ffi.Js,
) -> @ffi.Js = "toHandled"

///|
#module("effect/http/HttpEffect")
extern "js" fn ffi_effect_scope_disable_close(scope : @ffi.Js) -> @ffi.Js = "scopeDisableClose"

///|
#module("effect/http/HttpEffect")
extern "js" fn ffi_effect_scope_transfer_to_stream(
  response : @ffi.Js,
) -> @ffi.Js = "scopeTransferToStream"

///|
#module("effect/http/HttpEffect")
extern "js" fn ffi_effect_append_pre_response_handler(
  handler : @ffi.Js,
) -> @ffi.Js = "appendPreResponseHandler"

///|
#module("effect/http/HttpEffect")
extern "js" fn ffi_effect_append_pre_response_handler_unsafe(
  context : @ffi.Js,
  handler : @ffi.Js,
) -> @ffi.Js = "appendPreResponseHandlerUnsafe"

///|
#module("effect/http/HttpEffect")
extern "js" fn ffi_effect_with_pre_response_handler(
  self_ : @ffi.Js,
  handler : @ffi.Js,
) -> @ffi.Js = "withPreResponseHandler"

///|
#module("effect/http/HttpEffect")
extern "js" fn ffi_effect_to_web_handler_with(context : @ffi.Js) -> @ffi.Js = "toWebHandlerWith"

///|
#module("effect/http/HttpEffect")
extern "js" fn ffi_effect_to_web_handler(
  self_ : @ffi.Js,
  middleware : @ffi.Js,
) -> @ffi.Js = "toWebHandler"

///|
#module("effect/http/HttpEffect")
extern "js" fn ffi_effect_to_web_handler_layer_with(
  layer : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "toWebHandlerLayerWith"

///|
#module("effect/http/HttpEffect")
extern "js" fn ffi_effect_to_web_handler_layer(
  self_ : @ffi.Js,
  layer : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "toWebHandlerLayer"

///|
#module("effect/http/HttpEffect")
extern "js" fn ffi_effect_from_web_handler(handler : @ffi.Js) -> @ffi.Js = "fromWebHandler"

///|
#module("effect/http/HttpIncomingMessage")
extern "js" fn ffi_incoming_message_is_http_incoming_message(
  u : @ffi.Js,
) -> @ffi.Js = "isHttpIncomingMessage"

///|
#module("effect/http/HttpIncomingMessage")
extern "js" fn ffi_incoming_message_schema_body_json(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "schemaBodyJson"

///|
#module("effect/http/HttpIncomingMessage")
extern "js" fn ffi_incoming_message_schema_body_url_params(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "schemaBodyUrlParams"

///|
#module("effect/http/HttpIncomingMessage")
extern "js" fn ffi_incoming_message_schema_headers(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "schemaHeaders"

///|
#module("effect/http/HttpIncomingMessage")
extern "js" fn ffi_incoming_message_inspect(
  self_ : @ffi.Js,
  that : @ffi.Js,
) -> @ffi.Js = "inspect"

///|
#module("effect/http/HttpMethod")
extern "js" fn ffi_method_has_body(method_ : @ffi.Js) -> @ffi.Js = "hasBody"

///|
#module("effect/http/HttpMethod")
extern "js" fn ffi_method_is_http_method(u : @ffi.Js) -> @ffi.Js = "isHttpMethod"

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
extern "js" fn ffi_middleware_logger(http_app : @ffi.Js) -> @ffi.Js = "logger"

///|
#module("effect/http/HttpMiddleware")
extern "js" fn ffi_middleware_tracer(http_app : @ffi.Js) -> @ffi.Js = "tracer"

///|
#module("effect/http/HttpMiddleware")
extern "js" fn ffi_middleware_x_forwarded_headers(options : @ffi.Js) -> @ffi.Js = "xForwardedHeaders"

///|
#module("effect/http/HttpMiddleware")
extern "js" fn ffi_middleware_search_params_parser(
  http_app : @ffi.Js,
) -> @ffi.Js = "searchParamsParser"

///|
#module("effect/http/HttpMiddleware")
extern "js" fn ffi_middleware_cors(options : @ffi.Js) -> @ffi.Js = "cors"

///|
#module("effect/http/HttpMiddleware")
extern "js" fn ffi_middleware_compression(options : @ffi.Js) -> @ffi.Js = "compression"

///|
#module("effect/http/HttpMiddleware")
extern "js" fn ffi_middleware_decompression(options : @ffi.Js) -> @ffi.Js = "decompression"

///|
extern "js" fn ffi_svc_http_platform_file_response(
  self_ : @ffi.Js,
  path : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, path, options) => self_.fileResponse(path, options)

///|
extern "js" fn ffi_svc_http_platform_file_web_response(
  self_ : @ffi.Js,
  file : @ffi.Js,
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
  format : @ffi.Js,
) -> @ffi.Js = "compressionTransformWeb"

///|
#module("effect/http/HttpPlatform")
extern "js" fn ffi_platform_make_compression_web(options : @ffi.Js) -> @ffi.Js = "makeCompressionWeb"

///|
#module("effect/http/HttpServerError")
extern "js" fn ffi_server_error_is_http_server_error(u : @ffi.Js) -> @ffi.Js = "isHttpServerError"

///|
extern "js" fn ffi_svc_client_abort_value_of(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.valueOf()

///|
#module("effect/http/HttpServerError")
extern "js" fn ffi_server_error_cause_response(cause : @ffi.Js) -> @ffi.Js = "causeResponse"

///|
#module("effect/http/HttpServerError")
extern "js" fn ffi_server_error_cause_response_stripped(
  cause : @ffi.Js,
) -> @ffi.Js = "causeResponseStripped"

///|
#module("effect/http/HttpServerError")
extern "js" fn ffi_server_error_exit_response(exit : @ffi.Js) -> @ffi.Js = "exitResponse"

///|
extern "js" fn ffi_svc_http_server_request_upgrade_with(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.upgradeWith(options)

///|
extern "js" fn ffi_svc_http_server_request_modify(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.modify(options)

///|
extern "js" fn ffi_svc_http_server_request_to_string(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.toString()

///|
extern "js" fn ffi_svc_http_server_request_to_json(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.toJSON()

///|
extern "js" fn ffi_svc_http_server_request_node_inspect_symbol_281474976710704(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.__@NodeInspectSymbol@281474976710704()

///|
#module("effect/http/HttpServerRequest")
extern "js" fn ffi_server_request_search_params_from_url(
  url : @ffi.Js,
) -> @ffi.Js = "searchParamsFromURL"

///|
#module("effect/http/HttpServerRequest")
extern "js" fn ffi_server_request_upgrade_channel() -> @ffi.Js = "upgradeChannel"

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
) -> @ffi.Js = "schemaBodyFormJson"

///|
#module("effect/http/HttpServerRequest")
extern "js" fn ffi_server_request_from_client_request(
  request : @ffi.Js,
) -> @ffi.Js = "fromClientRequest"

///|
#module("effect/http/HttpServerRequest")
extern "js" fn ffi_server_request_from_web(request : @ffi.Js) -> @ffi.Js = "fromWeb"

///|
#module("effect/http/HttpServerRequest")
extern "js" fn ffi_server_request_to_client_request(
  request : @ffi.Js,
) -> @ffi.Js = "toClientRequest"

///|
#module("effect/http/HttpServerRequest")
extern "js" fn ffi_server_request_to_url(self_ : @ffi.Js) -> @ffi.Js = "toURL"

///|
#module("effect/http/HttpServerRequest")
extern "js" fn ffi_server_request_to_web_result(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "toWebResult"

///|
#module("effect/http/HttpServerRequest")
extern "js" fn ffi_server_request_to_web(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "toWeb"

///|
#module("effect/http/HttpServerRespondable")
extern "js" fn ffi_server_respondable_is_respondable(u : @ffi.Js) -> @ffi.Js = "isRespondable"

///|
#module("effect/http/HttpServerRespondable")
extern "js" fn ffi_server_respondable_to_response(self_ : @ffi.Js) -> @ffi.Js = "toResponse"

///|
#module("effect/http/HttpServerRespondable")
extern "js" fn ffi_server_respondable_to_response_or_else(
  u : @ffi.Js,
  or_else : @ffi.Js,
) -> @ffi.Js = "toResponseOrElse"

///|
#module("effect/http/HttpServerRespondable")
extern "js" fn ffi_server_respondable_to_response_or_else_defect(
  u : @ffi.Js,
  or_else : @ffi.Js,
) -> @ffi.Js = "toResponseOrElseDefect"

///|
#module("effect/http/HttpServerResponse")
extern "js" fn ffi_server_response_is_http_server_response(
  u : @ffi.Js,
) -> @ffi.Js = "isHttpServerResponse"

///|
#module("effect/http/HttpServerResponse")
extern "js" fn ffi_server_response_empty(options : @ffi.Js) -> @ffi.Js = "empty"

///|
#module("effect/http/HttpServerResponse")
extern "js" fn ffi_server_response_redirect(
  location : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "redirect"

///|
#module("effect/http/HttpServerResponse")
extern "js" fn ffi_server_response_uint8_array(
  body : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "uint8Array"

///|
#module("effect/http/HttpServerResponse")
extern "js" fn ffi_server_response_text(
  body : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "text"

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
) -> @ffi.Js = "schemaJson"

///|
#module("effect/http/HttpServerResponse")
extern "js" fn ffi_server_response_json_unsafe(
  body : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "jsonUnsafe"

///|
#module("effect/http/HttpServerResponse")
extern "js" fn ffi_server_response_url_params(
  body : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "urlParams"

///|
#module("effect/http/HttpServerResponse")
extern "js" fn ffi_server_response_raw(
  body : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "raw"

///|
#module("effect/http/HttpServerResponse")
extern "js" fn ffi_server_response_form_data(
  body : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "formData"

///|
#module("effect/http/HttpServerResponse")
extern "js" fn ffi_server_response_stream(
  body : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "stream"

///|
#module("effect/http/HttpServerResponse")
extern "js" fn ffi_server_response_file(
  path : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "file"

///|
#module("effect/http/HttpServerResponse")
extern "js" fn ffi_server_response_file_web(
  file : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "fileWeb"

///|
#module("effect/http/HttpServerResponse")
extern "js" fn ffi_server_response_set_header(
  self_ : @ffi.Js,
  key : @ffi.Js,
  value : @ffi.Js,
) -> @ffi.Js = "setHeader"

///|
#module("effect/http/HttpServerResponse")
extern "js" fn ffi_server_response_remove_header(
  self_ : @ffi.Js,
  key : @ffi.Js,
) -> @ffi.Js = "removeHeader"

///|
#module("effect/http/HttpServerResponse")
extern "js" fn ffi_server_response_set_headers(
  self_ : @ffi.Js,
  input : @ffi.Js,
) -> @ffi.Js = "setHeaders"

///|
#module("effect/http/HttpServerResponse")
extern "js" fn ffi_server_response_remove_cookie(
  self_ : @ffi.Js,
  name : @ffi.Js,
) -> @ffi.Js = "removeCookie"

///|
#module("effect/http/HttpServerResponse")
extern "js" fn ffi_server_response_replace_cookies(
  self_ : @ffi.Js,
  cookies : @ffi.Js,
) -> @ffi.Js = "replaceCookies"

///|
#module("effect/http/HttpServerResponse")
extern "js" fn ffi_server_response_set_cookie(
  self_ : @ffi.Js,
  name : @ffi.Js,
  value : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "setCookie"

///|
#module("effect/http/HttpServerResponse")
extern "js" fn ffi_server_response_expire_cookie(
  self_ : @ffi.Js,
  name : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "expireCookie"

///|
#module("effect/http/HttpServerResponse")
extern "js" fn ffi_server_response_set_cookie_unsafe(
  self_ : @ffi.Js,
  name : @ffi.Js,
  value : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "setCookieUnsafe"

///|
#module("effect/http/HttpServerResponse")
extern "js" fn ffi_server_response_expire_cookie_unsafe(
  self_ : @ffi.Js,
  name : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "expireCookieUnsafe"

///|
#module("effect/http/HttpServerResponse")
extern "js" fn ffi_server_response_update_cookies(
  self_ : @ffi.Js,
  f : @ffi.Js,
) -> @ffi.Js = "updateCookies"

///|
#module("effect/http/HttpServerResponse")
extern "js" fn ffi_server_response_merge_cookies(
  self_ : @ffi.Js,
  cookies : @ffi.Js,
) -> @ffi.Js = "mergeCookies"

///|
#module("effect/http/HttpServerResponse")
extern "js" fn ffi_server_response_set_cookies(
  self_ : @ffi.Js,
  cookies : @ffi.Js,
) -> @ffi.Js = "setCookies"

///|
#module("effect/http/HttpServerResponse")
extern "js" fn ffi_server_response_set_cookies_unsafe(
  self_ : @ffi.Js,
  cookies : @ffi.Js,
) -> @ffi.Js = "setCookiesUnsafe"

///|
#module("effect/http/HttpServerResponse")
extern "js" fn ffi_server_response_set_body(
  self_ : @ffi.Js,
  body : @ffi.Js,
) -> @ffi.Js = "setBody"

///|
#module("effect/http/HttpServerResponse")
extern "js" fn ffi_server_response_set_status(
  self_ : @ffi.Js,
  status : @ffi.Js,
  status_text : @ffi.Js,
) -> @ffi.Js = "setStatus"

///|
#module("effect/http/HttpServerResponse")
extern "js" fn ffi_server_response_omits_body(
  response : @ffi.Js,
  without_body : @ffi.Js,
) -> @ffi.Js = "omitsBody"

///|
#module("effect/http/HttpServerResponse")
extern "js" fn ffi_server_response_to_web(
  response : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "toWeb"

///|
#module("effect/http/HttpServerResponse")
extern "js" fn ffi_server_response_to_client_response(
  response : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "toClientResponse"

///|
#module("effect/http/HttpServerResponse")
extern "js" fn ffi_server_response_from_client_response(
  response : @ffi.Js,
) -> @ffi.Js = "fromClientResponse"

///|
#module("effect/http/HttpServerResponse")
extern "js" fn ffi_server_response_from_web(response : @ffi.Js) -> @ffi.Js = "fromWeb"

///|
#module("effect/http/HttpStaticServer")
extern "js" fn ffi_static_server_make(options : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/http/HttpStaticServer")
extern "js" fn ffi_static_server_layer(options : @ffi.Js) -> @ffi.Js = "layer"

///|
#module("effect/http/HttpStatus")
extern "js" fn ffi_status_from_literal(literal : @ffi.Js) -> @ffi.Js = "fromLiteral"

///|
#module("effect/http/HttpTraceContext")
extern "js" fn ffi_trace_context_to_headers(span : @ffi.Js) -> @ffi.Js = "toHeaders"

///|
#module("effect/http/HttpTraceContext")
extern "js" fn ffi_trace_context_from_headers(headers : @ffi.Js) -> @ffi.Js = "fromHeaders"

///|
#module("effect/http/HttpTraceContext")
extern "js" fn ffi_trace_context_b3(headers : @ffi.Js) -> @ffi.Js = "b3"

///|
#module("effect/http/HttpTraceContext")
extern "js" fn ffi_trace_context_xb3(headers : @ffi.Js) -> @ffi.Js = "xb3"

///|
#module("effect/http/HttpTraceContext")
extern "js" fn ffi_trace_context_w3c(headers : @ffi.Js) -> @ffi.Js = "w3c"

///|
#module("effect/http/Mime")
extern "js" fn ffi_mime_get_type(path : @ffi.Js) -> @ffi.Js = "getType"

///|
#module("effect/http/Mime")
extern "js" fn ffi_mime_get_extension(type_ : @ffi.Js) -> @ffi.Js = "getExtension"

///|
#module("effect/http/Mime")
extern "js" fn ffi_mime_get_all_extensions(type_ : @ffi.Js) -> @ffi.Js = "getAllExtensions"

///|
#module("effect/http/Multipart")
extern "js" fn ffi_multipart_is_part(u : @ffi.Js) -> @ffi.Js = "isPart"

///|
#module("effect/http/Multipart")
extern "js" fn ffi_multipart_is_stream_part(u : @ffi.Js) -> @ffi.Js = "isStreamPart"

///|
#module("effect/http/Multipart")
extern "js" fn ffi_multipart_is_field(u : @ffi.Js) -> @ffi.Js = "isField"

///|
#module("effect/http/Multipart")
extern "js" fn ffi_multipart_is_file(u : @ffi.Js) -> @ffi.Js = "isFile"

///|
#module("effect/http/Multipart")
extern "js" fn ffi_multipart_is_persisted_file(u : @ffi.Js) -> @ffi.Js = "isPersistedFile"

///|
#module("effect/http/Multipart")
extern "js" fn ffi_multipart_is_multipart_error(u : @ffi.Js) -> @ffi.Js = "isMultipartError"

///|
#module("effect/http/Multipart")
extern "js" fn ffi_multipart_schema_persisted(schema : @ffi.Js) -> @ffi.Js = "schemaPersisted"

///|
#module("effect/http/Multipart")
extern "js" fn ffi_multipart_schema_json(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "schemaJson"

///|
#module("effect/http/Multipart")
extern "js" fn ffi_multipart_make_config(headers : @ffi.Js) -> @ffi.Js = "makeConfig"

///|
#module("effect/http/Multipart")
extern "js" fn ffi_multipart_make_channel(headers : @ffi.Js) -> @ffi.Js = "makeChannel"

///|
#module("effect/http/Multipart")
extern "js" fn ffi_multipart_collect_uint8_array(self_ : @ffi.Js) -> @ffi.Js = "collectUint8Array"

///|
#module("effect/http/Multipart")
extern "js" fn ffi_multipart_to_persisted(
  stream : @ffi.Js,
  write_file : @ffi.Js,
) -> @ffi.Js = "toPersisted"

///|
#module("effect/http/Multipart")
extern "js" fn ffi_multipart_limits_services(options : @ffi.Js) -> @ffi.Js = "limitsServices"

///|
extern "js" fn ffi_svc_max_field_size_to_string(
  self_ : @ffi.Js,
  radix : @ffi.Js,
) -> @ffi.Js =
  #| (self_, radix) => self_.toString(radix)

///|
extern "js" fn ffi_svc_max_field_size_to_locale_string(
  self_ : @ffi.Js,
  locales : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, locales, options) => self_.toLocaleString(locales, options)

///|
extern "js" fn ffi_svc_max_field_size_value_of(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.valueOf()

///|
extern "js" fn ffi_svc_field_mime_types_to_string(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.toString()

///|
extern "js" fn ffi_svc_field_mime_types_to_locale_string(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.toLocaleString()

///|
extern "js" fn ffi_svc_field_mime_types_join(
  self_ : @ffi.Js,
  separator : @ffi.Js,
) -> @ffi.Js =
  #| (self_, separator) => self_.join(separator)

///|
extern "js" fn ffi_svc_field_mime_types_slice(
  self_ : @ffi.Js,
  start : @ffi.Js,
  end : @ffi.Js,
) -> @ffi.Js =
  #| (self_, start, end) => self_.slice(start, end)

///|
extern "js" fn ffi_svc_field_mime_types_index_of(
  self_ : @ffi.Js,
  search_element : @ffi.Js,
  from_index : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchElement, fromIndex) => self_.indexOf(searchElement, fromIndex)

///|
extern "js" fn ffi_svc_field_mime_types_last_index_of(
  self_ : @ffi.Js,
  search_element : @ffi.Js,
  from_index : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchElement, fromIndex) => self_.lastIndexOf(searchElement, fromIndex)

///|
extern "js" fn ffi_svc_field_mime_types_every(
  self_ : @ffi.Js,
  predicate : @ffi.Js,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, predicate, thisArg) => self_.every(predicate, thisArg)

///|
extern "js" fn ffi_svc_field_mime_types_some(
  self_ : @ffi.Js,
  predicate : @ffi.Js,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, predicate, thisArg) => self_.some(predicate, thisArg)

///|
extern "js" fn ffi_svc_field_mime_types_for_each(
  self_ : @ffi.Js,
  callbackfn : @ffi.Js,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, callbackfn, thisArg) => self_.forEach(callbackfn, thisArg)

///|
extern "js" fn ffi_svc_field_mime_types_map(
  self_ : @ffi.Js,
  callbackfn : @ffi.Js,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, callbackfn, thisArg) => self_.map(callbackfn, thisArg)

///|
extern "js" fn ffi_svc_field_mime_types_filter(
  self_ : @ffi.Js,
  predicate : @ffi.Js,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, predicate, thisArg) => self_.filter(predicate, thisArg)

///|
extern "js" fn ffi_svc_field_mime_types_reduce(
  self_ : @ffi.Js,
  callbackfn : @ffi.Js,
) -> @ffi.Js =
  #| (self_, callbackfn) => self_.reduce(callbackfn)

///|
extern "js" fn ffi_svc_field_mime_types_reduce_right(
  self_ : @ffi.Js,
  callbackfn : @ffi.Js,
) -> @ffi.Js =
  #| (self_, callbackfn) => self_.reduceRight(callbackfn)

///|
extern "js" fn ffi_svc_field_mime_types_find(
  self_ : @ffi.Js,
  predicate : @ffi.Js,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, predicate, thisArg) => self_.find(predicate, thisArg)

///|
extern "js" fn ffi_svc_field_mime_types_find_index(
  self_ : @ffi.Js,
  predicate : @ffi.Js,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, predicate, thisArg) => self_.findIndex(predicate, thisArg)

///|
extern "js" fn ffi_svc_field_mime_types_iterator_281474976710661(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.__@iterator@281474976710661()

///|
extern "js" fn ffi_svc_field_mime_types_entries(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.entries()

///|
extern "js" fn ffi_svc_field_mime_types_keys(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.keys()

///|
extern "js" fn ffi_svc_field_mime_types_values(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.values()

///|
extern "js" fn ffi_svc_field_mime_types_includes(
  self_ : @ffi.Js,
  search_element : @ffi.Js,
  from_index : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchElement, fromIndex) => self_.includes(searchElement, fromIndex)

///|
extern "js" fn ffi_svc_field_mime_types_flat_map(
  self_ : @ffi.Js,
  callback : @ffi.Js,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, callback, thisArg) => self_.flatMap(callback, thisArg)

///|
extern "js" fn ffi_svc_field_mime_types_flat(
  self_ : @ffi.Js,
  depth : @ffi.Js,
) -> @ffi.Js =
  #| (self_, depth) => self_.flat(depth)

///|
extern "js" fn ffi_svc_field_mime_types_at(
  self_ : @ffi.Js,
  index : @ffi.Js,
) -> @ffi.Js =
  #| (self_, index) => self_.at(index)

///|
extern "js" fn ffi_svc_field_mime_types_find_last(
  self_ : @ffi.Js,
  predicate : @ffi.Js,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, predicate, thisArg) => self_.findLast(predicate, thisArg)

///|
extern "js" fn ffi_svc_field_mime_types_find_last_index(
  self_ : @ffi.Js,
  predicate : @ffi.Js,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, predicate, thisArg) => self_.findLastIndex(predicate, thisArg)

///|
extern "js" fn ffi_svc_field_mime_types_to_reversed(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.toReversed()

///|
extern "js" fn ffi_svc_field_mime_types_to_sorted(
  self_ : @ffi.Js,
  compare_fn : @ffi.Js,
) -> @ffi.Js =
  #| (self_, compareFn) => self_.toSorted(compareFn)

///|
extern "js" fn ffi_svc_field_mime_types_with_(
  self_ : @ffi.Js,
  index : @ffi.Js,
  value : @ffi.Js,
) -> @ffi.Js =
  #| (self_, index, value) => self_.with(index, value)

///|
#module("effect/http/MultipartParser")
extern "js" fn ffi_multipart_parser_make(options : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/http/MultipartParser")
extern "js" fn ffi_multipart_parser_default_is_file(info : @ffi.Js) -> @ffi.Js = "defaultIsFile"

///|
#module("effect/http/MultipartParser")
extern "js" fn ffi_multipart_parser_decode_field(
  info : @ffi.Js,
  value : @ffi.Js,
) -> @ffi.Js = "decodeField"

///|
#module("effect/http/ProblemDetails")
extern "js" fn ffi_problem_details_to_response(problem : @ffi.Js) -> @ffi.Js = "toResponse"

///|
#module("effect/http/Url")
extern "js" fn ffi_url_make(
  url : @ffi.Js,
  params : @ffi.Js,
  hash : @ffi.Js,
) -> @ffi.Js = "make"

///|
#module("effect/http/Url")
extern "js" fn ffi_url_from_string(url : @ffi.Js, base : @ffi.Js) -> @ffi.Js = "fromString"

///|
#module("effect/http/Url")
extern "js" fn ffi_url_mutate(self_ : @ffi.Js, f : @ffi.Js) -> @ffi.Js = "mutate"

///|
#module("effect/http/Url")
extern "js" fn ffi_url_set_hash(url : @ffi.Js, hash : @ffi.Js) -> @ffi.Js = "setHash"

///|
#module("effect/http/Url")
extern "js" fn ffi_url_set_host(url : @ffi.Js, host : @ffi.Js) -> @ffi.Js = "setHost"

///|
#module("effect/http/Url")
extern "js" fn ffi_url_set_hostname(
  url : @ffi.Js,
  hostname : @ffi.Js,
) -> @ffi.Js = "setHostname"

///|
#module("effect/http/Url")
extern "js" fn ffi_url_set_href(url : @ffi.Js, href : @ffi.Js) -> @ffi.Js = "setHref"

///|
#module("effect/http/Url")
extern "js" fn ffi_url_set_password(
  url : @ffi.Js,
  password : @ffi.Js,
) -> @ffi.Js = "setPassword"

///|
#module("effect/http/Url")
extern "js" fn ffi_url_set_pathname(
  url : @ffi.Js,
  pathname : @ffi.Js,
) -> @ffi.Js = "setPathname"

///|
#module("effect/http/Url")
extern "js" fn ffi_url_set_port(url : @ffi.Js, port : @ffi.Js) -> @ffi.Js = "setPort"

///|
#module("effect/http/Url")
extern "js" fn ffi_url_set_protocol(
  url : @ffi.Js,
  protocol : @ffi.Js,
) -> @ffi.Js = "setProtocol"

///|
#module("effect/http/Url")
extern "js" fn ffi_url_set_search(url : @ffi.Js, search : @ffi.Js) -> @ffi.Js = "setSearch"

///|
#module("effect/http/Url")
extern "js" fn ffi_url_set_username(
  url : @ffi.Js,
  username : @ffi.Js,
) -> @ffi.Js = "setUsername"

///|
#module("effect/http/Url")
extern "js" fn ffi_url_set_url_params(
  url : @ffi.Js,
  url_params : @ffi.Js,
) -> @ffi.Js = "setUrlParams"

///|
#module("effect/http/Url")
extern "js" fn ffi_url_params(url : @ffi.Js) -> @ffi.Js = "urlParams"

///|
#module("effect/http/Url")
extern "js" fn ffi_url_modify_url_params(url : @ffi.Js, f : @ffi.Js) -> @ffi.Js = "modifyUrlParams"

///|
#module("effect/http/UrlParams")
extern "js" fn ffi_url_params_is_url_params(u : @ffi.Js) -> @ffi.Js = "isUrlParams"

///|
#module("effect/http/UrlParams")
extern "js" fn ffi_url_params_make(params : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/http/UrlParams")
extern "js" fn ffi_url_params_equivalence(
  self_ : @ffi.Js,
  that : @ffi.Js,
) -> @ffi.Js = "Equivalence"

///|
#module("effect/http/UrlParams")
extern "js" fn ffi_url_params_transform(
  self_ : @ffi.Js,
  f : @ffi.Js,
) -> @ffi.Js = "transform"

///|
#module("effect/http/UrlParams")
extern "js" fn ffi_url_params_to_record(self_ : @ffi.Js) -> @ffi.Js = "toRecord"

///|
#module("effect/http/UrlParams")
extern "js" fn ffi_url_params_to_readonly_record(self_ : @ffi.Js) -> @ffi.Js = "toReadonlyRecord"

///|
#module("effect/http/UrlParams")
extern "js" fn ffi_url_params_redact(self_ : @ffi.Js, key : @ffi.Js) -> @ffi.Js = "redact"

///|
#module("effect/http/UrlParams")
extern "js" fn ffi_url_params_is_redacted_name(
  name : @ffi.Js,
  patterns : @ffi.Js,
) -> @ffi.Js = "isRedactedName"

///|
#module("effect/http/UrlParams")
extern "js" fn ffi_url_params_redact_url(
  url : @ffi.Js,
  redacted_names : @ffi.Js,
) -> @ffi.Js = "redactUrl"
