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
pub fn RpcTransportError::from_raw(raw : @Effect.RawError) -> RpcTransportError {
  let e = @ffi.js(raw)
  if @ffi.ffi_is_mbt_error(e) {
    e.cast()
  } else {
    RpcTransportError(message=@ffi.ffi_error_message(e))
  }
}

///|
/// Domain failure of an RPC stream whose error type `Err` is not a MoonBit
/// `suberror` (distinguished from `RpcTransportError`).
pub(all) suberror RpcDomainError {
  RpcDomainError(message~ : String)
}

///|
pub impl Show for RpcDomainError with fn output(self, logger) {
  let RpcDomainError(message~) = self
  logger.write_string(message)
}

///|
pub extend RpcDomainError with Show::{to_string, output}

///|
/// - **Extension**: MoonBit `suberror` / standard trait accessor helper.
pub fn RpcDomainError::message(self : RpcDomainError) -> String {
  let RpcDomainError(message~) = self
  message
}

///|
/// Outcome of an RPC call whose domain error `E` is an arbitrary value (not
/// necessarily a MoonBit `suberror`). `Unexpected` catches failures that do not
/// match the RPC's declared error schema (e.g. from stale handles or mismatched
/// middleware definitions).
pub(all) enum RpcFailure[E] {
  Domain(E)
  Transport(String)
  Unexpected(String)
}

///|
fn decode_transport_or_domain(e : @ffi.Js) -> @ffi.Js {
  if @ffi.ffi_is_mbt_error(e) {
    e
  } else if ffi_is_rpc_client_error(e) {
    let err : Error = RpcTransportError(message=@ffi.ffi_error_message(e))
    @ffi.js(err)
  } else {
    let err : Error = RpcDomainError(message=@ffi.ffi_error_message(e))
    @ffi.js(err)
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
/// Return a copy of `self` with `pfx` prepended to its `_tag` (`rpc.prefix(pfx)`),
/// matching `RpcGroup::prefix(pfx)` for server handler registration and client calls.
///
/// - **Extension**: Prefixed unary RPC handle helper in `opraying/effect/Rpc`.
pub fn[Req, Res, Err] Rpc::prefix(
  self : Rpc[Req, Res, Err],
  pfx : String,
) -> Rpc[Req, Res, Err] {
  ffi_rpc_prefix(@ffi.js(self), pfx).cast()
}

///|
/// Unary RPC procedure paired with an `RpcProvideMiddleware` whose error type
/// is statically unified with `Err` and whose per-request value `Svc` is passed
/// directly to `ProvidedRpc::handler_in` (zero placeholder services in `deps`).
pub struct ProvidedRpc[Req, Res, Err, Svc] {
  priv inner : Rpc[Req, Res, Err]
  priv svc_key : @ffi.Js
  priv _phantom : Svc?
}

///|
/// Access the underlying `Rpc[Req, Res, Err]` (e.g. for `RpcClient::call` /
/// `call_result`) with the exact unified error type `Err`.
///
/// - **Extension**: Service-provided RPC accessor in `opraying/effect/Rpc`.
pub fn[Req, Res, Err, Svc] ProvidedRpc::rpc(
  self : ProvidedRpc[Req, Res, Err, Svc],
) -> Rpc[Req, Res, Err] {
  self.inner
}

///|
/// Return a copy of `self` with `pfx` prepended to its RPC tag, preserving
/// middleware service injection (`svc_key`).
///
/// - **Extension**: Prefixed service-provided unary RPC handle helper in `opraying/effect/Rpc`.
pub fn[Req, Res, Err, Svc] ProvidedRpc::prefix(
  self : ProvidedRpc[Req, Res, Err, Svc],
  pfx : String,
) -> ProvidedRpc[Req, Res, Err, Svc] {
  {
    inner: ffi_rpc_prefix(@ffi.js(self.inner), pfx).cast(),
    svc_key: self.svc_key,
    _phantom: None,
  }
}

///|
/// Implement `self` with a typed server handler receiving `(req, svc)` where
/// `svc` is produced per request by its `RpcProvideMiddleware`.
///
/// - **Extension**: Service-provided unary RPC handler constructor in `opraying/effect/Rpc`.
pub fn[Req, Res, Err, Svc, R] ProvidedRpc::handler_in(
  self : ProvidedRpc[Req, Res, Err, Svc],
  f : (Req, Svc) -> @Effect.Effect[Res, Err, R],
) -> HandlerEntryIn[R] {
  let skey = self.svc_key
  {
    tag: self.inner.tag(),
    fn_js: @ffi.js(fn(raw_req : @ffi.Js) -> @ffi.Js {
      ffi_rpc_eff_context_with(fn(req_ctx) {
        let svc : Svc = @ffi.ffi_context_get(req_ctx, skey).cast()
        @ffi.js(f(raw_req.cast(), svc))
      })
    }),
    _phantom: None,
  }
}

///|
/// Attach an `RpcMiddleware[Err]` whose error type matches `self`'s `Err`.
///
/// - **Extension**: Middleware chaining on `ProvidedRpc` in `opraying/effect/Rpc`.
pub fn[Req, Res, Err, Svc] ProvidedRpc::middleware(
  self : ProvidedRpc[Req, Res, Err, Svc],
  mw : RpcMiddleware[Err],
) -> ProvidedRpc[Req, Res, Err, Svc] {
  {
    inner: ffi_rpc_middleware(@ffi.js(self.inner), @ffi.js(mw)).cast(),
    svc_key: self.svc_key,
    _phantom: None,
  }
}

///|
/// Attach an infallible `RpcMiddleware[@Effect.NoError]` to `self`.
///
/// - **Extension**: Infallible middleware chaining on `ProvidedRpc` in `opraying/effect/Rpc`.
pub fn[Req, Res, Err, Svc] ProvidedRpc::middleware_infallible(
  self : ProvidedRpc[Req, Res, Err, Svc],
  mw : RpcMiddleware[@Effect.NoError],
) -> ProvidedRpc[Req, Res, Err, Svc] {
  {
    inner: ffi_rpc_middleware(@ffi.js(self.inner), @ffi.js(mw)).cast(),
    svc_key: self.svc_key,
    _phantom: None,
  }
}

///|
/// Attach an `RpcMiddleware[Err]` whose error type matches this unary RPC's `Err`.
///
/// - **Extension**: Type-safe RPC middleware attachment in `opraying/effect/Rpc`.
pub fn[Req, Res, Err] Rpc::middleware(
  self : Rpc[Req, Res, Err],
  mw : RpcMiddleware[Err],
) -> Rpc[Req, Res, Err] {
  ffi_rpc_middleware(@ffi.js(self), @ffi.js(mw)).cast()
}

///|
/// Attach an infallible `RpcMiddleware[@Effect.NoError]` to this unary RPC.
///
/// - **Extension**: Infallible RPC middleware attachment in `opraying/effect/Rpc`.
pub fn[Req, Res, Err] Rpc::middleware_infallible(
  self : Rpc[Req, Res, Err],
  mw : RpcMiddleware[@Effect.NoError],
) -> Rpc[Req, Res, Err] {
  ffi_rpc_middleware(@ffi.js(self), @ffi.js(mw)).cast()
}

///|
/// Attach a service-providing `RpcProvideMiddleware[Svc, Err]` whose error type
/// matches this unary RPC's `Err`, returning a `ProvidedRpc` that passes `Svc`
/// directly into `ProvidedRpc::handler_in`.
///
/// - **Extension**: Type-safe service-providing RPC middleware attachment in `opraying/effect/Rpc`.
pub fn[Req, Res, Err, Svc] Rpc::provide_middleware(
  self : Rpc[Req, Res, Err],
  mw : RpcProvideMiddleware[Svc, Err],
) -> ProvidedRpc[Req, Res, Err, Svc] {
  {
    inner: ffi_rpc_middleware(@ffi.js(self), @ffi.js(mw)).cast(),
    svc_key: mw.svc_key(),
    _phantom: None,
  }
}

///|
/// Attach a fallible `RpcProvideMiddleware[Svc, MwErr]` to an infallible unary
/// RPC (`Err = NoError`), refining the RPC's error type to `MwErr`.
///
/// - **Extension**: Type-safe service-providing middleware attachment for infallible RPCs in `opraying/effect/Rpc`.
pub fn[Req, Res, Svc, MwErr] Rpc::provide_middleware_error(
  self : Rpc[Req, Res, @Effect.NoError],
  mw : RpcProvideMiddleware[Svc, MwErr],
) -> ProvidedRpc[Req, Res, MwErr, Svc] {
  {
    inner: ffi_rpc_middleware(@ffi.js(self), @ffi.js(mw)).cast(),
    svc_key: mw.svc_key(),
    _phantom: None,
  }
}

///|
/// Attach an infallible `RpcProvideMiddleware[Svc, NoError]` to any unary RPC.
///
/// - **Extension**: Infallible service-providing RPC middleware attachment in `opraying/effect/Rpc`.
pub fn[Req, Res, Err, Svc] Rpc::provide_middleware_infallible(
  self : Rpc[Req, Res, Err],
  mw : RpcProvideMiddleware[Svc, @Effect.NoError],
) -> ProvidedRpc[Req, Res, Err, Svc] {
  {
    inner: ffi_rpc_middleware(@ffi.js(self), @ffi.js(mw)).cast(),
    svc_key: mw.svc_key(),
    _phantom: None,
  }
}

///|
/// Streaming RPC procedure paired with an `RpcProvideMiddleware` whose error
/// type is statically unified with `Err` and whose per-request value `Svc` is
/// passed directly to `ProvidedRpcStream::handler_in`.
pub struct ProvidedRpcStream[Req, Item, Err, Svc] {
  priv inner : RpcStream[Req, Item, Err]
  priv svc_key : @ffi.Js
  priv _phantom : Svc?
}

///|
/// Access the underlying `RpcStream[Req, Item, Err]` (e.g. for `call_stream` /
/// `call_stream_typed`) with the exact unified error type `Err`.
///
/// - **Extension**: Service-provided streaming RPC accessor in `opraying/effect/Rpc`.
pub fn[Req, Item, Err, Svc] ProvidedRpcStream::rpc_stream(
  self : ProvidedRpcStream[Req, Item, Err, Svc],
) -> RpcStream[Req, Item, Err] {
  self.inner
}

///|
/// Implement `self` with a typed streaming server handler receiving `(req, svc)`.
///
/// - **Extension**: Service-provided streaming RPC handler constructor in `opraying/effect/Rpc`.
pub fn[Req, Item, Err, Svc, R] ProvidedRpcStream::handler_in(
  self : ProvidedRpcStream[Req, Item, Err, Svc],
  f : (Req, Svc) -> @Stream.Stream[Item, Err, R],
) -> HandlerEntryIn[R] {
  let skey = self.svc_key
  {
    tag: self.inner.tag(),
    fn_js: @ffi.js(fn(raw_req : @ffi.Js) -> @ffi.Js {
      ffi_rpc_stream_unwrap(
        ffi_rpc_eff_context_with(fn(req_ctx) {
          let svc : Svc = @ffi.ffi_context_get(req_ctx, skey).cast()
          @ffi.ffi_succeed(@ffi.js(f(raw_req.cast(), svc)))
        }),
      )
    }),
    _phantom: None,
  }
}

///|
/// Attach an `RpcMiddleware[Err]` whose error type matches `self`'s `Err`.
///
/// - **Extension**: Middleware chaining on `ProvidedRpcStream` in `opraying/effect/Rpc`.
pub fn[Req, Item, Err, Svc] ProvidedRpcStream::middleware(
  self : ProvidedRpcStream[Req, Item, Err, Svc],
  mw : RpcMiddleware[Err],
) -> ProvidedRpcStream[Req, Item, Err, Svc] {
  {
    inner: ffi_rpc_middleware(@ffi.js(self.inner), @ffi.js(mw)).cast(),
    svc_key: self.svc_key,
    _phantom: None,
  }
}

///|
/// Attach an infallible `RpcMiddleware[@Effect.NoError]` to `self`.
///
/// - **Extension**: Infallible middleware chaining on `ProvidedRpcStream` in `opraying/effect/Rpc`.
pub fn[Req, Item, Err, Svc] ProvidedRpcStream::middleware_infallible(
  self : ProvidedRpcStream[Req, Item, Err, Svc],
  mw : RpcMiddleware[@Effect.NoError],
) -> ProvidedRpcStream[Req, Item, Err, Svc] {
  {
    inner: ffi_rpc_middleware(@ffi.js(self.inner), @ffi.js(mw)).cast(),
    svc_key: self.svc_key,
    _phantom: None,
  }
}

///|
/// Return a copy of `self` with `pfx` prepended to its RPC tag, preserving
/// middleware service injection (`svc_key`).
///
/// - **Extension**: Prefixed service-provided streaming RPC handle helper in `opraying/effect/Rpc`.
pub fn[Req, Item, Err, Svc] ProvidedRpcStream::prefix(
  self : ProvidedRpcStream[Req, Item, Err, Svc],
  pfx : String,
) -> ProvidedRpcStream[Req, Item, Err, Svc] {
  {
    inner: ffi_rpc_prefix(@ffi.js(self.inner), pfx).cast(),
    svc_key: self.svc_key,
    _phantom: None,
  }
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
  let stream_schema = ffi_rpc_stream_schema(@ffi.js(item), @ffi.js(error))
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

///|
/// Return a copy of `self` with `pfx` prepended to its `_tag` (`rpc.prefix(pfx)`),
/// matching `RpcGroup::prefix(pfx)` for server handler registration and client calls.
///
/// - **Extension**: Prefixed streaming RPC handle helper in `opraying/effect/Rpc`.
pub fn[Req, Item, Err] RpcStream::prefix(
  self : RpcStream[Req, Item, Err],
  pfx : String,
) -> RpcStream[Req, Item, Err] {
  ffi_rpc_prefix(@ffi.js(self), pfx).cast()
}

///|
/// Attach an `RpcMiddleware[Err]` whose error type matches this streaming RPC's `Err`.
///
/// - **Extension**: Type-safe streaming RPC middleware attachment in `opraying/effect/Rpc`.
pub fn[Req, Item, Err] RpcStream::middleware(
  self : RpcStream[Req, Item, Err],
  mw : RpcMiddleware[Err],
) -> RpcStream[Req, Item, Err] {
  ffi_rpc_middleware(@ffi.js(self), @ffi.js(mw)).cast()
}

///|
/// Attach an infallible `RpcMiddleware[@Effect.NoError]` to this streaming RPC.
///
/// - **Extension**: Infallible streaming RPC middleware attachment in `opraying/effect/Rpc`.
pub fn[Req, Item, Err] RpcStream::middleware_infallible(
  self : RpcStream[Req, Item, Err],
  mw : RpcMiddleware[@Effect.NoError],
) -> RpcStream[Req, Item, Err] {
  ffi_rpc_middleware(@ffi.js(self), @ffi.js(mw)).cast()
}

///|
/// Attach a service-providing `RpcProvideMiddleware[Svc, Err]` whose error type
/// matches this streaming RPC's `Err`.
///
/// - **Extension**: Type-safe service-providing streaming RPC middleware attachment in `opraying/effect/Rpc`.
pub fn[Req, Item, Err, Svc] RpcStream::provide_middleware(
  self : RpcStream[Req, Item, Err],
  mw : RpcProvideMiddleware[Svc, Err],
) -> ProvidedRpcStream[Req, Item, Err, Svc] {
  {
    inner: ffi_rpc_middleware(@ffi.js(self), @ffi.js(mw)).cast(),
    svc_key: mw.svc_key(),
    _phantom: None,
  }
}

///|
/// Attach a fallible `RpcProvideMiddleware[Svc, MwErr]` to an infallible
/// streaming RPC (`Err = NoError`), refining its error type to `MwErr`.
///
/// - **Extension**: Type-safe service-providing middleware attachment for infallible streaming RPCs in `opraying/effect/Rpc`.
pub fn[Req, Item, Svc, MwErr] RpcStream::provide_middleware_error(
  self : RpcStream[Req, Item, @Effect.NoError],
  mw : RpcProvideMiddleware[Svc, MwErr],
) -> ProvidedRpcStream[Req, Item, MwErr, Svc] {
  {
    inner: ffi_rpc_middleware(@ffi.js(self), @ffi.js(mw)).cast(),
    svc_key: mw.svc_key(),
    _phantom: None,
  }
}

///|
/// Attach an infallible `RpcProvideMiddleware[Svc, NoError]` to any streaming RPC.
///
/// - **Extension**: Infallible service-providing streaming RPC middleware attachment in `opraying/effect/Rpc`.
pub fn[Req, Item, Err, Svc] RpcStream::provide_middleware_infallible(
  self : RpcStream[Req, Item, Err],
  mw : RpcProvideMiddleware[Svc, @Effect.NoError],
) -> ProvidedRpcStream[Req, Item, Err, Svc] {
  {
    inner: ffi_rpc_middleware(@ffi.js(self), @ffi.js(mw)).cast(),
    svc_key: mw.svc_key(),
    _phantom: None,
  }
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
/// Service-ful server handler registration whose execution requires environment `R`.
pub struct HandlerEntryIn[R] {
  priv tag : String
  priv fn_js : @ffi.Js
  priv _phantom : R?
}

///|
/// Implement `self` with a typed server handler requiring service environment `R`.
///
/// - **Extension**: Service-ful unary RPC handler constructor in `opraying/effect/Rpc`.
pub fn[Req, Res, Err, R] Rpc::handler_in(
  self : Rpc[Req, Res, Err],
  f : (Req) -> @Effect.Effect[Res, Err, R],
) -> HandlerEntryIn[R] {
  {
    tag: self.tag(),
    fn_js: @ffi.js(fn(raw_req : @ffi.Js) -> @ffi.Js {
      @ffi.js(f(raw_req.cast()))
    }),
    _phantom: None,
  }
}

///|
/// Implement `self` with a typed streaming server handler requiring service environment `R`.
///
/// - **Extension**: Service-ful streaming RPC handler constructor in `opraying/effect/Rpc`.
pub fn[Req, Item, Err, R] RpcStream::handler_in(
  self : RpcStream[Req, Item, Err],
  f : (Req) -> @Stream.Stream[Item, Err, R],
) -> HandlerEntryIn[R] {
  {
    tag: self.tag(),
    fn_js: @ffi.js(fn(raw_req : @ffi.Js) -> @ffi.Js {
      @ffi.js(f(raw_req.cast()))
    }),
    _phantom: None,
  }
}

///|
/// Lift a `NoEnv` `HandlerEntry` into any service environment `R`.
///
/// - **Extension**: RPC handler lifting combinator in `opraying/effect/Rpc`.
pub fn[R] HandlerEntry::lift(self : HandlerEntry) -> HandlerEntryIn[R] {
  { tag: self.tag, fn_js: self.fn_js, _phantom: None, }
}

///|
/// Prepend `pfx` to this handler entry's RPC tag to match `RpcGroup::prefix(pfx)`.
///
/// - **Extension**: RPC handler prefix combinator in `opraying/effect/Rpc`.
pub fn HandlerEntry::prefix(self : HandlerEntry, pfx : String) -> HandlerEntry {
  { tag: pfx + self.tag, fn_js: self.fn_js, }
}

///|
/// Prepend `pfx` to this service-ful handler entry's RPC tag to match `RpcGroup::prefix(pfx)`.
///
/// - **Extension**: Service-ful RPC handler prefix combinator in `opraying/effect/Rpc`.
pub fn[R] HandlerEntryIn::prefix(
  self : HandlerEntryIn[R],
  pfx : String,
) -> HandlerEntryIn[R] {
  { tag: pfx + self.tag, fn_js: self.fn_js, _phantom: None, }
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
/// Add a service-provided `ProvidedRpc` to this `RpcGroup`.
///
/// - **Extension**: Service-provided RPC registration in `opraying/effect/Rpc`.
pub fn[Req, Res, Err, Svc] RpcGroup::add_provided(
  self : RpcGroup,
  rpc : ProvidedRpc[Req, Res, Err, Svc],
) -> RpcGroup {
  ffi_group_add(@ffi.js(self), @ffi.js(rpc.inner)).cast()
}

///|
/// Add a service-provided `ProvidedRpcStream` to this `RpcGroup`.
///
/// - **Extension**: Service-provided streaming RPC registration in `opraying/effect/Rpc`.
pub fn[Req, Item, Err, Svc] RpcGroup::add_provided_stream(
  self : RpcGroup,
  rpc : ProvidedRpcStream[Req, Item, Err, Svc],
) -> RpcGroup {
  ffi_group_add(@ffi.js(self), @ffi.js(rpc.inner)).cast()
}

///|
/// Merge all procedures from `other` into `self` (`RpcGroup.merge`).
///
/// - **Extension**: RPC group merge combinator in `opraying/effect/Rpc`.
pub fn RpcGroup::merge(self : RpcGroup, other : RpcGroup) -> RpcGroup {
  ffi_group_merge(@ffi.js(self), @ffi.js(other)).cast()
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Rpc`.
pub fn RpcGroup::prefix(self : RpcGroup, pfx : String) -> RpcGroup {
  ffi_group_prefix(@ffi.js(self), pfx).cast()
}

///|
/// Attach an infallible `RpcMiddleware[@Effect.NoError]` to every procedure in
/// `self`. Fallible middleware must be attached per-procedure via
/// `Rpc::middleware` / `Rpc::provide_middleware` so error types stay sound.
///
/// - **Extension**: Type-safe RPC group middleware attachment in `opraying/effect/Rpc`.
pub fn RpcGroup::middleware(
  self : RpcGroup,
  mw : RpcMiddleware[@Effect.NoError],
) -> RpcGroup {
  ffi_group_middleware(@ffi.js(self), @ffi.js(mw)).cast()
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
  entries : ArrayView[HandlerEntry],
) -> @Effect.Layer[@Effect.Provided[RpcHandlers], E, RIn] {
  let pairs : Array[@ffi.Js] = entries.map(fn(e) {
    @ffi.ffi_pair(@ffi.js(e.tag), e.fn_js)
  })
  @Effect.unsafe_layer_from_js(
    ffi_group_to_layer(@ffi.js(self), FixedArray::from_array(pairs)),
  )
}

///|
/// Build a service-ful server handler `Layer` for `self` whose required
/// environment `RIn` tracks every service used by `entries` and optional
/// `middleware_layers` (`group.toLayer`).
///
/// - **Extension**: Service-ful RPC group layer builder in `opraying/effect/Rpc`.
pub fn[E, RIn] RpcGroup::to_layer_in(
  self : RpcGroup,
  entries : ArrayView[HandlerEntryIn[RIn]],
  middleware_layers? : ArrayView[@Effect.Layer[@Effect.NoEnv, E, RIn]],
) -> @Effect.Layer[@Effect.Provided[RpcHandlers], E, RIn] {
  let pairs : FixedArray[@ffi.Js] = FixedArray::makei(entries.length(), fn(i) {
    @ffi.ffi_pair(@ffi.js(entries[i].tag), entries[i].fn_js)
  })
  let base = ffi_group_to_layer(@ffi.js(self), pairs)
  match middleware_layers {
    None => @Effect.unsafe_layer_from_js(base)
    Some(mws) =>
      if mws.is_empty() {
        @Effect.unsafe_layer_from_js(base)
      } else {
        let mut mw_acc = @ffi.js(mws[0])
        for i in 1..<mws.length() {
          mw_acc = ffi_rpc_layer_merge_2(mw_acc, @ffi.js(mws[i]))
        }
        @Effect.unsafe_layer_from_js(ffi_rpc_layer_provide_merge(base, mw_acc))
      }
  }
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
fn rpc_headers_to_js(headers : Map[String, String]?) -> @ffi.Js {
  match headers {
    None => @ffi.ffi_undefined()
    Some(m) => {
      let ks : Array[String] = []
      let vs : Array[String] = []
      for k, v in m {
        ks.push(k)
        vs.push(v)
      }
      ffi_rpc_headers_obj(
        FixedArray::from_array(ks),
        FixedArray::from_array(vs),
      )
    }
  }
}

///|
/// Type-safe unary RPC invocation when `Err : Error` (widens `Err | RpcTransportError` into `Error`).
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Rpc`.
pub fn[Req, Res, Err : Error, R] RpcClient::call(
  self : RpcClient,
  rpc : Rpc[Req, Res, Err],
  request : Req,
  headers? : Map[String, String],
) -> @Effect.Effect[Res, Error, R] {
  let typed : @Effect.Effect[Res, Err, R] = @Effect.unsafe_from_js(
    @ffi.ffi_map_error(
      ffi_rpc_call_opts(
        @ffi.js(self),
        rpc.tag(),
        @ffi.js(request),
        rpc_headers_to_js(headers),
      ),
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
  headers? : Map[String, String],
) -> @Effect.Effect[Result[Res, RpcFailure[Err]], E2, R] {
  let raw = ffi_rpc_call_opts(
    @ffi.js(self),
    rpc.tag(),
    @ffi.js(request),
    rpc_headers_to_js(headers),
  )
  @Effect.unsafe_from_js(
    @ffi.ffi_match_effect(
      raw,
      @ffi.ffi_match_handlers(
        fn(e) {
          let fail_val : Result[Res, RpcFailure[Err]] = if ffi_is_rpc_client_error(
              e,
            ) {
            Err(Transport(@ffi.ffi_error_message(e)))
          } else if ffi_rpc_matches_error(
              @ffi.js(rpc),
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
          let ok_val : Result[Res, RpcFailure[Err]] = Ok(a.cast())
          @ffi.ffi_succeed(@ffi.js(ok_val))
        },
      ),
    ),
  )
}

///|
/// Type-safe streaming RPC invocation for any schema-decoded error `Err`.
/// Maps transport failures to `RpcTransportError` and domain/middleware errors
/// to `RpcDomainError` (never passing non-`Error` MoonBit enums into `Error`).
/// For lossless MoonBit `suberror` pass-through, use `call_stream_typed`.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Rpc`.
pub fn[Req, Item, Err, R] RpcClient::call_stream(
  self : RpcClient,
  rpc : RpcStream[Req, Item, Err],
  request : Req,
  headers? : Map[String, String],
) -> @Stream.Stream[Item, Error, R] {
  @Stream.unsafe_from_js(
    @ffi.ffi_stream_map_error(
      ffi_rpc_call_opts(
        @ffi.js(self),
        rpc.tag(),
        @ffi.js(request),
        rpc_headers_to_js(headers),
      ),
      fn(e) {
        let err : Error = if ffi_is_rpc_client_error(e) {
          RpcTransportError(message=@ffi.ffi_error_message(e))
        } else {
          RpcDomainError(message=@ffi.ffi_error_message(e))
        }
        @ffi.js(err)
      },
    ),
  )
}

///|
/// Type-safe streaming RPC invocation when `Err : Error` (a MoonBit `suberror`),
/// preserving typed `Err` values losslessly while mapping transport failures to
/// `RpcTransportError`.
///
/// - **Extension**: Lossless `suberror`-preserving streaming RPC call in `opraying/effect/Rpc`.
pub fn[Req, Item, Err : Error, R] RpcClient::call_stream_typed(
  self : RpcClient,
  rpc : RpcStream[Req, Item, Err],
  request : Req,
  headers? : Map[String, String],
) -> @Stream.Stream[Item, Error, R] {
  let _err_witness : (@Effect.Effect[Unit, Err, @Effect.NoEnv]) -> @Effect.Effect[
    Unit,
    Error,
    @Effect.NoEnv,
  ] = @Effect.Effect::widen
  ignore(_err_witness)
  @Stream.unsafe_from_js(
    @ffi.ffi_stream_map_error(
      ffi_rpc_call_opts(
        @ffi.js(self),
        rpc.tag(),
        @ffi.js(request),
        rpc_headers_to_js(headers),
      ),
      decode_transport_or_domain,
    ),
  )
}

///|
/// Return the unprefixed key name of this RPC procedure.
///
/// - **Upstream**: `effect/rpc/Rpc.Rpc.key`
pub fn[Req, Res, Err] Rpc::key(self : Rpc[Req, Res, Err]) -> String {
  ffi_rpc_key(@ffi.js(self))
}

///|
/// Return the RPC's payload schema.
///
/// - **Upstream**: `effect/rpc/Rpc.Rpc.payloadSchema`
pub fn[Req, Res, Err] Rpc::payload_schema(
  self : Rpc[Req, Res, Err],
) -> @Schema.Schema[Req, @Schema.Wire] {
  ffi_rpc_payload_schema(@ffi.js(self)).cast()
}

///|
/// Return the RPC's success response schema.
///
/// - **Upstream**: `effect/rpc/Rpc.Rpc.successSchema`
pub fn[Req, Res, Err] Rpc::success_schema(
  self : Rpc[Req, Res, Err],
) -> @Schema.Schema[Res, @Schema.Wire] {
  ffi_rpc_success_schema(@ffi.js(self)).cast()
}

///|
/// Return the RPC's error schema.
///
/// - **Upstream**: `effect/rpc/Rpc.Rpc.errorSchema`
pub fn[Req, Res, Err] Rpc::error_schema(
  self : Rpc[Req, Res, Err],
) -> @Schema.Schema[Err, @Schema.Wire] {
  ffi_rpc_error_schema(@ffi.js(self)).cast()
}

///|
/// Return all RPC tag keys registered in this `RpcGroup`.
///
/// - **Upstream**: `effect/rpc/RpcGroup.RpcGroup.requests`
pub fn RpcGroup::request_tags(self : RpcGroup) -> Array[String] {
  Array::from_fixed_array(ffi_rpc_group_request_tags(@ffi.js(self)))
}

///|
/// Return a new `RpcGroup` omitting procedures whose tags appear in `tags`.
///
/// - **Upstream**: `effect/rpc/RpcGroup.RpcGroup.omit`
pub fn RpcGroup::omit(self : RpcGroup, tags : ArrayView[String]) -> RpcGroup {
  ffi_rpc_group_omit(@ffi.js(self), FixedArray::from_array(tags)).cast()
}

///|
/// Return whether this client protocol supports chunk acknowledgement frames.
///
/// - **Upstream**: `effect/rpc/RpcClient.Protocol.supportsAck`
pub fn Protocol::supports_ack(self : Protocol) -> Bool {
  ffi_rpc_protocol_supports_ack(@ffi.js(self))
}

///|
/// Return whether this client protocol supports `Transferable` objects.
///
/// - **Upstream**: `effect/rpc/RpcClient.Protocol.supportsTransferables`
pub fn Protocol::supports_transferables(self : Protocol) -> Bool {
  ffi_rpc_protocol_supports_transferables(@ffi.js(self))
}

///|
/// Return the MIME content type produced by this `RpcSerialization` format.
///
/// - **Upstream**: `effect/rpc/RpcSerialization.RpcSerialization.contentType`
pub fn RpcSerialization::content_type(self : RpcSerialization) -> String {
  ffi_rpc_ser_content_type(@ffi.js(self))
}

///|
/// Return whether this `RpcSerialization` includes message framing delimiters.
///
/// - **Upstream**: `effect/rpc/RpcSerialization.RpcSerialization.includesFraming`
pub fn RpcSerialization::includes_framing(self : RpcSerialization) -> Bool {
  ffi_rpc_ser_includes_framing(@ffi.js(self))
}

// ---- Context & Annotation Helpers (Extensions) --------------------------------

///|
/// Create or retrieve the cached `@Effect.Key` corresponding to service `id`.
///
/// - **Extension**: Service key lookup helper in `opraying/effect/Rpc`.
pub fn context_service_key(id : String) -> @Effect.Key {
  @ffi.ffi_service_key_cached(id).cast()
}

///|
/// Read a string annotation from an `@Effect.Context` by key name if present.
///
/// - **Extension**: String annotation reader in `opraying/effect/Rpc`.
pub fn context_annotation_string(
  ctx : @Effect.Context,
  key : String,
) -> String? {
  let raw = ffi_rpc_context_get_string(@ffi.js(ctx), key)
  if @ffi.ffi_is_undefined(raw) {
    None
  } else {
    Some(@ffi.ffi_to_string(raw))
  }
}

// ---- ServerClient & Rpc Annotation / Schema Methods (effect/rpc/Rpc) ----------

///|
/// Server-side client metadata associated with an incoming RPC request (`Rpc.ServerClient`).
#external
pub type ServerClient

///|
/// Construct a `ServerClient` with numeric identifier `id` (`Rpc.ServerClient`).
///
/// - **Upstream**: `effect/rpc/Rpc.ServerClient`
pub fn server_client(id : Int32) -> ServerClient {
  let _ = ffi_rpc_mod_touch_rpc()
  ignore(ffi_rpc_mod_rpc())
  ffi_rpc_server_client_new(id).cast()
}

///|
/// Return the numeric client identifier stored on `ServerClient`.
///
/// - **Extension**: Client identifier accessor on `ServerClient` in `opraying/effect/Rpc`.
pub fn ServerClient::id(self : ServerClient) -> Int32 {
  @ffi.ffi_to_int32(ffi_rpc_server_client_id(@ffi.js(self)))
}

///|
/// Return the `@Effect.Context` annotations stored on `ServerClient`.
///
/// - **Extension**: Annotation context accessor on `ServerClient` in `opraying/effect/Rpc`.
pub fn ServerClient::annotations(self : ServerClient) -> @Effect.Context {
  ffi_rpc_server_client_annotations(@ffi.js(self)).cast()
}

///|
/// Add an annotation to this `ServerClient` under service `key`.
///
/// - **Extension**: Annotation mutator on `ServerClient` in `opraying/effect/Rpc`.
pub fn[S] ServerClient::annotate(
  self : ServerClient,
  key : String,
  value : S,
) -> ServerClient {
  ffi_rpc_server_client_annotate(
    @ffi.js(self),
    @ffi.ffi_service_key_cached(key),
    @ffi.js(value),
  ).cast()
}

///|
/// Attach a single context annotation to this unary `Rpc` (`rpc.annotate`).
///
/// - **Upstream**: `effect/rpc/Rpc.Rpc.annotate`
pub fn[Req, Res, Err, S] Rpc::annotate(
  self : Rpc[Req, Res, Err],
  key : String,
  value : S,
) -> Rpc[Req, Res, Err] {
  ffi_rpc_annotate(
    @ffi.js(self),
    @ffi.ffi_service_key_cached(key),
    @ffi.js(value),
  ).cast()
}

///|
/// Merge a `@Effect.Context` of annotations onto this unary `Rpc` (`rpc.annotateMerge`).
///
/// - **Upstream**: `effect/rpc/Rpc.Rpc.annotateMerge`
pub fn[Req, Res, Err] Rpc::annotate_merge(
  self : Rpc[Req, Res, Err],
  context : @Effect.Context,
) -> Rpc[Req, Res, Err] {
  ffi_rpc_annotate_merge(@ffi.js(self), @ffi.js(context)).cast()
}

///|
/// Read the `@Effect.Context` annotations attached to this unary `Rpc` (`rpc.annotations`).
///
/// - **Upstream**: `effect/rpc/Rpc.Rpc.annotations`
pub fn[Req, Res, Err] Rpc::annotations(
  self : Rpc[Req, Res, Err],
) -> @Effect.Context {
  ffi_rpc_annotations(@ffi.js(self)).cast()
}

///|
/// Return the defect `@Schema.Schema` used for unexpected server defects (`rpc.defectSchema`).
///
/// - **Upstream**: `effect/rpc/Rpc.Rpc.defectSchema`
pub fn[Req, Res, Err] Rpc::defect_schema(
  self : Rpc[Req, Res, Err],
) -> @Schema.Schema[@Schema.Unknown, @Schema.Unknown] {
  ffi_rpc_defect_schema(@ffi.js(self)).cast()
}

///|
/// Return the `RpcMiddleware` tags attached to this unary `Rpc` (`rpc.middlewares`).
///
/// - **Upstream**: `effect/rpc/Rpc.Rpc.middlewares`
pub fn[Req, Res, Err] Rpc::middlewares(
  self : Rpc[Req, Res, Err],
) -> Array[RpcMiddleware[@Schema.Unknown]] {
  let raw = ffi_rpc_middlewares(@ffi.js(self))
  Array::makei(raw.length(), fn(i) { raw[i].cast() })
}

///|
/// Replace the error `@Schema.Schema` of this unary `Rpc` (`rpc.setError`).
///
/// - **Upstream**: `effect/rpc/Rpc.Rpc.setError`
pub fn[Req, Res, Err, Err2, EEnc] Rpc::set_error(
  self : Rpc[Req, Res, Err],
  error_schema : @Schema.Schema[Err2, EEnc],
) -> Rpc[Req, Res, Err2] {
  ffi_rpc_set_error(@ffi.js(self), @ffi.js(error_schema)).cast()
}

///|
/// Replace the payload `@Schema.Schema` of this unary `Rpc` (`rpc.setPayload`).
///
/// - **Upstream**: `effect/rpc/Rpc.Rpc.setPayload`
pub fn[Req, Res, Err, Req2, PEnc] Rpc::set_payload(
  self : Rpc[Req, Res, Err],
  payload_schema : @Schema.Schema[Req2, PEnc],
) -> Rpc[Req2, Res, Err] {
  ffi_rpc_set_payload(@ffi.js(self), @ffi.js(payload_schema)).cast()
}

///|
/// Replace the success `@Schema.Schema` of this unary `Rpc` (`rpc.setSuccess`).
///
/// - **Upstream**: `effect/rpc/Rpc.Rpc.setSuccess`
pub fn[Req, Res, Err, Res2, SEnc] Rpc::set_success(
  self : Rpc[Req, Res, Err],
  success_schema : @Schema.Schema[Res2, SEnc],
) -> Rpc[Req, Res2, Err] {
  ffi_rpc_set_success(@ffi.js(self), @ffi.js(success_schema)).cast()
}

///|
/// Return the underlying success `@Schema.Schema` of a streaming `RpcStream`.
///
/// - **Extension**: Success schema accessor on `RpcStream` in `opraying/effect/Rpc`.
pub fn[Req, Item, Err] RpcStream::success_schema(
  self : RpcStream[Req, Item, Err],
) -> @Schema.Schema[@Schema.Unknown, @Schema.Unknown] {
  ffi_rpc_success_schema(@ffi.js(self)).cast()
}

// ---- ConnectionHooks (effect/rpc/RpcClient) ------------------------------------

///|
/// Read the `onConnect` hook Effect on `ConnectionHooks` (`hooks.onConnect`).
///
/// - **Upstream**: `effect/rpc/RpcClient.ConnectionHooks.onConnect`
pub fn[R] ConnectionHooks::on_connect(
  self : ConnectionHooks,
) -> @Effect.Effect[Unit, @Effect.NoError, R] {
  @Effect.unsafe_from_js(ffi_rpc_conn_hooks_on_connect(@ffi.js(self)))
}

///|
/// Read the `onDisconnect` hook Effect on `ConnectionHooks` (`hooks.onDisconnect`).
///
/// - **Upstream**: `effect/rpc/RpcClient.ConnectionHooks.onDisconnect`
pub fn[R] ConnectionHooks::on_disconnect(
  self : ConnectionHooks,
) -> @Effect.Effect[Unit, @Effect.NoError, R] {
  @Effect.unsafe_from_js(ffi_rpc_conn_hooks_on_disconnect(@ffi.js(self)))
}

///|
/// Construct a `ConnectionHooks` service value with `onConnect` and `onDisconnect` Effects.
///
/// - **Extension**: `ConnectionHooks.of` constructor helper in `opraying/effect/Rpc`.
pub fn ConnectionHooks::make(
  on_connect~ : @Effect.Effect[Unit, @Effect.NoError, @Effect.NoEnv],
  on_disconnect~ : @Effect.Effect[Unit, @Effect.NoError, @Effect.NoEnv],
) -> ConnectionHooks {
  ffi_rpc_conn_hooks_of(
    ffi_rpc_mod_conn_hooks(),
    @ffi.js(on_connect),
    @ffi.js(on_disconnect),
  ).cast()
}

///|
/// Build a `Layer` providing `ConnectionHooks` built from `on_connect` and `on_disconnect`.
///
/// - **Extension**: `ConnectionHooks` layer constructor in `opraying/effect/Rpc`.
pub fn[E, RIn] connection_hooks_layer(
  on_connect~ : @Effect.Effect[Unit, @Effect.NoError, @Effect.NoEnv],
  on_disconnect~ : @Effect.Effect[Unit, @Effect.NoError, @Effect.NoEnv],
) -> @Effect.Layer[@Effect.Provided[ConnectionHooks], E, RIn] {
  let hooks = ConnectionHooks::make(on_connect~, on_disconnect~)
  @Effect.unsafe_layer_from_js(
    @ffi.ffi_layer_succeed(
      @ffi.ffi_service_key_cached("effect/rpc/RpcClient/ConnectionHooks"),
      @ffi.js(hooks),
    ),
  )
}

// ---- RpcGroup Annotations & Handler Builders (effect/rpc/RpcGroup) -----------

///|
fn entries_to_pairs(entries : ArrayView[HandlerEntry]) -> FixedArray[@ffi.Js] {
  FixedArray::makei(entries.length(), fn(i) {
    let e = entries[i]
    @ffi.ffi_pair(@ffi.js(e.tag), e.fn_js)
  })
}

///|
/// Attach an annotation directly to this `RpcGroup` (`group.annotate`).
///
/// - **Upstream**: `effect/rpc/RpcGroup.RpcGroup.annotate`
pub fn[S] RpcGroup::annotate(
  self : RpcGroup,
  key : String,
  value : S,
) -> RpcGroup {
  ffi_rpc_group_annotate(
    @ffi.js(self),
    @ffi.ffi_service_key_cached(key),
    @ffi.js(value),
  ).cast()
}

///|
/// Merge a `@Effect.Context` of annotations onto this `RpcGroup` (`group.annotateMerge`).
///
/// - **Upstream**: `effect/rpc/RpcGroup.RpcGroup.annotateMerge`
pub fn RpcGroup::annotate_merge(
  self : RpcGroup,
  context : @Effect.Context,
) -> RpcGroup {
  ffi_rpc_group_annotate_merge(@ffi.js(self), @ffi.js(context)).cast()
}

///|
/// Attach an annotation to every RPC currently inside this `RpcGroup` (`group.annotateRpcs`).
///
/// - **Upstream**: `effect/rpc/RpcGroup.RpcGroup.annotateRpcs`
pub fn[S] RpcGroup::annotate_rpcs(
  self : RpcGroup,
  key : String,
  value : S,
) -> RpcGroup {
  ffi_rpc_group_annotate_rpcs(
    @ffi.js(self),
    @ffi.ffi_service_key_cached(key),
    @ffi.js(value),
  ).cast()
}

///|
/// Merge a `@Effect.Context` of annotations onto every RPC in this `RpcGroup` (`group.annotateRpcsMerge`).
///
/// - **Upstream**: `effect/rpc/RpcGroup.RpcGroup.annotateRpcsMerge`
pub fn RpcGroup::annotate_rpcs_merge(
  self : RpcGroup,
  context : @Effect.Context,
) -> RpcGroup {
  ffi_rpc_group_annotate_rpcs_merge(@ffi.js(self), @ffi.js(context)).cast()
}

///|
/// Read the `@Effect.Context` annotations on this `RpcGroup` (`group.annotations`).
///
/// - **Upstream**: `effect/rpc/RpcGroup.RpcGroup.annotations`
pub fn RpcGroup::annotations(self : RpcGroup) -> @Effect.Context {
  ffi_rpc_group_annotations(@ffi.js(self)).cast()
}

///|
/// Return a typed handler map object for this `RpcGroup` (`group.of`).
///
/// - **Upstream**: `effect/rpc/RpcGroup.RpcGroup.of`
pub fn RpcGroup::of(
  self : RpcGroup,
  handlers : ArrayView[HandlerEntry],
) -> @Schema.Unknown {
  ffi_rpc_group_of(@ffi.js(self), entries_to_pairs(handlers)).cast()
}

///|
/// Build an Effect producing a `@Effect.Context` containing handler entries for `self` (`group.toHandlers`).
///
/// - **Upstream**: `effect/rpc/RpcGroup.RpcGroup.toHandlers`
pub fn[E, R] RpcGroup::to_handlers(
  self : RpcGroup,
  handlers : ArrayView[HandlerEntry],
) -> @Effect.Effect[@Effect.Context, E, R] {
  @Effect.unsafe_from_js(
    ffi_rpc_group_to_handlers(@ffi.js(self), entries_to_pairs(handlers)),
  )
}

///|
/// Build a single-procedure handler `Layer` for `tag` inside this `RpcGroup` (`group.toLayerHandler`).
///
/// - **Upstream**: `effect/rpc/RpcGroup.RpcGroup.toLayerHandler`
pub fn[E, RIn] RpcGroup::to_layer_handler(
  self : RpcGroup,
  tag~ : String,
  handle : (Json, ServerClient, @Http.Headers) -> @Effect.Effect[
    Json,
    Error,
    RIn,
  ],
) -> @Effect.Layer[@Effect.Provided[RpcHandlers], E, RIn] {
  let wrapped = fn(payload : @ffi.Js, options : @ffi.Js) -> @ffi.Js {
    let client : ServerClient = @ffi.ffi_get(options, "client").cast()
    let headers : @Http.Headers = @ffi.ffi_get(options, "headers").cast()
    let eff = handle(@ffi.ffi_js_to_json(payload), client, headers)
    @ffi.ffi_map(@ffi.js(eff), fn(res) {
      let j : Json = res.cast()
      @ffi.ffi_json_to_js(j)
    })
  }
  @Effect.unsafe_layer_from_js(
    ffi_rpc_group_to_layer_handler(@ffi.js(self), tag, wrapped),
  )
}

///|
/// Resolve a single handler function for `tag` from the Effect environment (`group.accessHandler`).
///
/// - **Upstream**: `effect/rpc/RpcGroup.RpcGroup.accessHandler`
pub fn[R] RpcGroup::access_handler(
  self : RpcGroup,
  tag : String,
) -> @Effect.Effect[
  (Json, ServerClient, @Http.Headers) -> @Effect.Effect[
    Json,
    Error,
    @Effect.NoEnv,
  ],
  @Effect.NoError,
  R,
] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(ffi_rpc_group_access_handler(@ffi.js(self), tag), fn(fn_js) {
      let invoker : (Json, ServerClient, @Http.Headers) -> @Effect.Effect[
        Json,
        Error,
        @Effect.NoEnv,
      ] = fn(payload : Json, client : ServerClient, headers : @Http.Headers) {
        let raw_eff = ffi_rpc_invoke_accessed_handler(
          fn_js,
          @ffi.ffi_json_to_js(payload),
          @ffi.js(client),
          @ffi.js(headers),
        )
        @Effect.unsafe_from_js(
          @ffi.ffi_map(
            @ffi.ffi_map_error(raw_eff, fn(e) {
              if @ffi.ffi_is_mbt_error(e) {
                e
              } else {
                @ffi.js(RpcTransportError(message=@ffi.ffi_error_message(e)))
              }
            }),
            fn(res) { @ffi.js(@ffi.ffi_js_to_json(res)) },
          ),
        )
      }
      @ffi.js(invoker)
    }),
  )
}

// ---- RpcSchema Stream Schema Extraction (effect/rpc/RpcSchema) -----------------

///|
/// Extracted streaming item (`success`) and `error` schemas from `schema_get_stream_schemas`.
pub(all) struct StreamSchemas {
  success : @Schema.Schema[@Schema.Unknown, @Schema.Unknown]
  error : @Schema.Schema[@Schema.Unknown, @Schema.Unknown]
}

///|
/// Extract inner `{ success, error }` schemas if `schema` was created as an `RpcSchema.Stream` (`RpcSchema.getStreamSchemas`).
///
/// - **Upstream**: `effect/rpc/RpcSchema.getStreamSchemas`
pub fn[A, I] schema_get_stream_schemas(
  schema : @Schema.Schema[A, I],
) -> StreamSchemas? {
  let opt = ffi_rpc_schema_get_stream_schemas(@ffi.js(schema))
  if ffi_rpc_opt_is_some(opt) {
    let val = ffi_rpc_opt_value(opt)
    Some(StreamSchemas::{
      success: ffi_rpc_stream_schemas_success(val).cast(),
      error: ffi_rpc_stream_schemas_error(val).cast(),
    })
  } else {
    None
  }
}

// ---- RpcSerialization Builtins, Errors & Parser Methods (effect/rpc/RpcSerialization)

///|
/// Convert an `RpcSerializationMakeNdjsonOut` value to `RpcSerialization`.
///
/// - **Extension**: Coercion helper on `RpcSerializationMakeNdjsonOut` in `opraying/effect/Rpc`.
pub fn RpcSerializationMakeNdjsonOut::as_serialization(
  self : RpcSerializationMakeNdjsonOut,
) -> RpcSerialization {
  @ffi.js(self).cast()
}

///|
/// Return the built-in JSON `RpcSerialization` format (`RpcSerialization.json`).
///
/// - **Upstream**: `effect/rpc/RpcSerialization.json`
pub fn serialization_json() -> RpcSerialization {
  ffi_rpc_ser_prop(ffi_rpc_mod_ser(), "json").cast()
}

///|
/// Return the built-in NDJSON `RpcSerialization` format (`RpcSerialization.ndjson`).
///
/// - **Upstream**: `effect/rpc/RpcSerialization.ndjson`
pub fn serialization_ndjson() -> RpcSerialization {
  ffi_rpc_ser_prop(ffi_rpc_mod_ser(), "ndjson").cast()
}

///|
/// Error raised when an NDJSON parser buffer exceeds `maxBufferSize`.
pub(all) suberror MaxBufferSizeExceeded {
  MaxBufferSizeExceeded(max_buffer_size~ : Int32, message~ : String)
}

///|
pub impl Show for MaxBufferSizeExceeded with fn output(self, logger) {
  let MaxBufferSizeExceeded(message~, ..) = self
  logger.write_string(message)
}

///|
pub extend MaxBufferSizeExceeded with Show::{to_string, output}

///|
/// Construct a `MaxBufferSizeExceeded` error (`RpcSerialization.MaxBufferSizeExceeded`).
///
/// - **Upstream**: `effect/rpc/RpcSerialization.MaxBufferSizeExceeded`
pub fn max_buffer_size_exceeded(
  max_buffer_size : Int32,
) -> MaxBufferSizeExceeded {
  let raw = ffi_rpc_max_buf_new(ffi_rpc_mod_ser(), max_buffer_size)
  MaxBufferSizeExceeded(
    max_buffer_size=@ffi.ffi_to_int32(ffi_rpc_max_buf_size(raw)),
    message=@ffi.ffi_error_message(raw),
  )
}

///|
/// Error raised when an NDJSON frame is invalid JSON.
pub(all) suberror NdjsonDecodeError {
  NdjsonDecodeError(message~ : String, cause_message~ : String)
}

///|
pub impl Show for NdjsonDecodeError with fn output(self, logger) {
  let NdjsonDecodeError(message~, ..) = self
  logger.write_string(message)
}

///|
pub extend NdjsonDecodeError with Show::{to_string, output}

///|
/// Construct an `NdjsonDecodeError` error (`RpcSerialization.NdjsonDecodeError`).
///
/// - **Upstream**: `effect/rpc/RpcSerialization.NdjsonDecodeError`
pub fn ndjson_decode_error(cause_message : String) -> NdjsonDecodeError {
  let raw = ffi_rpc_ndjson_err_new(ffi_rpc_mod_ser(), cause_message)
  NdjsonDecodeError(
    message=@ffi.ffi_error_message(raw),
    cause_message=ffi_rpc_ndjson_cause_message(raw),
  )
}

///|
/// Encode a JSON message using this `Parser` instance (`parser.encode`).
///
/// - **Extension**: JSON message encoder on `Parser` in `opraying/effect/Rpc`.
pub fn Parser::encode_json(self : Parser, message : Json) -> String? {
  let out = ffi_rpc_parser_encode(@ffi.js(self), @ffi.ffi_json_to_js(message))
  if @ffi.ffi_is_undefined(out) {
    None
  } else {
    Some(@ffi.ffi_to_string(out))
  }
}

///|
/// Decode a frame string into JSON RPC envelopes using this `Parser`, raising
/// `MaxBufferSizeExceeded`, `NdjsonDecodeError`, or `RpcTransportError`.
///
/// - **Extension**: Safe frame decoder on `Parser` in `opraying/effect/Rpc`.
pub fn Parser::decode(self : Parser, chunk : String) -> Array[Json] raise {
  let res = ffi_rpc_parser_decode_safe(@ffi.js(self), chunk)
  if ffi_rpc_decode_res_ok(res) {
    let items = ffi_rpc_decode_res_items(res)
    Array::makei(items.length(), fn(i) { @ffi.ffi_js_to_json(items[i]) })
  } else {
    let err = ffi_rpc_decode_res_err(res)
    match ffi_rpc_raw_tag(err) {
      "MaxBufferSizeExceeded" =>
        raise MaxBufferSizeExceeded(
          max_buffer_size=@ffi.ffi_to_int32(ffi_rpc_max_buf_size(err)),
          message=@ffi.ffi_error_message(err),
        )
      "NdjsonDecodeError" =>
        raise NdjsonDecodeError(
          message=@ffi.ffi_error_message(err),
          cause_message=ffi_rpc_ndjson_cause_message(err),
        )
      _ => raise RpcTransportError(message=@ffi.ffi_error_message(err))
    }
  }
}

// ---- RpcServer & ServerProtocol (effect/rpc/RpcServer) ------------------------

///|
/// Encoded client-to-server RPC protocol envelope (`FromClientEncoded`).
///
/// - **Upstream**: `effect/rpc/RpcMessage.FromClientEncoded`
#external
pub type FromClientEncoded

///|
/// Construct a `FromClientEncoded` envelope from `Json` for protocol/server tests.
///
/// - **Extension**: JSON-to-`FromClientEncoded` helper in `opraying/effect/Rpc`.
pub fn FromClientEncoded::from_json(json : Json) -> FromClientEncoded {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// Construct a `FromServerEncoded` envelope from `Json` for protocol tests.
///
/// - **Extension**: JSON-to-`FromServerEncoded` helper in `opraying/effect/Rpc`.
pub fn FromServerEncoded::from_json(json : Json) -> FromServerEncoded {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// Convert a `FromServerEncoded` envelope into `Json` for inspection.
///
/// - **Extension**: `FromServerEncoded`-to-JSON helper in `opraying/effect/Rpc`.
pub fn FromServerEncoded::to_json(self : FromServerEncoded) -> Json {
  @ffi.ffi_js_to_json(@ffi.js(self))
}

///|
/// Build an `RpcServerOptionsHandle` with an `onFromServer` callback for `server_make_no_serialization`.
///
/// - **Extension**: `RpcServerOptionsHandle` constructor in `opraying/effect/Rpc`.
pub fn RpcServerOptionsHandle::make(
  on_from_server~ : (FromServerEncoded) -> @Effect.Effect[
    Unit,
    @Effect.NoError,
    @Effect.NoEnv,
  ],
  supports_ack? : Bool,
  span_prefix? : String,
) -> RpcServerOptionsHandle {
  ffi_rpc_server_options_make(
    fn(msg) { @ffi.js(on_from_server(msg.cast())) },
    match supports_ack {
      Some(b) => @ffi.js(b)
      None => @ffi.ffi_undefined()
    },
    match span_prefix {
      Some(s) => @ffi.js(s)
      None => @ffi.ffi_undefined()
    },
  ).cast()
}

///|
/// Build an `RpcServerOptionsHandle` for mounting an `RpcGroup` onto an
/// `HttpRouter` via `server_layer_http` (`RpcServer.layerHttp`).
///
/// - **Extension**: HTTP `RpcServerOptionsHandle` constructor in `opraying/effect/Rpc`.
pub fn RpcServerOptionsHandle::http(
  group : RpcGroup,
  path~ : String = "/rpc",
  protocol~ : String = "http",
  disable_tracing? : Bool,
  span_prefix? : String,
) -> RpcServerOptionsHandle {
  ffi_rpc_server_options_http(
    @ffi.js(group),
    path,
    protocol,
    match disable_tracing {
      Some(b) => @ffi.js(b)
      None => @ffi.ffi_undefined()
    },
    match span_prefix {
      Some(s) => @ffi.js(s)
      None => @ffi.ffi_undefined()
    },
  ).cast()
}

///|
/// Mount `self` as a composable `@Http.RouterLayer` serving RPC requests at
/// `path` (`RpcServer.layerHttp`), providing `handlers` and `serialization`.
/// Can be merged with `@HttpApi.HttpApi::build_router_layer` via
/// `@Http.RouterLayer::merge` and converted to an edge/web handler via
/// `@Http.RouterLayer::to_web_handler`.
///
/// - **Upstream**: `effect/rpc/RpcServer.layerHttp`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/rpc/RpcServer#layerHttp
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/rpc/RpcServer.ts#L1089
pub fn[E, RIn] RpcGroup::to_http_router_layer(
  self : RpcGroup,
  path~ : String = "/rpc",
  handlers~ : @Effect.Layer[@Effect.Provided[RpcHandlers], E, RIn],
  serialization~ : @Effect.Layer[@Effect.Provided[RpcSerialization], E, RIn],
  protocol~ : String = "http",
  disable_tracing? : Bool,
  span_prefix? : String,
) -> @Http.RouterLayer[E, RIn] {
  let opts = RpcServerOptionsHandle::http(
    self,
    path~,
    protocol~,
    disable_tracing?,
    span_prefix?,
  )
  let rpc_layer = ffi_server_layer_http(opts)
  let deps = ffi_rpc_layer_merge_2(@ffi.js(handlers), @ffi.js(serialization))
  @Http.RouterLayer::from_layer_unchecked(
    @Effect.unsafe_layer_from_js(@ffi.ffi_layer_provide(rpc_layer, deps)),
  )
}

///|
/// Write an encoded client message to `RpcServer` (`server.write`).
///
/// - **Upstream**: `effect/rpc/RpcServer.RpcServer.write`
pub fn[R] RpcServer::write(
  self : RpcServer,
  client_id~ : Int32,
  message~ : FromClientEncoded,
) -> @Effect.Effect[Unit, @Effect.NoError, R] {
  @Effect.unsafe_from_js(
    ffi_rpc_server_write(@ffi.js(self), client_id, @ffi.js(message)),
  )
}

///|
/// Disconnect `client_id` from `RpcServer` (`server.disconnect`).
///
/// - **Upstream**: `effect/rpc/RpcServer.RpcServer.disconnect`
pub fn[R] RpcServer::disconnect(
  self : RpcServer,
  client_id : Int32,
) -> @Effect.Effect[Unit, @Effect.NoError, R] {
  @Effect.unsafe_from_js(ffi_rpc_server_disconnect(@ffi.js(self), client_id))
}

///|
/// Effect service tag for `effect/rpc/RpcServer.Protocol`.
#external
pub type ServerProtocol

///|
pub impl @Effect.ServiceTag for ServerProtocol with fn service_id() {
  "effect/rpc/RpcServer/Protocol"
}

///|
pub extend ServerProtocol with @Effect.ServiceTag::{service_id}

///|
/// Capability trait for environments containing `ServerProtocol`.
pub(open) trait HasServerProtocol {
  fn server_protocol_cap(Self) -> @Effect.Provided[ServerProtocol]
}

///|
pub impl HasServerProtocol for @Effect.Provided[ServerProtocol] with fn server_protocol_cap(
  self,
) {
  self
}

///|
/// Retrieve `ServerProtocol` from the Effect environment.
///
/// - **Extension**: Service accessor for `ServerProtocol` in `opraying/effect/Rpc`.
pub fn[E, R : HasServerProtocol] server_protocol() -> @Effect.Effect[
  ServerProtocol,
  E,
  R,
] {
  let _cap : (R) -> @Effect.Provided[ServerProtocol] = HasServerProtocol::server_protocol_cap
  @Effect.service(HasServerProtocol::server_protocol_cap)
}

///|
/// Extract the `ServerProtocol` value returned by `server_make_protocol_http`.
///
/// - **Extension**: `ServerProtocol` coercion helper in `opraying/effect/Rpc`.
pub fn RpcServerMakeProtocolHttpResult::as_protocol(
  self : RpcServerMakeProtocolHttpResult,
) -> ServerProtocol {
  @ffi.js(self).cast()
}

///|
/// Extract the `ServerProtocol` value returned by `server_make_protocol_websocket`.
///
/// - **Extension**: `ServerProtocol` coercion helper in `opraying/effect/Rpc`.
pub fn RpcServerMakeProtocolWebsocketResult::as_protocol(
  self : RpcServerMakeProtocolWebsocketResult,
) -> ServerProtocol {
  @ffi.js(self).cast()
}

///|
/// Extract the `protocol` field returned by `server_make_protocol_with_http_effect`.
///
/// - **Extension**: `protocol` field accessor in `opraying/effect/Rpc`.
pub fn RpcServerMakeProtocolWithHttpEffectResult::protocol(
  self : RpcServerMakeProtocolWithHttpEffectResult,
) -> ServerProtocol {
  ffi_rpc_make_proto_with_http_proto(@ffi.js(self)).cast()
}

///|
/// Extract the `httpEffect` handler Effect returned by `server_make_protocol_with_http_effect`.
///
/// - **Extension**: `httpEffect` field accessor in `opraying/effect/Rpc`.
pub fn[RHttp : @Http.HasHttpServerRequest + @Effect.HasScope] RpcServerMakeProtocolWithHttpEffectResult::http_effect(
  self : RpcServerMakeProtocolWithHttpEffectResult,
) -> @Effect.Effect[@Http.HttpServerResponse, @Effect.NoError, RHttp] {
  let _req : (RHttp) -> @Effect.Provided[@Http.HttpServerRequest] = @Http.HasHttpServerRequest::http_server_request_cap
  let _sc : (RHttp) -> @Effect.Provided[@Effect.Scope] = @Effect.HasScope::scope_cap
  ignore(_req)
  ignore(_sc)
  @Effect.unsafe_from_js(ffi_rpc_make_proto_with_http_effect(@ffi.js(self)))
}

///|
/// Return the currently connected client IDs (`protocol.clientIds`).
///
/// - **Upstream**: `effect/rpc/RpcServer.Protocol.clientIds`
pub fn[R] ServerProtocol::client_ids(
  self : ServerProtocol,
) -> @Effect.Effect[Array[Int32], @Effect.NoError, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(ffi_rpc_server_protocol_prop(@ffi.js(self), "clientIds"), fn(
      set_js,
    ) {
      let items = ffi_rpc_set_to_array(set_js)
      @ffi.js(
        Array::makei(items.length(), fn(i) { @ffi.ffi_to_int32(items[i]) }),
      )
    }),
  )
}

///|
/// Derive a protocol-specific codec schema for `schema` (`protocol.codecFor`).
///
/// - **Upstream**: `effect/rpc/RpcServer.Protocol.codecFor`
pub fn[A, I] ServerProtocol::codec_for(
  self : ServerProtocol,
  schema : @Schema.Schema[A, I],
) -> @Schema.Schema[@Schema.Unknown, @Schema.Unknown] {
  ffi_rpc_server_protocol_codec_for(@ffi.js(self), @ffi.js(schema)).cast()
}

///|
/// Return the queue of disconnected client IDs (`protocol.disconnects`).
///
/// - **Upstream**: `effect/rpc/RpcServer.Protocol.disconnects`
pub fn ServerProtocol::disconnects(self : ServerProtocol) -> @State.Dequeue {
  ffi_rpc_server_protocol_prop(@ffi.js(self), "disconnects").cast()
}

///|
/// End the protocol session for `client_id` (`protocol.end`).
///
/// - **Upstream**: `effect/rpc/RpcServer.Protocol.end`
pub fn[R] ServerProtocol::end(
  self : ServerProtocol,
  client_id : Int32,
) -> @Effect.Effect[Unit, @Effect.NoError, R] {
  @Effect.unsafe_from_js(ffi_rpc_server_protocol_end(@ffi.js(self), client_id))
}

///|
/// Run the protocol read loop invoking `f` per incoming `FromClientEncoded` (`protocol.run`).
///
/// - **Upstream**: `effect/rpc/RpcServer.Protocol.run`
pub fn[R] ServerProtocol::run(
  self : ServerProtocol,
  f : (Int32, FromClientEncoded) -> @Effect.Effect[
    Unit,
    @Effect.NoError,
    @Effect.NoEnv,
  ],
) -> @Effect.Effect[@Schema.Unknown, @Effect.NoError, R] {
  @Effect.unsafe_from_js(
    ffi_rpc_server_protocol_run(@ffi.js(self), fn(cid, data) {
      @ffi.js(f(@ffi.ffi_to_int32(cid), data.cast()))
    }),
  )
}

///|
/// Send an encoded server message to `client_id` (`protocol.send`).
///
/// - **Upstream**: `effect/rpc/RpcServer.Protocol.send`
pub fn[R] ServerProtocol::send(
  self : ServerProtocol,
  client_id : Int32,
  response : FromServerEncoded,
  transferables? : ArrayView[Transferable],
) -> @Effect.Effect[Unit, @Effect.NoError, R] {
  let trans_js = match transferables {
    None => @ffi.ffi_undefined()
    Some(ts) =>
      @ffi.js(FixedArray::makei(ts.length(), fn(i) { @ffi.js(ts[i]) }))
  }
  @Effect.unsafe_from_js(
    ffi_rpc_server_protocol_send(
      @ffi.js(self),
      client_id,
      @ffi.js(response),
      trans_js,
    ),
  )
}

///|
/// Return whether this server protocol supports stream chunk acknowledgements (`protocol.supportsAck`).
///
/// - **Upstream**: `effect/rpc/RpcServer.Protocol.supportsAck`
pub fn ServerProtocol::supports_ack(self : ServerProtocol) -> Bool {
  ffi_rpc_server_protocol_bool(@ffi.js(self), "supportsAck")
}

///|
/// Return whether this server protocol supports fire-and-forget notifications (`protocol.supportsNotifications`).
///
/// - **Upstream**: `effect/rpc/RpcServer.Protocol.supportsNotifications`
pub fn ServerProtocol::supports_notifications(self : ServerProtocol) -> Bool {
  ffi_rpc_server_protocol_bool(@ffi.js(self), "supportsNotifications")
}

///|
/// Return whether this server protocol propagates tracing spans (`protocol.supportsSpanPropagation`).
///
/// - **Upstream**: `effect/rpc/RpcServer.Protocol.supportsSpanPropagation`
pub fn ServerProtocol::supports_span_propagation(self : ServerProtocol) -> Bool {
  ffi_rpc_server_protocol_bool(@ffi.js(self), "supportsSpanPropagation")
}

///|
/// Return whether this server protocol supports structured transferables (`protocol.supportsTransferables`).
///
/// - **Upstream**: `effect/rpc/RpcServer.Protocol.supportsTransferables`
pub fn ServerProtocol::supports_transferables(self : ServerProtocol) -> Bool {
  ffi_rpc_server_protocol_bool(@ffi.js(self), "supportsTransferables")
}

///|
/// Create an HTTP request handler Effect serving `group` (`RpcServer.toHttpEffect`).
///
/// - **Upstream**: `effect/rpc/RpcServer.toHttpEffect`
pub fn[R, RHttp : @Http.HasHttpServerRequest + @Effect.HasScope] server_to_http_effect(
  group : RpcGroup,
  options? : RpcServerOptionsHandle,
) -> @Effect.Effect[
  @Effect.Effect[@Http.HttpServerResponse, @Effect.NoError, RHttp],
  @Effect.NoError,
  R,
] {
  let _req : (RHttp) -> @Effect.Provided[@Http.HttpServerRequest] = @Http.HasHttpServerRequest::http_server_request_cap
  let _sc : (RHttp) -> @Effect.Provided[@Effect.Scope] = @Effect.HasScope::scope_cap
  ignore(_req)
  ignore(_sc)
  @Effect.unsafe_from_js(
    ffi_rpc_server_to_http_effect(
      @ffi.js(group),
      match options {
        Some(o) => @ffi.js(o)
        None => @ffi.ffi_undefined()
      },
    ),
  )
}

///|
/// Create an HTTP/WebSocket upgrade handler Effect serving `group` (`RpcServer.toHttpEffectWebsocket`).
///
/// - **Upstream**: `effect/rpc/RpcServer.toHttpEffectWebsocket`
pub fn[R, RHttp : @Http.HasHttpServerRequest + @Effect.HasScope] server_to_http_effect_websocket(
  group : RpcGroup,
  options? : RpcServerOptionsHandle,
) -> @Effect.Effect[
  @Effect.Effect[@Http.HttpServerResponse, @Effect.NoError, RHttp],
  @Effect.NoError,
  R,
] {
  let _req : (RHttp) -> @Effect.Provided[@Http.HttpServerRequest] = @Http.HasHttpServerRequest::http_server_request_cap
  let _sc : (RHttp) -> @Effect.Provided[@Effect.Scope] = @Effect.HasScope::scope_cap
  ignore(_req)
  ignore(_sc)
  @Effect.unsafe_from_js(
    ffi_rpc_server_to_http_effect_websocket(
      @ffi.js(group),
      match options {
        Some(o) => @ffi.js(o)
        None => @ffi.ffi_undefined()
      },
    ),
  )
}
