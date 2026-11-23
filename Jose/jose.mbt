///|
fn decode_jose_error(e : @ffi.Js) -> @ffi.Js {
  @ffi.js(@Crypto.CryptoError::CryptoError(message=@ffi.ffi_error_message(e)))
}

///|
/// Symmetric or asymmetric key handle usable for JOSE / JWT operations.
///
/// - **Upstream**: `effect/jose/Jwk.JWK` (`v4.1.5`)
#external
pub type JwtSecretKey

///|
/// Generate a random HMAC-SHA256 JWK and import it as a `CryptoKey` (`Jwk.generateSecret`).
///
/// - **Upstream**: `effect/jose/Jwk.generateSecret` (`v4.1.5`)
pub fn[R : @Crypto.HasSecureRandom] generate_hs256_key() -> @Effect.Effect[
  JwtSecretKey,
  @Crypto.CryptoError,
  R,
] {
  let _sr : (R) -> @Effect.Provided[@Crypto.SecureRandom] = @Crypto.HasSecureRandom::secure_random_cap
  @Effect.gen(g => {
    let jwk : @ffi.Js = @Effect.unsafe_from_js(
      @ffi.ffi_map_error(ffi_jwk_generate_secret("HS256"), decode_jose_error),
    ).bind(g)
    @Effect.unsafe_from_js(
      @ffi.ffi_map_error(ffi_jwk_import_secret(jwk, "HS256"), decode_jose_error),
    ).bind(g)
  })
}

///|
/// Import a base64url-encoded octet secret as an HS256 `JwtSecretKey` (`Jwk.importSecret`).
///
/// - **Upstream**: `effect/jose/Jwk.importSecret` (`v4.1.5`)
pub fn[R] import_hs256_secret(
  base64url_k : String,
) -> @Effect.Effect[JwtSecretKey, @Crypto.CryptoError, R] {
  let redacted = @Providers.Redacted::make(ffi_oct_jwk(base64url_k))
  @Effect.unsafe_from_js(
    @ffi.ffi_map_error(
      ffi_jwk_import_secret(@ffi.js(redacted), "HS256"),
      decode_jose_error,
    ),
  )
}

///|
/// Sign schema-typed `claims` into a redacted compact JWT (`Jwt.sign`).
///
/// - **Upstream**: `effect/jose/Jwt.sign` (`v4.1.5`)
pub fn[Claims, Enc, R : @Crypto.HasMac + @Crypto.HasSignature] jwt_sign(
  schema : @Schema.Schema[Claims, Enc],
  claims : Claims,
  key : JwtSecretKey,
) -> @Effect.Effect[@Providers.Redacted[String], @Crypto.CryptoError, R] {
  let _mac : (R) -> @Effect.Provided[@Crypto.Mac] = @Crypto.HasMac::mac_cap
  let _sig : (R) -> @Effect.Provided[@Crypto.Signature] = @Crypto.HasSignature::signature_cap
  @Effect.unsafe_from_js(
    @ffi.ffi_map_error(
      ffi_jwt_sign(@ffi.js(schema), @ffi.js(claims), @ffi.js(key)),
      decode_jose_error,
    ),
  )
}

///|
/// Verify a compact JWT against `key` and decode `claims` with `schema` (`Jwt.verify`).
///
/// - **Upstream**: `effect/jose/Jwt.verify` (`v4.1.5`)
pub fn[Claims, Enc, R : @Crypto.HasMac + @Crypto.HasSignature] jwt_verify(
  schema : @Schema.Schema[Claims, Enc],
  token : String,
  key : JwtSecretKey,
  issuer? : String,
  subject? : String,
) -> @Effect.Effect[Claims, @Crypto.CryptoError, R] {
  let _mac : (R) -> @Effect.Provided[@Crypto.Mac] = @Crypto.HasMac::mac_cap
  let _sig : (R) -> @Effect.Provided[@Crypto.Signature] = @Crypto.HasSignature::signature_cap
  @Effect.unsafe_from_js(
    @ffi.ffi_map(
      @ffi.ffi_map_error(
        ffi_jwt_verify(
          @ffi.js(schema),
          token,
          @ffi.js(key),
          ffi_jwt_verify_opts(issuer, subject),
        ),
        decode_jose_error,
      ),
      fn(ver) { @ffi.ffi_get(ver, "claims") },
    ),
  )
}
