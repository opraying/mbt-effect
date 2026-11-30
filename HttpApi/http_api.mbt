///|
/// A typed HTTP API endpoint (`HttpApiEndpoint`).
/// Starts with `Params = Unit`, `Query = Unit`, `Payload = Unit`, `Err = @Effect.NoError`,
/// and refines each slot fluently via `.with_params`, `.with_query`, `.with_payload`,
/// and `.with_error` without needing call-site type annotations.
#external
pub type Endpoint[Params, Query, Payload, Res, Err]

///|
priv struct EndpointSpec {
  verb : String
  ep_name : String
  ep_path : String
  params_js : @ffi.Js
  query_js : @ffi.Js
  headers_js : @ffi.Js
  payload_js : @ffi.Js
  success_js : @ffi.Js
  error_js : @ffi.Js
  prefix_str : String?
  middlewares : Array[@ffi.Js]
}

///|
fn[P, Q, B, Res, Err] Endpoint::of_spec(
  spec : EndpointSpec,
) -> Endpoint[P, Q, B, Res, Err] = "%identity"

///|
fn[P, Q, B, Res, Err] Endpoint::spec(
  self : Endpoint[P, Q, B, Res, Err],
) -> EndpointSpec = "%identity"

///|
/// Request parts decoded for a server endpoint handler.
#external
pub type EndpointRequest[Params, Query, Payload]

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/HttpApi`.
pub fn[Params, Query, Payload] EndpointRequest::params(
  self : EndpointRequest[Params, Query, Payload],
) -> Params {
  @ffi.ffi_get(@ffi.js(self), "params").cast()
}

///|
/// - **Upstream**: `effect/http-api/HttpApiEndpoint.query`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http-api/HttpApiEndpoint#query
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http-api/HttpApiEndpoint.ts#L1685
pub fn[Params, Query, Payload] EndpointRequest::query(
  self : EndpointRequest[Params, Query, Payload],
) -> Query {
  @ffi.ffi_get(@ffi.js(self), "query").cast()
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/HttpApi`.
pub fn[Params, Query, Payload] EndpointRequest::payload(
  self : EndpointRequest[Params, Query, Payload],
) -> Payload {
  @ffi.ffi_get(@ffi.js(self), "payload").cast()
}

///|
/// Read a case-insensitive HTTP request header from the underlying request (`None` if absent).
///
/// - **Extension**: MoonBit HTTP header accessor on `EndpointRequest` in `opraying/effect/HttpApi`.
pub fn[Params, Query, Payload] EndpointRequest::header(
  self : EndpointRequest[Params, Query, Payload],
  name : String,
) -> String? {
  ffi_req_header(@ffi.js(self), name)
}

///|
/// Read all HTTP request headers as a `Map[String, String]` (lowercased header names).
///
/// - **Extension**: MoonBit HTTP headers map accessor on `EndpointRequest` in `opraying/effect/HttpApi`.
pub fn[Params, Query, Payload] EndpointRequest::headers_map(
  self : EndpointRequest[Params, Query, Payload],
) -> Map[String, String] {
  let pairs = ffi_req_headers_pairs(@ffi.js(self))
  let out : Map[String, String] = Map([], capacity=pairs.length())
  for i in 0..<pairs.length() {
    let p = pairs[i]
    out[ffi_pair_key(p)] = ffi_pair_val(p)
  }
  out
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/HttpApi`.
pub fn[P, Q, B, Res, Err] Endpoint::name(
  self : Endpoint[P, Q, B, Res, Err],
) -> String {
  self.spec().ep_name
}

///|
fn[Res, REnc] make_endpoint(
  verb : String,
  name : String,
  path : String,
  success : @Schema.Schema[Res, REnc],
) -> Endpoint[Unit, Unit, Unit, Res, @Effect.NoError] {
  let undef = @ffi.ffi_undefined()
  Endpoint::of_spec({
    verb,
    ep_name: name,
    ep_path: path,
    params_js: undef,
    query_js: undef,
    headers_js: undef,
    payload_js: undef,
    success_js: @ffi.js(success),
    error_js: undef,
    prefix_str: None,
    middlewares: [],
  })
}

///|
/// - **Upstream**: `effect/http-api/HttpApiEndpoint.get`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http-api/HttpApiEndpoint#get
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http-api/HttpApiEndpoint.ts#L1676
pub fn[Res, REnc] Endpoint::get(
  name : String,
  path : String,
  success~ : @Schema.Schema[Res, REnc],
) -> Endpoint[Unit, Unit, Unit, Res, @Effect.NoError] {
  make_endpoint("GET", name, path, success)
}

///|
/// - **Upstream**: `effect/http-api/HttpApiEndpoint.post`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http-api/HttpApiEndpoint#post
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http-api/HttpApiEndpoint.ts#L1694
pub fn[Res, REnc] Endpoint::post(
  name : String,
  path : String,
  success~ : @Schema.Schema[Res, REnc],
) -> Endpoint[Unit, Unit, Unit, Res, @Effect.NoError] {
  make_endpoint("POST", name, path, success)
}

///|
/// - **Upstream**: `effect/http-api/HttpApiEndpoint.put`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http-api/HttpApiEndpoint#put
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http-api/HttpApiEndpoint.ts#L1703
pub fn[Res, REnc] Endpoint::put(
  name : String,
  path : String,
  success~ : @Schema.Schema[Res, REnc],
) -> Endpoint[Unit, Unit, Unit, Res, @Effect.NoError] {
  make_endpoint("PUT", name, path, success)
}

///|
/// - **Upstream**: `effect/http-api/HttpApiEndpoint.patch`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http-api/HttpApiEndpoint#patch
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http-api/HttpApiEndpoint.ts#L1712
pub fn[Res, REnc] Endpoint::patch(
  name : String,
  path : String,
  success~ : @Schema.Schema[Res, REnc],
) -> Endpoint[Unit, Unit, Unit, Res, @Effect.NoError] {
  make_endpoint("PATCH", name, path, success)
}

///|
/// - **Upstream**: `effect/http-api/HttpApiEndpoint.delete`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http-api/HttpApiEndpoint#delete
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http-api/HttpApiEndpoint.ts
pub fn[Res, REnc] Endpoint::del(
  name : String,
  path : String,
  success~ : @Schema.Schema[Res, REnc],
) -> Endpoint[Unit, Unit, Unit, Res, @Effect.NoError] {
  make_endpoint("DELETE", name, path, success)
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/HttpApi`.
pub fn[OldP, P, PEnc, Q, B, Res, Err] Endpoint::with_params(
  self : Endpoint[OldP, Q, B, Res, Err],
  params : @Schema.Schema[P, PEnc],
) -> Endpoint[P, Q, B, Res, Err] {
  let s = self.spec()
  Endpoint::of_spec({ ..s, params_js: @ffi.js(params), })
}

///|
/// - **Upstream**: `effect/http-api/HttpApiEndpoint.query`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http-api/HttpApiEndpoint#query
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http-api/HttpApiEndpoint.ts#L1685
pub fn[P, OldQ, Q, QEnc, B, Res, Err] Endpoint::with_query(
  self : Endpoint[P, OldQ, B, Res, Err],
  query : @Schema.Schema[Q, QEnc],
) -> Endpoint[P, Q, B, Res, Err] {
  let s = self.spec()
  Endpoint::of_spec({ ..s, query_js: @ffi.js(query), })
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/HttpApi`.
pub fn[P, Q, OldB, B, BEnc, Res, Err] Endpoint::with_payload(
  self : Endpoint[P, Q, OldB, Res, Err],
  payload : @Schema.Schema[B, BEnc],
) -> Endpoint[P, Q, B, Res, Err] {
  let s = self.spec()
  Endpoint::of_spec({ ..s, payload_js: @ffi.js(payload), })
}

///|
/// Set the endpoint's error schema once from an infallible (`NoError`) endpoint.
/// Restricting `with_error` to `NoError` prevents overwriting `Err` after a
/// fallible middleware has already been attached.
///
/// - **Upstream**: `effect/http-api/HttpApiEndpoint.post`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http-api/HttpApiEndpoint#post
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http-api/HttpApiEndpoint.ts#L1694
pub fn[P, Q, B, Res, Err, EEnc] Endpoint::with_error(
  self : Endpoint[P, Q, B, Res, @Effect.NoError],
  error : @Schema.Schema[Err, EEnc],
) -> Endpoint[P, Q, B, Res, Err] {
  let s = self.spec()
  Endpoint::of_spec({ ..s, error_js: @ffi.js(error), })
}

///|
/// Attach a request headers validation schema to this endpoint (reflected in
/// OpenAPI 3.1 and enforced on incoming requests).
///
/// - **Extension**: Request headers schema attachment in `opraying/effect/HttpApi`.
pub fn[P, Q, B, Res, Err, H, HEnc] Endpoint::with_headers_schema(
  self : Endpoint[P, Q, B, Res, Err],
  headers : @Schema.Schema[H, HEnc],
) -> Endpoint[P, Q, B, Res, Err] {
  let s = self.spec()
  Endpoint::of_spec({ ..s, headers_js: @ffi.js(headers), })
}

///|
/// Prepend a path prefix to this endpoint (`endpoint.prefix`).
///
/// - **Extension**: Endpoint path prefix combinator in `opraying/effect/HttpApi`.
pub fn[P, Q, B, Res, Err] Endpoint::prefix(
  self : Endpoint[P, Q, B, Res, Err],
  pfx : String,
) -> Endpoint[P, Q, B, Res, Err] {
  let s = self.spec()
  let combined = match s.prefix_str {
    None => Some(pfx)
    Some(prev) => Some(pfx + prev)
  }
  Endpoint::of_spec({ ..s, prefix_str: combined, })
}

///|
/// An authenticated HTTP API endpoint created via `Endpoint::auth` or
/// `Endpoint::auth_error`, statically tying the `AuthMiddleware`'s error type
/// to `Err` and passing the verified `User` directly to `AuthedEndpoint::handle_in`
/// (eliminating placeholder services in `deps` and preventing auth-bypass bugs).
pub struct AuthedEndpoint[Params, Query, Payload, Res, Err, User] {
  priv inner : Endpoint[Params, Query, Payload, Res, Err]
  priv user_key : @ffi.Js
  priv _phantom : User?
}

///|
/// Access the underlying `Endpoint[P, Q, B, Res, Err]` (e.g. for `ApiClient::call`
/// / `call_result`) with the exact unified error type `Err`.
///
/// - **Extension**: Authenticated endpoint accessor in `opraying/effect/HttpApi`.
pub fn[P, Q, B, Res, Err, User] AuthedEndpoint::endpoint(
  self : AuthedEndpoint[P, Q, B, Res, Err, User],
) -> Endpoint[P, Q, B, Res, Err] {
  self.inner
}

///|
/// Implement `self` with a typed handler receiving both the decoded
/// `EndpointRequest` and the verified `User` produced by its `AuthMiddleware`,
/// requiring only real application dependencies in `R`.
///
/// - **Extension**: Authenticated service-ful endpoint handler in `opraying/effect/HttpApi`.
pub fn[P, Q, B, Res, Err, User, R] AuthedEndpoint::handle_in(
  self : AuthedEndpoint[P, Q, B, Res, Err, User],
  f : (EndpointRequest[P, Q, B], User) -> @Effect.Effect[Res, Err, R],
) -> EndpointHandlerIn[R] {
  let ukey = self.user_key
  {
    ep_name: self.inner.name(),
    fn_js: fn(raw_req : @ffi.Js) -> @ffi.Js {
      ffi_eff_context_with(fn(req_ctx) {
        let user : User = @ffi.ffi_context_get(req_ctx, ukey).cast()
        @ffi.js(f(raw_req.cast(), user))
      })
    },
    _phantom: None,
  }
}

///|
/// Attach an `AuthMiddleware[User, Err]` whose error type matches this
/// endpoint's `Err`, returning an `AuthedEndpoint` that passes `User` directly
/// into `AuthedEndpoint::handle_in`.
///
/// - **Extension**: Type-safe endpoint security middleware combinator in `opraying/effect/HttpApi`.
pub fn[P, Q, B, Res, Err, User] Endpoint::auth(
  self : Endpoint[P, Q, B, Res, Err],
  mw : AuthMiddleware[User, Err],
) -> AuthedEndpoint[P, Q, B, Res, Err, User] {
  let s = self.spec()
  let mws = s.middlewares.copy()
  mws.push(@ffi.js(mw))
  {
    inner: Endpoint::of_spec({ ..s, middlewares: mws, }),
    user_key: mw.user_key(),
    _phantom: None,
  }
}

///|
/// Attach an `AuthMiddleware[User, MwErr]` to an infallible endpoint
/// (`Err = NoError`), refining the endpoint's error type to `MwErr`.
///
/// - **Extension**: Type-safe security middleware combinator for infallible endpoints in `opraying/effect/HttpApi`.
pub fn[P, Q, B, Res, User, MwErr] Endpoint::auth_error(
  self : Endpoint[P, Q, B, Res, @Effect.NoError],
  mw : AuthMiddleware[User, MwErr],
) -> AuthedEndpoint[P, Q, B, Res, MwErr, User] {
  let s = self.spec()
  let mws = s.middlewares.copy()
  mws.push(@ffi.js(mw))
  {
    inner: Endpoint::of_spec({ ..s, middlewares: mws, }),
    user_key: mw.user_key(),
    _phantom: None,
  }
}

///|
/// Attach a `RequestMiddleware[Err]` whose error type matches this endpoint's `Err`.
///
/// - **Extension**: Type-safe endpoint request middleware combinator in `opraying/effect/HttpApi`.
pub fn[P, Q, B, Res, Err] Endpoint::middleware(
  self : Endpoint[P, Q, B, Res, Err],
  mw : RequestMiddleware[Err],
) -> Endpoint[P, Q, B, Res, Err] {
  let s = self.spec()
  let mws = s.middlewares.copy()
  mws.push(@ffi.js(mw))
  Endpoint::of_spec({ ..s, middlewares: mws, })
}

///|
/// Attach an infallible `RequestMiddleware[@Effect.NoError]` to any endpoint.
///
/// - **Extension**: Infallible endpoint request middleware combinator in `opraying/effect/HttpApi`.
pub fn[P, Q, B, Res, Err] Endpoint::middleware_infallible(
  self : Endpoint[P, Q, B, Res, Err],
  mw : RequestMiddleware[@Effect.NoError],
) -> Endpoint[P, Q, B, Res, Err] {
  let s = self.spec()
  let mws = s.middlewares.copy()
  mws.push(@ffi.js(mw))
  Endpoint::of_spec({ ..s, middlewares: mws, })
}

///|
fn[P, Q, B, Res, Err] Endpoint::to_js(
  self : Endpoint[P, Q, B, Res, Err],
) -> @ffi.Js {
  let s = self.spec()
  let opts = ffi_ep_options_full(
    s.params_js,
    s.query_js,
    s.headers_js,
    s.payload_js,
    s.success_js,
    s.error_js,
  )
  let mut ep = match s.verb {
    "POST" => ffi_ep_post(s.ep_name, s.ep_path, opts)
    "PUT" => ffi_ep_put(s.ep_name, s.ep_path, opts)
    "PATCH" => ffi_ep_patch(s.ep_name, s.ep_path, opts)
    "DELETE" => ffi_ep_delete(s.ep_name, s.ep_path, opts)
    _ => ffi_ep_get(s.ep_name, s.ep_path, opts)
  }
  match s.prefix_str {
    Some(p) => ep = ffi_ep_prefix(ep, p)
    None => ()
  }
  for mw in s.middlewares {
    ep = ffi_ep_middleware(ep, mw)
  }
  ep
}

// ---- ApiGroup & HttpApi ---------------------------------------------------------

///|
#external
pub type ApiGroup

///|
/// - **Upstream**: `effect/http-api/HttpApiGroup.make`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http-api/HttpApiGroup#make
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http-api/HttpApiGroup.ts#L415
pub fn ApiGroup::make(name : String) -> ApiGroup {
  ffi_api_group_make(name).cast()
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/HttpApi`.
pub fn ApiGroup::name(self : ApiGroup) -> String {
  @ffi.ffi_get(@ffi.js(self), "identifier").cast()
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/HttpApi`.
pub fn[P, Q, B, Res, Err] ApiGroup::add(
  self : ApiGroup,
  endpoint : Endpoint[P, Q, B, Res, Err],
) -> ApiGroup {
  ffi_group_add_ep(@ffi.js(self), endpoint.to_js()).cast()
}

///|
/// Register an authenticated `AuthedEndpoint` on `self`.
///
/// - **Extension**: Authenticated endpoint group registration in `opraying/effect/HttpApi`.
pub fn[P, Q, B, Res, Err, User] ApiGroup::add_authed(
  self : ApiGroup,
  endpoint : AuthedEndpoint[P, Q, B, Res, Err, User],
) -> ApiGroup {
  ffi_group_add_ep(@ffi.js(self), endpoint.inner.to_js()).cast()
}

///|
/// Prepend a path prefix to every endpoint in `self` (`group.prefix`).
///
/// - **Extension**: ApiGroup path prefix combinator in `opraying/effect/HttpApi`.
pub fn ApiGroup::prefix(self : ApiGroup, pfx : String) -> ApiGroup {
  ffi_group_prefix(@ffi.js(self), pfx).cast()
}

///|
/// Attach an infallible `RequestMiddleware[@Effect.NoError]` to every endpoint
/// in `self` (`group.middleware`). Fallible/auth middleware must be attached at
/// the `Endpoint` level via `Endpoint::auth` / `Endpoint::middleware` so its
/// error type is statically checked against each endpoint's `Err`.
///
/// - **Extension**: ApiGroup infallible request middleware combinator in `opraying/effect/HttpApi`.
pub fn ApiGroup::middleware(
  self : ApiGroup,
  mw : RequestMiddleware[@Effect.NoError],
) -> ApiGroup {
  ffi_group_middleware(@ffi.js(self), @ffi.js(mw)).cast()
}

///|
#external
pub type HttpApi

///|
/// - **Upstream**: `effect/http-api/HttpApi.make`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http-api/HttpApi#make
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http-api/HttpApi.ts#L236
pub fn HttpApi::make(name : String) -> HttpApi {
  ffi_api_make(name).cast()
}

///|
/// - **Upstream**: `effect/http-api/HttpApi.HttpApi.add`
pub fn HttpApi::add_group(self : HttpApi, group : ApiGroup) -> HttpApi {
  ffi_api_add_group(@ffi.js(self), @ffi.js(group)).cast()
}

///|
/// Prepend a path prefix to every group in `self` (`api.prefix`).
///
/// - **Extension**: HttpApi path prefix combinator in `opraying/effect/HttpApi`.
pub fn HttpApi::prefix(self : HttpApi, pfx : String) -> HttpApi {
  ffi_api_prefix(@ffi.js(self), pfx).cast()
}

///|
/// Attach an infallible `RequestMiddleware[@Effect.NoError]` to every group in
/// `self` (`api.middleware`).
///
/// - **Extension**: HttpApi infallible request middleware combinator in `opraying/effect/HttpApi`.
pub fn HttpApi::middleware(
  self : HttpApi,
  mw : RequestMiddleware[@Effect.NoError],
) -> HttpApi {
  ffi_api_middleware(@ffi.js(self), @ffi.js(mw)).cast()
}

///|
/// Generate the OpenAPI 3.1 document for `self` as JSON text (`OpenApi.fromApi`).
///
/// - **Upstream**: `effect/http-api/OpenApi.fromApi`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http-api/OpenApi#fromApi
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http-api/OpenApi.ts#L312
pub fn HttpApi::to_openapi_json(self : HttpApi) -> String {
  ffi_json_stringify(ffi_openapi_from_api(@ffi.js(self)))
}

// ---- Server Handlers & Client ---------------------------------------------------

///|
pub struct EndpointHandler {
  priv ep_name : String
  priv fn_js : (@ffi.Js) -> @ffi.Js
}

///|
/// Implement `self` with a typed server handler receiving decoded `EndpointRequest`.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/HttpApi`.
pub fn[P, Q, B, Res, Err] Endpoint::handle(
  self : Endpoint[P, Q, B, Res, Err],
  f : (EndpointRequest[P, Q, B]) -> @Effect.Effect[Res, Err, @Effect.NoEnv],
) -> EndpointHandler {
  {
    ep_name: self.name(),
    fn_js: fn(raw_req : @ffi.Js) -> @ffi.Js { @ffi.js(f(raw_req.cast())) },
  }
}

///|
/// Service-ful server endpoint handler whose execution requires environment `R`.
pub struct EndpointHandlerIn[R] {
  priv ep_name : String
  priv fn_js : (@ffi.Js) -> @ffi.Js
  priv _phantom : R?
}

///|
/// Implement `self` with a typed server handler requiring Effect service
/// environment `R` (e.g. `HasSqlClient`, `HasLanguageModel`, or an
/// `AuthMiddleware`-provided `CurrentUser`).
///
/// - **Extension**: Service-ful endpoint handler constructor in `opraying/effect/HttpApi`.
pub fn[P, Q, B, Res, Err, R] Endpoint::handle_in(
  self : Endpoint[P, Q, B, Res, Err],
  f : (EndpointRequest[P, Q, B]) -> @Effect.Effect[Res, Err, R],
) -> EndpointHandlerIn[R] {
  {
    ep_name: self.name(),
    fn_js: fn(raw_req : @ffi.Js) -> @ffi.Js { @ffi.js(f(raw_req.cast())) },
    _phantom: None,
  }
}

///|
/// Lift a `NoEnv` `EndpointHandler` into any service environment `R` so pure
/// and service-ful handlers can be registered in the same group.
///
/// - **Extension**: Handler lifting combinator in `opraying/effect/HttpApi`.
pub fn[R] EndpointHandler::lift(self : EndpointHandler) -> EndpointHandlerIn[R] {
  { ep_name: self.ep_name, fn_js: self.fn_js, _phantom: None, }
}

///|
#external
pub type ApiGroupService

///|
/// Implement all endpoints in `group_name` of `api` (`HttpApiBuilder.group`).
///
/// - **Upstream**: `effect/http-api/HttpApiBuilder.group`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http-api/HttpApiBuilder#group
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http-api/HttpApiBuilder.ts#L148
pub fn[E, RIn] HttpApi::group_layer(
  self : HttpApi,
  group_name : String,
  handlers : ArrayView[EndpointHandler],
) -> @Effect.Layer[@Effect.Provided[ApiGroupService], E, RIn] {
  @Effect.unsafe_layer_from_js(
    ffi_api_builder_group(@ffi.js(self), group_name, fn(h) {
      let mut acc = h
      for entry in handlers {
        acc = ffi_handlers_handle(acc, entry.ep_name, entry.fn_js)
      }
      acc
    }),
  )
}

///|
/// Implement all endpoints in `group_name` of `api` using service-ful handlers
/// requiring `RIn`. Every service needed by the handlers is tracked in the
/// returned `Layer`'s `RIn` parameter (`HttpApiBuilder.group`).
///
/// - **Upstream**: `effect/http-api/HttpApiBuilder.group`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http-api/HttpApiBuilder#group
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http-api/HttpApiBuilder.ts#L148
pub fn[E, RIn] HttpApi::group_layer_in(
  self : HttpApi,
  group_name : String,
  handlers : ArrayView[EndpointHandlerIn[RIn]],
) -> @Effect.Layer[@Effect.Provided[ApiGroupService], E, RIn] {
  @Effect.unsafe_layer_from_js(
    ffi_api_builder_group(@ffi.js(self), group_name, fn(h) {
      let mut acc = h
      for entry in handlers {
        acc = ffi_handlers_handle(acc, entry.ep_name, entry.fn_js)
      }
      acc
    }),
  )
}

///|
fn merge_js_layers(layers : Array[@ffi.Js]) -> @ffi.Js {
  if layers.is_empty() {
    let empty : @Effect.Layer[@Effect.NoEnv, @Effect.NoError, @Effect.NoEnv] = @Effect.Layer::empty()
    return @ffi.js(empty)
  }
  let mut acc = layers[0]
  for i in 1..<layers.length() {
    acc = ffi_layer_merge_2(acc, layers[i])
  }
  acc
}

///|
fn build_full_api_layer(
  api : HttpApi,
  group_layers : Array[@ffi.Js],
  middleware_layers : Array[@ffi.Js],
  deps_js : @ffi.Js?,
) -> @ffi.Js {
  let server_services : @Effect.Layer[@ffi.Js, @Effect.NoError, @Effect.NoEnv] = @Effect.Layer::unsafe_from_promise(
    ffi_import_http_server_services,
  )
  let base_deps = match deps_js {
    None => @ffi.js(server_services)
    Some(d) => ffi_layer_merge_2(d, @ffi.js(server_services))
  }
  let with_mws = if middleware_layers.is_empty() {
    base_deps
  } else {
    ffi_layer_provide_merge(merge_js_layers(middleware_layers), base_deps)
  }
  let groups_resolved = if group_layers.is_empty() {
    with_mws
  } else {
    ffi_layer_provide_merge(merge_js_layers(group_layers), with_mws)
  }
  ffi_layer_provide_merge(ffi_api_builder_layer(@ffi.js(api)), groups_resolved)
}

///|
/// Build a composable HTTP router `Layer` for `self` combining multiple group
/// handler layers, optional middleware layers, and their `deps` service layer.
/// Suitable for mounting onto real Node/Bun/Web HTTP servers or test harnesses.
///
/// - **Upstream**: `effect/http-api/HttpApiBuilder.layer`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http-api/HttpApiBuilder#layer
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http-api/HttpApiBuilder.ts#L70
pub fn[RDeps, E, RIn] HttpApi::build_router_layer(
  self : HttpApi,
  group_layers : ArrayView[
    @Effect.Layer[@Effect.Provided[ApiGroupService], E, RDeps],
  ],
  deps~ : @Effect.Layer[RDeps, E, RIn],
  middleware_layers? : ArrayView[@Effect.Layer[@Effect.NoEnv, E, RDeps]],
) -> @Http.RouterLayer[E, RIn] {
  let gls : Array[@ffi.Js] = []
  for g in group_layers {
    gls.push(@ffi.js(g))
  }
  let mls : Array[@ffi.Js] = []
  match middleware_layers {
    Some(arr) =>
      for m in arr {
        mls.push(@ffi.js(m))
      }
    None => ()
  }
  @Http.RouterLayer::from_layer_unchecked(
    @Effect.unsafe_layer_from_js(
      build_full_api_layer(self, gls, mls, Some(@ffi.js(deps))),
    ),
  )
}

///|
/// Turn `self` and its `group_layer` into a scoped in-memory `@Http.HttpClient`
/// backed by Effect's `HttpRouter.toWebHandler` (disposed automatically when
/// `Scope` closes).
///
/// - **Upstream**: `effect/Layer.provideMerge`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Layer#provideMerge
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Layer.ts#L2486
pub fn[E, R : @Effect.HasScope] HttpApi::to_web_client(
  self : HttpApi,
  group_layer : @Effect.Layer[
    @Effect.Provided[ApiGroupService],
    @Effect.NoError,
    @Effect.NoEnv,
  ],
) -> @Effect.Effect[@Http.HttpClient, E, R] {
  let empty_deps : @Effect.Layer[@Effect.NoEnv, @Effect.NoError, @Effect.NoEnv] = @Effect.Layer::empty()
  self.to_web_client_with([group_layer], deps=empty_deps)
}

///|
/// Turn `self`, multiple service-ful `group_layers`, optional `middleware_layers`,
/// and a `deps` layer satisfying `RDeps` into a scoped in-memory `@Http.HttpClient`
/// backed by `HttpRouter.toWebHandler`.
///
/// - **Extension**: Multi-group, service-ful in-memory Web client builder in `opraying/effect/HttpApi`.
pub fn[RDeps, EDep, E, R : @Effect.HasScope] HttpApi::to_web_client_with(
  self : HttpApi,
  group_layers : ArrayView[
    @Effect.Layer[@Effect.Provided[ApiGroupService], EDep, RDeps],
  ],
  deps~ : @Effect.Layer[RDeps, EDep, @Effect.NoEnv],
  middleware_layers? : ArrayView[@Effect.Layer[@Effect.NoEnv, EDep, RDeps]],
) -> @Effect.Effect[@Http.HttpClient, E, R] {
  let _s : (R) -> @Effect.Provided[@Effect.Scope] = @Effect.HasScope::scope_cap
  let gls : Array[@ffi.Js] = []
  for g in group_layers {
    gls.push(@ffi.js(g))
  }
  let mls : Array[@ffi.Js] = []
  match middleware_layers {
    Some(arr) =>
      for m in arr {
        mls.push(@ffi.js(m))
      }
    None => ()
  }
  let full_layer = build_full_api_layer(self, gls, mls, Some(@ffi.js(deps)))
  @Effect.acquire_release(
    @Effect.sync(fn() { ffi_router_to_web_handler(full_layer) }),
    fn(web_obj) {
      @Effect.unsafe_from_js(
        @ffi.ffi_map(ffi_dispose_web_handler(@ffi.ffi_promise, web_obj), fn(_) {
          @ffi.js(())
        }),
      )
    },
  ).map(fn(web_obj) {
    ffi_web_roundtrip_client(
      ffi_hc_make, ffi_hreq_to_web, ffi_hres_from_web, @ffi.ffi_flat_map, @ffi.ffi_map,
      @ffi.ffi_promise, web_obj,
    ).cast()
  })
}

///|
#external
pub type ApiClient

///|
fn map_to_headers_js(headers : Map[String, String]?) -> @ffi.Js {
  match headers {
    None => @ffi.ffi_undefined()
    Some(m) => {
      let ks : Array[String] = []
      let vs : Array[String] = []
      for k, v in m {
        ks.push(k)
        vs.push(v)
      }
      ffi_pairs_to_headers_obj(
        FixedArray::from_array(ks),
        FixedArray::from_array(vs),
      )
    }
  }
}

///|
/// Construct a typed `ApiClient` for `api` using `@Http.HttpClient` from `R`.
/// Optional `headers` are attached to every outgoing HTTP request (useful for
/// `Authorization: Bearer ...` or `x-api-key` security schemes).
///
/// - **Upstream**: `effect/http-api/HttpApiClient.make`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http-api/HttpApiClient#make
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http-api/HttpApiClient.ts#L625
pub fn[E, R : @Http.HasHttpClient] ApiClient::make(
  api : HttpApi,
  base_url? : String,
  headers? : Map[String, String],
) -> @Effect.Effect[ApiClient, E, R] {
  let _h : (R) -> @Effect.Provided[@Http.HttpClient] = @Http.HasHttpClient::http_client_cap
  let opts = ffi_client_opts_full(
    base_url,
    map_to_headers_js(headers),
    ffi_hc_map_request,
    ffi_hreq_set_headers,
  )
  @Effect.unsafe_from_js(ffi_api_client_make(@ffi.js(api), opts))
}

///|
/// Type-safe client call to `endpoint` inside `group_name`.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/HttpApi`.
pub fn[P, Q, B, Res, Err, R] ApiClient::call(
  self : ApiClient,
  group_name : String,
  endpoint : Endpoint[P, Q, B, Res, Err],
  params? : P,
  query? : Q,
  payload? : B,
  headers? : Map[String, String],
) -> @Effect.Effect[Res, Error, R] {
  let p_js = match params {
    Some(v) => @ffi.js(v)
    None => @ffi.ffi_undefined()
  }
  let q_js = match query {
    Some(v) => @ffi.js(v)
    None => @ffi.ffi_undefined()
  }
  let b_js = match payload {
    Some(v) => @ffi.js(v)
    None => @ffi.ffi_undefined()
  }
  let h_js = map_to_headers_js(headers)
  @Effect.unsafe_from_js(
    @ffi.ffi_map_error(
      ffi_api_client_invoke_full(
        @ffi.js(self),
        group_name,
        endpoint.name(),
        p_js,
        q_js,
        b_js,
        h_js,
      ),
      fn(e) {
        let err : Error = @Http.HttpClientError(
          reason=@Http.Unknown,
          message=@ffi.ffi_error_message(e),
        )
        @ffi.js(err)
      },
    ),
  )
}

///|
/// Type-safe client call returning `Result[Res, ApiFailure[Err]]`, preserving
/// decoded schema domain errors (`Domain(Err)`) separately from HTTP transport
/// or client-side decode failures (`Transport(HttpClientError)`).
///
/// - **Extension**: Typed domain-error-preserving client call in `opraying/effect/HttpApi`.
pub fn[P, Q, B, Res, Err, E2, R] ApiClient::call_result(
  self : ApiClient,
  group_name : String,
  endpoint : Endpoint[P, Q, B, Res, Err],
  params? : P,
  query? : Q,
  payload? : B,
  headers? : Map[String, String],
) -> @Effect.Effect[Result[Res, ApiFailure[Err]], E2, R] {
  let p_js = match params {
    Some(v) => @ffi.js(v)
    None => @ffi.ffi_undefined()
  }
  let q_js = match query {
    Some(v) => @ffi.js(v)
    None => @ffi.ffi_undefined()
  }
  let b_js = match payload {
    Some(v) => @ffi.js(v)
    None => @ffi.ffi_undefined()
  }
  let h_js = map_to_headers_js(headers)
  let raw = ffi_api_client_invoke_full(
    @ffi.js(self),
    group_name,
    endpoint.name(),
    p_js,
    q_js,
    b_js,
    h_js,
  )
  let spec = endpoint.spec()
  let mws_fixed = FixedArray::from_array(spec.middlewares)
  @Effect.unsafe_from_js(
    @ffi.ffi_match_effect(
      raw,
      @ffi.ffi_match_handlers(
        fn(e) {
          let fail_val : Result[Res, ApiFailure[Err]] = if ffi_is_http_client_error(
              e,
            ) ||
            ffi_is_schema_error_api(e) {
            Err(
              Transport(
                @Http.HttpClientError(
                  reason=@Http.Unknown,
                  message=@ffi.ffi_error_message(e),
                ),
              ),
            )
          } else if ffi_api_matches_error(
              spec.error_js,
              mws_fixed,
              e,
              @ffi.ffi_schema_matches_value,
            ) {
            Err(Domain(e.cast()))
          } else {
            Err(Unexpected(@ffi.ffi_error_message(e)))
          }
          @ffi.ffi_succeed(@ffi.js(fail_val))
        },
        fn(a) {
          let ok_val : Result[Res, ApiFailure[Err]] = Ok(a.cast())
          @ffi.ffi_succeed(@ffi.js(ok_val))
        },
      ),
    ),
  )
}

///|
/// Return the HTTP method verb (e.g. `"GET"`, `"POST"`) of this endpoint.
///
/// - **Upstream**: `effect/http-api/HttpApiEndpoint.HttpApiEndpoint.method`
pub fn[P, Q, B, Res, Err] Endpoint::http_method(
  self : Endpoint[P, Q, B, Res, Err],
) -> String {
  self.spec().verb
}

///|
/// Return the URL path pattern of this endpoint.
///
/// - **Upstream**: `effect/http-api/HttpApiEndpoint.HttpApiEndpoint.path`
pub fn[P, Q, B, Res, Err] Endpoint::path(
  self : Endpoint[P, Q, B, Res, Err],
) -> String {
  self.spec().ep_path
}

///|
/// Return the key/identifier string of this `ApiGroup`.
///
/// - **Upstream**: `effect/http-api/HttpApiGroup.HttpApiGroup.key`
pub fn ApiGroup::key(self : ApiGroup) -> String {
  ffi_group_key(@ffi.js(self))
}

///|
/// Return whether this `ApiGroup` is marked `topLevel`.
///
/// - **Upstream**: `effect/http-api/HttpApiGroup.HttpApiGroup.topLevel`
pub fn ApiGroup::top_level(self : ApiGroup) -> Bool {
  ffi_group_top_level(@ffi.js(self))
}

///|
/// Return all endpoint names registered in this `ApiGroup`.
///
/// - **Upstream**: `effect/http-api/HttpApiGroup.HttpApiGroup.endpoints`
pub fn ApiGroup::endpoint_names(self : ApiGroup) -> Array[String] {
  Array::from_fixed_array(ffi_group_endpoint_names(@ffi.js(self)))
}

///|
/// Return all group identifiers registered in this `HttpApi`.
///
/// - **Upstream**: `effect/http-api/HttpApi.HttpApi.groups`
pub fn HttpApi::group_names(self : HttpApi) -> Array[String] {
  Array::from_fixed_array(ffi_api_group_names(@ffi.js(self)))
}

///|
/// Merge all groups from `other` into this `HttpApi` (`api.addHttpApi`).
///
/// - **Upstream**: `effect/http-api/HttpApi.HttpApi.addHttpApi`
pub fn HttpApi::add_http_api(self : HttpApi, other : HttpApi) -> HttpApi {
  ffi_api_add_http_api(@ffi.js(self), @ffi.js(other)).cast()
}

///|
/// Parsed per-slot `Schema.ParseOptions` resolved from API/group/endpoint annotations
/// (`HttpApi.getSlotParseOptions`).
///
/// - **Extension**: Opaque slot parse options record in `opraying/effect/HttpApi`.
#external
pub type SlotParseOptions

///|
/// Construct a `Key` handle from a MoonBit/Effect service identifier string.
///
/// - **Extension**: Helper constructor for `Key` in `opraying/effect/HttpApi`.
pub fn Key::of_id(id : String) -> Key {
  @ffi.ffi_service_key_cached(id).cast()
}

///|
/// Convert a typed `Endpoint[P, Q, B, Res, Err]` into its underlying JS `HttpApiEndpoint` handle.
///
/// - **Extension**: Typed `Endpoint` to `HttpApiEndpoint` bridge in `opraying/effect/HttpApi`.
pub fn[P, Q, B, Res, Err] Endpoint::as_http_api_endpoint(
  self : Endpoint[P, Q, B, Res, Err],
) -> HttpApiEndpoint {
  self.to_js().cast()
}

///|
/// Look up an endpoint inside `self` by identifier, returning `None` if absent.
///
/// - **Extension**: Endpoint lookup helper on `ApiGroup` in `opraying/effect/HttpApi`.
pub fn ApiGroup::get_endpoint(
  self : ApiGroup,
  name : String,
) -> HttpApiEndpoint? {
  let raw = ffi_group_get_endpoint(self, name)
  if @ffi.ffi_is_nullish(raw) {
    None
  } else {
    Some(raw.cast())
  }
}

///|
/// Check whether `slot` (`"params" | "query" | "headers" | "payload" | "success" | "error"`)
/// has parse options configured.
///
/// - **Extension**: Slot presence helper on `SlotParseOptions` in `opraying/effect/HttpApi`.
pub fn SlotParseOptions::has_slot(
  self : SlotParseOptions,
  slot : String,
) -> Bool {
  ffi_slot_parse_options_has(self, slot)
}

///|
/// Return the service `Key` for `HttpApi.RedactedNames`.
///
/// - **Extension**: Service key accessor for `RedactedNames` in `opraying/effect/HttpApi`.
pub fn RedactedNames::key() -> Key {
  @ffi.ffi_service_key_cached("effect/http-api/HttpApi/RedactedNames").cast()
}

///|
/// Construct a `RedactedNames` value specifying query, header, and path param names to redact.
///
/// - **Extension**: Helper constructor for `RedactedNames` in `opraying/effect/HttpApi`.
pub fn RedactedNames::make(
  query? : ArrayView[String],
  headers? : ArrayView[String],
  params? : ArrayView[String],
) -> RedactedNames {
  let q = match query {
    Some(xs) => @ffi.js(FixedArray::from_array(xs))
    None => @ffi.ffi_undefined()
  }
  let h = match headers {
    Some(xs) => @ffi.js(FixedArray::from_array(xs))
    None => @ffi.ffi_undefined()
  }
  let p = match params {
    Some(xs) => @ffi.js(FixedArray::from_array(xs))
    None => @ffi.ffi_undefined()
  }
  ffi_redacted_names_make(q, h, p)
}

///|
/// Attach an annotation value to this `HttpApi` (`HttpApi.annotate`).
///
/// - **Upstream**: `effect/http-api/HttpApi.HttpApi.annotate`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http-api/HttpApi#HttpApi
pub fn[S] HttpApi::annotate(self : HttpApi, tag : Key, value : S) -> HttpApi {
  ffi_api_annotate(@ffi.js(self), tag, @ffi.js(value)).cast()
}

///|
/// Merge a `Context` of annotations into this `HttpApi` (`HttpApi.annotateMerge`).
///
/// - **Upstream**: `effect/http-api/HttpApi.HttpApi.annotateMerge`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http-api/HttpApi#HttpApi
pub fn HttpApi::annotate_merge(
  self : HttpApi,
  context : @Effect.Context,
) -> HttpApi {
  ffi_api_annotate_merge(@ffi.js(self), @ffi.js(context)).cast()
}

///|
/// Read the annotations `Context` attached to this `HttpApi` (`HttpApi.annotations`).
///
/// - **Upstream**: `effect/http-api/HttpApi.HttpApi.annotations`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http-api/HttpApi#HttpApi
pub fn HttpApi::annotations(self : HttpApi) -> @Effect.Context {
  ffi_api_annotations(@ffi.js(self)).cast()
}

///|
/// Resolve merged query and header redacted name patterns for `endpoint` (`HttpApi.getEndpointRedactedNames`).
///
/// - **Upstream**: `effect/http-api/HttpApi.getEndpointRedactedNames`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http-api/HttpApi#getEndpointRedactedNames
pub fn get_endpoint_redacted_names(
  api : HttpApi,
  group : ApiGroup,
  endpoint : HttpApiEndpoint,
) -> RedactedNames? {
  let raw = ffi_api_get_endpoint_redacted_names(api, group, endpoint)
  if @ffi.ffi_is_nullish(raw) {
    None
  } else {
    Some(raw.cast())
  }
}

///|
/// Resolved redacted path parameters for an HTTP API endpoint (`getEndpointRedactedParams`).
/// When `all` is `true`, upstream could not enumerate wire param names statically and callers
/// must redact every path parameter.
///
/// - **Extension**: endpoint redacted parameters result record in `opraying/effect/HttpApi`.
#derive(Eq, Debug)
pub(all) struct EndpointRedactedParams {
  names : Array[String]
  all : Bool
}

///|
/// Resolve merged redacted path parameter names and catch-all flag for `endpoint`.
///
/// - **Upstream**: `effect/http-api/HttpApi.getEndpointRedactedParams`
pub fn get_endpoint_redacted_params(
  api : HttpApi,
  group : ApiGroup,
  endpoint : HttpApiEndpoint,
) -> EndpointRedactedParams {
  let raw = ffi_api_get_endpoint_redacted_params_raw(api, group, endpoint)
  {
    names: Array::from_fixed_array(ffi_extract_redacted_param_names(raw)),
    all: ffi_extract_redacted_params_all(raw),
  }
}

///|
/// Resolve per-slot parse options from an annotations `Context` (`HttpApi.getSlotParseOptions`).
///
/// - **Upstream**: `effect/http-api/HttpApi.getSlotParseOptions`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http-api/HttpApi#getSlotParseOptions
pub fn get_slot_parse_options(
  annotations : @Effect.Context,
) -> SlotParseOptions {
  ffi_api_get_slot_parse_options(@ffi.js(annotations))
}

///|
/// Read the redacted `headers` patterns on a `RedactedNames` value (`RedactedNames.headers`).
///
/// - **Upstream**: `effect/http-api/HttpApi.RedactedNames.headers`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http-api/HttpApi#RedactedNames
pub fn RedactedNames::headers(self : RedactedNames) -> Array[String]? {
  let raw = ffi_redacted_names_headers(self)
  if @ffi.ffi_is_nullish(raw) {
    None
  } else {
    Some(Array::from_fixed_array(ffi_js_to_string_array(raw)))
  }
}

///|
/// Read the redacted path `params` names on a `RedactedNames` value (`RedactedNames.params`).
///
/// - **Upstream**: `effect/http-api/HttpApi.RedactedNames.params`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http-api/HttpApi#RedactedNames
pub fn RedactedNames::params(self : RedactedNames) -> Array[String]? {
  let raw = ffi_redacted_names_params(self)
  if @ffi.ffi_is_nullish(raw) {
    None
  } else {
    Some(Array::from_fixed_array(ffi_js_to_string_array(raw)))
  }
}

///|
/// Read the redacted `query` patterns on a `RedactedNames` value (`RedactedNames.query`).
///
/// - **Upstream**: `effect/http-api/HttpApi.RedactedNames.query`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http-api/HttpApi#RedactedNames
pub fn RedactedNames::query(self : RedactedNames) -> Array[String]? {
  let raw = ffi_redacted_names_query(self)
  if @ffi.ffi_is_nullish(raw) {
    None
  } else {
    Some(Array::from_fixed_array(ffi_js_to_string_array(raw)))
  }
}

///|
/// Build an `Effect` producing the HTTP effect handler for a single endpoint (`HttpApiBuilder.endpoint`).
///
/// - **Upstream**: `effect/http-api/HttpApiBuilder.endpoint`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http-api/HttpApiBuilder#endpoint
pub fn[P, Q, B, Res, Err, R] builder_endpoint(
  api : HttpApi,
  group_identifier : String,
  endpoint_identifier : String,
  handler : (EndpointRequest[P, Q, B]) -> @Effect.Effect[Res, Err, R],
) -> @Effect.Effect[
  @Effect.Effect[@Http.HttpServerResponse, Error, R],
  @Effect.NoError,
  R,
] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(
      ffi_builder_endpoint(api, group_identifier, endpoint_identifier, fn(req) {
        @ffi.js(handler(req.cast()))
      }),
      fn(inner) {
        let wrapped : @Effect.Effect[@Http.HttpServerResponse, Error, R] = @Effect.from_js_error(
          inner,
        )
        @ffi.js(wrapped)
      },
    ),
  )
}

///|
/// Construct a `HandlerWithIdentifier` record from an `HttpApiEndpoint` and handler callback
/// for `builder_handler_to_route`.
///
/// - **Extension**: Helper constructor for `HandlerWithIdentifier` in `opraying/effect/HttpApi`.
pub fn[P, Q, B, Res, Err, R] builder_make_handler(
  endpoint : HttpApiEndpoint,
  handler : (EndpointRequest[P, Q, B]) -> @Effect.Effect[Res, Err, R],
  uninterruptible? : Bool,
) -> HandlerWithIdentifier {
  let u_js = match uninterruptible {
    Some(v) => @ffi.js(v)
    None => @ffi.ffi_undefined()
  }
  ffi_builder_make_handler(
    endpoint,
    fn(req) { @ffi.js(handler(req.cast())) },
    u_js,
  )
}

///|
/// Convert a group endpoint handler into an `HttpRouter` `Route` (`HttpApiBuilder.handlerToRoute`).
///
/// - **Upstream**: `effect/http-api/HttpApiBuilder.handlerToRoute`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http-api/HttpApiBuilder#handlerToRoute
pub fn builder_handler_to_route(
  api : HttpApi,
  group : ApiGroup,
  handler : HandlerWithIdentifier,
  context : @Effect.Context,
) -> Route {
  ffi_builder_handler_to_route(api, group, handler, @ffi.js(context))
}

///|
/// Read the HTTP method string of a `Route`.
///
/// - **Extension**: Route method accessor in `opraying/effect/HttpApi`.
pub fn Route::http_method(self : Route) -> String {
  ffi_route_method(self)
}

///|
/// Read the route path pattern of a `Route`.
///
/// - **Extension**: Route path accessor in `opraying/effect/HttpApi`.
pub fn Route::path(self : Route) -> String {
  ffi_route_path(self)
}

///|
/// Traverse an `HttpApi` using the `@Http.HttpClient` in `R` and invoke `on_group` / `on_endpoint`
/// callbacks with compiled client metadata (`HttpApiClient.makeClient`).
///
/// - **Upstream**: `effect/http-api/HttpApiClient.makeClient`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http-api/HttpApiClient#makeClient
pub fn[E, R : @Http.HasHttpClient] client_make_client(
  api : HttpApi,
  base_url? : String,
  on_group? : (ApiGroup) -> Unit,
  on_endpoint? : (HttpApiEndpoint, ApiGroup) -> Unit,
) -> @Effect.Effect[Unit, E, R] {
  let base_js = match base_url {
    Some(u) => @ffi.js(u)
    None => @ffi.ffi_undefined()
  }
  let og_js = match on_group {
    Some(cb) => @ffi.js(fn(g : ApiGroup) { cb(g) })
    None => @ffi.ffi_undefined()
  }
  let oe_js = match on_endpoint {
    Some(cb) => @ffi.js(fn(ep : HttpApiEndpoint, g : ApiGroup) { cb(ep, g) })
    None => @ffi.ffi_undefined()
  }
  @Http.http_client().flat_map(fn(http_client) {
    @Effect.unsafe_from_js(
      ffi_client_make_client(
        api,
        ffi_client_make_client_opts(@ffi.js(http_client), base_js, og_js, oe_js),
      ),
    )
  })
}

///|
/// Attach an annotation value to this `HttpApiEndpoint` (`HttpApiEndpoint.annotate`).
///
/// - **Upstream**: `effect/http-api/HttpApiEndpoint.HttpApiEndpoint.annotate`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http-api/HttpApiEndpoint#HttpApiEndpoint
pub fn[S] HttpApiEndpoint::annotate(
  self : HttpApiEndpoint,
  key : Key,
  value : S,
) -> HttpApiEndpoint {
  ffi_ep_annotate(self, key, @ffi.js(value))
}

///|
/// Merge a `Context` of annotations into this `HttpApiEndpoint` (`HttpApiEndpoint.annotateMerge`).
///
/// - **Upstream**: `effect/http-api/HttpApiEndpoint.HttpApiEndpoint.annotateMerge`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http-api/HttpApiEndpoint#HttpApiEndpoint
pub fn HttpApiEndpoint::annotate_merge(
  self : HttpApiEndpoint,
  annotations : @Effect.Context,
) -> HttpApiEndpoint {
  ffi_ep_annotate_merge(self, @ffi.js(annotations))
}

///|
/// Read the annotations `Context` attached to this `HttpApiEndpoint` (`HttpApiEndpoint.annotations`).
///
/// - **Upstream**: `effect/http-api/HttpApiEndpoint.HttpApiEndpoint.annotations`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http-api/HttpApiEndpoint#HttpApiEndpoint
pub fn HttpApiEndpoint::annotations(self : HttpApiEndpoint) -> @Effect.Context {
  ffi_ep_annotations(self).cast()
}

///|
/// Return whether automatic codecs are disabled on this `HttpApiEndpoint` (`HttpApiEndpoint.disableCodecs`).
///
/// - **Upstream**: `effect/http-api/HttpApiEndpoint.HttpApiEndpoint.disableCodecs`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http-api/HttpApiEndpoint#HttpApiEndpoint
pub fn HttpApiEndpoint::disable_codecs(self : HttpApiEndpoint) -> Bool {
  ffi_ep_disable_codecs(self)
}

///|
/// Return all error schemas (endpoint + middleware) declared on `endpoint`
/// (`HttpApiEndpoint.getErrorSchemas`).
///
/// - **Upstream**: `effect/http-api/HttpApiEndpoint.getErrorSchemas`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http-api/HttpApiEndpoint#getErrorSchemas
pub fn endpoint_get_error_schemas(
  endpoint : HttpApiEndpoint,
) -> Array[@Schema.Unknown] {
  Array::from_fixed_array(ffi_ep_get_error_schemas(endpoint))
}

///|
/// Return all payload schemas declared on `endpoint` (`HttpApiEndpoint.getPayloadSchemas`).
///
/// - **Upstream**: `effect/http-api/HttpApiEndpoint.getPayloadSchemas`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http-api/HttpApiEndpoint#getPayloadSchemas
pub fn endpoint_get_payload_schemas(
  endpoint : HttpApiEndpoint,
) -> Array[@Schema.Unknown] {
  Array::from_fixed_array(ffi_ep_get_payload_schemas(endpoint))
}

///|
/// Return all success schemas declared on `endpoint`, defaulting to `[HttpApiSchema.NoContent]`
/// (`HttpApiEndpoint.getSuccessSchemas`).
///
/// - **Upstream**: `effect/http-api/HttpApiEndpoint.getSuccessSchemas`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http-api/HttpApiEndpoint#getSuccessSchemas
pub fn endpoint_get_success_schemas(
  endpoint : HttpApiEndpoint,
) -> Array[@Schema.Unknown] {
  Array::from_fixed_array(ffi_ep_get_success_schemas(endpoint))
}

///|
/// Return the request headers schema of this `HttpApiEndpoint`, or `None` if unset
/// (`HttpApiEndpoint.headers`).
///
/// - **Upstream**: `effect/http-api/HttpApiEndpoint.HttpApiEndpoint.headers`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http-api/HttpApiEndpoint#HttpApiEndpoint
pub fn HttpApiEndpoint::headers(self : HttpApiEndpoint) -> @Schema.Unknown? {
  let raw = ffi_ep_headers(self)
  if @ffi.ffi_is_nullish(raw) {
    None
  } else {
    Some(raw.cast())
  }
}

///|
/// Return all middleware service keys attached to this `HttpApiEndpoint` (`HttpApiEndpoint.middlewares`).
///
/// - **Upstream**: `effect/http-api/HttpApiEndpoint.HttpApiEndpoint.middlewares`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http-api/HttpApiEndpoint#HttpApiEndpoint
pub fn HttpApiEndpoint::middlewares(self : HttpApiEndpoint) -> Array[Key] {
  Array::from_fixed_array(ffi_ep_middlewares(self))
}

///|
/// Return the declared success schemas on this `HttpApiEndpoint` (`HttpApiEndpoint.success`).
///
/// - **Upstream**: `effect/http-api/HttpApiEndpoint.HttpApiEndpoint.success`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http-api/HttpApiEndpoint#HttpApiEndpoint
pub fn HttpApiEndpoint::success(
  self : HttpApiEndpoint,
) -> Array[@Schema.Unknown] {
  Array::from_fixed_array(ffi_ep_success(self))
}

///|
/// Attach an annotation value to this `ApiGroup` (`HttpApiGroup.annotate`).
///
/// - **Upstream**: `effect/http-api/HttpApiGroup.HttpApiGroup.annotate`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http-api/HttpApiGroup#HttpApiGroup
pub fn[S] ApiGroup::annotate(self : ApiGroup, key : Key, value : S) -> ApiGroup {
  ffi_group_annotate(self, key, @ffi.js(value))
}

///|
/// Attach an annotation value to every endpoint currently in this `ApiGroup`
/// (`HttpApiGroup.annotateEndpoints`).
///
/// - **Upstream**: `effect/http-api/HttpApiGroup.HttpApiGroup.annotateEndpoints`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http-api/HttpApiGroup#HttpApiGroup
pub fn[S] ApiGroup::annotate_endpoints(
  self : ApiGroup,
  key : Key,
  value : S,
) -> ApiGroup {
  ffi_group_annotate_endpoints(self, key, @ffi.js(value))
}

///|
/// Merge a `Context` of annotations into every endpoint currently in this `ApiGroup`
/// (`HttpApiGroup.annotateEndpointsMerge`).
///
/// - **Upstream**: `effect/http-api/HttpApiGroup.HttpApiGroup.annotateEndpointsMerge`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http-api/HttpApiGroup#HttpApiGroup
pub fn ApiGroup::annotate_endpoints_merge(
  self : ApiGroup,
  annotations : @Effect.Context,
) -> ApiGroup {
  ffi_group_annotate_endpoints_merge(self, @ffi.js(annotations))
}

///|
/// Merge a `Context` of annotations into this `ApiGroup` (`HttpApiGroup.annotateMerge`).
///
/// - **Upstream**: `effect/http-api/HttpApiGroup.HttpApiGroup.annotateMerge`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http-api/HttpApiGroup#HttpApiGroup
pub fn ApiGroup::annotate_merge(
  self : ApiGroup,
  annotations : @Effect.Context,
) -> ApiGroup {
  ffi_group_annotate_merge(self, @ffi.js(annotations))
}

///|
/// Read the annotations `Context` attached to this `ApiGroup` (`HttpApiGroup.annotations`).
///
/// - **Upstream**: `effect/http-api/HttpApiGroup.HttpApiGroup.annotations`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http-api/HttpApiGroup#HttpApiGroup
pub fn ApiGroup::annotations(self : ApiGroup) -> @Effect.Context {
  ffi_group_annotations(self).cast()
}

///|
/// Add CORS middleware globally to the `HttpRouter` (`HttpRouter.cors`).
///
/// - **Upstream**: `effect/http/HttpRouter.cors`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpRouter#cors
pub fn[E, RIn : HasHttpRouter] http_router_cors(
  allowed_origins? : ArrayView[String],
  allowed_methods? : ArrayView[String],
  allowed_headers? : ArrayView[String],
  exposed_headers? : ArrayView[String],
  max_age? : Int32,
  credentials? : Bool,
) -> @Effect.Layer[@Effect.NoEnv, E, RIn] {
  let _cap : (RIn) -> @Effect.Provided[HttpRouter] = HasHttpRouter::http_router_cap
  ignore(_cap)
  let ao = match allowed_origins {
    Some(xs) => @ffi.js(FixedArray::from_array(xs))
    None => @ffi.ffi_undefined()
  }
  let am = match allowed_methods {
    Some(xs) => @ffi.js(FixedArray::from_array(xs))
    None => @ffi.ffi_undefined()
  }
  let ah = match allowed_headers {
    Some(xs) => @ffi.js(FixedArray::from_array(xs))
    None => @ffi.ffi_undefined()
  }
  let eh = match exposed_headers {
    Some(xs) => @ffi.js(FixedArray::from_array(xs))
    None => @ffi.ffi_undefined()
  }
  let ma = match max_age {
    Some(v) => @ffi.js(v)
    None => @ffi.ffi_undefined()
  }
  let cr = match credentials {
    Some(v) => @ffi.js(v)
    None => @ffi.ffi_undefined()
  }
  @Effect.unsafe_layer_from_js(
    ffi_http_router_cors(ffi_http_router_cors_opts(ao, am, ah, eh, ma, cr)),
  )
}

///|
/// Construct a fresh standalone `HttpRouter` (`HttpRouter.make`).
///
/// - **Upstream**: `effect/http/HttpRouter.make`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpRouter#make
pub fn[R] HttpRouter::make() -> @Effect.Effect[HttpRouter, @Effect.NoError, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_flat_map(@ffi.ffi_promise(ffi_http_router_import_make), fn(eff) {
      eff
    }),
  )
}

///|
/// Read captured route path parameters from `RouteContext` as a `Map[String, String]`
/// (`HttpRouter.params`).
///
/// - **Upstream**: `effect/http/HttpRouter.params`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpRouter#params
pub fn[R : HasRouteContext] http_router_params() -> @Effect.Effect[
  Map[String, String],
  @Effect.NoError,
  R,
] {
  let _cap : (R) -> @Effect.Provided[RouteContext] = HasRouteContext::route_context_cap
  ignore(_cap)
  let raw_params = @ffi.ffi_flat_map(
    @ffi.ffi_promise(ffi_http_router_import_params),
    fn(eff) { eff },
  )
  @Effect.unsafe_from_js(
    @ffi.ffi_map(raw_params, fn(obj) {
      let pairs = ffi_record_pairs(obj)
      let out : Map[String, String] = Map([], capacity=pairs.length())
      for i in 0..<pairs.length() {
        let p = pairs[i]
        out[ffi_pair_key(p)] = ffi_pair_val(p)
      }
      @ffi.js(out)
    }),
  )
}

///|
/// Register routes or middleware on the ambient `HttpRouter` using a callback layer
/// (`HttpRouter.use`).
///
/// - **Upstream**: `effect/http/HttpRouter.use`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpRouter#use
pub fn[A, E, RIn : HasHttpRouter] http_router_use(
  f : (HttpRouter) -> @Effect.Effect[A, E, RIn],
) -> @Effect.Layer[@Effect.NoEnv, E, RIn] {
  let _cap : (RIn) -> @Effect.Provided[HttpRouter] = HasHttpRouter::http_router_cap
  ignore(_cap)
  @Effect.unsafe_layer_from_js(
    ffi_http_router_use(fn(router) { @ffi.js(f(router)) }),
  )
}

///|
/// Construct a static text `HttpServerResponse` for low-level `HttpRouter` route handlers.
///
/// - **Extension**: Text response constructor helper for `HttpRouter` tests in `opraying/effect/HttpApi`.
pub fn http_router_text_response(
  body : String,
  status~ : Int32 = 200,
) -> @Http.HttpServerResponse {
  ffi_http_router_serve_response_text(status, body)
}

///|
/// Turn an `HttpRouter` layer (providing `HttpRouter` + `HttpServer` services) into an
/// in-memory `@Http.HttpClient` for testing standalone `HttpRouter` apps.
///
/// - **Extension**: In-memory test Web client builder for `HttpRouter` layers in `opraying/effect/HttpApi`.
pub fn[A, EDep, E, R : @Effect.HasScope] http_router_to_web_client(
  app_layer : @Effect.Layer[A, EDep, @Effect.NoEnv],
) -> @Effect.Effect[@Http.HttpClient, E, R] {
  let _s : (R) -> @Effect.Provided[@Effect.Scope] = @Effect.HasScope::scope_cap
  let server_services : @Effect.Layer[@ffi.Js, @Effect.NoError, @Effect.NoEnv] = @Effect.Layer::unsafe_from_promise(
    ffi_import_http_server_services,
  )
  let full_layer = ffi_layer_provide_merge(
    @ffi.js(app_layer),
    @ffi.js(server_services),
  )
  @Effect.acquire_release(
    @Effect.sync(fn() { ffi_router_to_web_handler(full_layer) }),
    fn(web_obj) {
      @Effect.unsafe_from_js(
        @ffi.ffi_map(ffi_dispose_web_handler(@ffi.ffi_promise, web_obj), fn(_) {
          @ffi.js(())
        }),
      )
    },
  ).map(fn(web_obj) {
    ffi_web_roundtrip_client(
      ffi_hc_make, ffi_hreq_to_web, ffi_hres_from_web, @ffi.ffi_flat_map, @ffi.ffi_map,
      @ffi.ffi_promise, web_obj,
    ).cast()
  })
}
