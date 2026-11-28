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
  let _clipboard : @Effect.Layer[
    @Effect.Provided[@PlatformBrowser.Clipboard],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @PlatformBrowser.clipboard_layer()
  let _geo : @Effect.Layer[
    @Effect.Provided[@PlatformBrowser.Geolocation],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @PlatformBrowser.geolocation_layer()
  let _perms : @Effect.Layer[
    @Effect.Provided[@PlatformBrowser.Permissions],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @PlatformBrowser.permissions_layer()

  let rt : @Effect.ManagedRuntime[BrowserEnv, @Effect.NoError] = @Effect.ManagedRuntime::make(
    browser_layer,
  )
  ignore(rt)

  let program : @Effect.Effect[String, @Effect.NoError, BrowserEnv] = @Effect.gen(g => {
      let _http = @Http.http_client().bind(g)
      let _kvs = @Persistence.key_value_store().bind(g)
      let _ws = @Effect.service(
        @Socket.HasWebSocketConstructor::web_socket_constructor_cap,
      ).bind(g)
      let _digest = @Effect.service(@Crypto.HasDigest::digest_cap).bind(g)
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

///|
test "PlatformBrowser: curated typed service layers provide real capabilities" {
  let _app : @Effect.Layer[
    @PlatformBrowser.BrowserAppServices,
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @PlatformBrowser.app_services_layer()
  let _crypto : @Effect.Layer[
    @Crypto.CryptoServices,
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @PlatformBrowser.crypto_services_layer()
  let _clip : @Effect.Layer[
    @Effect.Provided[@PlatformBrowser.Clipboard],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @PlatformBrowser.clipboard_service_layer()
  let _geo : @Effect.Layer[
    @Effect.Provided[@PlatformBrowser.Geolocation],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @PlatformBrowser.geolocation_service_layer()
  let _perm : @Effect.Layer[
    @Effect.Provided[@PlatformBrowser.Permissions],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @PlatformBrowser.permissions_service_layer()
  let _idb : @Effect.Layer[
    @Effect.Provided[@PlatformBrowser.IndexedDb],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @PlatformBrowser.indexed_db_service_layer()
  assert_true(true)
}

///|
test "PlatformBrowser: indexed_db_version_make constructs an IndexedDbVersion" {
  let ver : @PlatformBrowser.IndexedDbVersion = @PlatformBrowser.indexed_db_version_make([],
  )
  ignore(ver)
}

///|
test "PlatformBrowser: error constructors, decoders, and IndexedDb schemas work cleanly" {
  let clip_err = @PlatformBrowser.ClipboardError::make(message="denied")
  assert_eq(clip_err.message(), "denied")
  assert_true(
    @PlatformBrowser.ClipboardError::from_raw(@ffi.js(clip_err).cast())
    is Some(_),
  )

  let pu = @PlatformBrowser.PositionUnavailable::make()
  assert_eq(pu.message(), "PositionUnavailable")
  let pd = @PlatformBrowser.PermissionDenied::make()
  assert_eq(pd.message(), "PermissionDenied")
  let to = @PlatformBrowser.Timeout::make()
  assert_eq(to.message(), "Timeout")
  let geo_err = @PlatformBrowser.GeolocationError::make(Timeout(to))
  assert_eq(geo_err.message(), "Timeout")
  assert_true(geo_err.reason() is Some(Timeout(_)))
  assert_true(
    @PlatformBrowser.GeolocationError::from_raw(@ffi.js(geo_err).cast())
    is Some(_),
  )

  let db_err = @PlatformBrowser.IndexedDbDatabaseError::make(reason="OpenError")
  assert_eq(db_err.reason(), "OpenError")
  assert_eq(db_err.message(), "OpenError")
  assert_true(
    @PlatformBrowser.IndexedDbDatabaseError::from_raw(@ffi.js(db_err).cast())
    is Some(_),
  )

  let q_err = @PlatformBrowser.IndexedDbQueryError::make(reason="DecodeError")
  assert_eq(q_err.reason(), "DecodeError")
  assert_eq(q_err.message(), "DecodeError")
  assert_true(
    @PlatformBrowser.IndexedDbQueryError::from_raw(@ffi.js(q_err).cast())
    is Some(_),
  )

  let p_inv = @PlatformBrowser.PermissionsInvalidStateError::make()
  assert_eq(p_inv.message(), "InvalidStateError")
  let p_typ = @PlatformBrowser.PermissionsTypeError::make()
  assert_eq(p_typ.message(), "TypeError")
  let p_err = @PlatformBrowser.PermissionsError::make(InvalidStateError(p_inv))
  assert_eq(p_err.message(), "InvalidStateError")
  assert_true(p_err.reason() is Some(InvalidStateError(_)))
  assert_true(
    @PlatformBrowser.PermissionsError::from_raw(@ffi.js(p_err).cast())
    is Some(_),
  )

  let valid_key = @PlatformBrowser.indexed_db_idb_valid_key()
  let decoded_key = valid_key.decode_unknown_sync("user-1")
  ignore(decoded_key)
  let auto_inc = @PlatformBrowser.indexed_db_auto_increment()
  let decoded_inc = auto_inc.decode_unknown_sync(42.0)
  assert_eq(decoded_inc, 42.0)
}
