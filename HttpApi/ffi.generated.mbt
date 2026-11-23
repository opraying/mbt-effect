// Generated FFI declarations by scripts/gen-effect.mjs for HttpApi. Do not edit.

///|
#module("effect/http-api/HttpApi")
extern "js" fn ffi_is_http_api(u : @ffi.Js) -> @ffi.Js = "isHttpApi"

///|
#module("effect/http-api/HttpApi")
extern "js" fn ffi_reflect(self_ : @ffi.Js, options : @ffi.Js) -> @ffi.Js = "reflect"

///|
extern "js" fn ffi_svc_additional_schemas_to_string(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.toString()

///|
extern "js" fn ffi_svc_additional_schemas_to_locale_string(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.toLocaleString()

///|
extern "js" fn ffi_svc_additional_schemas_join(
  self_ : @ffi.Js,
  separator : @ffi.Js,
) -> @ffi.Js =
  #| (self_, separator) => self_.join(separator)

///|
extern "js" fn ffi_svc_additional_schemas_slice(
  self_ : @ffi.Js,
  start : @ffi.Js,
  end : @ffi.Js,
) -> @ffi.Js =
  #| (self_, start, end) => self_.slice(start, end)

///|
extern "js" fn ffi_svc_additional_schemas_index_of(
  self_ : @ffi.Js,
  search_element : @ffi.Js,
  from_index : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchElement, fromIndex) => self_.indexOf(searchElement, fromIndex)

///|
extern "js" fn ffi_svc_additional_schemas_last_index_of(
  self_ : @ffi.Js,
  search_element : @ffi.Js,
  from_index : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchElement, fromIndex) => self_.lastIndexOf(searchElement, fromIndex)

///|
extern "js" fn ffi_svc_additional_schemas_every(
  self_ : @ffi.Js,
  predicate : @ffi.Js,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, predicate, thisArg) => self_.every(predicate, thisArg)

///|
extern "js" fn ffi_svc_additional_schemas_some(
  self_ : @ffi.Js,
  predicate : @ffi.Js,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, predicate, thisArg) => self_.some(predicate, thisArg)

///|
extern "js" fn ffi_svc_additional_schemas_for_each(
  self_ : @ffi.Js,
  callbackfn : @ffi.Js,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, callbackfn, thisArg) => self_.forEach(callbackfn, thisArg)

///|
extern "js" fn ffi_svc_additional_schemas_map(
  self_ : @ffi.Js,
  callbackfn : @ffi.Js,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, callbackfn, thisArg) => self_.map(callbackfn, thisArg)

///|
extern "js" fn ffi_svc_additional_schemas_filter(
  self_ : @ffi.Js,
  predicate : @ffi.Js,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, predicate, thisArg) => self_.filter(predicate, thisArg)

///|
extern "js" fn ffi_svc_additional_schemas_reduce(
  self_ : @ffi.Js,
  callbackfn : @ffi.Js,
) -> @ffi.Js =
  #| (self_, callbackfn) => self_.reduce(callbackfn)

///|
extern "js" fn ffi_svc_additional_schemas_reduce_right(
  self_ : @ffi.Js,
  callbackfn : @ffi.Js,
) -> @ffi.Js =
  #| (self_, callbackfn) => self_.reduceRight(callbackfn)

///|
extern "js" fn ffi_svc_additional_schemas_find(
  self_ : @ffi.Js,
  predicate : @ffi.Js,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, predicate, thisArg) => self_.find(predicate, thisArg)

///|
extern "js" fn ffi_svc_additional_schemas_find_index(
  self_ : @ffi.Js,
  predicate : @ffi.Js,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, predicate, thisArg) => self_.findIndex(predicate, thisArg)

///|
extern "js" fn ffi_svc_additional_schemas_iterator_281474976710661(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.__@iterator@281474976710661()

///|
extern "js" fn ffi_svc_additional_schemas_entries(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.entries()

///|
extern "js" fn ffi_svc_additional_schemas_keys(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.keys()

///|
extern "js" fn ffi_svc_additional_schemas_values(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.values()

///|
extern "js" fn ffi_svc_additional_schemas_includes(
  self_ : @ffi.Js,
  search_element : @ffi.Js,
  from_index : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchElement, fromIndex) => self_.includes(searchElement, fromIndex)

///|
extern "js" fn ffi_svc_additional_schemas_flat_map(
  self_ : @ffi.Js,
  callback : @ffi.Js,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, callback, thisArg) => self_.flatMap(callback, thisArg)

///|
extern "js" fn ffi_svc_additional_schemas_flat(
  self_ : @ffi.Js,
  depth : @ffi.Js,
) -> @ffi.Js =
  #| (self_, depth) => self_.flat(depth)

///|
extern "js" fn ffi_svc_additional_schemas_at(
  self_ : @ffi.Js,
  index : @ffi.Js,
) -> @ffi.Js =
  #| (self_, index) => self_.at(index)

///|
extern "js" fn ffi_svc_additional_schemas_find_last(
  self_ : @ffi.Js,
  predicate : @ffi.Js,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, predicate, thisArg) => self_.findLast(predicate, thisArg)

///|
extern "js" fn ffi_svc_additional_schemas_find_last_index(
  self_ : @ffi.Js,
  predicate : @ffi.Js,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, predicate, thisArg) => self_.findLastIndex(predicate, thisArg)

///|
extern "js" fn ffi_svc_additional_schemas_to_reversed(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.toReversed()

///|
extern "js" fn ffi_svc_additional_schemas_to_sorted(
  self_ : @ffi.Js,
  compare_fn : @ffi.Js,
) -> @ffi.Js =
  #| (self_, compareFn) => self_.toSorted(compareFn)

///|
extern "js" fn ffi_svc_additional_schemas_with_(
  self_ : @ffi.Js,
  index : @ffi.Js,
  value : @ffi.Js,
) -> @ffi.Js =
  #| (self_, index, value) => self_.with(index, value)

///|
#module("effect/http-api/HttpApiBuilder")
extern "js" fn ffi_builder_handler(
  api : @ffi.Js,
  group_identifier : @ffi.Js,
  endpoint_identifier : @ffi.Js,
  f : @ffi.Js,
) -> @ffi.Js = "handler"

///|
#module("effect/http-api/HttpApiBuilder")
extern "js" fn ffi_builder_endpoint(
  api : @ffi.Js,
  group_identifier : @ffi.Js,
  endpoint_identifier : @ffi.Js,
  handler : @ffi.Js,
) -> @ffi.Js = "endpoint"

///|
#module("effect/http-api/HttpApiBuilder")
extern "js" fn ffi_builder_security_decode(self_ : @ffi.Js) -> @ffi.Js = "securityDecode"

///|
#module("effect/http-api/HttpApiBuilder")
extern "js" fn ffi_builder_security_set_cookie(
  self_ : @ffi.Js,
  value : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "securitySetCookie"

///|
#module("effect/http-api/HttpApiClient")
extern "js" fn ffi_client_is_upgraded(u : @ffi.Js) -> @ffi.Js = "isUpgraded"

///|
#module("effect/http-api/HttpApiClient")
extern "js" fn ffi_client_make_with(
  api : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "makeWith"

///|
#module("effect/http-api/HttpApiClient")
extern "js" fn ffi_client_group(api : @ffi.Js, options : @ffi.Js) -> @ffi.Js = "group"

///|
#module("effect/http-api/HttpApiClient")
extern "js" fn ffi_client_endpoint(api : @ffi.Js, options : @ffi.Js) -> @ffi.Js = "endpoint"

///|
#module("effect/http-api/HttpApiClient")
extern "js" fn ffi_client_decode_response(
  api : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "decodeResponse"

///|
#module("effect/http-api/HttpApiClient")
extern "js" fn ffi_client_url_builder(
  api : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "urlBuilder"

///|
#module("effect/http-api/HttpApiEndpoint")
extern "js" fn ffi_endpoint_is_http_api_endpoint(u : @ffi.Js) -> @ffi.Js = "isHttpApiEndpoint"

///|
#module("effect/http-api/HttpApiEndpoint")
extern "js" fn ffi_endpoint_make(method_ : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/http-api/HttpApiEndpoint")
extern "js" fn ffi_endpoint_head(
  identifier : @ffi.Js,
  path : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "head"

///|
#module("effect/http-api/HttpApiEndpoint")
extern "js" fn ffi_endpoint_options(
  identifier : @ffi.Js,
  path : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "options"

///|
#module("effect/http-api/HttpApiGroup")
extern "js" fn ffi_group_is_http_api_group(u : @ffi.Js) -> @ffi.Js = "isHttpApiGroup"

///|
#module("effect/http-api/HttpApiMiddleware")
extern "js" fn ffi_middleware_is_security(u : @ffi.Js) -> @ffi.Js = "isSecurity"

///|
#module("effect/http-api/HttpApiMiddleware")
extern "js" fn ffi_middleware_service() -> @ffi.Js = "Service"

///|
#module("effect/http-api/HttpApiMiddleware")
extern "js" fn ffi_middleware_layer_schema_error_transform(
  service : @ffi.Js,
  transform : @ffi.Js,
) -> @ffi.Js = "layerSchemaErrorTransform"

///|
#module("effect/http-api/HttpApiMiddleware")
extern "js" fn ffi_middleware_layer_problem_details(
  options : @ffi.Js,
) -> @ffi.Js = "layerProblemDetails"

///|
#module("effect/http-api/HttpApiMiddleware")
extern "js" fn ffi_middleware_layer_client(
  tag : @ffi.Js,
  service : @ffi.Js,
) -> @ffi.Js = "layerClient"

///|
#module("effect/http-api/HttpApiScalar")
extern "js" fn ffi_scalar_layer(api : @ffi.Js, options : @ffi.Js) -> @ffi.Js = "layer"

///|
#module("effect/http-api/HttpApiScalar")
extern "js" fn ffi_scalar_layer_cdn(
  api : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "layerCdn"

///|
#module("effect/http-api/HttpApiSchema")
extern "js" fn ffi_schema_status(code : @ffi.Js) -> @ffi.Js = "status"

///|
#module("effect/http-api/HttpApiSchema")
extern "js" fn ffi_schema_empty(code : @ffi.Js) -> @ffi.Js = "Empty"

///|
#module("effect/http-api/HttpApiSchema")
extern "js" fn ffi_schema_as_no_content(options : @ffi.Js) -> @ffi.Js = "asNoContent"

///|
#module("effect/http-api/HttpApiSchema")
extern "js" fn ffi_schema_as_problem(options : @ffi.Js) -> @ffi.Js = "asProblem"

///|
#module("effect/http-api/HttpApiSchema")
extern "js" fn ffi_schema_stream_sse(options : @ffi.Js) -> @ffi.Js = "StreamSse"

///|
#module("effect/http-api/HttpApiSchema")
extern "js" fn ffi_schema_stream_uint8_array(options : @ffi.Js) -> @ffi.Js = "StreamUint8Array"

///|
#module("effect/http-api/HttpApiSchema")
extern "js" fn ffi_schema_stream_ndjson(options : @ffi.Js) -> @ffi.Js = "StreamNdjson"

///|
#module("effect/http-api/HttpApiSchema")
extern "js" fn ffi_schema_upgrade(options : @ffi.Js) -> @ffi.Js = "Upgrade"

///|
#module("effect/http-api/HttpApiSchema")
extern "js" fn ffi_schema_with_headers(
  schema : @ffi.Js,
  headers : @ffi.Js,
) -> @ffi.Js = "WithHeaders"

///|
#module("effect/http-api/HttpApiSchema")
extern "js" fn ffi_schema_with_headers_2(options : @ffi.Js) -> @ffi.Js = "withHeaders"

///|
#module("effect/http-api/HttpApiSchema")
extern "js" fn ffi_schema_is_with_headers(u : @ffi.Js) -> @ffi.Js = "isWithHeaders"

///|
#module("effect/http-api/HttpApiSchema")
extern "js" fn ffi_schema_encode_to_with_headers(
  options : @ffi.Js,
  transformation : @ffi.Js,
) -> @ffi.Js = "encodeToWithHeaders"

///|
#module("effect/http-api/HttpApiSchema")
extern "js" fn ffi_schema_as_multipart(options : @ffi.Js) -> @ffi.Js = "asMultipart"

///|
#module("effect/http-api/HttpApiSchema")
extern "js" fn ffi_schema_as_multipart_stream(options : @ffi.Js) -> @ffi.Js = "asMultipartStream"

///|
#module("effect/http-api/HttpApiSchema")
extern "js" fn ffi_schema_as_json(options : @ffi.Js) -> @ffi.Js = "asJson"

///|
#module("effect/http-api/HttpApiSchema")
extern "js" fn ffi_schema_as_form_url_encoded(options : @ffi.Js) -> @ffi.Js = "asFormUrlEncoded"

///|
#module("effect/http-api/HttpApiSchema")
extern "js" fn ffi_schema_as_text(options : @ffi.Js) -> @ffi.Js = "asText"

///|
#module("effect/http-api/HttpApiSchema")
extern "js" fn ffi_schema_as_uint8_array(options : @ffi.Js) -> @ffi.Js = "asUint8Array"

///|
#module("effect/http-api/HttpApiSchema")
extern "js" fn ffi_schema_is_no_content(ast : @ffi.Js) -> @ffi.Js = "isNoContent"

///|
#module("effect/http-api/HttpApiSchema")
extern "js" fn ffi_schema_get_encode_to_with_headers_parts(
  schema : @ffi.Js,
) -> @ffi.Js = "getEncodeToWithHeadersParts"

///|
#module("effect/http-api/HttpApiSchema")
extern "js" fn ffi_schema_get_response_encoding_schema(
  schema : @ffi.Js,
) -> @ffi.Js = "getResponseEncodingSchema"

///|
#module("effect/http-api/HttpApiSecurity")
extern "js" fn ffi_security_http(options : @ffi.Js) -> @ffi.Js = "http"

///|
#module("effect/http-api/HttpApiSecurity")
extern "js" fn ffi_security_api_key(options : @ffi.Js) -> @ffi.Js = "apiKey"

///|
#module("effect/http-api/HttpApiSecurity")
extern "js" fn ffi_security_annotate_merge(
  self_ : @ffi.Js,
  annotations : @ffi.Js,
) -> @ffi.Js = "annotateMerge"

///|
#module("effect/http-api/HttpApiSecurity")
extern "js" fn ffi_security_annotate(
  self_ : @ffi.Js,
  service : @ffi.Js,
  value : @ffi.Js,
) -> @ffi.Js = "annotate"

///|
#module("effect/http-api/HttpApiSwagger")
extern "js" fn ffi_swagger_layer(api : @ffi.Js, options : @ffi.Js) -> @ffi.Js = "layer"

///|
#module("effect/http-api/HttpApiTest")
extern "js" fn ffi_test_groups(
  api : @ffi.Js,
  group_identifiers : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "groups"

///|
extern "js" fn ffi_svc_identifier_to_string(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.toString()

///|
extern "js" fn ffi_svc_identifier_char_at(
  self_ : @ffi.Js,
  pos : @ffi.Js,
) -> @ffi.Js =
  #| (self_, pos) => self_.charAt(pos)

///|
extern "js" fn ffi_svc_identifier_char_code_at(
  self_ : @ffi.Js,
  index : @ffi.Js,
) -> @ffi.Js =
  #| (self_, index) => self_.charCodeAt(index)

///|
extern "js" fn ffi_svc_identifier_index_of(
  self_ : @ffi.Js,
  search_string : @ffi.Js,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.indexOf(searchString, position)

///|
extern "js" fn ffi_svc_identifier_last_index_of(
  self_ : @ffi.Js,
  search_string : @ffi.Js,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.lastIndexOf(searchString, position)

///|
extern "js" fn ffi_svc_identifier_locale_compare(
  self_ : @ffi.Js,
  that : @ffi.Js,
) -> @ffi.Js =
  #| (self_, that) => self_.localeCompare(that)

///|
extern "js" fn ffi_svc_identifier_match_(
  self_ : @ffi.Js,
  regexp : @ffi.Js,
) -> @ffi.Js =
  #| (self_, regexp) => self_.match(regexp)

///|
extern "js" fn ffi_svc_identifier_replace(
  self_ : @ffi.Js,
  search_value : @ffi.Js,
  replace_value : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchValue, replaceValue) => self_.replace(searchValue, replaceValue)

///|
extern "js" fn ffi_svc_identifier_search(
  self_ : @ffi.Js,
  regexp : @ffi.Js,
) -> @ffi.Js =
  #| (self_, regexp) => self_.search(regexp)

///|
extern "js" fn ffi_svc_identifier_slice(
  self_ : @ffi.Js,
  start : @ffi.Js,
  end : @ffi.Js,
) -> @ffi.Js =
  #| (self_, start, end) => self_.slice(start, end)

///|
extern "js" fn ffi_svc_identifier_split(
  self_ : @ffi.Js,
  separator : @ffi.Js,
  limit : @ffi.Js,
) -> @ffi.Js =
  #| (self_, separator, limit) => self_.split(separator, limit)

///|
extern "js" fn ffi_svc_identifier_substring(
  self_ : @ffi.Js,
  start : @ffi.Js,
  end : @ffi.Js,
) -> @ffi.Js =
  #| (self_, start, end) => self_.substring(start, end)

///|
extern "js" fn ffi_svc_identifier_to_lower_case(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.toLowerCase()

///|
extern "js" fn ffi_svc_identifier_to_locale_lower_case(
  self_ : @ffi.Js,
  locales : @ffi.Js,
) -> @ffi.Js =
  #| (self_, locales) => self_.toLocaleLowerCase(locales)

///|
extern "js" fn ffi_svc_identifier_to_upper_case(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.toUpperCase()

///|
extern "js" fn ffi_svc_identifier_to_locale_upper_case(
  self_ : @ffi.Js,
  locales : @ffi.Js,
) -> @ffi.Js =
  #| (self_, locales) => self_.toLocaleUpperCase(locales)

///|
extern "js" fn ffi_svc_identifier_trim(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.trim()

///|
extern "js" fn ffi_svc_identifier_substr(
  self_ : @ffi.Js,
  from : @ffi.Js,
  length : @ffi.Js,
) -> @ffi.Js =
  #| (self_, from, length) => self_.substr(from, length)

///|
extern "js" fn ffi_svc_identifier_value_of(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.valueOf()

///|
extern "js" fn ffi_svc_identifier_code_point_at(
  self_ : @ffi.Js,
  pos : @ffi.Js,
) -> @ffi.Js =
  #| (self_, pos) => self_.codePointAt(pos)

///|
extern "js" fn ffi_svc_identifier_includes(
  self_ : @ffi.Js,
  search_string : @ffi.Js,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.includes(searchString, position)

///|
extern "js" fn ffi_svc_identifier_ends_with(
  self_ : @ffi.Js,
  search_string : @ffi.Js,
  end_position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, endPosition) => self_.endsWith(searchString, endPosition)

///|
extern "js" fn ffi_svc_identifier_normalize(
  self_ : @ffi.Js,
  form : @ffi.Js,
) -> @ffi.Js =
  #| (self_, form) => self_.normalize(form)

///|
extern "js" fn ffi_svc_identifier_repeat(
  self_ : @ffi.Js,
  count : @ffi.Js,
) -> @ffi.Js =
  #| (self_, count) => self_.repeat(count)

///|
extern "js" fn ffi_svc_identifier_starts_with(
  self_ : @ffi.Js,
  search_string : @ffi.Js,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.startsWith(searchString, position)

///|
extern "js" fn ffi_svc_identifier_anchor(
  self_ : @ffi.Js,
  name : @ffi.Js,
) -> @ffi.Js =
  #| (self_, name) => self_.anchor(name)

///|
extern "js" fn ffi_svc_identifier_big(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.big()

///|
extern "js" fn ffi_svc_identifier_blink(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.blink()

///|
extern "js" fn ffi_svc_identifier_bold(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.bold()

///|
extern "js" fn ffi_svc_identifier_fixed(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.fixed()

///|
extern "js" fn ffi_svc_identifier_fontcolor(
  self_ : @ffi.Js,
  color : @ffi.Js,
) -> @ffi.Js =
  #| (self_, color) => self_.fontcolor(color)

///|
extern "js" fn ffi_svc_identifier_fontsize(
  self_ : @ffi.Js,
  size : @ffi.Js,
) -> @ffi.Js =
  #| (self_, size) => self_.fontsize(size)

///|
extern "js" fn ffi_svc_identifier_italics(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.italics()

///|
extern "js" fn ffi_svc_identifier_link(
  self_ : @ffi.Js,
  url : @ffi.Js,
) -> @ffi.Js =
  #| (self_, url) => self_.link(url)

///|
extern "js" fn ffi_svc_identifier_small(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.small()

///|
extern "js" fn ffi_svc_identifier_strike(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.strike()

///|
extern "js" fn ffi_svc_identifier_sub(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.sub()

///|
extern "js" fn ffi_svc_identifier_sup(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.sup()

///|
extern "js" fn ffi_svc_identifier_iterator_281474976710661(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.__@iterator@281474976710661()

///|
extern "js" fn ffi_svc_identifier_pad_start(
  self_ : @ffi.Js,
  target_length : @ffi.Js,
  pad_string : @ffi.Js,
) -> @ffi.Js =
  #| (self_, targetLength, padString) => self_.padStart(targetLength, padString)

///|
extern "js" fn ffi_svc_identifier_pad_end(
  self_ : @ffi.Js,
  target_length : @ffi.Js,
  pad_string : @ffi.Js,
) -> @ffi.Js =
  #| (self_, targetLength, padString) => self_.padEnd(targetLength, padString)

///|
extern "js" fn ffi_svc_identifier_trim_end(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.trimEnd()

///|
extern "js" fn ffi_svc_identifier_trim_start(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.trimStart()

///|
extern "js" fn ffi_svc_identifier_trim_left(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.trimLeft()

///|
extern "js" fn ffi_svc_identifier_trim_right(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.trimRight()

///|
extern "js" fn ffi_svc_identifier_match_all(
  self_ : @ffi.Js,
  regexp : @ffi.Js,
) -> @ffi.Js =
  #| (self_, regexp) => self_.matchAll(regexp)

///|
extern "js" fn ffi_svc_identifier_replace_all(
  self_ : @ffi.Js,
  search_value : @ffi.Js,
  replace_value : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchValue, replaceValue) => self_.replaceAll(searchValue, replaceValue)

///|
extern "js" fn ffi_svc_identifier_at(
  self_ : @ffi.Js,
  index : @ffi.Js,
) -> @ffi.Js =
  #| (self_, index) => self_.at(index)

///|
extern "js" fn ffi_svc_identifier_is_well_formed(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.isWellFormed()

///|
extern "js" fn ffi_svc_identifier_to_well_formed(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.toWellFormed()

///|
extern "js" fn ffi_svc_title_to_string(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.toString()

///|
extern "js" fn ffi_svc_title_char_at(self_ : @ffi.Js, pos : @ffi.Js) -> @ffi.Js =
  #| (self_, pos) => self_.charAt(pos)

///|
extern "js" fn ffi_svc_title_char_code_at(
  self_ : @ffi.Js,
  index : @ffi.Js,
) -> @ffi.Js =
  #| (self_, index) => self_.charCodeAt(index)

///|
extern "js" fn ffi_svc_title_index_of(
  self_ : @ffi.Js,
  search_string : @ffi.Js,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.indexOf(searchString, position)

///|
extern "js" fn ffi_svc_title_last_index_of(
  self_ : @ffi.Js,
  search_string : @ffi.Js,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.lastIndexOf(searchString, position)

///|
extern "js" fn ffi_svc_title_locale_compare(
  self_ : @ffi.Js,
  that : @ffi.Js,
) -> @ffi.Js =
  #| (self_, that) => self_.localeCompare(that)

///|
extern "js" fn ffi_svc_title_match_(
  self_ : @ffi.Js,
  regexp : @ffi.Js,
) -> @ffi.Js =
  #| (self_, regexp) => self_.match(regexp)

///|
extern "js" fn ffi_svc_title_replace(
  self_ : @ffi.Js,
  search_value : @ffi.Js,
  replace_value : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchValue, replaceValue) => self_.replace(searchValue, replaceValue)

///|
extern "js" fn ffi_svc_title_search(
  self_ : @ffi.Js,
  regexp : @ffi.Js,
) -> @ffi.Js =
  #| (self_, regexp) => self_.search(regexp)

///|
extern "js" fn ffi_svc_title_slice(
  self_ : @ffi.Js,
  start : @ffi.Js,
  end : @ffi.Js,
) -> @ffi.Js =
  #| (self_, start, end) => self_.slice(start, end)

///|
extern "js" fn ffi_svc_title_split(
  self_ : @ffi.Js,
  separator : @ffi.Js,
  limit : @ffi.Js,
) -> @ffi.Js =
  #| (self_, separator, limit) => self_.split(separator, limit)

///|
extern "js" fn ffi_svc_title_substring(
  self_ : @ffi.Js,
  start : @ffi.Js,
  end : @ffi.Js,
) -> @ffi.Js =
  #| (self_, start, end) => self_.substring(start, end)

///|
extern "js" fn ffi_svc_title_to_lower_case(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.toLowerCase()

///|
extern "js" fn ffi_svc_title_to_locale_lower_case(
  self_ : @ffi.Js,
  locales : @ffi.Js,
) -> @ffi.Js =
  #| (self_, locales) => self_.toLocaleLowerCase(locales)

///|
extern "js" fn ffi_svc_title_to_upper_case(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.toUpperCase()

///|
extern "js" fn ffi_svc_title_to_locale_upper_case(
  self_ : @ffi.Js,
  locales : @ffi.Js,
) -> @ffi.Js =
  #| (self_, locales) => self_.toLocaleUpperCase(locales)

///|
extern "js" fn ffi_svc_title_trim(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.trim()

///|
extern "js" fn ffi_svc_title_substr(
  self_ : @ffi.Js,
  from : @ffi.Js,
  length : @ffi.Js,
) -> @ffi.Js =
  #| (self_, from, length) => self_.substr(from, length)

///|
extern "js" fn ffi_svc_title_value_of(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.valueOf()

///|
extern "js" fn ffi_svc_title_code_point_at(
  self_ : @ffi.Js,
  pos : @ffi.Js,
) -> @ffi.Js =
  #| (self_, pos) => self_.codePointAt(pos)

///|
extern "js" fn ffi_svc_title_includes(
  self_ : @ffi.Js,
  search_string : @ffi.Js,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.includes(searchString, position)

///|
extern "js" fn ffi_svc_title_ends_with(
  self_ : @ffi.Js,
  search_string : @ffi.Js,
  end_position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, endPosition) => self_.endsWith(searchString, endPosition)

///|
extern "js" fn ffi_svc_title_normalize(
  self_ : @ffi.Js,
  form : @ffi.Js,
) -> @ffi.Js =
  #| (self_, form) => self_.normalize(form)

///|
extern "js" fn ffi_svc_title_repeat(
  self_ : @ffi.Js,
  count : @ffi.Js,
) -> @ffi.Js =
  #| (self_, count) => self_.repeat(count)

///|
extern "js" fn ffi_svc_title_starts_with(
  self_ : @ffi.Js,
  search_string : @ffi.Js,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.startsWith(searchString, position)

///|
extern "js" fn ffi_svc_title_anchor(self_ : @ffi.Js, name : @ffi.Js) -> @ffi.Js =
  #| (self_, name) => self_.anchor(name)

///|
extern "js" fn ffi_svc_title_big(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.big()

///|
extern "js" fn ffi_svc_title_blink(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.blink()

///|
extern "js" fn ffi_svc_title_bold(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.bold()

///|
extern "js" fn ffi_svc_title_fixed(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.fixed()

///|
extern "js" fn ffi_svc_title_fontcolor(
  self_ : @ffi.Js,
  color : @ffi.Js,
) -> @ffi.Js =
  #| (self_, color) => self_.fontcolor(color)

///|
extern "js" fn ffi_svc_title_fontsize(
  self_ : @ffi.Js,
  size : @ffi.Js,
) -> @ffi.Js =
  #| (self_, size) => self_.fontsize(size)

///|
extern "js" fn ffi_svc_title_italics(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.italics()

///|
extern "js" fn ffi_svc_title_link(self_ : @ffi.Js, url : @ffi.Js) -> @ffi.Js =
  #| (self_, url) => self_.link(url)

///|
extern "js" fn ffi_svc_title_small(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.small()

///|
extern "js" fn ffi_svc_title_strike(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.strike()

///|
extern "js" fn ffi_svc_title_sub(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.sub()

///|
extern "js" fn ffi_svc_title_sup(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.sup()

///|
extern "js" fn ffi_svc_title_iterator_281474976710661(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.__@iterator@281474976710661()

///|
extern "js" fn ffi_svc_title_pad_start(
  self_ : @ffi.Js,
  target_length : @ffi.Js,
  pad_string : @ffi.Js,
) -> @ffi.Js =
  #| (self_, targetLength, padString) => self_.padStart(targetLength, padString)

///|
extern "js" fn ffi_svc_title_pad_end(
  self_ : @ffi.Js,
  target_length : @ffi.Js,
  pad_string : @ffi.Js,
) -> @ffi.Js =
  #| (self_, targetLength, padString) => self_.padEnd(targetLength, padString)

///|
extern "js" fn ffi_svc_title_trim_end(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.trimEnd()

///|
extern "js" fn ffi_svc_title_trim_start(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.trimStart()

///|
extern "js" fn ffi_svc_title_trim_left(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.trimLeft()

///|
extern "js" fn ffi_svc_title_trim_right(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.trimRight()

///|
extern "js" fn ffi_svc_title_match_all(
  self_ : @ffi.Js,
  regexp : @ffi.Js,
) -> @ffi.Js =
  #| (self_, regexp) => self_.matchAll(regexp)

///|
extern "js" fn ffi_svc_title_replace_all(
  self_ : @ffi.Js,
  search_value : @ffi.Js,
  replace_value : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchValue, replaceValue) => self_.replaceAll(searchValue, replaceValue)

///|
extern "js" fn ffi_svc_title_at(self_ : @ffi.Js, index : @ffi.Js) -> @ffi.Js =
  #| (self_, index) => self_.at(index)

///|
extern "js" fn ffi_svc_title_is_well_formed(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.isWellFormed()

///|
extern "js" fn ffi_svc_title_to_well_formed(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.toWellFormed()

///|
extern "js" fn ffi_svc_version_to_string(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.toString()

///|
extern "js" fn ffi_svc_version_char_at(
  self_ : @ffi.Js,
  pos : @ffi.Js,
) -> @ffi.Js =
  #| (self_, pos) => self_.charAt(pos)

///|
extern "js" fn ffi_svc_version_char_code_at(
  self_ : @ffi.Js,
  index : @ffi.Js,
) -> @ffi.Js =
  #| (self_, index) => self_.charCodeAt(index)

///|
extern "js" fn ffi_svc_version_index_of(
  self_ : @ffi.Js,
  search_string : @ffi.Js,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.indexOf(searchString, position)

///|
extern "js" fn ffi_svc_version_last_index_of(
  self_ : @ffi.Js,
  search_string : @ffi.Js,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.lastIndexOf(searchString, position)

///|
extern "js" fn ffi_svc_version_locale_compare(
  self_ : @ffi.Js,
  that : @ffi.Js,
) -> @ffi.Js =
  #| (self_, that) => self_.localeCompare(that)

///|
extern "js" fn ffi_svc_version_match_(
  self_ : @ffi.Js,
  regexp : @ffi.Js,
) -> @ffi.Js =
  #| (self_, regexp) => self_.match(regexp)

///|
extern "js" fn ffi_svc_version_replace(
  self_ : @ffi.Js,
  search_value : @ffi.Js,
  replace_value : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchValue, replaceValue) => self_.replace(searchValue, replaceValue)

///|
extern "js" fn ffi_svc_version_search(
  self_ : @ffi.Js,
  regexp : @ffi.Js,
) -> @ffi.Js =
  #| (self_, regexp) => self_.search(regexp)

///|
extern "js" fn ffi_svc_version_slice(
  self_ : @ffi.Js,
  start : @ffi.Js,
  end : @ffi.Js,
) -> @ffi.Js =
  #| (self_, start, end) => self_.slice(start, end)

///|
extern "js" fn ffi_svc_version_split(
  self_ : @ffi.Js,
  separator : @ffi.Js,
  limit : @ffi.Js,
) -> @ffi.Js =
  #| (self_, separator, limit) => self_.split(separator, limit)

///|
extern "js" fn ffi_svc_version_substring(
  self_ : @ffi.Js,
  start : @ffi.Js,
  end : @ffi.Js,
) -> @ffi.Js =
  #| (self_, start, end) => self_.substring(start, end)

///|
extern "js" fn ffi_svc_version_to_lower_case(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.toLowerCase()

///|
extern "js" fn ffi_svc_version_to_locale_lower_case(
  self_ : @ffi.Js,
  locales : @ffi.Js,
) -> @ffi.Js =
  #| (self_, locales) => self_.toLocaleLowerCase(locales)

///|
extern "js" fn ffi_svc_version_to_upper_case(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.toUpperCase()

///|
extern "js" fn ffi_svc_version_to_locale_upper_case(
  self_ : @ffi.Js,
  locales : @ffi.Js,
) -> @ffi.Js =
  #| (self_, locales) => self_.toLocaleUpperCase(locales)

///|
extern "js" fn ffi_svc_version_trim(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.trim()

///|
extern "js" fn ffi_svc_version_substr(
  self_ : @ffi.Js,
  from : @ffi.Js,
  length : @ffi.Js,
) -> @ffi.Js =
  #| (self_, from, length) => self_.substr(from, length)

///|
extern "js" fn ffi_svc_version_value_of(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.valueOf()

///|
extern "js" fn ffi_svc_version_code_point_at(
  self_ : @ffi.Js,
  pos : @ffi.Js,
) -> @ffi.Js =
  #| (self_, pos) => self_.codePointAt(pos)

///|
extern "js" fn ffi_svc_version_includes(
  self_ : @ffi.Js,
  search_string : @ffi.Js,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.includes(searchString, position)

///|
extern "js" fn ffi_svc_version_ends_with(
  self_ : @ffi.Js,
  search_string : @ffi.Js,
  end_position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, endPosition) => self_.endsWith(searchString, endPosition)

///|
extern "js" fn ffi_svc_version_normalize(
  self_ : @ffi.Js,
  form : @ffi.Js,
) -> @ffi.Js =
  #| (self_, form) => self_.normalize(form)

///|
extern "js" fn ffi_svc_version_repeat(
  self_ : @ffi.Js,
  count : @ffi.Js,
) -> @ffi.Js =
  #| (self_, count) => self_.repeat(count)

///|
extern "js" fn ffi_svc_version_starts_with(
  self_ : @ffi.Js,
  search_string : @ffi.Js,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.startsWith(searchString, position)

///|
extern "js" fn ffi_svc_version_anchor(
  self_ : @ffi.Js,
  name : @ffi.Js,
) -> @ffi.Js =
  #| (self_, name) => self_.anchor(name)

///|
extern "js" fn ffi_svc_version_big(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.big()

///|
extern "js" fn ffi_svc_version_blink(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.blink()

///|
extern "js" fn ffi_svc_version_bold(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.bold()

///|
extern "js" fn ffi_svc_version_fixed(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.fixed()

///|
extern "js" fn ffi_svc_version_fontcolor(
  self_ : @ffi.Js,
  color : @ffi.Js,
) -> @ffi.Js =
  #| (self_, color) => self_.fontcolor(color)

///|
extern "js" fn ffi_svc_version_fontsize(
  self_ : @ffi.Js,
  size : @ffi.Js,
) -> @ffi.Js =
  #| (self_, size) => self_.fontsize(size)

///|
extern "js" fn ffi_svc_version_italics(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.italics()

///|
extern "js" fn ffi_svc_version_link(self_ : @ffi.Js, url : @ffi.Js) -> @ffi.Js =
  #| (self_, url) => self_.link(url)

///|
extern "js" fn ffi_svc_version_small(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.small()

///|
extern "js" fn ffi_svc_version_strike(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.strike()

///|
extern "js" fn ffi_svc_version_sub(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.sub()

///|
extern "js" fn ffi_svc_version_sup(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.sup()

///|
extern "js" fn ffi_svc_version_iterator_281474976710661(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.__@iterator@281474976710661()

///|
extern "js" fn ffi_svc_version_pad_start(
  self_ : @ffi.Js,
  target_length : @ffi.Js,
  pad_string : @ffi.Js,
) -> @ffi.Js =
  #| (self_, targetLength, padString) => self_.padStart(targetLength, padString)

///|
extern "js" fn ffi_svc_version_pad_end(
  self_ : @ffi.Js,
  target_length : @ffi.Js,
  pad_string : @ffi.Js,
) -> @ffi.Js =
  #| (self_, targetLength, padString) => self_.padEnd(targetLength, padString)

///|
extern "js" fn ffi_svc_version_trim_end(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.trimEnd()

///|
extern "js" fn ffi_svc_version_trim_start(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.trimStart()

///|
extern "js" fn ffi_svc_version_trim_left(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.trimLeft()

///|
extern "js" fn ffi_svc_version_trim_right(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.trimRight()

///|
extern "js" fn ffi_svc_version_match_all(
  self_ : @ffi.Js,
  regexp : @ffi.Js,
) -> @ffi.Js =
  #| (self_, regexp) => self_.matchAll(regexp)

///|
extern "js" fn ffi_svc_version_replace_all(
  self_ : @ffi.Js,
  search_value : @ffi.Js,
  replace_value : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchValue, replaceValue) => self_.replaceAll(searchValue, replaceValue)

///|
extern "js" fn ffi_svc_version_at(self_ : @ffi.Js, index : @ffi.Js) -> @ffi.Js =
  #| (self_, index) => self_.at(index)

///|
extern "js" fn ffi_svc_version_is_well_formed(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.isWellFormed()

///|
extern "js" fn ffi_svc_version_to_well_formed(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.toWellFormed()

///|
extern "js" fn ffi_svc_description_to_string(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.toString()

///|
extern "js" fn ffi_svc_description_char_at(
  self_ : @ffi.Js,
  pos : @ffi.Js,
) -> @ffi.Js =
  #| (self_, pos) => self_.charAt(pos)

///|
extern "js" fn ffi_svc_description_char_code_at(
  self_ : @ffi.Js,
  index : @ffi.Js,
) -> @ffi.Js =
  #| (self_, index) => self_.charCodeAt(index)

///|
extern "js" fn ffi_svc_description_index_of(
  self_ : @ffi.Js,
  search_string : @ffi.Js,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.indexOf(searchString, position)

///|
extern "js" fn ffi_svc_description_last_index_of(
  self_ : @ffi.Js,
  search_string : @ffi.Js,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.lastIndexOf(searchString, position)

///|
extern "js" fn ffi_svc_description_locale_compare(
  self_ : @ffi.Js,
  that : @ffi.Js,
) -> @ffi.Js =
  #| (self_, that) => self_.localeCompare(that)

///|
extern "js" fn ffi_svc_description_match_(
  self_ : @ffi.Js,
  regexp : @ffi.Js,
) -> @ffi.Js =
  #| (self_, regexp) => self_.match(regexp)

///|
extern "js" fn ffi_svc_description_replace(
  self_ : @ffi.Js,
  search_value : @ffi.Js,
  replace_value : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchValue, replaceValue) => self_.replace(searchValue, replaceValue)

///|
extern "js" fn ffi_svc_description_search(
  self_ : @ffi.Js,
  regexp : @ffi.Js,
) -> @ffi.Js =
  #| (self_, regexp) => self_.search(regexp)

///|
extern "js" fn ffi_svc_description_slice(
  self_ : @ffi.Js,
  start : @ffi.Js,
  end : @ffi.Js,
) -> @ffi.Js =
  #| (self_, start, end) => self_.slice(start, end)

///|
extern "js" fn ffi_svc_description_split(
  self_ : @ffi.Js,
  separator : @ffi.Js,
  limit : @ffi.Js,
) -> @ffi.Js =
  #| (self_, separator, limit) => self_.split(separator, limit)

///|
extern "js" fn ffi_svc_description_substring(
  self_ : @ffi.Js,
  start : @ffi.Js,
  end : @ffi.Js,
) -> @ffi.Js =
  #| (self_, start, end) => self_.substring(start, end)

///|
extern "js" fn ffi_svc_description_to_lower_case(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.toLowerCase()

///|
extern "js" fn ffi_svc_description_to_locale_lower_case(
  self_ : @ffi.Js,
  locales : @ffi.Js,
) -> @ffi.Js =
  #| (self_, locales) => self_.toLocaleLowerCase(locales)

///|
extern "js" fn ffi_svc_description_to_upper_case(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.toUpperCase()

///|
extern "js" fn ffi_svc_description_to_locale_upper_case(
  self_ : @ffi.Js,
  locales : @ffi.Js,
) -> @ffi.Js =
  #| (self_, locales) => self_.toLocaleUpperCase(locales)

///|
extern "js" fn ffi_svc_description_trim(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.trim()

///|
extern "js" fn ffi_svc_description_substr(
  self_ : @ffi.Js,
  from : @ffi.Js,
  length : @ffi.Js,
) -> @ffi.Js =
  #| (self_, from, length) => self_.substr(from, length)

///|
extern "js" fn ffi_svc_description_value_of(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.valueOf()

///|
extern "js" fn ffi_svc_description_code_point_at(
  self_ : @ffi.Js,
  pos : @ffi.Js,
) -> @ffi.Js =
  #| (self_, pos) => self_.codePointAt(pos)

///|
extern "js" fn ffi_svc_description_includes(
  self_ : @ffi.Js,
  search_string : @ffi.Js,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.includes(searchString, position)

///|
extern "js" fn ffi_svc_description_ends_with(
  self_ : @ffi.Js,
  search_string : @ffi.Js,
  end_position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, endPosition) => self_.endsWith(searchString, endPosition)

///|
extern "js" fn ffi_svc_description_normalize(
  self_ : @ffi.Js,
  form : @ffi.Js,
) -> @ffi.Js =
  #| (self_, form) => self_.normalize(form)

///|
extern "js" fn ffi_svc_description_repeat(
  self_ : @ffi.Js,
  count : @ffi.Js,
) -> @ffi.Js =
  #| (self_, count) => self_.repeat(count)

///|
extern "js" fn ffi_svc_description_starts_with(
  self_ : @ffi.Js,
  search_string : @ffi.Js,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.startsWith(searchString, position)

///|
extern "js" fn ffi_svc_description_anchor(
  self_ : @ffi.Js,
  name : @ffi.Js,
) -> @ffi.Js =
  #| (self_, name) => self_.anchor(name)

///|
extern "js" fn ffi_svc_description_big(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.big()

///|
extern "js" fn ffi_svc_description_blink(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.blink()

///|
extern "js" fn ffi_svc_description_bold(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.bold()

///|
extern "js" fn ffi_svc_description_fixed(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.fixed()

///|
extern "js" fn ffi_svc_description_fontcolor(
  self_ : @ffi.Js,
  color : @ffi.Js,
) -> @ffi.Js =
  #| (self_, color) => self_.fontcolor(color)

///|
extern "js" fn ffi_svc_description_fontsize(
  self_ : @ffi.Js,
  size : @ffi.Js,
) -> @ffi.Js =
  #| (self_, size) => self_.fontsize(size)

///|
extern "js" fn ffi_svc_description_italics(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.italics()

///|
extern "js" fn ffi_svc_description_link(
  self_ : @ffi.Js,
  url : @ffi.Js,
) -> @ffi.Js =
  #| (self_, url) => self_.link(url)

///|
extern "js" fn ffi_svc_description_small(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.small()

///|
extern "js" fn ffi_svc_description_strike(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.strike()

///|
extern "js" fn ffi_svc_description_sub(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.sub()

///|
extern "js" fn ffi_svc_description_sup(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.sup()

///|
extern "js" fn ffi_svc_description_iterator_281474976710661(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.__@iterator@281474976710661()

///|
extern "js" fn ffi_svc_description_pad_start(
  self_ : @ffi.Js,
  target_length : @ffi.Js,
  pad_string : @ffi.Js,
) -> @ffi.Js =
  #| (self_, targetLength, padString) => self_.padStart(targetLength, padString)

///|
extern "js" fn ffi_svc_description_pad_end(
  self_ : @ffi.Js,
  target_length : @ffi.Js,
  pad_string : @ffi.Js,
) -> @ffi.Js =
  #| (self_, targetLength, padString) => self_.padEnd(targetLength, padString)

///|
extern "js" fn ffi_svc_description_trim_end(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.trimEnd()

///|
extern "js" fn ffi_svc_description_trim_start(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.trimStart()

///|
extern "js" fn ffi_svc_description_trim_left(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.trimLeft()

///|
extern "js" fn ffi_svc_description_trim_right(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.trimRight()

///|
extern "js" fn ffi_svc_description_match_all(
  self_ : @ffi.Js,
  regexp : @ffi.Js,
) -> @ffi.Js =
  #| (self_, regexp) => self_.matchAll(regexp)

///|
extern "js" fn ffi_svc_description_replace_all(
  self_ : @ffi.Js,
  search_value : @ffi.Js,
  replace_value : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchValue, replaceValue) => self_.replaceAll(searchValue, replaceValue)

///|
extern "js" fn ffi_svc_description_at(
  self_ : @ffi.Js,
  index : @ffi.Js,
) -> @ffi.Js =
  #| (self_, index) => self_.at(index)

///|
extern "js" fn ffi_svc_description_is_well_formed(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.isWellFormed()

///|
extern "js" fn ffi_svc_description_to_well_formed(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.toWellFormed()

///|
extern "js" fn ffi_svc_servers_to_string(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.toString()

///|
extern "js" fn ffi_svc_servers_to_locale_string(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.toLocaleString()

///|
extern "js" fn ffi_svc_servers_join(
  self_ : @ffi.Js,
  separator : @ffi.Js,
) -> @ffi.Js =
  #| (self_, separator) => self_.join(separator)

///|
extern "js" fn ffi_svc_servers_slice(
  self_ : @ffi.Js,
  start : @ffi.Js,
  end : @ffi.Js,
) -> @ffi.Js =
  #| (self_, start, end) => self_.slice(start, end)

///|
extern "js" fn ffi_svc_servers_index_of(
  self_ : @ffi.Js,
  search_element : @ffi.Js,
  from_index : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchElement, fromIndex) => self_.indexOf(searchElement, fromIndex)

///|
extern "js" fn ffi_svc_servers_last_index_of(
  self_ : @ffi.Js,
  search_element : @ffi.Js,
  from_index : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchElement, fromIndex) => self_.lastIndexOf(searchElement, fromIndex)

///|
extern "js" fn ffi_svc_servers_every(
  self_ : @ffi.Js,
  predicate : @ffi.Js,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, predicate, thisArg) => self_.every(predicate, thisArg)

///|
extern "js" fn ffi_svc_servers_some(
  self_ : @ffi.Js,
  predicate : @ffi.Js,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, predicate, thisArg) => self_.some(predicate, thisArg)

///|
extern "js" fn ffi_svc_servers_for_each(
  self_ : @ffi.Js,
  callbackfn : @ffi.Js,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, callbackfn, thisArg) => self_.forEach(callbackfn, thisArg)

///|
extern "js" fn ffi_svc_servers_map(
  self_ : @ffi.Js,
  callbackfn : @ffi.Js,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, callbackfn, thisArg) => self_.map(callbackfn, thisArg)

///|
extern "js" fn ffi_svc_servers_filter(
  self_ : @ffi.Js,
  predicate : @ffi.Js,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, predicate, thisArg) => self_.filter(predicate, thisArg)

///|
extern "js" fn ffi_svc_servers_reduce(
  self_ : @ffi.Js,
  callbackfn : @ffi.Js,
) -> @ffi.Js =
  #| (self_, callbackfn) => self_.reduce(callbackfn)

///|
extern "js" fn ffi_svc_servers_reduce_right(
  self_ : @ffi.Js,
  callbackfn : @ffi.Js,
) -> @ffi.Js =
  #| (self_, callbackfn) => self_.reduceRight(callbackfn)

///|
extern "js" fn ffi_svc_servers_find(
  self_ : @ffi.Js,
  predicate : @ffi.Js,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, predicate, thisArg) => self_.find(predicate, thisArg)

///|
extern "js" fn ffi_svc_servers_find_index(
  self_ : @ffi.Js,
  predicate : @ffi.Js,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, predicate, thisArg) => self_.findIndex(predicate, thisArg)

///|
extern "js" fn ffi_svc_servers_iterator_281474976710661(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.__@iterator@281474976710661()

///|
extern "js" fn ffi_svc_servers_entries(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.entries()

///|
extern "js" fn ffi_svc_servers_keys(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.keys()

///|
extern "js" fn ffi_svc_servers_values(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.values()

///|
extern "js" fn ffi_svc_servers_includes(
  self_ : @ffi.Js,
  search_element : @ffi.Js,
  from_index : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchElement, fromIndex) => self_.includes(searchElement, fromIndex)

///|
extern "js" fn ffi_svc_servers_flat_map(
  self_ : @ffi.Js,
  callback : @ffi.Js,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, callback, thisArg) => self_.flatMap(callback, thisArg)

///|
extern "js" fn ffi_svc_servers_flat(
  self_ : @ffi.Js,
  depth : @ffi.Js,
) -> @ffi.Js =
  #| (self_, depth) => self_.flat(depth)

///|
extern "js" fn ffi_svc_servers_at(self_ : @ffi.Js, index : @ffi.Js) -> @ffi.Js =
  #| (self_, index) => self_.at(index)

///|
extern "js" fn ffi_svc_servers_find_last(
  self_ : @ffi.Js,
  predicate : @ffi.Js,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, predicate, thisArg) => self_.findLast(predicate, thisArg)

///|
extern "js" fn ffi_svc_servers_find_last_index(
  self_ : @ffi.Js,
  predicate : @ffi.Js,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, predicate, thisArg) => self_.findLastIndex(predicate, thisArg)

///|
extern "js" fn ffi_svc_servers_to_reversed(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.toReversed()

///|
extern "js" fn ffi_svc_servers_to_sorted(
  self_ : @ffi.Js,
  compare_fn : @ffi.Js,
) -> @ffi.Js =
  #| (self_, compareFn) => self_.toSorted(compareFn)

///|
extern "js" fn ffi_svc_servers_with_(
  self_ : @ffi.Js,
  index : @ffi.Js,
  value : @ffi.Js,
) -> @ffi.Js =
  #| (self_, index, value) => self_.with(index, value)

///|
extern "js" fn ffi_svc_format_to_string(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.toString()

///|
extern "js" fn ffi_svc_format_char_at(
  self_ : @ffi.Js,
  pos : @ffi.Js,
) -> @ffi.Js =
  #| (self_, pos) => self_.charAt(pos)

///|
extern "js" fn ffi_svc_format_char_code_at(
  self_ : @ffi.Js,
  index : @ffi.Js,
) -> @ffi.Js =
  #| (self_, index) => self_.charCodeAt(index)

///|
extern "js" fn ffi_svc_format_index_of(
  self_ : @ffi.Js,
  search_string : @ffi.Js,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.indexOf(searchString, position)

///|
extern "js" fn ffi_svc_format_last_index_of(
  self_ : @ffi.Js,
  search_string : @ffi.Js,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.lastIndexOf(searchString, position)

///|
extern "js" fn ffi_svc_format_locale_compare(
  self_ : @ffi.Js,
  that : @ffi.Js,
) -> @ffi.Js =
  #| (self_, that) => self_.localeCompare(that)

///|
extern "js" fn ffi_svc_format_match_(
  self_ : @ffi.Js,
  regexp : @ffi.Js,
) -> @ffi.Js =
  #| (self_, regexp) => self_.match(regexp)

///|
extern "js" fn ffi_svc_format_replace(
  self_ : @ffi.Js,
  search_value : @ffi.Js,
  replace_value : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchValue, replaceValue) => self_.replace(searchValue, replaceValue)

///|
extern "js" fn ffi_svc_format_search(
  self_ : @ffi.Js,
  regexp : @ffi.Js,
) -> @ffi.Js =
  #| (self_, regexp) => self_.search(regexp)

///|
extern "js" fn ffi_svc_format_slice(
  self_ : @ffi.Js,
  start : @ffi.Js,
  end : @ffi.Js,
) -> @ffi.Js =
  #| (self_, start, end) => self_.slice(start, end)

///|
extern "js" fn ffi_svc_format_split(
  self_ : @ffi.Js,
  separator : @ffi.Js,
  limit : @ffi.Js,
) -> @ffi.Js =
  #| (self_, separator, limit) => self_.split(separator, limit)

///|
extern "js" fn ffi_svc_format_substring(
  self_ : @ffi.Js,
  start : @ffi.Js,
  end : @ffi.Js,
) -> @ffi.Js =
  #| (self_, start, end) => self_.substring(start, end)

///|
extern "js" fn ffi_svc_format_to_lower_case(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.toLowerCase()

///|
extern "js" fn ffi_svc_format_to_locale_lower_case(
  self_ : @ffi.Js,
  locales : @ffi.Js,
) -> @ffi.Js =
  #| (self_, locales) => self_.toLocaleLowerCase(locales)

///|
extern "js" fn ffi_svc_format_to_upper_case(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.toUpperCase()

///|
extern "js" fn ffi_svc_format_to_locale_upper_case(
  self_ : @ffi.Js,
  locales : @ffi.Js,
) -> @ffi.Js =
  #| (self_, locales) => self_.toLocaleUpperCase(locales)

///|
extern "js" fn ffi_svc_format_trim(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.trim()

///|
extern "js" fn ffi_svc_format_substr(
  self_ : @ffi.Js,
  from : @ffi.Js,
  length : @ffi.Js,
) -> @ffi.Js =
  #| (self_, from, length) => self_.substr(from, length)

///|
extern "js" fn ffi_svc_format_value_of(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.valueOf()

///|
extern "js" fn ffi_svc_format_code_point_at(
  self_ : @ffi.Js,
  pos : @ffi.Js,
) -> @ffi.Js =
  #| (self_, pos) => self_.codePointAt(pos)

///|
extern "js" fn ffi_svc_format_includes(
  self_ : @ffi.Js,
  search_string : @ffi.Js,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.includes(searchString, position)

///|
extern "js" fn ffi_svc_format_ends_with(
  self_ : @ffi.Js,
  search_string : @ffi.Js,
  end_position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, endPosition) => self_.endsWith(searchString, endPosition)

///|
extern "js" fn ffi_svc_format_normalize(
  self_ : @ffi.Js,
  form : @ffi.Js,
) -> @ffi.Js =
  #| (self_, form) => self_.normalize(form)

///|
extern "js" fn ffi_svc_format_repeat(
  self_ : @ffi.Js,
  count : @ffi.Js,
) -> @ffi.Js =
  #| (self_, count) => self_.repeat(count)

///|
extern "js" fn ffi_svc_format_starts_with(
  self_ : @ffi.Js,
  search_string : @ffi.Js,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.startsWith(searchString, position)

///|
extern "js" fn ffi_svc_format_anchor(
  self_ : @ffi.Js,
  name : @ffi.Js,
) -> @ffi.Js =
  #| (self_, name) => self_.anchor(name)

///|
extern "js" fn ffi_svc_format_big(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.big()

///|
extern "js" fn ffi_svc_format_blink(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.blink()

///|
extern "js" fn ffi_svc_format_bold(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.bold()

///|
extern "js" fn ffi_svc_format_fixed(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.fixed()

///|
extern "js" fn ffi_svc_format_fontcolor(
  self_ : @ffi.Js,
  color : @ffi.Js,
) -> @ffi.Js =
  #| (self_, color) => self_.fontcolor(color)

///|
extern "js" fn ffi_svc_format_fontsize(
  self_ : @ffi.Js,
  size : @ffi.Js,
) -> @ffi.Js =
  #| (self_, size) => self_.fontsize(size)

///|
extern "js" fn ffi_svc_format_italics(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.italics()

///|
extern "js" fn ffi_svc_format_link(self_ : @ffi.Js, url : @ffi.Js) -> @ffi.Js =
  #| (self_, url) => self_.link(url)

///|
extern "js" fn ffi_svc_format_small(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.small()

///|
extern "js" fn ffi_svc_format_strike(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.strike()

///|
extern "js" fn ffi_svc_format_sub(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.sub()

///|
extern "js" fn ffi_svc_format_sup(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.sup()

///|
extern "js" fn ffi_svc_format_iterator_281474976710661(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.__@iterator@281474976710661()

///|
extern "js" fn ffi_svc_format_pad_start(
  self_ : @ffi.Js,
  target_length : @ffi.Js,
  pad_string : @ffi.Js,
) -> @ffi.Js =
  #| (self_, targetLength, padString) => self_.padStart(targetLength, padString)

///|
extern "js" fn ffi_svc_format_pad_end(
  self_ : @ffi.Js,
  target_length : @ffi.Js,
  pad_string : @ffi.Js,
) -> @ffi.Js =
  #| (self_, targetLength, padString) => self_.padEnd(targetLength, padString)

///|
extern "js" fn ffi_svc_format_trim_end(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.trimEnd()

///|
extern "js" fn ffi_svc_format_trim_start(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.trimStart()

///|
extern "js" fn ffi_svc_format_trim_left(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.trimLeft()

///|
extern "js" fn ffi_svc_format_trim_right(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.trimRight()

///|
extern "js" fn ffi_svc_format_match_all(
  self_ : @ffi.Js,
  regexp : @ffi.Js,
) -> @ffi.Js =
  #| (self_, regexp) => self_.matchAll(regexp)

///|
extern "js" fn ffi_svc_format_replace_all(
  self_ : @ffi.Js,
  search_value : @ffi.Js,
  replace_value : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchValue, replaceValue) => self_.replaceAll(searchValue, replaceValue)

///|
extern "js" fn ffi_svc_format_at(self_ : @ffi.Js, index : @ffi.Js) -> @ffi.Js =
  #| (self_, index) => self_.at(index)

///|
extern "js" fn ffi_svc_format_is_well_formed(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.isWellFormed()

///|
extern "js" fn ffi_svc_format_to_well_formed(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.toWellFormed()

///|
extern "js" fn ffi_svc_summary_to_string(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.toString()

///|
extern "js" fn ffi_svc_summary_char_at(
  self_ : @ffi.Js,
  pos : @ffi.Js,
) -> @ffi.Js =
  #| (self_, pos) => self_.charAt(pos)

///|
extern "js" fn ffi_svc_summary_char_code_at(
  self_ : @ffi.Js,
  index : @ffi.Js,
) -> @ffi.Js =
  #| (self_, index) => self_.charCodeAt(index)

///|
extern "js" fn ffi_svc_summary_index_of(
  self_ : @ffi.Js,
  search_string : @ffi.Js,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.indexOf(searchString, position)

///|
extern "js" fn ffi_svc_summary_last_index_of(
  self_ : @ffi.Js,
  search_string : @ffi.Js,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.lastIndexOf(searchString, position)

///|
extern "js" fn ffi_svc_summary_locale_compare(
  self_ : @ffi.Js,
  that : @ffi.Js,
) -> @ffi.Js =
  #| (self_, that) => self_.localeCompare(that)

///|
extern "js" fn ffi_svc_summary_match_(
  self_ : @ffi.Js,
  regexp : @ffi.Js,
) -> @ffi.Js =
  #| (self_, regexp) => self_.match(regexp)

///|
extern "js" fn ffi_svc_summary_replace(
  self_ : @ffi.Js,
  search_value : @ffi.Js,
  replace_value : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchValue, replaceValue) => self_.replace(searchValue, replaceValue)

///|
extern "js" fn ffi_svc_summary_search(
  self_ : @ffi.Js,
  regexp : @ffi.Js,
) -> @ffi.Js =
  #| (self_, regexp) => self_.search(regexp)

///|
extern "js" fn ffi_svc_summary_slice(
  self_ : @ffi.Js,
  start : @ffi.Js,
  end : @ffi.Js,
) -> @ffi.Js =
  #| (self_, start, end) => self_.slice(start, end)

///|
extern "js" fn ffi_svc_summary_split(
  self_ : @ffi.Js,
  separator : @ffi.Js,
  limit : @ffi.Js,
) -> @ffi.Js =
  #| (self_, separator, limit) => self_.split(separator, limit)

///|
extern "js" fn ffi_svc_summary_substring(
  self_ : @ffi.Js,
  start : @ffi.Js,
  end : @ffi.Js,
) -> @ffi.Js =
  #| (self_, start, end) => self_.substring(start, end)

///|
extern "js" fn ffi_svc_summary_to_lower_case(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.toLowerCase()

///|
extern "js" fn ffi_svc_summary_to_locale_lower_case(
  self_ : @ffi.Js,
  locales : @ffi.Js,
) -> @ffi.Js =
  #| (self_, locales) => self_.toLocaleLowerCase(locales)

///|
extern "js" fn ffi_svc_summary_to_upper_case(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.toUpperCase()

///|
extern "js" fn ffi_svc_summary_to_locale_upper_case(
  self_ : @ffi.Js,
  locales : @ffi.Js,
) -> @ffi.Js =
  #| (self_, locales) => self_.toLocaleUpperCase(locales)

///|
extern "js" fn ffi_svc_summary_trim(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.trim()

///|
extern "js" fn ffi_svc_summary_substr(
  self_ : @ffi.Js,
  from : @ffi.Js,
  length : @ffi.Js,
) -> @ffi.Js =
  #| (self_, from, length) => self_.substr(from, length)

///|
extern "js" fn ffi_svc_summary_value_of(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.valueOf()

///|
extern "js" fn ffi_svc_summary_code_point_at(
  self_ : @ffi.Js,
  pos : @ffi.Js,
) -> @ffi.Js =
  #| (self_, pos) => self_.codePointAt(pos)

///|
extern "js" fn ffi_svc_summary_includes(
  self_ : @ffi.Js,
  search_string : @ffi.Js,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.includes(searchString, position)

///|
extern "js" fn ffi_svc_summary_ends_with(
  self_ : @ffi.Js,
  search_string : @ffi.Js,
  end_position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, endPosition) => self_.endsWith(searchString, endPosition)

///|
extern "js" fn ffi_svc_summary_normalize(
  self_ : @ffi.Js,
  form : @ffi.Js,
) -> @ffi.Js =
  #| (self_, form) => self_.normalize(form)

///|
extern "js" fn ffi_svc_summary_repeat(
  self_ : @ffi.Js,
  count : @ffi.Js,
) -> @ffi.Js =
  #| (self_, count) => self_.repeat(count)

///|
extern "js" fn ffi_svc_summary_starts_with(
  self_ : @ffi.Js,
  search_string : @ffi.Js,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.startsWith(searchString, position)

///|
extern "js" fn ffi_svc_summary_anchor(
  self_ : @ffi.Js,
  name : @ffi.Js,
) -> @ffi.Js =
  #| (self_, name) => self_.anchor(name)

///|
extern "js" fn ffi_svc_summary_big(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.big()

///|
extern "js" fn ffi_svc_summary_blink(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.blink()

///|
extern "js" fn ffi_svc_summary_bold(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.bold()

///|
extern "js" fn ffi_svc_summary_fixed(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.fixed()

///|
extern "js" fn ffi_svc_summary_fontcolor(
  self_ : @ffi.Js,
  color : @ffi.Js,
) -> @ffi.Js =
  #| (self_, color) => self_.fontcolor(color)

///|
extern "js" fn ffi_svc_summary_fontsize(
  self_ : @ffi.Js,
  size : @ffi.Js,
) -> @ffi.Js =
  #| (self_, size) => self_.fontsize(size)

///|
extern "js" fn ffi_svc_summary_italics(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.italics()

///|
extern "js" fn ffi_svc_summary_link(self_ : @ffi.Js, url : @ffi.Js) -> @ffi.Js =
  #| (self_, url) => self_.link(url)

///|
extern "js" fn ffi_svc_summary_small(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.small()

///|
extern "js" fn ffi_svc_summary_strike(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.strike()

///|
extern "js" fn ffi_svc_summary_sub(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.sub()

///|
extern "js" fn ffi_svc_summary_sup(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.sup()

///|
extern "js" fn ffi_svc_summary_iterator_281474976710661(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.__@iterator@281474976710661()

///|
extern "js" fn ffi_svc_summary_pad_start(
  self_ : @ffi.Js,
  target_length : @ffi.Js,
  pad_string : @ffi.Js,
) -> @ffi.Js =
  #| (self_, targetLength, padString) => self_.padStart(targetLength, padString)

///|
extern "js" fn ffi_svc_summary_pad_end(
  self_ : @ffi.Js,
  target_length : @ffi.Js,
  pad_string : @ffi.Js,
) -> @ffi.Js =
  #| (self_, targetLength, padString) => self_.padEnd(targetLength, padString)

///|
extern "js" fn ffi_svc_summary_trim_end(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.trimEnd()

///|
extern "js" fn ffi_svc_summary_trim_start(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.trimStart()

///|
extern "js" fn ffi_svc_summary_trim_left(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.trimLeft()

///|
extern "js" fn ffi_svc_summary_trim_right(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.trimRight()

///|
extern "js" fn ffi_svc_summary_match_all(
  self_ : @ffi.Js,
  regexp : @ffi.Js,
) -> @ffi.Js =
  #| (self_, regexp) => self_.matchAll(regexp)

///|
extern "js" fn ffi_svc_summary_replace_all(
  self_ : @ffi.Js,
  search_value : @ffi.Js,
  replace_value : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchValue, replaceValue) => self_.replaceAll(searchValue, replaceValue)

///|
extern "js" fn ffi_svc_summary_at(self_ : @ffi.Js, index : @ffi.Js) -> @ffi.Js =
  #| (self_, index) => self_.at(index)

///|
extern "js" fn ffi_svc_summary_is_well_formed(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.isWellFormed()

///|
extern "js" fn ffi_svc_summary_to_well_formed(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.toWellFormed()

///|
extern "js" fn ffi_svc_deprecated_value_of(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.valueOf()

///|
extern "js" fn ffi_svc_exclude_value_of(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.valueOf()

///|
#module("effect/http-api/OpenApi")
extern "js" fn ffi_open_api_annotations(options : @ffi.Js) -> @ffi.Js = "annotations"

///|
extern "js" fn ffi_svc_http_router_prefixed(
  self_ : @ffi.Js,
  prefix : @ffi.Js,
) -> @ffi.Js =
  #| (self_, prefix) => self_.prefixed(prefix)

///|
extern "js" fn ffi_svc_http_router_add(
  self_ : @ffi.Js,
  method_ : @ffi.Js,
  path : @ffi.Js,
  handler : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, arg_method, path, handler, options) => self_.add(arg_method, path, handler, options)

///|
extern "js" fn ffi_svc_http_router_add_all(
  self_ : @ffi.Js,
  routes : @ffi.Js,
) -> @ffi.Js =
  #| (self_, routes) => self_.addAll(routes)

///|
extern "js" fn ffi_svc_http_router_add_global_middleware(
  self_ : @ffi.Js,
  middleware : @ffi.Js,
) -> @ffi.Js =
  #| (self_, middleware) => self_.addGlobalMiddleware(middleware)

///|
extern "js" fn ffi_svc_http_router_as_http_effect(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.asHttpEffect()

///|
#module("effect/http/HttpRouter")
extern "js" fn ffi_http_router_schema_json(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "schemaJson"

///|
#module("effect/http/HttpRouter")
extern "js" fn ffi_http_router_schema_no_body(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "schemaNoBody"

///|
#module("effect/http/HttpRouter")
extern "js" fn ffi_http_router_schema_params(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "schemaParams"

///|
#module("effect/http/HttpRouter")
extern "js" fn ffi_http_router_schema_path_params(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "schemaPathParams"

///|
#module("effect/http/HttpRouter")
extern "js" fn ffi_http_router_use_(f : @ffi.Js) -> @ffi.Js = "use"

///|
#module("effect/http/HttpRouter")
extern "js" fn ffi_http_router_add(
  method_ : @ffi.Js,
  path : @ffi.Js,
  handler : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "add"

///|
#module("effect/http/HttpRouter")
extern "js" fn ffi_http_router_add_all(
  routes : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "addAll"

///|
extern "js" fn ffi_http_router_layer() -> @ffi.Js =
  #| () => import("effect/http/HttpRouter").then((m) => m.layer)

///|
#module("effect/http/HttpRouter")
extern "js" fn ffi_http_router_to_http_effect(app_layer : @ffi.Js) -> @ffi.Js = "toHttpEffect"

///|
#module("effect/http/HttpRouter")
extern "js" fn ffi_http_router_route(
  method_ : @ffi.Js,
  path : @ffi.Js,
  handler : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "route"

///|
#module("effect/http/HttpRouter")
extern "js" fn ffi_http_router_prefix_path(
  self_ : @ffi.Js,
  prefix : @ffi.Js,
) -> @ffi.Js = "prefixPath"

///|
#module("effect/http/HttpRouter")
extern "js" fn ffi_http_router_prefix_route(
  self_ : @ffi.Js,
  prefix : @ffi.Js,
) -> @ffi.Js = "prefixRoute"

///|
#module("effect/http/HttpRouter")
extern "js" fn ffi_http_router_middleware(
  middleware : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "middleware"

///|
#module("effect/http/HttpRouter")
extern "js" fn ffi_http_router_cors(options : @ffi.Js) -> @ffi.Js = "cors"

///|
extern "js" fn ffi_http_router_disable_logger() -> @ffi.Js =
  #| () => import("effect/http/HttpRouter").then((m) => m.disableLogger)

///|
#module("effect/http/HttpRouter")
extern "js" fn ffi_http_router_provide_request(layer : @ffi.Js) -> @ffi.Js = "provideRequest"

///|
#module("effect/http/HttpRouter")
extern "js" fn ffi_http_router_serve(
  app_layer : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "serve"

///|
extern "js" fn ffi_svc_http_server_serve(
  self_ : @ffi.Js,
  effect : @ffi.Js,
) -> @ffi.Js =
  #| (self_, effect) => self_.serve(effect)

///|
#module("effect/http/HttpServer")
extern "js" fn ffi_http_server_make(options : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/http/HttpServer")
extern "js" fn ffi_http_server_serve(effect : @ffi.Js) -> @ffi.Js = "serve"

///|
#module("effect/http/HttpServer")
extern "js" fn ffi_http_server_serve_effect(effect : @ffi.Js) -> @ffi.Js = "serveEffect"

///|
#module("effect/http/HttpServer")
extern "js" fn ffi_http_server_format_address(address : @ffi.Js) -> @ffi.Js = "formatAddress"

///|
#module("effect/http/HttpServer")
extern "js" fn ffi_http_server_address_formatted_with(f : @ffi.Js) -> @ffi.Js = "addressFormattedWith"

///|
#module("effect/http/HttpServer")
extern "js" fn ffi_http_server_with_log_address(layer : @ffi.Js) -> @ffi.Js = "withLogAddress"

///|
extern "js" fn ffi_http_server_layer_test_client() -> @ffi.Js =
  #| () => import("effect/http/HttpServer").then((m) => m.layerTestClient)

///|
extern "js" fn ffi_http_server_layer_services() -> @ffi.Js =
  #| () => import("effect/http/HttpServer").then((m) => m.layerServices)
