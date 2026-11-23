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
  payload_js : @ffi.Js
  success_js : @ffi.Js
  error_js : @ffi.Js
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
    payload_js: undef,
    success_js: @ffi.js(success),
    error_js: undef,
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
/// - **Upstream**: `effect/http-api/HttpApiEndpoint.post`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http-api/HttpApiEndpoint#post
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http-api/HttpApiEndpoint.ts#L1694
pub fn[P, Q, B, Res, OldE, Err, EEnc] Endpoint::with_error(
  self : Endpoint[P, Q, B, Res, OldE],
  error : @Schema.Schema[Err, EEnc],
) -> Endpoint[P, Q, B, Res, Err] {
  let s = self.spec()
  Endpoint::of_spec({ ..s, error_js: @ffi.js(error), })
}

///|
fn[P, Q, B, Res, Err] Endpoint::to_js(
  self : Endpoint[P, Q, B, Res, Err],
) -> @ffi.Js {
  let s = self.spec()
  let opts = ffi_ep_options(
    s.params_js,
    s.query_js,
    s.payload_js,
    s.success_js,
    s.error_js,
  )
  match s.verb {
    "POST" => ffi_ep_post(s.ep_name, s.ep_path, opts)
    "PUT" => ffi_ep_put(s.ep_name, s.ep_path, opts)
    "PATCH" => ffi_ep_patch(s.ep_name, s.ep_path, opts)
    "DELETE" => ffi_ep_delete(s.ep_name, s.ep_path, opts)
    _ => ffi_ep_get(s.ep_name, s.ep_path, opts)
  }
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
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/HttpApi`.
pub fn HttpApi::add_group(self : HttpApi, group : ApiGroup) -> HttpApi {
  ffi_api_add_group(@ffi.js(self), @ffi.js(group)).cast()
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
  handlers : Array[EndpointHandler],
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
  let _s : (R) -> @Effect.Provided[@Effect.Scope] = @Effect.HasScope::scope_cap
  let server_services : @Effect.Layer[@ffi.Js, @Effect.NoError, @Effect.NoEnv] = @Effect.Layer::unsafe_from_promise(
    ffi_import_http_server_services,
  )
  let deps = @ffi.ffi_layer_merge2(
    @ffi.js(group_layer),
    @ffi.js(server_services),
  )
  let full_layer = ffi_layer_provide_merge(
    ffi_api_builder_layer(@ffi.js(self)),
    deps,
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

///|
#external
pub type ApiClient

///|
/// Construct a typed `ApiClient` for `api` using `@Http.HttpClient` from `R`.
///
/// - **Upstream**: `effect/http-api/HttpApiClient.make`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http-api/HttpApiClient#make
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http-api/HttpApiClient.ts#L625
pub fn[E, R : @Http.HasHttpClient] ApiClient::make(
  api : HttpApi,
  base_url? : String,
) -> @Effect.Effect[ApiClient, E, R] {
  let _h : (R) -> @Effect.Provided[@Http.HttpClient] = @Http.HasHttpClient::http_client_cap
  @Effect.unsafe_from_js(
    ffi_api_client_make(@ffi.js(api), ffi_client_base_url(base_url)),
  )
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
  @Effect.unsafe_from_js(
    @ffi.ffi_map_error(
      ffi_api_client_invoke(
        @ffi.js(self),
        group_name,
        endpoint.name(),
        p_js,
        q_js,
        b_js,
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
