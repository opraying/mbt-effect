///|
#module("effect/http-api/HttpApiEndpoint")
extern "js" fn ffi_ep_get(
  name : String,
  path : String,
  options : @ffi.Js,
) -> @ffi.Js = "get"

///|
#module("effect/http-api/HttpApiEndpoint")
extern "js" fn ffi_ep_post(
  name : String,
  path : String,
  options : @ffi.Js,
) -> @ffi.Js = "post"

///|
#module("effect/http-api/HttpApiEndpoint")
extern "js" fn ffi_ep_put(
  name : String,
  path : String,
  options : @ffi.Js,
) -> @ffi.Js = "put"

///|
#module("effect/http-api/HttpApiEndpoint")
extern "js" fn ffi_ep_patch(
  name : String,
  path : String,
  options : @ffi.Js,
) -> @ffi.Js = "patch"

///|
#module("effect/http-api/HttpApiEndpoint")
extern "js" fn ffi_ep_delete(
  name : String,
  path : String,
  options : @ffi.Js,
) -> @ffi.Js = "delete"

///|
#module("effect/http-api/HttpApiGroup")
extern "js" fn ffi_api_group_make(name : String) -> @ffi.Js = "make"

///|
#module("effect/http-api/HttpApi")
extern "js" fn ffi_api_make(name : String) -> @ffi.Js = "make"

///|
#module("effect/http-api/OpenApi")
extern "js" fn ffi_openapi_from_api(api : @ffi.Js) -> @ffi.Js = "fromApi"

///|
#module("effect/http-api/HttpApiBuilder")
extern "js" fn ffi_api_builder_group(
  api : @ffi.Js,
  group_name : String,
  build : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "group"

///|
#module("effect/http-api/HttpApiBuilder")
extern "js" fn ffi_api_builder_layer(api : @ffi.Js) -> @ffi.Js = "layer"

///|
#module("effect/http-api/HttpApiClient")
extern "js" fn ffi_api_client_make(api : @ffi.Js, options : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/http/HttpRouter")
extern "js" fn ffi_router_to_web_handler(layer : @ffi.Js) -> @ffi.Js = "toWebHandler"

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_hc_make(exec : (@ffi.Js) -> @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/http/HttpClientRequest")
extern "js" fn ffi_hreq_to_web(req : @ffi.Js) -> @ffi.Js = "toWeb"

///|
#module("effect/http/HttpClientResponse")
extern "js" fn ffi_hres_from_web(req : @ffi.Js, web : @ffi.Js) -> @ffi.Js = "fromWeb"

///|
#module("effect/Layer")
extern "js" fn ffi_layer_provide_merge(
  self_ : @ffi.Js,
  dep : @ffi.Js,
) -> @ffi.Js = "provideMerge"

///|
extern "js" fn ffi_group_add_ep(group : @ffi.Js, ep : @ffi.Js) -> @ffi.Js =
  #| (group, ep) => group.add(ep)

///|
extern "js" fn ffi_api_add_group(api : @ffi.Js, group : @ffi.Js) -> @ffi.Js =
  #| (api, group) => api.add(group)

///|
extern "js" fn ffi_json_stringify(v : @ffi.Js) -> String =
  #| (v) => JSON.stringify(v) ?? "null"

///|
extern "js" fn ffi_handlers_handle(
  handlers : @ffi.Js,
  ep_name : String,
  fn_js : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js =
  #| (handlers, epName, fnJs) => handlers.handle(epName, fnJs)

///|
extern "js" fn ffi_web_roundtrip_client(
  make_client : ((@ffi.Js) -> @ffi.Js) -> @ffi.Js,
  to_web : (@ffi.Js) -> @ffi.Js,
  from_web : (@ffi.Js, @ffi.Js) -> @ffi.Js,
  flat_map : (@ffi.Js, (@ffi.Js) -> @ffi.Js) -> @ffi.Js,
  map_eff : (@ffi.Js, (@ffi.Js) -> @ffi.Js) -> @ffi.Js,
  promise_eff : (() -> @ffi.Js) -> @ffi.Js,
  web_handler_obj : @ffi.Js,
) -> @ffi.Js =
  #| (makeClient, toWeb, fromWeb, flatMap, mapEff, promiseEff, webObj) =>
  #|   makeClient((req) =>
  #|     flatMap(toWeb(req), (webReq) =>
  #|       mapEff(promiseEff(() => webObj.handler(webReq)), (webRes) => fromWeb(req, webRes))
  #|     )
  #|   )

///|
extern "js" fn ffi_dispose_web_handler(
  promise_eff : (() -> @ffi.Js) -> @ffi.Js,
  web_handler_obj : @ffi.Js,
) -> @ffi.Js =
  #| (promiseEff, webObj) => promiseEff(() => webObj.dispose())

///|
#module("effect/http-api/HttpApiSchema")
extern "js" fn ffi_api_schema_status(code : Int32) -> (@ffi.Js) -> @ffi.Js = "status"

///|
#module("effect/http-api/HttpApiSchema")
extern "js" fn ffi_api_schema_empty(code : Int32) -> @ffi.Js = "Empty"

///|
#module("effect/http-api/HttpApiSchema")
extern "js" fn ffi_api_schema_as_text(
  options : @ffi.Js,
) -> (@ffi.Js) -> @ffi.Js = "asText"

///|
#module("effect/http-api/HttpApiMiddleware")
extern "js" fn ffi_mw_service_factory() -> (String, @ffi.Js) -> @ffi.Js = "Service"

///|
#module("effect/http-api/HttpApiSecurity")
extern "js" fn ffi_sec_http(options : @ffi.Js) -> @ffi.Js = "http"

///|
#module("effect/http-api/HttpApiSecurity")
extern "js" fn ffi_sec_api_key(options : @ffi.Js) -> @ffi.Js = "apiKey"

///|
#module("effect/Redacted")
extern "js" fn ffi_redacted_value(r : @ffi.Js) -> String = "value"

///|
#module("effect/Effect")
extern "js" fn ffi_eff_context_with(f : (@ffi.Js) -> @ffi.Js) -> @ffi.Js = "contextWith"

///|
#module("effect/Effect")
extern "js" fn ffi_eff_provide_context(eff : @ffi.Js, ctx : @ffi.Js) -> @ffi.Js = "provideContext"

///|
#module("effect/Context")
extern "js" fn ffi_ctx_merge(self_ : @ffi.Js, that : @ffi.Js) -> @ffi.Js = "merge"

///|
extern "js" fn ffi_mw_stamp_uid(mw : @ffi.Js, id : String) -> @ffi.Js =
  #| (mw, id) => {
  #|   const sym = Symbol.for("opraying.effect.httpApiMwSeq");
  #|   const n = (globalThis[sym] = (globalThis[sym] || 0) + 1);
  #|   Object.defineProperty(mw, "__mbt_uid", {
  #|     value: `${id}/__mbt_${n}`,
  #|     enumerable: false,
  #|     configurable: false,
  #|   });
  #|   return mw;
  #| }

///|
extern "js" fn ffi_mw_id(mw : @ffi.Js) -> String =
  #| (mw) => String((mw && mw.__mbt_uid) || (mw && mw.key) || "")

///|
extern "js" fn ffi_api_matches_error(
  error_js : @ffi.Js,
  middlewares : FixedArray[@ffi.Js],
  e : @ffi.Js,
  check_schema : (@ffi.Js, @ffi.Js) -> Bool,
) -> Bool =
  #| (errSchema, mws, e, checkSchema) => {
  #|   if (errSchema !== undefined && checkSchema(errSchema, e)) return true;
  #|   for (let i = 0; i < mws.length; i++) {
  #|     const mw = mws[i];
  #|     const me = mw && mw.error;
  #|     if (!me) continue;
  #|     if (typeof me[Symbol.iterator] === "function") {
  #|       for (const s of me) {
  #|         if (s && checkSchema(s, e)) return true;
  #|       }
  #|     } else if (checkSchema(me, e)) {
  #|       return true;
  #|     }
  #|   }
  #|   return false;
  #| }

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_hc_map_request(
  client : @ffi.Js,
  f : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "mapRequest"

///|
#module("effect/http/HttpClientRequest")
extern "js" fn ffi_hreq_set_headers(
  req : @ffi.Js,
  headers : @ffi.Js,
) -> @ffi.Js = "setHeaders"

///|
#module("effect/http/HttpClientError")
extern "js" fn ffi_is_http_client_error(e : @ffi.Js) -> Bool = "isHttpClientError"

///|
#module("effect/Schema")
extern "js" fn ffi_is_schema_error_api(e : @ffi.Js) -> Bool = "isSchemaError"

///|
extern "js" fn ffi_ep_options_full(
  params : @ffi.Js,
  query : @ffi.Js,
  headers : @ffi.Js,
  payload : @ffi.Js,
  success : @ffi.Js,
  error : @ffi.Js,
) -> @ffi.Js =
  #| (params, query, headers, payload, success, error) => {
  #|   const opts = { success };
  #|   if (params !== undefined) opts.params = params;
  #|   if (query !== undefined) opts.query = query;
  #|   if (headers !== undefined) opts.headers = headers;
  #|   if (payload !== undefined) opts.payload = payload;
  #|   if (error !== undefined) opts.error = error;
  #|   return opts;
  #| }

///|
extern "js" fn ffi_ep_prefix(ep : @ffi.Js, pfx : String) -> @ffi.Js =
  #| (ep, pfx) => ep.prefix(pfx)

///|
extern "js" fn ffi_ep_middleware(ep : @ffi.Js, mw : @ffi.Js) -> @ffi.Js =
  #| (ep, mw) => ep.middleware(mw)

///|
extern "js" fn ffi_group_prefix(group : @ffi.Js, pfx : String) -> @ffi.Js =
  #| (group, pfx) => group.prefix(pfx)

///|
extern "js" fn ffi_group_middleware(group : @ffi.Js, mw : @ffi.Js) -> @ffi.Js =
  #| (group, mw) => group.middleware(mw)

///|
extern "js" fn ffi_api_prefix(api : @ffi.Js, pfx : String) -> @ffi.Js =
  #| (api, pfx) => api.prefix(pfx)

///|
extern "js" fn ffi_api_middleware(api : @ffi.Js, mw : @ffi.Js) -> @ffi.Js =
  #| (api, mw) => api.middleware(mw)

///|
extern "js" fn ffi_req_header(req : @ffi.Js, name : String) -> String? =
  #| (req, name) => {
  #|   const h = req && req.request && req.request.headers;
  #|   if (!h) return undefined;
  #|   const v = h[name.toLowerCase()];
  #|   return typeof v === "string" ? v : undefined;
  #| }

///|
extern "js" fn ffi_req_headers_pairs(req : @ffi.Js) -> FixedArray[@ffi.Js] =
  #| (req) => {
  #|   const h = req && req.request && req.request.headers;
  #|   if (!h || typeof h !== "object") return [];
  #|   const out = [];
  #|   for (const k of Object.keys(h)) {
  #|     const v = h[k];
  #|     if (typeof v === "string") out.push([k, v]);
  #|   }
  #|   return out;
  #| }

///|
extern "js" fn ffi_pair_key(p : @ffi.Js) -> String =
  #| (p) => String(p[0])

///|
extern "js" fn ffi_pair_val(p : @ffi.Js) -> String =
  #| (p) => String(p[1])

///|
extern "js" fn ffi_pairs_to_headers_obj(
  keys : FixedArray[String],
  vals : FixedArray[String],
) -> @ffi.Js =
  #| (keys, vals) => {
  #|   const out = {};
  #|   for (let i = 0; i < keys.length; i++) {
  #|     Object.defineProperty(out, keys[i], {
  #|       value: vals[i],
  #|       enumerable: true,
  #|       writable: true,
  #|       configurable: true,
  #|     });
  #|   }
  #|   return out;
  #| }

///|
extern "js" fn ffi_client_opts_full(
  base_url : String?,
  headers_obj : @ffi.Js,
  map_req : (@ffi.Js, (@ffi.Js) -> @ffi.Js) -> @ffi.Js,
  set_hdrs : (@ffi.Js, @ffi.Js) -> @ffi.Js,
) -> @ffi.Js =
  #| (baseUrl, headersObj, mapReq, setHdrs) => {
  #|   const opts = {};
  #|   if (baseUrl !== undefined) opts.baseUrl = baseUrl;
  #|   if (headersObj !== undefined) {
  #|     opts.transformClient = (client) => mapReq(client, (req) => setHdrs(req, headersObj));
  #|   }
  #|   return opts;
  #| }

///|
extern "js" fn ffi_api_client_invoke_full(
  client : @ffi.Js,
  group_name : String,
  ep_name : String,
  params : @ffi.Js,
  query : @ffi.Js,
  payload : @ffi.Js,
  headers : @ffi.Js,
) -> @ffi.Js =
  #| (client, groupName, epName, params, query, payload, headers) => {
  #|   const req = {};
  #|   if (params !== undefined) req.params = params;
  #|   if (query !== undefined) req.query = query;
  #|   if (payload !== undefined) req.payload = payload;
  #|   if (headers !== undefined) req.headers = headers;
  #|   return client[groupName][epName](req);
  #| }

///|
extern "js" fn ffi_as_text_opts(content_type : String?) -> @ffi.Js =
  #| (ct) => ct === undefined ? undefined : { contentType: ct }

///|
extern "js" fn ffi_sec_bearer_opts() -> @ffi.Js =
  #| () => ({ scheme: "Bearer" })

///|
extern "js" fn ffi_sec_api_key_opts(key : String, loc : String) -> @ffi.Js =
  #| (key, loc) => ({ key, in: loc })

///|
extern "js" fn ffi_mw_opts(error : @ffi.Js, sec : @ffi.Js) -> @ffi.Js =
  #| (error, sec) => {
  #|   const o = {};
  #|   if (error !== undefined) o.error = error;
  #|   if (sec !== undefined) o.security = { auth: sec };
  #|   return o;
  #| }

///|
extern "js" fn ffi_auth_impl_obj(
  handler : (@ffi.Js, @ffi.Js) -> @ffi.Js,
) -> @ffi.Js =
  #| (handler) => ({ auth: handler })

///|
extern "js" fn ffi_mw_opt_credential(opts : @ffi.Js) -> @ffi.Js =
  #| (opts) => opts.credential

///|
extern "js" fn ffi_mw_opt_endpoint_name(opts : @ffi.Js) -> String =
  #| (opts) => String(opts && opts.endpoint && opts.endpoint.identifier || "")

///|
extern "js" fn ffi_mw_opt_group_name(opts : @ffi.Js) -> String =
  #| (opts) => String(opts && opts.group && opts.group.identifier || "")

///|
#module("effect/Layer")
extern "js" fn ffi_layer_merge_2(a : @ffi.Js, b : @ffi.Js) -> @ffi.Js = "merge"

///|
extern "js" fn ffi_import_http_server_services() -> @ffi.Js =
  #| () => import("effect/http/HttpServer").then((m) => m.layerServices)

///|
extern "js" fn ffi_group_key(group : @ffi.Js) -> String =
  #| (g) => String(g.key ?? g.identifier ?? "")

///|
extern "js" fn ffi_group_top_level(group : @ffi.Js) -> Bool =
  #| (g) => Boolean(g.topLevel)

///|
extern "js" fn ffi_group_endpoint_names(group : @ffi.Js) -> FixedArray[String] =
  #| (g) => Object.keys(g.endpoints ?? {})

///|
extern "js" fn ffi_api_group_names(api : @ffi.Js) -> FixedArray[String] =
  #| (a) => Object.keys(a.groups ?? {})

///|
extern "js" fn ffi_api_add_http_api(api : @ffi.Js, other : @ffi.Js) -> @ffi.Js =
  #| (a, other) => a.addHttpApi(other)

///|
extern "js" fn ffi_api_annotate(
  api : @ffi.Js,
  tag : Key,
  value : @ffi.Js,
) -> @ffi.Js =
  #| (api, tag, value) => api.annotate(tag, value)

///|
extern "js" fn ffi_api_annotate_merge(
  api : @ffi.Js,
  context : @ffi.Js,
) -> @ffi.Js =
  #| (api, context) => api.annotateMerge(context)

///|
extern "js" fn ffi_api_annotations(api : @ffi.Js) -> @ffi.Js =
  #| (api) => api.annotations

///|
#module("effect/http-api/HttpApi")
extern "js" fn ffi_api_get_endpoint_redacted_names(
  api : HttpApi,
  group : ApiGroup,
  endpoint : HttpApiEndpoint,
) -> @ffi.Js = "getEndpointRedactedNames"

///|
#module("effect/http-api/HttpApi")
extern "js" fn ffi_api_get_endpoint_redacted_params_raw(
  api : HttpApi,
  group : ApiGroup,
  endpoint : HttpApiEndpoint,
) -> @ffi.Js = "getEndpointRedactedParams"

///|
extern "js" fn ffi_extract_redacted_param_names(
  raw : @ffi.Js,
) -> FixedArray[String] =
  #| (r) => Array.isArray(r) ? r : (r !== null && typeof r === "object" && Array.isArray(r.names) ? r.names : [])

///|
extern "js" fn ffi_extract_redacted_params_all(raw : @ffi.Js) -> Bool =
  #| (r) => Boolean(r !== null && typeof r === "object" && r.all === true)

///|
#module("effect/http-api/HttpApi")
extern "js" fn ffi_api_get_slot_parse_options(
  annotations : @ffi.Js,
) -> SlotParseOptions = "getSlotParseOptions"

///|
extern "js" fn ffi_redacted_names_make(
  query : @ffi.Js,
  headers : @ffi.Js,
  params : @ffi.Js,
) -> RedactedNames =
  #| (query, headers, params) => {
  #|   const o = {};
  #|   if (query !== undefined) o.query = query;
  #|   if (headers !== undefined) o.headers = headers;
  #|   if (params !== undefined) o.params = params;
  #|   return o;
  #| }

///|
extern "js" fn ffi_redacted_names_headers(rn : RedactedNames) -> @ffi.Js =
  #| (rn) => rn && rn.headers !== undefined ? Array.from(rn.headers, (x) => typeof x === "string" ? x : String(x)) : undefined

///|
extern "js" fn ffi_redacted_names_params(rn : RedactedNames) -> @ffi.Js =
  #| (rn) => rn && rn.params !== undefined ? Array.from(rn.params, String) : undefined

///|
extern "js" fn ffi_redacted_names_query(rn : RedactedNames) -> @ffi.Js =
  #| (rn) => rn && rn.query !== undefined ? Array.from(rn.query, (x) => typeof x === "string" ? x : String(x)) : undefined

///|
extern "js" fn ffi_js_to_string_array(v : @ffi.Js) -> FixedArray[String] =
  #| (v) => v

///|
extern "js" fn ffi_slot_parse_options_has(
  s : SlotParseOptions,
  slot : String,
) -> Bool =
  #| (s, slot) => Boolean(s && s[slot] !== undefined)

///|
#module("effect/http-api/HttpApiBuilder")
extern "js" fn ffi_builder_endpoint(
  api : HttpApi,
  group_identifier : String,
  endpoint_identifier : String,
  handler : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "endpoint"

///|
#module("effect/http-api/HttpApiBuilder")
extern "js" fn ffi_builder_handler_to_route(
  api : HttpApi,
  group : ApiGroup,
  handler : HandlerWithIdentifier,
  context : @ffi.Js,
) -> Route = "handlerToRoute"

///|
extern "js" fn ffi_builder_make_handler(
  endpoint : HttpApiEndpoint,
  handler : (@ffi.Js) -> @ffi.Js,
  uninterruptible : @ffi.Js,
) -> HandlerWithIdentifier =
  #| (endpoint, handler, uninterruptible) => {
  #|   const h = { endpoint, handler, isRaw: false };
  #|   if (uninterruptible !== undefined) h.uninterruptible = uninterruptible;
  #|   return h;
  #| }

///|
extern "js" fn ffi_route_method(route : Route) -> String =
  #| (r) => String(r.method || "")

///|
extern "js" fn ffi_route_path(route : Route) -> String =
  #| (r) => String(r.path || "")

///|
#module("effect/http-api/HttpApiClient")
extern "js" fn ffi_client_make_client(
  api : HttpApi,
  options : @ffi.Js,
) -> @ffi.Js = "makeClient"

///|
extern "js" fn ffi_client_make_client_opts(
  http_client : @ffi.Js,
  base_url : @ffi.Js,
  on_group : @ffi.Js,
  on_endpoint : @ffi.Js,
) -> @ffi.Js =
  #| (httpClient, baseUrl, onGroup, onEndpoint) => {
  #|   const opts = { httpClient };
  #|   if (baseUrl !== undefined) opts.baseUrl = baseUrl;
  #|   if (onGroup !== undefined) opts.onGroup = (g) => onGroup(g.group);
  #|   if (onEndpoint !== undefined) opts.onEndpoint = (e) => onEndpoint(e.endpoint, e.group);
  #|   return opts;
  #| }

///|
extern "js" fn ffi_ep_annotate(
  ep : HttpApiEndpoint,
  key : Key,
  value : @ffi.Js,
) -> HttpApiEndpoint =
  #| (ep, key, value) => ep.annotate(key, value)

///|
extern "js" fn ffi_ep_annotate_merge(
  ep : HttpApiEndpoint,
  annotations : @ffi.Js,
) -> HttpApiEndpoint =
  #| (ep, annotations) => ep.annotateMerge(annotations)

///|
extern "js" fn ffi_ep_annotations(ep : HttpApiEndpoint) -> @ffi.Js =
  #| (ep) => ep.annotations

///|
extern "js" fn ffi_ep_disable_codecs(ep : HttpApiEndpoint) -> Bool =
  #| (ep) => Boolean(ep.disableCodecs)

///|
#module("effect/http-api/HttpApiEndpoint")
extern "js" fn ffi_ep_get_error_schemas(
  ep : HttpApiEndpoint,
) -> FixedArray[@Schema.Unknown] = "getErrorSchemas"

///|
#module("effect/http-api/HttpApiEndpoint")
extern "js" fn ffi_ep_get_payload_schemas(
  ep : HttpApiEndpoint,
) -> FixedArray[@Schema.Unknown] = "getPayloadSchemas"

///|
#module("effect/http-api/HttpApiEndpoint")
extern "js" fn ffi_ep_get_success_schemas(
  ep : HttpApiEndpoint,
) -> FixedArray[@Schema.Unknown] = "getSuccessSchemas"

///|
extern "js" fn ffi_ep_headers(ep : HttpApiEndpoint) -> @ffi.Js =
  #| (ep) => ep.headers

///|
extern "js" fn ffi_ep_middlewares(ep : HttpApiEndpoint) -> FixedArray[Key] =
  #| (ep) => Array.from(ep.middlewares || [])

///|
extern "js" fn ffi_ep_success(
  ep : HttpApiEndpoint,
) -> FixedArray[@Schema.Unknown] =
  #| (ep) => Array.from(ep.success || [])

///|
extern "js" fn ffi_group_annotate(
  group : ApiGroup,
  key : Key,
  value : @ffi.Js,
) -> ApiGroup =
  #| (g, key, value) => g.annotate(key, value)

///|
extern "js" fn ffi_group_annotate_endpoints(
  group : ApiGroup,
  key : Key,
  value : @ffi.Js,
) -> ApiGroup =
  #| (g, key, value) => g.annotateEndpoints(key, value)

///|
extern "js" fn ffi_group_annotate_endpoints_merge(
  group : ApiGroup,
  annotations : @ffi.Js,
) -> ApiGroup =
  #| (g, annotations) => g.annotateEndpointsMerge(annotations)

///|
extern "js" fn ffi_group_annotate_merge(
  group : ApiGroup,
  annotations : @ffi.Js,
) -> ApiGroup =
  #| (g, annotations) => g.annotateMerge(annotations)

///|
extern "js" fn ffi_group_annotations(group : ApiGroup) -> @ffi.Js =
  #| (g) => g.annotations

///|
extern "js" fn ffi_group_get_endpoint(
  group : ApiGroup,
  name : String,
) -> @ffi.Js =
  #| (g, name) => g && g.endpoints ? g.endpoints[name] : undefined

///|
extern "js" fn ffi_mw_problem_details_prop(name : String) -> @ffi.Js =
  #| (name) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   return req("effect/http-api/HttpApiMiddleware").ProblemDetails[name];
  #| }

///|
extern "js" fn ffi_mw_problem_details_error() -> FixedArray[@Schema.Unknown] =
  #| () => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   return Array.from(req("effect/http-api/HttpApiMiddleware").ProblemDetails.error || []);
  #| }

///|
extern "js" fn ffi_mw_problem_details_required_for_client() -> Bool =
  #| () => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   return Boolean(req("effect/http-api/HttpApiMiddleware").ProblemDetails.requiredForClient);
  #| }

///|
extern "js" fn ffi_mw_problem_details_security() -> @ffi.Js =
  #| () => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   return req("effect/http-api/HttpApiMiddleware").ProblemDetails.security;
  #| }

///|
#module("effect/http-api/HttpApiMiddleware")
extern "js" fn ffi_mw_layer_client(
  tag : Key,
  service : (ClientMiddlewareOptions) -> @ffi.Js,
) -> @ffi.Js = "layerClient"

///|
extern "js" fn ffi_mw_opts_for_client(
  error : @ffi.Js,
  required_for_client : Bool,
) -> @ffi.Js =
  #| (error, requiredForClient) => {
  #|   const o = { requiredForClient };
  #|   if (error !== undefined) o.error = error;
  #|   return o;
  #| }

///|
extern "js" fn ffi_client_mw_opts_endpoint(
  opts : ClientMiddlewareOptions,
) -> HttpApiEndpoint =
  #| (opts) => opts.endpoint

///|
extern "js" fn ffi_client_mw_opts_group(
  opts : ClientMiddlewareOptions,
) -> ApiGroup =
  #| (opts) => opts.group

///|
extern "js" fn ffi_client_mw_opts_request(
  opts : ClientMiddlewareOptions,
) -> ClientMiddlewareRequest =
  #| (opts) => opts.request

///|
extern "js" fn ffi_client_mw_opts_next(
  opts : ClientMiddlewareOptions,
  req : ClientMiddlewareRequest,
) -> @ffi.Js =
  #| (opts, req) => opts.next(req)

///|
#module("effect/http/HttpClientRequest")
extern "js" fn ffi_client_mw_req_set_header(
  req : ClientMiddlewareRequest,
  name : String,
  value : String,
) -> ClientMiddlewareRequest = "setHeader"

///|
extern "js" fn ffi_api_schema_accepted() -> @ffi.Js =
  #| () => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   return req("effect/http-api/HttpApiSchema").Accepted;
  #| }

///|
extern "js" fn ffi_schema_ast(schema : @ffi.Js) -> AST =
  #| (s) => s.ast

///|
#module("effect/http-api/HttpApiSchema")
extern "js" fn ffi_schema_get_payload_encoding(
  ast : AST,
  http_method : String,
) -> ResponseEncoding = "getPayloadEncoding"

///|
#module("effect/http-api/HttpApiSchema")
extern "js" fn ffi_schema_get_response_encoding(ast : AST) -> ResponseEncoding = "getResponseEncoding"

///|
#module("effect/http-api/HttpApiSchema")
extern "js" fn ffi_schema_get_status_error(ast : AST) -> @ffi.Js = "getStatusError"

///|
#module("effect/http-api/HttpApiSchema")
extern "js" fn ffi_schema_get_status_error_schema(
  schema : Constraint,
) -> @ffi.Js = "getStatusErrorSchema"

///|
#module("effect/http-api/HttpApiSchema")
extern "js" fn ffi_schema_get_status_success(ast : AST) -> @ffi.Js = "getStatusSuccess"

///|
#module("effect/http-api/HttpApiSchema")
extern "js" fn ffi_schema_get_status_success_schema(
  schema : Constraint,
) -> @ffi.Js = "getStatusSuccessSchema"

///|
#module("effect/http-api/HttpApiSchema")
extern "js" fn ffi_schema_get_with_headers_annotation(ast : AST) -> @ffi.Js = "getWithHeadersAnnotation"

///|
#module("effect/http-api/HttpApiSchema")
extern "js" fn ffi_schema_rebuild_upgrade(
  protocol : String,
  headers : @ffi.Js,
) -> Upgrade = "rebuildUpgrade"

///|
#module("effect/http-api/HttpApiSchema")
extern "js" fn ffi_schema_rebuild_with_headers(
  self_ : Constraint,
  schema : @ffi.Js,
  headers : @ffi.Js,
) -> WithHeaders = "rebuildWithHeaders"

///|
extern "js" fn ffi_security_basic() -> Security =
  #| () => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   return req("effect/http-api/HttpApiSecurity").basic;
  #| }

///|
#module("effect/http/HttpRouter")
extern "js" fn ffi_http_router_cors(options : @ffi.Js) -> @ffi.Js = "cors"

///|
extern "js" fn ffi_http_router_cors_opts(
  allowed_origins : @ffi.Js,
  allowed_methods : @ffi.Js,
  allowed_headers : @ffi.Js,
  exposed_headers : @ffi.Js,
  max_age : @ffi.Js,
  credentials : @ffi.Js,
) -> @ffi.Js =
  #| (allowedOrigins, allowedMethods, allowedHeaders, exposedHeaders, maxAge, credentials) => {
  #|   const o = {};
  #|   if (allowedOrigins !== undefined) o.allowedOrigins = allowedOrigins;
  #|   if (allowedMethods !== undefined) o.allowedMethods = allowedMethods;
  #|   if (allowedHeaders !== undefined) o.allowedHeaders = allowedHeaders;
  #|   if (exposedHeaders !== undefined) o.exposedHeaders = exposedHeaders;
  #|   if (maxAge !== undefined) o.maxAge = maxAge;
  #|   if (credentials !== undefined) o.credentials = credentials;
  #|   return Object.keys(o).length ? o : undefined;
  #| }

///|
extern "js" fn ffi_http_router_make() -> @ffi.Js =
  #| () => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   return req("effect/http/HttpRouter").make;
  #| }

///|
extern "js" fn ffi_http_router_params() -> @ffi.Js =
  #| () => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   return req("effect/http/HttpRouter").params;
  #| }

///|
extern "js" fn ffi_record_pairs(obj : @ffi.Js) -> FixedArray[@ffi.Js] =
  #| (obj) => {
  #|   if (!obj || typeof obj !== "object") return [];
  #|   const out = [];
  #|   for (const k of Object.keys(obj)) {
  #|     const v = obj[k];
  #|     if (v !== undefined) out.push([k, String(v)]);
  #|   }
  #|   return out;
  #| }

///|
#module("effect/http/HttpRouter")
extern "js" fn ffi_http_router_use(f : (HttpRouter) -> @ffi.Js) -> @ffi.Js = "use"

///|
#module("effect/http/HttpServerResponse")
extern "js" fn ffi_http_server_response_text_raw(
  body : String,
  opts : @ffi.Js,
) -> @Http.HttpServerResponse = "text"

///|
extern "js" fn ffi_http_status_opts(status : Int32) -> @ffi.Js =
  #| (status) => ({ status })

///|
fn ffi_http_router_serve_response_text(
  status : Int32,
  body : String,
) -> @Http.HttpServerResponse {
  ffi_http_server_response_text_raw(body, ffi_http_status_opts(status))
}

///|
extern "js" fn ffi_http_router_serve_web_handler(
  app_layer : @ffi.Js,
) -> @ffi.Js =
  #| (appLayer) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   const HttpRouter = req("effect/http/HttpRouter");
  #|   const HttpServer = req("effect/http/HttpServer");
  #|   const Layer = req("effect/Layer");
  #|   return HttpRouter.toWebHandler(Layer.provideMerge(appLayer, HttpServer.layerServices));
  #| }
