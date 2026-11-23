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
