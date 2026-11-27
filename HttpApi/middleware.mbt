// Schema response annotations, service-ful HttpApiMiddleware & HttpApiSecurity,
// and typed ApiFailure error decoding for opraying/effect/HttpApi.

///|
/// Annotate any `@Schema.Schema[T, Enc]` with an HTTP status code
/// (`HttpApiSchema.status`), e.g. `201` Created or `404` Not Found.
///
/// - **Upstream**: `effect/http-api/HttpApiSchema.status`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http-api/HttpApiSchema#status
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http-api/HttpApiSchema.ts#L155
pub fn[T, Enc] with_status(
  schema : @Schema.Schema[T, Enc],
  code : Int32,
) -> @Schema.Schema[T, Enc] {
  ffi_api_schema_status(code)(@ffi.js(schema)).cast()
}

///|
/// Schema for an empty HTTP response with the given status code (`HttpApiSchema.Empty`).
///
/// - **Upstream**: `effect/http-api/HttpApiSchema.Empty`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http-api/HttpApiSchema#Empty
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http-api/HttpApiSchema.ts#L173
pub fn empty_response(code : Int32) -> @Schema.Schema[Unit, Unit] {
  ffi_api_schema_empty(code).cast()
}

///|
/// Schema for an empty `204 No Content` HTTP response (`HttpApiSchema.NoContent`).
///
/// - **Upstream**: `effect/http-api/HttpApiSchema.NoContent`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http-api/HttpApiSchema#NoContent
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http-api/HttpApiSchema.ts#L191
pub fn no_content() -> @Schema.Schema[Unit, Unit] {
  empty_response(204)
}

///|
/// Schema for an empty `201 Created` HTTP response (`HttpApiSchema.Created`).
///
/// - **Upstream**: `effect/http-api/HttpApiSchema.Created`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http-api/HttpApiSchema#Created
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http-api/HttpApiSchema.ts#L209
pub fn created() -> @Schema.Schema[Unit, Unit] {
  empty_response(201)
}

///|
/// Plain-text HTTP body schema (`HttpApiSchema.asText`), defaulting to `text/plain`.
///
/// - **Upstream**: `effect/http-api/HttpApiSchema.asText`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http-api/HttpApiSchema#asText
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http-api/HttpApiSchema.ts
pub fn as_text(content_type? : String) -> @Schema.Schema[String, String] {
  ffi_api_schema_as_text(ffi_as_text_opts(content_type))(
    @ffi.js(@Schema.string()),
  ).cast()
}

// ---- Security & Request Middleware ---------------------------------------------

///|
/// Location of an API key security scheme (`"header" | "query" | "cookie"`).
#derive(Eq, Debug)
pub(all) enum ApiKeyIn {
  Header
  Query
  Cookie
}

///|
pub extend ApiKeyIn with Eq::{equal, not_equal}

///|
pub extend ApiKeyIn with Debug::{to_repr}

///|
/// Typed authentication/security middleware (`HttpApiMiddleware.Service` +
/// `HttpApiSecurity`) that verifies credentials, passes the decoded `User`
/// directly to `AuthedEndpoint::handle_in` (zero placeholder services in `deps`),
/// and encodes auth failures via `Err`.
#external
pub type AuthMiddleware[User, Err]

///|
fn[User, Err] AuthMiddleware::user_key(
  self : AuthMiddleware[User, Err],
) -> @ffi.Js {
  @ffi.ffi_service_key_cached(ffi_mw_id(@ffi.js(self)) + "/__user")
}

///|
/// Declare a Bearer-token (`Authorization: Bearer <token>`) security middleware
/// providing `User` to protected `AuthedEndpoint`s (`HttpApiSecurity.bearer`).
///
/// - **Upstream**: `effect/http-api/HttpApiSecurity.bearer`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http-api/HttpApiSecurity#bearer
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http-api/HttpApiSecurity.ts#L167
pub fn[User, Err, EEnc] AuthMiddleware::bearer(
  id : String,
  error~ : @Schema.Schema[Err, EEnc],
) -> AuthMiddleware[User, Err] {
  let sec = ffi_sec_http(ffi_sec_bearer_opts())
  let mw = ffi_mw_service_factory()(id, ffi_mw_opts(@ffi.js(error), sec))
  ffi_mw_stamp_uid(mw, id).cast()
}

///|
/// Declare an API-key security middleware providing `User` to protected
/// `AuthedEndpoint`s (`HttpApiSecurity.apiKey`).
///
/// - **Upstream**: `effect/http-api/HttpApiSecurity.apiKey`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http-api/HttpApiSecurity#apiKey
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http-api/HttpApiSecurity.ts#L191
pub fn[User, Err, EEnc] AuthMiddleware::api_key(
  id : String,
  key~ : String,
  in_? : ApiKeyIn,
  error~ : @Schema.Schema[Err, EEnc],
) -> AuthMiddleware[User, Err] {
  let loc = match in_ {
    Some(Query) => "query"
    Some(Cookie) => "cookie"
    _ => "header"
  }
  let sec = ffi_sec_api_key(ffi_sec_api_key_opts(key, loc))
  let mw = ffi_mw_service_factory()(id, ffi_mw_opts(@ffi.js(error), sec))
  ffi_mw_stamp_uid(mw, id).cast()
}

///|
/// Implement `self` with a credential verifier `verify : (String) -> Effect[User, Err, RIn]`.
/// Request-time context (outer middleware services & request `Scope`) takes
/// precedence over layer-build-time context (`Context.merge(layerCtx, reqCtx)`).
/// When `verify` succeeds, `User` is passed directly as a typed argument to
/// `AuthedEndpoint::handle_in` without requiring any placeholder service in `deps`.
///
/// - **Extension**: Service-ful security middleware layer builder in `opraying/effect/HttpApi`.
pub fn[User, Err, E, RIn] AuthMiddleware::layer(
  self : AuthMiddleware[User, Err],
  verify : (String) -> @Effect.Effect[User, Err, RIn],
) -> @Effect.Layer[@Effect.NoEnv, E, RIn] {
  let user_key = self.user_key()
  let build = ffi_eff_context_with(fn(layer_ctx) {
    let impl_obj = ffi_auth_impl_obj(fn(http_eff, opts) {
      ffi_eff_context_with(fn(req_ctx) {
        let token = ffi_redacted_value(ffi_mw_opt_credential(opts))
        let merged = ffi_ctx_merge(layer_ctx, req_ctx)
        let verified = ffi_eff_provide_context(@ffi.js(verify(token)), merged)
        @ffi.ffi_flat_map(verified, fn(user) {
          @ffi.ffi_provide_service(http_eff, user_key, user)
        })
      })
    })
    @ffi.ffi_succeed(impl_obj)
  })
  @Effect.unsafe_layer_from_js(@ffi.ffi_layer_effect(@ffi.js(self), build))
}

///|
/// Metadata passed to `RequestMiddleware` hooks before endpoint execution.
pub(all) struct MiddlewareContext {
  endpoint_name : String
  group_name : String
}

///|
/// Typed non-security request middleware (`HttpApiMiddleware.Service`) for
/// cross-cutting concerns (logging, tracing, rate limiting, header checks).
#external
pub type RequestMiddleware[Err]

///|
/// Declare a `RequestMiddleware[Err]` with an encoded error schema.
///
/// - **Upstream**: `effect/http-api/HttpApiMiddleware.Service`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http-api/HttpApiMiddleware#Service
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http-api/HttpApiMiddleware.ts#L344
pub fn[Err, EEnc] RequestMiddleware::make(
  id : String,
  error~ : @Schema.Schema[Err, EEnc],
) -> RequestMiddleware[Err] {
  ffi_mw_service_factory()(
    id,
    ffi_mw_opts(@ffi.js(error), @ffi.ffi_undefined()),
  ).cast()
}

///|
/// Declare an infallible `RequestMiddleware[@Effect.NoError]` (e.g. logging/metrics).
///
/// - **Upstream**: `effect/http-api/HttpApiMiddleware.Service`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http-api/HttpApiMiddleware#Service
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http-api/HttpApiMiddleware.ts#L344
pub fn RequestMiddleware::infallible(
  id : String,
) -> RequestMiddleware[@Effect.NoError] {
  ffi_mw_service_factory()(
    id,
    ffi_mw_opts(@ffi.ffi_undefined(), @ffi.ffi_undefined()),
  ).cast()
}

///|
/// Implement `self` with a pre-handler effect `check(ctx) -> Effect[Unit, Err, RIn]`.
/// Request-time context (outer middleware services & request `Scope`) takes
/// precedence over layer-build-time context (`Context.merge(layerCtx, reqCtx)`).
///
/// - **Extension**: Service-ful request middleware layer builder in `opraying/effect/HttpApi`.
pub fn[Err, E, RIn] RequestMiddleware::before(
  self : RequestMiddleware[Err],
  check : (MiddlewareContext) -> @Effect.Effect[Unit, Err, RIn],
) -> @Effect.Layer[@Effect.NoEnv, E, RIn] {
  let build = ffi_eff_context_with(fn(layer_ctx) {
    let mw_fn = fn(http_eff : @ffi.Js, opts : @ffi.Js) -> @ffi.Js {
      ffi_eff_context_with(fn(req_ctx) {
        let mctx = MiddlewareContext::{
          endpoint_name: ffi_mw_opt_endpoint_name(opts),
          group_name: ffi_mw_opt_group_name(opts),
        }
        let merged = ffi_ctx_merge(layer_ctx, req_ctx)
        let ran = ffi_eff_provide_context(@ffi.js(check(mctx)), merged)
        @ffi.ffi_flat_map(ran, fn(_) { http_eff })
      })
    }
    @ffi.ffi_succeed(@ffi.js(mw_fn))
  })
  @Effect.unsafe_layer_from_js(@ffi.ffi_layer_effect(@ffi.js(self), build))
}

///|
/// Typed failure channel for `ApiClient::call_result`, distinguishing decoded
/// endpoint domain errors (`Domain(Err)`), HTTP transport/decode failures
/// (`Transport(HttpClientError)`), and errors that do not match the endpoint's
/// declared error schema (`Unexpected(String)`).
pub(all) enum ApiFailure[Err] {
  Domain(Err)
  Transport(@Http.HttpClientError)
  Unexpected(String)
}

///|
/// Opaque client middleware request passed through `ClientMiddlewareOptions`.
///
/// - **Extension**: Opaque client middleware HTTP request handle in `opraying/effect/HttpApi`.
#external
pub type ClientMiddlewareRequest

///|
/// Opaque client middleware response returned by `ClientMiddlewareOptions::next`.
///
/// - **Extension**: Opaque client middleware HTTP response handle in `opraying/effect/HttpApi`.
#external
pub type ClientMiddlewareResponse

///|
/// Options passed to `middleware_layer_client` callbacks (`endpoint`, `group`, `request`, `next`).
///
/// - **Extension**: Client middleware invocation context in `opraying/effect/HttpApi`.
#external
pub type ClientMiddlewareOptions

///|
/// Set an HTTP header on a `ClientMiddlewareRequest`, returning an updated request.
///
/// - **Extension**: Header setter on `ClientMiddlewareRequest` in `opraying/effect/HttpApi`.
pub fn ClientMiddlewareRequest::set_header(
  self : ClientMiddlewareRequest,
  name : String,
  value : String,
) -> ClientMiddlewareRequest {
  ffi_client_mw_req_set_header(self, name, value)
}

///|
/// Access the target `HttpApiEndpoint` on `ClientMiddlewareOptions`.
///
/// - **Extension**: Endpoint accessor on `ClientMiddlewareOptions` in `opraying/effect/HttpApi`.
pub fn ClientMiddlewareOptions::endpoint(
  self : ClientMiddlewareOptions,
) -> HttpApiEndpoint {
  ffi_client_mw_opts_endpoint(self)
}

///|
/// Access the target `ApiGroup` on `ClientMiddlewareOptions`.
///
/// - **Extension**: Group accessor on `ClientMiddlewareOptions` in `opraying/effect/HttpApi`.
pub fn ClientMiddlewareOptions::group(
  self : ClientMiddlewareOptions,
) -> ApiGroup {
  ffi_client_mw_opts_group(self)
}

///|
/// Access the outgoing `ClientMiddlewareRequest` on `ClientMiddlewareOptions`.
///
/// - **Extension**: Request accessor on `ClientMiddlewareOptions` in `opraying/effect/HttpApi`.
pub fn ClientMiddlewareOptions::request(
  self : ClientMiddlewareOptions,
) -> ClientMiddlewareRequest {
  ffi_client_mw_opts_request(self)
}

///|
/// Forward `request` to the next client middleware / underlying `HttpClient`.
///
/// - **Extension**: Continuation invoker on `ClientMiddlewareOptions` in `opraying/effect/HttpApi`.
pub fn ClientMiddlewareOptions::next(
  self : ClientMiddlewareOptions,
  request : ClientMiddlewareRequest,
) -> @Effect.Effect[ClientMiddlewareResponse, Error, @Effect.NoEnv] {
  @Effect.unsafe_from_js(ffi_client_mw_opts_next(self, request))
}

///|
/// Convert `self` into a generic middleware service `Key`.
///
/// - **Extension**: Key bridge for `AuthMiddleware` in `opraying/effect/HttpApi`.
pub fn[User, Err] AuthMiddleware::as_key(
  self : AuthMiddleware[User, Err],
) -> Key {
  @ffi.js(self).cast()
}

///|
/// Convert `self` into a generic middleware service `Key`.
///
/// - **Extension**: Key bridge for `RequestMiddleware` in `opraying/effect/HttpApi`.
pub fn[Err] RequestMiddleware::as_key(self : RequestMiddleware[Err]) -> Key {
  @ffi.js(self).cast()
}

///|
/// Declare a `RequestMiddleware[Err]` with `requiredForClient: true` so client layers
/// built via `middleware_layer_client` are invoked on outgoing API calls.
///
/// - **Extension**: Client-required `RequestMiddleware` constructor in `opraying/effect/HttpApi`.
pub fn[Err, EEnc] RequestMiddleware::make_for_client(
  id : String,
  error~ : @Schema.Schema[Err, EEnc],
) -> RequestMiddleware[Err] {
  ffi_mw_service_factory()(id, ffi_mw_opts_for_client(@ffi.js(error), true)).cast()
}

///|
/// Extract the `clientError` metadata on `ProblemDetails` if configured (`ProblemDetails.clientError`).
///
/// - **Extension**: Accessor for `ProblemDetails.clientError` metadata in `opraying/effect/HttpApi` (TS `ServiceClass` config field).
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http-api/HttpApiMiddleware#ProblemDetails
pub fn ProblemDetails::client_error() -> @Schema.Unknown? {
  let raw = ffi_mw_problem_details_prop("clientError")
  if @ffi.ffi_is_nullish(raw) {
    None
  } else {
    Some(raw.cast())
  }
}

///|
/// Return the declared error schemas on `ProblemDetails` (`BadRequestProblem`, `InternalServerErrorProblem`)
/// (`ProblemDetails.error`).
///
/// - **Upstream**: `effect/http-api/HttpApiMiddleware.AnyService.error`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http-api/HttpApiMiddleware#ProblemDetails
pub fn ProblemDetails::error() -> Array[@Schema.Unknown] {
  Array::from_fixed_array(ffi_mw_problem_details_error())
}

///|
/// Build a client-side `Layer` implementing middleware `tag` (`HttpApiMiddleware.layerClient`).
///
/// - **Upstream**: `effect/http-api/HttpApiMiddleware.layerClient`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http-api/HttpApiMiddleware#layerClient
pub fn[E, RIn] middleware_layer_client(
  tag : Key,
  service : (ClientMiddlewareOptions) -> @Effect.Effect[
    ClientMiddlewareResponse,
    Error,
    RIn,
  ],
) -> @Effect.Layer[@Effect.NoEnv, E, RIn] {
  @Effect.unsafe_layer_from_js(
    ffi_mw_layer_client(tag, fn(opts) { @ffi.js(service(opts)) }),
  )
}

///|
/// Extract the `provides` metadata on `ProblemDetails` if configured (`ProblemDetails.provides`).
///
/// - **Upstream**: `effect/http-api/HttpApiMiddleware.AnyService.provides`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http-api/HttpApiMiddleware#ProblemDetails
pub fn ProblemDetails::provides() -> Key? {
  let raw = ffi_mw_problem_details_prop("provides")
  if @ffi.ffi_is_nullish(raw) {
    None
  } else {
    Some(raw.cast())
  }
}

///|
/// Return whether `ProblemDetails` middleware is required for clients (`ProblemDetails.requiredForClient`).
///
/// - **Upstream**: `effect/http-api/HttpApiMiddleware.AnyService.requiredForClient`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http-api/HttpApiMiddleware#ProblemDetails
pub fn ProblemDetails::required_for_client() -> Bool {
  ffi_mw_problem_details_required_for_client()
}

///|
/// Extract the `requires` metadata on `ProblemDetails` if configured (`ProblemDetails.requires`).
///
/// - **Extension**: Accessor for `ProblemDetails.requires` metadata in `opraying/effect/HttpApi` (TS `ServiceClass` config field).
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http-api/HttpApiMiddleware#ProblemDetails
pub fn ProblemDetails::requires() -> Key? {
  let raw = ffi_mw_problem_details_prop("requires")
  if @ffi.ffi_is_nullish(raw) {
    None
  } else {
    Some(raw.cast())
  }
}

///|
/// Extract the `security` scheme record on `ProblemDetails` if configured (`ProblemDetails.security`).
///
/// - **Upstream**: `effect/http-api/HttpApiMiddleware.AnyServiceSecurity.security`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http-api/HttpApiMiddleware#ProblemDetails
pub fn ProblemDetails::security() -> Map[String, Security]? {
  let raw = ffi_mw_problem_details_security()
  if @ffi.ffi_is_nullish(raw) {
    None
  } else {
    let pairs = ffi_record_pairs(raw)
    let out : Map[String, Security] = Map([], capacity=pairs.length())
    for i in 0..<pairs.length() {
      let p = pairs[i]
      out[ffi_pair_key(p)] = @ffi.ffi_get(raw, ffi_pair_key(p)).cast()
    }
    Some(out)
  }
}

///|
/// Schema for an empty `202 Accepted` HTTP response (`HttpApiSchema.Accepted`).
///
/// - **Upstream**: `effect/http-api/HttpApiSchema.Accepted`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http-api/HttpApiSchema#Accepted
pub fn accepted() -> @Schema.Schema[Unit, Unit] {
  ffi_api_schema_accepted().cast()
}

///|
/// Extract the underlying `AST` handle from a `@Schema.Schema[T, Enc]`.
///
/// - **Extension**: Schema AST accessor for `HttpApiSchema` helpers in `opraying/effect/HttpApi`.
pub fn[T, Enc] schema_ast(schema : @Schema.Schema[T, Enc]) -> AST {
  ffi_schema_ast(@ffi.js(schema))
}

///|
/// View a `@Schema.Schema[T, Enc]` as an opaque `Constraint` handle.
///
/// - **Extension**: Schema `Constraint` bridge for `HttpApiSchema` helpers in `opraying/effect/HttpApi`.
pub fn[T, Enc] schema_as_constraint(
  schema : @Schema.Schema[T, Enc],
) -> Constraint {
  @ffi.js(schema).cast()
}

///|
/// Resolve the request payload encoding for `ast` and HTTP `http_method`
/// (`HttpApiSchema.getPayloadEncoding`).
///
/// - **Upstream**: `effect/http-api/HttpApiSchema.getPayloadEncoding`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http-api/HttpApiSchema#getPayloadEncoding
pub fn schema_get_payload_encoding(
  ast : AST,
  http_method : String,
) -> ResponseEncoding {
  ffi_schema_get_payload_encoding(ast, http_method)
}

///|
/// Resolve the response encoding for `ast` (`HttpApiSchema.getResponseEncoding`).
///
/// - **Upstream**: `effect/http-api/HttpApiSchema.getResponseEncoding`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http-api/HttpApiSchema#getResponseEncoding
pub fn schema_get_response_encoding(ast : AST) -> ResponseEncoding {
  ffi_schema_get_response_encoding(ast)
}

///|
/// Resolve the HTTP error status code from a schema `AST` (defaulting to `500`)
/// (`HttpApiSchema.getStatusError`).
///
/// - **Upstream**: `effect/http-api/HttpApiSchema.getStatusError`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http-api/HttpApiSchema#getStatusError
pub fn schema_get_status_error(ast : AST) -> Int32 {
  @ffi.ffi_to_int32(ffi_schema_get_status_error(ast))
}

///|
/// Resolve the HTTP error status code from a schema `Constraint` (defaulting to `500`)
/// (`HttpApiSchema.getStatusErrorSchema`).
///
/// - **Upstream**: `effect/http-api/HttpApiSchema.getStatusErrorSchema`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http-api/HttpApiSchema#getStatusErrorSchema
pub fn schema_get_status_error_schema(schema : Constraint) -> Int32 {
  @ffi.ffi_to_int32(ffi_schema_get_status_error_schema(schema))
}

///|
/// Resolve the HTTP success status code from a schema `AST` (defaulting to `200`)
/// (`HttpApiSchema.getStatusSuccess`).
///
/// - **Upstream**: `effect/http-api/HttpApiSchema.getStatusSuccess`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http-api/HttpApiSchema#getStatusSuccess
pub fn schema_get_status_success(ast : AST) -> Int32 {
  @ffi.ffi_to_int32(ffi_schema_get_status_success(ast))
}

///|
/// Resolve the HTTP success status code from a schema `Constraint` (defaulting to `200`)
/// (`HttpApiSchema.getStatusSuccessSchema`).
///
/// - **Upstream**: `effect/http-api/HttpApiSchema.getStatusSuccessSchema`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http-api/HttpApiSchema#getStatusSuccessSchema
pub fn schema_get_status_success_schema(schema : Constraint) -> Int32 {
  @ffi.ffi_to_int32(ffi_schema_get_status_success_schema(schema))
}

///|
/// Read the `WithHeaders` annotation schema on an `AST`, or `None` if not annotated
/// (`HttpApiSchema.getWithHeadersAnnotation`).
///
/// - **Upstream**: `effect/http-api/HttpApiSchema.getWithHeadersAnnotation`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http-api/HttpApiSchema#getWithHeadersAnnotation
pub fn schema_get_with_headers_annotation(ast : AST) -> @Schema.Unknown? {
  let raw = ffi_schema_get_with_headers_annotation(ast)
  if @ffi.ffi_is_nullish(raw) {
    None
  } else {
    Some(raw.cast())
  }
}

///|
/// Rebuild an HTTP upgrade response schema with `protocol` and `headers` schema
/// (`HttpApiSchema.rebuildUpgrade`).
///
/// - **Upstream**: `effect/http-api/HttpApiSchema.rebuildUpgrade`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http-api/HttpApiSchema#rebuildUpgrade
pub fn[H, HEnc] schema_rebuild_upgrade(
  protocol : String,
  headers : @Schema.Schema[H, HEnc],
) -> Upgrade {
  ffi_schema_rebuild_upgrade(protocol, @ffi.js(headers))
}

///|
/// Rebuild a `WithHeaders` schema around `schema` and `headers` (`HttpApiSchema.rebuildWithHeaders`).
///
/// - **Upstream**: `effect/http-api/HttpApiSchema.rebuildWithHeaders`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http-api/HttpApiSchema#rebuildWithHeaders
pub fn[S, H, HEnc] schema_rebuild_with_headers(
  self_ : Constraint,
  schema : S,
  headers : @Schema.Schema[H, HEnc],
) -> WithHeaders {
  ffi_schema_rebuild_with_headers(self_, @ffi.js(schema), @ffi.js(headers))
}

///|
/// HTTP Basic authentication security scheme (`HttpApiSecurity.basic`).
///
/// - **Upstream**: `effect/http-api/HttpApiSecurity.basic`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http-api/HttpApiSecurity#basic
pub fn security_basic() -> Security {
  ffi_security_basic()
}
