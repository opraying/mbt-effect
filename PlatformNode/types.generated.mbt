// Generated auxiliary types and named string-union enums by scripts/gen-effect.mjs for PlatformNode. Do not edit.

///|
/// - **Extension**: Generated opaque handle for `PlatformNode`.
#external
pub type ArrayBuffer

///|
/// - **Extension**: Generated opaque handle for `PlatformNode`.
#external
pub type Channel

///|
/// - **Extension**: Generated opaque handle for `PlatformNode`.
#external
pub type Connector

///|
/// - **Extension**: Generated opaque handle for `PlatformNode`.
#external
pub type Cookie

///|
/// - **Extension**: Generated opaque handle for `PlatformNode`.
#external
pub type DatagramSocket

///|
/// - **Extension**: Generated opaque handle for `PlatformNode`.
#external
pub type DatagramSocketError

///|
/// - **Extension**: Generated opaque handle for `PlatformNode`.
#external
pub type DispatcherImplementation

///|
/// - **Extension**: Generated opaque handle for `PlatformNode`.
#external
pub type Duplex

///|
/// - **Extension**: Generated opaque handle for `PlatformNode`.
#external
pub type File

///|
/// - **Extension**: Generated opaque handle for `PlatformNode`.
#external
pub type FlattenedPipeline

///|
/// - **Extension**: Generated opaque handle for `PlatformNode`.
#external
pub type FromSocketOptions

///|
/// Construct a `FromSocketOptions` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn FromSocketOptions::from_json(json : Json) -> FromSocketOptions {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `PlatformNode`.
#external
pub type Http2SecureServer

///|
/// - **Extension**: Generated opaque handle for `PlatformNode`.
#external
pub type Http2ServerResponse

///|
/// - **Extension**: Generated opaque handle for `PlatformNode`.
#external
pub type HttpAgentOptions

///|
/// Construct a `HttpAgentOptions` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn HttpAgentOptions::from_json(json : Json) -> HttpAgentOptions {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `PlatformNode`.
#external
pub type IncomingHttpHeaders

///|
/// Construct a `IncomingHttpHeaders` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn IncomingHttpHeaders::from_json(json : Json) -> IncomingHttpHeaders {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `PlatformNode`.
#external
pub type LazyArg

///|
/// - **Extension**: Generated opaque handle for `PlatformNode`.
#external
pub type MultipartStream

///|
/// - **Extension**: Generated opaque handle for `PlatformNode`.
#external
pub type NodeClusterHttpOptions

///|
/// Construct a `NodeClusterHttpOptions` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn NodeClusterHttpOptions::from_json(json : Json) -> NodeClusterHttpOptions {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `PlatformNode`.
#external
pub type NodeConfig

///|
/// Construct a `NodeConfig` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn NodeConfig::from_json(json : Json) -> NodeConfig {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// Combined services provided by `@effect/platform-node/NodeCrypto`.
///
/// - **Extension**: Generated opaque handle for `PlatformNode`.
#external
pub type NodeCrypto

///|
/// - **Extension**: Generated opaque handle for `PlatformNode`.
#external
pub type NodeDnsMakeResult

///|
/// - **Extension**: Generated opaque handle for `PlatformNode`.
#external
pub type NodeDnsOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `PlatformNode`.
#external
pub type NodeHttpClientMakeAgentResult

///|
/// - **Extension**: Generated opaque handle for `PlatformNode`.
#external
pub type NodeHttpClientOptionsHandle

///|
/// Combined services provided by `@effect/platform-node/NodeHttpServer`.
///
/// - **Extension**: Generated opaque handle for `PlatformNode`.
#external
pub type NodeHttpServer

///|
/// - **Extension**: Generated opaque handle for `PlatformNode`.
#external
pub type NodeHttpServerMakeHandlerResult

///|
/// - **Extension**: Generated opaque handle for `PlatformNode`.
#external
pub type NodeHttpServerMakeResult

///|
/// - **Extension**: Generated opaque handle for `PlatformNode`.
#external
pub type NodeHttpServerMakeUpgradeHandlerResult

///|
/// - **Extension**: Generated opaque handle for `PlatformNode`.
#external
pub type NodeHttpServerOptions

///|
/// Construct a `NodeHttpServerOptions` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn NodeHttpServerOptions::from_json(json : Json) -> NodeHttpServerOptions {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `PlatformNode`.
#external
pub type NodeHttpServerOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `PlatformNode`.
#external
pub type NodeHttpServerRequestToIncomingMessageOut

///|
/// - **Extension**: Generated opaque handle for `PlatformNode`.
#external
pub type NodeRedisF

///|
/// - **Extension**: Generated opaque handle for `PlatformNode`.
#external
pub type NodeRedisOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `PlatformNode`.
#external
pub type NodeSinkOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `PlatformNode`.
#external
pub type NodeSocketOptions

///|
/// Construct a `NodeSocketOptions` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn NodeSocketOptions::from_json(json : Json) -> NodeSocketOptions {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `PlatformNode`.
#external
pub type NodeSocketServerMakeResult

///|
/// - **Extension**: Generated opaque handle for `PlatformNode`.
#external
pub type NodeSocketServerMakeTlsResult

///|
/// - **Extension**: Generated opaque handle for `PlatformNode`.
#external
pub type NodeSocketServerMakeWebSocketResult

///|
/// - **Extension**: Generated opaque handle for `PlatformNode`.
#external
pub type NodeSocketServerOptions

///|
/// Construct a `NodeSocketServerOptions` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn NodeSocketServerOptions::from_json(
  json : Json,
) -> NodeSocketServerOptions {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `PlatformNode`.
#external
pub type NodeStreamOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `PlatformNode`.
#external
pub type NodeWorkerSpawn

///|
/// - **Extension**: Generated opaque handle for `PlatformNode`.
#external
pub type Part

///|
/// - **Extension**: Generated opaque handle for `PlatformNode`.
#external
pub type Persisted

///|
/// - **Extension**: Generated opaque handle for `PlatformNode`.
#external
pub type PipelineHandler

///|
/// - **Extension**: Generated opaque handle for `PlatformNode`.
#external
pub type Readable

///|
/// - **Extension**: Generated opaque handle for `PlatformNode`.
#external
pub type RedisClientType

///|
/// - **Extension**: Generated opaque handle for `PlatformNode`.
#external
pub type ServerOptions

///|
/// Construct a `ServerOptions` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn ServerOptions::from_json(json : Json) -> ServerOptions {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `PlatformNode`.
#external
pub type StreamFactory

///|
/// - **Extension**: Generated opaque handle for `PlatformNode`.
#external
pub type UndiciConnectOut

///|
/// - **Extension**: Generated opaque handle for `PlatformNode`.
#external
pub type UndiciFetchOut

///|
/// - **Extension**: Generated opaque handle for `PlatformNode`.
#external
pub type UndiciParseMIMETypeOut

///|
/// - **Extension**: Generated opaque handle for `PlatformNode`.
#external
pub type UndiciRequestOut

///|
/// - **Extension**: Generated opaque handle for `PlatformNode`.
#external
pub type UndiciStreamOut

///|
/// - **Extension**: Generated opaque handle for `PlatformNode`.
#external
pub type UndiciUpgradeOut

///|
/// - **Extension**: Generated opaque handle for `PlatformNode`.
#external
pub type UserInput

///|
/// - **Extension**: Generated opaque handle for `PlatformNode`.
#external
pub type WebSocket

///|
/// - **Extension**: Generated opaque handle for `PlatformNode`.
#external
pub type WebSocketServer
