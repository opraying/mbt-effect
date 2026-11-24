// Generated auxiliary types and named string-union enums by scripts/gen-effect.mjs for Crypto. Do not edit.

///|
/// - **Extension**: Generated opaque handle for `Crypto`.
#external
pub type AeadOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `Crypto`.
#external
pub type Argon2id

///|
/// Read the `_tag` field of `Argon2id`.
///
/// - **Upstream**: `effect/crypto/Kdf.Argon2id._tag`
/// - **TS Signature**: `_tag: "Argon2id"`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/crypto/Kdf#Argon2id
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/crypto/Kdf.ts#L39
pub fn Argon2id::tag(self : Argon2id) -> String {
  ffi_get_argon2id_tag(self)
}

///|
/// Read the `name` field of `Argon2id`.
///
/// - **Upstream**: `effect/crypto/Kdf.Argon2id.name`
/// - **TS Signature**: `name: string`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/crypto/Kdf#Argon2id
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/crypto/Kdf.ts#L40
pub fn Argon2id::name(self : Argon2id) -> String {
  ffi_get_argon2id_name(self)
}

///|
/// Read the `memory` field of `Argon2id`.
///
/// - **Upstream**: `effect/crypto/Kdf.Argon2id.memory`
/// - **TS Signature**: `memory: number`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/crypto/Kdf#Argon2id
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/crypto/Kdf.ts#L73
pub fn Argon2id::memory(self : Argon2id) -> Int32 {
  @ffi.ffi_to_int32(ffi_get_argon2id_memory(self))
}

///|
/// Read the `passes` field of `Argon2id`.
///
/// - **Upstream**: `effect/crypto/Kdf.Argon2id.passes`
/// - **TS Signature**: `passes: number`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/crypto/Kdf#Argon2id
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/crypto/Kdf.ts#L74
pub fn Argon2id::passes(self : Argon2id) -> Int32 {
  @ffi.ffi_to_int32(ffi_get_argon2id_passes(self))
}

///|
/// Read the `parallelism` field of `Argon2id`.
///
/// - **Upstream**: `effect/crypto/Kdf.Argon2id.parallelism`
/// - **TS Signature**: `parallelism: number`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/crypto/Kdf#Argon2id
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/crypto/Kdf.ts#L75
pub fn Argon2id::parallelism(self : Argon2id) -> Int32 {
  @ffi.ffi_to_int32(ffi_get_argon2id_parallelism(self))
}

///|
/// - **Extension**: Generated opaque handle for `Crypto`.
#external
pub type CryptoHandle

///|
/// - **Extension**: Generated opaque handle for `Crypto`.
#external
pub type CryptoKey

///|
/// - **Extension**: Generated opaque handle for `Crypto`.
#external
pub type Hkdf

///|
/// Read the `_tag` field of `Hkdf`.
///
/// - **Upstream**: `effect/crypto/Kdf.Hkdf._tag`
/// - **TS Signature**: `_tag: "Hkdf"`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/crypto/Kdf#Hkdf
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/crypto/Kdf.ts#L39
pub fn Hkdf::tag(self : Hkdf) -> String {
  ffi_get_hkdf_tag(self)
}

///|
/// Read the `name` field of `Hkdf`.
///
/// - **Upstream**: `effect/crypto/Kdf.Hkdf.name`
/// - **TS Signature**: `name: string`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/crypto/Kdf#Hkdf
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/crypto/Kdf.ts#L40
pub fn Hkdf::name(self : Hkdf) -> String {
  ffi_get_hkdf_name(self)
}

///|
/// - **Extension**: Generated opaque handle for `Crypto`.
#external
pub type Key

///|
/// - **Extension**: Generated opaque handle for `Crypto`.
#external
pub type KeyPair

///|
/// - **Extension**: Generated opaque handle for `Crypto`.
#external
pub type MacOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `Crypto`.
#external
pub type PasswordHash

///|
/// Read the `salt` field of `PasswordHash`.
///
/// - **Upstream**: `effect/crypto/Password.PasswordHash.salt`
/// - **TS Signature**: `salt: Uint8Array<ArrayBufferLike>`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/crypto/Password#PasswordHash
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/crypto/Password.ts#L58
pub fn PasswordHash::salt(self : PasswordHash) -> Bytes {
  ffi_get_password_hash_salt(self)
}

///|
/// Read the `hash` field of `PasswordHash`.
///
/// - **Upstream**: `effect/crypto/Password.PasswordHash.hash`
/// - **TS Signature**: `hash: Uint8Array<ArrayBufferLike>`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/crypto/Password#PasswordHash
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/crypto/Password.ts#L59
pub fn PasswordHash::hash(self : PasswordHash) -> Bytes {
  ffi_get_password_hash_hash(self)
}

///|
/// - **Extension**: Generated opaque handle for `Crypto`.
#external
pub type Pbkdf2

///|
/// Read the `_tag` field of `Pbkdf2`.
///
/// - **Upstream**: `effect/crypto/Kdf.Pbkdf2._tag`
/// - **TS Signature**: `_tag: "Pbkdf2"`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/crypto/Kdf#Pbkdf2
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/crypto/Kdf.ts#L39
pub fn Pbkdf2::tag(self : Pbkdf2) -> String {
  ffi_get_pbkdf2_tag(self)
}

///|
/// Read the `name` field of `Pbkdf2`.
///
/// - **Upstream**: `effect/crypto/Kdf.Pbkdf2.name`
/// - **TS Signature**: `name: string`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/crypto/Kdf#Pbkdf2
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/crypto/Kdf.ts#L40
pub fn Pbkdf2::name(self : Pbkdf2) -> String {
  ffi_get_pbkdf2_name(self)
}

///|
/// Read the `iterations` field of `Pbkdf2`.
///
/// - **Upstream**: `effect/crypto/Kdf.Pbkdf2.iterations`
/// - **TS Signature**: `iterations: number`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/crypto/Kdf#Pbkdf2
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/crypto/Kdf.ts#L55
pub fn Pbkdf2::iterations(self : Pbkdf2) -> Int32 {
  @ffi.ffi_to_int32(ffi_get_pbkdf2_iterations(self))
}

///|
/// - **Extension**: Generated opaque handle for `Crypto`.
#external
pub type PrivateKey

///|
/// - **Extension**: Generated opaque handle for `Crypto`.
#external
pub type PublicKey

///|
/// - **Extension**: Generated opaque handle for `Crypto`.
#external
pub type RsaOaep

///|
/// Read the `_tag` field of `RsaOaep`.
///
/// - **Upstream**: `effect/crypto/KeyWrap.RsaOaep._tag`
/// - **TS Signature**: `_tag: "RsaOaep"`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/crypto/KeyWrap#RsaOaep
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/crypto/KeyWrap.ts#L65
pub fn RsaOaep::tag(self : RsaOaep) -> String {
  ffi_get_rsa_oaep_tag(self)
}

///|
/// Read the `name` field of `RsaOaep`.
///
/// - **Upstream**: `effect/crypto/KeyWrap.RsaOaep.name`
/// - **TS Signature**: `name: string`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/crypto/KeyWrap#RsaOaep
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/crypto/KeyWrap.ts#L66
pub fn RsaOaep::name(self : RsaOaep) -> String {
  ffi_get_rsa_oaep_name(self)
}

///|
/// Read the `modulusLength` field of `RsaOaep`.
///
/// - **Upstream**: `effect/crypto/KeyWrap.RsaOaep.modulusLength`
/// - **TS Signature**: `modulusLength: number`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/crypto/KeyWrap#RsaOaep
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/crypto/KeyWrap.ts#L87
pub fn RsaOaep::modulus_length(self : RsaOaep) -> Int32 {
  @ffi.ffi_to_int32(ffi_get_rsa_oaep_modulus_length(self))
}

///|
/// - **Extension**: Generated opaque handle for `Crypto`.
#external
pub type RsaPkcs1v15

///|
/// Read the `_tag` field of `RsaPkcs1v15`.
///
/// - **Upstream**: `effect/crypto/Signature.RsaPkcs1v15._tag`
/// - **TS Signature**: `_tag: "RsaPkcs1v15"`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/crypto/Signature#RsaPkcs1v15
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/crypto/Signature.ts#L73
pub fn RsaPkcs1v15::tag(self : RsaPkcs1v15) -> String {
  ffi_get_rsa_pkcs1v15_tag(self)
}

///|
/// Read the `name` field of `RsaPkcs1v15`.
///
/// - **Upstream**: `effect/crypto/Signature.RsaPkcs1v15.name`
/// - **TS Signature**: `name: string`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/crypto/Signature#RsaPkcs1v15
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/crypto/Signature.ts#L74
pub fn RsaPkcs1v15::name(self : RsaPkcs1v15) -> String {
  ffi_get_rsa_pkcs1v15_name(self)
}

///|
/// Read the `modulusLength` field of `RsaPkcs1v15`.
///
/// - **Upstream**: `effect/crypto/Signature.RsaPkcs1v15.modulusLength`
/// - **TS Signature**: `modulusLength: number`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/crypto/Signature#RsaPkcs1v15
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/crypto/Signature.ts#L107
pub fn RsaPkcs1v15::modulus_length(self : RsaPkcs1v15) -> Int32 {
  @ffi.ffi_to_int32(ffi_get_rsa_pkcs1v15_modulus_length(self))
}

///|
/// - **Extension**: Generated opaque handle for `Crypto`.
#external
pub type RsaPss

///|
/// Read the `_tag` field of `RsaPss`.
///
/// - **Upstream**: `effect/crypto/Signature.RsaPss._tag`
/// - **TS Signature**: `_tag: "RsaPss"`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/crypto/Signature#RsaPss
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/crypto/Signature.ts#L73
pub fn RsaPss::tag(self : RsaPss) -> String {
  ffi_get_rsa_pss_tag(self)
}

///|
/// Read the `name` field of `RsaPss`.
///
/// - **Upstream**: `effect/crypto/Signature.RsaPss.name`
/// - **TS Signature**: `name: string`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/crypto/Signature#RsaPss
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/crypto/Signature.ts#L74
pub fn RsaPss::name(self : RsaPss) -> String {
  ffi_get_rsa_pss_name(self)
}

///|
/// Read the `modulusLength` field of `RsaPss`.
///
/// - **Upstream**: `effect/crypto/Signature.RsaPss.modulusLength`
/// - **TS Signature**: `modulusLength: number`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/crypto/Signature#RsaPss
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/crypto/Signature.ts#L107
pub fn RsaPss::modulus_length(self : RsaPss) -> Int32 {
  @ffi.ffi_to_int32(ffi_get_rsa_pss_modulus_length(self))
}

///|
/// Read the `saltLength` field of `RsaPss`.
///
/// - **Upstream**: `effect/crypto/Signature.RsaPss.saltLength`
/// - **TS Signature**: `saltLength: number`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/crypto/Signature#RsaPss
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/crypto/Signature.ts#L108
pub fn RsaPss::salt_length(self : RsaPss) -> Int32 {
  @ffi.ffi_to_int32(ffi_get_rsa_pss_salt_length(self))
}

///|
/// - **Extension**: Generated opaque handle for `Crypto`.
#external
pub type SecretKey

///|
/// - **Extension**: Generated opaque handle for `Crypto`.
#external
pub type SecureRandomMakeOut

///|
/// - **Extension**: Generated opaque handle for `Crypto`.
#external
pub type UnwrapKey

///|
/// - **Extension**: Generated opaque handle for `Crypto`.
#external
pub type WrapKey
