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
    let digest = g.bind(@Crypto.sha256_hex(b"abc"))

    let hkey = g.bind(@Crypto.hmac_sha256_generate_key())
    let sig = g.bind(@Crypto.hmac_sign(hkey, b"payload"))
    let valid_mac = g.bind(@Crypto.hmac_verify(hkey, b"payload", sig))

    let akey = g.bind(@Crypto.aes256_gcm_generate_key())
    let nonce = g.bind(@Crypto.random_bytes(12))
    let cipher = g.bind(
      @Crypto.aes256_gcm_encrypt(
        akey,
        plaintext=b"holt-secret",
        nonce~,
        aad=b"v1",
      ),
    )
    let opened = g.bind(
      @Crypto.aes256_gcm_decrypt(akey, ciphertext=cipher, nonce~, aad=b"v1"),
    )

    let jwk = g.bind(@Crypto.generate_hs256_key())
    let tok = g.bind(
      @Crypto.jwt_sign(
        session_claims_schema(),
        SessionClaims::{ sub: "u-42", role: "owner", },
        jwk,
      ),
    )
    let verified = g.bind(
      @Crypto.jwt_verify(
        session_claims_schema(),
        tok.value(),
        jwk,
        subject="u-42",
      ),
    )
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
