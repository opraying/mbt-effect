///|
#derive(Eq, Debug)
struct SessionClaims {
  sub : String
  role : String
}

///|
fn session_claims_schema() -> @Schema.Schema[SessionClaims, @Schema.Wire] {
  @Schema.struct2(
    fn(sub, role) { SessionClaims::{ sub, role, } },
    @Schema.field("sub", @Schema.string(), fn(c) { c.sub }),
    @Schema.field("role", @Schema.string(), fn(c) { c.role }),
  )
}

///|
async test "WebCrypto SHA-256, HMAC, AES-256-GCM, and schema-typed HS256 JWT" {
  let layer : @Effect.Layer[
    @Crypto.CryptoServices,
    @Crypto.CryptoError,
    @Effect.NoEnv,
  ] = @Crypto.web_crypto_layer_async()
  let prog : @Effect.Effect[
    (String, Bool, Bytes, SessionClaims),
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

    let jwk = @Crypto.generate_hs256_key().bind(g)
    let tok = @Crypto.jwt_sign(
      session_claims_schema(),
      SessionClaims::{ sub: "u-42", role: "owner", },
      jwk,
    ).bind(g)
    let verified = @Crypto.jwt_verify(
      session_claims_schema(),
      tok.value(),
      jwk,
      subject="u-42",
    ).bind(g)
    (digest, valid_mac, opened, verified)
  })
  assert_eq(
    prog.provide_layer(layer) |> @Async.wait,
    (
      "ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad",
      true,
      b"holt-secret",
      SessionClaims::{ sub: "u-42", role: "owner", },
    ),
  )
}
