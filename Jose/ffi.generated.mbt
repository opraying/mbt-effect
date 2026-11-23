// Generated FFI declarations by scripts/gen-effect.mjs for Jose. Do not edit.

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
#module("effect/jose/Jwk")
extern "js" fn ffi_jwk_generate_key_pair(
  options : GenerateKeyPairOptions,
) -> @ffi.Js = "generateKeyPair"

///|
#module("effect/jose/Jwk")
extern "js" fn ffi_jwk_import_public(
  jwk : JwkJwk,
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
extern "js" fn ffi_opts_jwk_options_2(kid : @ffi.Js) -> @ffi.Js =
  #| (kid) => {
  #|   const _o = {};
  #|   if (kid !== undefined) _o["kid"] = kid;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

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
#module("effect/jose/Jwk")
extern "js" fn ffi_jwk_export_spki(
  key : PublicKey,
  options : JwkOptions,
) -> @ffi.Js = "exportSpki"

///|
#module("effect/jose/Jwk")
extern "js" fn ffi_jwk_export_pkcs8(
  key : PrivateKey,
  options : JwkOptions,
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
extern "js" fn ffi_jwks_make_local(key_set : JwksKeySet) -> @ffi.Js = "makeLocal"

///|
#module("effect/jose/Jwks")
extern "js" fn ffi_jwks_layer_local(key_set : JwksKeySet) -> @ffi.Js = "layerLocal"

///|
#module("effect/jose/Jwks")
extern "js" fn ffi_jwks_make_remote(options : RemoteOptions) -> @ffi.Js = "makeRemote"

///|
#module("effect/jose/Jwks")
extern "js" fn ffi_jwks_layer_remote(options : RemoteOptions) -> @ffi.Js = "layerRemote"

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
  subject : @ffi.Js,
  typ : @ffi.Js,
  clock_tolerance : @ffi.Js,
  max_token_age : @ffi.Js,
) -> @ffi.Js =
  #| (subject, typ, clockTolerance, maxTokenAge) => {
  #|   const _o = {};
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
#module("effect/jose/Jwt")
extern "js" fn ffi_jwt_decode_unverified(token : @ffi.Js) -> @ffi.Js = "decodeUnverified"
