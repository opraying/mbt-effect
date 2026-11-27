///|
/// Environment providing Node `FileSystem` and `Path` services.
pub(all) struct FsPathEnv {
  fs : @Effect.Provided[@FileSystem.FileSystem]
  path : @Effect.Provided[@Path.Path]
}

///|
pub impl @FileSystem.HasFileSystem for FsPathEnv with fn file_system_cap(self) {
  self.fs
}

///|
pub extend FsPathEnv with @FileSystem.HasFileSystem::{file_system_cap}

///|
pub impl @Path.HasPath for FsPathEnv with fn path_cap(self) {
  self.path
}

///|
pub extend FsPathEnv with @Path.HasPath::{path_cap}

///|
/// Environment providing Node `PlatformServices` together with `HttpClient`.
pub(all) struct NodeAppServices {
  platform : @Providers.PlatformServices
  http : @Effect.Provided[@Http.HttpClient]
}

///|
pub impl @FileSystem.HasFileSystem for NodeAppServices with fn file_system_cap(
  self,
) {
  self.platform.file_system_cap()
}

///|
pub extend NodeAppServices with @FileSystem.HasFileSystem::{file_system_cap}

///|
pub impl @Path.HasPath for NodeAppServices with fn path_cap(self) {
  self.platform.path_cap()
}

///|
pub extend NodeAppServices with @Path.HasPath::{path_cap}

///|
pub impl @Process.HasChildProcessSpawner for NodeAppServices with fn child_process_spawner_cap(
  self,
) {
  self.platform.child_process_spawner_cap()
}

///|
pub extend NodeAppServices with @Process.HasChildProcessSpawner::{
  child_process_spawner_cap,
}

///|
pub impl @Providers.HasStdio for NodeAppServices with fn stdio_cap(self) {
  self.platform.stdio_cap()
}

///|
pub extend NodeAppServices with @Providers.HasStdio::{stdio_cap}

///|
pub impl @Providers.HasTerminal for NodeAppServices with fn terminal_cap(self) {
  self.platform.terminal_cap()
}

///|
pub extend NodeAppServices with @Providers.HasTerminal::{terminal_cap}

///|
pub impl @Http.HasHttpClient for NodeAppServices with fn http_client_cap(self) {
  self.http
}

///|
pub extend NodeAppServices with @Http.HasHttpClient::{http_client_cap}

///|
/// Typed wrapper around `@effect/platform-node/NodeServices.layer` (`services_layer`),
/// providing `FileSystem`, `Path`, `ChildProcessSpawner`, `Stdio`, and `Terminal`.
///
/// - **Upstream**: `@effect/platform-node/NodeServices.layer`
/// - **API Docs**: https://effect.website/docs/v4/api/platform-node/NodeServices#layer
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/platform/node/src/NodeServices.ts#L42
pub fn[E, RIn] node_services_layer() -> @Effect.Layer[
  @Providers.PlatformServices,
  E,
  RIn,
] {
  let layer : @Effect.Layer[@Effect.NoEnv, E, RIn] = services_layer()
  @Effect.unsafe_layer_from_js(layer)
}

///|
/// Combined `FileSystem` + `Path` layer backed by Node APIs.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/PlatformNode`.
pub fn[E, RIn] fs_path_layer() -> @Effect.Layer[FsPathEnv, E, RIn] {
  file_system_layer().merge2(path_layer(), fn(fs, path) {
    FsPathEnv::{ fs, path, }
  })
}

///|
/// Default Node `HttpClient` layer (fetch-backed, wrapping `http_client_layer_fetch`).
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/PlatformNode`.
pub fn[E, RIn] http_client_layer() -> @Effect.Layer[
  @Effect.Provided[@Http.HttpClient],
  E,
  RIn,
] {
  http_client_layer_fetch()
}

///|
/// Typed wrapper around `@effect/platform-node/NodeCrypto.layer` (`crypto_layer`),
/// providing `Digest`, `Mac`, `Aead`, `Signature`, and `SecureRandom`.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/PlatformNode`.
pub fn[E, RIn] crypto_services_layer() -> @Effect.Layer[
  @Crypto.CryptoServices,
  E,
  RIn,
] {
  let layer : @Effect.Layer[NodeCrypto, E, RIn] = crypto_layer()
  @Effect.unsafe_layer_from_js(layer)
}

///|
/// Full Node application bundle providing `PlatformServices` and `HttpClient`.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/PlatformNode`.
pub fn[E, RIn] app_services_layer() -> @Effect.Layer[NodeAppServices, E, RIn] {
  node_services_layer().merge2(http_client_layer(), fn(platform, http) {
    NodeAppServices::{ platform, http, }
  })
}

///|
/// Environment provided by `http_server_test_layer()` (`NodeHttpServer.layerTest`),
/// combining a real ephemeral-port Node `HttpServer` with a pre-targeted
/// `HttpClient`, `FileSystem`, and `Path`.
pub(all) struct NodeHttpTestEnv {
  server : @Effect.Provided[@Http.HttpServer]
  http : @Effect.Provided[@Http.HttpClient]
  fs : @Effect.Provided[@FileSystem.FileSystem]
  path : @Effect.Provided[@Path.Path]
}

///|
pub impl @Http.HasHttpServer for NodeHttpTestEnv with fn http_server_cap(self) {
  self.server
}

///|
pub extend NodeHttpTestEnv with @Http.HasHttpServer::{http_server_cap}

///|
pub impl @Http.HasHttpClient for NodeHttpTestEnv with fn http_client_cap(self) {
  self.http
}

///|
pub extend NodeHttpTestEnv with @Http.HasHttpClient::{http_client_cap}

///|
pub impl @FileSystem.HasFileSystem for NodeHttpTestEnv with fn file_system_cap(
  self,
) {
  self.fs
}

///|
pub extend NodeHttpTestEnv with @FileSystem.HasFileSystem::{file_system_cap}

///|
pub impl @Path.HasPath for NodeHttpTestEnv with fn path_cap(self) {
  self.path
}

///|
pub extend NodeHttpTestEnv with @Path.HasPath::{path_cap}

///|
extern "js" fn ffi_curated_node_http_server_layer(
  port : Int32,
  host : String?,
) -> () -> @ffi.Js =
  #| (port, host) => () => Promise.all([
  #|   import("node:http"),
  #|   import("@effect/platform-node/NodeHttpServer"),
  #| ]).then(([http, m]) => {
  #|   const opts = { port };
  #|   if (host !== undefined) opts.host = host;
  #|   return m.layer(() => http.createServer(), opts);
  #| })

///|
extern "js" fn ffi_curated_node_http_server_layer_test() -> @ffi.Js =
  #| () => import("@effect/platform-node/NodeHttpServer").then((m) => m.layerTest)

///|
extern "js" fn ffi_curated_node_socket_server_layer(
  port : Int32,
  host : String?,
) -> () -> @ffi.Js =
  #| (port, host) => () => import("@effect/platform-node/NodeSocketServer").then((m) => {
  #|   const opts = { port };
  #|   if (host !== undefined) opts.host = host;
  #|   return m.layer(opts);
  #| })

///|
extern "js" fn ffi_curated_node_redis_layer(
  url : String?,
  username : String?,
  password : String?,
  name : String?,
  database : Int32?,
) -> () -> @ffi.Js =
  #| (url, username, password, name, database) => () => {
  #|   if (url !== undefined) new URL(url);
  #|   return import("@effect/platform-node/NodeRedis").then((m) => {
  #|     const opts = {};
  #|     if (url !== undefined) opts.url = url;
  #|     if (username !== undefined) opts.username = username;
  #|     if (password !== undefined) opts.password = password;
  #|     if (name !== undefined) opts.name = name;
  #|     if (database !== undefined) opts.database = database;
  #|     return m.layer(opts);
  #|   });
  #| }

///|
fn[ROut, RIn] decode_upstream_layer(
  load : () -> @ffi.Js,
) -> @Effect.Layer[ROut, @Effect.UpstreamError, RIn] {
  @Effect.Layer::unsafe_from_try_promise(load)
}

///|
/// Start a real Node HTTP server on `port` (pass `0` for an ephemeral OS port)
/// providing `@Http.HttpServer` (plus Node HTTP services), wrapping
/// `@effect/platform-node/NodeHttpServer.layer`.
///
/// - **Extension**: Typed port-based Node HTTP server layer in `opraying/effect/PlatformNode`.
pub fn[RIn] http_server_layer_port(
  port~ : Int32,
  host? : String,
) -> @Effect.Layer[
  @Effect.Provided[@Http.HttpServer],
  @Effect.UpstreamError,
  RIn,
] {
  if port < 0 || port > 65535 {
    return @Effect.Layer::fail(
      @Effect.UpstreamError(
        tag="InvalidPort",
        reason=Some("RangeError"),
        message="port must be between 0 and 65535, got \{port}",
        raw=@Effect.RawError::empty(),
      ),
    )
  }
  decode_upstream_layer(ffi_curated_node_http_server_layer(port, host))
}

///|
/// Start an ephemeral-port Node HTTP test server (`NodeHttpServer.layerTest`)
/// providing `@Http.HttpServer`, a pre-targeted `@Http.HttpClient`,
/// `@FileSystem.FileSystem`, and `@Path.Path`.
///
/// - **Extension**: Typed Node HTTP test server bundle in `opraying/effect/PlatformNode`.
pub fn[RIn] http_server_test_layer() -> @Effect.Layer[
  NodeHttpTestEnv,
  @Effect.UpstreamError,
  RIn,
] {
  decode_upstream_layer(ffi_curated_node_http_server_layer_test)
}

///|
/// Start a Node TCP `SocketServer` listening on `port` (`NodeSocketServer.layer`),
/// providing `@Socket.SocketServer`.
///
/// - **Extension**: Typed port-based Node TCP socket server layer in `opraying/effect/PlatformNode`.
pub fn[RIn] socket_server_layer_port(
  port~ : Int32,
  host? : String,
) -> @Effect.Layer[
  @Effect.Provided[@Socket.SocketServer],
  @Effect.UpstreamError,
  RIn,
] {
  if port < 0 || port > 65535 {
    return @Effect.Layer::fail(
      @Effect.UpstreamError(
        tag="InvalidPort",
        reason=Some("RangeError"),
        message="port must be between 0 and 65535, got \{port}",
        raw=@Effect.RawError::empty(),
      ),
    )
  }
  decode_upstream_layer(ffi_curated_node_socket_server_layer(port, host))
}

///|
/// Connect a typed `NodeRedis` client (`NodeRedis.layer`), providing
/// `@Effect.Provided[NodeRedis]` instead of `NoEnv`.
///
/// - **Extension**: Typed NodeRedis service layer in `opraying/effect/PlatformNode`.
pub fn[RIn] redis_service_layer(
  url? : String,
  username? : String,
  password? : String,
  name? : String,
  database? : Int32,
) -> @Effect.Layer[@Effect.Provided[NodeRedis], @Effect.UpstreamError, RIn] {
  decode_upstream_layer(
    ffi_curated_node_redis_layer(url, username, password, name, database),
  )
}

///|
fn[A, R] run_node_try_promise(
  load : () -> @ffi.Js,
) -> @Effect.Effect[A, @Effect.UpstreamError, R] {
  let raw : @Effect.Effect[A, @Effect.RawError, R] = @Effect.unsafe_from_js(
    ffi_curated_node_try_promise_opts(ffi_curated_node_try_opts(load)),
  )
  raw.map_error(fn(e) {
    @Effect.UpstreamError(
      tag=e.tag(),
      reason=e.reason_tag(),
      message=e.message(),
      raw=e,
    )
  })
}

///|
fn[A, E, R] import_node_effect(
  spec : String,
  name : String,
) -> @Effect.Effect[A, E, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_flat_map(
      @ffi.ffi_promise(fn() { ffi_curated_node_import_prop(spec, name) }),
      fn(eff) { eff },
    ),
  )
}

///|
/// Acquire a new Undici `Agent` dispatcher and destroy it when the enclosing
/// scope closes (`@effect/platform-node/NodeHttpClient.makeDispatcher`).
///
/// - **Upstream**: `@effect/platform-node/NodeHttpClient.makeDispatcher`
pub fn[E, R : @Effect.HasScope] http_client_make_dispatcher() -> @Effect.Effect[
  Dispatcher,
  E,
  R,
] {
  let _cap_scope : (R) -> @Effect.Provided[@Effect.Scope] = @Effect.HasScope::scope_cap
  ignore(_cap_scope)
  import_node_effect("@effect/platform-node/NodeHttpClient", "makeDispatcher")
}

///|
/// Create an `@Http.HttpClient` backed by the ambient `Dispatcher` service
/// (`@effect/platform-node/NodeHttpClient.makeUndici`).
///
/// - **Upstream**: `@effect/platform-node/NodeHttpClient.makeUndici`
pub fn[E, R : HasDispatcher] http_client_make_undici() -> @Effect.Effect[
  @Http.HttpClient,
  E,
  R,
] {
  let _cap : (R) -> @Effect.Provided[Dispatcher] = HasDispatcher::dispatcher_cap
  ignore(_cap)
  import_node_effect("@effect/platform-node/NodeHttpClient", "makeUndici")
}

///|
/// Create an `@Http.HttpClient` backed by the ambient `HttpAgent` service
/// (`@effect/platform-node/NodeHttpClient.makeNodeHttp`).
///
/// - **Upstream**: `@effect/platform-node/NodeHttpClient.makeNodeHttp`
pub fn[E, R : HasHttpAgent] http_client_make_node_http() -> @Effect.Effect[
  @Http.HttpClient,
  E,
  R,
] {
  let _cap : (R) -> @Effect.Provided[HttpAgent] = HasHttpAgent::http_agent_cap
  ignore(_cap)
  import_node_effect("@effect/platform-node/NodeHttpClient", "makeNodeHttp")
}

///|
/// Create the Node `@Http.HttpPlatform` service using `FileSystem` and
/// ETag `Generator` (`@effect/platform-node/NodeHttpPlatform.make`).
///
/// - **Upstream**: `@effect/platform-node/NodeHttpPlatform.make`
pub fn[E, R : @FileSystem.HasFileSystem + @Http.HasGenerator] http_platform_make() -> @Effect.Effect[
  @Http.HttpPlatform,
  E,
  R,
] {
  let _cap_fs : (R) -> @Effect.Provided[@FileSystem.FileSystem] = @FileSystem.HasFileSystem::file_system_cap
  let _cap_gen : (R) -> @Effect.Provided[@Http.Generator] = @Http.HasGenerator::generator_cap
  ignore(_cap_fs)
  ignore(_cap_gen)
  import_node_effect("@effect/platform-node/NodeHttpPlatform", "make")
}

///|
/// Adapter exposing a Node `http.IncomingMessage` as an Effect `HttpIncomingMessage`
/// (`@effect/platform-node/NodeHttpIncomingMessage.NodeHttpIncomingMessage`).
#external
pub type NodeHttpIncomingMessage

///|
/// Construct a `NodeHttpIncomingMessage` adapter around a Node `Readable` /
/// `http.IncomingMessage` (`@effect/platform-node/NodeHttpIncomingMessage.NodeHttpIncomingMessage`).
///
/// - **Upstream**: `@effect/platform-node/NodeHttpIncomingMessage.NodeHttpIncomingMessage`
pub fn NodeHttpIncomingMessage::new(
  source : Readable,
  on_error : (@Effect.RawError) -> @Effect.RawError,
  remote_address_override? : String,
) -> NodeHttpIncomingMessage {
  let addr = match remote_address_override {
    Some(s) => @ffi.js(s)
    None => @ffi.ffi_undefined()
  }
  ffi_curated_node_new_incoming_message(
    @ffi.js(source),
    fn(e) { @ffi.js(on_error(e.cast())) },
    addr,
  ).cast()
}

///|
/// View this `NodeHttpIncomingMessage` as an `@Http.HttpIncomingMessage`.
///
/// - **Extension**: Upcast helper in `opraying/effect/PlatformNode`.
pub fn NodeHttpIncomingMessage::as_incoming_message(
  self : NodeHttpIncomingMessage,
) -> @Http.HttpIncomingMessage {
  @ffi.js(self).cast()
}

///|
/// Read the HTTP headers of a `NodeHttpIncomingMessage`.
///
/// - **Extension**: Property accessor on `NodeHttpIncomingMessage` in `opraying/effect/PlatformNode`.
pub fn NodeHttpIncomingMessage::headers(
  self : NodeHttpIncomingMessage,
) -> @Http.Headers {
  ffi_curated_node_incoming_headers(@ffi.js(self)).cast()
}

///|
/// Read the remote address (or override) of a `NodeHttpIncomingMessage`.
///
/// - **Extension**: Property accessor on `NodeHttpIncomingMessage` in `opraying/effect/PlatformNode`.
pub fn NodeHttpIncomingMessage::remote_address(
  self : NodeHttpIncomingMessage,
) -> String? {
  let v = ffi_curated_node_incoming_remote_addr(@ffi.js(self))
  if @ffi.ffi_is_nullish(v) {
    None
  } else {
    Some(v.cast())
  }
}

///|
/// Read the body text effect from a `NodeHttpIncomingMessage`.
///
/// - **Extension**: Body text accessor on `NodeHttpIncomingMessage` in `opraying/effect/PlatformNode`.
pub fn[R] NodeHttpIncomingMessage::text(
  self : NodeHttpIncomingMessage,
) -> @Effect.Effect[String, @Effect.UpstreamError, R] {
  @Effect.Effect::decode_upstream(
    @Effect.unsafe_from_js(ffi_curated_node_incoming_text(@ffi.js(self))),
  )
}

///|
/// Readable stream emitting a parsed multipart file
/// (`@effect/platform-node/NodeMultipartParser.FileStream`).
#external
pub type FileStream

///|
/// Construct a `FileStream` for a multipart file part and parent `MultipartStream`
/// (`@effect/platform-node/NodeMultipartParser.FileStream`).
///
/// - **Upstream**: `@effect/platform-node/NodeMultipartParser.FileStream`
pub fn FileStream::new(
  info : @Schema.Unknown,
  parent : MultipartStream,
) -> FileStream {
  ffi_curated_node_new_file_stream(@ffi.js(info), @ffi.js(parent)).cast()
}

///|
/// Return the `_tag` (`"File"`) of a `FileStream`.
///
/// - **Extension**: Field accessor on `FileStream` in `opraying/effect/PlatformNode`.
pub fn FileStream::tag(self : FileStream) -> String {
  ffi_curated_node_file_stream_tag(@ffi.js(self))
}

///|
/// Return the uploaded filename of a `FileStream`, if present.
///
/// - **Extension**: Field accessor on `FileStream` in `opraying/effect/PlatformNode`.
pub fn FileStream::filename(self : FileStream) -> String? {
  let v = ffi_curated_node_file_stream_filename(@ffi.js(self))
  if @ffi.ffi_is_nullish(v) {
    None
  } else {
    Some(v.cast())
  }
}

///|
/// Upcast a `FileStream` to a Node `Readable` handle.
///
/// - **Extension**: Upcast helper in `opraying/effect/PlatformNode`.
pub fn FileStream::as_readable(self : FileStream) -> Readable {
  @ffi.js(self).cast()
}

///|
/// Write Effect pull chunks into a Node `Writable` stream
/// (`@effect/platform-node/NodeSink.pullIntoWritable`).
///
/// - **Upstream**: `@effect/platform-node/NodeSink.pullIntoWritable`
pub fn[A, E, R] sink_pull_into_writable(
  pull : @Effect.Effect[A, E, R],
  writable : @Schema.Unknown,
  end_on_done? : Bool,
  encoding? : String,
) -> @Effect.Effect[Unit, @Effect.UpstreamError, R] {
  let end_js = match end_on_done {
    Some(b) => @ffi.js(b)
    None => @ffi.ffi_undefined()
  }
  let enc_js = match encoding {
    Some(s) => @ffi.js(s)
    None => @ffi.ffi_undefined()
  }
  @Effect.Effect::decode_upstream(
    @Effect.unsafe_from_js(
      @ffi.ffi_flat_map(
        @ffi.ffi_promise(fn() {
          ffi_curated_node_pull_into_writable(
            @ffi.js(pull),
            @ffi.js(writable),
            end_js,
            enc_js,
          )
        }),
        fn(eff) { eff },
      ),
    ),
  )
}

///|
/// Error indicating that a buffered Node stream exceeded its `maxBytes` limit
/// (`@effect/platform-node/NodeStream.MaxBytesError`).
#external
pub type MaxBytesError

///|
/// Construct a `MaxBytesError` with the given byte limit (`@effect/platform-node/NodeStream.MaxBytesError`).
///
/// - **Upstream**: `@effect/platform-node/NodeStream.MaxBytesError`
pub fn MaxBytesError::make(max_bytes : Double) -> MaxBytesError {
  ffi_curated_node_new_max_bytes_error(max_bytes).cast()
}

///|
/// Return the `maxBytes` limit associated with this `MaxBytesError`.
///
/// - **Extension**: Field accessor on `MaxBytesError` in `opraying/effect/PlatformNode`.
pub fn MaxBytesError::max_bytes(self : MaxBytesError) -> Double {
  ffi_curated_node_max_bytes_value(@ffi.js(self))
}

///|
/// Return the human-readable error message for this `MaxBytesError`.
///
/// - **Extension**: Field accessor on `MaxBytesError` in `opraying/effect/PlatformNode`.
pub fn MaxBytesError::message(self : MaxBytesError) -> String {
  ffi_curated_node_err_message(@ffi.js(self))
}

///|
/// Downcast an `@Effect.RawError` to `MaxBytesError` when its `_tag` is `"MaxBytesError"`.
///
/// - **Extension**: Typed error decoder for `MaxBytesError` in `opraying/effect/PlatformNode`.
pub fn MaxBytesError::from_raw(raw : @Effect.RawError) -> MaxBytesError? {
  let js = @ffi.js(raw)
  if ffi_curated_node_is_max_bytes_error(js) {
    Some(js.cast())
  } else {
    None
  }
}

///|
/// `ws.Server` / `ws.WebSocketServer` class constructor handle (`@effect/platform-node/NodeWS.Server`).
#external
pub type WsServerClass

///|
/// `ws.WebSocket` class constructor handle (`@effect/platform-node/NodeWS.WebSocket`).
#external
pub type WsSocketClass

///|
/// Load the `ws` WebSocket server constructor (`@effect/platform-node/NodeWS.Server`).
///
/// - **Upstream**: `@effect/platform-node/NodeWS.Server`
pub fn[R] ws_server_class() -> @Effect.Effect[
  WsServerClass,
  @Effect.UpstreamError,
  R,
] {
  run_node_try_promise(ffi_curated_node_ws_server_class())
}

///|
/// Load the `ws` WebSocket client constructor (`@effect/platform-node/NodeWS.WebSocket`).
///
/// - **Upstream**: `@effect/platform-node/NodeWS.WebSocket`
pub fn[R] ws_web_socket_class() -> @Effect.Effect[
  WsSocketClass,
  @Effect.UpstreamError,
  R,
] {
  run_node_try_promise(
    ffi_curated_node_import_prop_try(
      "@effect/platform-node/NodeWS", "WebSocket",
    ),
  )
}

///|
/// Construct and start a `ws` `WebSocketServer` listening on `port`.
///
/// - **Extension**: Port-based `WebSocketServer` helper in `opraying/effect/PlatformNode`.
pub fn[R] ws_make_server(
  port~ : Int32,
  host? : String,
) -> @Effect.Effect[WebSocketServer, @Effect.UpstreamError, R] {
  let host_js = match host {
    Some(h) => @ffi.js(h)
    None => @ffi.ffi_undefined()
  }
  run_node_try_promise(ffi_curated_node_ws_make_server(port, host_js))
}

///|
/// Close a `ws` `WebSocketServer`.
///
/// - **Extension**: Server shutdown helper in `opraying/effect/PlatformNode`.
pub fn[R] WebSocketServer::close(
  self : WebSocketServer,
) -> @Effect.Effect[Unit, @Effect.UpstreamError, R] {
  run_node_try_promise(ffi_curated_node_ws_server_close(@ffi.js(self)))
}

///|
/// Undici `BodyMixin` class handle (`@effect/platform-node/Undici.BodyMixin`).
#external
pub type UndiciBodyMixin

///|
/// Undici `Headers` instance (`@effect/platform-node/Undici.Headers`).
#external
pub type UndiciHeaders

///|
/// Undici `Response` instance (`@effect/platform-node/Undici.Response`).
#external
pub type UndiciResponse

///|
/// Undici `FormData` instance (`@effect/platform-node/Undici.FormData`).
#external
pub type UndiciFormData

///|
/// Undici `util` namespace (`@effect/platform-node/Undici.util`).
#external
pub type UndiciUtil

///|
/// Undici `WebSocket` class constructor (`@effect/platform-node/Undici.WebSocket`).
#external
pub type UndiciWebSocketClass

///|
/// Undici `CloseEvent` instance (`@effect/platform-node/Undici.CloseEvent`).
#external
pub type UndiciCloseEvent

///|
/// Undici `MessageEvent` instance (`@effect/platform-node/Undici.MessageEvent`).
#external
pub type UndiciMessageEvent

///|
/// Undici `ErrorEvent` instance (`@effect/platform-node/Undici.ErrorEvent`).
#external
pub type UndiciErrorEvent

///|
/// Undici `WebSocketStream` class constructor (`@effect/platform-node/Undici.WebSocketStream`).
#external
pub type UndiciWebSocketStreamClass

///|
/// Undici `WebSocketError` instance (`@effect/platform-node/Undici.WebSocketError`).
#external
pub type UndiciWebSocketError

///|
/// Undici `EventSource` class constructor (`@effect/platform-node/Undici.EventSource`).
#external
pub type UndiciEventSourceClass

///|
/// Undici `CacheStorage` class constructor (`@effect/platform-node/Undici.CacheStorage`).
#external
pub type UndiciCacheStorageClass

///|
/// Undici `caches` global cache storage instance (`@effect/platform-node/Undici.caches`).
#external
pub type UndiciCaches

///|
/// Undici `BalancedPool` dispatcher (`@effect/platform-node/Undici.BalancedPool`).
#external
pub type UndiciBalancedPool

///|
/// Undici `RoundRobinPool` dispatcher (`@effect/platform-node/Undici.RoundRobinPool`).
#external
pub type UndiciRoundRobinPool

///|
/// Undici `Pool` dispatcher (`@effect/platform-node/Undici.Pool`).
#external
pub type UndiciPool

///|
/// Undici `Client` dispatcher (`@effect/platform-node/Undici.Client`).
#external
pub type UndiciClient

///|
/// Undici `errors` namespace (`@effect/platform-node/Undici.errors`).
#external
pub type UndiciErrors

///|
/// Undici `Agent` dispatcher (`@effect/platform-node/Undici.Agent`).
#external
pub type UndiciAgent

///|
/// Undici `Dispatcher1Wrapper` class constructor (`@effect/platform-node/Undici.Dispatcher1Wrapper`).
#external
pub type UndiciDispatcher1WrapperClass

///|
/// Undici `interceptors` namespace (`@effect/platform-node/Undici.interceptors`).
#external
pub type UndiciInterceptors

///|
/// Undici `cacheStores` namespace (`@effect/platform-node/Undici.cacheStores`).
#external
pub type UndiciCacheStores

///|
/// Undici `MockClient` dispatcher (`@effect/platform-node/Undici.MockClient`).
#external
pub type UndiciMockClient

///|
/// Undici `MockPool` dispatcher (`@effect/platform-node/Undici.MockPool`).
#external
pub type UndiciMockPool

///|
/// Undici `MockAgent` dispatcher (`@effect/platform-node/Undici.MockAgent`).
#external
pub type UndiciMockAgent

///|
/// Undici `SnapshotAgent` class constructor (`@effect/platform-node/Undici.SnapshotAgent`).
#external
pub type UndiciSnapshotAgentClass

///|
/// Undici `MockCallHistory` instance (`@effect/platform-node/Undici.MockCallHistory`).
#external
pub type UndiciMockCallHistory

///|
/// Undici `MockCallHistoryLog` class constructor (`@effect/platform-node/Undici.MockCallHistoryLog`).
#external
pub type UndiciMockCallHistoryLogClass

///|
/// Undici `mockErrors` namespace (`@effect/platform-node/Undici.mockErrors`).
#external
pub type UndiciMockErrors

///|
/// Undici `ProxyAgent` dispatcher (`@effect/platform-node/Undici.ProxyAgent`).
#external
pub type UndiciProxyAgent

///|
/// Undici `Socks5ProxyAgent` class constructor (`@effect/platform-node/Undici.Socks5ProxyAgent`).
#external
pub type UndiciSocks5ProxyAgentClass

///|
/// Undici `EnvHttpProxyAgent` dispatcher (`@effect/platform-node/Undici.EnvHttpProxyAgent`).
#external
pub type UndiciEnvHttpProxyAgent

///|
/// Undici `RedirectHandler` class constructor (`@effect/platform-node/Undici.RedirectHandler`).
#external
pub type UndiciRedirectHandlerClass

///|
/// Undici `DecoratorHandler` class constructor (`@effect/platform-node/Undici.DecoratorHandler`).
#external
pub type UndiciDecoratorHandlerClass

///|
/// Undici `RetryHandler` class constructor (`@effect/platform-node/Undici.RetryHandler`).
#external
pub type UndiciRetryHandlerClass

///|
/// Undici `RetryAgent` dispatcher (`@effect/platform-node/Undici.RetryAgent`).
#external
pub type UndiciRetryAgent

///|
/// Undici `H2CClient` dispatcher (`@effect/platform-node/Undici.H2CClient`).
#external
pub type UndiciH2CClient

///|
/// Default export namespace of `@effect/platform-node/Undici` (`@effect/platform-node/Undici.default`).
#external
pub type UndiciDefaultModule

///|
/// Load `BodyMixin` from `@effect/platform-node/Undici` (`None` when absent at runtime).
///
/// - **Upstream**: `@effect/platform-node/Undici.BodyMixin`
pub fn[R] undici_body_mixin() -> @Effect.Effect[
  UndiciBodyMixin?,
  @Effect.UpstreamError,
  R,
] {
  let raw : @Effect.Effect[@ffi.Js, @Effect.UpstreamError, R] = run_node_try_promise(
    ffi_curated_node_import_prop_try(
      "@effect/platform-node/Undici", "BodyMixin",
    ),
  )
  raw.map(fn(v) { if @ffi.ffi_is_nullish(v) { None } else { Some(v.cast()) } })
}

///|
/// Construct an Undici `Headers` object (`@effect/platform-node/Undici.Headers`).
///
/// - **Upstream**: `@effect/platform-node/Undici.Headers`
pub fn[R] undici_headers(
  init? : Map[String, String],
) -> @Effect.Effect[UndiciHeaders, @Effect.UpstreamError, R] {
  let init_js = match init {
    Some(m) => @ffi.ffi_map_to_record(m, fn(v) { @ffi.js(v) })
    None => @ffi.ffi_undefined()
  }
  run_node_try_promise(ffi_curated_node_undici_headers(init_js))
}

///|
/// Get a header value from `UndiciHeaders`.
///
/// - **Extension**: Header reader in `opraying/effect/PlatformNode`.
pub fn UndiciHeaders::get(self : UndiciHeaders, name : String) -> String? {
  let v = ffi_curated_node_undici_headers_get(@ffi.js(self), name)
  if @ffi.ffi_is_nullish(v) {
    None
  } else {
    Some(v.cast())
  }
}

///|
/// Construct an Undici `Response` object (`@effect/platform-node/Undici.Response`).
///
/// - **Upstream**: `@effect/platform-node/Undici.Response`
pub fn[R] undici_response(
  body? : String,
  status? : Int32,
  status_text? : String,
  headers? : Map[String, String],
) -> @Effect.Effect[UndiciResponse, @Effect.UpstreamError, R] {
  let b = match body {
    Some(s) => @ffi.js(s)
    None => @ffi.ffi_undefined()
  }
  let st = match status {
    Some(n) => @ffi.js(n)
    None => @ffi.ffi_undefined()
  }
  let st_txt = match status_text {
    Some(s) => @ffi.js(s)
    None => @ffi.ffi_undefined()
  }
  let hdrs = match headers {
    Some(m) => @ffi.ffi_map_to_record(m, fn(v) { @ffi.js(v) })
    None => @ffi.ffi_undefined()
  }
  run_node_try_promise(ffi_curated_node_undici_response(b, st, st_txt, hdrs))
}

///|
/// Return the HTTP status code of an `UndiciResponse`.
///
/// - **Extension**: Status accessor in `opraying/effect/PlatformNode`.
pub fn UndiciResponse::status(self : UndiciResponse) -> Int32 {
  @ffi.ffi_to_int32(ffi_curated_node_undici_response_status(@ffi.js(self)))
}

///|
/// Read the body text of an `UndiciResponse`.
///
/// - **Extension**: Body text reader in `opraying/effect/PlatformNode`.
pub fn[R] UndiciResponse::text(
  self : UndiciResponse,
) -> @Effect.Effect[String, @Effect.UpstreamError, R] {
  run_node_try_promise(ffi_curated_node_undici_response_text(@ffi.js(self)))
}

///|
/// Construct an Undici `FormData` object (`@effect/platform-node/Undici.FormData`).
///
/// - **Upstream**: `@effect/platform-node/Undici.FormData`
pub fn[R] undici_form_data() -> @Effect.Effect[
  UndiciFormData,
  @Effect.UpstreamError,
  R,
] {
  run_node_try_promise(ffi_curated_node_undici_form_data())
}

///|
/// Append a string field to `UndiciFormData`.
///
/// - **Extension**: Field appender in `opraying/effect/PlatformNode`.
pub fn UndiciFormData::append(
  self : UndiciFormData,
  name : String,
  value : String,
) -> Unit {
  ffi_curated_node_undici_form_data_append(@ffi.js(self), name, value)
}

///|
/// Read a string field from `UndiciFormData`.
///
/// - **Extension**: Field reader in `opraying/effect/PlatformNode`.
pub fn UndiciFormData::get(self : UndiciFormData, name : String) -> String? {
  let v = ffi_curated_node_undici_form_data_get(@ffi.js(self), name)
  if @ffi.ffi_is_nullish(v) {
    None
  } else {
    Some(v.cast())
  }
}

///|
/// Load `util` from `@effect/platform-node/Undici` (`@effect/platform-node/Undici.util`).
///
/// - **Upstream**: `@effect/platform-node/Undici.util`
pub fn[R] undici_util() -> @Effect.Effect[UndiciUtil, @Effect.UpstreamError, R] {
  run_node_try_promise(
    ffi_curated_node_import_prop_try("@effect/platform-node/Undici", "util"),
  )
}

///|
/// Load `WebSocket` constructor from `@effect/platform-node/Undici`
/// (`@effect/platform-node/Undici.WebSocket`).
///
/// - **Upstream**: `@effect/platform-node/Undici.WebSocket`
pub fn[R] undici_web_socket_class() -> @Effect.Effect[
  UndiciWebSocketClass,
  @Effect.UpstreamError,
  R,
] {
  run_node_try_promise(
    ffi_curated_node_import_prop_try(
      "@effect/platform-node/Undici", "WebSocket",
    ),
  )
}

///|
/// Construct an Undici `CloseEvent` (`@effect/platform-node/Undici.CloseEvent`).
///
/// - **Upstream**: `@effect/platform-node/Undici.CloseEvent`
pub fn[R] undici_close_event(
  event_type : String,
  code? : Int32,
  reason? : String,
  was_clean? : Bool,
) -> @Effect.Effect[UndiciCloseEvent, @Effect.UpstreamError, R] {
  let c = match code {
    Some(n) => @ffi.js(n)
    None => @ffi.ffi_undefined()
  }
  let rsn = match reason {
    Some(s) => @ffi.js(s)
    None => @ffi.ffi_undefined()
  }
  let wc = match was_clean {
    Some(b) => @ffi.js(b)
    None => @ffi.ffi_undefined()
  }
  run_node_try_promise(
    ffi_curated_node_undici_close_event(event_type, c, rsn, wc),
  )
}

///|
/// Construct an Undici `MessageEvent` (`@effect/platform-node/Undici.MessageEvent`).
///
/// - **Upstream**: `@effect/platform-node/Undici.MessageEvent`
pub fn[R] undici_message_event(
  event_type : String,
  data? : @Schema.Unknown,
) -> @Effect.Effect[UndiciMessageEvent, @Effect.UpstreamError, R] {
  let d = match data {
    Some(v) => @ffi.js(v)
    None => @ffi.ffi_undefined()
  }
  run_node_try_promise(ffi_curated_node_undici_message_event(event_type, d))
}

///|
/// Construct an Undici `ErrorEvent` (`@effect/platform-node/Undici.ErrorEvent`).
///
/// - **Upstream**: `@effect/platform-node/Undici.ErrorEvent`
pub fn[R] undici_error_event(
  event_type : String,
  message? : String,
) -> @Effect.Effect[UndiciErrorEvent, @Effect.UpstreamError, R] {
  let msg = match message {
    Some(s) => @ffi.js(s)
    None => @ffi.ffi_undefined()
  }
  run_node_try_promise(ffi_curated_node_undici_error_event(event_type, msg))
}

///|
/// Load `WebSocketStream` constructor from `@effect/platform-node/Undici`
/// (`@effect/platform-node/Undici.WebSocketStream`).
///
/// - **Upstream**: `@effect/platform-node/Undici.WebSocketStream`
pub fn[R] undici_web_socket_stream_class() -> @Effect.Effect[
  UndiciWebSocketStreamClass,
  @Effect.UpstreamError,
  R,
] {
  run_node_try_promise(
    ffi_curated_node_import_prop_try(
      "@effect/platform-node/Undici", "WebSocketStream",
    ),
  )
}

///|
/// Construct an Undici `WebSocketError` (`@effect/platform-node/Undici.WebSocketError`).
///
/// - **Upstream**: `@effect/platform-node/Undici.WebSocketError`
pub fn[R] undici_web_socket_error(
  event_type? : String,
  close_code? : Int32,
  reason? : String,
) -> @Effect.Effect[UndiciWebSocketError, @Effect.UpstreamError, R] {
  let et = event_type.unwrap_or("error")
  let cc = match close_code {
    Some(n) => @ffi.js(n)
    None => @ffi.ffi_undefined()
  }
  let rsn = match reason {
    Some(s) => @ffi.js(s)
    None => @ffi.ffi_undefined()
  }
  run_node_try_promise(ffi_curated_node_undici_ws_error(et, cc, rsn))
}

///|
/// Load `EventSource` constructor from `@effect/platform-node/Undici`
/// (`@effect/platform-node/Undici.EventSource`).
///
/// - **Upstream**: `@effect/platform-node/Undici.EventSource`
pub fn[R] undici_event_source_class() -> @Effect.Effect[
  UndiciEventSourceClass,
  @Effect.UpstreamError,
  R,
] {
  run_node_try_promise(
    ffi_curated_node_import_prop_try(
      "@effect/platform-node/Undici", "EventSource",
    ),
  )
}

///|
/// Load `CacheStorage` constructor from `@effect/platform-node/Undici`
/// (`None` when absent at runtime, `@effect/platform-node/Undici.CacheStorage`).
///
/// - **Upstream**: `@effect/platform-node/Undici.CacheStorage`
pub fn[R] undici_cache_storage_class() -> @Effect.Effect[
  UndiciCacheStorageClass?,
  @Effect.UpstreamError,
  R,
] {
  let raw : @Effect.Effect[@ffi.Js, @Effect.UpstreamError, R] = run_node_try_promise(
    ffi_curated_node_import_prop_try(
      "@effect/platform-node/Undici", "CacheStorage",
    ),
  )
  raw.map(fn(v) { if @ffi.ffi_is_nullish(v) { None } else { Some(v.cast()) } })
}

///|
/// Load `caches` from `@effect/platform-node/Undici` (`@effect/platform-node/Undici.caches`).
///
/// - **Upstream**: `@effect/platform-node/Undici.caches`
pub fn[R] undici_caches() -> @Effect.Effect[
  UndiciCaches,
  @Effect.UpstreamError,
  R,
] {
  run_node_try_promise(
    ffi_curated_node_import_prop_try("@effect/platform-node/Undici", "caches"),
  )
}

///|
/// Construct an Undici `BalancedPool` (`@effect/platform-node/Undici.BalancedPool`).
///
/// - **Upstream**: `@effect/platform-node/Undici.BalancedPool`
pub fn[R] undici_balanced_pool(
  upstreams : ArrayView[String],
) -> @Effect.Effect[UndiciBalancedPool, @Effect.UpstreamError, R] {
  let arr = FixedArray::makei(upstreams.length(), fn(i) {
    @ffi.js(upstreams[i])
  })
  run_node_try_promise(
    ffi_curated_node_undici_new_1("BalancedPool", @ffi.js(arr)),
  )
}

///|
/// Construct an Undici `RoundRobinPool` (`@effect/platform-node/Undici.RoundRobinPool`).
///
/// - **Upstream**: `@effect/platform-node/Undici.RoundRobinPool`
pub fn[R] undici_round_robin_pool(
  url : String,
) -> @Effect.Effect[UndiciRoundRobinPool, @Effect.UpstreamError, R] {
  run_node_try_promise(
    ffi_curated_node_undici_new_1("RoundRobinPool", @ffi.js(url)),
  )
}

///|
/// Construct an Undici `Pool` (`@effect/platform-node/Undici.Pool`).
///
/// - **Upstream**: `@effect/platform-node/Undici.Pool`
pub fn[R] undici_pool(
  url : String,
) -> @Effect.Effect[UndiciPool, @Effect.UpstreamError, R] {
  run_node_try_promise(ffi_curated_node_undici_new_1("Pool", @ffi.js(url)))
}

///|
/// Construct an Undici `Client` (`@effect/platform-node/Undici.Client`).
///
/// - **Upstream**: `@effect/platform-node/Undici.Client`
pub fn[R] undici_client(
  url : String,
) -> @Effect.Effect[UndiciClient, @Effect.UpstreamError, R] {
  run_node_try_promise(ffi_curated_node_undici_new_1("Client", @ffi.js(url)))
}

///|
/// Load `errors` from `@effect/platform-node/Undici` (`@effect/platform-node/Undici.errors`).
///
/// - **Upstream**: `@effect/platform-node/Undici.errors`
pub fn[R] undici_errors() -> @Effect.Effect[
  UndiciErrors,
  @Effect.UpstreamError,
  R,
] {
  run_node_try_promise(
    ffi_curated_node_import_prop_try("@effect/platform-node/Undici", "errors"),
  )
}

///|
/// Construct an Undici `Agent` dispatcher (`@effect/platform-node/Undici.Agent`).
///
/// - **Upstream**: `@effect/platform-node/Undici.Agent`
pub fn[R] undici_agent(
  connections? : Int32,
) -> @Effect.Effect[UndiciAgent, @Effect.UpstreamError, R] {
  let conn = match connections {
    Some(n) => @ffi.js(n)
    None => @ffi.ffi_undefined()
  }
  run_node_try_promise(ffi_curated_node_undici_agent(conn))
}

///|
/// View an `UndiciAgent` as a `Dispatcher`.
///
/// - **Extension**: Upcast helper in `opraying/effect/PlatformNode`.
pub fn UndiciAgent::as_dispatcher(self : UndiciAgent) -> Dispatcher {
  @ffi.js(self).cast()
}

///|
/// Load `Dispatcher1Wrapper` constructor from `@effect/platform-node/Undici`
/// (`@effect/platform-node/Undici.Dispatcher1Wrapper`).
///
/// - **Upstream**: `@effect/platform-node/Undici.Dispatcher1Wrapper`
pub fn[R] undici_dispatcher1_wrapper_class() -> @Effect.Effect[
  UndiciDispatcher1WrapperClass,
  @Effect.UpstreamError,
  R,
] {
  run_node_try_promise(
    ffi_curated_node_import_prop_try(
      "@effect/platform-node/Undici", "Dispatcher1Wrapper",
    ),
  )
}

///|
/// Load `interceptors` from `@effect/platform-node/Undici`
/// (`@effect/platform-node/Undici.interceptors`).
///
/// - **Upstream**: `@effect/platform-node/Undici.interceptors`
pub fn[R] undici_interceptors() -> @Effect.Effect[
  UndiciInterceptors,
  @Effect.UpstreamError,
  R,
] {
  run_node_try_promise(
    ffi_curated_node_import_prop_try(
      "@effect/platform-node/Undici", "interceptors",
    ),
  )
}

///|
/// Load `cacheStores` from `@effect/platform-node/Undici`
/// (`@effect/platform-node/Undici.cacheStores`).
///
/// - **Upstream**: `@effect/platform-node/Undici.cacheStores`
pub fn[R] undici_cache_stores() -> @Effect.Effect[
  UndiciCacheStores,
  @Effect.UpstreamError,
  R,
] {
  run_node_try_promise(
    ffi_curated_node_import_prop_try(
      "@effect/platform-node/Undici", "cacheStores",
    ),
  )
}

///|
/// Construct an Undici `MockClient` (`@effect/platform-node/Undici.MockClient`).
///
/// - **Upstream**: `@effect/platform-node/Undici.MockClient`
pub fn[R] undici_mock_client(
  origin : String,
  agent : UndiciMockAgent,
) -> @Effect.Effect[UndiciMockClient, @Effect.UpstreamError, R] {
  run_node_try_promise(
    ffi_curated_node_undici_new_mock_sub("MockClient", origin, @ffi.js(agent)),
  )
}

///|
/// Construct an Undici `MockPool` (`@effect/platform-node/Undici.MockPool`).
///
/// - **Upstream**: `@effect/platform-node/Undici.MockPool`
pub fn[R] undici_mock_pool(
  origin : String,
  agent : UndiciMockAgent,
) -> @Effect.Effect[UndiciMockPool, @Effect.UpstreamError, R] {
  run_node_try_promise(
    ffi_curated_node_undici_new_mock_sub("MockPool", origin, @ffi.js(agent)),
  )
}

///|
/// Construct an Undici `MockAgent` (`@effect/platform-node/Undici.MockAgent`).
///
/// - **Upstream**: `@effect/platform-node/Undici.MockAgent`
pub fn[R] undici_mock_agent() -> @Effect.Effect[
  UndiciMockAgent,
  @Effect.UpstreamError,
  R,
] {
  run_node_try_promise(
    ffi_curated_node_undici_new_1("MockAgent", @ffi.ffi_undefined()),
  )
}

///|
/// View an `UndiciMockAgent` as a `Dispatcher`.
///
/// - **Extension**: Upcast helper in `opraying/effect/PlatformNode`.
pub fn UndiciMockAgent::as_dispatcher(self : UndiciMockAgent) -> Dispatcher {
  @ffi.js(self).cast()
}

///|
/// Load `SnapshotAgent` constructor from `@effect/platform-node/Undici`
/// (`@effect/platform-node/Undici.SnapshotAgent`).
///
/// - **Upstream**: `@effect/platform-node/Undici.SnapshotAgent`
pub fn[R] undici_snapshot_agent_class() -> @Effect.Effect[
  UndiciSnapshotAgentClass,
  @Effect.UpstreamError,
  R,
] {
  run_node_try_promise(
    ffi_curated_node_import_prop_try(
      "@effect/platform-node/Undici", "SnapshotAgent",
    ),
  )
}

///|
/// Construct an Undici `MockCallHistory` (`@effect/platform-node/Undici.MockCallHistory`).
///
/// - **Upstream**: `@effect/platform-node/Undici.MockCallHistory`
pub fn[R] undici_mock_call_history() -> @Effect.Effect[
  UndiciMockCallHistory,
  @Effect.UpstreamError,
  R,
] {
  run_node_try_promise(
    ffi_curated_node_undici_new_1("MockCallHistory", @ffi.ffi_undefined()),
  )
}

///|
/// Load `MockCallHistoryLog` constructor from `@effect/platform-node/Undici`
/// (`@effect/platform-node/Undici.MockCallHistoryLog`).
///
/// - **Upstream**: `@effect/platform-node/Undici.MockCallHistoryLog`
pub fn[R] undici_mock_call_history_log_class() -> @Effect.Effect[
  UndiciMockCallHistoryLogClass,
  @Effect.UpstreamError,
  R,
] {
  run_node_try_promise(
    ffi_curated_node_import_prop_try(
      "@effect/platform-node/Undici", "MockCallHistoryLog",
    ),
  )
}

///|
/// Load `mockErrors` from `@effect/platform-node/Undici`
/// (`@effect/platform-node/Undici.mockErrors`).
///
/// - **Upstream**: `@effect/platform-node/Undici.mockErrors`
pub fn[R] undici_mock_errors() -> @Effect.Effect[
  UndiciMockErrors,
  @Effect.UpstreamError,
  R,
] {
  run_node_try_promise(
    ffi_curated_node_import_prop_try(
      "@effect/platform-node/Undici", "mockErrors",
    ),
  )
}

///|
/// Construct an Undici `ProxyAgent` (`@effect/platform-node/Undici.ProxyAgent`).
///
/// - **Upstream**: `@effect/platform-node/Undici.ProxyAgent`
pub fn[R] undici_proxy_agent(
  uri : String,
) -> @Effect.Effect[UndiciProxyAgent, @Effect.UpstreamError, R] {
  run_node_try_promise(
    ffi_curated_node_undici_new_1("ProxyAgent", @ffi.js(uri)),
  )
}

///|
/// Load `Socks5ProxyAgent` constructor from `@effect/platform-node/Undici`
/// (`@effect/platform-node/Undici.Socks5ProxyAgent`).
///
/// - **Upstream**: `@effect/platform-node/Undici.Socks5ProxyAgent`
pub fn[R] undici_socks5_proxy_agent_class() -> @Effect.Effect[
  UndiciSocks5ProxyAgentClass,
  @Effect.UpstreamError,
  R,
] {
  run_node_try_promise(
    ffi_curated_node_import_prop_try(
      "@effect/platform-node/Undici", "Socks5ProxyAgent",
    ),
  )
}

///|
/// Construct an Undici `EnvHttpProxyAgent` (`@effect/platform-node/Undici.EnvHttpProxyAgent`).
///
/// - **Upstream**: `@effect/platform-node/Undici.EnvHttpProxyAgent`
pub fn[R] undici_env_http_proxy_agent() -> @Effect.Effect[
  UndiciEnvHttpProxyAgent,
  @Effect.UpstreamError,
  R,
] {
  run_node_try_promise(
    ffi_curated_node_undici_new_1("EnvHttpProxyAgent", @ffi.ffi_undefined()),
  )
}

///|
/// Load `RedirectHandler` constructor from `@effect/platform-node/Undici`
/// (`@effect/platform-node/Undici.RedirectHandler`).
///
/// - **Upstream**: `@effect/platform-node/Undici.RedirectHandler`
pub fn[R] undici_redirect_handler_class() -> @Effect.Effect[
  UndiciRedirectHandlerClass,
  @Effect.UpstreamError,
  R,
] {
  run_node_try_promise(
    ffi_curated_node_import_prop_try(
      "@effect/platform-node/Undici", "RedirectHandler",
    ),
  )
}

///|
/// Load `DecoratorHandler` constructor from `@effect/platform-node/Undici`
/// (`@effect/platform-node/Undici.DecoratorHandler`).
///
/// - **Upstream**: `@effect/platform-node/Undici.DecoratorHandler`
pub fn[R] undici_decorator_handler_class() -> @Effect.Effect[
  UndiciDecoratorHandlerClass,
  @Effect.UpstreamError,
  R,
] {
  run_node_try_promise(
    ffi_curated_node_import_prop_try(
      "@effect/platform-node/Undici", "DecoratorHandler",
    ),
  )
}

///|
/// Load `RetryHandler` constructor from `@effect/platform-node/Undici`
/// (`@effect/platform-node/Undici.RetryHandler`).
///
/// - **Upstream**: `@effect/platform-node/Undici.RetryHandler`
pub fn[R] undici_retry_handler_class() -> @Effect.Effect[
  UndiciRetryHandlerClass,
  @Effect.UpstreamError,
  R,
] {
  run_node_try_promise(
    ffi_curated_node_import_prop_try(
      "@effect/platform-node/Undici", "RetryHandler",
    ),
  )
}

///|
/// Construct an Undici `RetryAgent` wrapping `dispatcher`
/// (`@effect/platform-node/Undici.RetryAgent`).
///
/// - **Upstream**: `@effect/platform-node/Undici.RetryAgent`
pub fn[R] undici_retry_agent(
  dispatcher : Dispatcher,
) -> @Effect.Effect[UndiciRetryAgent, @Effect.UpstreamError, R] {
  run_node_try_promise(
    ffi_curated_node_undici_new_1("RetryAgent", @ffi.js(dispatcher)),
  )
}

///|
/// Construct an Undici `H2CClient` (`@effect/platform-node/Undici.H2CClient`).
///
/// - **Upstream**: `@effect/platform-node/Undici.H2CClient`
pub fn[R] undici_h2c_client(
  url : String,
) -> @Effect.Effect[UndiciH2CClient, @Effect.UpstreamError, R] {
  run_node_try_promise(ffi_curated_node_undici_new_1("H2CClient", @ffi.js(url)))
}

///|
/// Load the default Undici namespace export (`@effect/platform-node/Undici.default`).
///
/// - **Upstream**: `@effect/platform-node/Undici.default`
pub fn[R] undici_default() -> @Effect.Effect[
  UndiciDefaultModule,
  @Effect.UpstreamError,
  R,
] {
  run_node_try_promise(
    ffi_curated_node_import_prop_try("@effect/platform-node/Undici", "default"),
  )
}

///|
/// Close any Undici `Dispatcher`, `Agent`, `Pool`, `Client`, or `MockAgent`.
///
/// - **Extension**: Dispatcher cleanup helper in `opraying/effect/PlatformNode`.
pub fn[T, R] undici_close_dispatcher(
  dispatcher : T,
) -> @Effect.Effect[Unit, @Effect.UpstreamError, R] {
  run_node_try_promise(
    ffi_curated_node_undici_close_dispatcher(@ffi.js(dispatcher)),
  )
}
