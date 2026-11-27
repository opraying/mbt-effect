///|
#module("effect/jose/Jwk")
extern "js" fn ffi_jwk_generate_secret(alg : String) -> @ffi.Js = "generateSecret"

///|
#module("effect/jose/Jwk")
extern "js" fn ffi_jwk_generate_secret_opts(
  alg : String,
  options : @ffi.Js,
) -> @ffi.Js = "generateSecret"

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
extern "js" fn ffi_kid_opts(kid : String?) -> @ffi.Js =
  #| (kid) => (kid === undefined ? undefined : { kid })

///|
extern "js" fn ffi_key_pair_opts(
  algorithm : String,
  kid : String?,
  modulus_length : Int32?,
) -> @ffi.Js =
  #| (algorithm, kid, modulusLength) => ({
  #|   algorithm,
  #|   ...(kid !== undefined ? { kid } : {}),
  #|   ...(modulusLength !== undefined ? { modulusLength } : {})
  #| })

///|
extern "js" fn ffi_key_pair_public(kp : @ffi.Js) -> @ffi.Js =
  #| (kp) => kp.publicKey

///|
extern "js" fn ffi_key_pair_private(kp : @ffi.Js) -> @ffi.Js =
  #| (kp) => kp.privateKey

///|
extern "js" fn ffi_jwks_key_set(keys : FixedArray[@ffi.Js]) -> @ffi.Js =
  #| (keys) => ({ keys })

///|
extern "js" fn ffi_decrypted_plaintext(dec : @ffi.Js) -> Bytes =
  #| (dec) => dec.plaintext

///|
extern "js" fn ffi_make_jwe_key_resolver(
  resolve : (String?) -> @ffi.Js,
) -> @ffi.Js =
  #| (resolve) => (hdr) => resolve(hdr && typeof hdr.kid === "string" ? hdr.kid : undefined)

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
#module("effect/jose/Jwt")
extern "js" fn ffi_jwt_decrypt(
  schema : @ffi.Js,
  token : String,
  key : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "decrypt"

///|
extern "js" fn ffi_jwt_verify_opts(
  issuer : String?,
  subject : String?,
  audience : String?,
) -> @ffi.Js =
  #| (issuer, subject, audience) => ({
  #|   ...(issuer !== undefined ? { issuer } : {}),
  #|   ...(subject !== undefined ? { subject } : {}),
  #|   ...(audience !== undefined ? { audience } : {}),
  #| })

///|
extern "js" fn ffi_jwt_verify_jwks_opts(
  algorithms : FixedArray[String],
  issuer : String?,
  subject : String?,
  audience : String?,
) -> @ffi.Js =
  #| (algorithms, issuer, subject, audience) => ({
  #|   algorithms,
  #|   ...(issuer !== undefined ? { issuer } : {}),
  #|   ...(subject !== undefined ? { subject } : {}),
  #|   ...(audience !== undefined ? { audience } : {}),
  #| })

///|
#module("effect/jose/Jws")
extern "js" fn ffi_jws_parse(token : String) -> @ffi.Js = "parse"

///|
#module("effect/jose/Jws")
extern "js" fn ffi_jws_sign(payload : Bytes, key : @ffi.Js) -> @ffi.Js = "sign"

///|
#module("effect/jose/Jws")
extern "js" fn ffi_jws_verify(token : String, key : @ffi.Js) -> @ffi.Js = "verify"

///|
extern "js" fn ffi_jws_payload_bytes(res : @ffi.Js) -> Bytes =
  #| (r) => r.payload

///|
extern "js" fn ffi_jose_const(
  mod_name : String,
  export_name : String,
) -> @ffi.Js =
  #| (modName, exportName) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   return req("effect/jose/" + modName)[exportName];
  #| }
