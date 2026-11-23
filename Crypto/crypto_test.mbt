///|
async test "WebCrypto SHA-256, HMAC, and AES-256-GCM" {
  let layer : @Effect.Layer[
    @Crypto.CryptoServices,
    @Crypto.CryptoError,
    @Effect.NoEnv,
  ] = @Crypto.web_crypto_layer_async()
  let prog : @Effect.Effect[
    (String, Bool, Bytes),
    @Crypto.CryptoError,
    @Crypto.CryptoServices,
  ] = @Effect.gen(g => {
    let digest = @Crypto.sha256_hex(b"abc").bind(g)

    let hkey = @Crypto.hmac_sha256_generate_key().bind(g)
    let sig = @Crypto.hmac_sign(hkey, b"payload").bind(g)
    let valid_mac = @Crypto.hmac_verify(hkey, b"payload", sig).bind(g)

    let akey = @Crypto.aes256_gcm_generate_key().bind(g)
    let nonce = @Crypto.random_bytes(12).bind(g)
    let cipher = @Crypto.aes256_gcm_encrypt(
      akey,
      plaintext=b"holt-secret",
      nonce~,
      aad=b"v1",
    ).bind(g)
    let opened = @Crypto.aes256_gcm_decrypt(
      akey,
      ciphertext=cipher,
      nonce~,
      aad=b"v1",
    ).bind(g)
    (digest, valid_mac, opened)
  })
  assert_eq(
    prog.provide_layer(layer) |> @Async.wait,
    (
      "ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad", true, b"holt-secret",
    ),
  )
}
