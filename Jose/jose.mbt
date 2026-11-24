///|
/// Error raised by `effect/jose` JWK, JWS, JWE, JWKS, and JWT operations.
///
/// `tag` is always the upstream error class `_tag` (e.g. `"JoseError"`),
/// `reason` is the nested `reason._tag` when present (e.g. `Some("InvalidToken")`,
/// `Some("InvalidKey")`, `Some("SignatureVerificationFailed")`,
/// `Some("ClaimValidationFailed")`), and `message` is the formatted message.
#derive(Eq, Debug)
pub(all) suberror JoseError {
  JoseError(tag~ : String, reason~ : String?, message~ : String)
}

///|
pub extend JoseError with Eq::{equal, not_equal}

///|
pub extend JoseError with Debug::{to_repr}

///|
pub impl Show for JoseError with fn output(self, logger) {
  let JoseError(tag~, reason~, message~) = self
  match reason {
    Some(r) =>
      if message.length() > 0 {
        logger.write_string("\{tag}(\{r}): \{message}")
      } else {
        logger.write_string("\{tag}(\{r})")
      }
    None =>
      if message.length() > 0 {
        logger.write_string("\{tag}: \{message}")
      } else {
        logger.write_string(tag)
      }
  }
}

///|
pub extend JoseError with Show::{to_string, output}

///|
/// - **Extension**: MoonBit `suberror` / standard trait accessor helper.
pub fn JoseError::tag(self : JoseError) -> String {
  let JoseError(tag~, ..) = self
  tag
}

///|
/// - **Extension**: MoonBit `suberror` / standard trait accessor helper.
pub fn JoseError::reason(self : JoseError) -> String? {
  let JoseError(reason~, ..) = self
  reason
}

///|
/// - **Extension**: MoonBit `suberror` / standard trait accessor helper.
pub fn JoseError::message(self : JoseError) -> String {
  let JoseError(message~, ..) = self
  message
}

///|
/// Construct a `JoseError` from decoded upstream error parts.
///
/// - **Extension**: MoonBit `suberror` / standard trait accessor helper.
pub fn JoseError::from_upstream(
  tag : String,
  reason : String?,
  message : String,
) -> JoseError {
  JoseError(tag~, reason~, message~)
}

///|
fn decode_jose_error_val(e : @ffi.Js) -> JoseError {
  if @ffi.ffi_is_mbt_error(e) {
    return e.cast()
  }
  let tag = match @ffi.ffi_error_tag(e) {
    Some(t) => t
    None => "JoseError"
  }
  let reason = @ffi.ffi_reason_tag(e)
  JoseError(tag~, reason~, message=@ffi.ffi_error_message(e))
}

///|
/// Full-fidelity decoder from a raw upstream `JoseError` into MoonBit
/// `JoseError`.
///
/// - **Extension**: MoonBit `suberror` raw error decoder in `opraying/effect/Jose`.
pub fn JoseError::from_raw(raw : @Effect.RawError) -> JoseError {
  decode_jose_error_val(@ffi.js(raw))
}

///|
fn decode_jose_error(e : @ffi.Js) -> @ffi.Js {
  if @ffi.ffi_is_mbt_error(e) {
    e
  } else {
    @ffi.js(decode_jose_error_val(e))
  }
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
  JoseError,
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
) -> @Effect.Effect[JwtSecretKey, JoseError, R] {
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
) -> @Effect.Effect[@Providers.Redacted[String], JoseError, R] {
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
) -> @Effect.Effect[Claims, JoseError, R] {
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
