///|
/// A typed unary RPC procedure contract (`Rpc<Tag, Payload, Success, Error>`).
#external
pub type Rpc[Req, Res, Err]

///|
/// A typed server-streaming RPC procedure contract (`RpcSchema.Stream`).
#external
pub type RpcStream[Req, Item, Err]

///|
/// Transport / protocol failure of an RPC client call (`RpcClientError`).
pub(all) suberror RpcTransportError {
  RpcTransportError(message~ : String)
}

///|
pub impl Show for RpcTransportError with fn output(self, logger) {
  let RpcTransportError(message~) = self
  logger.write_string(message)
}

///|
pub extend RpcTransportError with Show::{to_string, output}

///|
/// - **Extension**: MoonBit `suberror` / standard trait accessor helper.
pub fn RpcTransportError::message(self : RpcTransportError) -> String {
  let RpcTransportError(message~) = self
  message
}

///|
/// Full-fidelity decoder from a raw upstream `RpcClientError` into MoonBit
/// `RpcTransportError`.
///
/// - **Extension**: MoonBit `suberror` raw error decoder in `opraying/effect/Rpc`.
pub fn RpcTransportError::from_raw(
  raw : @Effect.RawError,
) -> RpcTransportError {
  let e = @ffi.js(raw)
  if @ffi.ffi_is_mbt_error(e) {
    e.cast()
  } else {
    RpcTransportError(message=@ffi.ffi_error_message(e))
  }
}

///|
/// Outcome of an RPC call whose domain error `E` is an arbitrary value (not
/// necessarily a MoonBit `suberror`).
pub(all) enum RpcFailure[E] {
  Domain(E)
  Transport(String)
}

///|
fn decode_transport_or_domain(e : @ffi.Js) -> @ffi.Js {
  if @ffi.ffi_is_mbt_error(e) {
    e
  } else if ffi_is_rpc_client_error(e) {
    let err : Error = RpcTransportError(message=@ffi.ffi_error_message(e))
    @ffi.js(err)
  } else {
    e
  }
}

///|
/// - **Upstream**: `effect/rpc/Rpc.make`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/rpc/Rpc#make
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/rpc/Rpc.ts#L985
pub fn[Req, PEnc, Res, SEnc, Err, EEnc] Rpc::make(
  tag : String,
  payload~ : @Schema.Schema[Req, PEnc],
  success~ : @Schema.Schema[Res, SEnc],
  error~ : @Schema.Schema[Err, EEnc],
) -> Rpc[Req, Res, Err] {
  ffi_rpc_make(
    tag,
    ffi_rpc_options(@ffi.js(payload), @ffi.js(success), @ffi.js(error)),
  ).cast()
}

///|
/// - **Upstream**: `effect/rpc/Rpc.make`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/rpc/Rpc#make
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/rpc/Rpc.ts#L985
pub fn[Req, PEnc, Res, SEnc] Rpc::infallible(
  tag : String,
  payload~ : @Schema.Schema[Req, PEnc],
  success~ : @Schema.Schema[Res, SEnc],
) -> Rpc[Req, Res, @Effect.NoError] {
  ffi_rpc_make(
    tag,
    ffi_rpc_options(@ffi.js(payload), @ffi.js(success), @ffi.ffi_undefined()),
  ).cast()
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Rpc`.
pub fn[Req, Res, Err] Rpc::tag(self : Rpc[Req, Res, Err]) -> String {
  @ffi.ffi_get(@ffi.js(self), "_tag").cast()
}

///|
/// - **Upstream**: `effect/rpc/RpcSchema.Stream`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/rpc/RpcSchema#Stream
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/rpc/RpcSchema.ts#L58
pub fn[Req, PEnc, Item, IEnc, Err, EEnc] RpcStream::make(
  tag : String,
  payload~ : @Schema.Schema[Req, PEnc],
  item~ : @Schema.Schema[Item, IEnc],
  error~ : @Schema.Schema[Err, EEnc],
) -> RpcStream[Req, Item, Err] {
  let stream_schema = ffi_rpc_stream_schema(
    ffi_stream_schema_opts(@ffi.js(item), @ffi.js(error)),
  )
  ffi_rpc_make(
    tag,
    ffi_rpc_options(@ffi.js(payload), stream_schema, @ffi.ffi_undefined()),
  ).cast()
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Rpc`.
pub fn[Req, Item, Err] RpcStream::tag(
  self : RpcStream[Req, Item, Err],
) -> String {
  @ffi.ffi_get(@ffi.js(self), "_tag").cast()
}

// ---- RpcGroup & Handlers --------------------------------------------------------

///|
#external
pub type RpcGroup

///|
/// Erased server handler registration bound from a typed `Rpc` or `RpcStream`.
pub struct HandlerEntry {
  priv tag : String
  priv fn_js : @ffi.Js
}

///|
/// Implement `self` with a typed server handler.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Rpc`.
pub fn[Req, Res, Err] Rpc::handler(
  self : Rpc[Req, Res, Err],
  f : (Req) -> @Effect.Effect[Res, Err, @Effect.NoEnv],
) -> HandlerEntry {
  {
    tag: self.tag(),
    fn_js: @ffi.js(fn(raw_req : @ffi.Js) -> @ffi.Js {
      @ffi.js(f(raw_req.cast()))
    }),
  }
}

///|
/// Implement `self` with a typed streaming server handler.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Rpc`.
pub fn[Req, Item, Err] RpcStream::handler(
  self : RpcStream[Req, Item, Err],
  f : (Req) -> @Stream.Stream[Item, Err, @Effect.NoEnv],
) -> HandlerEntry {
  {
    tag: self.tag(),
    fn_js: @ffi.js(fn(raw_req : @ffi.Js) -> @ffi.Js {
      @ffi.js(f(raw_req.cast()))
    }),
  }
}

///|
/// - **Upstream**: `effect/rpc/RpcGroup.make`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/rpc/RpcGroup#make
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/rpc/RpcGroup.ts#L416
pub fn RpcGroup::empty() -> RpcGroup {
  ffi_rpc_group_make().cast()
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Rpc`.
pub fn[Req, Res, Err] RpcGroup::add(
  self : RpcGroup,
  rpc : Rpc[Req, Res, Err],
) -> RpcGroup {
  ffi_group_add(@ffi.js(self), @ffi.js(rpc)).cast()
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Rpc`.
pub fn[Req, Item, Err] RpcGroup::add_stream(
  self : RpcGroup,
  rpc : RpcStream[Req, Item, Err],
) -> RpcGroup {
  ffi_group_add(@ffi.js(self), @ffi.js(rpc)).cast()
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Rpc`.
pub fn RpcGroup::prefix(self : RpcGroup, pfx : String) -> RpcGroup {
  ffi_group_prefix(@ffi.js(self), pfx).cast()
}

///|
/// Service token representing the handlers registered for an `RpcGroup`.
#external
pub type RpcHandlers

///|
/// Build a server handler `Layer` for `self` from `entries` (`group.toLayer`).
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Rpc`.
pub fn[E, RIn] RpcGroup::to_layer(
  self : RpcGroup,
  entries : Array[HandlerEntry],
) -> @Effect.Layer[@Effect.Provided[RpcHandlers], E, RIn] {
  let pairs : Array[@ffi.Js] = entries.map(fn(e) {
    @ffi.ffi_pair(@ffi.js(e.tag), e.fn_js)
  })
  @Effect.unsafe_layer_from_js(
    ffi_group_to_layer(@ffi.js(self), FixedArray::from_array(pairs)),
  )
}

// ---- RpcClient & Protocol -------------------------------------------------------

///|
#external
pub type RpcClient

///|
#external
pub type RpcClientProtocol

///|
pub impl @Effect.ServiceTag for RpcClientProtocol with fn service_id() {
  "effect/rpc/RpcClient/Protocol"
}

///|
pub extend RpcClientProtocol with @Effect.ServiceTag::{service_id}

///|
pub(open) trait HasRpcClientProtocol {
  fn rpc_client_protocol_cap(Self) -> @Effect.Provided[RpcClientProtocol]
}

///|
pub impl HasRpcClientProtocol for @Effect.Provided[RpcClientProtocol] with fn rpc_client_protocol_cap(
  self,
) {
  self
}

///|
pub(open) trait HasRpcHandlers {
  fn rpc_handlers_cap(Self) -> @Effect.Provided[RpcHandlers]
}

///|
pub impl HasRpcHandlers for @Effect.Provided[RpcHandlers] with fn rpc_handlers_cap(
  self,
) {
  self
}

///|
/// Build an in-memory client wired directly to the `RpcHandlers` in `R` (`RpcTest.makeClient`).
///
/// - **Upstream**: `effect/rpc/RpcTest.makeClient`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/rpc/RpcTest#makeClient
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/rpc/RpcTest.ts#L28
pub fn[E, R : @Effect.HasScope + HasRpcHandlers] RpcClient::make_test(
  group : RpcGroup,
) -> @Effect.Effect[RpcClient, E, R] {
  let _s : (R) -> @Effect.Provided[@Effect.Scope] = @Effect.HasScope::scope_cap
  let _h : (R) -> @Effect.Provided[RpcHandlers] = HasRpcHandlers::rpc_handlers_cap
  @Effect.unsafe_from_js(ffi_rpc_test_make_client(@ffi.js(group)))
}

///|
/// Build a transport-backed `RpcClient` requiring `RpcClientProtocol` and `Scope`.
///
/// - **Upstream**: `effect/rpc/RpcClient.make`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/rpc/RpcClient#make
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/rpc/RpcClient.ts#L636
pub fn[E, R : @Effect.HasScope + HasRpcClientProtocol] RpcClient::make(
  group : RpcGroup,
) -> @Effect.Effect[RpcClient, E, R] {
  let _s : (R) -> @Effect.Provided[@Effect.Scope] = @Effect.HasScope::scope_cap
  let _p : (R) -> @Effect.Provided[RpcClientProtocol] = HasRpcClientProtocol::rpc_client_protocol_cap
  @Effect.unsafe_from_js(ffi_rpc_client_make(@ffi.js(group)))
}

///|
/// NDJSON over HTTP `RpcClientProtocol` layer (`RpcClient.layerProtocolHttp` + `RpcSerialization.layerNdjson`).
///
/// - **Upstream**: `effect/rpc/RpcClient.layerProtocolHttp`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/rpc/RpcClient#layerProtocolHttp
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/rpc/RpcClient.ts#L1211
pub fn[E, RIn : @Http.HasHttpClient] http_protocol_layer_async(
  url : String,
) -> @Effect.Layer[@Effect.Provided[RpcClientProtocol], E, RIn] {
  let _http : (RIn) -> @Effect.Provided[@Http.HttpClient] = @Http.HasHttpClient::http_client_cap
  let ndjson : @Effect.Layer[@ffi.Js, E, RIn] = @Effect.Layer::unsafe_from_promise(
    ffi_import_ndjson_layer,
  )
  let proto : @Effect.Layer[@Effect.Provided[RpcClientProtocol], E, @ffi.Js] = @Effect.unsafe_layer_from_js(
    ffi_rpc_layer_protocol_http(ffi_http_proto_opts(url)),
  )
  @Effect.unsafe_layer_from_js(
    @ffi.ffi_layer_provide(@ffi.js(proto), @ffi.js(ndjson)),
  )
}

///|
/// Type-safe unary RPC invocation when `Err : Error` (widens `Err | RpcTransportError` into `Error`).
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Rpc`.
pub fn[Req, Res, Err : Error, R] RpcClient::call(
  self : RpcClient,
  rpc : Rpc[Req, Res, Err],
  request : Req,
) -> @Effect.Effect[Res, Error, R] {
  let typed : @Effect.Effect[Res, Err, R] = @Effect.unsafe_from_js(
    @ffi.ffi_map_error(
      ffi_rpc_call(@ffi.js(self), rpc.tag(), @ffi.js(request)),
      decode_transport_or_domain,
    ),
  )
  typed.widen()
}

///|
/// Type-safe unary RPC invocation for any schema-decoded domain error `Err`
/// (including primitive `String` / struct errors), reifying failures into `Result`.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Rpc`.
pub fn[Req, Res, Err, E2, R] RpcClient::call_result(
  self : RpcClient,
  rpc : Rpc[Req, Res, Err],
  request : Req,
) -> @Effect.Effect[Result[Res, RpcFailure[Err]], E2, R] {
  let raw = ffi_rpc_call(@ffi.js(self), rpc.tag(), @ffi.js(request))
  @Effect.unsafe_from_js(
    @ffi.ffi_match_effect(
      raw,
      @ffi.ffi_match_handlers(
        fn(e) {
          let fail_val : Result[Res, RpcFailure[Err]] = if ffi_is_rpc_client_error(
              e,
            ) {
            Err(Transport(@ffi.ffi_error_message(e)))
          } else {
            Err(Domain(e.cast()))
          }
          @ffi.ffi_succeed(@ffi.js(fail_val))
        },
        fn(a) {
          let ok_val : Result[Res, RpcFailure[Err]] = Ok(a.cast())
          @ffi.ffi_succeed(@ffi.js(ok_val))
        },
      ),
    ),
  )
}

///|
/// Type-safe streaming RPC invocation checked against `rpc`'s `Req`, `Item`, and `Err`.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Rpc`.
pub fn[Req, Item, Err, R] RpcClient::call_stream(
  self : RpcClient,
  rpc : RpcStream[Req, Item, Err],
  request : Req,
) -> @Stream.Stream[Item, Error, R] {
  @Stream.unsafe_from_js(
    @ffi.ffi_stream_map_error(
      ffi_rpc_call(@ffi.js(self), rpc.tag(), @ffi.js(request)),
      fn(e) {
        let err : Error = RpcTransportError(message=@ffi.ffi_error_message(e))
        @ffi.js(err)
      },
    ),
  )
}
