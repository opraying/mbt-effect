// Generated FFI declarations by scripts/gen-effect.mjs for HttpApi. Do not edit.

///|
#module("effect/http-api/HttpApi")
extern "js" fn ffi_is_http_api(u : @ffi.Js) -> Bool = "isHttpApi"

///|
#module("effect/http-api/HttpApi")
extern "js" fn ffi_http_api_reflect(self_ : HttpApi, options : @ffi.Js) -> Unit = "reflect"

///|
extern "js" fn ffi_svc_additional_schemas_to_string(
  self_ : AdditionalSchemas,
) -> @ffi.Js =
  #| (self_) => self_.toString()

///|
extern "js" fn ffi_svc_additional_schemas_to_locale_string(
  self_ : AdditionalSchemas,
) -> @ffi.Js =
  #| (self_) => self_.toLocaleString()

///|
extern "js" fn ffi_svc_additional_schemas_join(
  self_ : AdditionalSchemas,
  separator : @ffi.Js,
) -> @ffi.Js =
  #| (self_, separator) => self_.join(separator)

///|
extern "js" fn ffi_svc_additional_schemas_slice(
  self_ : AdditionalSchemas,
  start : @ffi.Js,
  end : @ffi.Js,
) -> @ffi.Js =
  #| (self_, start, end) => self_.slice(start, end)

///|
extern "js" fn ffi_svc_additional_schemas_index_of(
  self_ : AdditionalSchemas,
  search_element : Constraint,
  from_index : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchElement, fromIndex) => self_.indexOf(searchElement, fromIndex)

///|
extern "js" fn ffi_svc_additional_schemas_last_index_of(
  self_ : AdditionalSchemas,
  search_element : Constraint,
  from_index : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchElement, fromIndex) => self_.lastIndexOf(searchElement, fromIndex)

///|
extern "js" fn ffi_svc_additional_schemas_every(
  self_ : AdditionalSchemas,
  predicate : AdditionalSchemasEveryPredicate,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, predicate, thisArg) => self_.every(predicate, thisArg)

///|
extern "js" fn ffi_svc_additional_schemas_some(
  self_ : AdditionalSchemas,
  predicate : AdditionalSchemasSomePredicate,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, predicate, thisArg) => self_.some(predicate, thisArg)

///|
extern "js" fn ffi_svc_additional_schemas_for_each(
  self_ : AdditionalSchemas,
  callbackfn : AdditionalSchemasForEachCallbackfn,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, callbackfn, thisArg) => self_.forEach(callbackfn, thisArg)

///|
extern "js" fn ffi_svc_additional_schemas_map(
  self_ : AdditionalSchemas,
  callbackfn : AdditionalSchemasMapCallbackfn,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, callbackfn, thisArg) => self_.map(callbackfn, thisArg)

///|
extern "js" fn ffi_svc_additional_schemas_filter(
  self_ : AdditionalSchemas,
  predicate : AdditionalSchemasFilterPredicate,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, predicate, thisArg) => self_.filter(predicate, thisArg)

///|
extern "js" fn ffi_svc_additional_schemas_reduce(
  self_ : AdditionalSchemas,
  callbackfn : AdditionalSchemasReduceCallbackfn,
) -> @ffi.Js =
  #| (self_, callbackfn) => self_.reduce(callbackfn)

///|
extern "js" fn ffi_svc_additional_schemas_reduce_right(
  self_ : AdditionalSchemas,
  callbackfn : AdditionalSchemasReduceRightCallbackfn,
) -> @ffi.Js =
  #| (self_, callbackfn) => self_.reduceRight(callbackfn)

///|
extern "js" fn ffi_svc_additional_schemas_find(
  self_ : AdditionalSchemas,
  predicate : AdditionalSchemasFindPredicate,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, predicate, thisArg) => self_.find(predicate, thisArg)

///|
extern "js" fn ffi_svc_additional_schemas_find_index(
  self_ : AdditionalSchemas,
  predicate : AdditionalSchemasFindIndexPredicate,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, predicate, thisArg) => self_.findIndex(predicate, thisArg)

///|
extern "js" fn ffi_svc_additional_schemas_iterator_281474976710661(
  self_ : AdditionalSchemas,
) -> @ffi.Js =
  #| (self_) => self_.__@iterator@281474976710661()

///|
extern "js" fn ffi_svc_additional_schemas_entries(
  self_ : AdditionalSchemas,
) -> @ffi.Js =
  #| (self_) => self_.entries()

///|
extern "js" fn ffi_svc_additional_schemas_keys(
  self_ : AdditionalSchemas,
) -> @ffi.Js =
  #| (self_) => self_.keys()

///|
extern "js" fn ffi_svc_additional_schemas_values(
  self_ : AdditionalSchemas,
) -> @ffi.Js =
  #| (self_) => self_.values()

///|
extern "js" fn ffi_svc_additional_schemas_includes(
  self_ : AdditionalSchemas,
  search_element : Constraint,
  from_index : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchElement, fromIndex) => self_.includes(searchElement, fromIndex)

///|
extern "js" fn ffi_svc_additional_schemas_flat_map(
  self_ : AdditionalSchemas,
  callback : AdditionalSchemasFlatMapCallback,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, callback, thisArg) => self_.flatMap(callback, thisArg)

///|
extern "js" fn ffi_svc_additional_schemas_flat(
  self_ : AdditionalSchemas,
  depth : @ffi.Js,
) -> @ffi.Js =
  #| (self_, depth) => self_.flat(depth)

///|
extern "js" fn ffi_svc_additional_schemas_at(
  self_ : AdditionalSchemas,
  index : Int32,
) -> @ffi.Js =
  #| (self_, index) => self_.at(index)

///|
extern "js" fn ffi_svc_additional_schemas_find_last(
  self_ : AdditionalSchemas,
  predicate : AdditionalSchemasFindLastPredicate,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, predicate, thisArg) => self_.findLast(predicate, thisArg)

///|
extern "js" fn ffi_svc_additional_schemas_find_last_index(
  self_ : AdditionalSchemas,
  predicate : AdditionalSchemasFindLastIndexPredicate,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, predicate, thisArg) => self_.findLastIndex(predicate, thisArg)

///|
extern "js" fn ffi_svc_additional_schemas_to_reversed(
  self_ : AdditionalSchemas,
) -> @ffi.Js =
  #| (self_) => self_.toReversed()

///|
extern "js" fn ffi_svc_additional_schemas_to_sorted(
  self_ : AdditionalSchemas,
  compare_fn : @ffi.Js,
) -> @ffi.Js =
  #| (self_, compareFn) => self_.toSorted(compareFn)

///|
extern "js" fn ffi_svc_additional_schemas_with_(
  self_ : AdditionalSchemas,
  index : Int32,
  value : Constraint,
) -> @ffi.Js =
  #| (self_, index, value) => self_.with(index, value)

///|
#module("effect/http-api/HttpApiBuilder")
extern "js" fn ffi_builder_handler(
  api : HttpApi,
  group_identifier : GroupIdentifier,
  endpoint_identifier : EndpointIdentifier,
  f : HandlerWithIdentifier,
) -> HandlerWithIdentifier = "handler"

///|
#module("effect/http-api/HttpApiBuilder")
extern "js" fn ffi_builder_endpoint(
  api : HttpApi,
  group_identifier : GroupIdentifier,
  endpoint_identifier : EndpointIdentifier,
  handler : HandlerWithIdentifier,
) -> @ffi.Js = "endpoint"

///|
#module("effect/http-api/HttpApiBuilder")
extern "js" fn ffi_security_security_decode(self_ : Security) -> @ffi.Js = "securityDecode"

///|
extern "js" fn ffi_opts_http_api_builder_options(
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
#module("effect/http-api/HttpApiBuilder")
extern "js" fn ffi_api_key_security_set_cookie(
  self_ : ApiKey,
  value : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "securitySetCookie"

///|
#module("effect/http-api/HttpApiClient")
extern "js" fn ffi_client_is_upgraded(u : @ffi.Js) -> Bool = "isUpgraded"

///|
#module("effect/http-api/HttpApiClient")
extern "js" fn ffi_client_make_with(
  api : HttpApi,
  options : @ffi.Js,
) -> @ffi.Js = "makeWith"

///|
#module("effect/http-api/HttpApiClient")
extern "js" fn ffi_client_group(api : HttpApi, options : @ffi.Js) -> @ffi.Js = "group"

///|
#module("effect/http-api/HttpApiClient")
extern "js" fn ffi_client_endpoint(api : HttpApi, options : @ffi.Js) -> @ffi.Js = "endpoint"

///|
#module("effect/http-api/HttpApiClient")
extern "js" fn ffi_client_decode_response(
  api : HttpApi,
  options : HttpApiClientOptions,
) -> DecodeResponse = "decodeResponse"

///|
#module("effect/http-api/HttpApiClient")
extern "js" fn ffi_client_url_builder(
  api : @ffi.Js,
  options : @ffi.Js,
) -> UrlBuilder = "urlBuilder"

///|
#module("effect/http-api/HttpApiEndpoint")
extern "js" fn ffi_endpoint_is_http_api_endpoint(u : @ffi.Js) -> Bool = "isHttpApiEndpoint"

///|
#module("effect/http-api/HttpApiEndpoint")
extern "js" fn ffi_endpoint_make(method_ : @ffi.Js) -> HttpApiEndpointMakeOut = "make"

///|
extern "js" fn ffi_opts_http_api_endpoint_options(
  params : @ffi.Js,
  query : @ffi.Js,
) -> @ffi.Js =
  #| (params, query) => {
  #|   const _o = {};
  #|   if (params !== undefined) _o["params"] = params;
  #|   if (query !== undefined) _o["query"] = query;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/http-api/HttpApiEndpoint")
extern "js" fn ffi_endpoint_head(
  identifier : Identifier,
  path : @ffi.Js,
  options : @ffi.Js,
) -> HttpApiEndpoint = "head"

///|
extern "js" fn ffi_opts_http_api_endpoint_options_2(
  params : @ffi.Js,
  query : @ffi.Js,
) -> @ffi.Js =
  #| (params, query) => {
  #|   const _o = {};
  #|   if (params !== undefined) _o["params"] = params;
  #|   if (query !== undefined) _o["query"] = query;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/http-api/HttpApiEndpoint")
extern "js" fn ffi_endpoint_options(
  identifier : Identifier,
  path : @ffi.Js,
  options : @ffi.Js,
) -> HttpApiEndpoint = "options"

///|
#module("effect/http-api/HttpApiGroup")
extern "js" fn ffi_group_is_http_api_group(u : @ffi.Js) -> Bool = "isHttpApiGroup"

///|
#module("effect/http-api/HttpApiMiddleware")
extern "js" fn ffi_middleware_is_security(u : AnyService) -> Bool = "isSecurity"

///|
#module("effect/http-api/HttpApiMiddleware")
extern "js" fn ffi_middleware_service() -> HttpApiMiddlewareServiceOut = "Service"

///|
#module("effect/http-api/HttpApiMiddleware")
extern "js" fn ffi_middleware_layer_schema_error_transform(
  service : Service,
  transform : HttpApiMiddlewareTransform,
) -> @ffi.Js = "layerSchemaErrorTransform"

///|
extern "js" fn ffi_opts_http_api_middleware_options(
  include_details : @ffi.Js,
) -> @ffi.Js =
  #| (includeDetails) => {
  #|   const _o = {};
  #|   if (includeDetails !== undefined) _o["includeDetails"] = includeDetails;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/http-api/HttpApiMiddleware")
extern "js" fn ffi_middleware_layer_problem_details(
  options : @ffi.Js,
) -> @ffi.Js = "layerProblemDetails"

///|
#module("effect/http-api/HttpApiMiddleware")
extern "js" fn ffi_middleware_layer_client(
  tag : Key,
  service : @ffi.Js,
) -> @ffi.Js = "layerClient"

///|
#module("effect/http-api/HttpApiScalar")
extern "js" fn ffi_scalar_layer(api : HttpApi, options : @ffi.Js) -> @ffi.Js = "layer"

///|
extern "js" fn ffi_opts_http_api_scalar_options(version : @ffi.Js) -> @ffi.Js =
  #| (version) => {
  #|   const _o = {};
  #|   if (version !== undefined) _o["version"] = version;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/http-api/HttpApiScalar")
extern "js" fn ffi_scalar_layer_cdn(
  api : HttpApi,
  options : @ffi.Js,
) -> @ffi.Js = "layerCdn"

///|
#module("effect/http-api/HttpApiSchema")
extern "js" fn ffi_schema_status(code : String) -> HttpApiSchemaStatusOut = "status"

///|
#module("effect/http-api/HttpApiSchema")
extern "js" fn ffi_schema_empty(code : Int32) -> Void = "Empty"

///|
#module("effect/http-api/HttpApiSchema")
extern "js" fn ffi_schema_as_no_content(
  options : HttpApiSchemaOptions,
) -> HttpApiSchemaAsNoContentOut = "asNoContent"

///|
#module("effect/http-api/HttpApiSchema")
extern "js" fn ffi_schema_as_problem(
  options : @ffi.Js,
) -> HttpApiSchemaAsProblemOut = "asProblem"

///|
#module("effect/http-api/HttpApiSchema")
extern "js" fn ffi_schema_stream_sse(options : @ffi.Js) -> StreamSse = "StreamSse"

///|
extern "js" fn ffi_opts_http_api_schema_options(max_bytes : @ffi.Js) -> @ffi.Js =
  #| (maxBytes) => {
  #|   const _o = {};
  #|   if (maxBytes !== undefined) _o["maxBytes"] = maxBytes;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/http-api/HttpApiSchema")
extern "js" fn ffi_schema_stream_uint8_array(
  options : @ffi.Js,
) -> StreamUint8Array = "StreamUint8Array"

///|
#module("effect/http-api/HttpApiSchema")
extern "js" fn ffi_schema_stream_ndjson(options : @ffi.Js) -> StreamNdjson = "StreamNdjson"

///|
#module("effect/http-api/HttpApiSchema")
extern "js" fn ffi_schema_upgrade(options : HttpApiSchemaOptions) -> Upgrade = "Upgrade"

///|
#module("effect/http-api/HttpApiSchema")
extern "js" fn ffi_schema_with_headers(
  schema : @ffi.Js,
  headers : @ffi.Js,
) -> WithHeaders = "WithHeaders"

///|
#module("effect/http-api/HttpApiSchema")
extern "js" fn ffi_schema_with_headers_2(
  options : HttpApiSchemaOptions,
) -> WithHeaders = "withHeaders"

///|
#module("effect/http-api/HttpApiSchema")
extern "js" fn ffi_schema_is_with_headers(u : @ffi.Js) -> Bool = "isWithHeaders"

///|
#module("effect/http-api/HttpApiSchema")
extern "js" fn ffi_schema_encode_to_with_headers(
  options : HttpApiSchemaOptions,
  transformation : HttpApiSchemaTransformation,
) -> HttpApiSchemaEncodeToWithHeadersOut = "encodeToWithHeaders"

///|
extern "js" fn ffi_opts_http_api_schema_options_2(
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
#module("effect/http-api/HttpApiSchema")
extern "js" fn ffi_schema_as_multipart(
  options : @ffi.Js,
) -> HttpApiSchemaAsMultipartOut = "asMultipart"

///|
extern "js" fn ffi_opts_http_api_schema_options_3(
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
#module("effect/http-api/HttpApiSchema")
extern "js" fn ffi_schema_as_multipart_stream(
  options : @ffi.Js,
) -> HttpApiSchemaAsMultipartStreamOut = "asMultipartStream"

///|
extern "js" fn ffi_opts_http_api_schema_options_4(
  content_type : @ffi.Js,
) -> @ffi.Js =
  #| (contentType) => {
  #|   const _o = {};
  #|   if (contentType !== undefined) _o["contentType"] = contentType;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/http-api/HttpApiSchema")
extern "js" fn ffi_schema_as_json(options : @ffi.Js) -> HttpApiSchemaAsJsonOut = "asJson"

///|
extern "js" fn ffi_opts_http_api_schema_options_5(
  content_type : @ffi.Js,
) -> @ffi.Js =
  #| (contentType) => {
  #|   const _o = {};
  #|   if (contentType !== undefined) _o["contentType"] = contentType;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/http-api/HttpApiSchema")
extern "js" fn ffi_schema_as_form_url_encoded(
  options : @ffi.Js,
) -> HttpApiSchemaAsFormUrlEncodedOut = "asFormUrlEncoded"

///|
extern "js" fn ffi_opts_http_api_schema_options_6(
  content_type : @ffi.Js,
) -> @ffi.Js =
  #| (contentType) => {
  #|   const _o = {};
  #|   if (contentType !== undefined) _o["contentType"] = contentType;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/http-api/HttpApiSchema")
extern "js" fn ffi_schema_as_text(options : @ffi.Js) -> HttpApiSchemaAsTextOut = "asText"

///|
extern "js" fn ffi_opts_http_api_schema_options_7(
  content_type : @ffi.Js,
) -> @ffi.Js =
  #| (contentType) => {
  #|   const _o = {};
  #|   if (contentType !== undefined) _o["contentType"] = contentType;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/http-api/HttpApiSchema")
extern "js" fn ffi_schema_as_uint8_array(
  options : @ffi.Js,
) -> HttpApiSchemaAsUint8ArrayOut = "asUint8Array"

///|
#module("effect/http-api/HttpApiSchema")
extern "js" fn ffi_schema_is_no_content(ast : AST) -> Bool = "isNoContent"

///|
#module("effect/http-api/HttpApiSchema")
extern "js" fn ffi_schema_get_encode_to_with_headers_parts(
  schema : Constraint,
) -> @ffi.Js = "getEncodeToWithHeadersParts"

///|
#module("effect/http-api/HttpApiSchema")
extern "js" fn ffi_schema_get_response_encoding_schema(
  schema : Constraint,
) -> ResponseEncoding = "getResponseEncodingSchema"

///|
#module("effect/http-api/HttpApiSecurity")
extern "js" fn ffi_security_http(
  options : HttpApiSecurityOptions,
) -> HttpApiHttp = "http"

///|
#module("effect/http-api/HttpApiSecurity")
extern "js" fn ffi_security_api_key(options : @ffi.Js) -> ApiKey = "apiKey"

///|
#module("effect/http-api/HttpApiSecurity")
extern "js" fn ffi_security_annotate_merge(
  self_ : @ffi.Js,
  annotations : Context,
) -> @ffi.Js = "annotateMerge"

///|
#module("effect/http-api/HttpApiSecurity")
extern "js" fn ffi_security_annotate(
  self_ : @ffi.Js,
  service : Key,
  value : @ffi.Js,
) -> @ffi.Js = "annotate"

///|
#module("effect/http-api/HttpApiSwagger")
extern "js" fn ffi_swagger_layer(api : HttpApi, options : @ffi.Js) -> @ffi.Js = "layer"

///|
#module("effect/http-api/HttpApiTest")
extern "js" fn ffi_test_groups(
  api : HttpApi,
  group_identifiers : Identifiers,
  options : @ffi.Js,
) -> @ffi.Js = "groups"

///|
extern "js" fn ffi_svc_identifier_to_string(self_ : Identifier) -> @ffi.Js =
  #| (self_) => self_.toString()

///|
extern "js" fn ffi_svc_identifier_char_at(
  self_ : Identifier,
  pos : Int32,
) -> @ffi.Js =
  #| (self_, pos) => self_.charAt(pos)

///|
extern "js" fn ffi_svc_identifier_char_code_at(
  self_ : Identifier,
  index : Int32,
) -> @ffi.Js =
  #| (self_, index) => self_.charCodeAt(index)

///|
extern "js" fn ffi_svc_identifier_index_of(
  self_ : Identifier,
  search_string : String,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.indexOf(searchString, position)

///|
extern "js" fn ffi_svc_identifier_last_index_of(
  self_ : Identifier,
  search_string : String,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.lastIndexOf(searchString, position)

///|
extern "js" fn ffi_svc_identifier_locale_compare(
  self_ : Identifier,
  that : String,
) -> @ffi.Js =
  #| (self_, that) => self_.localeCompare(that)

///|
extern "js" fn ffi_svc_identifier_match_(
  self_ : Identifier,
  regexp : IdentifierMatchRegexp,
) -> @ffi.Js =
  #| (self_, regexp) => self_.match(regexp)

///|
extern "js" fn ffi_svc_identifier_replace(
  self_ : Identifier,
  search_value : IdentifierReplaceSearchValue,
  replace_value : String,
) -> @ffi.Js =
  #| (self_, searchValue, replaceValue) => self_.replace(searchValue, replaceValue)

///|
extern "js" fn ffi_svc_identifier_search(
  self_ : Identifier,
  regexp : IdentifierSearchRegexp,
) -> @ffi.Js =
  #| (self_, regexp) => self_.search(regexp)

///|
extern "js" fn ffi_svc_identifier_slice(
  self_ : Identifier,
  start : @ffi.Js,
  end : @ffi.Js,
) -> @ffi.Js =
  #| (self_, start, end) => self_.slice(start, end)

///|
extern "js" fn ffi_svc_identifier_split(
  self_ : Identifier,
  separator : IdentifierSplitSeparator,
  limit : @ffi.Js,
) -> @ffi.Js =
  #| (self_, separator, limit) => self_.split(separator, limit)

///|
extern "js" fn ffi_svc_identifier_substring(
  self_ : Identifier,
  start : Int32,
  end : @ffi.Js,
) -> @ffi.Js =
  #| (self_, start, end) => self_.substring(start, end)

///|
extern "js" fn ffi_svc_identifier_to_lower_case(self_ : Identifier) -> @ffi.Js =
  #| (self_) => self_.toLowerCase()

///|
extern "js" fn ffi_svc_identifier_to_locale_lower_case(
  self_ : Identifier,
  locales : @ffi.Js,
) -> @ffi.Js =
  #| (self_, locales) => self_.toLocaleLowerCase(locales)

///|
extern "js" fn ffi_svc_identifier_to_upper_case(self_ : Identifier) -> @ffi.Js =
  #| (self_) => self_.toUpperCase()

///|
extern "js" fn ffi_svc_identifier_to_locale_upper_case(
  self_ : Identifier,
  locales : @ffi.Js,
) -> @ffi.Js =
  #| (self_, locales) => self_.toLocaleUpperCase(locales)

///|
extern "js" fn ffi_svc_identifier_trim(self_ : Identifier) -> @ffi.Js =
  #| (self_) => self_.trim()

///|
extern "js" fn ffi_svc_identifier_substr(
  self_ : Identifier,
  from : Int32,
  length : @ffi.Js,
) -> @ffi.Js =
  #| (self_, from, length) => self_.substr(from, length)

///|
extern "js" fn ffi_svc_identifier_value_of(self_ : Identifier) -> @ffi.Js =
  #| (self_) => self_.valueOf()

///|
extern "js" fn ffi_svc_identifier_code_point_at(
  self_ : Identifier,
  pos : Int32,
) -> @ffi.Js =
  #| (self_, pos) => self_.codePointAt(pos)

///|
extern "js" fn ffi_svc_identifier_includes(
  self_ : Identifier,
  search_string : String,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.includes(searchString, position)

///|
extern "js" fn ffi_svc_identifier_ends_with(
  self_ : Identifier,
  search_string : String,
  end_position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, endPosition) => self_.endsWith(searchString, endPosition)

///|
extern "js" fn ffi_svc_identifier_normalize(
  self_ : Identifier,
  form : String,
) -> @ffi.Js =
  #| (self_, form) => self_.normalize(form)

///|
extern "js" fn ffi_svc_identifier_repeat(
  self_ : Identifier,
  count : Int32,
) -> @ffi.Js =
  #| (self_, count) => self_.repeat(count)

///|
extern "js" fn ffi_svc_identifier_starts_with(
  self_ : Identifier,
  search_string : String,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.startsWith(searchString, position)

///|
extern "js" fn ffi_svc_identifier_anchor(
  self_ : Identifier,
  name : String,
) -> @ffi.Js =
  #| (self_, name) => self_.anchor(name)

///|
extern "js" fn ffi_svc_identifier_big(self_ : Identifier) -> @ffi.Js =
  #| (self_) => self_.big()

///|
extern "js" fn ffi_svc_identifier_blink(self_ : Identifier) -> @ffi.Js =
  #| (self_) => self_.blink()

///|
extern "js" fn ffi_svc_identifier_bold(self_ : Identifier) -> @ffi.Js =
  #| (self_) => self_.bold()

///|
extern "js" fn ffi_svc_identifier_fixed(self_ : Identifier) -> @ffi.Js =
  #| (self_) => self_.fixed()

///|
extern "js" fn ffi_svc_identifier_fontcolor(
  self_ : Identifier,
  color : String,
) -> @ffi.Js =
  #| (self_, color) => self_.fontcolor(color)

///|
extern "js" fn ffi_svc_identifier_fontsize(
  self_ : Identifier,
  size : Int32,
) -> @ffi.Js =
  #| (self_, size) => self_.fontsize(size)

///|
extern "js" fn ffi_svc_identifier_italics(self_ : Identifier) -> @ffi.Js =
  #| (self_) => self_.italics()

///|
extern "js" fn ffi_svc_identifier_link(
  self_ : Identifier,
  url : String,
) -> @ffi.Js =
  #| (self_, url) => self_.link(url)

///|
extern "js" fn ffi_svc_identifier_small(self_ : Identifier) -> @ffi.Js =
  #| (self_) => self_.small()

///|
extern "js" fn ffi_svc_identifier_strike(self_ : Identifier) -> @ffi.Js =
  #| (self_) => self_.strike()

///|
extern "js" fn ffi_svc_identifier_sub(self_ : Identifier) -> @ffi.Js =
  #| (self_) => self_.sub()

///|
extern "js" fn ffi_svc_identifier_sup(self_ : Identifier) -> @ffi.Js =
  #| (self_) => self_.sup()

///|
extern "js" fn ffi_svc_identifier_iterator_281474976710661(
  self_ : Identifier,
) -> @ffi.Js =
  #| (self_) => self_.__@iterator@281474976710661()

///|
extern "js" fn ffi_svc_identifier_pad_start(
  self_ : Identifier,
  target_length : Int32,
  pad_string : @ffi.Js,
) -> @ffi.Js =
  #| (self_, targetLength, padString) => self_.padStart(targetLength, padString)

///|
extern "js" fn ffi_svc_identifier_pad_end(
  self_ : Identifier,
  target_length : Int32,
  pad_string : @ffi.Js,
) -> @ffi.Js =
  #| (self_, targetLength, padString) => self_.padEnd(targetLength, padString)

///|
extern "js" fn ffi_svc_identifier_trim_end(self_ : Identifier) -> @ffi.Js =
  #| (self_) => self_.trimEnd()

///|
extern "js" fn ffi_svc_identifier_trim_start(self_ : Identifier) -> @ffi.Js =
  #| (self_) => self_.trimStart()

///|
extern "js" fn ffi_svc_identifier_trim_left(self_ : Identifier) -> @ffi.Js =
  #| (self_) => self_.trimLeft()

///|
extern "js" fn ffi_svc_identifier_trim_right(self_ : Identifier) -> @ffi.Js =
  #| (self_) => self_.trimRight()

///|
extern "js" fn ffi_svc_identifier_match_all(
  self_ : Identifier,
  regexp : RegExp,
) -> @ffi.Js =
  #| (self_, regexp) => self_.matchAll(regexp)

///|
extern "js" fn ffi_svc_identifier_replace_all(
  self_ : Identifier,
  search_value : IdentifierReplaceAllSearchValue,
  replace_value : String,
) -> @ffi.Js =
  #| (self_, searchValue, replaceValue) => self_.replaceAll(searchValue, replaceValue)

///|
extern "js" fn ffi_svc_identifier_at(
  self_ : Identifier,
  index : Int32,
) -> @ffi.Js =
  #| (self_, index) => self_.at(index)

///|
extern "js" fn ffi_svc_identifier_is_well_formed(self_ : Identifier) -> @ffi.Js =
  #| (self_) => self_.isWellFormed()

///|
extern "js" fn ffi_svc_identifier_to_well_formed(self_ : Identifier) -> @ffi.Js =
  #| (self_) => self_.toWellFormed()

///|
extern "js" fn ffi_svc_title_to_string(self_ : Title) -> @ffi.Js =
  #| (self_) => self_.toString()

///|
extern "js" fn ffi_svc_title_char_at(self_ : Title, pos : Int32) -> @ffi.Js =
  #| (self_, pos) => self_.charAt(pos)

///|
extern "js" fn ffi_svc_title_char_code_at(
  self_ : Title,
  index : Int32,
) -> @ffi.Js =
  #| (self_, index) => self_.charCodeAt(index)

///|
extern "js" fn ffi_svc_title_index_of(
  self_ : Title,
  search_string : String,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.indexOf(searchString, position)

///|
extern "js" fn ffi_svc_title_last_index_of(
  self_ : Title,
  search_string : String,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.lastIndexOf(searchString, position)

///|
extern "js" fn ffi_svc_title_locale_compare(
  self_ : Title,
  that : String,
) -> @ffi.Js =
  #| (self_, that) => self_.localeCompare(that)

///|
extern "js" fn ffi_svc_title_match_(
  self_ : Title,
  regexp : TitleMatchRegexp,
) -> @ffi.Js =
  #| (self_, regexp) => self_.match(regexp)

///|
extern "js" fn ffi_svc_title_replace(
  self_ : Title,
  search_value : TitleReplaceSearchValue,
  replace_value : String,
) -> @ffi.Js =
  #| (self_, searchValue, replaceValue) => self_.replace(searchValue, replaceValue)

///|
extern "js" fn ffi_svc_title_search(
  self_ : Title,
  regexp : TitleSearchRegexp,
) -> @ffi.Js =
  #| (self_, regexp) => self_.search(regexp)

///|
extern "js" fn ffi_svc_title_slice(
  self_ : Title,
  start : @ffi.Js,
  end : @ffi.Js,
) -> @ffi.Js =
  #| (self_, start, end) => self_.slice(start, end)

///|
extern "js" fn ffi_svc_title_split(
  self_ : Title,
  separator : TitleSplitSeparator,
  limit : @ffi.Js,
) -> @ffi.Js =
  #| (self_, separator, limit) => self_.split(separator, limit)

///|
extern "js" fn ffi_svc_title_substring(
  self_ : Title,
  start : Int32,
  end : @ffi.Js,
) -> @ffi.Js =
  #| (self_, start, end) => self_.substring(start, end)

///|
extern "js" fn ffi_svc_title_to_lower_case(self_ : Title) -> @ffi.Js =
  #| (self_) => self_.toLowerCase()

///|
extern "js" fn ffi_svc_title_to_locale_lower_case(
  self_ : Title,
  locales : @ffi.Js,
) -> @ffi.Js =
  #| (self_, locales) => self_.toLocaleLowerCase(locales)

///|
extern "js" fn ffi_svc_title_to_upper_case(self_ : Title) -> @ffi.Js =
  #| (self_) => self_.toUpperCase()

///|
extern "js" fn ffi_svc_title_to_locale_upper_case(
  self_ : Title,
  locales : @ffi.Js,
) -> @ffi.Js =
  #| (self_, locales) => self_.toLocaleUpperCase(locales)

///|
extern "js" fn ffi_svc_title_trim(self_ : Title) -> @ffi.Js =
  #| (self_) => self_.trim()

///|
extern "js" fn ffi_svc_title_substr(
  self_ : Title,
  from : Int32,
  length : @ffi.Js,
) -> @ffi.Js =
  #| (self_, from, length) => self_.substr(from, length)

///|
extern "js" fn ffi_svc_title_value_of(self_ : Title) -> @ffi.Js =
  #| (self_) => self_.valueOf()

///|
extern "js" fn ffi_svc_title_code_point_at(
  self_ : Title,
  pos : Int32,
) -> @ffi.Js =
  #| (self_, pos) => self_.codePointAt(pos)

///|
extern "js" fn ffi_svc_title_includes(
  self_ : Title,
  search_string : String,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.includes(searchString, position)

///|
extern "js" fn ffi_svc_title_ends_with(
  self_ : Title,
  search_string : String,
  end_position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, endPosition) => self_.endsWith(searchString, endPosition)

///|
extern "js" fn ffi_svc_title_normalize(self_ : Title, form : String) -> @ffi.Js =
  #| (self_, form) => self_.normalize(form)

///|
extern "js" fn ffi_svc_title_repeat(self_ : Title, count : Int32) -> @ffi.Js =
  #| (self_, count) => self_.repeat(count)

///|
extern "js" fn ffi_svc_title_starts_with(
  self_ : Title,
  search_string : String,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.startsWith(searchString, position)

///|
extern "js" fn ffi_svc_title_anchor(self_ : Title, name : String) -> @ffi.Js =
  #| (self_, name) => self_.anchor(name)

///|
extern "js" fn ffi_svc_title_big(self_ : Title) -> @ffi.Js =
  #| (self_) => self_.big()

///|
extern "js" fn ffi_svc_title_blink(self_ : Title) -> @ffi.Js =
  #| (self_) => self_.blink()

///|
extern "js" fn ffi_svc_title_bold(self_ : Title) -> @ffi.Js =
  #| (self_) => self_.bold()

///|
extern "js" fn ffi_svc_title_fixed(self_ : Title) -> @ffi.Js =
  #| (self_) => self_.fixed()

///|
extern "js" fn ffi_svc_title_fontcolor(
  self_ : Title,
  color : String,
) -> @ffi.Js =
  #| (self_, color) => self_.fontcolor(color)

///|
extern "js" fn ffi_svc_title_fontsize(self_ : Title, size : Int32) -> @ffi.Js =
  #| (self_, size) => self_.fontsize(size)

///|
extern "js" fn ffi_svc_title_italics(self_ : Title) -> @ffi.Js =
  #| (self_) => self_.italics()

///|
extern "js" fn ffi_svc_title_link(self_ : Title, url : String) -> @ffi.Js =
  #| (self_, url) => self_.link(url)

///|
extern "js" fn ffi_svc_title_small(self_ : Title) -> @ffi.Js =
  #| (self_) => self_.small()

///|
extern "js" fn ffi_svc_title_strike(self_ : Title) -> @ffi.Js =
  #| (self_) => self_.strike()

///|
extern "js" fn ffi_svc_title_sub(self_ : Title) -> @ffi.Js =
  #| (self_) => self_.sub()

///|
extern "js" fn ffi_svc_title_sup(self_ : Title) -> @ffi.Js =
  #| (self_) => self_.sup()

///|
extern "js" fn ffi_svc_title_iterator_281474976710661(self_ : Title) -> @ffi.Js =
  #| (self_) => self_.__@iterator@281474976710661()

///|
extern "js" fn ffi_svc_title_pad_start(
  self_ : Title,
  target_length : Int32,
  pad_string : @ffi.Js,
) -> @ffi.Js =
  #| (self_, targetLength, padString) => self_.padStart(targetLength, padString)

///|
extern "js" fn ffi_svc_title_pad_end(
  self_ : Title,
  target_length : Int32,
  pad_string : @ffi.Js,
) -> @ffi.Js =
  #| (self_, targetLength, padString) => self_.padEnd(targetLength, padString)

///|
extern "js" fn ffi_svc_title_trim_end(self_ : Title) -> @ffi.Js =
  #| (self_) => self_.trimEnd()

///|
extern "js" fn ffi_svc_title_trim_start(self_ : Title) -> @ffi.Js =
  #| (self_) => self_.trimStart()

///|
extern "js" fn ffi_svc_title_trim_left(self_ : Title) -> @ffi.Js =
  #| (self_) => self_.trimLeft()

///|
extern "js" fn ffi_svc_title_trim_right(self_ : Title) -> @ffi.Js =
  #| (self_) => self_.trimRight()

///|
extern "js" fn ffi_svc_title_match_all(
  self_ : Title,
  regexp : RegExp,
) -> @ffi.Js =
  #| (self_, regexp) => self_.matchAll(regexp)

///|
extern "js" fn ffi_svc_title_replace_all(
  self_ : Title,
  search_value : TitleReplaceAllSearchValue,
  replace_value : String,
) -> @ffi.Js =
  #| (self_, searchValue, replaceValue) => self_.replaceAll(searchValue, replaceValue)

///|
extern "js" fn ffi_svc_title_at(self_ : Title, index : Int32) -> @ffi.Js =
  #| (self_, index) => self_.at(index)

///|
extern "js" fn ffi_svc_title_is_well_formed(self_ : Title) -> @ffi.Js =
  #| (self_) => self_.isWellFormed()

///|
extern "js" fn ffi_svc_title_to_well_formed(self_ : Title) -> @ffi.Js =
  #| (self_) => self_.toWellFormed()

///|
extern "js" fn ffi_svc_version_to_string(self_ : Version) -> @ffi.Js =
  #| (self_) => self_.toString()

///|
extern "js" fn ffi_svc_version_char_at(self_ : Version, pos : Int32) -> @ffi.Js =
  #| (self_, pos) => self_.charAt(pos)

///|
extern "js" fn ffi_svc_version_char_code_at(
  self_ : Version,
  index : Int32,
) -> @ffi.Js =
  #| (self_, index) => self_.charCodeAt(index)

///|
extern "js" fn ffi_svc_version_index_of(
  self_ : Version,
  search_string : String,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.indexOf(searchString, position)

///|
extern "js" fn ffi_svc_version_last_index_of(
  self_ : Version,
  search_string : String,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.lastIndexOf(searchString, position)

///|
extern "js" fn ffi_svc_version_locale_compare(
  self_ : Version,
  that : String,
) -> @ffi.Js =
  #| (self_, that) => self_.localeCompare(that)

///|
extern "js" fn ffi_svc_version_match_(
  self_ : Version,
  regexp : VersionMatchRegexp,
) -> @ffi.Js =
  #| (self_, regexp) => self_.match(regexp)

///|
extern "js" fn ffi_svc_version_replace(
  self_ : Version,
  search_value : VersionReplaceSearchValue,
  replace_value : String,
) -> @ffi.Js =
  #| (self_, searchValue, replaceValue) => self_.replace(searchValue, replaceValue)

///|
extern "js" fn ffi_svc_version_search(
  self_ : Version,
  regexp : VersionSearchRegexp,
) -> @ffi.Js =
  #| (self_, regexp) => self_.search(regexp)

///|
extern "js" fn ffi_svc_version_slice(
  self_ : Version,
  start : @ffi.Js,
  end : @ffi.Js,
) -> @ffi.Js =
  #| (self_, start, end) => self_.slice(start, end)

///|
extern "js" fn ffi_svc_version_split(
  self_ : Version,
  separator : VersionSplitSeparator,
  limit : @ffi.Js,
) -> @ffi.Js =
  #| (self_, separator, limit) => self_.split(separator, limit)

///|
extern "js" fn ffi_svc_version_substring(
  self_ : Version,
  start : Int32,
  end : @ffi.Js,
) -> @ffi.Js =
  #| (self_, start, end) => self_.substring(start, end)

///|
extern "js" fn ffi_svc_version_to_lower_case(self_ : Version) -> @ffi.Js =
  #| (self_) => self_.toLowerCase()

///|
extern "js" fn ffi_svc_version_to_locale_lower_case(
  self_ : Version,
  locales : @ffi.Js,
) -> @ffi.Js =
  #| (self_, locales) => self_.toLocaleLowerCase(locales)

///|
extern "js" fn ffi_svc_version_to_upper_case(self_ : Version) -> @ffi.Js =
  #| (self_) => self_.toUpperCase()

///|
extern "js" fn ffi_svc_version_to_locale_upper_case(
  self_ : Version,
  locales : @ffi.Js,
) -> @ffi.Js =
  #| (self_, locales) => self_.toLocaleUpperCase(locales)

///|
extern "js" fn ffi_svc_version_trim(self_ : Version) -> @ffi.Js =
  #| (self_) => self_.trim()

///|
extern "js" fn ffi_svc_version_substr(
  self_ : Version,
  from : Int32,
  length : @ffi.Js,
) -> @ffi.Js =
  #| (self_, from, length) => self_.substr(from, length)

///|
extern "js" fn ffi_svc_version_value_of(self_ : Version) -> @ffi.Js =
  #| (self_) => self_.valueOf()

///|
extern "js" fn ffi_svc_version_code_point_at(
  self_ : Version,
  pos : Int32,
) -> @ffi.Js =
  #| (self_, pos) => self_.codePointAt(pos)

///|
extern "js" fn ffi_svc_version_includes(
  self_ : Version,
  search_string : String,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.includes(searchString, position)

///|
extern "js" fn ffi_svc_version_ends_with(
  self_ : Version,
  search_string : String,
  end_position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, endPosition) => self_.endsWith(searchString, endPosition)

///|
extern "js" fn ffi_svc_version_normalize(
  self_ : Version,
  form : String,
) -> @ffi.Js =
  #| (self_, form) => self_.normalize(form)

///|
extern "js" fn ffi_svc_version_repeat(
  self_ : Version,
  count : Int32,
) -> @ffi.Js =
  #| (self_, count) => self_.repeat(count)

///|
extern "js" fn ffi_svc_version_starts_with(
  self_ : Version,
  search_string : String,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.startsWith(searchString, position)

///|
extern "js" fn ffi_svc_version_anchor(
  self_ : Version,
  name : String,
) -> @ffi.Js =
  #| (self_, name) => self_.anchor(name)

///|
extern "js" fn ffi_svc_version_big(self_ : Version) -> @ffi.Js =
  #| (self_) => self_.big()

///|
extern "js" fn ffi_svc_version_blink(self_ : Version) -> @ffi.Js =
  #| (self_) => self_.blink()

///|
extern "js" fn ffi_svc_version_bold(self_ : Version) -> @ffi.Js =
  #| (self_) => self_.bold()

///|
extern "js" fn ffi_svc_version_fixed(self_ : Version) -> @ffi.Js =
  #| (self_) => self_.fixed()

///|
extern "js" fn ffi_svc_version_fontcolor(
  self_ : Version,
  color : String,
) -> @ffi.Js =
  #| (self_, color) => self_.fontcolor(color)

///|
extern "js" fn ffi_svc_version_fontsize(
  self_ : Version,
  size : Int32,
) -> @ffi.Js =
  #| (self_, size) => self_.fontsize(size)

///|
extern "js" fn ffi_svc_version_italics(self_ : Version) -> @ffi.Js =
  #| (self_) => self_.italics()

///|
extern "js" fn ffi_svc_version_link(self_ : Version, url : String) -> @ffi.Js =
  #| (self_, url) => self_.link(url)

///|
extern "js" fn ffi_svc_version_small(self_ : Version) -> @ffi.Js =
  #| (self_) => self_.small()

///|
extern "js" fn ffi_svc_version_strike(self_ : Version) -> @ffi.Js =
  #| (self_) => self_.strike()

///|
extern "js" fn ffi_svc_version_sub(self_ : Version) -> @ffi.Js =
  #| (self_) => self_.sub()

///|
extern "js" fn ffi_svc_version_sup(self_ : Version) -> @ffi.Js =
  #| (self_) => self_.sup()

///|
extern "js" fn ffi_svc_version_iterator_281474976710661(
  self_ : Version,
) -> @ffi.Js =
  #| (self_) => self_.__@iterator@281474976710661()

///|
extern "js" fn ffi_svc_version_pad_start(
  self_ : Version,
  target_length : Int32,
  pad_string : @ffi.Js,
) -> @ffi.Js =
  #| (self_, targetLength, padString) => self_.padStart(targetLength, padString)

///|
extern "js" fn ffi_svc_version_pad_end(
  self_ : Version,
  target_length : Int32,
  pad_string : @ffi.Js,
) -> @ffi.Js =
  #| (self_, targetLength, padString) => self_.padEnd(targetLength, padString)

///|
extern "js" fn ffi_svc_version_trim_end(self_ : Version) -> @ffi.Js =
  #| (self_) => self_.trimEnd()

///|
extern "js" fn ffi_svc_version_trim_start(self_ : Version) -> @ffi.Js =
  #| (self_) => self_.trimStart()

///|
extern "js" fn ffi_svc_version_trim_left(self_ : Version) -> @ffi.Js =
  #| (self_) => self_.trimLeft()

///|
extern "js" fn ffi_svc_version_trim_right(self_ : Version) -> @ffi.Js =
  #| (self_) => self_.trimRight()

///|
extern "js" fn ffi_svc_version_match_all(
  self_ : Version,
  regexp : RegExp,
) -> @ffi.Js =
  #| (self_, regexp) => self_.matchAll(regexp)

///|
extern "js" fn ffi_svc_version_replace_all(
  self_ : Version,
  search_value : VersionReplaceAllSearchValue,
  replace_value : String,
) -> @ffi.Js =
  #| (self_, searchValue, replaceValue) => self_.replaceAll(searchValue, replaceValue)

///|
extern "js" fn ffi_svc_version_at(self_ : Version, index : Int32) -> @ffi.Js =
  #| (self_, index) => self_.at(index)

///|
extern "js" fn ffi_svc_version_is_well_formed(self_ : Version) -> @ffi.Js =
  #| (self_) => self_.isWellFormed()

///|
extern "js" fn ffi_svc_version_to_well_formed(self_ : Version) -> @ffi.Js =
  #| (self_) => self_.toWellFormed()

///|
extern "js" fn ffi_svc_description_to_string(self_ : Description) -> @ffi.Js =
  #| (self_) => self_.toString()

///|
extern "js" fn ffi_svc_description_char_at(
  self_ : Description,
  pos : Int32,
) -> @ffi.Js =
  #| (self_, pos) => self_.charAt(pos)

///|
extern "js" fn ffi_svc_description_char_code_at(
  self_ : Description,
  index : Int32,
) -> @ffi.Js =
  #| (self_, index) => self_.charCodeAt(index)

///|
extern "js" fn ffi_svc_description_index_of(
  self_ : Description,
  search_string : String,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.indexOf(searchString, position)

///|
extern "js" fn ffi_svc_description_last_index_of(
  self_ : Description,
  search_string : String,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.lastIndexOf(searchString, position)

///|
extern "js" fn ffi_svc_description_locale_compare(
  self_ : Description,
  that : String,
) -> @ffi.Js =
  #| (self_, that) => self_.localeCompare(that)

///|
extern "js" fn ffi_svc_description_match_(
  self_ : Description,
  regexp : DescriptionMatchRegexp,
) -> @ffi.Js =
  #| (self_, regexp) => self_.match(regexp)

///|
extern "js" fn ffi_svc_description_replace(
  self_ : Description,
  search_value : DescriptionReplaceSearchValue,
  replace_value : String,
) -> @ffi.Js =
  #| (self_, searchValue, replaceValue) => self_.replace(searchValue, replaceValue)

///|
extern "js" fn ffi_svc_description_search(
  self_ : Description,
  regexp : DescriptionSearchRegexp,
) -> @ffi.Js =
  #| (self_, regexp) => self_.search(regexp)

///|
extern "js" fn ffi_svc_description_slice(
  self_ : Description,
  start : @ffi.Js,
  end : @ffi.Js,
) -> @ffi.Js =
  #| (self_, start, end) => self_.slice(start, end)

///|
extern "js" fn ffi_svc_description_split(
  self_ : Description,
  separator : DescriptionSplitSeparator,
  limit : @ffi.Js,
) -> @ffi.Js =
  #| (self_, separator, limit) => self_.split(separator, limit)

///|
extern "js" fn ffi_svc_description_substring(
  self_ : Description,
  start : Int32,
  end : @ffi.Js,
) -> @ffi.Js =
  #| (self_, start, end) => self_.substring(start, end)

///|
extern "js" fn ffi_svc_description_to_lower_case(
  self_ : Description,
) -> @ffi.Js =
  #| (self_) => self_.toLowerCase()

///|
extern "js" fn ffi_svc_description_to_locale_lower_case(
  self_ : Description,
  locales : @ffi.Js,
) -> @ffi.Js =
  #| (self_, locales) => self_.toLocaleLowerCase(locales)

///|
extern "js" fn ffi_svc_description_to_upper_case(
  self_ : Description,
) -> @ffi.Js =
  #| (self_) => self_.toUpperCase()

///|
extern "js" fn ffi_svc_description_to_locale_upper_case(
  self_ : Description,
  locales : @ffi.Js,
) -> @ffi.Js =
  #| (self_, locales) => self_.toLocaleUpperCase(locales)

///|
extern "js" fn ffi_svc_description_trim(self_ : Description) -> @ffi.Js =
  #| (self_) => self_.trim()

///|
extern "js" fn ffi_svc_description_substr(
  self_ : Description,
  from : Int32,
  length : @ffi.Js,
) -> @ffi.Js =
  #| (self_, from, length) => self_.substr(from, length)

///|
extern "js" fn ffi_svc_description_value_of(self_ : Description) -> @ffi.Js =
  #| (self_) => self_.valueOf()

///|
extern "js" fn ffi_svc_description_code_point_at(
  self_ : Description,
  pos : Int32,
) -> @ffi.Js =
  #| (self_, pos) => self_.codePointAt(pos)

///|
extern "js" fn ffi_svc_description_includes(
  self_ : Description,
  search_string : String,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.includes(searchString, position)

///|
extern "js" fn ffi_svc_description_ends_with(
  self_ : Description,
  search_string : String,
  end_position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, endPosition) => self_.endsWith(searchString, endPosition)

///|
extern "js" fn ffi_svc_description_normalize(
  self_ : Description,
  form : String,
) -> @ffi.Js =
  #| (self_, form) => self_.normalize(form)

///|
extern "js" fn ffi_svc_description_repeat(
  self_ : Description,
  count : Int32,
) -> @ffi.Js =
  #| (self_, count) => self_.repeat(count)

///|
extern "js" fn ffi_svc_description_starts_with(
  self_ : Description,
  search_string : String,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.startsWith(searchString, position)

///|
extern "js" fn ffi_svc_description_anchor(
  self_ : Description,
  name : String,
) -> @ffi.Js =
  #| (self_, name) => self_.anchor(name)

///|
extern "js" fn ffi_svc_description_big(self_ : Description) -> @ffi.Js =
  #| (self_) => self_.big()

///|
extern "js" fn ffi_svc_description_blink(self_ : Description) -> @ffi.Js =
  #| (self_) => self_.blink()

///|
extern "js" fn ffi_svc_description_bold(self_ : Description) -> @ffi.Js =
  #| (self_) => self_.bold()

///|
extern "js" fn ffi_svc_description_fixed(self_ : Description) -> @ffi.Js =
  #| (self_) => self_.fixed()

///|
extern "js" fn ffi_svc_description_fontcolor(
  self_ : Description,
  color : String,
) -> @ffi.Js =
  #| (self_, color) => self_.fontcolor(color)

///|
extern "js" fn ffi_svc_description_fontsize(
  self_ : Description,
  size : Int32,
) -> @ffi.Js =
  #| (self_, size) => self_.fontsize(size)

///|
extern "js" fn ffi_svc_description_italics(self_ : Description) -> @ffi.Js =
  #| (self_) => self_.italics()

///|
extern "js" fn ffi_svc_description_link(
  self_ : Description,
  url : String,
) -> @ffi.Js =
  #| (self_, url) => self_.link(url)

///|
extern "js" fn ffi_svc_description_small(self_ : Description) -> @ffi.Js =
  #| (self_) => self_.small()

///|
extern "js" fn ffi_svc_description_strike(self_ : Description) -> @ffi.Js =
  #| (self_) => self_.strike()

///|
extern "js" fn ffi_svc_description_sub(self_ : Description) -> @ffi.Js =
  #| (self_) => self_.sub()

///|
extern "js" fn ffi_svc_description_sup(self_ : Description) -> @ffi.Js =
  #| (self_) => self_.sup()

///|
extern "js" fn ffi_svc_description_iterator_281474976710661(
  self_ : Description,
) -> @ffi.Js =
  #| (self_) => self_.__@iterator@281474976710661()

///|
extern "js" fn ffi_svc_description_pad_start(
  self_ : Description,
  target_length : Int32,
  pad_string : @ffi.Js,
) -> @ffi.Js =
  #| (self_, targetLength, padString) => self_.padStart(targetLength, padString)

///|
extern "js" fn ffi_svc_description_pad_end(
  self_ : Description,
  target_length : Int32,
  pad_string : @ffi.Js,
) -> @ffi.Js =
  #| (self_, targetLength, padString) => self_.padEnd(targetLength, padString)

///|
extern "js" fn ffi_svc_description_trim_end(self_ : Description) -> @ffi.Js =
  #| (self_) => self_.trimEnd()

///|
extern "js" fn ffi_svc_description_trim_start(self_ : Description) -> @ffi.Js =
  #| (self_) => self_.trimStart()

///|
extern "js" fn ffi_svc_description_trim_left(self_ : Description) -> @ffi.Js =
  #| (self_) => self_.trimLeft()

///|
extern "js" fn ffi_svc_description_trim_right(self_ : Description) -> @ffi.Js =
  #| (self_) => self_.trimRight()

///|
extern "js" fn ffi_svc_description_match_all(
  self_ : Description,
  regexp : RegExp,
) -> @ffi.Js =
  #| (self_, regexp) => self_.matchAll(regexp)

///|
extern "js" fn ffi_svc_description_replace_all(
  self_ : Description,
  search_value : DescriptionReplaceAllSearchValue,
  replace_value : String,
) -> @ffi.Js =
  #| (self_, searchValue, replaceValue) => self_.replaceAll(searchValue, replaceValue)

///|
extern "js" fn ffi_svc_description_at(
  self_ : Description,
  index : Int32,
) -> @ffi.Js =
  #| (self_, index) => self_.at(index)

///|
extern "js" fn ffi_svc_description_is_well_formed(
  self_ : Description,
) -> @ffi.Js =
  #| (self_) => self_.isWellFormed()

///|
extern "js" fn ffi_svc_description_to_well_formed(
  self_ : Description,
) -> @ffi.Js =
  #| (self_) => self_.toWellFormed()

///|
extern "js" fn ffi_svc_servers_to_string(self_ : Servers) -> @ffi.Js =
  #| (self_) => self_.toString()

///|
extern "js" fn ffi_svc_servers_to_locale_string(self_ : Servers) -> @ffi.Js =
  #| (self_) => self_.toLocaleString()

///|
extern "js" fn ffi_svc_servers_join(
  self_ : Servers,
  separator : @ffi.Js,
) -> @ffi.Js =
  #| (self_, separator) => self_.join(separator)

///|
extern "js" fn ffi_svc_servers_slice(
  self_ : Servers,
  start : @ffi.Js,
  end : @ffi.Js,
) -> @ffi.Js =
  #| (self_, start, end) => self_.slice(start, end)

///|
extern "js" fn ffi_svc_servers_index_of(
  self_ : Servers,
  search_element : OpenAPISpecServer,
  from_index : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchElement, fromIndex) => self_.indexOf(searchElement, fromIndex)

///|
extern "js" fn ffi_svc_servers_last_index_of(
  self_ : Servers,
  search_element : OpenAPISpecServer,
  from_index : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchElement, fromIndex) => self_.lastIndexOf(searchElement, fromIndex)

///|
extern "js" fn ffi_svc_servers_every(
  self_ : Servers,
  predicate : ServersEveryPredicate,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, predicate, thisArg) => self_.every(predicate, thisArg)

///|
extern "js" fn ffi_svc_servers_some(
  self_ : Servers,
  predicate : ServersSomePredicate,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, predicate, thisArg) => self_.some(predicate, thisArg)

///|
extern "js" fn ffi_svc_servers_for_each(
  self_ : Servers,
  callbackfn : ServersForEachCallbackfn,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, callbackfn, thisArg) => self_.forEach(callbackfn, thisArg)

///|
extern "js" fn ffi_svc_servers_map(
  self_ : Servers,
  callbackfn : ServersMapCallbackfn,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, callbackfn, thisArg) => self_.map(callbackfn, thisArg)

///|
extern "js" fn ffi_svc_servers_filter(
  self_ : Servers,
  predicate : ServersFilterPredicate,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, predicate, thisArg) => self_.filter(predicate, thisArg)

///|
extern "js" fn ffi_svc_servers_reduce(
  self_ : Servers,
  callbackfn : ServersReduceCallbackfn,
) -> @ffi.Js =
  #| (self_, callbackfn) => self_.reduce(callbackfn)

///|
extern "js" fn ffi_svc_servers_reduce_right(
  self_ : Servers,
  callbackfn : ServersReduceRightCallbackfn,
) -> @ffi.Js =
  #| (self_, callbackfn) => self_.reduceRight(callbackfn)

///|
extern "js" fn ffi_svc_servers_find(
  self_ : Servers,
  predicate : ServersFindPredicate,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, predicate, thisArg) => self_.find(predicate, thisArg)

///|
extern "js" fn ffi_svc_servers_find_index(
  self_ : Servers,
  predicate : ServersFindIndexPredicate,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, predicate, thisArg) => self_.findIndex(predicate, thisArg)

///|
extern "js" fn ffi_svc_servers_iterator_281474976710661(
  self_ : Servers,
) -> @ffi.Js =
  #| (self_) => self_.__@iterator@281474976710661()

///|
extern "js" fn ffi_svc_servers_entries(self_ : Servers) -> @ffi.Js =
  #| (self_) => self_.entries()

///|
extern "js" fn ffi_svc_servers_keys(self_ : Servers) -> @ffi.Js =
  #| (self_) => self_.keys()

///|
extern "js" fn ffi_svc_servers_values(self_ : Servers) -> @ffi.Js =
  #| (self_) => self_.values()

///|
extern "js" fn ffi_svc_servers_includes(
  self_ : Servers,
  search_element : OpenAPISpecServer,
  from_index : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchElement, fromIndex) => self_.includes(searchElement, fromIndex)

///|
extern "js" fn ffi_svc_servers_flat_map(
  self_ : Servers,
  callback : ServersFlatMapCallback,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, callback, thisArg) => self_.flatMap(callback, thisArg)

///|
extern "js" fn ffi_svc_servers_flat(
  self_ : Servers,
  depth : @ffi.Js,
) -> @ffi.Js =
  #| (self_, depth) => self_.flat(depth)

///|
extern "js" fn ffi_svc_servers_at(self_ : Servers, index : Int32) -> @ffi.Js =
  #| (self_, index) => self_.at(index)

///|
extern "js" fn ffi_svc_servers_find_last(
  self_ : Servers,
  predicate : ServersFindLastPredicate,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, predicate, thisArg) => self_.findLast(predicate, thisArg)

///|
extern "js" fn ffi_svc_servers_find_last_index(
  self_ : Servers,
  predicate : ServersFindLastIndexPredicate,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, predicate, thisArg) => self_.findLastIndex(predicate, thisArg)

///|
extern "js" fn ffi_svc_servers_to_reversed(self_ : Servers) -> @ffi.Js =
  #| (self_) => self_.toReversed()

///|
extern "js" fn ffi_svc_servers_to_sorted(
  self_ : Servers,
  compare_fn : @ffi.Js,
) -> @ffi.Js =
  #| (self_, compareFn) => self_.toSorted(compareFn)

///|
extern "js" fn ffi_svc_servers_with_(
  self_ : Servers,
  index : Int32,
  value : OpenAPISpecServer,
) -> @ffi.Js =
  #| (self_, index, value) => self_.with(index, value)

///|
extern "js" fn ffi_svc_format_to_string(self_ : Format) -> @ffi.Js =
  #| (self_) => self_.toString()

///|
extern "js" fn ffi_svc_format_char_at(self_ : Format, pos : Int32) -> @ffi.Js =
  #| (self_, pos) => self_.charAt(pos)

///|
extern "js" fn ffi_svc_format_char_code_at(
  self_ : Format,
  index : Int32,
) -> @ffi.Js =
  #| (self_, index) => self_.charCodeAt(index)

///|
extern "js" fn ffi_svc_format_index_of(
  self_ : Format,
  search_string : String,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.indexOf(searchString, position)

///|
extern "js" fn ffi_svc_format_last_index_of(
  self_ : Format,
  search_string : String,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.lastIndexOf(searchString, position)

///|
extern "js" fn ffi_svc_format_locale_compare(
  self_ : Format,
  that : String,
) -> @ffi.Js =
  #| (self_, that) => self_.localeCompare(that)

///|
extern "js" fn ffi_svc_format_match_(
  self_ : Format,
  regexp : FormatMatchRegexp,
) -> @ffi.Js =
  #| (self_, regexp) => self_.match(regexp)

///|
extern "js" fn ffi_svc_format_replace(
  self_ : Format,
  search_value : FormatReplaceSearchValue,
  replace_value : String,
) -> @ffi.Js =
  #| (self_, searchValue, replaceValue) => self_.replace(searchValue, replaceValue)

///|
extern "js" fn ffi_svc_format_search(
  self_ : Format,
  regexp : FormatSearchRegexp,
) -> @ffi.Js =
  #| (self_, regexp) => self_.search(regexp)

///|
extern "js" fn ffi_svc_format_slice(
  self_ : Format,
  start : @ffi.Js,
  end : @ffi.Js,
) -> @ffi.Js =
  #| (self_, start, end) => self_.slice(start, end)

///|
extern "js" fn ffi_svc_format_split(
  self_ : Format,
  separator : FormatSplitSeparator,
  limit : @ffi.Js,
) -> @ffi.Js =
  #| (self_, separator, limit) => self_.split(separator, limit)

///|
extern "js" fn ffi_svc_format_substring(
  self_ : Format,
  start : Int32,
  end : @ffi.Js,
) -> @ffi.Js =
  #| (self_, start, end) => self_.substring(start, end)

///|
extern "js" fn ffi_svc_format_to_lower_case(self_ : Format) -> @ffi.Js =
  #| (self_) => self_.toLowerCase()

///|
extern "js" fn ffi_svc_format_to_locale_lower_case(
  self_ : Format,
  locales : @ffi.Js,
) -> @ffi.Js =
  #| (self_, locales) => self_.toLocaleLowerCase(locales)

///|
extern "js" fn ffi_svc_format_to_upper_case(self_ : Format) -> @ffi.Js =
  #| (self_) => self_.toUpperCase()

///|
extern "js" fn ffi_svc_format_to_locale_upper_case(
  self_ : Format,
  locales : @ffi.Js,
) -> @ffi.Js =
  #| (self_, locales) => self_.toLocaleUpperCase(locales)

///|
extern "js" fn ffi_svc_format_trim(self_ : Format) -> @ffi.Js =
  #| (self_) => self_.trim()

///|
extern "js" fn ffi_svc_format_substr(
  self_ : Format,
  from : Int32,
  length : @ffi.Js,
) -> @ffi.Js =
  #| (self_, from, length) => self_.substr(from, length)

///|
extern "js" fn ffi_svc_format_value_of(self_ : Format) -> @ffi.Js =
  #| (self_) => self_.valueOf()

///|
extern "js" fn ffi_svc_format_code_point_at(
  self_ : Format,
  pos : Int32,
) -> @ffi.Js =
  #| (self_, pos) => self_.codePointAt(pos)

///|
extern "js" fn ffi_svc_format_includes(
  self_ : Format,
  search_string : String,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.includes(searchString, position)

///|
extern "js" fn ffi_svc_format_ends_with(
  self_ : Format,
  search_string : String,
  end_position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, endPosition) => self_.endsWith(searchString, endPosition)

///|
extern "js" fn ffi_svc_format_normalize(
  self_ : Format,
  form : String,
) -> @ffi.Js =
  #| (self_, form) => self_.normalize(form)

///|
extern "js" fn ffi_svc_format_repeat(self_ : Format, count : Int32) -> @ffi.Js =
  #| (self_, count) => self_.repeat(count)

///|
extern "js" fn ffi_svc_format_starts_with(
  self_ : Format,
  search_string : String,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.startsWith(searchString, position)

///|
extern "js" fn ffi_svc_format_anchor(self_ : Format, name : String) -> @ffi.Js =
  #| (self_, name) => self_.anchor(name)

///|
extern "js" fn ffi_svc_format_big(self_ : Format) -> @ffi.Js =
  #| (self_) => self_.big()

///|
extern "js" fn ffi_svc_format_blink(self_ : Format) -> @ffi.Js =
  #| (self_) => self_.blink()

///|
extern "js" fn ffi_svc_format_bold(self_ : Format) -> @ffi.Js =
  #| (self_) => self_.bold()

///|
extern "js" fn ffi_svc_format_fixed(self_ : Format) -> @ffi.Js =
  #| (self_) => self_.fixed()

///|
extern "js" fn ffi_svc_format_fontcolor(
  self_ : Format,
  color : String,
) -> @ffi.Js =
  #| (self_, color) => self_.fontcolor(color)

///|
extern "js" fn ffi_svc_format_fontsize(self_ : Format, size : Int32) -> @ffi.Js =
  #| (self_, size) => self_.fontsize(size)

///|
extern "js" fn ffi_svc_format_italics(self_ : Format) -> @ffi.Js =
  #| (self_) => self_.italics()

///|
extern "js" fn ffi_svc_format_link(self_ : Format, url : String) -> @ffi.Js =
  #| (self_, url) => self_.link(url)

///|
extern "js" fn ffi_svc_format_small(self_ : Format) -> @ffi.Js =
  #| (self_) => self_.small()

///|
extern "js" fn ffi_svc_format_strike(self_ : Format) -> @ffi.Js =
  #| (self_) => self_.strike()

///|
extern "js" fn ffi_svc_format_sub(self_ : Format) -> @ffi.Js =
  #| (self_) => self_.sub()

///|
extern "js" fn ffi_svc_format_sup(self_ : Format) -> @ffi.Js =
  #| (self_) => self_.sup()

///|
extern "js" fn ffi_svc_format_iterator_281474976710661(
  self_ : Format,
) -> @ffi.Js =
  #| (self_) => self_.__@iterator@281474976710661()

///|
extern "js" fn ffi_svc_format_pad_start(
  self_ : Format,
  target_length : Int32,
  pad_string : @ffi.Js,
) -> @ffi.Js =
  #| (self_, targetLength, padString) => self_.padStart(targetLength, padString)

///|
extern "js" fn ffi_svc_format_pad_end(
  self_ : Format,
  target_length : Int32,
  pad_string : @ffi.Js,
) -> @ffi.Js =
  #| (self_, targetLength, padString) => self_.padEnd(targetLength, padString)

///|
extern "js" fn ffi_svc_format_trim_end(self_ : Format) -> @ffi.Js =
  #| (self_) => self_.trimEnd()

///|
extern "js" fn ffi_svc_format_trim_start(self_ : Format) -> @ffi.Js =
  #| (self_) => self_.trimStart()

///|
extern "js" fn ffi_svc_format_trim_left(self_ : Format) -> @ffi.Js =
  #| (self_) => self_.trimLeft()

///|
extern "js" fn ffi_svc_format_trim_right(self_ : Format) -> @ffi.Js =
  #| (self_) => self_.trimRight()

///|
extern "js" fn ffi_svc_format_match_all(
  self_ : Format,
  regexp : RegExp,
) -> @ffi.Js =
  #| (self_, regexp) => self_.matchAll(regexp)

///|
extern "js" fn ffi_svc_format_replace_all(
  self_ : Format,
  search_value : FormatReplaceAllSearchValue,
  replace_value : String,
) -> @ffi.Js =
  #| (self_, searchValue, replaceValue) => self_.replaceAll(searchValue, replaceValue)

///|
extern "js" fn ffi_svc_format_at(self_ : Format, index : Int32) -> @ffi.Js =
  #| (self_, index) => self_.at(index)

///|
extern "js" fn ffi_svc_format_is_well_formed(self_ : Format) -> @ffi.Js =
  #| (self_) => self_.isWellFormed()

///|
extern "js" fn ffi_svc_format_to_well_formed(self_ : Format) -> @ffi.Js =
  #| (self_) => self_.toWellFormed()

///|
extern "js" fn ffi_svc_summary_to_string(self_ : Summary) -> @ffi.Js =
  #| (self_) => self_.toString()

///|
extern "js" fn ffi_svc_summary_char_at(self_ : Summary, pos : Int32) -> @ffi.Js =
  #| (self_, pos) => self_.charAt(pos)

///|
extern "js" fn ffi_svc_summary_char_code_at(
  self_ : Summary,
  index : Int32,
) -> @ffi.Js =
  #| (self_, index) => self_.charCodeAt(index)

///|
extern "js" fn ffi_svc_summary_index_of(
  self_ : Summary,
  search_string : String,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.indexOf(searchString, position)

///|
extern "js" fn ffi_svc_summary_last_index_of(
  self_ : Summary,
  search_string : String,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.lastIndexOf(searchString, position)

///|
extern "js" fn ffi_svc_summary_locale_compare(
  self_ : Summary,
  that : String,
) -> @ffi.Js =
  #| (self_, that) => self_.localeCompare(that)

///|
extern "js" fn ffi_svc_summary_match_(
  self_ : Summary,
  regexp : SummaryMatchRegexp,
) -> @ffi.Js =
  #| (self_, regexp) => self_.match(regexp)

///|
extern "js" fn ffi_svc_summary_replace(
  self_ : Summary,
  search_value : SummaryReplaceSearchValue,
  replace_value : String,
) -> @ffi.Js =
  #| (self_, searchValue, replaceValue) => self_.replace(searchValue, replaceValue)

///|
extern "js" fn ffi_svc_summary_search(
  self_ : Summary,
  regexp : SummarySearchRegexp,
) -> @ffi.Js =
  #| (self_, regexp) => self_.search(regexp)

///|
extern "js" fn ffi_svc_summary_slice(
  self_ : Summary,
  start : @ffi.Js,
  end : @ffi.Js,
) -> @ffi.Js =
  #| (self_, start, end) => self_.slice(start, end)

///|
extern "js" fn ffi_svc_summary_split(
  self_ : Summary,
  separator : SummarySplitSeparator,
  limit : @ffi.Js,
) -> @ffi.Js =
  #| (self_, separator, limit) => self_.split(separator, limit)

///|
extern "js" fn ffi_svc_summary_substring(
  self_ : Summary,
  start : Int32,
  end : @ffi.Js,
) -> @ffi.Js =
  #| (self_, start, end) => self_.substring(start, end)

///|
extern "js" fn ffi_svc_summary_to_lower_case(self_ : Summary) -> @ffi.Js =
  #| (self_) => self_.toLowerCase()

///|
extern "js" fn ffi_svc_summary_to_locale_lower_case(
  self_ : Summary,
  locales : @ffi.Js,
) -> @ffi.Js =
  #| (self_, locales) => self_.toLocaleLowerCase(locales)

///|
extern "js" fn ffi_svc_summary_to_upper_case(self_ : Summary) -> @ffi.Js =
  #| (self_) => self_.toUpperCase()

///|
extern "js" fn ffi_svc_summary_to_locale_upper_case(
  self_ : Summary,
  locales : @ffi.Js,
) -> @ffi.Js =
  #| (self_, locales) => self_.toLocaleUpperCase(locales)

///|
extern "js" fn ffi_svc_summary_trim(self_ : Summary) -> @ffi.Js =
  #| (self_) => self_.trim()

///|
extern "js" fn ffi_svc_summary_substr(
  self_ : Summary,
  from : Int32,
  length : @ffi.Js,
) -> @ffi.Js =
  #| (self_, from, length) => self_.substr(from, length)

///|
extern "js" fn ffi_svc_summary_value_of(self_ : Summary) -> @ffi.Js =
  #| (self_) => self_.valueOf()

///|
extern "js" fn ffi_svc_summary_code_point_at(
  self_ : Summary,
  pos : Int32,
) -> @ffi.Js =
  #| (self_, pos) => self_.codePointAt(pos)

///|
extern "js" fn ffi_svc_summary_includes(
  self_ : Summary,
  search_string : String,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.includes(searchString, position)

///|
extern "js" fn ffi_svc_summary_ends_with(
  self_ : Summary,
  search_string : String,
  end_position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, endPosition) => self_.endsWith(searchString, endPosition)

///|
extern "js" fn ffi_svc_summary_normalize(
  self_ : Summary,
  form : String,
) -> @ffi.Js =
  #| (self_, form) => self_.normalize(form)

///|
extern "js" fn ffi_svc_summary_repeat(
  self_ : Summary,
  count : Int32,
) -> @ffi.Js =
  #| (self_, count) => self_.repeat(count)

///|
extern "js" fn ffi_svc_summary_starts_with(
  self_ : Summary,
  search_string : String,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.startsWith(searchString, position)

///|
extern "js" fn ffi_svc_summary_anchor(
  self_ : Summary,
  name : String,
) -> @ffi.Js =
  #| (self_, name) => self_.anchor(name)

///|
extern "js" fn ffi_svc_summary_big(self_ : Summary) -> @ffi.Js =
  #| (self_) => self_.big()

///|
extern "js" fn ffi_svc_summary_blink(self_ : Summary) -> @ffi.Js =
  #| (self_) => self_.blink()

///|
extern "js" fn ffi_svc_summary_bold(self_ : Summary) -> @ffi.Js =
  #| (self_) => self_.bold()

///|
extern "js" fn ffi_svc_summary_fixed(self_ : Summary) -> @ffi.Js =
  #| (self_) => self_.fixed()

///|
extern "js" fn ffi_svc_summary_fontcolor(
  self_ : Summary,
  color : String,
) -> @ffi.Js =
  #| (self_, color) => self_.fontcolor(color)

///|
extern "js" fn ffi_svc_summary_fontsize(
  self_ : Summary,
  size : Int32,
) -> @ffi.Js =
  #| (self_, size) => self_.fontsize(size)

///|
extern "js" fn ffi_svc_summary_italics(self_ : Summary) -> @ffi.Js =
  #| (self_) => self_.italics()

///|
extern "js" fn ffi_svc_summary_link(self_ : Summary, url : String) -> @ffi.Js =
  #| (self_, url) => self_.link(url)

///|
extern "js" fn ffi_svc_summary_small(self_ : Summary) -> @ffi.Js =
  #| (self_) => self_.small()

///|
extern "js" fn ffi_svc_summary_strike(self_ : Summary) -> @ffi.Js =
  #| (self_) => self_.strike()

///|
extern "js" fn ffi_svc_summary_sub(self_ : Summary) -> @ffi.Js =
  #| (self_) => self_.sub()

///|
extern "js" fn ffi_svc_summary_sup(self_ : Summary) -> @ffi.Js =
  #| (self_) => self_.sup()

///|
extern "js" fn ffi_svc_summary_iterator_281474976710661(
  self_ : Summary,
) -> @ffi.Js =
  #| (self_) => self_.__@iterator@281474976710661()

///|
extern "js" fn ffi_svc_summary_pad_start(
  self_ : Summary,
  target_length : Int32,
  pad_string : @ffi.Js,
) -> @ffi.Js =
  #| (self_, targetLength, padString) => self_.padStart(targetLength, padString)

///|
extern "js" fn ffi_svc_summary_pad_end(
  self_ : Summary,
  target_length : Int32,
  pad_string : @ffi.Js,
) -> @ffi.Js =
  #| (self_, targetLength, padString) => self_.padEnd(targetLength, padString)

///|
extern "js" fn ffi_svc_summary_trim_end(self_ : Summary) -> @ffi.Js =
  #| (self_) => self_.trimEnd()

///|
extern "js" fn ffi_svc_summary_trim_start(self_ : Summary) -> @ffi.Js =
  #| (self_) => self_.trimStart()

///|
extern "js" fn ffi_svc_summary_trim_left(self_ : Summary) -> @ffi.Js =
  #| (self_) => self_.trimLeft()

///|
extern "js" fn ffi_svc_summary_trim_right(self_ : Summary) -> @ffi.Js =
  #| (self_) => self_.trimRight()

///|
extern "js" fn ffi_svc_summary_match_all(
  self_ : Summary,
  regexp : RegExp,
) -> @ffi.Js =
  #| (self_, regexp) => self_.matchAll(regexp)

///|
extern "js" fn ffi_svc_summary_replace_all(
  self_ : Summary,
  search_value : SummaryReplaceAllSearchValue,
  replace_value : String,
) -> @ffi.Js =
  #| (self_, searchValue, replaceValue) => self_.replaceAll(searchValue, replaceValue)

///|
extern "js" fn ffi_svc_summary_at(self_ : Summary, index : Int32) -> @ffi.Js =
  #| (self_, index) => self_.at(index)

///|
extern "js" fn ffi_svc_summary_is_well_formed(self_ : Summary) -> @ffi.Js =
  #| (self_) => self_.isWellFormed()

///|
extern "js" fn ffi_svc_summary_to_well_formed(self_ : Summary) -> @ffi.Js =
  #| (self_) => self_.toWellFormed()

///|
extern "js" fn ffi_svc_deprecated_value_of(self_ : Deprecated) -> @ffi.Js =
  #| (self_) => self_.valueOf()

///|
extern "js" fn ffi_svc_exclude_value_of(self_ : Exclude) -> @ffi.Js =
  #| (self_) => self_.valueOf()

///|
#module("effect/http-api/OpenApi")
extern "js" fn ffi_open_api_annotations(options : @ffi.Js) -> Context = "annotations"

///|
extern "js" fn ffi_svc_http_router_prefixed(
  self_ : HttpRouter,
  prefix : String,
) -> @ffi.Js =
  #| (self_, prefix) => self_.prefixed(prefix)

///|
extern "js" fn ffi_opts_http_router_add_options(
  uninterruptible : @ffi.Js,
  redacted_params : @ffi.Js,
) -> @ffi.Js =
  #| (uninterruptible, redactedParams) => {
  #|   const _o = {};
  #|   if (uninterruptible !== undefined) _o["uninterruptible"] = uninterruptible;
  #|   if (redactedParams !== undefined) _o["redactedParams"] = redactedParams;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_svc_http_router_add(
  self_ : HttpRouter,
  method_ : String,
  path : PathInput,
  handler : HttpRouterAddHandler,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, arg_method, path, handler, options) => self_.add(arg_method, path, handler, options)

///|
extern "js" fn ffi_svc_http_router_add_all(
  self_ : HttpRouter,
  routes : @ffi.Js,
) -> @ffi.Js =
  #| (self_, routes) => self_.addAll(routes)

///|
extern "js" fn ffi_svc_http_router_add_global_middleware(
  self_ : HttpRouter,
  middleware : HttpRouterAddGlobalMiddlewareMiddleware,
) -> @ffi.Js =
  #| (self_, middleware) => self_.addGlobalMiddleware(middleware)

///|
extern "js" fn ffi_svc_http_router_as_http_effect(
  self_ : HttpRouter,
) -> @ffi.Js =
  #| (self_) => self_.asHttpEffect()

///|
#module("effect/http/HttpRouter")
extern "js" fn ffi_http_router_schema_json(
  schema : ConstraintCodec,
  options : @ffi.Js,
) -> @ffi.Js = "schemaJson"

///|
extern "js" fn ffi_opts_http_router_options(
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
#module("effect/http/HttpRouter")
extern "js" fn ffi_http_router_schema_no_body(
  schema : ConstraintCodec,
  options : @ffi.Js,
) -> @ffi.Js = "schemaNoBody"

///|
extern "js" fn ffi_opts_http_router_options_2(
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
#module("effect/http/HttpRouter")
extern "js" fn ffi_http_router_schema_params(
  schema : ConstraintCodec,
  options : @ffi.Js,
) -> @ffi.Js = "schemaParams"

///|
extern "js" fn ffi_opts_http_router_options_3(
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
#module("effect/http/HttpRouter")
extern "js" fn ffi_http_router_schema_path_params(
  schema : ConstraintCodec,
  options : @ffi.Js,
) -> @ffi.Js = "schemaPathParams"

///|
#module("effect/http/HttpRouter")
extern "js" fn ffi_http_router_use_(f : (@ffi.Js) -> @ffi.Js) -> @ffi.Js = "use"

///|
extern "js" fn ffi_opts_http_router_options_4(
  uninterruptible : @ffi.Js,
  redacted_params : @ffi.Js,
) -> @ffi.Js =
  #| (uninterruptible, redactedParams) => {
  #|   const _o = {};
  #|   if (uninterruptible !== undefined) _o["uninterruptible"] = uninterruptible;
  #|   if (redactedParams !== undefined) _o["redactedParams"] = redactedParams;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/http/HttpRouter")
extern "js" fn ffi_http_router_add(
  method_ : String,
  path : PathInput,
  handler : HttpRouterHandler,
  options : @ffi.Js,
) -> @ffi.Js = "add"

///|
extern "js" fn ffi_opts_http_router_options_5(prefix : @ffi.Js) -> @ffi.Js =
  #| (prefix) => {
  #|   const _o = {};
  #|   if (prefix !== undefined) _o["prefix"] = prefix;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/http/HttpRouter")
extern "js" fn ffi_http_router_add_all(
  routes : HttpRouterRoutes,
  options : @ffi.Js,
) -> @ffi.Js = "addAll"

///|
extern "js" fn ffi_http_router_layer() -> @ffi.Js =
  #| () => import("effect/http/HttpRouter").then((m) => m.layer)

///|
#module("effect/http/HttpRouter")
extern "js" fn ffi_http_router_to_http_effect(app_layer : @ffi.Js) -> @ffi.Js = "toHttpEffect"

///|
extern "js" fn ffi_opts_http_router_options_6(
  uninterruptible : @ffi.Js,
  redacted_params : @ffi.Js,
) -> @ffi.Js =
  #| (uninterruptible, redactedParams) => {
  #|   const _o = {};
  #|   if (uninterruptible !== undefined) _o["uninterruptible"] = uninterruptible;
  #|   if (redactedParams !== undefined) _o["redactedParams"] = redactedParams;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/http/HttpRouter")
extern "js" fn ffi_http_router_route(
  method_ : HttpRouterMethod,
  path : PathInput,
  handler : HttpRouterHandler,
  options : @ffi.Js,
) -> Route = "route"

///|
#module("effect/http/HttpRouter")
extern "js" fn ffi_http_router_prefix_path(
  self_ : String,
  prefix : String,
) -> String = "prefixPath"

///|
#module("effect/http/HttpRouter")
extern "js" fn ffi_route_prefix_route(self_ : Route, prefix : String) -> Route = "prefixRoute"

///|
extern "js" fn ffi_opts_http_router_options_7(global : @ffi.Js) -> @ffi.Js =
  #| (global) => {
  #|   const _o = {};
  #|   if (global !== undefined) _o["global"] = global;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/http/HttpRouter")
extern "js" fn ffi_http_router_middleware(
  middleware : @ffi.Js,
  options : @ffi.Js,
) -> HttpRouterMiddlewareOut = "middleware"

///|
#module("effect/http/HttpRouter")
extern "js" fn ffi_http_router_cors(options : @ffi.Js) -> @ffi.Js = "cors"

///|
extern "js" fn ffi_http_router_disable_logger() -> @ffi.Js =
  #| () => import("effect/http/HttpRouter").then((m) => m.disableLogger)

///|
#module("effect/http/HttpRouter")
extern "js" fn ffi_http_router_provide_request(
  layer : @ffi.Js,
) -> HttpRouterProvideRequestOut = "provideRequest"

///|
extern "js" fn ffi_opts_http_router_options_8(
  disable_logger : @ffi.Js,
  disable_listen_log : @ffi.Js,
) -> @ffi.Js =
  #| (disableLogger, disableListenLog) => {
  #|   const _o = {};
  #|   if (disableLogger !== undefined) _o["disableLogger"] = disableLogger;
  #|   if (disableListenLog !== undefined) _o["disableListenLog"] = disableListenLog;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/http/HttpRouter")
extern "js" fn ffi_http_router_serve(
  app_layer : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "serve"

///|
extern "js" fn ffi_svc_http_server_serve(
  self_ : HttpServer,
  effect : @ffi.Js,
) -> @ffi.Js =
  #| (self_, effect) => self_.serve(effect)

///|
#module("effect/http/HttpServer")
extern "js" fn ffi_http_server_make(options : @ffi.Js) -> HttpServerMakeOut = "make"

///|
#module("effect/http/HttpServer")
extern "js" fn ffi_http_server_serve(effect : @ffi.Js) -> @ffi.Js = "serve"

///|
#module("effect/http/HttpServer")
extern "js" fn ffi_http_server_serve_effect(effect : @ffi.Js) -> @ffi.Js = "serveEffect"

///|
#module("effect/http/HttpServer")
extern "js" fn ffi_http_server_format_address(
  address : SocketAddress,
) -> String = "formatAddress"

///|
#module("effect/http/HttpServer")
extern "js" fn ffi_http_server_address_formatted_with(
  f : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "addressFormattedWith"

///|
#module("effect/http/HttpServer")
extern "js" fn ffi_http_server_with_log_address(layer : @ffi.Js) -> @ffi.Js = "withLogAddress"

///|
extern "js" fn ffi_http_server_layer_test_client() -> @ffi.Js =
  #| () => import("effect/http/HttpServer").then((m) => m.layerTestClient)

///|
extern "js" fn ffi_http_server_layer_services() -> @ffi.Js =
  #| () => import("effect/http/HttpServer").then((m) => m.layerServices)
