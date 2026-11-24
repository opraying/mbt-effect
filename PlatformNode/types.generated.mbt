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
/// Read the `name` field of `Cookie`.
///
/// - **Extension**: Generated data-record field getter for `@effect/platform-node/Undici.getSetCookies` (`name: string`).
pub fn Cookie::name(self : Cookie) -> String {
  ffi_get_cookie_name(self)
}

///|
/// Read the `value` field of `Cookie`.
///
/// - **Extension**: Generated data-record field getter for `@effect/platform-node/Undici.getSetCookies` (`value: string`).
pub fn Cookie::value(self : Cookie) -> String {
  ffi_get_cookie_value(self)
}

///|
/// Read the `maxAge` field of `Cookie`.
///
/// - **Extension**: Generated data-record field getter for `@effect/platform-node/Undici.getSetCookies` (`maxAge?: number | undefined`).
pub fn Cookie::max_age(self : Cookie) -> Double? {
  let _jo0 = ffi_get_cookie_max_age(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `domain` field of `Cookie`.
///
/// - **Extension**: Generated data-record field getter for `@effect/platform-node/Undici.getSetCookies` (`domain?: string | undefined`).
pub fn Cookie::domain(self : Cookie) -> String? {
  let _jo0 = ffi_get_cookie_domain(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `path` field of `Cookie`.
///
/// - **Extension**: Generated data-record field getter for `@effect/platform-node/Undici.getSetCookies` (`path?: string | undefined`).
pub fn Cookie::path(self : Cookie) -> String? {
  let _jo0 = ffi_get_cookie_path(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `secure` field of `Cookie`.
///
/// - **Extension**: Generated data-record field getter for `@effect/platform-node/Undici.getSetCookies` (`secure?: boolean | undefined`).
pub fn Cookie::secure(self : Cookie) -> Bool? {
  let _jb0 = ffi_get_cookie_secure(self)
  if @ffi.ffi_is_nullish(_jb0) {
    None
  } else {
    Some(@ffi.ffi_to_bool(_jb0))
  }
}

///|
/// Read the `httpOnly` field of `Cookie`.
///
/// - **Extension**: Generated data-record field getter for `@effect/platform-node/Undici.getSetCookies` (`httpOnly?: boolean | undefined`).
pub fn Cookie::http_only(self : Cookie) -> Bool? {
  let _jb0 = ffi_get_cookie_http_only(self)
  if @ffi.ffi_is_nullish(_jb0) {
    None
  } else {
    Some(@ffi.ffi_to_bool(_jb0))
  }
}

///|
/// Read the `sameSite` field of `Cookie`.
///
/// - **Extension**: Generated data-record field getter for `@effect/platform-node/Undici.getSetCookies` (`sameSite?: "Lax" | "None" | "Strict" | undefined`).
pub fn Cookie::same_site(self : Cookie) -> String? {
  let _jo0 = ffi_get_cookie_same_site(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `unparsed` field of `Cookie`.
///
/// - **Extension**: Generated data-record field getter for `@effect/platform-node/Undici.getSetCookies` (`unparsed?: string[] | undefined`).
pub fn Cookie::unparsed(self : Cookie) -> Array[String]? {
  let _jo0 = ffi_get_cookie_unparsed(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(
      {
        let _ja1 : FixedArray[String] = _jo0.cast()
        Array::from_fixed_array(_ja1)
      },
    )
  }
}

///|
/// - **Extension**: Generated opaque handle for `PlatformNode`.
#external
pub type DatagramSocket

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
