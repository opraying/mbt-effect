///|
pub(all) suberror CryptoError {
  CryptoError(message~ : String)
}

///|
pub impl Show for CryptoError with fn output(self, logger) {
  let CryptoError(message~) = self
  logger.write_string(message)
}

///|
pub extend CryptoError with Show::{to_string, output}

///|
/// - **Extension**: MoonBit `suberror` / standard trait accessor helper.
pub fn CryptoError::message(self : CryptoError) -> String {
  let CryptoError(message~) = self
  message
}

///|
let sample_crypto_error : CryptoError = CryptoError(message="")

///|
fn decode_crypto_error_val(e : @ffi.Js) -> CryptoError {
  if @ffi.ffi_same_proto(e, @ffi.js(sample_crypto_error)) {
    e.cast()
  } else {
    CryptoError(message=@ffi.ffi_error_message(e))
  }
}

///|
/// Full-fidelity decoder from a raw upstream `CryptoError` into MoonBit
/// `CryptoError`.
///
/// - **Extension**: MoonBit `suberror` raw error decoder in `opraying/effect/Crypto`.
pub fn CryptoError::from_raw(raw : @Effect.RawError) -> CryptoError {
  decode_crypto_error_val(@ffi.js(raw))
}

///|
fn decode_crypto_error(e : @ffi.Js) -> @ffi.Js {
  if @ffi.ffi_same_proto(e, @ffi.js(sample_crypto_error)) {
    e
  } else {
    @ffi.js(decode_crypto_error_val(e))
  }
}

// ---- Services & Unified WebCrypto Layer -----------------------------------------

///|
#external
pub type Digest

///|
pub impl @Effect.ServiceTag for Digest with fn service_id() {
  "effect/crypto/Digest"
}

///|
pub extend Digest with @Effect.ServiceTag::{service_id}

///|
pub(open) trait HasDigest {
  fn digest_cap(Self) -> @Effect.Provided[Digest]
}

///|
pub impl HasDigest for @Effect.Provided[Digest] with fn digest_cap(self) {
  self
}

///|
#external
pub type Mac

///|
pub impl @Effect.ServiceTag for Mac with fn service_id() {
  "effect/crypto/Mac"
}

///|
pub extend Mac with @Effect.ServiceTag::{service_id}

///|
pub(open) trait HasMac {
  fn mac_cap(Self) -> @Effect.Provided[Mac]
}

///|
pub impl HasMac for @Effect.Provided[Mac] with fn mac_cap(self) {
  self
}

///|
#external
pub type Aead

///|
pub impl @Effect.ServiceTag for Aead with fn service_id() {
  "effect/crypto/Aead"
}

///|
pub extend Aead with @Effect.ServiceTag::{service_id}

///|
pub(open) trait HasAead {
  fn aead_cap(Self) -> @Effect.Provided[Aead]
}

///|
pub impl HasAead for @Effect.Provided[Aead] with fn aead_cap(self) {
  self
}

///|
#external
pub type Signature

///|
pub impl @Effect.ServiceTag for Signature with fn service_id() {
  "effect/crypto/Signature"
}

///|
pub extend Signature with @Effect.ServiceTag::{service_id}

///|
pub(open) trait HasSignature {
  fn signature_cap(Self) -> @Effect.Provided[Signature]
}

///|
pub impl HasSignature for @Effect.Provided[Signature] with fn signature_cap(
  self,
) {
  self
}

///|
#external
pub type SecureRandom

///|
pub impl @Effect.ServiceTag for SecureRandom with fn service_id() {
  "effect/crypto/SecureRandom"
}

///|
pub extend SecureRandom with @Effect.ServiceTag::{service_id}

///|
pub(open) trait HasSecureRandom {
  fn secure_random_cap(Self) -> @Effect.Provided[SecureRandom]
}

///|
pub impl HasSecureRandom for @Effect.Provided[SecureRandom] with fn secure_random_cap(
  self,
) {
  self
}

///|
/// Full bundle of WebCrypto-backed `effect/crypto` services.
#warnings("-struct_never_constructed")
pub struct CryptoServices {
  digest : @Effect.Provided[Digest]
  mac : @Effect.Provided[Mac]
  aead : @Effect.Provided[Aead]
  signature : @Effect.Provided[Signature]
  secure_random : @Effect.Provided[SecureRandom]
}

///|
pub impl HasDigest for CryptoServices with fn digest_cap(self) {
  self.digest
}

///|
pub extend CryptoServices with HasDigest::{digest_cap}

///|
pub impl HasMac for CryptoServices with fn mac_cap(self) {
  self.mac
}

///|
pub extend CryptoServices with HasMac::{mac_cap}

///|
pub impl HasAead for CryptoServices with fn aead_cap(self) {
  self.aead
}

///|
pub extend CryptoServices with HasAead::{aead_cap}

///|
pub impl HasSignature for CryptoServices with fn signature_cap(self) {
  self.signature
}

///|
pub extend CryptoServices with HasSignature::{signature_cap}

///|
pub impl HasSecureRandom for CryptoServices with fn secure_random_cap(self) {
  self.secure_random
}

///|
pub extend CryptoServices with HasSecureRandom::{secure_random_cap}

///|
/// Unified WebCrypto layer providing `Digest`, `Mac`, `Aead`, `Signature`,
/// and `SecureRandom`.
///
/// - **Upstream**: `effect/crypto/Digest.layerWebCrypto`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/crypto/Digest#layerWebCrypto
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/crypto/Digest.ts#L159
pub fn[E, RIn] web_crypto_layer_async() -> @Effect.Layer[CryptoServices, E, RIn] {
  @Effect.Layer::unsafe_from_promise(ffi_crypto_import_web_layer)
}

// ---- Digest & SecureRandom ------------------------------------------------------

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Crypto`.
pub fn[R : HasDigest] sha256_bytes(
  data : Bytes,
) -> @Effect.Effect[Bytes, CryptoError, R] {
  @Effect.gen(g => {
    let svc = @Effect.service(HasDigest::digest_cap).bind(g)
    @Effect.unsafe_from_js(
      @ffi.ffi_map_error(
        ffi_digest_bytes(@ffi.js(svc), ffi_digest_algo("SHA-256", 32), data),
        decode_crypto_error,
      ),
    ).bind(g)
  })
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Crypto`.
pub fn[R : HasDigest] sha256_hex(
  data : Bytes,
) -> @Effect.Effect[String, CryptoError, R] {
  @Effect.gen(g => {
    let svc = @Effect.service(HasDigest::digest_cap).bind(g)
    @Effect.unsafe_from_js(
      @ffi.ffi_map_error(
        ffi_digest_hex(@ffi.js(svc), ffi_digest_algo("SHA-256", 32), data),
        decode_crypto_error,
      ),
    ).bind(g)
  })
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Crypto`.
pub fn[R : HasDigest] sha512_hex(
  data : Bytes,
) -> @Effect.Effect[String, CryptoError, R] {
  @Effect.gen(g => {
    let svc = @Effect.service(HasDigest::digest_cap).bind(g)
    @Effect.unsafe_from_js(
      @ffi.ffi_map_error(
        ffi_digest_hex(@ffi.js(svc), ffi_digest_algo("SHA-512", 64), data),
        decode_crypto_error,
      ),
    ).bind(g)
  })
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Crypto`.
pub fn[R : HasSecureRandom] random_bytes(
  length : Int32,
) -> @Effect.Effect[Bytes, CryptoError, R] {
  @Effect.gen(g => {
    let svc = @Effect.service(HasSecureRandom::secure_random_cap).bind(g)
    @Effect.unsafe_from_js(
      @ffi.ffi_map_error(
        ffi_random_bytes(@ffi.js(svc), length),
        decode_crypto_error,
      ),
    ).bind(g)
  })
}

// ---- HMAC (`Mac`) & AES-256-GCM (`Aead`) ----------------------------------------

///|
#external
pub type HmacKey

///|
/// - **Upstream**: `effect/crypto/Mac.hmacSha256`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/crypto/Mac#hmacSha256
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/crypto/Mac.ts#L67
pub fn[R : HasMac + HasSecureRandom] hmac_sha256_generate_key() -> @Effect.Effect[
  HmacKey,
  CryptoError,
  R,
] {
  let _sr : (R) -> @Effect.Provided[SecureRandom] = HasSecureRandom::secure_random_cap
  @Effect.gen(g => {
    let svc = @Effect.service(HasMac::mac_cap).bind(g)
    @Effect.unsafe_from_js(
      @ffi.ffi_map_error(
        ffi_mac_generate_key(@ffi.js(svc), ffi_hmac_sha256_algo()),
        decode_crypto_error,
      ),
    ).bind(g)
  })
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Crypto`.
pub fn[R : HasMac] hmac_sign(
  key : HmacKey,
  data : Bytes,
) -> @Effect.Effect[Bytes, CryptoError, R] {
  @Effect.gen(g => {
    let svc = @Effect.service(HasMac::mac_cap).bind(g)
    @Effect.unsafe_from_js(
      @ffi.ffi_map_error(
        ffi_mac_sign(@ffi.js(svc), @ffi.js(key), data),
        decode_crypto_error,
      ),
    ).bind(g)
  })
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Crypto`.
pub fn[R : HasMac] hmac_verify(
  key : HmacKey,
  data : Bytes,
  tag : Bytes,
) -> @Effect.Effect[Bool, CryptoError, R] {
  @Effect.gen(g => {
    let svc = @Effect.service(HasMac::mac_cap).bind(g)
    @Effect.unsafe_from_js(
      @ffi.ffi_map_error(
        ffi_mac_verify(@ffi.js(svc), @ffi.js(key), data, tag),
        decode_crypto_error,
      ),
    ).bind(g)
  })
}

///|
#external
pub type AeadKey

///|
/// - **Upstream**: `effect/crypto/Aead.aes256Gcm`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/crypto/Aead#aes256Gcm
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/crypto/Aead.ts#L124
pub fn[R : HasAead + HasSecureRandom] aes256_gcm_generate_key() -> @Effect.Effect[
  AeadKey,
  CryptoError,
  R,
] {
  let _sr : (R) -> @Effect.Provided[SecureRandom] = HasSecureRandom::secure_random_cap
  @Effect.gen(g => {
    let svc = @Effect.service(HasAead::aead_cap).bind(g)
    @Effect.unsafe_from_js(
      @ffi.ffi_map_error(
        ffi_aead_generate_key(@ffi.js(svc), ffi_aes256_gcm_algo()),
        decode_crypto_error,
      ),
    ).bind(g)
  })
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Crypto`.
pub fn[R : HasAead] aes256_gcm_encrypt(
  key : AeadKey,
  plaintext~ : Bytes,
  nonce~ : Bytes,
  aad? : Bytes,
) -> @Effect.Effect[Bytes, CryptoError, R] {
  let aad_js = match aad {
    Some(b) => @ffi.js(b)
    None => @ffi.ffi_undefined()
  }
  @Effect.gen(g => {
    let svc = @Effect.service(HasAead::aead_cap).bind(g)
    @Effect.unsafe_from_js(
      @ffi.ffi_map_error(
        ffi_aead_encrypt(@ffi.js(svc), @ffi.js(key), plaintext, nonce, aad_js),
        decode_crypto_error,
      ),
    ).bind(g)
  })
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Crypto`.
pub fn[R : HasAead] aes256_gcm_decrypt(
  key : AeadKey,
  ciphertext~ : Bytes,
  nonce~ : Bytes,
  aad? : Bytes,
) -> @Effect.Effect[Bytes, CryptoError, R] {
  let aad_js = match aad {
    Some(b) => @ffi.js(b)
    None => @ffi.ffi_undefined()
  }
  @Effect.gen(g => {
    let svc = @Effect.service(HasAead::aead_cap).bind(g)
    @Effect.unsafe_from_js(
      @ffi.ffi_map_error(
        ffi_aead_decrypt(@ffi.js(svc), @ffi.js(key), ciphertext, nonce, aad_js),
        decode_crypto_error,
      ),
    ).bind(g)
  })
}

// ---- Service Accessors ----------------------------------------------------------

///|
/// Retrieve the `Signature` service from the Effect environment.
///
/// - **Extension**: MoonBit service accessor helper in `opraying/effect/Crypto`.
pub fn[E, R : HasSignature] signature() -> @Effect.Effect[Signature, E, R] {
  @Effect.service(HasSignature::signature_cap)
}

///|
/// Retrieve the `SecureRandom` service from the Effect environment.
///
/// - **Extension**: MoonBit service accessor helper in `opraying/effect/Crypto`.
pub fn[E, R : HasSecureRandom] secure_random() -> @Effect.Effect[
  SecureRandom,
  E,
  R,
] {
  @Effect.service(HasSecureRandom::secure_random_cap)
}

// ---- Typed Algorithms: Digest, Kdf, Signature, KeyWrap, KeyAgreement, Password --

///|
/// Typed digest algorithm descriptor (`SHA-256`, `SHA-384`, `SHA-512`).
#external
pub type DigestAlgo

///|
/// SHA-256 digest algorithm descriptor.
///
/// - **Extension**: Typed `DigestAlgo` constructor in `opraying/effect/Crypto`.
pub fn DigestAlgo::sha256() -> DigestAlgo {
  ffi_digest_algo("SHA-256", 32).cast()
}

///|
/// SHA-384 digest algorithm descriptor.
///
/// - **Upstream**: `effect/crypto/Digest.sha384`
pub fn DigestAlgo::sha384() -> DigestAlgo {
  ffi_digest_algo("SHA-384", 48).cast()
}

///|
/// SHA-512 digest algorithm descriptor.
///
/// - **Extension**: Typed `DigestAlgo` constructor in `opraying/effect/Crypto`.
pub fn DigestAlgo::sha512() -> DigestAlgo {
  ffi_digest_algo("SHA-512", 64).cast()
}

///|
/// Typed key derivation algorithm descriptor (`HKDF` or `PBKDF2`).
#external
pub type KdfAlgo

///|
/// Build an HKDF algorithm descriptor over `hash` (`effect/crypto/Kdf.hkdf`).
///
/// - **Upstream**: `effect/crypto/Kdf.hkdf`
pub fn kdf_hkdf(hash : DigestAlgo) -> KdfAlgo {
  ffi_kdf_hkdf(@ffi.js(hash)).cast()
}

///|
/// Build a PBKDF2 algorithm descriptor over `hash` and `iterations`
/// (`effect/crypto/Kdf.pbkdf2`).
///
/// - **Upstream**: `effect/crypto/Kdf.pbkdf2`
pub fn kdf_pbkdf2(hash~ : DigestAlgo, iterations~ : Int32) -> KdfAlgo {
  ffi_kdf_pbkdf2(ffi_pbkdf2_opts(@ffi.js(hash), iterations)).cast()
}

///|
/// Derive `length` bytes from `secret` using a typed `KdfAlgo` (`HKDF` or `PBKDF2`).
///
/// - **Upstream**: `effect/crypto/Kdf.Kdf.derive`
pub fn[R] Kdf::derive_bytes(
  self : Kdf,
  algorithm : KdfAlgo,
  secret : Bytes,
  salt~ : Bytes,
  length~ : Int32,
  info? : Bytes,
) -> @Effect.Effect[Bytes, CryptoError, R] {
  let info_js = match info {
    Some(b) => @ffi.js(b)
    None => @ffi.ffi_undefined()
  }
  @Effect.Effect::decode_error_raw(
    @Effect.unsafe_from_js(
      ffi_kdf_derive(
        @ffi.js(self),
        @ffi.js(algorithm),
        secret,
        salt,
        length,
        info_js,
      ),
    ),
    CryptoError::from_raw,
  )
}

///|
/// Typed digital signature algorithm descriptor (`Ed25519`, `ECDSA`, `RSA-PSS`, `RSASSA-PKCS1-v1_5`).
#external
pub type SignatureAlgo

///|
/// Ed25519 signature algorithm descriptor.
///
/// - **Upstream**: `effect/crypto/Signature.ed25519`
pub fn SignatureAlgo::ed25519() -> SignatureAlgo {
  ffi_signature_ed25519_algo().cast()
}

///|
/// ECDSA P-256 (SHA-256) signature algorithm descriptor.
///
/// - **Upstream**: `effect/crypto/Signature.ecdsaP256`
pub fn SignatureAlgo::ecdsa_p256() -> SignatureAlgo {
  ffi_signature_ecdsa_p256_algo().cast()
}

///|
/// Build an RSA-PSS signature algorithm descriptor (`effect/crypto/Signature.rsaPss`).
///
/// - **Upstream**: `effect/crypto/Signature.rsaPss`
pub fn signature_rsa_pss(
  hash~ : DigestAlgo,
  modulus_length~ : Int32 = 2048,
  salt_length? : Int32,
) -> SignatureAlgo {
  ffi_signature_rsa_pss(
    ffi_rsa_pss_opts(@ffi.js(hash), modulus_length, salt_length),
  ).cast()
}

///|
/// Build an RSASSA-PKCS1-v1_5 signature algorithm descriptor
/// (`effect/crypto/Signature.rsaPkcs1v15`).
///
/// - **Upstream**: `effect/crypto/Signature.rsaPkcs1v15`
pub fn signature_rsa_pkcs1v15(
  hash~ : DigestAlgo,
  modulus_length~ : Int32 = 2048,
) -> SignatureAlgo {
  ffi_signature_rsa_pkcs1v15(
    ffi_rsa_modulus_opts(@ffi.js(hash), modulus_length),
  ).cast()
}

///|
/// Typed asymmetric key pair holding a `CryptoPublicKey` and `CryptoPrivateKey`.
#external
pub type CryptoKeyPair

///|
/// Typed asymmetric public key handle.
#external
pub type CryptoPublicKey

///|
/// Typed asymmetric private key handle.
#external
pub type CryptoPrivateKey

///|
/// Access the public key component of a `CryptoKeyPair`.
///
/// - **Extension**: Typed key pair accessor in `opraying/effect/Crypto`.
pub fn CryptoKeyPair::public_key(self : CryptoKeyPair) -> CryptoPublicKey {
  ffi_key_pair_public(@ffi.js(self)).cast()
}

///|
/// Access the private key component of a `CryptoKeyPair`.
///
/// - **Extension**: Typed key pair accessor in `opraying/effect/Crypto`.
pub fn CryptoKeyPair::private_key(self : CryptoKeyPair) -> CryptoPrivateKey {
  ffi_key_pair_private(@ffi.js(self)).cast()
}

///|
/// Generate a signing key pair for `algorithm`.
///
/// - **Extension**: Typed `Signature.generateKeyPair` helper in `opraying/effect/Crypto`.
pub fn[R] Signature::generate_key_pair(
  self : Signature,
  algorithm : SignatureAlgo,
) -> @Effect.Effect[CryptoKeyPair, CryptoError, R] {
  @Effect.Effect::decode_error_raw(
    @Effect.unsafe_from_js(
      ffi_signature_generate_key_pair(@ffi.js(self), @ffi.js(algorithm)),
    ),
    CryptoError::from_raw,
  )
}

///|
/// Sign `data` with `private_key`.
///
/// - **Upstream**: `effect/crypto/Signature.Signature.sign`
pub fn[R] Signature::sign_bytes(
  self : Signature,
  private_key : CryptoPrivateKey,
  data : Bytes,
) -> @Effect.Effect[Bytes, CryptoError, R] {
  @Effect.Effect::decode_error_raw(
    @Effect.unsafe_from_js(
      ffi_signature_sign(@ffi.js(self), @ffi.js(private_key), data),
    ),
    CryptoError::from_raw,
  )
}

///|
/// Verify `signature` over `data` using `public_key`.
///
/// - **Upstream**: `effect/crypto/Signature.Signature.verify`
pub fn[R] Signature::verify_bytes(
  self : Signature,
  public_key : CryptoPublicKey,
  data : Bytes,
  signature : Bytes,
) -> @Effect.Effect[Bool, CryptoError, R] {
  @Effect.Effect::decode_error_raw(
    @Effect.unsafe_from_js(
      ffi_signature_verify(@ffi.js(self), @ffi.js(public_key), data, signature),
    ),
    CryptoError::from_raw,
  )
}

///|
/// Typed key-wrapping algorithm descriptor (`AES-KW`, `RSA-OAEP`).
#external
pub type KeyWrapAlgo

///|
/// AES-128-KW key-wrapping algorithm descriptor.
///
/// - **Upstream**: `effect/crypto/KeyWrap.aes128Kw`
pub fn KeyWrapAlgo::aes128_kw() -> KeyWrapAlgo {
  ffi_key_wrap_aes128_kw_algo().cast()
}

///|
/// AES-256-KW key-wrapping algorithm descriptor.
///
/// - **Upstream**: `effect/crypto/KeyWrap.aes256Kw`
pub fn KeyWrapAlgo::aes256_kw() -> KeyWrapAlgo {
  ffi_key_wrap_aes256_kw_algo().cast()
}

///|
/// Build an RSA-OAEP key-wrapping algorithm descriptor
/// (`effect/crypto/KeyWrap.rsaOaep`).
///
/// - **Upstream**: `effect/crypto/KeyWrap.rsaOaep`
pub fn key_wrap_rsa_oaep(
  hash~ : DigestAlgo,
  modulus_length~ : Int32 = 2048,
) -> KeyWrapAlgo {
  ffi_key_wrap_rsa_oaep(ffi_rsa_modulus_opts(@ffi.js(hash), modulus_length)).cast()
}

///|
/// Generate an AES-KW key-wrapping key using a typed `KeyWrapAlgo` (`KeyWrap.generateKey`).
///
/// - **Extension**: Typed `KeyWrap.generateKey` helper in `opraying/effect/Crypto`.
pub fn[R] KeyWrap::generate_wrap_key(
  self : KeyWrap,
  algorithm : KeyWrapAlgo,
) -> @Effect.Effect[Key, CryptoError, R] {
  @Effect.Effect::decode_error_raw(
    @Effect.unsafe_from_js(
      ffi_kw_generate_key(@ffi.js(self), @ffi.js(algorithm)),
    ),
    CryptoError::from_raw,
  )
}

///|
/// Wrap an `AeadKey` using `wrapping_key` (`KeyWrap.wrap`).
///
/// - **Extension**: Typed `KeyWrap.wrap` helper for `AeadKey` in `opraying/effect/Crypto`.
pub fn[R] KeyWrap::wrap_aead_key(
  self : KeyWrap,
  wrapping_key : Key,
  target_key : AeadKey,
) -> @Effect.Effect[Bytes, CryptoError, R] {
  @Effect.Effect::decode_error_raw(
    @Effect.unsafe_from_js(
      ffi_kw_wrap(@ffi.js(self), @ffi.js(wrapping_key), @ffi.js(target_key)),
    ),
    CryptoError::from_raw,
  )
}

///|
/// Unwrap wrapped key bytes into an AES-256-GCM `AeadKey` (`KeyWrap.unwrap`).
///
/// - **Extension**: Typed `KeyWrap.unwrap` helper for `AeadKey` in `opraying/effect/Crypto`.
pub fn[R] KeyWrap::unwrap_aead_key(
  self : KeyWrap,
  wrapping_key : Key,
  wrapped : Bytes,
) -> @Effect.Effect[AeadKey, CryptoError, R] {
  @Effect.Effect::decode_error_raw(
    @Effect.unsafe_from_js(
      ffi_kw_unwrap(
        @ffi.js(self),
        @ffi.js(wrapping_key),
        ffi_aes256_gcm_algo(),
        wrapped,
      ),
    ),
    CryptoError::from_raw,
  )
}

///|
/// Wrap an `HmacKey` using `wrapping_key` (`KeyWrap.wrap`).
///
/// - **Extension**: Typed `KeyWrap.wrap` helper for `HmacKey` in `opraying/effect/Crypto`.
pub fn[R] KeyWrap::wrap_hmac_key(
  self : KeyWrap,
  wrapping_key : Key,
  target_key : HmacKey,
) -> @Effect.Effect[Bytes, CryptoError, R] {
  @Effect.Effect::decode_error_raw(
    @Effect.unsafe_from_js(
      ffi_kw_wrap(@ffi.js(self), @ffi.js(wrapping_key), @ffi.js(target_key)),
    ),
    CryptoError::from_raw,
  )
}

///|
/// Unwrap wrapped key bytes into an HMAC-SHA256 `HmacKey` (`KeyWrap.unwrap`).
///
/// - **Extension**: Typed `KeyWrap.unwrap` helper for `HmacKey` in `opraying/effect/Crypto`.
pub fn[R] KeyWrap::unwrap_hmac_key(
  self : KeyWrap,
  wrapping_key : Key,
  wrapped : Bytes,
) -> @Effect.Effect[HmacKey, CryptoError, R] {
  @Effect.Effect::decode_error_raw(
    @Effect.unsafe_from_js(
      ffi_kw_unwrap(
        @ffi.js(self),
        @ffi.js(wrapping_key),
        ffi_hmac_sha256_algo(),
        wrapped,
      ),
    ),
    CryptoError::from_raw,
  )
}

///|
/// Generate an X25519 key pair using `KeyAgreement`.
///
/// - **Extension**: Typed X25519 key pair helper in `opraying/effect/Crypto`.
pub fn[R] KeyAgreement::generate_x25519_key_pair(
  self : KeyAgreement,
) -> @Effect.Effect[CryptoKeyPair, CryptoError, R] {
  @Effect.Effect::decode_error_raw(
    @Effect.unsafe_from_js(
      ffi_key_agreement_gen_kp(@ffi.js(self), ffi_key_agreement_x25519_algo()),
    ),
    CryptoError::from_raw,
  )
}

///|
/// Derive shared secret bytes from a local private key and peer public key.
///
/// - **Extension**: Typed X25519 key agreement helper in `opraying/effect/Crypto`.
pub fn[R] KeyAgreement::derive_shared_bits(
  self : KeyAgreement,
  private_key : CryptoPrivateKey,
  public_key : CryptoPublicKey,
) -> @Effect.Effect[Bytes, CryptoError, R] {
  @Effect.Effect::decode_error_raw(
    @Effect.unsafe_from_js(
      ffi_key_agreement_derive_bits(
        @ffi.js(self),
        @ffi.js(private_key),
        @ffi.js(public_key),
      ),
    ),
    CryptoError::from_raw,
  )
}

///|
/// Layer providing `Password` backed by `Kdf` and `SecureRandom`
/// (`effect/crypto/Password.layer`).
///
/// - **Upstream**: `effect/crypto/Password.layer`
pub fn[E, RIn : HasKdf + HasSecureRandom] password_layer(
  algorithm~ : KdfAlgo,
  salt_length? : Int32,
  hash_length? : Int32,
) -> @Effect.Layer[@Effect.Provided[Password], E, RIn] {
  let _cap_kdf : (RIn) -> @Effect.Provided[Kdf] = HasKdf::kdf_cap
  ignore(_cap_kdf)
  let _cap_sr : (RIn) -> @Effect.Provided[SecureRandom] = HasSecureRandom::secure_random_cap
  ignore(_cap_sr)
  @Effect.unsafe_layer_from_js(
    ffi_password_layer(
      ffi_password_layer_opts(@ffi.js(algorithm), salt_length, hash_length),
    ),
  )
}

///|
/// Hash a plaintext password string into a PHC string.
///
/// - **Extension**: Typed `Password.hash` helper for plain `String` in `opraying/effect/Crypto`.
pub fn[R] Password::hash_string(
  self : Password,
  password : String,
) -> @Effect.Effect[String, CryptoError, R] {
  @Effect.Effect::decode_error_raw(
    @Effect.unsafe_from_js(ffi_password_hash_str(@ffi.js(self), password)),
    CryptoError::from_raw,
  )
}

///|
/// Verify a plaintext password string against a stored PHC hash string.
///
/// - **Extension**: Typed `Password.verify` helper for plain `String` in `opraying/effect/Crypto`.
pub fn[R] Password::verify_string(
  self : Password,
  password : String,
  hash : String,
) -> @Effect.Effect[Bool, CryptoError, R] {
  @Effect.Effect::decode_error_raw(
    @Effect.unsafe_from_js(
      ffi_password_verify_str(@ffi.js(self), password, hash),
    ),
    CryptoError::from_raw,
  )
}

///|
/// Check whether a stored PHC hash string should be rehashed under the current algorithm.
///
/// - **Extension**: Typed `Password.needsRehash` helper in `opraying/effect/Crypto`.
pub fn[R] Password::needs_rehash_string(
  self : Password,
  hash : String,
) -> @Effect.Effect[Bool, CryptoError, R] {
  @Effect.Effect::decode_error_raw(
    @Effect.unsafe_from_js(ffi_password_needs_rehash_str(@ffi.js(self), hash)),
    CryptoError::from_raw,
  )
}

///|
/// Generate a random 16-byte UUIDv4 via `SecureRandom`.
///
/// - **Upstream**: `effect/crypto/SecureRandom.SecureRandom.uuidV4`
pub fn[E, R] SecureRandom::uuid_v4_bytes(
  self : SecureRandom,
) -> @Effect.Effect[Bytes, E, R] {
  @Effect.unsafe_from_js(ffi_sr_uuid_v4_bytes(@ffi.js(self)))
}

///|
/// Generate a monotonic 16-byte UUIDv7 via `SecureRandom`.
///
/// - **Upstream**: `effect/crypto/SecureRandom.SecureRandom.uuidV7`
pub fn[E, R] SecureRandom::uuid_v7_bytes(
  self : SecureRandom,
) -> @Effect.Effect[Bytes, E, R] {
  @Effect.unsafe_from_js(ffi_sr_uuid_v7_bytes(@ffi.js(self)))
}

///|
/// Synchronously generate a random UUIDv4 string (`SecureRandom.uuidV4Unsafe`).
///
/// - **Upstream**: `effect/crypto/SecureRandom.uuidV4Unsafe`
pub fn secure_random_uuid_v4_unsafe() -> String {
  ffi_curated_sr_uuid_v4_unsafe()
}

///|
/// Synchronously generate a monotonic UUIDv7 string (`SecureRandom.uuidV7Unsafe`).
///
/// - **Upstream**: `effect/crypto/SecureRandom.uuidV7Unsafe`
pub fn secure_random_uuid_v7_unsafe() -> String {
  ffi_curated_sr_uuid_v7_unsafe()
}

///|
/// Synchronously generate a 16-byte random UUIDv4 (`SecureRandom.uuidV4Unsafe({ format: "bytes" })`).
///
/// - **Extension**: Typed byte-format `SecureRandom.uuidV4Unsafe` helper in `opraying/effect/Crypto`.
pub fn secure_random_uuid_v4_bytes_unsafe() -> Bytes {
  ffi_curated_sr_uuid_v4_unsafe_opts(ffi_sr_format_bytes_opts())
}

///|
/// Synchronously generate a 16-byte monotonic UUIDv7 (`SecureRandom.uuidV7Unsafe({ format: "bytes" })`).
///
/// - **Extension**: Typed byte-format `SecureRandom.uuidV7Unsafe` helper in `opraying/effect/Crypto`.
pub fn secure_random_uuid_v7_bytes_unsafe() -> Bytes {
  ffi_curated_sr_uuid_v7_unsafe_opts(ffi_sr_format_bytes_opts())
}

///|
/// Derive the corresponding `CryptoPublicKey` from `private_key` (`Signature.publicKeyOf`).
///
/// - **Upstream**: `effect/crypto/Signature.Signature.publicKeyOf`
pub fn[R] Signature::public_key_of(
  self : Signature,
  private_key : CryptoPrivateKey,
) -> @Effect.Effect[CryptoPublicKey, CryptoError, R] {
  @Effect.Effect::decode_error_raw(
    @Effect.unsafe_from_js(
      ffi_signature_public_key_of(@ffi.js(self), @ffi.js(private_key)),
    ),
    CryptoError::from_raw,
  )
}

///|
/// Draw a cryptographically uniform integer between `min` and `max` (`max` excluded when `half_open=true`).
///
/// - **Upstream**: `effect/crypto/SecureRandom.SecureRandom.intBetween`
pub fn[E, R] SecureRandom::int_between(
  self : SecureRandom,
  min : Int32,
  max : Int32,
  half_open~ : Bool = false,
) -> @Effect.Effect[Int32, E, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(ffi_sr_int_between(@ffi.js(self), min, max, half_open), fn(n) {
      @ffi.js(@ffi.ffi_to_int32(n))
    }),
  )
}

///|
/// Generate a monotonic 26-character ULID identifier (`SecureRandom.ulid`).
///
/// - **Upstream**: `effect/crypto/SecureRandom.SecureRandom.ulid`
pub fn[E, R] SecureRandom::ulid(
  self : SecureRandom,
) -> @Effect.Effect[String, E, R] {
  @Effect.unsafe_from_js(ffi_sr_ulid(@ffi.js(self)))
}

///|
/// Shuffle `elements` using Fisher-Yates backed by `SecureRandom` (`SecureRandom.shuffle`).
///
/// - **Upstream**: `effect/crypto/SecureRandom.SecureRandom.shuffle`
pub fn[A, E, R] SecureRandom::shuffle(
  self : SecureRandom,
  elements : ArrayView[A],
) -> @Effect.Effect[Array[A], E, R] {
  let fixed = FixedArray::makei(elements.length(), fn(i) {
    @ffi.js(elements[i])
  })
  @Effect.unsafe_from_js(
    @ffi.ffi_map(ffi_sr_shuffle(@ffi.js(self), fixed), fn(raw) {
      let arr : FixedArray[A] = raw.cast()
      @ffi.js(Array::from_fixed_array(arr))
    }),
  )
}

///|
/// MD5 digest algorithm descriptor (`effect/crypto/Digest.md5`).
///
/// - **Upstream**: `effect/crypto/Digest.md5`
pub fn DigestAlgo::md5() -> DigestAlgo {
  ffi_crypto_const("Digest", "md5").cast()
}

///|
/// SHA-1 digest algorithm descriptor (`effect/crypto/Digest.sha1`).
///
/// - **Upstream**: `effect/crypto/Digest.sha1`
pub fn DigestAlgo::sha1() -> DigestAlgo {
  ffi_crypto_const("Digest", "sha1").cast()
}

///|
/// Return the canonical PascalCase suffix for `self` (e.g. `"Sha256"`) (`effect/crypto/Digest.nameSuffix`).
///
/// - **Upstream**: `effect/crypto/Digest.nameSuffix`
pub fn DigestAlgo::name_suffix(self : DigestAlgo) -> String {
  ffi_digest_name_suffix(@ffi.js(self))
}

///|
/// HKDF-SHA-1 key derivation descriptor (`effect/crypto/Kdf.hkdfSha1`).
///
/// - **Upstream**: `effect/crypto/Kdf.hkdfSha1`
pub fn KdfAlgo::hkdf_sha1() -> KdfAlgo {
  ffi_crypto_const("Kdf", "hkdfSha1").cast()
}

///|
/// HKDF-SHA-256 key derivation descriptor (`effect/crypto/Kdf.hkdfSha256`).
///
/// - **Upstream**: `effect/crypto/Kdf.hkdfSha256`
pub fn KdfAlgo::hkdf_sha256() -> KdfAlgo {
  ffi_crypto_const("Kdf", "hkdfSha256").cast()
}

///|
/// HKDF-SHA-384 key derivation descriptor (`effect/crypto/Kdf.hkdfSha384`).
///
/// - **Upstream**: `effect/crypto/Kdf.hkdfSha384`
pub fn KdfAlgo::hkdf_sha384() -> KdfAlgo {
  ffi_crypto_const("Kdf", "hkdfSha384").cast()
}

///|
/// HKDF-SHA-512 key derivation descriptor (`effect/crypto/Kdf.hkdfSha512`).
///
/// - **Upstream**: `effect/crypto/Kdf.hkdfSha512`
pub fn KdfAlgo::hkdf_sha512() -> KdfAlgo {
  ffi_crypto_const("Kdf", "hkdfSha512").cast()
}

///|
/// PBKDF2-SHA-256 key derivation descriptor (`effect/crypto/Kdf.pbkdf2Sha256`).
///
/// - **Upstream**: `effect/crypto/Kdf.pbkdf2Sha256`
pub fn KdfAlgo::pbkdf2_sha256() -> KdfAlgo {
  ffi_crypto_const("Kdf", "pbkdf2Sha256").cast()
}

///|
/// ECDSA P-384 (SHA-384) signature descriptor (`effect/crypto/Signature.ecdsaP384`).
///
/// - **Upstream**: `effect/crypto/Signature.ecdsaP384`
pub fn SignatureAlgo::ecdsa_p384() -> SignatureAlgo {
  ffi_crypto_const("Signature", "ecdsaP384").cast()
}

///|
/// ECDSA P-521 (SHA-512) signature descriptor (`effect/crypto/Signature.ecdsaP521`).
///
/// - **Upstream**: `effect/crypto/Signature.ecdsaP521`
pub fn SignatureAlgo::ecdsa_p521() -> SignatureAlgo {
  ffi_crypto_const("Signature", "ecdsaP521").cast()
}

///|
/// RSASSA-PKCS1-v1_5 SHA-256 signature descriptor (`effect/crypto/Signature.rsaPkcs1v15Sha256`).
///
/// - **Upstream**: `effect/crypto/Signature.rsaPkcs1v15Sha256`
pub fn SignatureAlgo::rsa_pkcs1v15_sha256() -> SignatureAlgo {
  ffi_crypto_const("Signature", "rsaPkcs1v15Sha256").cast()
}

///|
/// RSASSA-PKCS1-v1_5 SHA-384 signature descriptor (`effect/crypto/Signature.rsaPkcs1v15Sha384`).
///
/// - **Upstream**: `effect/crypto/Signature.rsaPkcs1v15Sha384`
pub fn SignatureAlgo::rsa_pkcs1v15_sha384() -> SignatureAlgo {
  ffi_crypto_const("Signature", "rsaPkcs1v15Sha384").cast()
}

///|
/// RSASSA-PKCS1-v1_5 SHA-512 signature descriptor (`effect/crypto/Signature.rsaPkcs1v15Sha512`).
///
/// - **Upstream**: `effect/crypto/Signature.rsaPkcs1v15Sha512`
pub fn SignatureAlgo::rsa_pkcs1v15_sha512() -> SignatureAlgo {
  ffi_crypto_const("Signature", "rsaPkcs1v15Sha512").cast()
}

///|
/// RSA-PSS SHA-256 signature descriptor (`effect/crypto/Signature.rsaPssSha256`).
///
/// - **Upstream**: `effect/crypto/Signature.rsaPssSha256`
pub fn SignatureAlgo::rsa_pss_sha256() -> SignatureAlgo {
  ffi_crypto_const("Signature", "rsaPssSha256").cast()
}

///|
/// RSA-PSS SHA-384 signature descriptor (`effect/crypto/Signature.rsaPssSha384`).
///
/// - **Upstream**: `effect/crypto/Signature.rsaPssSha384`
pub fn SignatureAlgo::rsa_pss_sha384() -> SignatureAlgo {
  ffi_crypto_const("Signature", "rsaPssSha384").cast()
}

///|
/// RSA-PSS SHA-512 signature descriptor (`effect/crypto/Signature.rsaPssSha512`).
///
/// - **Upstream**: `effect/crypto/Signature.rsaPssSha512`
pub fn SignatureAlgo::rsa_pss_sha512() -> SignatureAlgo {
  ffi_crypto_const("Signature", "rsaPssSha512").cast()
}

///|
/// Return the family module identifier for signature keys (`effect/crypto/Signature.family`).
///
/// - **Upstream**: `effect/crypto/Signature.family`
pub fn SignatureAlgo::family_module() -> String {
  ffi_crypto_family_mod("Signature", "family")
}

///|
/// RSA-OAEP SHA-1 key-wrapping descriptor (`effect/crypto/KeyWrap.rsaOaepSha1`).
///
/// - **Upstream**: `effect/crypto/KeyWrap.rsaOaepSha1`
pub fn KeyWrapAlgo::rsa_oaep_sha1() -> KeyWrapAlgo {
  ffi_crypto_const("KeyWrap", "rsaOaepSha1").cast()
}

///|
/// RSA-OAEP SHA-256 key-wrapping descriptor (`effect/crypto/KeyWrap.rsaOaepSha256`).
///
/// - **Upstream**: `effect/crypto/KeyWrap.rsaOaepSha256`
pub fn KeyWrapAlgo::rsa_oaep_sha256() -> KeyWrapAlgo {
  ffi_crypto_const("KeyWrap", "rsaOaepSha256").cast()
}

///|
/// Return the asymmetric key-wrap family module name (`effect/crypto/KeyWrap.family`).
///
/// - **Upstream**: `effect/crypto/KeyWrap.family`
pub fn KeyWrapAlgo::family_module() -> String {
  ffi_crypto_family_mod("KeyWrap", "family")
}

///|
/// Return the symmetric key-wrap family module name (`effect/crypto/KeyWrap.secretFamily`).
///
/// - **Upstream**: `effect/crypto/KeyWrap.secretFamily`
pub fn KeyWrapAlgo::secret_family_module() -> String {
  ffi_crypto_family_mod("KeyWrap", "secretFamily")
}

///|
/// Canonical algorithm name for AES-128-GCM (`effect/crypto/Aead.aes128Gcm`).
///
/// - **Upstream**: `effect/crypto/Aead.aes128Gcm`
pub fn aead_aes128_gcm_name() -> String {
  ffi_crypto_algo_name(ffi_crypto_const("Aead", "aes128Gcm"))
}

///|
/// Canonical algorithm name for ChaCha20-Poly1305 (`effect/crypto/Aead.chacha20Poly1305`).
///
/// - **Upstream**: `effect/crypto/Aead.chacha20Poly1305`
pub fn aead_chacha20_poly1305_name() -> String {
  ffi_crypto_algo_name(ffi_crypto_const("Aead", "chacha20Poly1305"))
}

///|
/// Canonical algorithm name for XChaCha20-Poly1305 (`effect/crypto/Aead.xchacha20Poly1305`).
///
/// - **Upstream**: `effect/crypto/Aead.xchacha20Poly1305`
pub fn aead_xchacha20_poly1305_name() -> String {
  ffi_crypto_algo_name(ffi_crypto_const("Aead", "xchacha20Poly1305"))
}

///|
/// Canonical algorithm name for HMAC-SHA-1 (`effect/crypto/Mac.hmacSha1`).
///
/// - **Upstream**: `effect/crypto/Mac.hmacSha1`
pub fn mac_hmac_sha1_name() -> String {
  ffi_crypto_algo_name(ffi_crypto_const("Mac", "hmacSha1"))
}

///|
/// Canonical algorithm name for HMAC-SHA-384 (`effect/crypto/Mac.hmacSha384`).
///
/// - **Upstream**: `effect/crypto/Mac.hmacSha384`
pub fn mac_hmac_sha384_name() -> String {
  ffi_crypto_algo_name(ffi_crypto_const("Mac", "hmacSha384"))
}

///|
/// Canonical algorithm name for HMAC-SHA-512 (`effect/crypto/Mac.hmacSha512`).
///
/// - **Upstream**: `effect/crypto/Mac.hmacSha512`
pub fn mac_hmac_sha512_name() -> String {
  ffi_crypto_algo_name(ffi_crypto_const("Mac", "hmacSha512"))
}

///|
/// Canonical algorithm name for X25519 key agreement (`effect/crypto/KeyAgreement.x25519`).
///
/// - **Upstream**: `effect/crypto/KeyAgreement.x25519`
pub fn key_agreement_x25519_name() -> String {
  ffi_crypto_algo_name(ffi_crypto_const("KeyAgreement", "x25519"))
}

///|
/// Canonical algorithm name for ECDH P-256 key agreement (`effect/crypto/KeyAgreement.ecdhP256`).
///
/// - **Upstream**: `effect/crypto/KeyAgreement.ecdhP256`
pub fn key_agreement_ecdh_p256_name() -> String {
  ffi_crypto_algo_name(ffi_crypto_const("KeyAgreement", "ecdhP256"))
}

///|
/// Canonical algorithm name for ECDH P-384 key agreement (`effect/crypto/KeyAgreement.ecdhP384`).
///
/// - **Upstream**: `effect/crypto/KeyAgreement.ecdhP384`
pub fn key_agreement_ecdh_p384_name() -> String {
  ffi_crypto_algo_name(ffi_crypto_const("KeyAgreement", "ecdhP384"))
}

///|
/// Canonical algorithm name for ECDH P-521 key agreement (`effect/crypto/KeyAgreement.ecdhP521`).
///
/// - **Upstream**: `effect/crypto/KeyAgreement.ecdhP521`
pub fn key_agreement_ecdh_p521_name() -> String {
  ffi_crypto_algo_name(ffi_crypto_const("KeyAgreement", "ecdhP521"))
}

///|
/// Return the family module identifier for key-agreement keys (`effect/crypto/KeyAgreement.family`).
///
/// - **Upstream**: `effect/crypto/KeyAgreement.family`
pub fn key_agreement_family_module() -> String {
  ffi_crypto_family_mod("KeyAgreement", "family")
}
