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
async test "Jose: schema-typed HS256 JWT sign and verify" {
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
    let tok = @Jose.jwt_sign(
      session_claims_schema(),
      SessionClaims::{ sub: "u-42", role: "owner", },
      jwk,
    ).bind(g)
    @Jose.jwt_verify(session_claims_schema(), tok.value(), jwk, subject="u-42").bind(
      g,
    )
  })
  assert_eq(prog.provide_layer(layer) |> @Async.wait, SessionClaims::{
    sub: "u-42",
    role: "owner",
  })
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
