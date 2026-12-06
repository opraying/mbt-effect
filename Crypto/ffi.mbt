///|
#module("effect/Layer")
extern "js" fn ffi_crypto_layer_provide_merge(
  layer : @ffi.Js,
  that : @ffi.Js,
) -> @ffi.Js = "provideMerge"

///|
#module("effect/Layer")
extern "js" fn ffi_crypto_layer_merge_all_4(
  a : @ffi.Js,
  b : @ffi.Js,
  c : @ffi.Js,
  d : @ffi.Js,
) -> @ffi.Js = "mergeAll"

///|
extern "js" fn ffi_crypto_import_web_layer_raw(
  provide_merge : (@ffi.Js, @ffi.Js) -> @ffi.Js,
  merge_all_4 : (@ffi.Js, @ffi.Js, @ffi.Js, @ffi.Js) -> @ffi.Js,
) -> @ffi.Js =
  #| (provideMerge, mergeAll4) => Promise.all([
  #|   import("effect/crypto/Digest"),
  #|   import("effect/crypto/Mac"),
  #|   import("effect/crypto/Aead"),
  #|   import("effect/crypto/Signature"),
  #|   import("effect/crypto/SecureRandom"),
  #| ]).then(([D, M, A, S, SR]) => provideMerge(
  #|   mergeAll4(D.layerWebCrypto, M.layerWebCrypto, A.layerWebCrypto, S.layerWebCrypto),
  #|   SR.layerWebCrypto,
  #| ))

///|
fn ffi_crypto_import_web_layer() -> @ffi.Js {
  ffi_crypto_import_web_layer_raw(
    fn(a, b) { ffi_crypto_layer_provide_merge(a, b) },
    fn(a, b, c, d) { ffi_crypto_layer_merge_all_4(a, b, c, d) },
  )
}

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
#module("effect/crypto/Kdf")
extern "js" fn ffi_kdf_hkdf(hash : @ffi.Js) -> @ffi.Js = "hkdf"

///|
#module("effect/crypto/Kdf")
extern "js" fn ffi_kdf_pbkdf2(options : @ffi.Js) -> @ffi.Js = "pbkdf2"

///|
extern "js" fn ffi_pbkdf2_opts(hash : @ffi.Js, iterations : Int32) -> @ffi.Js =
  #| (hash, iterations) => ({ hash, iterations })

///|
extern "js" fn ffi_kdf_derive(
  svc : @ffi.Js,
  algo : @ffi.Js,
  secret : Bytes,
  salt : Bytes,
  length : Int32,
  info : @ffi.Js,
) -> @ffi.Js =
  #| (svc, algo, secret, salt, length, info) => svc.derive(algo, secret, info === undefined ? { salt, length } : { salt, length, info })

///|
extern "js" fn ffi_signature_ed25519_algo() -> @ffi.Js =
  #| () => ({ _tag: "Ed25519", name: "ed25519" })

///|
extern "js" fn ffi_signature_ecdsa_p256_algo() -> @ffi.Js =
  #| () => ({ _tag: "Ecdsa", name: "ecdsaP256", namedCurve: "P-256", hash: { name: "SHA-256", outputLength: 32, implementation: undefined } })

///|
#module("effect/crypto/Signature")
extern "js" fn ffi_signature_rsa_pss(options : @ffi.Js) -> @ffi.Js = "rsaPss"

///|
extern "js" fn ffi_rsa_pss_opts(
  hash : @ffi.Js,
  modulus_length : Int32,
  salt_length : Int32?,
) -> @ffi.Js =
  #| (hash, modulusLength, saltLength) => saltLength === undefined ? { hash, modulusLength } : { hash, modulusLength, saltLength }

///|
#module("effect/crypto/Signature")
extern "js" fn ffi_signature_rsa_pkcs1v15(options : @ffi.Js) -> @ffi.Js = "rsaPkcs1v15"

///|
extern "js" fn ffi_rsa_modulus_opts(
  hash : @ffi.Js,
  modulus_length : Int32,
) -> @ffi.Js =
  #| (hash, modulusLength) => ({ hash, modulusLength })

///|
extern "js" fn ffi_signature_generate_key_pair(
  svc : @ffi.Js,
  algo : @ffi.Js,
) -> @ffi.Js =
  #| (svc, algo) => svc.generateKeyPair(algo)

///|
extern "js" fn ffi_signature_sign(
  svc : @ffi.Js,
  private_key : @ffi.Js,
  data : Bytes,
) -> @ffi.Js =
  #| (svc, privateKey, data) => svc.sign(privateKey, data)

///|
extern "js" fn ffi_signature_verify(
  svc : @ffi.Js,
  public_key : @ffi.Js,
  data : Bytes,
  signature : Bytes,
) -> @ffi.Js =
  #| (svc, publicKey, data, signature) => svc.verify(publicKey, signature, data)

///|
extern "js" fn ffi_key_pair_public(kp : @ffi.Js) -> @ffi.Js =
  #| (kp) => kp.publicKey

///|
extern "js" fn ffi_key_pair_private(kp : @ffi.Js) -> @ffi.Js =
  #| (kp) => kp.privateKey

///|
#module("effect/crypto/KeyWrap")
extern "js" fn ffi_key_wrap_rsa_oaep(options : @ffi.Js) -> @ffi.Js = "rsaOaep"

///|
extern "js" fn ffi_key_wrap_aes128_kw_algo() -> @ffi.Js =
  #| () => ({ _tag: "AesKw", name: "aes128Kw", keyLength: 16 })

///|
extern "js" fn ffi_key_wrap_aes256_kw_algo() -> @ffi.Js =
  #| () => ({ _tag: "AesKw", name: "aes256Kw", keyLength: 32 })

///|
extern "js" fn ffi_key_agreement_x25519_algo() -> @ffi.Js =
  #| () => ({ _tag: "X25519", name: "x25519" })

///|
extern "js" fn ffi_key_agreement_gen_kp(
  svc : @ffi.Js,
  algo : @ffi.Js,
) -> @ffi.Js =
  #| (svc, algo) => svc.generateKeyPair(algo)

///|
extern "js" fn ffi_key_agreement_derive_bits(
  svc : @ffi.Js,
  private_key : @ffi.Js,
  public_key : @ffi.Js,
) -> @ffi.Js =
  #| (svc, privateKey, publicKey) => svc.deriveSharedSecret(privateKey, publicKey)

///|
#module("effect/crypto/Password")
extern "js" fn ffi_password_layer(options : @ffi.Js) -> @ffi.Js = "layer"

///|
extern "js" fn ffi_password_layer_opts(
  algorithm : @ffi.Js,
  salt_length : Int32?,
  hash_length : Int32?,
) -> @ffi.Js =
  #| (algorithm, saltLength, hashLength) => {
  #|   const opts = { algorithm };
  #|   if (saltLength !== undefined) opts.saltLength = saltLength;
  #|   if (hashLength !== undefined) opts.hashLength = hashLength;
  #|   return opts;
  #| }

///|
extern "js" fn ffi_password_hash_str(svc : @ffi.Js, pwd : String) -> @ffi.Js =
  #| (svc, pwd) => svc.hash(pwd)

///|
extern "js" fn ffi_password_verify_str(
  svc : @ffi.Js,
  pwd : String,
  hash : String,
) -> @ffi.Js =
  #| (svc, pwd, hash) => svc.verify(pwd, hash)

///|
extern "js" fn ffi_password_needs_rehash_str(
  svc : @ffi.Js,
  hash : String,
) -> @ffi.Js =
  #| (svc, hash) => svc.needsRehash(hash)

///|
extern "js" fn ffi_sr_uuid_v4_bytes(svc : @ffi.Js) -> @ffi.Js =
  #| (svc) => svc.uuidV4({ format: "bytes" })

///|
extern "js" fn ffi_sr_uuid_v7_bytes(svc : @ffi.Js) -> @ffi.Js =
  #| (svc) => svc.uuidV7({ format: "bytes" })

///|
#module("effect/crypto/SecureRandom")
extern "js" fn ffi_curated_sr_uuid_v4_unsafe() -> String = "uuidV4Unsafe"

///|
#module("effect/crypto/SecureRandom")
extern "js" fn ffi_curated_sr_uuid_v7_unsafe() -> String = "uuidV7Unsafe"

///|
#module("effect/crypto/SecureRandom")
extern "js" fn ffi_curated_sr_uuid_v4_unsafe_opts(options : @ffi.Js) -> Bytes = "uuidV4Unsafe"

///|
#module("effect/crypto/SecureRandom")
extern "js" fn ffi_curated_sr_uuid_v7_unsafe_opts(options : @ffi.Js) -> Bytes = "uuidV7Unsafe"

///|
extern "js" fn ffi_sr_format_bytes_opts() -> @ffi.Js =
  #| () => ({ format: "bytes" })

///|
extern "js" fn ffi_kw_generate_key(svc : @ffi.Js, algo : @ffi.Js) -> @ffi.Js =
  #| (svc, algo) => svc.generateKey(algo)

///|
extern "js" fn ffi_kw_wrap(
  svc : @ffi.Js,
  wrap_key : @ffi.Js,
  key : @ffi.Js,
) -> @ffi.Js =
  #| (svc, wrapKey, key) => svc.wrap(wrapKey, key)

///|
extern "js" fn ffi_kw_unwrap(
  svc : @ffi.Js,
  unwrap_key : @ffi.Js,
  algo : @ffi.Js,
  wrapped : Bytes,
) -> @ffi.Js =
  #| (svc, unwrapKey, algo, wrapped) => svc.unwrap(unwrapKey, algo, wrapped)

///|
extern "js" fn ffi_signature_public_key_of(
  svc : @ffi.Js,
  private_key : @ffi.Js,
) -> @ffi.Js =
  #| (svc, privateKey) => svc.publicKeyOf(privateKey)

///|
extern "js" fn ffi_sr_int_between(
  svc : @ffi.Js,
  min : Int32,
  max : Int32,
  half_open : Bool,
) -> @ffi.Js =
  #| (svc, min, max, halfOpen) => svc.intBetween(min, max, { halfOpen })

///|
extern "js" fn ffi_sr_ulid(svc : @ffi.Js) -> @ffi.Js =
  #| (svc) => svc.ulid

///|
extern "js" fn ffi_sr_shuffle(
  svc : @ffi.Js,
  elements : FixedArray[@ffi.Js],
) -> @ffi.Js =
  #| (svc, elements) => svc.shuffle(elements)

///|
extern "js" fn ffi_crypto_const(
  mod_name : String,
  export_name : String,
) -> @ffi.Js =
  #| (modName, exportName) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   return req("effect/crypto/" + modName)[exportName];
  #| }

///|
extern "js" fn ffi_crypto_family_mod(
  mod_name : String,
  export_name : String,
) -> String =
  #| (modName, exportName) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   const fam = req("effect/crypto/" + modName)[exportName];
  #|   return (fam && typeof fam.module === "string") ? fam.module : modName;
  #| }

///|
#module("effect/crypto/Digest")
extern "js" fn ffi_digest_name_suffix(algo : @ffi.Js) -> String = "nameSuffix"

///|
extern "js" fn ffi_crypto_algo_name(algo : @ffi.Js) -> String =
  #| (a) => (a && typeof a.name === "string") ? a.name : ""
