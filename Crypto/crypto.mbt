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
fn decode_crypto_error_val(e : @ffi.Js) -> CryptoError {
  if @ffi.ffi_is_mbt_error(e) {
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
  if @ffi.ffi_is_mbt_error(e) {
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
