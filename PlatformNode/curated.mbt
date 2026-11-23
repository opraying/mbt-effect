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
