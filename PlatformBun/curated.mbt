///|
/// Environment providing Bun `PlatformServices` together with `HttpClient`.
pub(all) struct BunAppServices {
  platform : @Providers.PlatformServices
  http : @Effect.Provided[@Http.HttpClient]
}

///|
pub impl @FileSystem.HasFileSystem for BunAppServices with fn file_system_cap(
  self,
) {
  self.platform.file_system_cap()
}

///|
pub extend BunAppServices with @FileSystem.HasFileSystem::{file_system_cap}

///|
pub impl @Path.HasPath for BunAppServices with fn path_cap(self) {
  self.platform.path_cap()
}

///|
pub extend BunAppServices with @Path.HasPath::{path_cap}

///|
pub impl @Process.HasChildProcessSpawner for BunAppServices with fn child_process_spawner_cap(
  self,
) {
  self.platform.child_process_spawner_cap()
}

///|
pub extend BunAppServices with @Process.HasChildProcessSpawner::{
  child_process_spawner_cap,
}

///|
pub impl @Providers.HasStdio for BunAppServices with fn stdio_cap(self) {
  self.platform.stdio_cap()
}

///|
pub extend BunAppServices with @Providers.HasStdio::{stdio_cap}

///|
pub impl @Providers.HasTerminal for BunAppServices with fn terminal_cap(self) {
  self.platform.terminal_cap()
}

///|
pub extend BunAppServices with @Providers.HasTerminal::{terminal_cap}

///|
pub impl @Http.HasHttpClient for BunAppServices with fn http_client_cap(self) {
  self.http
}

///|
pub extend BunAppServices with @Http.HasHttpClient::{http_client_cap}

///|
/// Typed wrapper around `@effect/platform-bun/BunServices.layer` (`services_layer`),
/// providing `FileSystem`, `Path`, `ChildProcessSpawner`, `Stdio`, and `Terminal`.
///
/// - **Upstream**: `@effect/platform-bun/BunServices.layer`
/// - **API Docs**: https://effect.website/docs/v4/api/platform-bun/BunServices#layer
pub fn[E, RIn] bun_services_layer() -> @Effect.Layer[
  @Providers.PlatformServices,
  E,
  RIn,
] {
  let layer : @Effect.Layer[@Effect.NoEnv, E, RIn] = services_layer()
  @Effect.unsafe_layer_from_js(layer)
}

///|
/// Combined `FileSystem` + `Path` layer backed by Bun APIs.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/PlatformBun`.
pub fn[E, RIn] fs_path_layer() -> @Effect.Layer[@Providers.FsPathEnv, E, RIn] {
  file_system_layer().merge2(path_layer(), fn(fs, path) {
    @Providers.FsPathEnv::{ fs, path, }
  })
}

///|
/// Typed wrapper around `@effect/platform-bun/BunCrypto.layer` (`crypto_layer`),
/// providing `Digest`, `Mac`, `Aead`, `Signature`, and `SecureRandom`.
///
/// - **Upstream**: `@effect/platform-bun/BunCrypto.layer`
pub fn[E, RIn] crypto_services_layer() -> @Effect.Layer[
  @Crypto.CryptoServices,
  E,
  RIn,
] {
  let layer : @Effect.Layer[BunCrypto, E, RIn] = crypto_layer()
  @Effect.unsafe_layer_from_js(layer)
}

///|
/// Full Bun application bundle providing `PlatformServices` and `HttpClient`.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/PlatformBun`.
pub fn[E, RIn] app_services_layer() -> @Effect.Layer[BunAppServices, E, RIn] {
  bun_services_layer().merge2(http_client_layer(), fn(platform, http) {
    BunAppServices::{ platform, http, }
  })
}

///|
/// Environment provided by `http_server_test_layer()` (`BunHttpServer.layerTest`),
/// combining a real ephemeral-port Bun `HttpServer` with a pre-targeted
/// `HttpClient`, `FileSystem`, and `Path`.
pub(all) struct BunHttpTestEnv {
  server : @Effect.Provided[@Http.HttpServer]
  http : @Effect.Provided[@Http.HttpClient]
  fs : @Effect.Provided[@FileSystem.FileSystem]
  path : @Effect.Provided[@Path.Path]
}

///|
pub impl @Http.HasHttpServer for BunHttpTestEnv with fn http_server_cap(self) {
  self.server
}

///|
pub extend BunHttpTestEnv with @Http.HasHttpServer::{http_server_cap}

///|
pub impl @Http.HasHttpClient for BunHttpTestEnv with fn http_client_cap(self) {
  self.http
}

///|
pub extend BunHttpTestEnv with @Http.HasHttpClient::{http_client_cap}

///|
pub impl @FileSystem.HasFileSystem for BunHttpTestEnv with fn file_system_cap(
  self,
) {
  self.fs
}

///|
pub extend BunHttpTestEnv with @FileSystem.HasFileSystem::{file_system_cap}

///|
pub impl @Path.HasPath for BunHttpTestEnv with fn path_cap(self) {
  self.path
}

///|
pub extend BunHttpTestEnv with @Path.HasPath::{path_cap}

///|
extern "js" fn ffi_curated_bun_http_server_layer(
  port : Int32,
  hostname : String?,
) -> () -> @ffi.Js =
  #| (port, hostname) => () => {
  #|   if (typeof globalThis.Bun === "undefined") {
  #|     return Promise.reject(new ReferenceError("Bun runtime is not available"));
  #|   }
  #|   return import("@effect/platform-bun/BunHttpServer").then((m) => {
  #|     const opts = { port };
  #|     if (hostname !== undefined) opts.hostname = hostname;
  #|     return m.layer(opts);
  #|   });
  #| }

///|
extern "js" fn ffi_curated_bun_http_server_layer_test() -> @ffi.Js =
  #| () => {
  #|   if (typeof globalThis.Bun === "undefined") {
  #|     return Promise.reject(new ReferenceError("Bun runtime is not available"));
  #|   }
  #|   return import("@effect/platform-bun/BunHttpServer").then((m) => m.layerTest);
  #| }

///|
extern "js" fn ffi_curated_bun_socket_server_layer(
  port : Int32,
  hostname : String?,
) -> () -> @ffi.Js =
  #| (port, hostname) => () => import("@effect/platform-bun/BunSocketServer").then((m) => {
  #|   const opts = { port };
  #|   if (hostname !== undefined) opts.hostname = hostname;
  #|   return m.layer(opts);
  #| })

///|
extern "js" fn ffi_curated_bun_redis_layer(url : String?) -> () -> @ffi.Js =
  #| (url) => () => {
  #|   if (url !== undefined) new URL(url);
  #|   if (typeof globalThis.Bun === "undefined") {
  #|     return Promise.reject(new ReferenceError("Bun runtime is not available"));
  #|   }
  #|   return import("@effect/platform-bun/BunRedis").then((m) => m.layer(url === undefined ? {} : { url }));
  #| }

///|
fn[ROut, RIn] decode_upstream_layer(
  load : () -> @ffi.Js,
) -> @Effect.Layer[ROut, @Effect.UpstreamError, RIn] {
  @Effect.Layer::unsafe_from_try_promise(load)
}

///|
/// Start a Bun HTTP server on `port` (`BunHttpServer.layer`), providing
/// `@Http.HttpServer` (plus Bun HTTP services).
///
/// - **Extension**: Typed port-based Bun HTTP server layer in `opraying/effect/PlatformBun`.
pub fn[RIn] http_server_layer_port(
  port~ : Int32,
  hostname? : String,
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
  decode_upstream_layer(ffi_curated_bun_http_server_layer(port, hostname))
}

///|
/// Start an ephemeral-port Bun HTTP test server (`BunHttpServer.layerTest`)
/// providing `@Http.HttpServer`, `@Http.HttpClient`, `@FileSystem.FileSystem`,
/// and `@Path.Path`.
///
/// - **Extension**: Typed Bun HTTP test server bundle in `opraying/effect/PlatformBun`.
pub fn[RIn] http_server_test_layer() -> @Effect.Layer[
  BunHttpTestEnv,
  @Effect.UpstreamError,
  RIn,
] {
  decode_upstream_layer(ffi_curated_bun_http_server_layer_test)
}

///|
/// Start a Bun TCP `SocketServer` on `port` (`BunSocketServer.layer`),
/// providing `@Socket.SocketServer`.
///
/// - **Extension**: Typed port-based Bun TCP socket server layer in `opraying/effect/PlatformBun`.
pub fn[RIn] socket_server_layer_port(
  port~ : Int32,
  hostname? : String,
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
  decode_upstream_layer(ffi_curated_bun_socket_server_layer(port, hostname))
}

///|
/// Connect a typed `BunRedis` client (`BunRedis.layer`), providing
/// `@Effect.Provided[BunRedis]`.
///
/// - **Extension**: Typed BunRedis service layer in `opraying/effect/PlatformBun`.
pub fn[RIn] redis_service_layer(
  url? : String,
) -> @Effect.Layer[@Effect.Provided[BunRedis], @Effect.UpstreamError, RIn] {
  decode_upstream_layer(ffi_curated_bun_redis_layer(url))
}

///|
/// Error indicating that a buffered Bun stream exceeded its `maxBytes` limit
/// (`@effect/platform-bun/BunStream.MaxBytesError`).
#external
pub type MaxBytesError

///|
/// Construct a `MaxBytesError` with the given byte limit (`@effect/platform-bun/BunStream.MaxBytesError`).
///
/// - **Upstream**: `@effect/platform-bun/BunStream.MaxBytesError`
pub fn MaxBytesError::make(max_bytes : Double) -> MaxBytesError {
  ffi_curated_bun_new_max_bytes_error(max_bytes).cast()
}

///|
/// Return the `maxBytes` limit associated with this `MaxBytesError`.
///
/// - **Extension**: Field accessor on `MaxBytesError` in `opraying/effect/PlatformBun`.
pub fn MaxBytesError::max_bytes(self : MaxBytesError) -> Double {
  ffi_curated_bun_max_bytes_error_value(@ffi.js(self))
}

///|
/// Return the human-readable error message for this `MaxBytesError`.
///
/// - **Extension**: Field accessor on `MaxBytesError` in `opraying/effect/PlatformBun`.
pub fn MaxBytesError::message(self : MaxBytesError) -> String {
  ffi_curated_bun_max_bytes_error_message(@ffi.js(self))
}

///|
/// Downcast an `@Effect.RawError` to `MaxBytesError` when its `_tag` is `"MaxBytesError"`.
///
/// - **Extension**: Typed error decoder for `MaxBytesError` in `opraying/effect/PlatformBun`.
pub fn MaxBytesError::from_raw(raw : @Effect.RawError) -> MaxBytesError? {
  let js = @ffi.js(raw)
  if ffi_curated_bun_is_max_bytes_error(js) {
    Some(js.cast())
  } else {
    None
  }
}

///|
/// Write Effect pull chunks into a Node/Bun `Writable` stream
/// (`@effect/platform-bun/BunSink.pullIntoWritable`).
///
/// - **Upstream**: `@effect/platform-bun/BunSink.pullIntoWritable`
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
          ffi_curated_bun_pull_into_writable(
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
