// Generated FFI declarations by scripts/gen-effect.mjs for HttpApi. Do not edit.

///|
#module("effect/http-api/HttpApi")
extern "js" fn ffi_is_http_api(u : @ffi.Js) -> Bool = "isHttpApi"

///|
#module("effect/http-api/HttpApi")
extern "js" fn ffi_http_api_reflect(self_ : HttpApi, options : @ffi.Js) -> Unit = "reflect"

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
extern "js" fn ffi_security_security_decode(self_ : Security) -> @ffi.Js = "securityDecode"

///|
extern "js" fn ffi_opts_http_api_builder_options(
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
#module("effect/http-api/HttpApiBuilder")
extern "js" fn ffi_builder_security_set_cookie(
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
extern "js" fn ffi_opts_http_api_client_options(base_url : @ffi.Js) -> @ffi.Js =
  #| (baseUrl) => {
  #|   const _o = {};
  #|   if (baseUrl !== undefined) _o["baseUrl"] = baseUrl;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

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
  identifier : @ffi.Js,
  path : @ffi.Js,
  options : @ffi.Js,
) -> HttpApiEndpoint = "head"

///|
#module("effect/http-api/HttpApiEndpoint")
extern "js" fn ffi_endpoint_options(
  identifier : @ffi.Js,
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
extern "js" fn ffi_opts_http_api_schema_options(
  content_type : @ffi.Js,
) -> @ffi.Js =
  #| (contentType) => {
  #|   const _o = {};
  #|   if (contentType !== undefined) _o["contentType"] = contentType;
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
  field_mime_types : @ffi.Js,
) -> @ffi.Js =
  #| (maxParts, fieldMimeTypes) => {
  #|   const _o = {};
  #|   if (maxParts !== undefined) _o["maxParts"] = maxParts;
  #|   if (fieldMimeTypes !== undefined) _o["fieldMimeTypes"] = fieldMimeTypes;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/http-api/HttpApiSchema")
extern "js" fn ffi_schema_as_multipart(
  options : @ffi.Js,
) -> HttpApiSchemaAsMultipartOut = "asMultipart"

///|
#module("effect/http-api/HttpApiSchema")
extern "js" fn ffi_schema_as_multipart_stream(
  options : @ffi.Js,
) -> HttpApiSchemaAsMultipartStreamOut = "asMultipartStream"

///|
#module("effect/http-api/HttpApiSchema")
extern "js" fn ffi_schema_as_json(options : @ffi.Js) -> HttpApiSchemaAsJsonOut = "asJson"

///|
#module("effect/http-api/HttpApiSchema")
extern "js" fn ffi_schema_as_form_url_encoded(
  options : @ffi.Js,
) -> HttpApiSchemaAsFormUrlEncodedOut = "asFormUrlEncoded"

///|
#module("effect/http-api/HttpApiSchema")
extern "js" fn ffi_schema_as_text(options : @ffi.Js) -> HttpApiSchemaAsTextOut = "asText"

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
#module("effect/http-api/OpenApi")
extern "js" fn ffi_open_api_annotations(options : @ffi.Js) -> Context = "annotations"

///|
extern "js" fn ffi_svc_http_router_prefixed(
  self_ : HttpRouter,
  prefix : String,
) -> @ffi.Js =
  #| (self_, prefix) => self_.prefixed(prefix)

///|
extern "js" fn ffi_opts_http_router_options(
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
  handler : HttpRouterHandler,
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
  middleware : HttpRouterMiddleware,
) -> @ffi.Js =
  #| (self_, middleware) => self_.addGlobalMiddleware(middleware)

///|
extern "js" fn ffi_svc_http_router_as_http_effect(
  self_ : HttpRouter,
) -> @ffi.Js =
  #| (self_) => self_.asHttpEffect()

///|
extern "js" fn ffi_opts_http_router_options_2(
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
#module("effect/http/HttpRouter")
extern "js" fn ffi_http_router_schema_json(
  schema : ConstraintCodec,
  options : @ffi.Js,
) -> @ffi.Js = "schemaJson"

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
#module("effect/http/HttpRouter")
extern "js" fn ffi_http_router_schema_no_body(
  schema : ConstraintCodec,
  options : @ffi.Js,
) -> @ffi.Js = "schemaNoBody"

///|
#module("effect/http/HttpRouter")
extern "js" fn ffi_http_router_schema_params(
  schema : ConstraintCodec,
  options : @ffi.Js,
) -> @ffi.Js = "schemaParams"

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
#module("effect/http/HttpRouter")
extern "js" fn ffi_http_router_add(
  method_ : String,
  path : PathInput,
  handler : HttpRouterHandler,
  options : @ffi.Js,
) -> @ffi.Js = "add"

///|
extern "js" fn ffi_opts_http_router_options_3(prefix : @ffi.Js) -> @ffi.Js =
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
#module("effect/http/HttpRouter")
extern "js" fn ffi_http_router_route(
  method_ : String,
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
extern "js" fn ffi_opts_http_router_options_4(
  allowed_origins : @ffi.Js,
  allowed_methods : @ffi.Js,
  allowed_headers : @ffi.Js,
  exposed_headers : @ffi.Js,
  max_age : @ffi.Js,
  credentials : @ffi.Js,
) -> @ffi.Js =
  #| (allowedOrigins, allowedMethods, allowedHeaders, exposedHeaders, maxAge, credentials) => {
  #|   const _o = {};
  #|   if (allowedOrigins !== undefined) _o["allowedOrigins"] = allowedOrigins;
  #|   if (allowedMethods !== undefined) _o["allowedMethods"] = allowedMethods;
  #|   if (allowedHeaders !== undefined) _o["allowedHeaders"] = allowedHeaders;
  #|   if (exposedHeaders !== undefined) _o["exposedHeaders"] = exposedHeaders;
  #|   if (maxAge !== undefined) _o["maxAge"] = maxAge;
  #|   if (credentials !== undefined) _o["credentials"] = credentials;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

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
