// expect: error 4018 HasSignature

///|
struct MacOnly {
  mac : @Effect.Provided[@Crypto.Mac]
}

///|
impl @Crypto.HasMac for MacOnly with mac_cap(self) {
  self.mac
}

///|
fn missing_signature_for_jwt(
  key : @Crypto.JwtSecretKey,
) -> @Effect.Effect[@Providers.Redacted[String], @Crypto.CryptoError, MacOnly] {
  @Crypto.jwt_sign(@Schema.string(), "claims", key)
}
