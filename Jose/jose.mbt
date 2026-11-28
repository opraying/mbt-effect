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
let jose_err_sample : JoseError = JoseError(
  tag="JoseError",
  reason=None,
  message="",
)

///|
fn is_mbt_jose_error(e : @ffi.Js) -> Bool {
  @ffi.ffi_same_proto(e, @ffi.js(jose_err_sample))
}

///|
fn decode_jose_error_val(e : @ffi.Js) -> JoseError {
  if is_mbt_jose_error(e) {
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
  @ffi.js(decode_jose_error_val(e))
}

///|
fn decode_jose_or_schema_error(e : @ffi.Js) -> Error {
  if is_mbt_jose_error(e) {
    let err : JoseError = e.cast()
    return err
  }
  if @ffi.ffi_is_mbt_error(e) {
    return e.cast()
  }
  match @ffi.ffi_error_tag(e) {
    Some("SchemaError") => @Schema.SchemaError::from_raw(e.cast())
    _ => decode_jose_error_val(e)
  }
}

///|
fn decode_jose_or_schema_error_js(e : @ffi.Js) -> @ffi.Js {
  @ffi.js(decode_jose_or_schema_error(e))
}

// ---- Symmetric Keys (HS256 & dir/A256GCM) ---------------------------------------

///|
/// Symmetric or asymmetric key handle usable for JOSE / JWT operations.
///
/// - **Upstream**: `effect/jose/Jwk.JWK` (`v4.1.5`)
#external
pub type JwtSecretKey

///|
/// Generate a random HMAC-SHA256 JWK and import it as a `JwtSecretKey` (`Jwk.generateSecret`).
///
/// - **Upstream**: `effect/jose/Jwk.generateSecret` (`v4.1.5`)
pub fn[R : @Crypto.HasSecureRandom] generate_hs256_key() -> @Effect.Effect[
  JwtSecretKey,
  JoseError,
  R,
] {
  let _sr : (R) -> @Effect.Provided[@Crypto.SecureRandom] = @Crypto.HasSecureRandom::secure_random_cap
  ignore(_sr)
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
/// Generate a random 256-bit `dir` JWK and import it as a `SecretKey` for
/// A256GCM JWE / encrypted JWT operations.
///
/// - **Extension**: Direct A256GCM key generator helper in `opraying/effect/Jose`.
pub fn[R : @Crypto.HasSecureRandom] generate_dir_key(
  kid? : String,
) -> @Effect.Effect[SecretKey, JoseError, R] {
  let _sr : (R) -> @Effect.Provided[@Crypto.SecureRandom] = @Crypto.HasSecureRandom::secure_random_cap
  ignore(_sr)
  @Effect.gen(g => {
    let jwk : @ffi.Js = @Effect.unsafe_from_js(
      @ffi.ffi_map_error(
        ffi_jwk_generate_secret_opts("dir", ffi_kid_opts(kid)),
        decode_jose_error,
      ),
    ).bind(g)
    @Effect.unsafe_from_js(
      @ffi.ffi_map_error(ffi_jwk_import_secret(jwk, "dir"), decode_jose_error),
    ).bind(g)
  })
}

// ---- Asymmetric KeyPair & JWKS Helpers ------------------------------------------

///|

///|
/// Options for `effect/jose/Jwk.generateKeyPair`.
///
/// - **Upstream**: `effect/jose/Jwk.GenerateKeyPairOptions`
#external
pub type GenerateKeyPairOptions

///|
/// Construct `GenerateKeyPairOptions` for `jwk_generate_key_pair`
/// (e.g. `algorithm="ES256"`, `"EdDSA"`, `"RS256"`).
///
/// - **Extension**: Typed options constructor for `jwk_generate_key_pair` in `opraying/effect/Jose`.
pub fn generate_key_pair_options(
  algorithm~ : String,
  kid? : String,
  modulus_length? : Int32,
) -> GenerateKeyPairOptions {
  ffi_key_pair_opts(algorithm, kid, modulus_length).cast()
}

///|
/// Construct a `JwkJwk` from a raw MoonBit `Json` object.
///
/// - **Extension**: JSON constructor for `JwkJwk` in `opraying/effect/Jose`.
pub fn JwkJwk::from_json(json : Json) -> JwkJwk {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// Access the exported public JWK of a generated `KeyPair`.
///
/// - **Extension**: Field accessor for `KeyPair.publicKey` in `opraying/effect/Jose`.
pub fn KeyPair::public_key(self : KeyPair) -> JwkJwk {
  ffi_key_pair_public(@ffi.js(self)).cast()
}

///|
/// Access the redacted exported private JWK of a generated `KeyPair`.
///
/// - **Extension**: Field accessor for `KeyPair.privateKey` in `opraying/effect/Jose`.
pub fn KeyPair::private_key(
  self : KeyPair,
) -> @Providers.Redacted[JwkInputSecret] {
  ffi_key_pair_private(@ffi.js(self)).cast()
}

///|
/// Construct a `JwksKeySet` (`{ keys: [...] }`) from public JWKs (such as
/// `KeyPair::public_key()`).
///
/// - **Extension**: Typed constructor for `JwksKeySet` in `opraying/effect/Jose`.
pub fn JwksKeySet::from_public_jwks(keys : ArrayView[JwkJwk]) -> JwksKeySet {
  let fixed = FixedArray::makei(keys.length(), fn(i) { @ffi.js(keys[i]) })
  ffi_jwks_key_set(fixed).cast()
}

// ---- JWE Helpers ----------------------------------------------------------------

///|
/// Read the decrypted plaintext bytes from a `Decrypted` JWE result.
///
/// - **Extension**: Field accessor for `Decrypted.plaintext` in `opraying/effect/Jose`.
pub fn Decrypted::plaintext(self : Decrypted) -> Bytes {
  ffi_decrypted_plaintext(@ffi.js(self))
}

///|
/// Encrypt plaintext bytes as a compact `dir`/A256GCM JWE token.
///
/// - **Extension**: Curated compact JWE encryption helper in `opraying/effect/Jose`.
pub fn[R : @Crypto.HasAead + @Crypto.HasSecureRandom] jwe_encrypt_compact(
  plaintext : Bytes,
  key : SecretKey,
  kid? : String,
  typ? : String,
  cty? : String,
) -> @Effect.Effect[@Providers.Redacted[String], JoseError, R] {
  jwe_encrypt(plaintext, key, kid?, typ?, cty?)
}

///|
/// Decrypt a compact `dir`/A256GCM JWE token with a known `SecretKey` and
/// return its authenticated plaintext bytes.
///
/// - **Extension**: Curated direct-key JWE decryption helper in `opraying/effect/Jose`.
pub fn[R : @Crypto.HasAead] jwe_decrypt_with_key(
  token : @Providers.Redacted[String],
  key : SecretKey,
) -> @Effect.Effect[Bytes, JoseError, R] {
  let jwe_key : JweKey = @ffi.js(key).cast()
  jwe_decrypt(token, jwe_key)
  .map(fn(dec) { dec.plaintext() })
  .map_error(fn(e) { decode_jose_error_val(@ffi.js(e)) })
}

///|
/// Decrypt a compact `dir`/A256GCM JWE token using an effectful key resolver
/// that receives the unauthenticated protected header `kid : String?` and may
/// depend on services in `R`.
///
/// - **Extension**: Service-ful key-resolver JWE decryption helper in `opraying/effect/Jose`.
pub fn[R : @Crypto.HasAead] jwe_decrypt_in(
  token : @Providers.Redacted[String],
  resolve_key : (String?) -> @Effect.Effect[SecretKey, Error, R],
) -> @Effect.Effect[Decrypted, Error, R] {
  let resolver : JweKey = ffi_make_jwe_key_resolver(fn(kid) {
    @ffi.js(resolve_key(kid))
  }).cast()
  jwe_decrypt(token, resolver)
}

// ---- Signed & Encrypted JWT Helpers ---------------------------------------------

///|
/// Sign schema-typed `claims` into a redacted compact HS256 JWT (`Jwt.sign`).
///
/// Requires only `@Crypto.HasMac` (symmetric HMAC signing never uses
/// asymmetric `@Crypto.Signature`).
///
/// - **Upstream**: `effect/jose/Jwt.sign` (`v4.1.5`)
pub fn[Claims, Enc, R : @Crypto.HasMac] jwt_sign(
  schema : @Schema.Schema[Claims, Enc],
  claims : Claims,
  key : JwtSecretKey,
) -> @Effect.Effect[@Providers.Redacted[String], JoseError, R] {
  let _mac : (R) -> @Effect.Provided[@Crypto.Mac] = @Crypto.HasMac::mac_cap
  ignore(_mac)
  @Effect.unsafe_from_js(
    @ffi.ffi_map_error(
      ffi_jwt_sign(@ffi.js(schema), @ffi.js(claims), @ffi.js(key)),
      decode_jose_error,
    ),
  )
}

///|
/// Verify a compact HS256 JWT against `key` and decode `claims` with `schema`
/// (`Jwt.verify`).
///
/// Requires only `@Crypto.HasMac`.
///
/// - **Upstream**: `effect/jose/Jwt.verify` (`v4.1.5`)
pub fn[Claims, Enc, R : @Crypto.HasMac] jwt_verify(
  schema : @Schema.Schema[Claims, Enc],
  token : String,
  key : JwtSecretKey,
  issuer? : String,
  subject? : String,
  audience? : String,
) -> @Effect.Effect[Claims, JoseError, R] {
  let _mac : (R) -> @Effect.Provided[@Crypto.Mac] = @Crypto.HasMac::mac_cap
  ignore(_mac)
  @Effect.unsafe_from_js(
    @ffi.ffi_map(
      @ffi.ffi_map_error(
        ffi_jwt_verify(
          @ffi.js(schema),
          token,
          @ffi.js(key),
          ffi_jwt_verify_opts(issuer, subject, audience),
        ),
        decode_jose_error,
      ),
      fn(ver) { @ffi.ffi_get(ver, "claims") },
    ),
  )
}

///|
/// Sign schema-typed `claims` with an asymmetric `PrivateKey` (e.g. ES256,
/// EdDSA, RS256).
///
/// - **Extension**: Asymmetric JWT signing helper in `opraying/effect/Jose`.
pub fn[Claims, Enc, R : @Crypto.HasSignature] jwt_sign_private(
  schema : @Schema.Schema[Claims, Enc],
  claims : Claims,
  key : PrivateKey,
) -> @Effect.Effect[@Providers.Redacted[String], Error, R] {
  let _sig : (R) -> @Effect.Provided[@Crypto.Signature] = @Crypto.HasSignature::signature_cap
  ignore(_sig)
  @Effect.unsafe_from_js(
    @ffi.ffi_map_error(
      ffi_jwt_sign(@ffi.js(schema), @ffi.js(claims), @ffi.js(key)),
      decode_jose_or_schema_error_js,
    ),
  )
}

///|
/// Verify a compact JWT against an asymmetric `PublicKey` and decode `claims`
/// with `schema`.
///
/// - **Extension**: Asymmetric JWT verification helper in `opraying/effect/Jose`.
pub fn[Claims, Enc, R : @Crypto.HasSignature] jwt_verify_public(
  schema : @Schema.Schema[Claims, Enc],
  token : String,
  key : PublicKey,
  issuer? : String,
  subject? : String,
  audience? : String,
) -> @Effect.Effect[Claims, Error, R] {
  let _sig : (R) -> @Effect.Provided[@Crypto.Signature] = @Crypto.HasSignature::signature_cap
  ignore(_sig)
  @Effect.unsafe_from_js(
    @ffi.ffi_map(
      @ffi.ffi_map_error(
        ffi_jwt_verify(
          @ffi.js(schema),
          token,
          @ffi.js(key),
          ffi_jwt_verify_opts(issuer, subject, audience),
        ),
        decode_jose_or_schema_error_js,
      ),
      fn(ver) { @ffi.ffi_get(ver, "claims") },
    ),
  )
}

///|
/// Verify a compact JWT using a public key resolved from the `Jwks` service in
/// `R`, validate registered claims, and decode `claims` with `schema`.
///
/// - **Extension**: Curated `Jwks`-backed JWT verification helper in `opraying/effect/Jose`.
pub fn[Claims, Enc, R : HasJwks + @Crypto.HasSignature] jwt_verify_with_jwks(
  schema : @Schema.Schema[Claims, Enc],
  token : String,
  algorithms~ : ArrayView[String],
  issuer? : String,
  subject? : String,
  audience? : String,
) -> @Effect.Effect[Claims, Error, R] {
  let issuer_arr : Array[String]? = issuer.map(fn(s) { [s] })
  let audience_arr : Array[String]? = audience.map(fn(s) { [s] })
  jwt_verify_with_key_set(
    schema,
    @Providers.Redacted::make(token),
    algorithms~,
    issuer?=issuer_arr.map(fn(a) { a[:] }),
    audience?=audience_arr.map(fn(a) { a[:] }),
    subject?,
  )
  .map(fn(ver) -> Claims { @ffi.ffi_get(@ffi.js(ver), "claims").cast() })
  .widen()
}

///|
/// Encode schema-typed `claims` and encrypt them as a compact `dir`/A256GCM
/// JWT.
///
/// - **Extension**: Curated schema-typed JWT encryption helper in `opraying/effect/Jose`.
pub fn[Claims, Enc, R : @Crypto.HasAead + @Crypto.HasSecureRandom] jwt_encrypt_claims(
  schema : @Schema.Schema[Claims, Enc],
  claims : Claims,
  key : SecretKey,
  kid? : String,
  typ? : String,
) -> @Effect.Effect[@Providers.Redacted[String], Error, R] {
  jwt_encrypt(schema, @ffi.js(claims).cast(), key, kid?, typ?).widen()
}

///|
/// Decrypt a compact `dir`/A256GCM JWT with `key`, validate registered claims,
/// and decode application claims with `schema` (`Jwt.decrypt`).
///
/// Decodes upstream `JoseError` into `JoseError` and schema validation failures
/// into `@Schema.SchemaError` (both lifted into MoonBit `Error`).
///
/// - **Upstream**: `effect/jose/Jwt.decrypt`
pub fn[Claims, Enc, R : @Crypto.HasAead] jwt_decrypt(
  schema : @Schema.Schema[Claims, Enc],
  token : String,
  key : SecretKey,
  issuer? : String,
  subject? : String,
  audience? : String,
) -> @Effect.Effect[Claims, Error, R] {
  let _aead : (R) -> @Effect.Provided[@Crypto.Aead] = @Crypto.HasAead::aead_cap
  ignore(_aead)
  @Effect.unsafe_from_js(
    @ffi.ffi_map(
      @ffi.ffi_map_error(
        ffi_jwt_decrypt(
          @ffi.js(schema),
          token,
          @ffi.js(key),
          ffi_jwt_verify_opts(issuer, subject, audience),
        ),
        decode_jose_or_schema_error_js,
      ),
      fn(dec) { @ffi.ffi_get(dec, "claims") },
    ),
  )
}

///|
/// Parse a compact JWS string without verifying its signature and return its
/// raw payload bytes (`Jws.parse`).
///
/// - **Upstream**: `effect/jose/Jws.parse`
pub fn[R] jws_parse_payload(
  token : String,
) -> @Effect.Effect[Bytes, JoseError, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(@ffi.ffi_map_error(ffi_jws_parse(token), decode_jose_error), fn(
      parsed,
    ) {
      @ffi.js(ffi_jws_payload_bytes(parsed))
    }),
  )
}

///|
/// Sign raw payload bytes as a redacted compact HS256 JWS token (`Jws.sign`).
///
/// - **Upstream**: `effect/jose/Jws.sign`
pub fn[R : @Crypto.HasMac] jws_sign(
  payload : Bytes,
  key : JwtSecretKey,
) -> @Effect.Effect[@Providers.Redacted[String], JoseError, R] {
  let _mac : (R) -> @Effect.Provided[@Crypto.Mac] = @Crypto.HasMac::mac_cap
  ignore(_mac)
  @Effect.unsafe_from_js(
    @ffi.ffi_map_error(ffi_jws_sign(payload, @ffi.js(key)), decode_jose_error),
  )
}

///|
/// Verify a compact HS256 JWS token with `key` and return the verified payload
/// bytes (`Jws.verify`).
///
/// - **Upstream**: `effect/jose/Jws.verify`
pub fn[R : @Crypto.HasMac] jws_verify(
  token : String,
  key : JwtSecretKey,
) -> @Effect.Effect[Bytes, JoseError, R] {
  let _mac : (R) -> @Effect.Provided[@Crypto.Mac] = @Crypto.HasMac::mac_cap
  ignore(_mac)
  @Effect.unsafe_from_js(
    @ffi.ffi_map(
      @ffi.ffi_map_error(ffi_jws_verify(token, @ffi.js(key)), decode_jose_error),
      fn(verified) { @ffi.js(ffi_jws_payload_bytes(verified)) },
    ),
  )
}

///|
/// Schema for a JWE protected header (`effect/jose/Jwe.ProtectedHeader`).
///
/// - **Upstream**: `effect/jose/Jwe.ProtectedHeader`
pub fn jwe_protected_header_schema() -> @Schema.Schema[Json, @Schema.Unknown] {
  @Schema.unsafe_from_js(ffi_jose_const("Jwe", "ProtectedHeader"))
}

///|
/// Schema for any JOSE JWK algorithm identifier (`effect/jose/Jwk.Algorithm`).
///
/// - **Upstream**: `effect/jose/Jwk.Algorithm`
pub fn jwk_algorithm_schema() -> @Schema.Schema[String, @Schema.Unknown] {
  @Schema.unsafe_from_js(ffi_jose_const("Jwk", "Algorithm"))
}

///|
/// Schema for an asymmetric JWK algorithm identifier (`effect/jose/Jwk.AsymmetricAlgorithm`).
///
/// - **Upstream**: `effect/jose/Jwk.AsymmetricAlgorithm`
pub fn jwk_asymmetric_algorithm_schema() -> @Schema.Schema[
  String,
  @Schema.Unknown,
] {
  @Schema.unsafe_from_js(ffi_jose_const("Jwk", "AsymmetricAlgorithm"))
}

///|
/// Schema for a private JWK object (`effect/jose/Jwk.PrivateJwk`).
///
/// - **Upstream**: `effect/jose/Jwk.PrivateJwk`
pub fn private_jwk_schema() -> @Schema.Schema[Json, @Schema.Unknown] {
  @Schema.unsafe_from_js(ffi_jose_const("Jwk", "PrivateJwk"))
}

///|
/// Schema for a public JWK object (`effect/jose/Jwk.PublicJwk`).
///
/// - **Upstream**: `effect/jose/Jwk.PublicJwk`
pub fn public_jwk_schema() -> @Schema.Schema[Json, @Schema.Unknown] {
  @Schema.unsafe_from_js(ffi_jose_const("Jwk", "PublicJwk"))
}

///|
/// Schema for a symmetric secret JWK object (`effect/jose/Jwk.SecretJwk`).
///
/// - **Upstream**: `effect/jose/Jwk.SecretJwk`
pub fn secret_jwk_schema() -> @Schema.Schema[Json, @Schema.Unknown] {
  @Schema.unsafe_from_js(ffi_jose_const("Jwk", "SecretJwk"))
}

///|
/// Schema for a JSON Web Key Set (`effect/jose/Jwks.KeySet`).
///
/// - **Upstream**: `effect/jose/Jwks.KeySet`
pub fn jwks_key_set_schema() -> @Schema.Schema[Json, @Schema.Unknown] {
  @Schema.unsafe_from_js(ffi_jose_const("Jwks", "KeySet"))
}

///|
/// Schema for a JWS protected header (`effect/jose/Jws.ProtectedHeader`).
///
/// - **Upstream**: `effect/jose/Jws.ProtectedHeader`
pub fn jws_protected_header_schema() -> @Schema.Schema[Json, @Schema.Unknown] {
  @Schema.unsafe_from_js(ffi_jose_const("Jws", "ProtectedHeader"))
}

///|
/// Schema for standard RFC 7519 JWT registered claims (`effect/jose/Jwt.RegisteredClaims`).
///
/// - **Upstream**: `effect/jose/Jwt.RegisteredClaims`
pub fn jwt_registered_claims_schema() -> @Schema.Schema[Json, @Schema.Unknown] {
  @Schema.unsafe_from_js(ffi_jose_const("Jwt", "RegisteredClaims"))
}
