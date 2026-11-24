///|
struct BunAppEnv {
  fs : @Effect.Provided[@FileSystem.FileSystem]
  path : @Effect.Provided[@Path.Path]
  http : @Effect.Provided[@Http.HttpClient]
}

///|
impl @FileSystem.HasFileSystem for BunAppEnv with fn file_system_cap(self) {
  self.fs
}

///|
impl @Path.HasPath for BunAppEnv with fn path_cap(self) {
  self.path
}

///|
impl @Http.HasHttpClient for BunAppEnv with fn http_client_cap(self) {
  self.http
}

///|
struct BunFsPath {
  fs : @Effect.Provided[@FileSystem.FileSystem]
  path : @Effect.Provided[@Path.Path]
}

///|
impl @FileSystem.HasFileSystem for BunFsPath with fn file_system_cap(self) {
  self.fs
}

///|
impl @Path.HasPath for BunFsPath with fn path_cap(self) {
  self.path
}

///|
test "PlatformBun: typed Layer and Effect construction is lazy" {
  let fs_layer : @Effect.Layer[
    @Effect.Provided[@FileSystem.FileSystem],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @PlatformBun.file_system_layer()
  let path_layer : @Effect.Layer[
    @Effect.Provided[@Path.Path],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @PlatformBun.path_layer()
  let http_layer : @Effect.Layer[
    @Effect.Provided[@Http.HttpClient],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @PlatformBun.http_client_layer()

  let app_layer : @Effect.Layer[BunAppEnv, @Effect.NoError, @Effect.NoEnv] = fs_layer.merge3(
    path_layer,
    http_layer,
    fn(fs, path, http) { BunAppEnv::{ fs, path, http, } },
  )
  let spawner_layer : @Effect.Layer[
    @Effect.Provided[@Process.ChildProcessSpawner],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @PlatformBun.child_process_spawner_layer().provide(
    fs_layer.merge2(path_layer, fn(fs, path) { BunFsPath::{ fs, path, } }),
  )
  let _services : @Effect.Layer[@Effect.NoEnv, @Effect.NoError, @Effect.NoEnv] = @PlatformBun.services_layer()
  let _digest : @Effect.Layer[
    @Effect.Provided[@Crypto.Digest],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @PlatformBun.crypto_layer_digest()
  let _ws : @Effect.Layer[
    @Effect.Provided[@Socket.WebSocketConstructor],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @PlatformBun.socket_layer_web_socket_constructor()

  let rt : @Effect.ManagedRuntime[BunAppEnv, @Effect.NoError] = @Effect.ManagedRuntime::make(
    app_layer,
  )
  ignore(rt)
  ignore(spawner_layer)

  let program : @Effect.Effect[String, @Effect.NoError, BunAppEnv] = @Effect.gen(g => {
      let _fs = @FileSystem.file_system().bind(g)
      let _path = @Path.path().bind(g)
      let _http = @Http.http_client().bind(g)
      "bun-lazy-ok"
    },
  )
  let _lazy_run : @Effect.Effect[String, @Effect.NoError, @Effect.NoEnv] = program.provide_layer(
    app_layer,
  )
  let ok : @Effect.Effect[String, @Effect.NoError, @Effect.NoEnv] = @Effect.succeed(
    "ok",
  )
  assert_eq(ok.run_sync(), "ok")
}

///|
test "PlatformBun: curated bun_services_layer, fs_path_layer, crypto_services_layer, app_services_layer" {
  let _plat : @Effect.Layer[
    @Providers.PlatformServices,
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @PlatformBun.bun_services_layer()
  let _fp : @Effect.Layer[@Providers.FsPathEnv, @Effect.NoError, @Effect.NoEnv] = @PlatformBun.fs_path_layer()
  let _crypto : @Effect.Layer[
    @Crypto.CryptoServices,
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @PlatformBun.crypto_services_layer()
  let _app : @Effect.Layer[
    @PlatformBun.BunAppServices,
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @PlatformBun.app_services_layer()
}
