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
extern "js" fn ffi_api_client_make(
  api : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "make"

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
extern "js" fn ffi_ep_options(
  params : @ffi.Js,
  query : @ffi.Js,
  payload : @ffi.Js,
  success : @ffi.Js,
  error : @ffi.Js,
) -> @ffi.Js =
  #| (params, query, payload, success, error) => {
  #|   const opts = { success };
  #|   if (params !== undefined) opts.params = params;
  #|   if (query !== undefined) opts.query = query;
  #|   if (payload !== undefined) opts.payload = payload;
  #|   if (error !== undefined) opts.error = error;
  #|   return opts;
  #| }

///|
extern "js" fn ffi_group_add_ep(group : @ffi.Js, ep : @ffi.Js) -> @ffi.Js =
  #| (group, ep) => group.add(ep)

///|
extern "js" fn ffi_api_add_group(api : @ffi.Js, group : @ffi.Js) -> @ffi.Js =
  #| (api, group) => api.add(group)

///|
extern "js" fn ffi_json_stringify(v : @ffi.Js) -> String =
  #| (v) => JSON.stringify(v)

///|
extern "js" fn ffi_handlers_handle(
  handlers : @ffi.Js,
  ep_name : String,
  fn_js : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js =
  #| (handlers, epName, fnJs) => handlers.handle(epName, fnJs)

///|
extern "js" fn ffi_client_base_url(base_url : String?) -> @ffi.Js =
  #| (baseUrl) => baseUrl === undefined ? {} : { baseUrl }

///|
extern "js" fn ffi_api_client_invoke(
  client : @ffi.Js,
  group_name : String,
  ep_name : String,
  params : @ffi.Js,
  query : @ffi.Js,
  payload : @ffi.Js,
) -> @ffi.Js =
  #| (client, groupName, epName, params, query, payload) => {
  #|   const req = {};
  #|   if (params !== undefined) req.params = params;
  #|   if (query !== undefined) req.query = query;
  #|   if (payload !== undefined) req.payload = payload;
  #|   return client[groupName][epName](req);
  #| }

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
extern "js" fn ffi_import_http_server_services() -> @ffi.Js =
  #| () => import("effect/http/HttpServer").then((m) => m.layerServices)
