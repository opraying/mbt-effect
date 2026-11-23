///|
struct BrowserEnv {
  http : @Effect.Provided[@Http.HttpClient]
  kvs : @Effect.Provided[@Persistence.KeyValueStore]
  ws : @Effect.Provided[@Socket.WebSocketConstructor]
  digest : @Effect.Provided[@Crypto.Digest]
}

///|
impl @Http.HasHttpClient for BrowserEnv with fn http_client_cap(self) {
  self.http
}

///|
impl @Persistence.HasKeyValueStore for BrowserEnv with fn key_value_store_cap(
  self,
) {
  self.kvs
}

///|
impl @Socket.HasWebSocketConstructor for BrowserEnv with fn web_socket_constructor_cap(
  self,
) {
  self.ws
}

///|
impl @Crypto.HasDigest for BrowserEnv with fn digest_cap(self) {
  self.digest
}

///|
test "PlatformBrowser: typed Layer and Effect construction is lazy" {
  let http_layer : @Effect.Layer[
    @Effect.Provided[@Http.HttpClient],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @PlatformBrowser.http_client_layer_fetch()
  let _xhr_layer : @Effect.Layer[
    @Effect.Provided[@Http.HttpClient],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @PlatformBrowser.http_client_layer_xml_http_request()
  let kvs_layer : @Effect.Layer[
    @Effect.Provided[@Persistence.KeyValueStore],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @PlatformBrowser.key_value_store_layer_local_storage()
  let _session_kvs : @Effect.Layer[
    @Effect.Provided[@Persistence.KeyValueStore],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @PlatformBrowser.key_value_store_layer_session_storage()
  let ws_layer : @Effect.Layer[
    @Effect.Provided[@Socket.WebSocketConstructor],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @PlatformBrowser.socket_layer_web_socket_constructor()
  let digest_layer : @Effect.Layer[
    @Effect.Provided[@Crypto.Digest],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @PlatformBrowser.crypto_layer_digest()

  let browser_layer : @Effect.Layer[BrowserEnv, @Effect.NoError, @Effect.NoEnv] = http_layer.merge4(
    kvs_layer,
    ws_layer,
    digest_layer,
    fn(http, kvs, ws, digest) { BrowserEnv::{ http, kvs, ws, digest, } },
  )
  let _clipboard : @Effect.Layer[@Effect.NoEnv, @Effect.NoError, @Effect.NoEnv] = @PlatformBrowser.clipboard_layer()
  let _geo : @Effect.Layer[@Effect.NoEnv, @Effect.NoError, @Effect.NoEnv] = @PlatformBrowser.geolocation_layer()
  let _perms : @Effect.Layer[@Effect.NoEnv, @Effect.NoError, @Effect.NoEnv] = @PlatformBrowser.permissions_layer()

  let rt : @Effect.ManagedRuntime[BrowserEnv, @Effect.NoError] = @Effect.ManagedRuntime::make(
    browser_layer,
  )
  ignore(rt)

  let program : @Effect.Effect[String, @Effect.NoError, BrowserEnv] = @Effect.gen(g => {
      let _http = g.bind(@Http.http_client())
      let _kvs = g.bind(@Persistence.key_value_store())
      let _ws = g.bind(
        @Effect.service(
          @Socket.HasWebSocketConstructor::web_socket_constructor_cap,
        ),
      )
      let _digest = g.bind(@Effect.service(@Crypto.HasDigest::digest_cap))
      "browser-lazy-ok"
    },
  )
  let _lazy_run : @Effect.Effect[String, @Effect.NoError, @Effect.NoEnv] = program.provide_layer(
    browser_layer,
  )
  let ok : @Effect.Effect[String, @Effect.NoError, @Effect.NoEnv] = @Effect.succeed(
    "ok",
  )
  assert_eq(ok.run_sync(), "ok")
}
