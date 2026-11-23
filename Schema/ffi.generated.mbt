// Generated FFI declarations by scripts/gen-effect.mjs for Schema. Do not edit.

///|
#module("effect/Schema")
extern "js" fn ffi_declare_constructor() -> @ffi.Js = "declareConstructor"

///|
#module("effect/Schema")
extern "js" fn ffi_reveal_bottom(bottom : @ffi.Js) -> @ffi.Js = "revealBottom"

///|
#module("effect/Schema")
extern "js" fn ffi_annotate(annotations : @ffi.Js) -> @ffi.Js = "annotate"

///|
#module("effect/Schema")
extern "js" fn ffi_annotate_encoded(annotations : @ffi.Js) -> @ffi.Js = "annotateEncoded"

///|
#module("effect/Schema")
extern "js" fn ffi_annotate_key(annotations : @ffi.Js) -> @ffi.Js = "annotateKey"

///|
#module("effect/Schema")
extern "js" fn ffi_reveal_codec(codec : @ffi.Js) -> @ffi.Js = "revealCodec"

///|
#module("effect/Schema")
extern "js" fn ffi_is_schema_error(u : @ffi.Js) -> @ffi.Js = "isSchemaError"

///|
#module("effect/Schema")
extern "js" fn ffi_to_standard_schema_v1(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "toStandardSchemaV1"

///|
#module("effect/Schema")
extern "js" fn ffi_to_standard_json_schema_v1(self_ : @ffi.Js) -> @ffi.Js = "toStandardJSONSchemaV1"

///|
#module("effect/Schema")
extern "js" fn ffi_asserts(schema : @ffi.Js, input : @ffi.Js) -> @ffi.Js = "asserts"

///|
#module("effect/Schema")
extern "js" fn ffi_decode_effect(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "decodeEffect"

///|
#module("effect/Schema")
extern "js" fn ffi_decode_unknown_exit(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "decodeUnknownExit"

///|
#module("effect/Schema")
extern "js" fn ffi_decode_exit(schema : @ffi.Js, options : @ffi.Js) -> @ffi.Js = "decodeExit"

///|
#module("effect/Schema")
extern "js" fn ffi_decode_unknown_option(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "decodeUnknownOption"

///|
#module("effect/Schema")
extern "js" fn ffi_decode_option(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "decodeOption"

///|
#module("effect/Schema")
extern "js" fn ffi_decode_unknown_result(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "decodeUnknownResult"

///|
#module("effect/Schema")
extern "js" fn ffi_decode_result(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "decodeResult"

///|
#module("effect/Schema")
extern "js" fn ffi_decode_unknown_promise(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "decodeUnknownPromise"

///|
#module("effect/Schema")
extern "js" fn ffi_decode_promise(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "decodePromise"

///|
#module("effect/Schema")
extern "js" fn ffi_decode_sync(schema : @ffi.Js, options : @ffi.Js) -> @ffi.Js = "decodeSync"

///|
#module("effect/Schema")
extern "js" fn ffi_encode_effect(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "encodeEffect"

///|
#module("effect/Schema")
extern "js" fn ffi_encode_unknown_exit(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "encodeUnknownExit"

///|
#module("effect/Schema")
extern "js" fn ffi_encode_exit(schema : @ffi.Js, options : @ffi.Js) -> @ffi.Js = "encodeExit"

///|
#module("effect/Schema")
extern "js" fn ffi_encode_unknown_option(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "encodeUnknownOption"

///|
#module("effect/Schema")
extern "js" fn ffi_encode_option(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "encodeOption"

///|
#module("effect/Schema")
extern "js" fn ffi_encode_unknown_result(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "encodeUnknownResult"

///|
#module("effect/Schema")
extern "js" fn ffi_encode_result(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "encodeResult"

///|
#module("effect/Schema")
extern "js" fn ffi_encode_unknown_promise(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "encodeUnknownPromise"

///|
#module("effect/Schema")
extern "js" fn ffi_encode_promise(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "encodePromise"

///|
#module("effect/Schema")
extern "js" fn ffi_encode_sync(schema : @ffi.Js, options : @ffi.Js) -> @ffi.Js = "encodeSync"

///|
#module("effect/Schema")
extern "js" fn ffi_make_2(ast : @ffi.Js, options : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/Schema")
extern "js" fn ffi_is_schema_2(u : @ffi.Js) -> @ffi.Js = "isSchema"

///|
#module("effect/Schema")
extern "js" fn ffi_optional_key(self_ : @ffi.Js) -> @ffi.Js = "optionalKey"

///|
#module("effect/Schema")
extern "js" fn ffi_required_key(self_ : @ffi.Js) -> @ffi.Js = "requiredKey"

///|
#module("effect/Schema")
extern "js" fn ffi_required(self_ : @ffi.Js) -> @ffi.Js = "required"

///|
#module("effect/Schema")
extern "js" fn ffi_mutable_key(self_ : @ffi.Js) -> @ffi.Js = "mutableKey"

///|
#module("effect/Schema")
extern "js" fn ffi_readonly_key(self_ : @ffi.Js) -> @ffi.Js = "readonlyKey"

///|
#module("effect/Schema")
extern "js" fn ffi_to_type(self_ : @ffi.Js) -> @ffi.Js = "toType"

///|
#module("effect/Schema")
extern "js" fn ffi_flip(schema : @ffi.Js) -> @ffi.Js = "flip"

///|
#module("effect/Schema")
extern "js" fn ffi_template_literal(parts : @ffi.Js) -> @ffi.Js = "TemplateLiteral"

///|
#module("effect/Schema")
extern "js" fn ffi_template_literal_parser(parts : @ffi.Js) -> @ffi.Js = "TemplateLiteralParser"

///|
#module("effect/Schema")
extern "js" fn ffi_enum_(enums : @ffi.Js) -> @ffi.Js = "Enum"

///|
#module("effect/Schema")
extern "js" fn ffi_unique_symbol(symbol : @ffi.Js) -> @ffi.Js = "UniqueSymbol"

///|
#module("effect/Schema")
extern "js" fn ffi_fields_assign(fields : @ffi.Js) -> @ffi.Js = "fieldsAssign"

///|
#module("effect/Schema")
extern "js" fn ffi_encode_keys(mapping : @ffi.Js) -> @ffi.Js = "encodeKeys"

///|
#module("effect/Schema")
extern "js" fn ffi_extend_to(fields : @ffi.Js, derive_ : @ffi.Js) -> @ffi.Js = "extendTo"

///|
#module("effect/Schema")
extern "js" fn ffi_struct_with_rest(
  schema : @ffi.Js,
  records : @ffi.Js,
) -> @ffi.Js = "StructWithRest"

///|
#module("effect/Schema")
extern "js" fn ffi_tuple_with_rest(schema : @ffi.Js, rest : @ffi.Js) -> @ffi.Js = "TupleWithRest"

///|
#module("effect/Schema")
extern "js" fn ffi_non_empty_array(self_ : @ffi.Js) -> @ffi.Js = "NonEmptyArray"

///|
#module("effect/Schema")
extern "js" fn ffi_array_ensure(schema : @ffi.Js) -> @ffi.Js = "ArrayEnsure"

///|
#module("effect/Schema")
extern "js" fn ffi_unique_array(item : @ffi.Js) -> @ffi.Js = "UniqueArray"

///|
#module("effect/Schema")
extern "js" fn ffi_mutable(self_ : @ffi.Js) -> @ffi.Js = "mutable"

///|
#module("effect/Schema")
extern "js" fn ffi_undefined_or(self_ : @ffi.Js) -> @ffi.Js = "UndefinedOr"

///|
#module("effect/Schema")
extern "js" fn ffi_nullish_or(self_ : @ffi.Js) -> @ffi.Js = "NullishOr"

///|
#module("effect/Schema")
extern "js" fn ffi_suspend(f : @ffi.Js) -> @ffi.Js = "suspend"

///|
#module("effect/Schema")
extern "js" fn ffi_refine(
  refinement : @ffi.Js,
  annotations : @ffi.Js,
) -> @ffi.Js = "refine"

///|
#module("effect/Schema")
extern "js" fn ffi_brand(identifier : @ffi.Js) -> @ffi.Js = "brand"

///|
#module("effect/Schema")
extern "js" fn ffi_from_brand(identifier : @ffi.Js, ctor : @ffi.Js) -> @ffi.Js = "fromBrand"

///|
#module("effect/Schema")
extern "js" fn ffi_middleware_decoding(decode : @ffi.Js) -> @ffi.Js = "middlewareDecoding"

///|
#module("effect/Schema")
extern "js" fn ffi_middleware_encoding(encode : @ffi.Js) -> @ffi.Js = "middlewareEncoding"

///|
#module("effect/Schema")
extern "js" fn ffi_catch_decoding(f : @ffi.Js) -> @ffi.Js = "catchDecoding"

///|
#module("effect/Schema")
extern "js" fn ffi_catch_decoding_with_context(f : @ffi.Js) -> @ffi.Js = "catchDecodingWithContext"

///|
#module("effect/Schema")
extern "js" fn ffi_catch_encoding(f : @ffi.Js) -> @ffi.Js = "catchEncoding"

///|
#module("effect/Schema")
extern "js" fn ffi_catch_encoding_with_context(f : @ffi.Js) -> @ffi.Js = "catchEncodingWithContext"

///|
#module("effect/Schema")
extern "js" fn ffi_decode(transformation : @ffi.Js) -> @ffi.Js = "decode"

///|
#module("effect/Schema")
extern "js" fn ffi_encode_to(to : @ffi.Js, transformation : @ffi.Js) -> @ffi.Js = "encodeTo"

///|
#module("effect/Schema")
extern "js" fn ffi_encode(transformation : @ffi.Js) -> @ffi.Js = "encode"

///|
#module("effect/Schema")
extern "js" fn ffi_with_constructor_default(default_value : @ffi.Js) -> @ffi.Js = "withConstructorDefault"

///|
#module("effect/Schema")
extern "js" fn ffi_with_decoding_default_key(
  default_value : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "withDecodingDefaultKey"

///|
#module("effect/Schema")
extern "js" fn ffi_with_decoding_default_type_key(
  default_value : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "withDecodingDefaultTypeKey"

///|
#module("effect/Schema")
extern "js" fn ffi_with_decoding_default(
  default_value : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "withDecodingDefault"

///|
#module("effect/Schema")
extern "js" fn ffi_with_decoding_default_type(
  default_value : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "withDecodingDefaultType"

///|
#module("effect/Schema")
extern "js" fn ffi_tag(literal : @ffi.Js) -> @ffi.Js = "tag"

///|
#module("effect/Schema")
extern "js" fn ffi_tag_default_omit(literal : @ffi.Js) -> @ffi.Js = "tagDefaultOmit"

///|
#module("effect/Schema")
extern "js" fn ffi_tagged_struct(value : @ffi.Js, fields : @ffi.Js) -> @ffi.Js = "TaggedStruct"

///|
#module("effect/Schema")
extern "js" fn ffi_to_tagged_union(tag : @ffi.Js) -> @ffi.Js = "toTaggedUnion"

///|
#module("effect/Schema")
extern "js" fn ffi_tagged_union_2(cases_by_tag : @ffi.Js) -> @ffi.Js = "TaggedUnion"

///|
#module("effect/Schema")
extern "js" fn ffi_opaque_() -> @ffi.Js = "Opaque"

///|
#module("effect/Schema")
extern "js" fn ffi_instance_of(
  constructor_ : @ffi.Js,
  annotations : @ffi.Js,
) -> @ffi.Js = "instanceOf"

///|
#module("effect/Schema")
extern "js" fn ffi_link() -> @ffi.Js = "link"

///|
#module("effect/Schema")
extern "js" fn ffi_make_filter_group(
  checks : @ffi.Js,
  annotations : @ffi.Js,
) -> @ffi.Js = "makeFilterGroup"

///|
#module("effect/Schema")
extern "js" fn ffi_is_string_finite(annotations : @ffi.Js) -> @ffi.Js = "isStringFinite"

///|
#module("effect/Schema")
extern "js" fn ffi_is_string_big_int(annotations : @ffi.Js) -> @ffi.Js = "isStringBigInt"

///|
#module("effect/Schema")
extern "js" fn ffi_is_string_symbol(annotations : @ffi.Js) -> @ffi.Js = "isStringSymbol"

///|
#module("effect/Schema")
extern "js" fn ffi_is_uuid(version : @ffi.Js, annotations : @ffi.Js) -> @ffi.Js = "isUUID"

///|
#module("effect/Schema")
extern "js" fn ffi_is_guid(annotations : @ffi.Js) -> @ffi.Js = "isGUID"

///|
#module("effect/Schema")
extern "js" fn ffi_is_ulid(annotations : @ffi.Js) -> @ffi.Js = "isULID"

///|
#module("effect/Schema")
extern "js" fn ffi_is_ascii(annotations : @ffi.Js) -> @ffi.Js = "isAscii"

///|
#module("effect/Schema")
extern "js" fn ffi_is_base64(annotations : @ffi.Js) -> @ffi.Js = "isBase64"

///|
#module("effect/Schema")
extern "js" fn ffi_is_base64_url(annotations : @ffi.Js) -> @ffi.Js = "isBase64Url"

///|
#module("effect/Schema")
extern "js" fn ffi_is_starting_with(
  starts_with : @ffi.Js,
  annotations : @ffi.Js,
) -> @ffi.Js = "isStartingWith"

///|
#module("effect/Schema")
extern "js" fn ffi_is_ending_with(
  ends_with : @ffi.Js,
  annotations : @ffi.Js,
) -> @ffi.Js = "isEndingWith"

///|
#module("effect/Schema")
extern "js" fn ffi_is_including(
  includes : @ffi.Js,
  annotations : @ffi.Js,
) -> @ffi.Js = "isIncluding"

///|
#module("effect/Schema")
extern "js" fn ffi_is_uppercased(annotations : @ffi.Js) -> @ffi.Js = "isUppercased"

///|
#module("effect/Schema")
extern "js" fn ffi_is_lowercased(annotations : @ffi.Js) -> @ffi.Js = "isLowercased"

///|
#module("effect/Schema")
extern "js" fn ffi_is_capitalized(annotations : @ffi.Js) -> @ffi.Js = "isCapitalized"

///|
#module("effect/Schema")
extern "js" fn ffi_is_uncapitalized(annotations : @ffi.Js) -> @ffi.Js = "isUncapitalized"

///|
#module("effect/Schema")
extern "js" fn ffi_is_finite(annotations : @ffi.Js) -> @ffi.Js = "isFinite"

///|
#module("effect/Schema")
extern "js" fn ffi_make_is_greater_than(options : @ffi.Js) -> @ffi.Js = "makeIsGreaterThan"

///|
#module("effect/Schema")
extern "js" fn ffi_make_is_greater_than_or_equal_to(
  options : @ffi.Js,
) -> @ffi.Js = "makeIsGreaterThanOrEqualTo"

///|
#module("effect/Schema")
extern "js" fn ffi_make_is_less_than(options : @ffi.Js) -> @ffi.Js = "makeIsLessThan"

///|
#module("effect/Schema")
extern "js" fn ffi_make_is_less_than_or_equal_to(options : @ffi.Js) -> @ffi.Js = "makeIsLessThanOrEqualTo"

///|
#module("effect/Schema")
extern "js" fn ffi_make_is_between(derive_options : @ffi.Js) -> @ffi.Js = "makeIsBetween"

///|
#module("effect/Schema")
extern "js" fn ffi_make_is_multiple_of(options : @ffi.Js) -> @ffi.Js = "makeIsMultipleOf"

///|
#module("effect/Schema")
extern "js" fn ffi_is_greater_than_or_equal_to(
  minimum : @ffi.Js,
  annotations : @ffi.Js,
) -> @ffi.Js = "isGreaterThanOrEqualTo"

///|
#module("effect/Schema")
extern "js" fn ffi_is_less_than(
  exclusive_maximum : @ffi.Js,
  annotations : @ffi.Js,
) -> @ffi.Js = "isLessThan"

///|
#module("effect/Schema")
extern "js" fn ffi_is_less_than_or_equal_to(
  maximum : @ffi.Js,
  annotations : @ffi.Js,
) -> @ffi.Js = "isLessThanOrEqualTo"

///|
#module("effect/Schema")
extern "js" fn ffi_is_multiple_of(
  divisor : @ffi.Js,
  annotations : @ffi.Js,
) -> @ffi.Js = "isMultipleOf"

///|
#module("effect/Schema")
extern "js" fn ffi_is_int32(annotations : @ffi.Js) -> @ffi.Js = "isInt32"

///|
#module("effect/Schema")
extern "js" fn ffi_is_uint32(annotations : @ffi.Js) -> @ffi.Js = "isUint32"

///|
#module("effect/Schema")
extern "js" fn ffi_is_greater_than_date(
  exclusive_minimum : @ffi.Js,
  annotations : @ffi.Js,
) -> @ffi.Js = "isGreaterThanDate"

///|
#module("effect/Schema")
extern "js" fn ffi_is_greater_than_or_equal_to_date(
  minimum : @ffi.Js,
  annotations : @ffi.Js,
) -> @ffi.Js = "isGreaterThanOrEqualToDate"

///|
#module("effect/Schema")
extern "js" fn ffi_is_less_than_date(
  exclusive_maximum : @ffi.Js,
  annotations : @ffi.Js,
) -> @ffi.Js = "isLessThanDate"

///|
#module("effect/Schema")
extern "js" fn ffi_is_less_than_or_equal_to_date(
  maximum : @ffi.Js,
  annotations : @ffi.Js,
) -> @ffi.Js = "isLessThanOrEqualToDate"

///|
#module("effect/Schema")
extern "js" fn ffi_is_between_date(
  options : @ffi.Js,
  annotations : @ffi.Js,
) -> @ffi.Js = "isBetweenDate"

///|
#module("effect/Schema")
extern "js" fn ffi_is_greater_than_big_int(
  exclusive_minimum : @ffi.Js,
  annotations : @ffi.Js,
) -> @ffi.Js = "isGreaterThanBigInt"

///|
#module("effect/Schema")
extern "js" fn ffi_is_greater_than_or_equal_to_big_int(
  minimum : @ffi.Js,
  annotations : @ffi.Js,
) -> @ffi.Js = "isGreaterThanOrEqualToBigInt"

///|
#module("effect/Schema")
extern "js" fn ffi_is_less_than_big_int(
  exclusive_maximum : @ffi.Js,
  annotations : @ffi.Js,
) -> @ffi.Js = "isLessThanBigInt"

///|
#module("effect/Schema")
extern "js" fn ffi_is_less_than_or_equal_to_big_int(
  maximum : @ffi.Js,
  annotations : @ffi.Js,
) -> @ffi.Js = "isLessThanOrEqualToBigInt"

///|
#module("effect/Schema")
extern "js" fn ffi_is_between_big_int(
  options : @ffi.Js,
  annotations : @ffi.Js,
) -> @ffi.Js = "isBetweenBigInt"

///|
#module("effect/Schema")
extern "js" fn ffi_is_between_length(
  minimum : @ffi.Js,
  maximum : @ffi.Js,
  annotations : @ffi.Js,
) -> @ffi.Js = "isBetweenLength"

///|
#module("effect/Schema")
extern "js" fn ffi_is_min_code_points(
  min_code_points : @ffi.Js,
  annotations : @ffi.Js,
) -> @ffi.Js = "isMinCodePoints"

///|
#module("effect/Schema")
extern "js" fn ffi_is_max_code_points(
  max_code_points : @ffi.Js,
  annotations : @ffi.Js,
) -> @ffi.Js = "isMaxCodePoints"

///|
#module("effect/Schema")
extern "js" fn ffi_is_between_code_points(
  minimum : @ffi.Js,
  maximum : @ffi.Js,
  annotations : @ffi.Js,
) -> @ffi.Js = "isBetweenCodePoints"

///|
#module("effect/Schema")
extern "js" fn ffi_is_min_size(
  min_size : @ffi.Js,
  annotations : @ffi.Js,
) -> @ffi.Js = "isMinSize"

///|
#module("effect/Schema")
extern "js" fn ffi_is_max_size(
  max_size : @ffi.Js,
  annotations : @ffi.Js,
) -> @ffi.Js = "isMaxSize"

///|
#module("effect/Schema")
extern "js" fn ffi_is_between_size(
  minimum : @ffi.Js,
  maximum : @ffi.Js,
  annotations : @ffi.Js,
) -> @ffi.Js = "isBetweenSize"

///|
#module("effect/Schema")
extern "js" fn ffi_is_min_properties(
  min_properties : @ffi.Js,
  annotations : @ffi.Js,
) -> @ffi.Js = "isMinProperties"

///|
#module("effect/Schema")
extern "js" fn ffi_is_max_properties(
  max_properties : @ffi.Js,
  annotations : @ffi.Js,
) -> @ffi.Js = "isMaxProperties"

///|
#module("effect/Schema")
extern "js" fn ffi_is_between_properties(
  minimum : @ffi.Js,
  maximum : @ffi.Js,
  annotations : @ffi.Js,
) -> @ffi.Js = "isBetweenProperties"

///|
#module("effect/Schema")
extern "js" fn ffi_is_property_names(
  key_schema : @ffi.Js,
  annotations : @ffi.Js,
) -> @ffi.Js = "isPropertyNames"

///|
#module("effect/Schema")
extern "js" fn ffi_is_unique(annotations : @ffi.Js) -> @ffi.Js = "isUnique"

///|
#module("effect/Schema")
extern "js" fn ffi_is_unique_key(annotations : @ffi.Js) -> @ffi.Js = "isUniqueKey"

///|
#module("effect/Schema")
extern "js" fn ffi_error_instance(options : @ffi.Js) -> @ffi.Js = "ErrorInstance"

///|
#module("effect/Schema")
extern "js" fn ffi_defect(options : @ffi.Js) -> @ffi.Js = "Defect"

///|
#module("effect/Schema")
extern "js" fn ffi_readonly_map(key : @ffi.Js, value : @ffi.Js) -> @ffi.Js = "ReadonlyMap"

///|
#module("effect/Schema")
extern "js" fn ffi_readonly_set(value : @ffi.Js) -> @ffi.Js = "ReadonlySet"

///|
#module("effect/Schema")
extern "js" fn ffi_from_form_data(schema : @ffi.Js) -> @ffi.Js = "fromFormData"

///|
#module("effect/Schema")
extern "js" fn ffi_from_url_search_params(schema : @ffi.Js) -> @ffi.Js = "fromURLSearchParams"

///|
#module("effect/Schema")
extern "js" fn ffi_is_greater_than_big_decimal(
  exclusive_minimum : @ffi.Js,
  annotations : @ffi.Js,
) -> @ffi.Js = "isGreaterThanBigDecimal"

///|
#module("effect/Schema")
extern "js" fn ffi_is_greater_than_or_equal_to_big_decimal(
  minimum : @ffi.Js,
  annotations : @ffi.Js,
) -> @ffi.Js = "isGreaterThanOrEqualToBigDecimal"

///|
#module("effect/Schema")
extern "js" fn ffi_is_less_than_big_decimal(
  exclusive_maximum : @ffi.Js,
  annotations : @ffi.Js,
) -> @ffi.Js = "isLessThanBigDecimal"

///|
#module("effect/Schema")
extern "js" fn ffi_is_less_than_or_equal_to_big_decimal(
  maximum : @ffi.Js,
  annotations : @ffi.Js,
) -> @ffi.Js = "isLessThanOrEqualToBigDecimal"

///|
#module("effect/Schema")
extern "js" fn ffi_is_between_big_decimal(
  options : @ffi.Js,
  annotations : @ffi.Js,
) -> @ffi.Js = "isBetweenBigDecimal"

///|
#module("effect/Schema")
extern "js" fn ffi_cause_reason(error : @ffi.Js, defect : @ffi.Js) -> @ffi.Js = "CauseReason"

///|
#module("effect/Schema")
extern "js" fn ffi_cause(error : @ffi.Js, defect : @ffi.Js) -> @ffi.Js = "Cause"

///|
#module("effect/Schema")
extern "js" fn ffi_chunk(value : @ffi.Js) -> @ffi.Js = "Chunk"

///|
#module("effect/Schema")
extern "js" fn ffi_mac_key(algorithm : @ffi.Js) -> @ffi.Js = "MacKey"

///|
#module("effect/Schema")
extern "js" fn ffi_mac_key_from_bytes(
  algorithm : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "MacKeyFromBytes"

///|
#module("effect/Schema")
extern "js" fn ffi_mac_key_from_format(
  format : @ffi.Js,
  algorithm : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "MacKeyFromFormat"

///|
#module("effect/Schema")
extern "js" fn ffi_aead_key(algorithm : @ffi.Js) -> @ffi.Js = "AeadKey"

///|
#module("effect/Schema")
extern "js" fn ffi_aead_key_from_bytes(
  algorithm : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "AeadKeyFromBytes"

///|
#module("effect/Schema")
extern "js" fn ffi_aead_key_from_format(
  format : @ffi.Js,
  algorithm : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "AeadKeyFromFormat"

///|
#module("effect/Schema")
extern "js" fn ffi_cipher_key(algorithm : @ffi.Js) -> @ffi.Js = "CipherKey"

///|
#module("effect/Schema")
extern "js" fn ffi_cipher_key_from_bytes(
  algorithm : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "CipherKeyFromBytes"

///|
#module("effect/Schema")
extern "js" fn ffi_cipher_key_from_format(
  format : @ffi.Js,
  algorithm : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "CipherKeyFromFormat"

///|
#module("effect/Schema")
extern "js" fn ffi_signature_public_key(algorithm : @ffi.Js) -> @ffi.Js = "SignaturePublicKey"

///|
#module("effect/Schema")
extern "js" fn ffi_signature_public_key_from_bytes(
  algorithm : @ffi.Js,
) -> @ffi.Js = "SignaturePublicKeyFromBytes"

///|
#module("effect/Schema")
extern "js" fn ffi_signature_public_key_from_format(
  format : @ffi.Js,
  algorithm : @ffi.Js,
) -> @ffi.Js = "SignaturePublicKeyFromFormat"

///|
#module("effect/Schema")
extern "js" fn ffi_signature_private_key(algorithm : @ffi.Js) -> @ffi.Js = "SignaturePrivateKey"

///|
#module("effect/Schema")
extern "js" fn ffi_signature_private_key_from_bytes(
  algorithm : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "SignaturePrivateKeyFromBytes"

///|
#module("effect/Schema")
extern "js" fn ffi_signature_private_key_from_format(
  format : @ffi.Js,
  algorithm : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "SignaturePrivateKeyFromFormat"

///|
#module("effect/Schema")
extern "js" fn ffi_key_agreement_public_key(algorithm : @ffi.Js) -> @ffi.Js = "KeyAgreementPublicKey"

///|
#module("effect/Schema")
extern "js" fn ffi_key_agreement_public_key_from_bytes(
  algorithm : @ffi.Js,
) -> @ffi.Js = "KeyAgreementPublicKeyFromBytes"

///|
#module("effect/Schema")
extern "js" fn ffi_key_agreement_public_key_from_format(
  format : @ffi.Js,
  algorithm : @ffi.Js,
) -> @ffi.Js = "KeyAgreementPublicKeyFromFormat"

///|
#module("effect/Schema")
extern "js" fn ffi_key_agreement_private_key(algorithm : @ffi.Js) -> @ffi.Js = "KeyAgreementPrivateKey"

///|
#module("effect/Schema")
extern "js" fn ffi_key_agreement_private_key_from_bytes(
  algorithm : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "KeyAgreementPrivateKeyFromBytes"

///|
#module("effect/Schema")
extern "js" fn ffi_key_agreement_private_key_from_format(
  format : @ffi.Js,
  algorithm : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "KeyAgreementPrivateKeyFromFormat"

///|
#module("effect/Schema")
extern "js" fn ffi_key_wrap_key(algorithm : @ffi.Js) -> @ffi.Js = "KeyWrapKey"

///|
#module("effect/Schema")
extern "js" fn ffi_key_wrap_key_from_bytes(
  algorithm : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "KeyWrapKeyFromBytes"

///|
#module("effect/Schema")
extern "js" fn ffi_key_wrap_key_from_format(
  format : @ffi.Js,
  algorithm : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "KeyWrapKeyFromFormat"

///|
#module("effect/Schema")
extern "js" fn ffi_key_wrap_public_key(algorithm : @ffi.Js) -> @ffi.Js = "KeyWrapPublicKey"

///|
#module("effect/Schema")
extern "js" fn ffi_key_wrap_public_key_from_format(
  format : @ffi.Js,
  algorithm : @ffi.Js,
) -> @ffi.Js = "KeyWrapPublicKeyFromFormat"

///|
#module("effect/Schema")
extern "js" fn ffi_key_wrap_private_key(algorithm : @ffi.Js) -> @ffi.Js = "KeyWrapPrivateKey"

///|
#module("effect/Schema")
extern "js" fn ffi_key_wrap_private_key_from_format(
  format : @ffi.Js,
  algorithm : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "KeyWrapPrivateKeyFromFormat"

///|
#module("effect/Schema")
extern "js" fn ffi_exit(
  value : @ffi.Js,
  error : @ffi.Js,
  defect : @ffi.Js,
) -> @ffi.Js = "Exit"

///|
#module("effect/Schema")
extern "js" fn ffi_graph(
  type_ : @ffi.Js,
  node : @ffi.Js,
  edge : @ffi.Js,
) -> @ffi.Js = "Graph"

///|
#module("effect/Schema")
extern "js" fn ffi_hash_map(key : @ffi.Js, value : @ffi.Js) -> @ffi.Js = "HashMap"

///|
#module("effect/Schema")
extern "js" fn ffi_hash_set(value : @ffi.Js) -> @ffi.Js = "HashSet"

///|
#module("effect/Schema")
extern "js" fn ffi_option(value : @ffi.Js) -> @ffi.Js = "Option"

///|
#module("effect/Schema")
extern "js" fn ffi_option_from_null_or(schema : @ffi.Js) -> @ffi.Js = "OptionFromNullOr"

///|
#module("effect/Schema")
extern "js" fn ffi_option_from_undefined_or(schema : @ffi.Js) -> @ffi.Js = "OptionFromUndefinedOr"

///|
#module("effect/Schema")
extern "js" fn ffi_option_from_nullish_or(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "OptionFromNullishOr"

///|
#module("effect/Schema")
extern "js" fn ffi_json_from_url_params_field(
  field : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "JsonFromUrlParamsField"

///|
#module("effect/Schema")
extern "js" fn ffi_option_from_optional_key(schema : @ffi.Js) -> @ffi.Js = "OptionFromOptionalKey"

///|
#module("effect/Schema")
extern "js" fn ffi_option_from_optional(schema : @ffi.Js) -> @ffi.Js = "OptionFromOptional"

///|
#module("effect/Schema")
extern "js" fn ffi_option_from_optional_null_or(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "OptionFromOptionalNullOr"

///|
#module("effect/Schema")
extern "js" fn ffi_redacted(value : @ffi.Js, options : @ffi.Js) -> @ffi.Js = "Redacted"

///|
#module("effect/Schema")
extern "js" fn ffi_redacted_from_value(
  value : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "RedactedFromValue"

///|
#module("effect/Schema")
extern "js" fn ffi_result(success : @ffi.Js, failure : @ffi.Js) -> @ffi.Js = "Result"

///|
#module("effect/Schema")
extern "js" fn ffi_class_(identifier : @ffi.Js) -> @ffi.Js = "Class"

///|
#module("effect/Schema")
extern "js" fn ffi_tagged_class(identifier : @ffi.Js) -> @ffi.Js = "TaggedClass"

///|
#module("effect/Schema")
extern "js" fn ffi_error(identifier : @ffi.Js) -> @ffi.Js = "Error"

///|
#module("effect/Schema")
extern "js" fn ffi_tagged_error(identifier : @ffi.Js) -> @ffi.Js = "TaggedError"

///|
#module("effect/Schema")
extern "js" fn ffi_override_to_formatter(to_formatter : @ffi.Js) -> @ffi.Js = "overrideToFormatter"

///|
#module("effect/Schema")
extern "js" fn ffi_to_formatter(schema : @ffi.Js, options : @ffi.Js) -> @ffi.Js = "toFormatter"

///|
#module("effect/Schema")
extern "js" fn ffi_override_to_equivalence(to_equivalence : @ffi.Js) -> @ffi.Js = "overrideToEquivalence"

///|
#module("effect/Schema")
extern "js" fn ffi_to_equivalence(schema : @ffi.Js) -> @ffi.Js = "toEquivalence"

///|
#module("effect/Schema")
extern "js" fn ffi_to_representation(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "toRepresentation"

///|
#module("effect/Schema")
extern "js" fn ffi_to_codec_json(schema : @ffi.Js) -> @ffi.Js = "toCodecJson"

///|
#module("effect/Schema")
extern "js" fn ffi_to_codec_iso(schema : @ffi.Js) -> @ffi.Js = "toCodecIso"

///|
#module("effect/Schema")
extern "js" fn ffi_to_codec_string_tree(schema : @ffi.Js) -> @ffi.Js = "toCodecStringTree"

///|
#module("effect/Schema")
extern "js" fn ffi_to_codec_array_from_single(schema : @ffi.Js) -> @ffi.Js = "toCodecArrayFromSingle"

///|
#module("effect/Schema")
extern "js" fn ffi_to_codec_go_json(schema : @ffi.Js) -> @ffi.Js = "toCodecGoJson"

///|
#module("effect/Schema")
extern "js" fn ffi_to_encoder_xml(
  codec : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "toEncoderXml"

///|
#module("effect/Schema")
extern "js" fn ffi_to_iso(schema : @ffi.Js) -> @ffi.Js = "toIso"

///|
#module("effect/Schema")
extern "js" fn ffi_to_iso_source(schema : @ffi.Js) -> @ffi.Js = "toIsoSource"

///|
#module("effect/Schema")
extern "js" fn ffi_to_iso_focus(schema : @ffi.Js) -> @ffi.Js = "toIsoFocus"

///|
#module("effect/Schema")
extern "js" fn ffi_override_to_codec_iso(
  to : @ffi.Js,
  transformation : @ffi.Js,
) -> @ffi.Js = "overrideToCodecIso"

///|
#module("effect/Schema")
extern "js" fn ffi_to_differ_json_patch(schema : @ffi.Js) -> @ffi.Js = "toDifferJsonPatch"

///|
#module("effect/Schema")
extern "js" fn ffi_tree(node : @ffi.Js) -> @ffi.Js = "Tree"

///|
#module("effect/Schema")
extern "js" fn ffi_resolve_annotations(schema : @ffi.Js) -> @ffi.Js = "resolveAnnotations"

///|
#module("effect/Schema")
extern "js" fn ffi_resolve_annotations_key(schema : @ffi.Js) -> @ffi.Js = "resolveAnnotationsKey"

///|
#module("effect/schema/Model")
extern "js" fn ffi_model_fields(self_ : @ffi.Js) -> @ffi.Js = "fields"

///|
#module("effect/schema/Model")
extern "js" fn ffi_model_override_(value : @ffi.Js) -> @ffi.Js = "Override"

///|
#module("effect/schema/Model")
extern "js" fn ffi_model_generated_by_db(schema : @ffi.Js) -> @ffi.Js = "GeneratedByDb"

///|
#module("effect/schema/Model")
extern "js" fn ffi_model_generated_by_app(schema : @ffi.Js) -> @ffi.Js = "GeneratedByApp"

///|
#module("effect/schema/Model")
extern "js" fn ffi_model_sensitive(schema : @ffi.Js) -> @ffi.Js = "Sensitive"

///|
#module("effect/schema/Model")
extern "js" fn ffi_model_optional_option(schema : @ffi.Js) -> @ffi.Js = "optionalOption"

///|
#module("effect/schema/Model")
extern "js" fn ffi_model_field_option(self_ : @ffi.Js) -> @ffi.Js = "FieldOption"

///|
#module("effect/schema/Model")
extern "js" fn ffi_model_json_from_string(schema : @ffi.Js) -> @ffi.Js = "JsonFromString"

///|
#module("effect/schema/Model")
extern "js" fn ffi_model_uuid_v4_bytes_insert(schema : @ffi.Js) -> @ffi.Js = "UuidV4BytesInsert"

///|
#module("effect/schema/Model")
extern "js" fn ffi_model_uuid_v4_bytes_with_generate(
  schema : @ffi.Js,
) -> @ffi.Js = "UuidV4BytesWithGenerate"

///|
#module("effect/schema/Model")
extern "js" fn ffi_model_uuid_v4_insert(schema : @ffi.Js) -> @ffi.Js = "UuidV4Insert"

///|
#module("effect/schema/Model")
extern "js" fn ffi_model_uuid_v4_with_generate(schema : @ffi.Js) -> @ffi.Js = "UuidV4WithGenerate"

///|
#module("effect/schema/Model")
extern "js" fn ffi_model_uuid_v7_insert(schema : @ffi.Js) -> @ffi.Js = "UuidV7Insert"

///|
#module("effect/schema/Model")
extern "js" fn ffi_model_uuid_v7_with_generate(schema : @ffi.Js) -> @ffi.Js = "UuidV7WithGenerate"

///|
#module("effect/schema/Model")
extern "js" fn ffi_model_class_(identifier : @ffi.Js) -> @ffi.Js = "Class"

///|
#module("effect/schema/Model")
extern "js" fn ffi_model_extract(self_ : @ffi.Js, variant : @ffi.Js) -> @ffi.Js = "extract"

///|
#module("effect/schema/Model")
extern "js" fn ffi_model_field_evolve(self_ : @ffi.Js, f : @ffi.Js) -> @ffi.Js = "fieldEvolve"

///|
#module("effect/schema/Model")
extern "js" fn ffi_model_field_except(keys : @ffi.Js) -> @ffi.Js = "FieldExcept"

///|
#module("effect/schema/Model")
extern "js" fn ffi_model_field_only(keys : @ffi.Js) -> @ffi.Js = "FieldOnly"

///|
#module("effect/schema/Model")
extern "js" fn ffi_model_struct_(fields : @ffi.Js) -> @ffi.Js = "Struct"

///|
#module("effect/schema/Model")
extern "js" fn ffi_model_union(members : @ffi.Js) -> @ffi.Js = "Union"

///|
#module("effect/schema/VariantSchema")
extern "js" fn ffi_variant_schema_is_struct(u : @ffi.Js) -> @ffi.Js = "isStruct"

///|
#module("effect/schema/VariantSchema")
extern "js" fn ffi_variant_schema_is_field(u : @ffi.Js) -> @ffi.Js = "isField"

///|
#module("effect/schema/VariantSchema")
extern "js" fn ffi_variant_schema_fields(self_ : @ffi.Js) -> @ffi.Js = "fields"

///|
#module("effect/schema/VariantSchema")
extern "js" fn ffi_variant_schema_make(options : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/schema/VariantSchema")
extern "js" fn ffi_variant_schema_override_(value : @ffi.Js) -> @ffi.Js = "Override"

///|
#module("effect/schema/VariantSchema")
extern "js" fn ffi_variant_schema_overrideable(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "Overrideable"
