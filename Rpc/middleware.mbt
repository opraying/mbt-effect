// Service-ful RPC middleware (`RpcMiddleware.Service`) for cross-cutting hooks
// and per-request service injection in opraying/effect/Rpc.

///|
/// Request metadata passed to `RpcMiddleware` / `RpcProvideMiddleware` hooks.
pub(all) struct RpcMiddlewareContext {
  rpc_tag : String
  headers : Map[String, String]
}

///|
/// Case-insensitive header lookup on `RpcMiddlewareContext`.
///
/// - **Extension**: RPC middleware header accessor in `opraying/effect/Rpc`.
pub fn RpcMiddlewareContext::header(
  self : RpcMiddlewareContext,
  name : String,
) -> String? {
  self.headers.get(name.to_lower())
}

///|
fn decode_rpc_mw_ctx(opts : @ffi.Js) -> RpcMiddlewareContext {
  let pairs = ffi_rpc_mw_opt_headers_pairs(opts)
  let headers : Map[String, String] = Map([], capacity=pairs.length())
  for i in 0..<pairs.length() {
    let p = pairs[i]
    headers[ffi_rpc_pair_key(p).to_lower()] = ffi_rpc_pair_val(p)
  }
  RpcMiddlewareContext::{ rpc_tag: ffi_rpc_mw_opt_tag(opts), headers, }
}

///|
/// Typed RPC middleware service key (`RpcMiddleware.Service`) for pre-handler
/// checks (logging, tracing, rate limiting, header validation).
#external
pub type RpcMiddleware[Err]

///|
/// Declare a fallible `RpcMiddleware[Err]` with an encoded error schema.
///
/// - **Upstream**: `effect/rpc/RpcMiddleware.Service`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/rpc/RpcMiddleware#Service
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/rpc/RpcMiddleware.ts#L287
pub fn[Err, EEnc] RpcMiddleware::make(
  id : String,
  error~ : @Schema.Schema[Err, EEnc],
) -> RpcMiddleware[Err] {
  ffi_rpc_mw_service_factory()(id, ffi_rpc_mw_opts(@ffi.js(error))).cast()
}

///|
/// Declare an infallible `RpcMiddleware[@Effect.NoError]`.
///
/// - **Upstream**: `effect/rpc/RpcMiddleware.Service`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/rpc/RpcMiddleware#Service
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/rpc/RpcMiddleware.ts#L287
pub fn RpcMiddleware::infallible(id : String) -> RpcMiddleware[@Effect.NoError] {
  ffi_rpc_mw_service_factory()(id, ffi_rpc_mw_opts(@ffi.ffi_undefined())).cast()
}

///|
/// Implement `self` with a pre-handler effect `check(ctx) -> Effect[Unit, Err, RIn]`.
/// Request-time context (outer middleware services & request `Scope`) takes
/// precedence over layer-build-time context (`Context.merge(layerCtx, reqCtx)`).
///
/// - **Extension**: Service-ful RPC middleware layer builder in `opraying/effect/Rpc`.
pub fn[Err, E, RIn] RpcMiddleware::before(
  self : RpcMiddleware[Err],
  check : (RpcMiddlewareContext) -> @Effect.Effect[Unit, Err, RIn],
) -> @Effect.Layer[@Effect.NoEnv, E, RIn] {
  let build = ffi_rpc_eff_context_with(fn(layer_ctx) {
    let mw_fn = fn(eff : @ffi.Js, opts : @ffi.Js) -> @ffi.Js {
      ffi_rpc_eff_context_with(fn(req_ctx) {
        let merged = ffi_rpc_ctx_merge(layer_ctx, req_ctx)
        let ran = ffi_rpc_eff_provide_context(
          @ffi.js(check(decode_rpc_mw_ctx(opts))),
          merged,
        )
        @ffi.ffi_flat_map(ran, fn(_) { eff })
      })
    }
    @ffi.ffi_succeed(@ffi.js(mw_fn))
  })
  @Effect.unsafe_layer_from_js(@ffi.ffi_layer_effect(@ffi.js(self), build))
}

///|
/// Typed RPC middleware service key (`RpcMiddleware.Service`) that computes a
/// per-request value `Svc` and passes it directly to `ProvidedRpc::handler_in`
/// / `ProvidedRpcStream::handler_in` (zero placeholder services in `deps`).
#external
pub type RpcProvideMiddleware[Svc, Err]

///|
fn[Svc, Err] RpcProvideMiddleware::svc_key(
  self : RpcProvideMiddleware[Svc, Err],
) -> @ffi.Js {
  @ffi.ffi_service_key_cached(ffi_rpc_mw_id(@ffi.js(self)) + "/__svc")
}

///|
/// Declare a service-providing `RpcProvideMiddleware[Svc, Err]` with an error schema.
///
/// - **Upstream**: `effect/rpc/RpcMiddleware.Service`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/rpc/RpcMiddleware#Service
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/rpc/RpcMiddleware.ts#L287
pub fn[Svc, Err, EEnc] RpcProvideMiddleware::make(
  id : String,
  error~ : @Schema.Schema[Err, EEnc],
) -> RpcProvideMiddleware[Svc, Err] {
  let mw = ffi_rpc_mw_service_factory()(id, ffi_rpc_mw_opts(@ffi.js(error)))
  ffi_rpc_mw_stamp_uid(mw, id).cast()
}

///|
/// Declare an infallible service-providing `RpcProvideMiddleware[Svc, NoError]`.
///
/// - **Upstream**: `effect/rpc/RpcMiddleware.Service`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/rpc/RpcMiddleware#Service
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/rpc/RpcMiddleware.ts#L287
pub fn[Svc] RpcProvideMiddleware::infallible(
  id : String,
) -> RpcProvideMiddleware[Svc, @Effect.NoError] {
  let mw = ffi_rpc_mw_service_factory()(
    id,
    ffi_rpc_mw_opts(@ffi.ffi_undefined()),
  )
  ffi_rpc_mw_stamp_uid(mw, id).cast()
}

///|
/// Implement `self` with `provide(ctx) -> Effect[Svc, Err, RIn]`, passing `Svc`
/// directly to `ProvidedRpc::handler_in` / `ProvidedRpcStream::handler_in`
/// without requiring any placeholder service in `deps`. Request-time context
/// takes precedence over layer-build-time context (`Context.merge(layerCtx, reqCtx)`).
///
/// - **Extension**: Service-injecting RPC middleware layer builder in `opraying/effect/Rpc`.
pub fn[Svc, Err, E, RIn] RpcProvideMiddleware::layer(
  self : RpcProvideMiddleware[Svc, Err],
  provide : (RpcMiddlewareContext) -> @Effect.Effect[Svc, Err, RIn],
) -> @Effect.Layer[@Effect.NoEnv, E, RIn] {
  let svc_key = self.svc_key()
  let build = ffi_rpc_eff_context_with(fn(layer_ctx) {
    let mw_fn = fn(eff : @ffi.Js, opts : @ffi.Js) -> @ffi.Js {
      ffi_rpc_eff_context_with(fn(req_ctx) {
        let merged = ffi_rpc_ctx_merge(layer_ctx, req_ctx)
        let computed = ffi_rpc_eff_provide_context(
          @ffi.js(provide(decode_rpc_mw_ctx(opts))),
          merged,
        )
        @ffi.ffi_flat_map(computed, fn(svc) {
          @ffi.ffi_provide_service(eff, svc_key, svc)
        })
      })
    }
    @ffi.ffi_succeed(@ffi.js(mw_fn))
  })
  @Effect.unsafe_layer_from_js(@ffi.ffi_layer_effect(@ffi.js(self), build))
}

///|
/// Encoded client request passed into client-side `RpcMiddleware` hooks.
#derive(Eq, Debug)
pub(all) struct RpcClientRequest {
  tag : String
  payload : Json
  headers : Map[String, String]
}

///|
pub extend RpcClientRequest with Eq::{equal, not_equal}

///|
pub extend RpcClientRequest with Debug::{to_repr}

///|
pub impl Show for RpcClientRequest with fn output(self, logger) {
  logger.write_string("RpcClientRequest(tag=")
  logger.write_string(self.tag)
  logger.write_string(", payload=")
  logger.write_string(self.payload.stringify())
  logger.write_string(")")
}

///|
pub extend RpcClientRequest with Show::{to_string, output}

///|
fn[Err, E, RIn] build_client_mw_layer(
  tag_js : @ffi.Js,
  handler : (
    RpcClientRequest,
    (RpcClientRequest) -> @Effect.Effect[@Schema.Unknown, Err, @Effect.NoEnv],
  ) -> @Effect.Effect[@Schema.Unknown, Err, RIn],
) -> @Effect.Layer[@Effect.NoEnv, E, RIn] {
  let svc = ffi_rpc_mw_client_service_wrap(fn(
    arg : @ffi.Js,
    next_js : @ffi.Js,
  ) {
    let req = RpcClientRequest::{
      tag: ffi_rpc_mw_client_req_tag(arg),
      payload: @ffi.ffi_js_to_json(ffi_rpc_mw_client_req_payload(arg)),
      headers: @ffi.ffi_record_to_map(
        ffi_rpc_mw_client_req_headers(arg),
        @ffi.ffi_to_string,
      ),
    }
    let next_fn : (RpcClientRequest) -> @Effect.Effect[
      @Schema.Unknown,
      Err,
      @Effect.NoEnv,
    ] = fn(updated : RpcClientRequest) {
      let headers_js = @ffi.ffi_map_to_record(updated.headers, fn(v) {
        @ffi.js(v)
      })
      @Effect.unsafe_from_js(
        ffi_rpc_mw_client_next_call(
          next_js,
          updated.tag,
          @ffi.ffi_json_to_js(updated.payload),
          headers_js,
        ),
      )
    }
    @ffi.js(handler(req, next_fn))
  })
  @Effect.unsafe_layer_from_js(ffi_rpc_mw_layer_client(tag_js, svc))
}

///|
/// Construct a client-side `RpcMiddleware` layer (`RpcMiddleware.layerClient`).
///
/// - **Upstream**: `effect/rpc/RpcMiddleware.layerClient`
pub fn[Err, E, RIn] middleware_layer_client(
  tag : RpcMiddleware[Err],
  handler : (
    RpcClientRequest,
    (RpcClientRequest) -> @Effect.Effect[@Schema.Unknown, Err, @Effect.NoEnv],
  ) -> @Effect.Effect[@Schema.Unknown, Err, RIn],
) -> @Effect.Layer[@Effect.NoEnv, E, RIn] {
  build_client_mw_layer(@ffi.js(tag), handler)
}

///|
/// Attach a client-side interceptor `Layer` to this `RpcMiddleware`.
///
/// - **Extension**: Client middleware layer constructor on `RpcMiddleware` in `opraying/effect/Rpc`.
pub fn[Err, E, RIn] RpcMiddleware::layer_client(
  self : RpcMiddleware[Err],
  handler : (
    RpcClientRequest,
    (RpcClientRequest) -> @Effect.Effect[@Schema.Unknown, Err, @Effect.NoEnv],
  ) -> @Effect.Effect[@Schema.Unknown, Err, RIn],
) -> @Effect.Layer[@Effect.NoEnv, E, RIn] {
  build_client_mw_layer(@ffi.js(self), handler)
}

///|
/// Attach a client-side interceptor `Layer` to this `RpcProvideMiddleware`.
///
/// - **Extension**: Client middleware layer constructor on `RpcProvideMiddleware` in `opraying/effect/Rpc`.
pub fn[Svc, Err, E, RIn] RpcProvideMiddleware::layer_client(
  self : RpcProvideMiddleware[Svc, Err],
  handler : (
    RpcClientRequest,
    (RpcClientRequest) -> @Effect.Effect[@Schema.Unknown, Err, @Effect.NoEnv],
  ) -> @Effect.Effect[@Schema.Unknown, Err, RIn],
) -> @Effect.Layer[@Effect.NoEnv, E, RIn] {
  build_client_mw_layer(@ffi.js(self), handler)
}
