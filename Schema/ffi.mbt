///|
#module("effect/SchemaRepresentation")
extern "js" fn ffi_from_representation(
  document : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "fromRepresentation"

///|
extern "js" fn ffi_primitive_document(tag : String) -> @ffi.Js =
  #| (tag) => ({ representation: { _tag: tag, checks: [] }, references: {} })

///|
extern "js" fn ffi_no_revivers() -> @ffi.Js =
  #| () => ({ revivers: [] })

///|
#module("effect/Schema")
extern "js" fn ffi_is_int() -> @ffi.Js = "isInt"

///|
extern "js" fn ffi_check(schema : @ffi.Js, check : @ffi.Js) -> @ffi.Js =
  #| (schema, check) => schema.check(check)

///|
#module("effect/Schema")
extern "js" fn ffi_struct(fields : @ffi.Js) -> @ffi.Js = "Struct"

///|
#module("effect/Schema")
extern "js" fn ffi_union(members : FixedArray[@ffi.Js]) -> @ffi.Js = "Union"

///|
#module("effect/Schema")
extern "js" fn ffi_literal(value : String) -> @ffi.Js = "Literal"

///|
#module("effect/Schema")
extern "js" fn ffi_literals(values : FixedArray[String]) -> @ffi.Js = "Literals"

///|
#module("effect/Schema")
extern "js" fn ffi_array(item : @ffi.Js) -> @ffi.Js = "Array"

///|
#module("effect/Schema")
extern "js" fn ffi_optional(item : @ffi.Js) -> @ffi.Js = "optional"

///|
#module("effect/Schema")
extern "js" fn ffi_null_or(item : @ffi.Js) -> @ffi.Js = "NullOr"

///|
#module("effect/Schema")
extern "js" fn ffi_from_json_string(schema : @ffi.Js) -> @ffi.Js = "fromJsonString"

///|
#module("effect/Schema")
extern "js" fn ffi_declare(accepts : (@ffi.Js) -> Bool) -> @ffi.Js = "declare"

///|
#module("effect/Schema")
extern "js" fn ffi_decode_to(
  to : @ffi.Js,
  transformation : @ffi.Js,
) -> (@ffi.Js) -> @ffi.Js = "decodeTo"

///|
#module("effect/Schema")
extern "js" fn ffi_to_encoded(schema : @ffi.Js) -> @ffi.Js = "toEncoded"

///|
#module("effect/Schema")
extern "js" fn ffi_to_json_schema_document(schema : @ffi.Js) -> @ffi.Js = "toJsonSchemaDocument"

///|
#module("effect/Schema")
extern "js" fn ffi_decode_unknown_effect(
  schema : @ffi.Js,
) -> (@ffi.Js) -> @ffi.Js = "decodeUnknownEffect"

///|
#module("effect/Schema")
extern "js" fn ffi_encode_unknown_effect(
  schema : @ffi.Js,
) -> (@ffi.Js) -> @ffi.Js = "encodeUnknownEffect"

///|
#module("effect/SchemaTransformation")
extern "js" fn ffi_transform(options : @ffi.Js) -> @ffi.Js = "transform"

///|
extern "js" fn ffi_transform_options(
  decode : (@ffi.Js) -> @ffi.Js,
  encode : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js =
  #| (decode, encode) => ({ decode, encode })

///|
extern "js" fn ffi_object(
  names : FixedArray[String],
  values : FixedArray[@ffi.Js],
) -> @ffi.Js =
  #| (names, values) => Object.fromEntries(names.map((n, i) => [n, values[i]]))

///|
extern "js" fn ffi_field(object : @ffi.Js, name : String) -> @ffi.Js =
  #| (object, name) => object[name]

///|
extern "js" fn ffi_is_undefined(value : @ffi.Js) -> Bool =
  #| (value) => value === undefined

///|
extern "js" fn ffi_is_null(value : @ffi.Js) -> Bool =
  #| (value) => value === null

///|
extern "js" fn ffi_null() -> @ffi.Js =
  #| () => null

///|
extern "js" fn ffi_json_schema_text(document : @ffi.Js) -> String =
  #| (document) => JSON.stringify(document.schema)

///|
extern "js" fn ffi_message(error : @ffi.Js) -> String =
  #| (error) => (error !== null && typeof error === "object" && typeof error.message === "string") ? error.message : String(error)

///|
#module("effect/Schema")
extern "js" fn ffi_is_non_empty() -> @ffi.Js = "isNonEmpty"

///|
#module("effect/Schema")
extern "js" fn ffi_is_min_length(n : Int32) -> @ffi.Js = "isMinLength"

///|
#module("effect/Schema")
extern "js" fn ffi_is_max_length(n : Int32) -> @ffi.Js = "isMaxLength"

///|
#module("effect/Schema")
extern "js" fn ffi_is_trimmed() -> @ffi.Js = "isTrimmed"

///|
#module("effect/Schema")
extern "js" fn ffi_is_pattern(regex : @ffi.Js) -> @ffi.Js = "isPattern"

///|
extern "js" fn ffi_regex(pattern : String) -> @ffi.Js =
  #| (pattern) => new RegExp(pattern)

///|
#module("effect/Schema")
extern "js" fn ffi_is_between(options : @ffi.Js) -> @ffi.Js = "isBetween"

///|
extern "js" fn ffi_between_options(min : Double, max : Double) -> @ffi.Js =
  #| (minimum, maximum) => ({ minimum, maximum })

///|
#module("effect/Schema")
extern "js" fn ffi_is_greater_than(min : Double) -> @ffi.Js = "isGreaterThan"

///|
#module("effect/Schema")
extern "js" fn ffi_make_filter(f : (@ffi.Js) -> @ffi.Js) -> @ffi.Js = "makeFilter"

///|
#module("effect/Schema")
extern "js" fn ffi_tuple(elements : FixedArray[@ffi.Js]) -> @ffi.Js = "Tuple"

///|
#module("effect/Schema")
extern "js" fn ffi_record(key : @ffi.Js, value : @ffi.Js) -> @ffi.Js = "Record"

///|
extern "js" fn ffi_tuple_at(tuple : @ffi.Js, index : Int32) -> @ffi.Js =
  #| (tuple, index) => tuple[index]

///|
extern "js" fn ffi_entries(obj : @ffi.Js) -> FixedArray[@ffi.Js] =
  #| (obj) => Object.entries(obj)

///|
extern "js" fn ffi_entry_key(entry : @ffi.Js) -> String =
  #| (entry) => entry[0]

///|
extern "js" fn ffi_entry_val(entry : @ffi.Js) -> @ffi.Js =
  #| (entry) => entry[1]
