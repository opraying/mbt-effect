// Generated FFI declarations by scripts/gen-effect.mjs for Crypto. Do not edit.

///|
#module("effect/crypto/Aead")
extern "js" fn ffi_aead_is_key(u : @ffi.Js) -> @ffi.Js = "isKey"

///|
#module("effect/crypto/Aead")
extern "js" fn ffi_aead_layer_web_crypto_with(options : @ffi.Js) -> @ffi.Js = "layerWebCryptoWith"

///|
extern "js" fn ffi_aead_layer_web_crypto() -> @ffi.Js =
  #| () => import("effect/crypto/Aead").then((m) => m.layerWebCrypto)

///|
#module("effect/crypto/Aead")
extern "js" fn ffi_aead_key(algorithm : @ffi.Js, bytes : @ffi.Js) -> @ffi.Js = "key"

///|
#module("effect/crypto/Aead")
extern "js" fn ffi_aead_from_crypto_key(
  algorithm : @ffi.Js,
  crypto_key : @ffi.Js,
) -> @ffi.Js = "fromCryptoKey"

///|
#module("effect/crypto/Aead")
extern "js" fn ffi_aead_to_bytes(key : @ffi.Js) -> @ffi.Js = "toBytes"

///|
#module("effect/crypto/Kdf")
extern "js" fn ffi_kdf_hkdf(hash : @ffi.Js) -> @ffi.Js = "hkdf"

///|
#module("effect/crypto/Kdf")
extern "js" fn ffi_kdf_pbkdf2(options : @ffi.Js) -> @ffi.Js = "pbkdf2"

///|
#module("effect/crypto/Kdf")
extern "js" fn ffi_kdf_argon2id(options : @ffi.Js) -> @ffi.Js = "argon2id"

///|
extern "js" fn ffi_svc_kdf_derive_(
  self_ : @ffi.Js,
  algorithm : @ffi.Js,
  secret : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, algorithm, secret, options) => self_.derive(algorithm, secret, options)

///|
extern "js" fn ffi_kdf_layer_web_crypto() -> @ffi.Js =
  #| () => import("effect/crypto/Kdf").then((m) => m.layerWebCrypto)

///|
#module("effect/crypto/KeyAgreement")
extern "js" fn ffi_key_agreement_is_private_key(u : @ffi.Js) -> @ffi.Js = "isPrivateKey"

///|
#module("effect/crypto/KeyAgreement")
extern "js" fn ffi_key_agreement_is_public_key(u : @ffi.Js) -> @ffi.Js = "isPublicKey"

///|
extern "js" fn ffi_svc_key_agreement_generate_key_pair(
  self_ : @ffi.Js,
  algorithm : @ffi.Js,
) -> @ffi.Js =
  #| (self_, algorithm) => self_.generateKeyPair(algorithm)

///|
extern "js" fn ffi_svc_key_agreement_derive_shared_secret(
  self_ : @ffi.Js,
  private_key : @ffi.Js,
  public_key : @ffi.Js,
) -> @ffi.Js =
  #| (self_, privateKey, publicKey) => self_.deriveSharedSecret(privateKey, publicKey)

///|
extern "js" fn ffi_svc_key_agreement_public_key_of(
  self_ : @ffi.Js,
  private_key : @ffi.Js,
) -> @ffi.Js =
  #| (self_, privateKey) => self_.publicKeyOf(privateKey)

///|
extern "js" fn ffi_key_agreement_layer_web_crypto() -> @ffi.Js =
  #| () => import("effect/crypto/KeyAgreement").then((m) => m.layerWebCrypto)

///|
#module("effect/crypto/KeyAgreement")
extern "js" fn ffi_key_agreement_private_key(
  algorithm : @ffi.Js,
  bytes : @ffi.Js,
) -> @ffi.Js = "privateKey"

///|
#module("effect/crypto/KeyAgreement")
extern "js" fn ffi_key_agreement_public_key(
  algorithm : @ffi.Js,
  bytes : @ffi.Js,
) -> @ffi.Js = "publicKey"

///|
#module("effect/crypto/KeyAgreement")
extern "js" fn ffi_key_agreement_private_key_from_crypto_key(
  algorithm : @ffi.Js,
  crypto_key : @ffi.Js,
) -> @ffi.Js = "privateKeyFromCryptoKey"

///|
#module("effect/crypto/KeyAgreement")
extern "js" fn ffi_key_agreement_public_key_from_crypto_key(
  algorithm : @ffi.Js,
  crypto_key : @ffi.Js,
) -> @ffi.Js = "publicKeyFromCryptoKey"

///|
#module("effect/crypto/KeyAgreement")
extern "js" fn ffi_key_agreement_to_bytes(key : @ffi.Js) -> @ffi.Js = "toBytes"

///|
#module("effect/crypto/KeyWrap")
extern "js" fn ffi_key_wrap_rsa_oaep(options : @ffi.Js) -> @ffi.Js = "rsaOaep"

///|
#module("effect/crypto/KeyWrap")
extern "js" fn ffi_key_wrap_is_key(u : @ffi.Js) -> @ffi.Js = "isKey"

///|
#module("effect/crypto/KeyWrap")
extern "js" fn ffi_key_wrap_is_private_key(u : @ffi.Js) -> @ffi.Js = "isPrivateKey"

///|
#module("effect/crypto/KeyWrap")
extern "js" fn ffi_key_wrap_is_public_key(u : @ffi.Js) -> @ffi.Js = "isPublicKey"

///|
extern "js" fn ffi_svc_key_wrap_generate_key(
  self_ : @ffi.Js,
  algorithm : @ffi.Js,
) -> @ffi.Js =
  #| (self_, algorithm) => self_.generateKey(algorithm)

///|
extern "js" fn ffi_svc_key_wrap_generate_key_pair(
  self_ : @ffi.Js,
  algorithm : @ffi.Js,
) -> @ffi.Js =
  #| (self_, algorithm) => self_.generateKeyPair(algorithm)

///|
extern "js" fn ffi_svc_key_wrap_wrap(
  self_ : @ffi.Js,
  wrap_key : @ffi.Js,
  key : @ffi.Js,
) -> @ffi.Js =
  #| (self_, wrapKey, key) => self_.wrap(wrapKey, key)

///|
extern "js" fn ffi_svc_key_wrap_unwrap(
  self_ : @ffi.Js,
  unwrap_key : @ffi.Js,
  algorithm : @ffi.Js,
  wrapped : @ffi.Js,
) -> @ffi.Js =
  #| (self_, unwrapKey, algorithm, wrapped) => self_.unwrap(unwrapKey, algorithm, wrapped)

///|
extern "js" fn ffi_key_wrap_layer_web_crypto() -> @ffi.Js =
  #| () => import("effect/crypto/KeyWrap").then((m) => m.layerWebCrypto)

///|
#module("effect/crypto/KeyWrap")
extern "js" fn ffi_key_wrap_key(
  algorithm : @ffi.Js,
  bytes : @ffi.Js,
) -> @ffi.Js = "key"

///|
#module("effect/crypto/KeyWrap")
extern "js" fn ffi_key_wrap_from_crypto_key(
  algorithm : @ffi.Js,
  crypto_key : @ffi.Js,
) -> @ffi.Js = "fromCryptoKey"

///|
#module("effect/crypto/KeyWrap")
extern "js" fn ffi_key_wrap_private_key_from_crypto_key(
  algorithm : @ffi.Js,
  crypto_key : @ffi.Js,
) -> @ffi.Js = "privateKeyFromCryptoKey"

///|
#module("effect/crypto/KeyWrap")
extern "js" fn ffi_key_wrap_public_key_from_crypto_key(
  algorithm : @ffi.Js,
  crypto_key : @ffi.Js,
) -> @ffi.Js = "publicKeyFromCryptoKey"

///|
#module("effect/crypto/KeyWrap")
extern "js" fn ffi_key_wrap_to_bytes(key : @ffi.Js) -> @ffi.Js = "toBytes"

///|
#module("effect/crypto/Mac")
extern "js" fn ffi_mac_is_key(u : @ffi.Js) -> @ffi.Js = "isKey"

///|
#module("effect/crypto/Mac")
extern "js" fn ffi_mac_layer_web_crypto_with(options : @ffi.Js) -> @ffi.Js = "layerWebCryptoWith"

///|
extern "js" fn ffi_mac_layer_web_crypto() -> @ffi.Js =
  #| () => import("effect/crypto/Mac").then((m) => m.layerWebCrypto)

///|
#module("effect/crypto/Mac")
extern "js" fn ffi_mac_key(algorithm : @ffi.Js, bytes : @ffi.Js) -> @ffi.Js = "key"

///|
#module("effect/crypto/Mac")
extern "js" fn ffi_mac_from_crypto_key(
  algorithm : @ffi.Js,
  crypto_key : @ffi.Js,
) -> @ffi.Js = "fromCryptoKey"

///|
#module("effect/crypto/Mac")
extern "js" fn ffi_mac_to_bytes(key : @ffi.Js) -> @ffi.Js = "toBytes"

///|
#module("effect/crypto/Mac")
extern "js" fn ffi_mac_timing_safe_equal(a : @ffi.Js, b : @ffi.Js) -> @ffi.Js = "timingSafeEqual"

///|
#module("effect/crypto/Password")
extern "js" fn ffi_password_decode(phc : @ffi.Js) -> @ffi.Js = "decode"

///|
#module("effect/crypto/Password")
extern "js" fn ffi_password_encode(hash : @ffi.Js) -> @ffi.Js = "encode"

///|
extern "js" fn ffi_svc_password_hash(
  self_ : @ffi.Js,
  password : @ffi.Js,
) -> @ffi.Js =
  #| (self_, password) => self_.hash(password)

///|
extern "js" fn ffi_svc_password_verify(
  self_ : @ffi.Js,
  password : @ffi.Js,
  hash : @ffi.Js,
) -> @ffi.Js =
  #| (self_, password, hash) => self_.verify(password, hash)

///|
extern "js" fn ffi_svc_password_needs_rehash(
  self_ : @ffi.Js,
  hash : @ffi.Js,
) -> @ffi.Js =
  #| (self_, hash) => self_.needsRehash(hash)

///|
#module("effect/crypto/Password")
extern "js" fn ffi_password_layer(options : @ffi.Js) -> @ffi.Js = "layer"

///|
#module("effect/crypto/SecureRandom")
extern "js" fn ffi_secure_random_make(random_bytes : @ffi.Js) -> @ffi.Js = "make"

///|
extern "js" fn ffi_secure_random_layer_web_crypto() -> @ffi.Js =
  #| () => import("effect/crypto/SecureRandom").then((m) => m.layerWebCrypto)

///|
#module("effect/crypto/SecureRandom")
extern "js" fn ffi_secure_random_random_bytes_unsafe(size : @ffi.Js) -> @ffi.Js = "randomBytesUnsafe"

///|
#module("effect/crypto/SecureRandom")
extern "js" fn ffi_secure_random_uuid_v4_unsafe(options : @ffi.Js) -> @ffi.Js = "uuidV4Unsafe"

///|
#module("effect/crypto/SecureRandom")
extern "js" fn ffi_secure_random_uuid_v7_unsafe(options : @ffi.Js) -> @ffi.Js = "uuidV7Unsafe"

///|
#module("effect/crypto/SecureRandom")
extern "js" fn ffi_secure_random_ulid_unsafe() -> @ffi.Js = "ulidUnsafe"

///|
#module("effect/crypto/Signature")
extern "js" fn ffi_signature_rsa_pss(options : @ffi.Js) -> @ffi.Js = "rsaPss"

///|
#module("effect/crypto/Signature")
extern "js" fn ffi_signature_rsa_pkcs1v15(options : @ffi.Js) -> @ffi.Js = "rsaPkcs1v15"

///|
#module("effect/crypto/Signature")
extern "js" fn ffi_signature_is_private_key(u : @ffi.Js) -> @ffi.Js = "isPrivateKey"

///|
#module("effect/crypto/Signature")
extern "js" fn ffi_signature_is_public_key(u : @ffi.Js) -> @ffi.Js = "isPublicKey"

///|
extern "js" fn ffi_signature_layer_web_crypto() -> @ffi.Js =
  #| () => import("effect/crypto/Signature").then((m) => m.layerWebCrypto)

///|
#module("effect/crypto/Signature")
extern "js" fn ffi_signature_private_key(
  algorithm : @ffi.Js,
  bytes : @ffi.Js,
) -> @ffi.Js = "privateKey"

///|
#module("effect/crypto/Signature")
extern "js" fn ffi_signature_public_key(
  algorithm : @ffi.Js,
  bytes : @ffi.Js,
) -> @ffi.Js = "publicKey"

///|
#module("effect/crypto/Signature")
extern "js" fn ffi_signature_private_key_from_crypto_key(
  algorithm : @ffi.Js,
  crypto_key : @ffi.Js,
) -> @ffi.Js = "privateKeyFromCryptoKey"

///|
#module("effect/crypto/Signature")
extern "js" fn ffi_signature_public_key_from_crypto_key(
  algorithm : @ffi.Js,
  crypto_key : @ffi.Js,
) -> @ffi.Js = "publicKeyFromCryptoKey"

///|
#module("effect/crypto/Signature")
extern "js" fn ffi_signature_to_bytes(key : @ffi.Js) -> @ffi.Js = "toBytes"

///|
extern "js" fn ffi_svc_web_crypto_get_random_values(
  self_ : @ffi.Js,
  array : @ffi.Js,
) -> @ffi.Js =
  #| (self_, array) => self_.getRandomValues(array)

///|
extern "js" fn ffi_svc_web_crypto_random_uuid(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.randomUUID()

///|
#module("effect/crypto/WebCrypto")
extern "js" fn ffi_web_crypto_layer(crypto : @ffi.Js) -> @ffi.Js = "layer"
