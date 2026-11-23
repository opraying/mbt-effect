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
    @Crypto.CryptoError,
    @Effect.NoEnv,
  ] = @Crypto.web_crypto_layer_async()
  let prog : @Effect.Effect[
    SessionClaims,
    @Crypto.CryptoError,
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
