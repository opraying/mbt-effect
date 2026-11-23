///|
extern "js" fn ffi_crypto_import_web_layer() -> @ffi.Js =
  #| () => Promise.all([
  #|   import("effect/Layer"),
  #|   import("effect/crypto/Digest"),
  #|   import("effect/crypto/Mac"),
  #|   import("effect/crypto/Aead"),
  #|   import("effect/crypto/Signature"),
  #|   import("effect/crypto/SecureRandom"),
  #| ]).then(([L, D, M, A, S, SR]) => L.provideMerge(
  #|   L.mergeAll(D.layerWebCrypto, M.layerWebCrypto, A.layerWebCrypto, S.layerWebCrypto),
  #|   SR.layerWebCrypto,
  #| ))

///|
extern "js" fn ffi_digest_algo(name : String, output_length : Int32) -> @ffi.Js =
  #| (name, outputLength) => ({ name, outputLength, implementation: undefined })

///|
extern "js" fn ffi_digest_bytes(
  svc : @ffi.Js,
  algo : @ffi.Js,
  data : Bytes,
) -> @ffi.Js =
  #| (svc, algo, data) => svc.digest(algo, data)

///|
extern "js" fn ffi_digest_hex(
  svc : @ffi.Js,
  algo : @ffi.Js,
  data : Bytes,
) -> @ffi.Js =
  #| (svc, algo, data) => svc.digestHex(algo, data)

///|
extern "js" fn ffi_random_bytes(svc : @ffi.Js, length : Int32) -> @ffi.Js =
  #| (svc, length) => svc.randomBytes(length)

///|
extern "js" fn ffi_hmac_sha256_algo() -> @ffi.Js =
  #| () => ({ name: "hmacSha256", hash: { name: "SHA-256", outputLength: 32, implementation: undefined } })

///|
extern "js" fn ffi_mac_generate_key(svc : @ffi.Js, algo : @ffi.Js) -> @ffi.Js =
  #| (svc, algo) => svc.generateKey(algo)

///|
extern "js" fn ffi_mac_sign(
  svc : @ffi.Js,
  key : @ffi.Js,
  data : Bytes,
) -> @ffi.Js =
  #| (svc, key, data) => svc.sign(key, data)

///|
extern "js" fn ffi_mac_verify(
  svc : @ffi.Js,
  key : @ffi.Js,
  data : Bytes,
  tag : Bytes,
) -> @ffi.Js =
  #| (svc, key, data, tag) => svc.verify(key, tag, data)

///|
extern "js" fn ffi_aes256_gcm_algo() -> @ffi.Js =
  #| () => ({ name: "aes256Gcm", keyLength: 32, nonceLength: 12, implementation: undefined })

///|
extern "js" fn ffi_aead_generate_key(svc : @ffi.Js, algo : @ffi.Js) -> @ffi.Js =
  #| (svc, algo) => svc.generateKey(algo)

///|
extern "js" fn ffi_aead_encrypt(
  svc : @ffi.Js,
  key : @ffi.Js,
  plaintext : Bytes,
  nonce : Bytes,
  aad : @ffi.Js,
) -> @ffi.Js =
  #| (svc, key, plaintext, nonce, aad) => svc.encrypt(key, plaintext, aad === undefined ? { nonce } : { nonce, aad })

///|
extern "js" fn ffi_aead_decrypt(
  svc : @ffi.Js,
  key : @ffi.Js,
  ciphertext : Bytes,
  nonce : Bytes,
  aad : @ffi.Js,
) -> @ffi.Js =
  #| (svc, key, ciphertext, nonce, aad) => svc.decrypt(key, ciphertext, aad === undefined ? { nonce } : { nonce, aad })

///|
#module("effect/jose/Jwk")
extern "js" fn ffi_jwk_generate_secret(alg : String) -> @ffi.Js = "generateSecret"

///|
#module("effect/jose/Jwk")
extern "js" fn ffi_jwk_import_secret(
  redacted_jwk : @ffi.Js,
  alg : String,
) -> @ffi.Js = "importSecret"

///|
extern "js" fn ffi_oct_jwk(b64url_k : String) -> @ffi.Js =
  #| (k) => ({ kty: "oct", k })

///|
#module("effect/jose/Jwt")
extern "js" fn ffi_jwt_sign(
  schema : @ffi.Js,
  claims : @ffi.Js,
  key : @ffi.Js,
) -> @ffi.Js = "sign"

///|
#module("effect/jose/Jwt")
extern "js" fn ffi_jwt_verify(
  schema : @ffi.Js,
  token : String,
  key : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "verify"

///|
extern "js" fn ffi_jwt_verify_opts(
  issuer : String?,
  subject : String?,
) -> @ffi.Js =
  #| (issuer, subject) => ({ ...(issuer !== undefined ? { issuer } : {}), ...(subject !== undefined ? { subject } : {}) })
