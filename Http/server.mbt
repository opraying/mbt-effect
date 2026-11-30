// Typed HttpServer service, capability trait, and server mounting combinators
// (`effect/http/HttpServer` & `effect/http/HttpRouter.serve`) shared by
// PlatformNode, PlatformBun, and HttpApi.

///|
#module("effect/http/HttpServer")
extern "js" fn ffi_http_server_format_address(addr : @ffi.Js) -> String = "formatAddress"

///|
#module("effect/http/HttpServer")
extern "js" fn ffi_http_server_serve(app : @ffi.Js) -> @ffi.Js = "serve"

///|
#module("effect/http/HttpServer")
extern "js" fn ffi_http_server_serve_effect(app : @ffi.Js) -> @ffi.Js = "serveEffect"

///|
#module("effect/http/HttpRouter")
extern "js" fn ffi_http_router_serve_opts(
  router_layer : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "serve"

///|
#module("effect/http/HttpRouter")
extern "js" fn ffi_http_router_to_web_handler(
  router_layer : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "toWebHandler"

///|
#module("effect/Layer")
extern "js" fn ffi_http_router_layer_merge(a : @ffi.Js, b : @ffi.Js) -> @ffi.Js = "merge"

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_router_hc_make(exec : (@ffi.Js) -> @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/http/HttpClientRequest")
extern "js" fn ffi_router_hreq_to_web(req : @ffi.Js) -> @ffi.Js = "toWeb"

///|
#module("effect/http/HttpClientResponse")
extern "js" fn ffi_router_hres_from_web(
  req : @ffi.Js,
  web : @ffi.Js,
) -> @ffi.Js = "fromWeb"

///|
extern "js" fn ffi_router_serve_options(
  disable_logger : @ffi.Js,
  disable_listen_log : @ffi.Js,
) -> @ffi.Js =
  #| (disableLogger, disableListenLog) => {
  #|   const opts = {};
  #|   if (disableLogger !== undefined) opts.disableLogger = disableLogger;
  #|   if (disableListenLog !== undefined) opts.disableListenLog = disableListenLog;
  #|   return opts;
  #| }

///|
extern "js" fn ffi_router_web_handler_options(
  middleware : @ffi.Js,
  disable_logger : @ffi.Js,
) -> @ffi.Js =
  #| (middleware, disableLogger) => {
  #|   if (middleware === undefined && disableLogger === undefined) return undefined;
  #|   const opts = {};
  #|   if (middleware !== undefined) opts.middleware = middleware;
  #|   if (disableLogger !== undefined) opts.disableLogger = disableLogger;
  #|   return opts;
  #| }

///|
extern "js" fn ffi_router_web_handler_call(
  web : @ffi.Js,
  request : @ffi.Js,
  context : @ffi.Js,
) -> @ffi.Js =
  #| (web, request, context) => context === undefined ? web.handler(request) : web.handler(request, context)

///|
extern "js" fn ffi_router_web_handler_dispose(
  promise_fn : (() -> @ffi.Js) -> @ffi.Js,
  web : @ffi.Js,
) -> @ffi.Js =
  #| (promiseFn, web) => promiseFn(() => web.dispose())

///|
extern "js" fn ffi_router_web_roundtrip_client(
  hc_make : ((@ffi.Js) -> @ffi.Js) -> @ffi.Js,
  hreq_to_web : (@ffi.Js) -> @ffi.Js,
  hres_from_web : (@ffi.Js, @ffi.Js) -> @ffi.Js,
  flat_map : (@ffi.Js, (@ffi.Js) -> @ffi.Js) -> @ffi.Js,
  map_fn : (@ffi.Js, (@ffi.Js) -> @ffi.Js) -> @ffi.Js,
  promise_fn : (() -> @ffi.Js) -> @ffi.Js,
  web_obj : @ffi.Js,
) -> @ffi.Js =
  #| (hcMake, toWeb, fromWeb, flatMap, mapFn, promiseFn, webObj) =>
  #|   hcMake((req) =>
  #|     flatMap(toWeb(req), (webReq) =>
  #|       mapFn(promiseFn(() => webObj.handler(webReq)), (webRes) => fromWeb(req, webRes))
  #|     )
  #|   )

///|
extern "js" fn ffi_http_server_address(server : @ffi.Js) -> @ffi.Js =
  #| (s) => s.address

///|
extern "js" fn ffi_http_server_tcp_port(server : @ffi.Js) -> @ffi.Js =
  #| (s) => {
  #|   const a = s && s.address;
  #|   if (!a || typeof a !== "object") return undefined;
  #|   const p = a.port;
  #|   return typeof p === "number" && Number.isFinite(p) && p >= 0 && p <= 65535 ? p : undefined;
  #| }

///|
/// `HttpServer` runtime service (`effect/http/HttpServer`), provided by
/// platform adapters such as `PlatformNode` and `PlatformBun`.
#external
pub type HttpServer

///|
pub impl @Effect.ServiceTag for HttpServer with fn service_id() {
  "effect/http/HttpServer"
}

///|
pub extend HttpServer with @Effect.ServiceTag::{service_id}

///|
pub(open) trait HasHttpServer {
  fn http_server_cap(Self) -> @Effect.Provided[HttpServer]
}

///|
pub impl HasHttpServer for @Effect.Provided[HttpServer] with fn http_server_cap(
  self,
) {
  self
}

///|
pub impl[R : HasHttpServer] HasHttpServer for @Effect.WithScope[R] with fn http_server_cap(
  self,
) {
  self.inner.http_server_cap()
}

///|
/// Retrieve the ambient `HttpServer` service from `R`.
///
/// - **Upstream**: `effect/http/HttpServer.HttpServer`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpServer#HttpServer
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http/HttpServer.ts#L45
pub fn[E, R : HasHttpServer] http_server() -> @Effect.Effect[HttpServer, E, R] {
  let _cap : (R) -> @Effect.Provided[HttpServer] = HasHttpServer::http_server_cap
  ignore(_cap)
  @Effect.service(HasHttpServer::http_server_cap)
}

///|
/// Format the listening address of `self` (e.g. `"http://127.0.0.1:3000"`).
///
/// - **Upstream**: `effect/http/HttpServer.formatAddress`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpServer#formatAddress
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http/HttpServer.ts#L303
pub fn HttpServer::address_formatted(self : HttpServer) -> String {
  ffi_http_server_format_address(ffi_http_server_address(@ffi.js(self)))
}

///|
/// Return the bound TCP port of `self`, or `None` for Unix domain sockets.
///
/// - **Extension**: Typed TCP port accessor in `opraying/effect/Http`.
pub fn HttpServer::address_port(self : HttpServer) -> Int32? {
  let p = ffi_http_server_tcp_port(@ffi.js(self))
  if @ffi.ffi_is_nullish(p) {
    None
  } else {
    Some(@ffi.ffi_to_int32(p))
  }
}

///|
extern "js" fn ffi_hsr_url(req : @ffi.Js) -> String =
  #| (r) => String(r.url || "")

///|
extern "js" fn ffi_hsr_method(req : @ffi.Js) -> String =
  #| (r) => String(r.method || "")

///|
/// Return the request URL path (e.g. `"/hello?a=1"`) of an `HttpServerRequest`.
///
/// - **Extension**: Request URL accessor in `opraying/effect/Http`.
pub fn HttpServerRequest::url(self : HttpServerRequest) -> String {
  ffi_hsr_url(@ffi.js(self))
}

///|
/// Return the HTTP method (e.g. `"GET"`, `"POST"`) of an `HttpServerRequest`.
///
/// - **Extension**: Request method accessor in `opraying/effect/Http`.
pub fn HttpServerRequest::method_(self : HttpServerRequest) -> String {
  ffi_hsr_method(@ffi.js(self))
}

///|
/// Serve `handler` on the ambient `HttpServer` for the duration of the
/// surrounding `Scope`, discharging `HttpServerRequest` automatically while
/// tracking any additional services needed by `handler` in `RIn`.
///
/// - **Upstream**: `effect/http/HttpServer.serveEffect`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpServer#serveEffect
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http/HttpServer.ts#L197
pub fn[E, EOut, R, RIn : HasHttpServer + @Effect.HasScope] serve_effect(
  handler : @Effect.Effect[HttpServerResponse, E, R],
  proof : (RIn, @Effect.Provided[HttpServerRequest]) -> R,
) -> @Effect.Effect[Unit, EOut, RIn] {
  ignore(proof)
  let _srv : (RIn) -> @Effect.Provided[HttpServer] = HasHttpServer::http_server_cap
  let _scope : (RIn) -> @Effect.Provided[@Effect.Scope] = @Effect.HasScope::scope_cap
  ignore(_srv)
  ignore(_scope)
  @Effect.unsafe_from_js(
    @ffi.ffi_map(ffi_http_server_serve_effect(@ffi.js(handler)), fn(_) {
      @ffi.js(())
    }),
  )
}

///|
/// Build a `Layer` that mounts `handler` onto the ambient `HttpServer`,
/// discharging both `HttpServerRequest` and the per-request `Scope` while
/// tracking all other services in `RIn`.
///
/// - **Upstream**: `effect/http/HttpServer.serve`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpServer#serve
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http/HttpServer.ts#L81
pub fn[E, EOut, R, RIn : HasHttpServer] serve_effect_layer(
  handler : @Effect.Effect[HttpServerResponse, E, R],
  proof : (
    RIn,
    @Effect.Provided[HttpServerRequest],
    @Effect.Provided[@Effect.Scope],
  ) -> R,
) -> @Effect.Layer[@Effect.NoEnv, EOut, RIn] {
  ignore(proof)
  let _srv : (RIn) -> @Effect.Provided[HttpServer] = HasHttpServer::http_server_cap
  ignore(_srv)
  @Effect.unsafe_layer_from_js(ffi_http_server_serve(@ffi.js(handler)))
}

///|
/// Opaque handle representing a mounted `HttpRouter` route registration layer
/// (produced by `HttpApi::build_router_layer`) that requires `HttpRouter` at
/// runtime and can only be discharged by `serve_router_layer` onto a live
/// `HttpServer`.
#external
pub type RouterLayer[E, RIn]

///|
/// Construct a `RouterLayer[E, RIn]` from an underlying Effect `HttpRouter`
/// registration layer (internal cross-package bridge for `opraying/effect/HttpApi`).
///
/// - **Extension**: RouterLayer wrapper constructor in `opraying/effect/Http`.
pub fn[E, RIn] RouterLayer::from_layer_unchecked(
  layer : @Effect.Layer[@Effect.NoEnv, E, RIn],
) -> RouterLayer[E, RIn] {
  @ffi.js(layer).cast()
}

///|
/// Compose two `RouterLayer`s onto the same underlying `HttpRouter`
/// (e.g. combining `@HttpApi.HttpApi::build_router_layer` with
/// `@Rpc.RpcGroup::to_http_router_layer`).
///
/// - **Upstream**: `effect/Layer.merge`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Layer#merge
pub fn[E, RIn] RouterLayer::merge(
  self : RouterLayer[E, RIn],
  other : RouterLayer[E, RIn],
) -> RouterLayer[E, RIn] {
  ffi_http_router_layer_merge(@ffi.js(self), @ffi.js(other)).cast()
}

///|
/// Opaque handle representing an ESM-safe Web `Request -> Promise<Response>`
/// router adapter produced by `HttpRouter.toWebHandler` (with `dispose`).
/// Suitable for Cloudflare Workers, Durable Objects, Bun, Deno, and Node.
///
/// - **Extension**: Web handler wrapper for `effect/http/HttpRouter.toWebHandler`.
#external
pub type RouterWebHandler

///|
/// Convert a self-contained `RouterLayer[E, @Effect.NoEnv]` into a
/// `RouterWebHandler` backed by `HttpRouter.toWebHandler`.
///
/// Uses a static ESM `#module("effect/http/HttpRouter")` import so it bundles
/// cleanly for edge runtimes such as Cloudflare `workerd`.
///
/// - **Upstream**: `effect/http/HttpRouter.toWebHandler`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpRouter#toWebHandler
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http/HttpRouter.ts#L832
pub fn[E] RouterLayer::to_web_handler(
  self : RouterLayer[E, @Effect.NoEnv],
  middleware? : HttpMiddleware,
  disable_logger? : Bool,
) -> RouterWebHandler {
  let mw = match middleware {
    Some(m) => @ffi.js(m)
    None => @ffi.ffi_undefined()
  }
  let dl = match disable_logger {
    Some(b) => @ffi.js(b)
    None => @ffi.ffi_undefined()
  }
  ffi_http_router_to_web_handler(
    @ffi.js(self),
    ffi_router_web_handler_options(mw, dl),
  ).cast()
}

///|
/// Dispatch a Web `Request` through `self` and return the raw JS `Promise<Response>`.
/// Convenient for Cloudflare Worker / Durable Object `fetch(request)` handlers.
///
/// - **Extension**: Raw Web Promise invoker for `RouterWebHandler` in `opraying/effect/Http`.
pub fn RouterWebHandler::handle_promise(
  self : RouterWebHandler,
  request : Request,
  context? : @Effect.Context,
) -> @Effect.PromiseLike {
  let ctx = match context {
    Some(c) => @ffi.js(c)
    None => @ffi.ffi_undefined()
  }
  ffi_router_web_handler_call(@ffi.js(self), @ffi.js(request), ctx).cast()
}

///|
/// Dispatch a Web `Request` through `self` inside an Effect.
///
/// - **Extension**: Effectful Web handler invoker for `RouterWebHandler` in `opraying/effect/Http`.
pub fn RouterWebHandler::invoke(
  self : RouterWebHandler,
  request : Request,
  context? : @Effect.Context,
) -> @Effect.Effect[Response, @Effect.UpstreamError, @Effect.NoEnv] {
  let ctx = match context {
    Some(c) => @ffi.js(c)
    None => @ffi.ffi_undefined()
  }
  @Effect.Effect::decode_upstream(
    @Effect.unsafe_from_js(
      @ffi.ffi_promise(fn() {
        ffi_router_web_handler_call(@ffi.js(self), @ffi.js(request), ctx)
      }),
    ),
  )
}

///|
/// Dispose the underlying `HttpRouter.toWebHandler` layer scope.
///
/// - **Extension**: Resource disposal helper for `RouterWebHandler` in `opraying/effect/Http`.
pub fn RouterWebHandler::dispose(
  self : RouterWebHandler,
) -> @Effect.Effect[Unit, @Effect.NoError, @Effect.NoEnv] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(
      ffi_router_web_handler_dispose(@ffi.ffi_promise, @ffi.js(self)),
      fn(_) { @ffi.js(()) },
    ),
  )
}

///|
/// Turn a self-contained `RouterLayer[E, @Effect.NoEnv]` into a scoped
/// in-memory `HttpClient` backed by `HttpRouter.toWebHandler` (disposed
/// automatically when `Scope` closes).
///
/// - **Extension**: Scoped in-memory Web client builder for `RouterLayer` in `opraying/effect/Http`.
pub fn[E, EOut, R : @Effect.HasScope] RouterLayer::to_web_client(
  self : RouterLayer[E, @Effect.NoEnv],
  middleware? : HttpMiddleware,
  disable_logger? : Bool,
) -> @Effect.Effect[HttpClient, EOut, R] {
  let _s : (R) -> @Effect.Provided[@Effect.Scope] = @Effect.HasScope::scope_cap
  ignore(_s)
  @Effect.acquire_release(
    @Effect.sync(fn() { self.to_web_handler(middleware?, disable_logger?) }),
    fn(web) { web.dispose().relax() },
  ).map(fn(web) {
    ffi_router_web_roundtrip_client(
      ffi_router_hc_make,
      ffi_router_hreq_to_web,
      ffi_router_hres_from_web,
      @ffi.ffi_flat_map,
      @ffi.ffi_map,
      @ffi.ffi_promise,
      @ffi.js(web),
    ).cast()
  })
}

///|
/// Mount a `RouterLayer[E, RIn]` (e.g. from `HttpApi::build_router_layer`) onto
/// the ambient `HttpServer` (`HttpRouter.serve`), discharging `HttpRouter` and
/// requiring `HasHttpServer` in `RIn`.
///
/// - **Upstream**: `effect/http/HttpRouter.serve`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpRouter#serve
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http/HttpRouter.ts#L766
pub fn[E, RIn : HasHttpServer] serve_router_layer(
  router_layer : RouterLayer[E, RIn],
  disable_logger? : Bool,
  disable_listen_log? : Bool,
) -> @Effect.Layer[@Effect.NoEnv, E, RIn] {
  let _srv : (RIn) -> @Effect.Provided[HttpServer] = HasHttpServer::http_server_cap
  ignore(_srv)
  let dl = match disable_logger {
    Some(b) => @ffi.js(b)
    None => @ffi.ffi_undefined()
  }
  let dll = match disable_listen_log {
    Some(b) => @ffi.js(b)
    None => @ffi.ffi_undefined()
  }
  @Effect.unsafe_layer_from_js(
    ffi_http_router_serve_opts(
      @ffi.js(router_layer),
      ffi_router_serve_options(dl, dll),
    ),
  )
}
