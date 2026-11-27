///|
async test "WebCrypto SHA-256, HMAC, and AES-256-GCM" {
  let layer : @Effect.Layer[
    @Crypto.CryptoServices,
    @Crypto.CryptoError,
    @Effect.NoEnv,
  ] = @Crypto.web_crypto_layer_async()
  let prog : @Effect.Effect[
    (String, Bool, Bytes),
    @Crypto.CryptoError,
    @Crypto.CryptoServices,
  ] = @Effect.gen(g => {
    let digest = @Crypto.sha256_hex(b"abc").bind(g)

    let hkey = @Crypto.hmac_sha256_generate_key().bind(g)
    let sig = @Crypto.hmac_sign(hkey, b"payload").bind(g)
    let valid_mac = @Crypto.hmac_verify(hkey, b"payload", sig).bind(g)

    let akey = @Crypto.aes256_gcm_generate_key().bind(g)
    let nonce = @Crypto.random_bytes(12).bind(g)
    let cipher = @Crypto.aes256_gcm_encrypt(
      akey,
      plaintext=b"holt-secret",
      nonce~,
      aad=b"v1",
    ).bind(g)
    let opened = @Crypto.aes256_gcm_decrypt(
      akey,
      ciphertext=cipher,
      nonce~,
      aad=b"v1",
    ).bind(g)
    (digest, valid_mac, opened)
  })
  assert_eq(
    prog.provide_layer(layer) |> @Async.wait,
    (
      "ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad", true, b"holt-secret",
    ),
  )
}

///|
struct KdfSrEnv {
  kdf : @Effect.Provided[@Crypto.Kdf]
  sr : @Effect.Provided[@Crypto.SecureRandom]
}

///|
impl @Crypto.HasKdf for KdfSrEnv with fn kdf_cap(self) {
  self.kdf
}

///|
impl @Crypto.HasSecureRandom for KdfSrEnv with fn secure_random_cap(self) {
  self.sr
}

///|
suberror ForeignCryptoErr {
  ForeignCryptoErr(String)
}

///|
extern "js" fn ffi_test_foreign_crypto_as_raw(
  e : ForeignCryptoErr,
) -> @Effect.RawError =
  #| (e) => e

///|
extern "js" fn ffi_test_crypto_err_as_raw(
  e : @Crypto.CryptoError,
) -> @Effect.RawError =
  #| (e) => e

///|
async test "Crypto: Ed25519, ECDSA P-256, X25519, HKDF, PBKDF2, Password, and UUID bytes" {
  // 1. Ed25519 & ECDSA P-256 sign/verify + UUIDv4/v7 bytes
  let web_layer : @Effect.Layer[
    @Crypto.CryptoServices,
    @Crypto.CryptoError,
    @Effect.NoEnv,
  ] = @Crypto.web_crypto_layer_async()
  let sig_prog : @Effect.Effect[
    (Bool, Bool, Bool, Bool, Bool, Int32, Int32, Int32, Int32),
    @Crypto.CryptoError,
    @Crypto.CryptoServices,
  ] = @Effect.gen(g => {
    let sig = @Crypto.signature().bind(g)
    let ed_kp = sig.generate_key_pair(@Crypto.SignatureAlgo::ed25519()).bind(g)
    let ed_sig = sig.sign_bytes(ed_kp.private_key(), b"hello-ed25519").bind(g)
    let ed_ok = sig
      .verify_bytes(ed_kp.public_key(), b"hello-ed25519", ed_sig)
      .bind(g)
    let ed_bad = sig
      .verify_bytes(ed_kp.public_key(), b"tampered", ed_sig)
      .bind(g)

    let ec_kp = sig
      .generate_key_pair(@Crypto.SignatureAlgo::ecdsa_p256())
      .bind(g)
    let ec_sig = sig.sign_bytes(ec_kp.private_key(), b"hello-ecdsa").bind(g)
    let ec_ok = sig
      .verify_bytes(ec_kp.public_key(), b"hello-ecdsa", ec_sig)
      .bind(g)
    let ec_bad = sig
      .verify_bytes(ec_kp.public_key(), b"tampered", ec_sig)
      .bind(g)

    let sr = @Crypto.secure_random().bind(g)
    let u4 = sr.uuid_v4_bytes().bind(g)
    let u7 = sr.uuid_v7_bytes().bind(g)
    (
      ed_ok,
      ed_bad,
      ec_ok,
      ec_bad,
      u4 != u7,
      u4[6].to_int() & 0xf0,
      u7[6].to_int() & 0xf0,
      u4.length(),
      u7.length(),
    )
  })
  assert_eq(
    sig_prog.provide_layer(web_layer) |> @Async.wait,
    (true, false, true, false, true, 0x40, 0x70, 16, 16),
  )

  // Verify typed RSA-PSS, RSA-PKCS1v15, and RSA-OAEP algorithm constructors
  let _rsa_pss = @Crypto.signature_rsa_pss(hash=@Crypto.DigestAlgo::sha256())
  let _rsa_pkcs = @Crypto.signature_rsa_pkcs1v15(
    hash=@Crypto.DigestAlgo::sha384(),
  )
  let _rsa_oaep = @Crypto.key_wrap_rsa_oaep(hash=@Crypto.DigestAlgo::sha512())

  // 2. X25519 key agreement
  let ka_layer : @Effect.Layer[
    @Effect.Provided[@Crypto.KeyAgreement],
    @Crypto.CryptoError,
    @Effect.NoEnv,
  ] = @Crypto.key_agreement_layer_web_crypto().provide(
    @Crypto.secure_random_layer_web_crypto(),
  )
  let ka_prog : @Effect.Effect[
    (Bytes, Bytes),
    @Crypto.CryptoError,
    @Effect.Provided[@Crypto.KeyAgreement],
  ] = @Effect.gen(g => {
    let ka = @Crypto.key_agreement().bind(g)
    let alice = ka.generate_x25519_key_pair().bind(g)
    let bob = ka.generate_x25519_key_pair().bind(g)
    let s1 = ka
      .derive_shared_bits(alice.private_key(), bob.public_key())
      .bind(g)
    let s2 = ka
      .derive_shared_bits(bob.private_key(), alice.public_key())
      .bind(g)
    (s1, s2)
  })
  let (s1, s2) = ka_prog.provide_layer(ka_layer) |> @Async.wait
  assert_eq(s1.length(), 32)
  assert_eq(s1, s2)

  // 3. HKDF & PBKDF2 derivation
  let kdf_prog : @Effect.Effect[
    (Bytes, Bytes, Bytes),
    @Crypto.CryptoError,
    @Effect.Provided[@Crypto.Kdf],
  ] = @Effect.gen(g => {
    let kdf = @Crypto.kdf().bind(g)
    let hkdf_algo = @Crypto.kdf_hkdf(@Crypto.DigestAlgo::sha256())
    let k1 = kdf
      .derive_bytes(
        hkdf_algo,
        b"ikm-secret",
        salt=b"salt-1",
        length=32,
        info=b"ctx",
      )
      .bind(g)
    let k2 = kdf
      .derive_bytes(
        hkdf_algo,
        b"ikm-secret",
        salt=b"salt-1",
        length=32,
        info=b"ctx",
      )
      .bind(g)
    let pbkdf2_algo = @Crypto.kdf_pbkdf2(
      hash=@Crypto.DigestAlgo::sha256(),
      iterations=1000,
    )
    let pk = kdf
      .derive_bytes(
        pbkdf2_algo,
        b"password",
        salt=b"0123456789abcdef",
        length=32,
      )
      .bind(g)
    (k1, k2, pk)
  })
  let (hk1, hk2, pk) = kdf_prog.provide_layer(@Crypto.kdf_layer_web_crypto())
    |> @Async.wait
  assert_eq(hk1.length(), 32)
  assert_eq(hk1, hk2)
  assert_eq(pk.length(), 32)

  // 4. Password hashing & verification
  let kdf_sr_layer : @Effect.Layer[KdfSrEnv, @Crypto.CryptoError, @Effect.NoEnv] = @Crypto.kdf_layer_web_crypto().merge2(
    @Crypto.secure_random_layer_web_crypto(),
    fn(kdf, sr) { KdfSrEnv::{ kdf, sr, } },
  )
  let pwd_layer : @Effect.Layer[
    @Effect.Provided[@Crypto.Password],
    @Crypto.CryptoError,
    @Effect.NoEnv,
  ] = @Crypto.password_layer(
    algorithm=@Crypto.kdf_pbkdf2(
      hash=@Crypto.DigestAlgo::sha256(),
      iterations=1000,
    ),
  ).provide(kdf_sr_layer)
  let pwd_prog : @Effect.Effect[
    (Bool, Bool, Bool, Bool),
    @Crypto.CryptoError,
    @Effect.Provided[@Crypto.Password],
  ] = @Effect.gen(g => {
    let pwd = @Crypto.password().bind(g)
    let hashed = pwd.hash_string("correct-horse-battery").bind(g)
    let ok = pwd.verify_string("correct-horse-battery", hashed).bind(g)
    let bad = pwd.verify_string("wrong-pass", hashed).bind(g)
    let rehash = pwd.needs_rehash_string(hashed).bind(g)
    (hashed.has_prefix("$pbkdf2-sha256$"), ok, bad, rehash)
  })
  assert_eq(
    pwd_prog.provide_layer(pwd_layer) |> @Async.wait,
    (true, true, false, false),
  )
}

///|
test "Crypto: CryptoError::from_raw guards against foreign suberrors" {
  let foreign = ffi_test_foreign_crypto_as_raw(ForeignCryptoErr("boom"))
  let decoded = @Crypto.CryptoError::from_raw(foreign)
  let @Crypto.CryptoError(message~) = decoded
  assert_true(message.length() > 0)

  let genuine = ffi_test_crypto_err_as_raw(
    @Crypto.CryptoError(message="bad-key"),
  )
  assert_eq(@Crypto.CryptoError::from_raw(genuine).message(), "bad-key")
}

///|
struct KeyWrapAeadEnv {
  crypto : @Crypto.CryptoServices
  kw : @Effect.Provided[@Crypto.KeyWrap]
}

///|
impl @Crypto.HasAead for KeyWrapAeadEnv with fn aead_cap(self) {
  @Crypto.HasAead::aead_cap(self.crypto)
}

///|
impl @Crypto.HasSecureRandom for KeyWrapAeadEnv with fn secure_random_cap(self) {
  @Crypto.HasSecureRandom::secure_random_cap(self.crypto)
}

///|
impl @Crypto.HasKeyWrap for KeyWrapAeadEnv with fn key_wrap_cap(self) {
  self.kw
}

///|
extern "js" fn ffi_test_crypto_circ_null_proto() -> @Effect.RawError =
  #| () => {
  #|   const o = Object.create(null);
  #|   o.self = o;
  #|   return o;
  #| }

///|
async test "Crypto: safe unsafe UUID helpers, KeyWrap AEAD round-trip, and circular null-proto guard" {
  // 1. Safe string and bytes UUIDv4 / UUIDv7 unsafe helpers
  let u4_str = @Crypto.secure_random_uuid_v4_unsafe()
  let u7_str = @Crypto.secure_random_uuid_v7_unsafe()
  assert_eq(u4_str.length(), 36)
  assert_eq(u7_str.length(), 36)
  assert_true(u4_str != u7_str)

  let u4_bytes = @Crypto.secure_random_uuid_v4_bytes_unsafe()
  let u7_bytes = @Crypto.secure_random_uuid_v7_bytes_unsafe()
  assert_eq(u4_bytes.length(), 16)
  assert_eq(u7_bytes.length(), 16)
  assert_eq(u4_bytes[6].to_int() & 0xf0, 0x40)
  assert_eq(u7_bytes[6].to_int() & 0xf0, 0x70)

  // 2. Circular Object.create(null) guard in CryptoError::from_raw
  let circ_err = @Crypto.CryptoError::from_raw(
    ffi_test_crypto_circ_null_proto(),
  )
  assert_true(circ_err.message().length() > 0)

  // 3. KeyWrap AES-256-KW wrap + unwrap round-trip on AeadKey
  let web_layer : @Effect.Layer[
    @Crypto.CryptoServices,
    @Crypto.CryptoError,
    @Effect.NoEnv,
  ] = @Crypto.web_crypto_layer_async()
  let kw_layer : @Effect.Layer[
    @Effect.Provided[@Crypto.KeyWrap],
    @Crypto.CryptoError,
    @Crypto.CryptoServices,
  ] = @Crypto.key_wrap_layer_web_crypto()
  let full_layer : @Effect.Layer[
    KeyWrapAeadEnv,
    @Crypto.CryptoError,
    @Effect.NoEnv,
  ] = @Effect.Layer::provide_merge(kw_layer, web_layer, fn(kw, crypto) {
    KeyWrapAeadEnv::{ crypto, kw, }
  })
  let prog : @Effect.Effect[Bytes, @Crypto.CryptoError, KeyWrapAeadEnv] = @Effect.gen(g => {
      let kw = @Crypto.key_wrap().bind(g)
      let kek = kw.generate_wrap_key(@Crypto.KeyWrapAlgo::aes256_kw()).bind(g)
      let akey = @Crypto.aes256_gcm_generate_key().bind(g)
      let wrapped = kw.wrap_aead_key(kek, akey).bind(g)
      let unwrapped = kw.unwrap_aead_key(kek, wrapped).bind(g)
      let nonce = @Crypto.random_bytes(12).bind(g)
      let ct = @Crypto.aes256_gcm_encrypt(
        akey,
        plaintext=b"wrapped-secret",
        nonce~,
      ).bind(g)
      @Crypto.aes256_gcm_decrypt(unwrapped, ciphertext=ct, nonce~).bind(g)
    },
  )
  assert_eq(prog.provide_layer(full_layer) |> @Async.wait, b"wrapped-secret")
}

///|
async test "Crypto: Signature::public_key_of and SecureRandom int_between/ulid/shuffle" {
  let web_layer : @Effect.Layer[
    @Crypto.CryptoServices,
    @Crypto.CryptoError,
    @Effect.NoEnv,
  ] = @Crypto.web_crypto_layer_async()
  let prog : @Effect.Effect[
    (Bool, Int32, Int32, Int32),
    @Crypto.CryptoError,
    @Crypto.CryptoServices,
  ] = @Effect.gen(g => {
    let sig = @Crypto.signature().bind(g)
    let kp = sig.generate_key_pair(@Crypto.SignatureAlgo::ecdsa_p256()).bind(g)
    let derived_pub = sig.public_key_of(kp.private_key()).bind(g)
    let signed = sig.sign_bytes(kp.private_key(), b"msg").bind(g)
    let verified = sig.verify_bytes(derived_pub, b"msg", signed).bind(g)

    let sr = @Crypto.secure_random().bind(g)
    let n = sr.int_between(10, 20, half_open=true).bind(g)
    let ulid = sr.ulid().bind(g)
    let shuffled = sr.shuffle([1, 2, 3, 4]).bind(g)
    (verified, n, ulid.length(), shuffled.length())
  })
  let (verified, n, ulid_len, shuf_len) = prog.provide_layer(web_layer)
    |> @Async.wait
  assert_true(verified)
  assert_true(n >= 10 && n < 20)
  assert_eq(ulid_len, 26)
  assert_eq(shuf_len, 4)
}

///|
test "Crypto: Digest, Kdf, Signature, KeyWrap, Aead, Mac, and KeyAgreement algorithm descriptors" {
  assert_eq(@Crypto.DigestAlgo::sha256().name_suffix(), "Sha256")
  assert_eq(@Crypto.DigestAlgo::md5().name_suffix(), "Md5")
  assert_eq(@Crypto.DigestAlgo::sha1().name_suffix(), "Sha1")
  let _hkdf1 = @Crypto.KdfAlgo::hkdf_sha1()
  let _hkdf256 = @Crypto.KdfAlgo::hkdf_sha256()
  let _hkdf384 = @Crypto.KdfAlgo::hkdf_sha384()
  let _hkdf512 = @Crypto.KdfAlgo::hkdf_sha512()
  let _pbkdf = @Crypto.KdfAlgo::pbkdf2_sha256()
  let _sig384 = @Crypto.SignatureAlgo::ecdsa_p384()
  let _sig521 = @Crypto.SignatureAlgo::ecdsa_p521()
  let _r1 = @Crypto.SignatureAlgo::rsa_pkcs1v15_sha256()
  let _r2 = @Crypto.SignatureAlgo::rsa_pkcs1v15_sha384()
  let _r3 = @Crypto.SignatureAlgo::rsa_pkcs1v15_sha512()
  let _p1 = @Crypto.SignatureAlgo::rsa_pss_sha256()
  let _p2 = @Crypto.SignatureAlgo::rsa_pss_sha384()
  let _p3 = @Crypto.SignatureAlgo::rsa_pss_sha512()
  assert_true(@Crypto.SignatureAlgo::family_module().length() > 0)
  let _kw1 = @Crypto.KeyWrapAlgo::rsa_oaep_sha1()
  let _kw2 = @Crypto.KeyWrapAlgo::rsa_oaep_sha256()
  assert_true(@Crypto.KeyWrapAlgo::family_module().length() > 0)
  assert_true(@Crypto.KeyWrapAlgo::secret_family_module().length() > 0)
  assert_eq(@Crypto.aead_aes128_gcm_name(), "aes128Gcm")
  let _ = @Crypto.aead_chacha20_poly1305_name()
  let _ = @Crypto.aead_xchacha20_poly1305_name()
  let _ = @Crypto.mac_hmac_sha1_name()
  let _ = @Crypto.mac_hmac_sha384_name()
  let _ = @Crypto.mac_hmac_sha512_name()
  let _ = @Crypto.key_agreement_x25519_name()
  let _ = @Crypto.key_agreement_ecdh_p256_name()
  let _ = @Crypto.key_agreement_ecdh_p384_name()
  let _ = @Crypto.key_agreement_ecdh_p521_name()
  assert_true(@Crypto.key_agreement_family_module().length() > 0)
}
