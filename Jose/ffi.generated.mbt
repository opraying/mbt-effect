// Generated FFI declarations by scripts/gen-effect.mjs for Jose. Do not edit.

///|
#module("effect/jose/Jwe")
extern "js" fn ffi_jwe_encrypt(
  plaintext : @ffi.Js,
  key : @ffi.Js,
  header : @ffi.Js,
) -> @ffi.Js = "encrypt"

///|
#module("effect/jose/Jwe")
extern "js" fn ffi_jwe_decrypt(token : @ffi.Js, key : @ffi.Js) -> @ffi.Js = "decrypt"

///|
#module("effect/jose/Jwk")
extern "js" fn ffi_jwk_generate_key_pair(options : @ffi.Js) -> @ffi.Js = "generateKeyPair"

///|
#module("effect/jose/Jwk")
extern "js" fn ffi_jwk_import_public(
  jwk : @ffi.Js,
  algorithm : @ffi.Js,
) -> @ffi.Js = "importPublic"

///|
#module("effect/jose/Jwk")
extern "js" fn ffi_jwk_import_private(
  input : @ffi.Js,
  algorithm : @ffi.Js,
) -> @ffi.Js = "importPrivate"

///|
#module("effect/jose/Jwk")
extern "js" fn ffi_jwk_import_spki(
  input : @ffi.Js,
  algorithm : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "importSpki"

///|
#module("effect/jose/Jwk")
extern "js" fn ffi_jwk_import_pkcs8(
  input : @ffi.Js,
  algorithm : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "importPkcs8"

///|
#module("effect/jose/Jwk")
extern "js" fn ffi_jwk_export_public(key : @ffi.Js) -> @ffi.Js = "exportPublic"

///|
#module("effect/jose/Jwk")
extern "js" fn ffi_jwk_export_private(key : @ffi.Js) -> @ffi.Js = "exportPrivate"

///|
#module("effect/jose/Jwk")
extern "js" fn ffi_jwk_export_spki(key : @ffi.Js, options : @ffi.Js) -> @ffi.Js = "exportSpki"

///|
#module("effect/jose/Jwk")
extern "js" fn ffi_jwk_export_pkcs8(
  key : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "exportPkcs8"

///|
#module("effect/jose/Jwk")
extern "js" fn ffi_jwk_thumbprint(input : @ffi.Js, hash : @ffi.Js) -> @ffi.Js = "thumbprint"

///|
#module("effect/jose/Jwk")
extern "js" fn ffi_jwk_thumbprint_uri(
  input : @ffi.Js,
  hash : @ffi.Js,
) -> @ffi.Js = "thumbprintUri"

///|
extern "js" fn ffi_svc_jwks_resolve(
  self_ : @ffi.Js,
  selection : @ffi.Js,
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
extern "js" fn ffi_jwks_make_remote(options : @ffi.Js) -> @ffi.Js = "makeRemote"

///|
#module("effect/jose/Jwks")
extern "js" fn ffi_jwks_layer_remote(options : @ffi.Js) -> @ffi.Js = "layerRemote"

///|
#module("effect/jose/Jws")
extern "js" fn ffi_jws_sign(
  payload : @ffi.Js,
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
  options : @ffi.Js,
) -> @ffi.Js = "verifyWithKeySet"

///|
#module("effect/jose/Jwt")
extern "js" fn ffi_jwt_verify_with_key_set(
  schema : @ffi.Js,
  token : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "verifyWithKeySet"

///|
#module("effect/jose/Jwt")
extern "js" fn ffi_jwt_encrypt(
  schema : @ffi.Js,
  claims : @ffi.Js,
  key : @ffi.Js,
  header : @ffi.Js,
) -> @ffi.Js = "encrypt"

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
