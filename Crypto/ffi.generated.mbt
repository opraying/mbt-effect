// Generated FFI declarations by scripts/gen-effect.mjs for Crypto. Do not edit.

///|
#module("effect/crypto/Aead")
extern "js" fn ffi_aead_is_key(u : @ffi.Js) -> Bool = "isKey"

///|
#module("effect/crypto/Aead")
extern "js" fn ffi_aead_layer_web_crypto_with(options : @ffi.Js) -> @ffi.Js = "layerWebCryptoWith"

///|
extern "js" fn ffi_aead_layer_web_crypto() -> @ffi.Js =
  #| () => import("effect/crypto/Aead").then((m) => m.layerWebCrypto)

///|
#module("effect/crypto/Aead")
extern "js" fn ffi_aead_key(algorithm : @ffi.Js, bytes : Bytes) -> @ffi.Js = "key"

///|
#module("effect/crypto/Aead")
extern "js" fn ffi_aead_from_crypto_key(
  algorithm : @ffi.Js,
  crypto_key : CryptoKey,
) -> @ffi.Js = "fromCryptoKey"

///|
#module("effect/crypto/Aead")
extern "js" fn ffi_aead_to_bytes(key : Key) -> @ffi.Js = "toBytes"

///|
#module("effect/crypto/Kdf")
extern "js" fn ffi_kdf_hkdf(hash : String) -> Hkdf = "hkdf"

///|
extern "js" fn ffi_opts_kdf_options(
  hash : @ffi.Js,
  iterations : @ffi.Js,
) -> @ffi.Js =
  #| (hash, iterations) => {
  #|   const _o = {};
  #|   if (hash !== undefined) _o["hash"] = hash;
  #|   if (iterations !== undefined) _o["iterations"] = iterations;
  #|   return _o;
  #| }

///|
#module("effect/crypto/Kdf")
extern "js" fn ffi_kdf_pbkdf2(options : @ffi.Js) -> Pbkdf2 = "pbkdf2"

///|
extern "js" fn ffi_opts_kdf_options_2(
  memory : @ffi.Js,
  passes : @ffi.Js,
  parallelism : @ffi.Js,
) -> @ffi.Js =
  #| (memory, passes, parallelism) => {
  #|   const _o = {};
  #|   if (memory !== undefined) _o["memory"] = memory;
  #|   if (passes !== undefined) _o["passes"] = passes;
  #|   if (parallelism !== undefined) _o["parallelism"] = parallelism;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/crypto/Kdf")
extern "js" fn ffi_kdf_argon2id(options : @ffi.Js) -> Argon2id = "argon2id"

///|
extern "js" fn ffi_opts_kdf_options_3(
  salt : @ffi.Js,
  length : @ffi.Js,
  info : @ffi.Js,
) -> @ffi.Js =
  #| (salt, length, info) => {
  #|   const _o = {};
  #|   if (salt !== undefined) _o["salt"] = salt;
  #|   if (length !== undefined) _o["length"] = length;
  #|   if (info !== undefined) _o["info"] = info;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_svc_kdf_derive_(
  self_ : Kdf,
  algorithm : String,
  secret : Bytes,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, algorithm, secret, options) => self_.derive(algorithm, secret, options)

///|
extern "js" fn ffi_kdf_layer_web_crypto() -> @ffi.Js =
  #| () => import("effect/crypto/Kdf").then((m) => m.layerWebCrypto)

///|
#module("effect/crypto/KeyAgreement")
extern "js" fn ffi_key_agreement_is_private_key(u : @ffi.Js) -> Bool = "isPrivateKey"

///|
#module("effect/crypto/KeyAgreement")
extern "js" fn ffi_key_agreement_is_public_key(u : @ffi.Js) -> Bool = "isPublicKey"

///|
extern "js" fn ffi_svc_key_agreement_generate_key_pair(
  self_ : KeyAgreement,
  algorithm : @ffi.Js,
) -> @ffi.Js =
  #| (self_, algorithm) => self_.generateKeyPair(algorithm)

///|
extern "js" fn ffi_svc_key_agreement_derive_shared_secret(
  self_ : KeyAgreement,
  private_key : PrivateKey,
  public_key : PublicKey,
) -> @ffi.Js =
  #| (self_, privateKey, publicKey) => self_.deriveSharedSecret(privateKey, publicKey)

///|
extern "js" fn ffi_svc_key_agreement_public_key_of(
  self_ : KeyAgreement,
  private_key : PrivateKey,
) -> @ffi.Js =
  #| (self_, privateKey) => self_.publicKeyOf(privateKey)

///|
extern "js" fn ffi_key_agreement_layer_web_crypto() -> @ffi.Js =
  #| () => import("effect/crypto/KeyAgreement").then((m) => m.layerWebCrypto)

///|
#module("effect/crypto/KeyAgreement")
extern "js" fn ffi_key_agreement_private_key(
  algorithm : @ffi.Js,
  bytes : Bytes,
) -> @ffi.Js = "privateKey"

///|
#module("effect/crypto/KeyAgreement")
extern "js" fn ffi_key_agreement_public_key(
  algorithm : @ffi.Js,
  bytes : Bytes,
) -> @ffi.Js = "publicKey"

///|
#module("effect/crypto/KeyAgreement")
extern "js" fn ffi_key_agreement_private_key_from_crypto_key(
  algorithm : @ffi.Js,
  crypto_key : CryptoKey,
) -> @ffi.Js = "privateKeyFromCryptoKey"

///|
#module("effect/crypto/KeyAgreement")
extern "js" fn ffi_key_agreement_public_key_from_crypto_key(
  algorithm : @ffi.Js,
  crypto_key : CryptoKey,
) -> @ffi.Js = "publicKeyFromCryptoKey"

///|
#module("effect/crypto/KeyAgreement")
extern "js" fn ffi_key_agreement_to_bytes(key : PrivateKey) -> @ffi.Js = "toBytes"

///|
extern "js" fn ffi_opts_key_wrap_options(
  hash : @ffi.Js,
  modulus_length : @ffi.Js,
) -> @ffi.Js =
  #| (hash, modulusLength) => {
  #|   const _o = {};
  #|   if (hash !== undefined) _o["hash"] = hash;
  #|   if (modulusLength !== undefined) _o["modulusLength"] = modulusLength;
  #|   return _o;
  #| }

///|
#module("effect/crypto/KeyWrap")
extern "js" fn ffi_key_wrap_rsa_oaep(options : @ffi.Js) -> RsaOaep = "rsaOaep"

///|
#module("effect/crypto/KeyWrap")
extern "js" fn ffi_key_wrap_is_key(u : @ffi.Js) -> Bool = "isKey"

///|
#module("effect/crypto/KeyWrap")
extern "js" fn ffi_key_wrap_is_private_key(u : @ffi.Js) -> Bool = "isPrivateKey"

///|
#module("effect/crypto/KeyWrap")
extern "js" fn ffi_key_wrap_is_public_key(u : @ffi.Js) -> Bool = "isPublicKey"

///|
extern "js" fn ffi_svc_key_wrap_generate_key(
  self_ : KeyWrap,
  algorithm : @ffi.Js,
) -> @ffi.Js =
  #| (self_, algorithm) => self_.generateKey(algorithm)

///|
extern "js" fn ffi_svc_key_wrap_generate_key_pair(
  self_ : KeyWrap,
  algorithm : @ffi.Js,
) -> @ffi.Js =
  #| (self_, algorithm) => self_.generateKeyPair(algorithm)

///|
extern "js" fn ffi_svc_key_wrap_wrap(
  self_ : KeyWrap,
  wrap_key : WrapKey,
  key : Key,
) -> @ffi.Js =
  #| (self_, wrapKey, key) => self_.wrap(wrapKey, key)

///|
extern "js" fn ffi_svc_key_wrap_unwrap(
  self_ : KeyWrap,
  unwrap_key : UnwrapKey,
  algorithm : @ffi.Js,
  wrapped : Bytes,
) -> @ffi.Js =
  #| (self_, unwrapKey, algorithm, wrapped) => self_.unwrap(unwrapKey, algorithm, wrapped)

///|
extern "js" fn ffi_key_wrap_layer_web_crypto() -> @ffi.Js =
  #| () => import("effect/crypto/KeyWrap").then((m) => m.layerWebCrypto)

///|
#module("effect/crypto/KeyWrap")
extern "js" fn ffi_key_wrap_key(algorithm : @ffi.Js, bytes : Bytes) -> @ffi.Js = "key"

///|
#module("effect/crypto/KeyWrap")
extern "js" fn ffi_key_wrap_from_crypto_key(
  algorithm : @ffi.Js,
  crypto_key : CryptoKey,
) -> @ffi.Js = "fromCryptoKey"

///|
#module("effect/crypto/KeyWrap")
extern "js" fn ffi_key_wrap_private_key_from_crypto_key(
  algorithm : @ffi.Js,
  crypto_key : CryptoKey,
) -> @ffi.Js = "privateKeyFromCryptoKey"

///|
#module("effect/crypto/KeyWrap")
extern "js" fn ffi_key_wrap_public_key_from_crypto_key(
  algorithm : @ffi.Js,
  crypto_key : CryptoKey,
) -> @ffi.Js = "publicKeyFromCryptoKey"

///|
#module("effect/crypto/KeyWrap")
extern "js" fn ffi_key_wrap_to_bytes(key : Key) -> @ffi.Js = "toBytes"

///|
#module("effect/crypto/Mac")
extern "js" fn ffi_mac_is_key(u : @ffi.Js) -> Bool = "isKey"

///|
#module("effect/crypto/Mac")
extern "js" fn ffi_mac_layer_web_crypto_with(options : @ffi.Js) -> @ffi.Js = "layerWebCryptoWith"

///|
extern "js" fn ffi_mac_layer_web_crypto() -> @ffi.Js =
  #| () => import("effect/crypto/Mac").then((m) => m.layerWebCrypto)

///|
#module("effect/crypto/Mac")
extern "js" fn ffi_mac_key(algorithm : @ffi.Js, bytes : Bytes) -> @ffi.Js = "key"

///|
#module("effect/crypto/Mac")
extern "js" fn ffi_mac_from_crypto_key(
  algorithm : @ffi.Js,
  crypto_key : CryptoKey,
) -> @ffi.Js = "fromCryptoKey"

///|
#module("effect/crypto/Mac")
extern "js" fn ffi_mac_to_bytes(key : Key) -> @ffi.Js = "toBytes"

///|
#module("effect/crypto/Mac")
extern "js" fn ffi_mac_timing_safe_equal(a : Bytes, b : Bytes) -> Bool = "timingSafeEqual"

///|
#module("effect/crypto/Password")
extern "js" fn ffi_password_decode(phc : String) -> @ffi.Js = "decode"

///|
#module("effect/crypto/Password")
extern "js" fn ffi_password_encode(hash : PasswordHash) -> String = "encode"

///|
extern "js" fn ffi_svc_password_hash(
  self_ : Password,
  password : @ffi.Js,
) -> @ffi.Js =
  #| (self_, password) => self_.hash(password)

///|
extern "js" fn ffi_svc_password_verify(
  self_ : Password,
  password : @ffi.Js,
  hash : String,
) -> @ffi.Js =
  #| (self_, password, hash) => self_.verify(password, hash)

///|
extern "js" fn ffi_svc_password_needs_rehash(
  self_ : Password,
  hash : String,
) -> @ffi.Js =
  #| (self_, hash) => self_.needsRehash(hash)

///|
extern "js" fn ffi_opts_password_options(algorithm : @ffi.Js) -> @ffi.Js =
  #| (algorithm) => {
  #|   const _o = {};
  #|   if (algorithm !== undefined) _o["algorithm"] = algorithm;
  #|   return _o;
  #| }

///|
#module("effect/crypto/Password")
extern "js" fn ffi_password_layer(options : @ffi.Js) -> @ffi.Js = "layer"

///|
#module("effect/crypto/SecureRandom")
extern "js" fn ffi_secure_random_make(
  random_bytes : (@ffi.Js) -> @ffi.Js,
) -> SecureRandomMakeOut = "make"

///|
extern "js" fn ffi_secure_random_layer_web_crypto() -> @ffi.Js =
  #| () => import("effect/crypto/SecureRandom").then((m) => m.layerWebCrypto)

///|
#module("effect/crypto/SecureRandom")
extern "js" fn ffi_secure_random_random_bytes_unsafe(size : Int32) -> Bytes = "randomBytesUnsafe"

///|
extern "js" fn ffi_opts_secure_random_options(format : @ffi.Js) -> @ffi.Js =
  #| (format) => {
  #|   const _o = {};
  #|   if (format !== undefined) _o["format"] = format;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/crypto/SecureRandom")
extern "js" fn ffi_secure_random_uuid_v4_unsafe(options : @ffi.Js) -> String = "uuidV4Unsafe"

///|
#module("effect/crypto/SecureRandom")
extern "js" fn ffi_secure_random_uuid_v7_unsafe(options : @ffi.Js) -> String = "uuidV7Unsafe"

///|
#module("effect/crypto/SecureRandom")
extern "js" fn ffi_secure_random_ulid_unsafe() -> String = "ulidUnsafe"

///|
extern "js" fn ffi_opts_signature_options(
  hash : @ffi.Js,
  modulus_length : @ffi.Js,
  salt_length : @ffi.Js,
) -> @ffi.Js =
  #| (hash, modulusLength, saltLength) => {
  #|   const _o = {};
  #|   if (hash !== undefined) _o["hash"] = hash;
  #|   if (modulusLength !== undefined) _o["modulusLength"] = modulusLength;
  #|   if (saltLength !== undefined) _o["saltLength"] = saltLength;
  #|   return _o;
  #| }

///|
#module("effect/crypto/Signature")
extern "js" fn ffi_signature_rsa_pss(options : @ffi.Js) -> RsaPss = "rsaPss"

///|
#module("effect/crypto/Signature")
extern "js" fn ffi_signature_rsa_pkcs1v15(options : @ffi.Js) -> RsaPkcs1v15 = "rsaPkcs1v15"

///|
#module("effect/crypto/Signature")
extern "js" fn ffi_signature_is_private_key(u : @ffi.Js) -> Bool = "isPrivateKey"

///|
#module("effect/crypto/Signature")
extern "js" fn ffi_signature_is_public_key(u : @ffi.Js) -> Bool = "isPublicKey"

///|
extern "js" fn ffi_signature_layer_web_crypto() -> @ffi.Js =
  #| () => import("effect/crypto/Signature").then((m) => m.layerWebCrypto)

///|
#module("effect/crypto/Signature")
extern "js" fn ffi_signature_private_key(
  algorithm : @ffi.Js,
  bytes : Bytes,
) -> @ffi.Js = "privateKey"

///|
#module("effect/crypto/Signature")
extern "js" fn ffi_signature_public_key(
  algorithm : @ffi.Js,
  bytes : Bytes,
) -> @ffi.Js = "publicKey"

///|
#module("effect/crypto/Signature")
extern "js" fn ffi_signature_private_key_from_crypto_key(
  algorithm : @ffi.Js,
  crypto_key : CryptoKey,
) -> @ffi.Js = "privateKeyFromCryptoKey"

///|
#module("effect/crypto/Signature")
extern "js" fn ffi_signature_public_key_from_crypto_key(
  algorithm : @ffi.Js,
  crypto_key : CryptoKey,
) -> @ffi.Js = "publicKeyFromCryptoKey"

///|
#module("effect/crypto/Signature")
extern "js" fn ffi_signature_to_bytes(key : PrivateKey) -> @ffi.Js = "toBytes"

///|
#module("effect/crypto/WebCrypto")
extern "js" fn ffi_web_crypto_layer(crypto : CryptoHandle) -> @ffi.Js = "layer"

///|
extern "js" fn ffi_get_argon2id_tag(self_ : Argon2id) -> String =
  #| (self_) => self_._tag

///|
extern "js" fn ffi_get_argon2id_name(self_ : Argon2id) -> String =
  #| (self_) => self_.name

///|
extern "js" fn ffi_get_argon2id_memory(self_ : Argon2id) -> @ffi.Js =
  #| (self_) => self_.memory

///|
extern "js" fn ffi_get_argon2id_passes(self_ : Argon2id) -> @ffi.Js =
  #| (self_) => self_.passes

///|
extern "js" fn ffi_get_argon2id_parallelism(self_ : Argon2id) -> @ffi.Js =
  #| (self_) => self_.parallelism

///|
extern "js" fn ffi_get_hkdf_tag(self_ : Hkdf) -> String =
  #| (self_) => self_._tag

///|
extern "js" fn ffi_get_hkdf_name(self_ : Hkdf) -> String =
  #| (self_) => self_.name

///|
extern "js" fn ffi_get_password_hash_salt(self_ : PasswordHash) -> Bytes =
  #| (self_) => self_.salt

///|
extern "js" fn ffi_get_password_hash_hash(self_ : PasswordHash) -> Bytes =
  #| (self_) => self_.hash

///|
extern "js" fn ffi_get_pbkdf2_tag(self_ : Pbkdf2) -> String =
  #| (self_) => self_._tag

///|
extern "js" fn ffi_get_pbkdf2_name(self_ : Pbkdf2) -> String =
  #| (self_) => self_.name

///|
extern "js" fn ffi_get_pbkdf2_iterations(self_ : Pbkdf2) -> @ffi.Js =
  #| (self_) => self_.iterations

///|
extern "js" fn ffi_get_rsa_oaep_tag(self_ : RsaOaep) -> String =
  #| (self_) => self_._tag

///|
extern "js" fn ffi_get_rsa_oaep_name(self_ : RsaOaep) -> String =
  #| (self_) => self_.name

///|
extern "js" fn ffi_get_rsa_oaep_modulus_length(self_ : RsaOaep) -> @ffi.Js =
  #| (self_) => self_.modulusLength

///|
extern "js" fn ffi_get_rsa_pkcs1v15_tag(self_ : RsaPkcs1v15) -> String =
  #| (self_) => self_._tag

///|
extern "js" fn ffi_get_rsa_pkcs1v15_name(self_ : RsaPkcs1v15) -> String =
  #| (self_) => self_.name

///|
extern "js" fn ffi_get_rsa_pkcs1v15_modulus_length(
  self_ : RsaPkcs1v15,
) -> @ffi.Js =
  #| (self_) => self_.modulusLength

///|
extern "js" fn ffi_get_rsa_pss_tag(self_ : RsaPss) -> String =
  #| (self_) => self_._tag

///|
extern "js" fn ffi_get_rsa_pss_name(self_ : RsaPss) -> String =
  #| (self_) => self_.name

///|
extern "js" fn ffi_get_rsa_pss_modulus_length(self_ : RsaPss) -> @ffi.Js =
  #| (self_) => self_.modulusLength

///|
extern "js" fn ffi_get_rsa_pss_salt_length(self_ : RsaPss) -> @ffi.Js =
  #| (self_) => self_.saltLength
