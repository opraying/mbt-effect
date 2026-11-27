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
extern "js" fn ffi_cfg_duration(name : String?) -> @ffi.Js = "Duration"

///|
#module("effect/Config")
extern "js" fn ffi_cfg_fail(err : @ffi.Js) -> @ffi.Js = "fail"

///|
#module("effect/Effect")
extern "js" fn ffi_cfg_eff_all(effects : FixedArray[@ffi.Js]) -> @ffi.Js = "all"

///|
#module("effect/Result")
extern "js" fn ffi_cfg_res_succeed(val : @ffi.Js) -> @ffi.Js = "succeed"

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
extern "js" fn ffi_cfg_array_of(
  item_cfg : @ffi.Js,
  absent_probe_cfg : @ffi.Js,
  name : String?,
  from_unknown : (@ffi.Js, @ffi.Js) -> @ffi.Js,
  cfg_fail : (@ffi.Js) -> @ffi.Js,
  eff_succeed : (@ffi.Js) -> @ffi.Js,
  eff_fail : (@ffi.Js) -> @ffi.Js,
  eff_map : (@ffi.Js, (@ffi.Js) -> @ffi.Js) -> @ffi.Js,
  eff_flat_map : (@ffi.Js, (@ffi.Js) -> @ffi.Js) -> @ffi.Js,
  eff_all : (FixedArray[@ffi.Js]) -> @ffi.Js,
  res_succeed : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js =
  #| (itemCfg, absentProbeCfg, name, fromUnknown, cfgFail, effSucceed, effFail, effMap, effFlatMap, effAll, resSucceed) => {
  #|   const proto = Object.getPrototypeOf(itemCfg);
  #|   const localPath = name === undefined ? [] : [name];
  #|   const emptyProv = fromUnknown({}, { preserveEmptyStrings: false });
  #|   const evaluator = (provider, pathPrefix) => {
  #|     const fullPath = [...pathPrefix, ...localPath];
  #|     return effFlatMap(provider.load(fullPath), (node) => {
  #|       if (node === undefined) {
  #|         return absentProbeCfg.evaluator(emptyProv, fullPath);
  #|       }
  #|       if (node._tag === "Array") {
  #|         const childEffs = [];
  #|         for (let i = 0; i < node.length; i++) {
  #|           childEffs.push(effFlatMap(itemCfg.evaluator(provider, [...fullPath, i]), (r) =>
  #|             r._tag === "Success" ? effSucceed(r.success) : effFail(r.failure)
  #|           ));
  #|         }
  #|         return effMap(effAll(childEffs), (items) => resSucceed(items));
  #|       }
  #|       if (node.value !== undefined) {
  #|         if (node.value === "") {
  #|           return effSucceed(resSucceed([]));
  #|         }
  #|         const parts = node.value.split(",");
  #|         const childEffs = parts.map((part) => itemCfg.parse(fromUnknown(part, { preserveEmptyStrings: true })));
  #|         return effMap(effAll(childEffs), (items) => resSucceed(items));
  #|       }
  #|       return cfgFail("Expected array or comma-separated string at " + fullPath.join(".")).parse(provider);
  #|     });
  #|   };
  #|   const out = Object.create(proto);
  #|   out.evaluator = evaluator;
  #|   out.parse = (provider) => effFlatMap(evaluator(provider, []), (r) =>
  #|     r._tag === "Success" ? effSucceed(r.success) : effFail(r.failure)
  #|   );
  #|   return out;
  #| }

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
extern "js" fn ffi_prov_or_else(self_ : @ffi.Js, that : @ffi.Js) -> @ffi.Js = "orElse"

///|
#module("effect/ConfigProvider")
extern "js" fn ffi_prov_nested(self_ : @ffi.Js, prefix : String) -> @ffi.Js = "nested"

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

///|
#module("effect/Config")
extern "js" fn ffi_curated_cfg_array(
  value : @ffi.Js,
  path_or_options : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "Array"

///|
#module("effect/Config")
extern "js" fn ffi_curated_cfg_record(
  key : @ffi.Js,
  value : @ffi.Js,
  path_or_options : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "Record"

///|
extern "js" fn ffi_curated_cfg_array_opts(separator : @ffi.Js) -> @ffi.Js =
  #| (separator) => {
  #|   if (separator === undefined) return undefined;
  #|   return { separator };
  #| }

///|
extern "js" fn ffi_curated_cfg_record_opts(
  separator : @ffi.Js,
  key_value_separator : @ffi.Js,
  trim : @ffi.Js,
  keep_empty_values : @ffi.Js,
) -> @ffi.Js =
  #| (separator, keyValueSeparator, trim, keepEmptyValues) => {
  #|   const _o = {};
  #|   if (separator !== undefined) _o["separator"] = separator;
  #|   if (keyValueSeparator !== undefined) _o["keyValueSeparator"] = keyValueSeparator;
  #|   if (trim !== undefined) _o["trim"] = trim;
  #|   if (keepEmptyValues !== undefined) _o["keepEmptyValues"] = keepEmptyValues;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_curated_record_keys(obj : @ffi.Js) -> FixedArray[String] =
  #| (obj) => (obj && typeof obj === "object") ? Object.keys(obj) : []

///|
extern "js" fn ffi_curated_record_val(obj : @ffi.Js, key : String) -> @ffi.Js =
  #| (obj, key) => (obj && Object.prototype.hasOwnProperty.call(obj, key)) ? obj[key] : undefined

///|
extern "js" fn ffi_cfg_error_message(e : @ffi.Js) -> String =
  #| (e) => {
  #|   if (e && typeof e.message === "string" && e.message.length > 0) return e.message;
  #|   if (e && e.error && typeof e.error.message === "string" && e.error.message.length > 0) return e.error.message;
  #|   if (e && e.cause && typeof e.cause.message === "string" && e.cause.message.length > 0) return e.cause.message;
  #|   if (typeof e === "string") return e;
  #|   try { return JSON.stringify(e) ?? String(e); } catch (_) { return String(e); }
  #| }

///|
extern "js" fn ffi_prov_load(
  provider : @ffi.Js,
  path : FixedArray[String],
) -> @ffi.Js =
  #| (p, path) => p.load(path)
