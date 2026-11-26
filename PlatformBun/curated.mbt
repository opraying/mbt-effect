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
