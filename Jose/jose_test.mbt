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
struct MacAndRandom {
  mac : @Effect.Provided[@Crypto.Mac]
  sr : @Effect.Provided[@Crypto.SecureRandom]
}

///|
impl @Crypto.HasMac for MacAndRandom with fn mac_cap(self) {
  self.mac
}

///|
impl @Crypto.HasSecureRandom for MacAndRandom with fn secure_random_cap(self) {
  self.sr
}

///|
struct CryptoWithJwks {
  crypto : @Crypto.CryptoServices
  jwks : @Effect.Provided[@Jose.Jwks]
}

///|
impl @Crypto.HasSignature for CryptoWithJwks with fn signature_cap(self) {
  @Crypto.HasSignature::signature_cap(self.crypto)
}

///|
impl @Jose.HasJwks for CryptoWithJwks with fn jwks_cap(self) {
  self.jwks
}

///|
suberror ForeignJoseSuberror {
  ForeignJoseBoom(String)
}

///|
async test "Jose: HS256 JWT sign and verify requires only Mac + SecureRandom (no Signature)" {
  let sr_layer : @Effect.Layer[
    @Effect.Provided[@Crypto.SecureRandom],
    @Jose.JoseError,
    @Effect.NoEnv,
  ] = @Crypto.secure_random_layer_web_crypto()
  let mac_layer : @Effect.Layer[
    @Effect.Provided[@Crypto.Mac],
    @Jose.JoseError,
    @Effect.Provided[@Crypto.SecureRandom],
  ] = @Crypto.mac_layer_web_crypto()
  let layer : @Effect.Layer[MacAndRandom, @Jose.JoseError, @Effect.NoEnv] = @Effect.Layer::provide_merge(
    mac_layer,
    sr_layer,
    fn(mac, sr) { MacAndRandom::{ mac, sr, } },
  )
  let prog : @Effect.Effect[SessionClaims, @Jose.JoseError, MacAndRandom] = @Effect.gen(g => {
      let jwk = @Jose.generate_hs256_key().bind(g)
      let tok = @Jose.jwt_sign(
        session_claims_schema(),
        SessionClaims::{ sub: "u-42", role: "owner", },
        jwk,
      ).bind(g)
      @Jose.jwt_verify(
        session_claims_schema(),
        tok.value(),
        jwk,
        subject="u-42",
      ).bind(g)
    },
  )
  assert_eq(prog.provide_layer(layer) |> @Async.wait, SessionClaims::{
    sub: "u-42",
    role: "owner",
  })
}

///|
async test "Jose: WebCrypto ES256 keypair -> jwks_layer_local -> jwt_verify_with_jwks" {
  let crypto_layer : @Effect.Layer[@Crypto.CryptoServices, Error, @Effect.NoEnv] = @Crypto.web_crypto_layer_async()
  let prog : @Effect.Effect[
    (SessionClaims, SessionClaims),
    Error,
    @Crypto.CryptoServices,
  ] = @Effect.gen(g => {
    let kp = @Jose.jwk_generate_key_pair(
        @Jose.generate_key_pair_options(algorithm="ES256", kid="es-k1"),
      )
      .widen()
      .bind(g)
    let priv_key = @Jose.jwk_import_private(input=kp.private_key(), "ES256")
      .widen()
      .bind(g)
    let pub_key = @Jose.jwk_import_public(jwk=kp.public_key(), "ES256")
      .widen()
      .bind(g)
    let claims = SessionClaims::{ sub: "es-user", role: "maintainer", }
    let tok = @Jose.jwt_sign_private(session_claims_schema(), claims, priv_key).bind(
      g,
    )
    let via_pub = @Jose.jwt_verify_public(
      session_claims_schema(),
      tok.value(),
      pub_key,
      subject="es-user",
    ).bind(g)

    let key_set = @Jose.JwksKeySet::from_public_jwks([kp.public_key()])
    let jwks_l : @Effect.Layer[
      @Effect.Provided[@Jose.Jwks],
      Error,
      @Crypto.CryptoServices,
    ] = @Jose.jwks_layer_local(key_set~)
    let verify_eff : @Effect.Effect[SessionClaims, Error, CryptoWithJwks] = @Jose.jwt_verify_with_jwks(
      session_claims_schema(),
      tok.value(),
      algorithms=["ES256"],
      subject="es-user",
    )
    let via_jwks = verify_eff
      .provide_layer_some(jwks_l, fn(crypto, jwks) {
        CryptoWithJwks::{ crypto, jwks, }
      })
      .bind(g)
    (via_pub, via_jwks)
  })
  let expected = SessionClaims::{ sub: "es-user", role: "maintainer", }
  assert_eq(
    prog.provide_layer(crypto_layer) |> @Async.wait,
    (expected, expected),
  )
}

///|
async test "Jose: dir/A256GCM JWE & encrypted JWT round-trip and tampered token failure" {
  let layer : @Effect.Layer[@Crypto.CryptoServices, Error, @Effect.NoEnv] = @Crypto.web_crypto_layer_async()
  let prog : @Effect.Effect[
    (Bytes, Bytes, SessionClaims, Bool),
    Error,
    @Crypto.CryptoServices,
  ] = @Effect.gen(g => {
    let key = @Jose.generate_dir_key(kid="dir-1").widen().bind(g)
    let jwe_tok = @Jose.jwe_encrypt_compact(b"top-secret", key, kid="dir-1")
      .widen()
      .bind(g)
    let plain_direct = @Jose.jwe_decrypt_with_key(jwe_tok, key).widen().bind(g)
    let mut seen_kid : String? = None
    let dec_resolver = @Jose.jwe_decrypt_in(jwe_tok, fn(kid) {
      seen_kid = kid
      @Effect.succeed(key)
    }).bind(g)
    assert_eq(seen_kid, Some("dir-1"))

    let claims = SessionClaims::{ sub: "enc-user", role: "vip", }
    let enc_jwt = @Jose.jwt_encrypt_claims(
      session_claims_schema(),
      claims,
      key,
      kid="dir-1",
    ).bind(g)
    let dec_claims = @Jose.jwt_decrypt(
      session_claims_schema(),
      enc_jwt.value(),
      key,
      subject="enc-user",
    ).bind(g)

    // Tampered token must fail with decoded JoseError
    let tampered = enc_jwt.value() + "x"
    let tampered_is_jose = match
      @Jose.jwt_decrypt(session_claims_schema(), tampered, key).exit().bind(g) {
      Failure(Fail(@Jose.JoseError(tag~, reason~, ..))) =>
        tag == "JoseError" && reason is Some(_)
      _ => false
    }
    (plain_direct, dec_resolver.plaintext(), dec_claims, tampered_is_jose)
  })
  assert_eq(
    prog.provide_layer(layer) |> @Async.wait,
    (
      b"top-secret",
      b"top-secret",
      SessionClaims::{ sub: "enc-user", role: "vip", },
      true,
    ),
  )
}

///|
async test "Jose: invalid token fails with decoded JoseError" {
  let layer : @Effect.Layer[
    @Crypto.CryptoServices,
    @Jose.JoseError,
    @Effect.NoEnv,
  ] = @Crypto.web_crypto_layer_async()
  let prog : @Effect.Effect[
    SessionClaims,
    @Jose.JoseError,
    @Crypto.CryptoServices,
  ] = @Effect.gen(g => {
    let jwk = @Jose.generate_hs256_key().bind(g)
    @Jose.jwt_verify(session_claims_schema(), "not.a.jwt", jwk).bind(g)
  })
  let exit_eff : @Effect.Effect[
    @Effect.Exit[SessionClaims, @Jose.JoseError],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = prog.provide_layer(layer).exit()
  let exit = exit_eff |> @Async.wait
  match exit {
    Failure(Fail(JoseError(tag~, reason~, message~))) => {
      assert_eq(tag, "JoseError")
      assert_true(reason is Some(_))
      assert_true(message.length() > 0)
    }
    _ => abort("expected Failure(Fail(JoseError))")
  }
}

///|
test "Jose: JoseError::from_raw guards against foreign suberrors" {
  let orig = @Jose.JoseError(
    tag="JoseError",
    reason=Some("InvalidToken"),
    message="bad token",
  )
  assert_eq(@Jose.JoseError::from_raw(@ffi.js(orig).cast()), orig)

  let foreign_err = ForeignJoseBoom("not a jose error")
  let decoded = @Jose.JoseError::from_raw(@ffi.js(foreign_err).cast())
  assert_eq(decoded.tag(), "JoseError")
  assert_eq(decoded.reason(), None)
}

///|
#derive(Eq, Debug)
struct AudClaims {
  sub : String
  aud : String
}

///|
fn aud_claims_schema() -> @Schema.Schema[AudClaims, @Schema.Wire] {
  @Schema.struct2(
    fn(sub, aud) { AudClaims::{ sub, aud, } },
    @Schema.field("sub", @Schema.string(), fn(c) { c.sub }),
    @Schema.field("aud", @Schema.string(), fn(c) { c.aud }),
  )
}

///|
extern "js" fn ffi_test_jose_circ_null_proto() -> @Effect.RawError =
  #| () => {
  #|   const o = Object.create(null);
  #|   o.self = o;
  #|   return o;
  #| }

///|
async test "Jose: audience verification and circular Object.create(null) error guard" {
  let circ = @Jose.JoseError::from_raw(ffi_test_jose_circ_null_proto())
  assert_eq(circ.tag(), "JoseError")
  assert_true(circ.message().length() > 0)

  let layer : @Effect.Layer[@Crypto.CryptoServices, Error, @Effect.NoEnv] = @Crypto.web_crypto_layer_async()
  let prog : @Effect.Effect[
    (AudClaims, Bool, AudClaims, Bool),
    Error,
    @Crypto.CryptoServices,
  ] = @Effect.gen(g => {
    let jwk = @Jose.generate_hs256_key().widen().bind(g)
    let claims = AudClaims::{ sub: "u1", aud: "my-app", }
    let tok = @Jose.jwt_sign(aud_claims_schema(), claims, jwk).widen().bind(g)
    let ok_hs = @Jose.jwt_verify(
        aud_claims_schema(),
        tok.value(),
        jwk,
        audience="my-app",
      )
      .widen()
      .bind(g)
    let bad_hs = match
      @Jose.jwt_verify(
        aud_claims_schema(),
        tok.value(),
        jwk,
        audience="other-app",
      )
      .exit()
      .bind(g) {
      Failure(Fail(_)) => true
      _ => false
    }

    let dir_key = @Jose.generate_dir_key(kid="d-aud").widen().bind(g)
    let enc_tok = @Jose.jwt_encrypt_claims(
      aud_claims_schema(),
      claims,
      dir_key,
      kid="d-aud",
    ).bind(g)
    let ok_dec = @Jose.jwt_decrypt(
      aud_claims_schema(),
      enc_tok.value(),
      dir_key,
      audience="my-app",
    ).bind(g)
    let bad_dec = match
      @Jose.jwt_decrypt(
        aud_claims_schema(),
        enc_tok.value(),
        dir_key,
        audience="other-app",
      )
      .exit()
      .bind(g) {
      Failure(Fail(@Jose.JoseError(..))) => true
      _ => false
    }
    (ok_hs, bad_hs, ok_dec, bad_dec)
  })
  let expected = AudClaims::{ sub: "u1", aud: "my-app", }
  assert_eq(
    prog.provide_layer(layer) |> @Async.wait,
    (expected, true, expected, true),
  )
}

///|
async test "Jose: Jws sign, parse_payload, and verify round-trip" {
  let layer : @Effect.Layer[MacAndRandom, Error, @Effect.NoEnv] = @Effect.Layer::provide_merge(
    @Crypto.mac_layer_web_crypto(),
    @Crypto.secure_random_layer_web_crypto(),
    fn(mac, sr) { MacAndRandom::{ mac, sr, } },
  ).map_error(fn(e) -> Error { e })

  let prog : @Effect.Effect[(Bytes, Bytes), Error, MacAndRandom] = @Effect.gen(g => {
    let key = @Jose.generate_hs256_key().bind_map(g, fn(e) -> Error { e })
    let token = @Jose.jws_sign(b"raw-jws-payload", key).bind_map(g, fn(
      e,
    ) -> Error {
      e
    })
    let parsed = @Jose.jws_parse_payload(token.value()).bind_map(g, fn(
      e,
    ) -> Error {
      e
    })
    let verified = @Jose.jws_verify(token.value(), key).bind_map(g, fn(
      e,
    ) -> Error {
      e
    })
    (parsed, verified)
  })
  assert_eq(
    prog.provide_layer(layer) |> @Async.wait,
    (b"raw-jws-payload", b"raw-jws-payload"),
  )
}

///|
test "Jose: Jwe/Jwk/Jwks/Jws/Jwt schemas validate algorithms and claims" {
  let alg_s = @Jose.jwk_algorithm_schema()
  let asym_s = @Jose.jwk_asymmetric_algorithm_schema()
  assert_true(alg_s.is_valid("HS256"))
  assert_true(asym_s.is_valid("RS256"))
  assert_false(asym_s.is_valid("HS256"))
  let _ = @Jose.jwe_protected_header_schema()
  let _ = @Jose.private_jwk_schema()
  let _ = @Jose.public_jwk_schema()
  let _ = @Jose.secret_jwk_schema()
  let _ = @Jose.jwks_key_set_schema()
  let _ = @Jose.jws_protected_header_schema()
  let _ = @Jose.jwt_registered_claims_schema()
}
