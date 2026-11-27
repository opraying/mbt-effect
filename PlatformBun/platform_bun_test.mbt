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

///|
async test "PlatformBun: invalid ports and Node-runtime Bun layers fail cleanly in typed UpstreamError channel" {
  // Invalid HTTP server ports fail with UpstreamError(tag="InvalidPort")
  let neg_http_eff : @Effect.Effect[
    @Effect.Exit[String, @Effect.UpstreamError],
    Error,
    @Effect.NoEnv,
  ] = (
      @Effect.succeed("ok") :
      @Effect.Effect[
        String,
        @Effect.UpstreamError,
        @Effect.Provided[@Http.HttpServer],
      ])
    .provide_layer(@PlatformBun.http_server_layer_port(port=-1))
    .exit()
  assert_true(
    (neg_http_eff |> @Async.wait)
    is Failure(Fail(@Effect.UpstreamError(tag="InvalidPort", ..))),
  )

  let high_http_eff : @Effect.Effect[
    @Effect.Exit[String, @Effect.UpstreamError],
    Error,
    @Effect.NoEnv,
  ] = (
      @Effect.succeed("ok") :
      @Effect.Effect[
        String,
        @Effect.UpstreamError,
        @Effect.Provided[@Http.HttpServer],
      ])
    .provide_layer(@PlatformBun.http_server_layer_port(port=65536))
    .exit()
  assert_true(
    (high_http_eff |> @Async.wait)
    is Failure(Fail(@Effect.UpstreamError(tag="InvalidPort", ..))),
  )

  // Invalid Socket server ports fail with UpstreamError(tag="InvalidPort")
  let neg_sock_eff : @Effect.Effect[
    @Effect.Exit[String, @Effect.UpstreamError],
    Error,
    @Effect.NoEnv,
  ] = (
      @Effect.succeed("ok") :
      @Effect.Effect[
        String,
        @Effect.UpstreamError,
        @Effect.Provided[@Socket.SocketServer],
      ])
    .provide_layer(@PlatformBun.socket_server_layer_port(port=-1))
    .exit()
  assert_true(
    (neg_sock_eff |> @Async.wait)
    is Failure(Fail(@Effect.UpstreamError(tag="InvalidPort", ..))),
  )

  let high_sock_eff : @Effect.Effect[
    @Effect.Exit[String, @Effect.UpstreamError],
    Error,
    @Effect.NoEnv,
  ] = (
      @Effect.succeed("ok") :
      @Effect.Effect[
        String,
        @Effect.UpstreamError,
        @Effect.Provided[@Socket.SocketServer],
      ])
    .provide_layer(@PlatformBun.socket_server_layer_port(port=65536))
    .exit()
  assert_true(
    (high_sock_eff |> @Async.wait)
    is Failure(Fail(@Effect.UpstreamError(tag="InvalidPort", ..))),
  )

  // redis_service_layer with invalid URL and under Node fails cleanly with UpstreamError (never defecting)
  let bad_redis_url_eff : @Effect.Effect[
    @Effect.Exit[String, @Effect.UpstreamError],
    Error,
    @Effect.NoEnv,
  ] = (
      @Effect.succeed("ok") :
      @Effect.Effect[
        String,
        @Effect.UpstreamError,
        @Effect.Provided[@PlatformBun.BunRedis],
      ])
    .provide_layer(@PlatformBun.redis_service_layer(url="not-a-valid-url"))
    .exit()
  assert_true(
    (bad_redis_url_eff |> @Async.wait)
    is Failure(Fail(@Effect.UpstreamError(..))),
  )

  let node_redis_eff : @Effect.Effect[
    @Effect.Exit[String, @Effect.UpstreamError],
    Error,
    @Effect.NoEnv,
  ] = (
      @Effect.succeed("ok") :
      @Effect.Effect[
        String,
        @Effect.UpstreamError,
        @Effect.Provided[@PlatformBun.BunRedis],
      ])
    .provide_layer(
      @PlatformBun.redis_service_layer(url="redis://127.0.0.1:6379"),
    )
    .exit()
  assert_true(
    (node_redis_eff |> @Async.wait) is Failure(Fail(@Effect.UpstreamError(..))),
  )

  // http_server_test_layer under Node fails cleanly in error channel with UpstreamError
  let node_test_srv_eff : @Effect.Effect[
    @Effect.Exit[String, @Effect.UpstreamError],
    Error,
    @Effect.NoEnv,
  ] = (
      @Effect.succeed("ok") :
      @Effect.Effect[String, @Effect.UpstreamError, @PlatformBun.BunHttpTestEnv])
    .provide_layer(@PlatformBun.http_server_test_layer())
    .exit()
  assert_true(
    (node_test_srv_eff |> @Async.wait)
    is Failure(Fail(@Effect.UpstreamError(..))),
  )
}

///|
extern "js" fn ffi_bun_test_make_writable() -> @Schema.Unknown =
  #| () => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   const { Writable } = req("node:stream");
  #|   const chunks = [];
  #|   const w = new Writable({
  #|     write(chunk, _enc, cb) { chunks.push(chunk.toString()); cb(); }
  #|   });
  #|   w.__chunks = chunks;
  #|   return w;
  #| }

///|
extern "js" fn ffi_bun_test_writable_output(w : @Schema.Unknown) -> String =
  #| (w) => w.__chunks.join("")

///|
extern "js" fn ffi_bun_test_pull_once(text : String) -> @ffi.Js =
  #| (text) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   const Effect = req("effect/Effect");
  #|   const Cause = req("effect/Cause");
  #|   let sent = false;
  #|   return Effect.suspend(() => {
  #|     if (!sent) { sent = true; return Effect.succeed([text]); }
  #|     return Cause.done();
  #|   });
  #| }

///|
async test "PlatformBun: MaxBytesError and sink_pull_into_writable work cleanly" {
  let err = @PlatformBun.MaxBytesError::make(1024.0)
  assert_eq(err.max_bytes(), 1024.0)
  assert_eq(err.message(), "maxBytes exceeded")
  let raw : @Effect.RawError = @ffi.js(err).cast()
  assert_true(@PlatformBun.MaxBytesError::from_raw(raw) is Some(_))

  let w = ffi_bun_test_make_writable()
  let pull : @Effect.Effect[@Schema.Unknown, @Effect.NoError, @Effect.NoEnv] = @Effect.unsafe_from_js(
    ffi_bun_test_pull_once("bun-pull-ok"),
  )
  let exit_eff : @Effect.Effect[
    @Effect.Exit[Unit, @Effect.UpstreamError],
    Error,
    @Effect.NoEnv,
  ] = @PlatformBun.sink_pull_into_writable(pull, w).exit()
  let exit = exit_eff |> @Async.wait
  assert_true(exit is Failure(_))
  assert_eq(ffi_bun_test_writable_output(w), "bun-pull-ok")
}
