// Generated auxiliary types and named string-union enums by scripts/gen-effect.mjs for Jose. Do not edit.

///|
/// - **Extension**: Generated opaque handle for `Jose`.
#external
pub type Decrypted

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
/// - **Extension**: Generated opaque handle for `Jose`.
#external
pub type KeyPair

///|
/// - **Extension**: Generated opaque handle for `Jose`.
#external
pub type PrivateKey

///|
/// - **Extension**: Generated opaque handle for `Jose`.
#external
pub type PublicKey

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
