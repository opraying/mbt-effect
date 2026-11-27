// expect: error 4018 HasKdf
// Building @Crypto.password_layer requires @Crypto.HasKdf in RIn (not just HasSecureRandom).

///|
struct SecureRandomOnly {
  sr : @Effect.Provided[@Crypto.SecureRandom]
}

///|
impl @Crypto.HasSecureRandom for SecureRandomOnly with fn secure_random_cap(
  self,
) {
  self.sr
}

///|
fn missing_kdf_for_password() -> @Effect.Layer[
  @Effect.Provided[@Crypto.Password],
  @Effect.NoError,
  SecureRandomOnly,
] {
  @Crypto.password_layer(
    algorithm=@Crypto.kdf_pbkdf2(hash=@Crypto.DigestAlgo::sha256()),
  )
}
