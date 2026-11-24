// Generated FFI declarations by scripts/gen-effect.mjs for Jose. Do not edit.

///|
extern "js" fn ffi_opts_jwe_header(
  alg : @ffi.Js,
  enc : @ffi.Js,
  crit : @ffi.Js,
  zip : @ffi.Js,
  kid : @ffi.Js,
  typ : @ffi.Js,
  cty : @ffi.Js,
) -> @ffi.Js =
  #| (alg, enc, crit, zip, kid, typ, cty) => {
  #|   const _o = {};
  #|   if (alg !== undefined) _o["alg"] = alg;
  #|   if (enc !== undefined) _o["enc"] = enc;
  #|   if (crit !== undefined) _o["crit"] = crit;
  #|   if (zip !== undefined) _o["zip"] = zip;
  #|   if (kid !== undefined) _o["kid"] = kid;
  #|   if (typ !== undefined) _o["typ"] = typ;
  #|   if (cty !== undefined) _o["cty"] = cty;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/jose/Jwe")
extern "js" fn ffi_jwe_encrypt(
  plaintext : Bytes,
  key : SecretKey,
  header : @ffi.Js,
) -> @ffi.Js = "encrypt"

///|
#module("effect/jose/Jwe")
extern "js" fn ffi_jwe_decrypt(token : @ffi.Js, key : @ffi.Js) -> @ffi.Js = "decrypt"

///|
fn _gen_try_decode_union_925cca6c(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "JoseError" | "JwtError" => {
      let _e : Error = JoseError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
#module("effect/jose/Jwk")
extern "js" fn ffi_jwk_generate_key_pair(
  options : GenerateKeyPairOptions,
) -> @ffi.Js = "generateKeyPair"

///|
#module("effect/jose/Jwk")
extern "js" fn ffi_jwk_import_public(
  jwk : @ffi.Js,
  algorithm : String,
) -> @ffi.Js = "importPublic"

///|
#module("effect/jose/Jwk")
extern "js" fn ffi_jwk_import_private(
  input : @ffi.Js,
  algorithm : String,
) -> @ffi.Js = "importPrivate"

///|
extern "js" fn ffi_opts_jwk_options(kid : @ffi.Js) -> @ffi.Js =
  #| (kid) => {
  #|   const _o = {};
  #|   if (kid !== undefined) _o["kid"] = kid;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/jose/Jwk")
extern "js" fn ffi_jwk_import_spki(
  input : String,
  algorithm : String,
  options : @ffi.Js,
) -> @ffi.Js = "importSpki"

///|
#module("effect/jose/Jwk")
extern "js" fn ffi_jwk_import_pkcs8(
  input : @ffi.Js,
  algorithm : String,
  options : @ffi.Js,
) -> @ffi.Js = "importPkcs8"

///|
#module("effect/jose/Jwk")
extern "js" fn ffi_jwk_export_public(key : PublicKey) -> @ffi.Js = "exportPublic"

///|
#module("effect/jose/Jwk")
extern "js" fn ffi_jwk_export_private(key : PrivateKey) -> @ffi.Js = "exportPrivate"

///|
extern "js" fn ffi_opts_jwk_options_2(format : @ffi.Js) -> @ffi.Js =
  #| (format) => {
  #|   const _o = {};
  #|   if (format !== undefined) _o["format"] = format;
  #|   return _o;
  #| }

///|
#module("effect/jose/Jwk")
extern "js" fn ffi_jwk_export_spki(
  key : PublicKey,
  options : @ffi.Js,
) -> @ffi.Js = "exportSpki"

///|
#module("effect/jose/Jwk")
extern "js" fn ffi_jwk_export_pkcs8(
  key : PrivateKey,
  options : @ffi.Js,
) -> @ffi.Js = "exportPkcs8"

///|
#module("effect/jose/Jwk")
extern "js" fn ffi_jwk_thumbprint(
  input : ThumbprintInput,
  hash : @ffi.Js,
) -> @ffi.Js = "thumbprint"

///|
#module("effect/jose/Jwk")
extern "js" fn ffi_jwk_thumbprint_uri(
  input : ThumbprintInput,
  hash : @ffi.Js,
) -> @ffi.Js = "thumbprintUri"

///|
extern "js" fn ffi_svc_jwks_resolve(
  self_ : Jwks,
  selection : Selection,
) -> @ffi.Js =
  #| (self_, selection) => self_.resolve(selection)

///|
#module("effect/jose/Jwks")
extern "js" fn ffi_jwks_make_local(key_set : @ffi.Js) -> @ffi.Js = "makeLocal"

///|
#module("effect/jose/Jwks")
extern "js" fn ffi_jwks_layer_local(key_set : @ffi.Js) -> @ffi.Js = "layerLocal"

///|
#module("effect/jose/Jwks")
extern "js" fn ffi_jwks_make_remote(options : RemoteOptions) -> @ffi.Js = "makeRemote"

///|
#module("effect/jose/Jwks")
extern "js" fn ffi_jwks_layer_remote(options : RemoteOptions) -> @ffi.Js = "layerRemote"

///|
extern "js" fn ffi_opts_jws_header(
  alg : @ffi.Js,
  crit : @ffi.Js,
  b64 : @ffi.Js,
  kid : @ffi.Js,
  typ : @ffi.Js,
  cty : @ffi.Js,
) -> @ffi.Js =
  #| (alg, crit, b64, kid, typ, cty) => {
  #|   const _o = {};
  #|   if (alg !== undefined) _o["alg"] = alg;
  #|   if (crit !== undefined) _o["crit"] = crit;
  #|   if (b64 !== undefined) _o["b64"] = b64;
  #|   if (kid !== undefined) _o["kid"] = kid;
  #|   if (typ !== undefined) _o["typ"] = typ;
  #|   if (cty !== undefined) _o["cty"] = cty;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/jose/Jws")
extern "js" fn ffi_jws_sign(
  payload : Bytes,
  key : @ffi.Js,
  header : @ffi.Js,
) -> @ffi.Js = "sign"

///|
#module("effect/jose/Jws")
extern "js" fn ffi_jws_verify(token : @ffi.Js, key : @ffi.Js) -> @ffi.Js = "verify"

///|
#module("effect/jose/Jws")
extern "js" fn ffi_jws_verify_with_key_set(
  token : @ffi.Js,
  options : VerifyWithKeySetOptions,
) -> @ffi.Js = "verifyWithKeySet"

///|
#module("effect/jose/Jwt")
extern "js" fn ffi_jwt_verify_with_key_set(
  schema : @ffi.Js,
  token : @ffi.Js,
  options : VerifyWithKeySetOptions,
) -> @ffi.Js = "verifyWithKeySet"

///|
#module("effect/jose/Jwt")
extern "js" fn ffi_jwt_encrypt(
  schema : @ffi.Js,
  claims : JwtClaims,
  key : SecretKey,
  header : @ffi.Js,
) -> @ffi.Js = "encrypt"

///|
extern "js" fn ffi_opts_jwt_options(
  issuer : @ffi.Js,
  audience : @ffi.Js,
  subject : @ffi.Js,
  typ : @ffi.Js,
  clock_tolerance : @ffi.Js,
  max_token_age : @ffi.Js,
) -> @ffi.Js =
  #| (issuer, audience, subject, typ, clockTolerance, maxTokenAge) => {
  #|   const _o = {};
  #|   if (issuer !== undefined) _o["issuer"] = issuer;
  #|   if (audience !== undefined) _o["audience"] = audience;
  #|   if (subject !== undefined) _o["subject"] = subject;
  #|   if (typ !== undefined) _o["typ"] = typ;
  #|   if (clockTolerance !== undefined) _o["clockTolerance"] = clockTolerance;
  #|   if (maxTokenAge !== undefined) _o["maxTokenAge"] = maxTokenAge;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/jose/Jwt")
extern "js" fn ffi_jwt_decrypt(
  schema : @ffi.Js,
  token : @ffi.Js,
  key : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "decrypt"

///|
fn _gen_try_decode_union_none(_raw : @Effect.RawError) -> Error? {
  None
}

///|
#module("effect/jose/Jwt")
extern "js" fn ffi_jwt_decode_unverified(token : @ffi.Js) -> @ffi.Js = "decodeUnverified"

///|
extern "js" fn ffi_get_decrypted_key(self_ : Decrypted) -> SecretKey =
  #| (self_) => self_.key

///|
extern "js" fn ffi_get_jws_verify_with_key_set_result_payload(
  self_ : JwsVerifyWithKeySetResult,
) -> Bytes =
  #| (self_) => self_.payload

///|
extern "js" fn ffi_get_jws_verify_with_key_set_result_key(
  self_ : JwsVerifyWithKeySetResult,
) -> PublicKey =
  #| (self_) => self_.key

///|
extern "js" fn ffi_get_jwt_verify_with_key_set_result_key(
  self_ : JwtVerifyWithKeySetResult,
) -> PublicKey =
  #| (self_) => self_.key

///|
extern "js" fn ffi_get_private_key_tag(self_ : PrivateKey) -> String =
  #| (self_) => self_._tag

///|
extern "js" fn ffi_get_private_key_algorithm(self_ : PrivateKey) -> String =
  #| (self_) => self_.algorithm

///|
extern "js" fn ffi_get_private_key_kid(self_ : PrivateKey) -> @ffi.Js =
  #| (self_) => self_.kid

///|
extern "js" fn ffi_get_public_key_tag(self_ : PublicKey) -> String =
  #| (self_) => self_._tag

///|
extern "js" fn ffi_get_public_key_algorithm(self_ : PublicKey) -> String =
  #| (self_) => self_.algorithm

///|
extern "js" fn ffi_get_public_key_kid(self_ : PublicKey) -> @ffi.Js =
  #| (self_) => self_.kid

///|
extern "js" fn ffi_get_verified_payload(self_ : Verified) -> Bytes =
  #| (self_) => self_.payload
