// Generated auxiliary types and named string-union enums by scripts/gen-effect.mjs for Rpc. Do not edit.

///|
/// - **Extension**: Generated opaque handle for `Rpc`.
#external
pub type Constraint

///|
/// - **Extension**: Generated opaque handle for `Rpc`.
#external
pub type FromClientEncoded

///|
/// - **Extension**: Generated opaque handle for `Rpc`.
#external
pub type FromServerEncoded

///|
/// - **Extension**: Generated opaque handle for `Rpc`.
#external
pub type OpenRpcOptions

///|
/// Construct a `OpenRpcOptions` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn OpenRpcOptions::from_json(json : Json) -> OpenRpcOptions {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Rpc`.
#external
pub type OpenRPCSpec

///|
/// Read the `openrpc` field of `OpenRPCSpec`.
///
/// - **Upstream**: `effect/rpc/OpenRpc.OpenRPCSpec.openrpc`
/// - **TS Signature**: `openrpc: "1.3.2"`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/rpc/OpenRpc#OpenRPCSpec
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/rpc/OpenRpc.ts#L31
pub fn OpenRPCSpec::openrpc(self : OpenRPCSpec) -> String {
  ffi_get_open_rpc_spec_openrpc(self)
}

///|
/// - **Extension**: Generated opaque handle for `Rpc`.
#external
pub type OutDefault

///|
/// - **Extension**: Generated opaque handle for `Rpc`.
#external
pub type Parser

///|
/// - **Extension**: Generated opaque handle for `Rpc`.
#external
pub type ProtocolCodecForOut

///|
/// - **Extension**: Generated opaque handle for `Rpc`.
#external
pub type RpcClientMakeNoSerializationResult

///|
/// - **Extension**: Generated opaque handle for `Rpc`.
#external
pub type RpcClientMakeProtocolHttpResult

///|
/// - **Extension**: Generated opaque handle for `Rpc`.
#external
pub type RpcClientMakeProtocolSocketResult

///|
/// - **Extension**: Generated opaque handle for `Rpc`.
#external
pub type RpcClientMakeProtocolWorkerResult

///|
/// - **Extension**: Generated opaque handle for `Rpc`.
#external
pub type RpcClientOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `Rpc`.
#external
pub type RpcCustomOut

///|
/// - **Extension**: Generated opaque handle for `Rpc`.
#external
pub type RpcF

///|
/// - **Extension**: Generated opaque handle for `Rpc`.
#external
pub type RpcMiddlewareServiceOut

///|
/// - **Extension**: Generated opaque handle for `Rpc`.
#external
pub type RpcObject

///|
/// - **Extension**: Generated opaque handle for `Rpc`.
#external
pub type RpcSerializationCodecForOut

///|
/// - **Extension**: Generated opaque handle for `Rpc`.
#external
pub type RpcSerializationJsonRpcOut

///|
/// - **Extension**: Generated opaque handle for `Rpc`.
#external
pub type RpcSerializationMakeNdjsonOut

///|
/// - **Extension**: Generated opaque handle for `Rpc`.
#external
pub type RpcSerializationNdJsonRpcOut

///|
/// - **Extension**: Generated opaque handle for `Rpc`.
#external
pub type RpcSerializationOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `Rpc`.
#external
pub type RpcServer

///|
/// - **Extension**: Generated opaque handle for `Rpc`.
#external
pub type RpcServerMakeProtocolHttpResult

///|
/// - **Extension**: Generated opaque handle for `Rpc`.
#external
pub type RpcServerMakeProtocolWebsocketResult

///|
/// - **Extension**: Generated opaque handle for `Rpc`.
#external
pub type RpcServerMakeProtocolWithHttpEffectResult

///|
/// - **Extension**: Generated opaque handle for `Rpc`.
#external
pub type RpcServerOptions

///|
/// Construct a `RpcServerOptions` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn RpcServerOptions::from_json(json : Json) -> RpcServerOptions {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Rpc`.
#external
pub type RpcServerOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `Rpc`.
#external
pub type RpcWorkerBuild

///|
/// - **Extension**: Generated opaque handle for `Rpc`.
#external
pub type RpcWorkerEffect

///|
/// - **Extension**: Generated opaque handle for `Rpc`.
#external
pub type RpcWorkerInitialMessageResult

///|
/// - **Extension**: Generated opaque handle for `Rpc`.
#external
pub type RpcWorkerMakeInitialMessageResult

///|
/// - **Extension**: Generated opaque handle for `Rpc`.
#external
pub type RpcWrapOut

///|
/// - **Extension**: Generated opaque handle for `Rpc`.
#external
pub type StreamOptions

///|
/// Construct a `StreamOptions` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn StreamOptions::from_json(json : Json) -> StreamOptions {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Rpc`.
#external
pub type Transferable

///|
/// - **Extension**: Generated opaque handle for `Rpc`.
#external
pub type Wrapper

///|
/// Read the `fork` field of `Wrapper`.
///
/// - **Upstream**: `effect/rpc/Rpc.Wrapper.fork`
/// - **TS Signature**: `fork: boolean`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/rpc/Rpc#Wrapper
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/rpc/Rpc.ts#L1300
pub fn Wrapper::fork(self : Wrapper) -> Bool {
  @ffi.ffi_to_bool(ffi_get_wrapper_fork(self))
}

///|
/// Read the `uninterruptible` field of `Wrapper`.
///
/// - **Upstream**: `effect/rpc/Rpc.Wrapper.uninterruptible`
/// - **TS Signature**: `uninterruptible: boolean`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/rpc/Rpc#Wrapper
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/rpc/Rpc.ts#L1301
pub fn Wrapper::uninterruptible(self : Wrapper) -> Bool {
  @ffi.ffi_to_bool(ffi_get_wrapper_uninterruptible(self))
}

///|
/// - **Extension**: Generated opaque handle for `Rpc`.
#external
pub type WrapperOr
