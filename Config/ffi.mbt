///|
#module("effect/Config")
extern "js" fn ffi_cfg_string(name : String?) -> @ffi.Js = "String"

///|
#module("effect/Config")
extern "js" fn ffi_cfg_non_empty_string(name : String?) -> @ffi.Js = "NonEmptyString"

///|
#module("effect/Config")
extern "js" fn ffi_cfg_number(name : String?) -> @ffi.Js = "Number"

///|
#module("effect/Config")
extern "js" fn ffi_cfg_finite(name : String?) -> @ffi.Js = "Finite"

///|
#module("effect/Config")
extern "js" fn ffi_cfg_int(name : String?) -> @ffi.Js = "Int"

///|
#module("effect/Config")
extern "js" fn ffi_cfg_port(name : String?) -> @ffi.Js = "Port"

///|
#module("effect/Config")
extern "js" fn ffi_cfg_bool(name : String?) -> @ffi.Js = "Boolean"

///|
#module("effect/Config")
extern "js" fn ffi_cfg_literal(value : String, name : String?) -> @ffi.Js = "Literal"

///|
#module("effect/Config")
extern "js" fn ffi_cfg_literals(
  values : FixedArray[String],
  name : String?,
) -> @ffi.Js = "Literals"

///|
#module("effect/Config")
extern "js" fn ffi_cfg_schema(codec : @ffi.Js, path : String?) -> @ffi.Js = "schema"

///|
#module("effect/Config")
extern "js" fn ffi_cfg_succeed(value : @ffi.Js) -> @ffi.Js = "succeed"

///|
#module("effect/Config")
extern "js" fn ffi_cfg_map(cfg : @ffi.Js, f : (@ffi.Js) -> @ffi.Js) -> @ffi.Js = "map"

///|
#module("effect/Config")
extern "js" fn ffi_cfg_flat_map(
  cfg : @ffi.Js,
  f : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "flatMap"

///|
#module("effect/Config")
extern "js" fn ffi_cfg_with_default(
  cfg : @ffi.Js,
  fallback : @ffi.Js,
) -> @ffi.Js = "withDefault"

///|
#module("effect/Config")
extern "js" fn ffi_cfg_option(cfg : @ffi.Js) -> @ffi.Js = "option"

///|
#module("effect/Config")
extern "js" fn ffi_cfg_or_else(
  cfg : @ffi.Js,
  that : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "orElse"

///|
#module("effect/Config")
extern "js" fn ffi_cfg_nested(cfg : @ffi.Js, name : String) -> @ffi.Js = "nested"

///|
#module("effect/Config")
extern "js" fn ffi_cfg_all(configs : FixedArray[@ffi.Js]) -> @ffi.Js = "all"

///|
extern "js" fn ffi_cfg_parse(cfg : @ffi.Js, provider : @ffi.Js) -> @ffi.Js =
  #| (cfg, provider) => cfg.parse(provider)

///|
#module("effect/ConfigProvider")
extern "js" fn ffi_prov_from_env_record(
  env : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "fromEnvRecord"

///|
#module("effect/ConfigProvider")
extern "js" fn ffi_prov_from_unknown(
  root : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "fromUnknown"

///|
#module("effect/ConfigProvider")
extern "js" fn ffi_prov_from_env(options : @ffi.Js) -> @ffi.Js = "fromEnv"

///|
#module("effect/ConfigProvider")
extern "js" fn ffi_prov_from_dotenv_contents(
  lines : String,
  options : @ffi.Js,
) -> @ffi.Js = "fromDotEnvContents"

///|
#module("effect/ConfigProvider")
extern "js" fn ffi_prov_or_else(
  self_ : @ffi.Js,
  that : @ffi.Js,
) -> @ffi.Js = "orElse"

///|
#module("effect/ConfigProvider")
extern "js" fn ffi_prov_nested(
  self_ : @ffi.Js,
  prefix : String,
) -> @ffi.Js = "nested"

///|
#module("effect/ConfigProvider")
extern "js" fn ffi_prov_constant_case(self_ : @ffi.Js) -> @ffi.Js = "constantCase"

///|
#module("effect/ConfigProvider")
extern "js" fn ffi_prov_layer(provider : @ffi.Js) -> @ffi.Js = "layer"

///|
#module("effect/ConfigProvider")
extern "js" fn ffi_prov_layer_add(provider : @ffi.Js) -> @ffi.Js = "layerAdd"

///|
extern "js" fn ffi_pairs_to_object(pairs : FixedArray[@ffi.Js]) -> @ffi.Js =
  #| (pairs) => Object.fromEntries(pairs)

///|
extern "js" fn ffi_preserve_options(preserve_empty : Bool) -> @ffi.Js =
  #| (preserveEmptyStrings) => ({ preserveEmptyStrings })

///|
extern "js" fn ffi_prov_from_json_eff(
  json_text : String,
  options : @ffi.Js,
  from_unknown : (@ffi.Js, @ffi.Js) -> @ffi.Js,
  succeed : (@ffi.Js) -> @ffi.Js,
  fail : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js =
  #| (text, options, fromUnknown, succeed, fail) => {
  #|   try {
  #|     return succeed(fromUnknown(JSON.parse(text), options));
  #|   } catch (e) {
  #|     return fail(e);
  #|   }
  #| }
