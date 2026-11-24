// Generated auxiliary types and named string-union enums by scripts/gen-effect.mjs for Jose. Do not edit.

///|
/// - **Extension**: Generated opaque handle for `Jose`.
#external
pub type Decrypted

///|
/// Read the `key` field of `Decrypted`.
///
/// - **Extension**: Generated shared data-record field getter for multi-owner handle `Decrypted` (`effect/jose/Jwe.Decrypted, effect/jose/Jwt.Decrypted`; `key: SecretKey<"dir">`).
pub fn Decrypted::key(self : Decrypted) -> SecretKey {
  ffi_get_decrypted_key(self)
}

///|
/// - **Extension**: Generated opaque handle for `Jose`.
#external
pub type GenerateKeyPairOptions

///|
/// Construct a `GenerateKeyPairOptions` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn GenerateKeyPairOptions::from_json(json : Json) -> GenerateKeyPairOptions {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Jose`.
#external
pub type JweKey

///|
/// - **Extension**: Generated opaque handle for `Jose`.
#external
pub type JwkExportPrivateResultSecret

///|
/// - **Extension**: Generated opaque handle for `Jose`.
#external
pub type JwkExportPublicResult

///|
/// - **Extension**: Generated opaque handle for `Jose`.
#external
pub type JwkInputSecret

///|
/// - **Extension**: Generated opaque handle for `Jose`.
#external
pub type JwkJwk

///|
/// Construct a `JwkJwk` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn JwkJwk::from_json(json : Json) -> JwkJwk {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Jose`.
#external
pub type JwksKeySet

///|
/// - **Extension**: Generated opaque handle for `Jose`.
#external
pub type JwksMakeLocalResult

///|
/// - **Extension**: Generated opaque handle for `Jose`.
#external
pub type JwksMakeRemoteResult

///|
/// - **Extension**: Generated opaque handle for `Jose`.
#external
pub type JwsVerifyWithKeySetResult

///|
/// Read the `payload` field of `JwsVerifyWithKeySetResult`.
///
/// - **Extension**: Generated data-record field getter for `effect/jose/Jws.verifyWithKeySet` (`payload: Uint8Array<ArrayBufferLike>`).
pub fn JwsVerifyWithKeySetResult::payload(
  self : JwsVerifyWithKeySetResult,
) -> Bytes {
  ffi_get_jws_verify_with_key_set_result_payload(self)
}

///|
/// Read the `key` field of `JwsVerifyWithKeySetResult`.
///
/// - **Extension**: Generated data-record field getter for `effect/jose/Jws.verifyWithKeySet` (`key: PublicKey`).
pub fn JwsVerifyWithKeySetResult::key(
  self : JwsVerifyWithKeySetResult,
) -> PublicKey {
  ffi_get_jws_verify_with_key_set_result_key(self)
}

///|
/// - **Extension**: Generated opaque handle for `Jose`.
#external
pub type JwtClaims

///|
/// - **Extension**: Generated opaque handle for `Jose`.
#external
pub type JwtKey

///|
/// - **Extension**: Generated opaque handle for `Jose`.
#external
pub type JwtVerifyWithKeySetResult

///|
/// Read the `key` field of `JwtVerifyWithKeySetResult`.
///
/// - **Extension**: Generated data-record field getter for `effect/jose/Jwt.verifyWithKeySet` (`key: PublicKey`).
pub fn JwtVerifyWithKeySetResult::key(
  self : JwtVerifyWithKeySetResult,
) -> PublicKey {
  ffi_get_jwt_verify_with_key_set_result_key(self)
}

///|
/// - **Extension**: Generated opaque handle for `Jose`.
#external
pub type KeyPair

///|
/// - **Extension**: Generated opaque handle for `Jose`.
#external
pub type PrivateKey

///|
/// Read the `_tag` field of `PrivateKey`.
///
/// - **Upstream**: `effect/jose/Jwk.PrivateKey._tag`
/// - **TS Signature**: `_tag: "PrivateKey"`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/jose/Jwk#PrivateKey
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/jose/Jwk.ts#L224
pub fn PrivateKey::tag(self : PrivateKey) -> String {
  ffi_get_private_key_tag(self)
}

///|
/// Read the `algorithm` field of `PrivateKey`.
///
/// - **Upstream**: `effect/jose/Jwk.PrivateKey.algorithm`
/// - **TS Signature**: `algorithm: "ES256" | "ES384" | "ES512" | "EdDSA" | "PS256" | "PS384" | "PS512" | "RS256" | "RS384" | "RS512"`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/jose/Jwk#PrivateKey
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/jose/Jwk.ts#L225
pub fn PrivateKey::algorithm(self : PrivateKey) -> String {
  ffi_get_private_key_algorithm(self)
}

///|
/// Read the `kid` field of `PrivateKey`.
///
/// - **Upstream**: `effect/jose/Jwk.PrivateKey.kid`
/// - **TS Signature**: `kid?: string | undefined`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/jose/Jwk#PrivateKey
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/jose/Jwk.ts#L226
pub fn PrivateKey::kid(self : PrivateKey) -> String? {
  let _jo0 = ffi_get_private_key_kid(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `Jose`.
#external
pub type PublicKey

///|
/// Read the `_tag` field of `PublicKey`.
///
/// - **Upstream**: `effect/jose/Jwk.PublicKey._tag`
/// - **TS Signature**: `_tag: "PublicKey"`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/jose/Jwk#PublicKey
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/jose/Jwk.ts#L224
pub fn PublicKey::tag(self : PublicKey) -> String {
  ffi_get_public_key_tag(self)
}

///|
/// Read the `algorithm` field of `PublicKey`.
///
/// - **Upstream**: `effect/jose/Jwk.PublicKey.algorithm`
/// - **TS Signature**: `algorithm: "ES256" | "ES384" | "ES512" | "EdDSA" | "PS256" | "PS384" | "PS512" | "RS256" | "RS384" | "RS512"`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/jose/Jwk#PublicKey
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/jose/Jwk.ts#L225
pub fn PublicKey::algorithm(self : PublicKey) -> String {
  ffi_get_public_key_algorithm(self)
}

///|
/// Read the `kid` field of `PublicKey`.
///
/// - **Upstream**: `effect/jose/Jwk.PublicKey.kid`
/// - **TS Signature**: `kid?: string | undefined`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/jose/Jwk#PublicKey
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/jose/Jwk.ts#L226
pub fn PublicKey::kid(self : PublicKey) -> String? {
  let _jo0 = ffi_get_public_key_kid(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `Jose`.
#external
pub type RemoteOptions

///|
/// Construct a `RemoteOptions` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn RemoteOptions::from_json(json : Json) -> RemoteOptions {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Jose`.
#external
pub type SecretKey

///|
/// - **Extension**: Generated opaque handle for `Jose`.
#external
pub type Selection

///|
/// Construct a `Selection` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn Selection::from_json(json : Json) -> Selection {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Jose`.
#external
pub type ThumbprintInput

///|
/// - **Extension**: Generated opaque handle for `Jose`.
#external
pub type Unverified

///|
/// - **Extension**: Generated opaque handle for `Jose`.
#external
pub type Verified

///|
/// Read the `payload` field of `Verified`.
///
/// - **Upstream**: `effect/jose/Jws.Verified.payload`
/// - **TS Signature**: `payload: Uint8Array<ArrayBufferLike>`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/jose/Jws#Verified
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/jose/Jws.ts#L104
pub fn Verified::payload(self : Verified) -> Bytes {
  ffi_get_verified_payload(self)
}

///|
/// - **Extension**: Generated opaque handle for `Jose`.
#external
pub type VerifyWithKeySetOptions

///|
/// Construct a `VerifyWithKeySetOptions` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn VerifyWithKeySetOptions::from_json(
  json : Json,
) -> VerifyWithKeySetOptions {
  @ffi.ffi_json_to_js(json).cast()
}
