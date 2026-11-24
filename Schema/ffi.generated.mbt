// Generated FFI declarations by scripts/gen-effect.mjs for Schema. Do not edit.

///|
#module("effect/Schema")
extern "js" fn ffi_declare_constructor() -> SchemaDeclareConstructorOut = "declareConstructor"

///|
#module("effect/Schema")
extern "js" fn ffi_reveal_bottom(bottom : @ffi.Js) -> Bottom = "revealBottom"

///|
#module("effect/Schema")
extern "js" fn ffi_annotate(annotations : Bottom) -> SchemaAnnotateOut = "annotate"

///|
#module("effect/Schema")
extern "js" fn ffi_annotate_encoded(
  annotations : Bottom,
) -> SchemaAnnotateEncodedOut = "annotateEncoded"

///|
#module("effect/Schema")
extern "js" fn ffi_annotate_key(annotations : Key) -> SchemaAnnotateKeyOut = "annotateKey"

///|
#module("effect/Schema")
extern "js" fn ffi_reveal_codec(codec : @ffi.Js) -> @ffi.Js = "revealCodec"

///|
#module("effect/Schema")
extern "js" fn ffi_is_schema_error(u : @ffi.Js) -> Bool = "isSchemaError"

///|
#module("effect/Schema")
extern "js" fn ffi_to_standard_schema_v1(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> SchemaToStandardSchemaV1Out = "toStandardSchemaV1"

///|
#module("effect/Schema")
extern "js" fn ffi_to_standard_json_schema_v1(
  self_ : @ffi.Js,
) -> SchemaToStandardJSONSchemaV1Out = "toStandardJSONSchemaV1"

///|
#module("effect/Schema")
extern "js" fn ffi_asserts(schema : @ffi.Js, input : @ffi.Js) -> Unit = "asserts"

///|
extern "js" fn ffi_opts_schema_options(
  errors : @ffi.Js,
  on_excess_property : @ffi.Js,
  disable_checks : @ffi.Js,
  concurrency : @ffi.Js,
  report_input : @ffi.Js,
) -> @ffi.Js =
  #| (errors, onExcessProperty, disableChecks, concurrency, reportInput) => {
  #|   const _o = {};
  #|   if (errors !== undefined) _o["errors"] = errors;
  #|   if (onExcessProperty !== undefined) _o["onExcessProperty"] = onExcessProperty;
  #|   if (disableChecks !== undefined) _o["disableChecks"] = disableChecks;
  #|   if (concurrency !== undefined) _o["concurrency"] = concurrency;
  #|   if (reportInput !== undefined) _o["reportInput"] = reportInput;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/Schema")
extern "js" fn ffi_decode_effect(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> SchemaDecodeEffectOut = "decodeEffect"

///|
#module("effect/Schema")
extern "js" fn ffi_decode_unknown_exit(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> SchemaDecodeUnknownExitOut = "decodeUnknownExit"

///|
#module("effect/Schema")
extern "js" fn ffi_decode_exit(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> SchemaDecodeExitOut = "decodeExit"

///|
#module("effect/Schema")
extern "js" fn ffi_decode_unknown_option(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> SchemaDecodeUnknownOptionOut = "decodeUnknownOption"

///|
#module("effect/Schema")
extern "js" fn ffi_decode_option(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> SchemaDecodeOptionOut = "decodeOption"

///|
#module("effect/Schema")
extern "js" fn ffi_decode_unknown_result(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> SchemaDecodeUnknownResultOut = "decodeUnknownResult"

///|
#module("effect/Schema")
extern "js" fn ffi_decode_result(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> SchemaDecodeResultOut = "decodeResult"

///|
#module("effect/Schema")
extern "js" fn ffi_decode_unknown_promise(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> SchemaDecodeUnknownPromiseOut = "decodeUnknownPromise"

///|
#module("effect/Schema")
extern "js" fn ffi_decode_promise(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> SchemaDecodePromiseOut = "decodePromise"

///|
#module("effect/Schema")
extern "js" fn ffi_decode_sync(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> SchemaDecodeSyncOut = "decodeSync"

///|
#module("effect/Schema")
extern "js" fn ffi_encode_effect(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> SchemaEncodeEffectOut = "encodeEffect"

///|
#module("effect/Schema")
extern "js" fn ffi_encode_unknown_exit(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> SchemaEncodeUnknownExitOut = "encodeUnknownExit"

///|
#module("effect/Schema")
extern "js" fn ffi_encode_exit(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> SchemaEncodeExitOut = "encodeExit"

///|
#module("effect/Schema")
extern "js" fn ffi_encode_unknown_option(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> SchemaEncodeUnknownOptionOut = "encodeUnknownOption"

///|
#module("effect/Schema")
extern "js" fn ffi_encode_option(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> SchemaEncodeOptionOut = "encodeOption"

///|
#module("effect/Schema")
extern "js" fn ffi_encode_unknown_result(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> SchemaEncodeUnknownResultOut = "encodeUnknownResult"

///|
#module("effect/Schema")
extern "js" fn ffi_encode_result(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> SchemaEncodeResultOut = "encodeResult"

///|
#module("effect/Schema")
extern "js" fn ffi_encode_unknown_promise(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> SchemaEncodeUnknownPromiseOut = "encodeUnknownPromise"

///|
#module("effect/Schema")
extern "js" fn ffi_encode_promise(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> SchemaEncodePromiseOut = "encodePromise"

///|
#module("effect/Schema")
extern "js" fn ffi_encode_sync(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> SchemaEncodeSyncOut = "encodeSync"

///|
#module("effect/Schema")
extern "js" fn ffi_from_ast(ast : SchemaAst, options : @ffi.Js) -> Unknown = "make"

///|
#module("effect/Schema")
extern "js" fn ffi_is_schema_2(u : @ffi.Js) -> Bool = "isSchema"

///|
#module("effect/Schema")
extern "js" fn ffi_optional_key(self_ : @ffi.Js) -> OptionalKey = "optionalKey"

///|
#module("effect/Schema")
extern "js" fn ffi_optional_key_required_key(self_ : OptionalKey) -> Unknown = "requiredKey"

///|
#module("effect/Schema")
extern "js" fn ffi_optional_required(self_ : Optional) -> Unknown = "required"

///|
#module("effect/Schema")
extern "js" fn ffi_mutable_key(self_ : @ffi.Js) -> MutableKey = "mutableKey"

///|
#module("effect/Schema")
extern "js" fn ffi_mutable_key_readonly_key(self_ : MutableKey) -> Unknown = "readonlyKey"

///|
#module("effect/Schema")
extern "js" fn ffi_to_type(self_ : @ffi.Js) -> ToType = "toType"

///|
#module("effect/Schema")
extern "js" fn ffi_flip(schema : @ffi.Js) -> SchemaFlipOut = "flip"

///|
#module("effect/Schema")
extern "js" fn ffi_template_literal(parts : @ffi.Js) -> TemplateLiteral = "TemplateLiteral"

///|
#module("effect/Schema")
extern "js" fn ffi_template_literal_parser(
  parts : @ffi.Js,
) -> TemplateLiteralParser = "TemplateLiteralParser"

///|
#module("effect/Schema")
extern "js" fn ffi_enum_(enums : @ffi.Js) -> Enum = "Enum"

///|
#module("effect/Schema")
extern "js" fn ffi_unique_symbol(symbol : Sym) -> UniqueSymbol = "UniqueSymbol"

///|
#module("effect/Schema")
extern "js" fn ffi_fields_assign(fields : NewFields) -> FieldsAssign = "fieldsAssign"

///|
#module("effect/Schema")
extern "js" fn ffi_encode_keys(mapping : @ffi.Js) -> SchemaEncodeKeysOut = "encodeKeys"

///|
#module("effect/Schema")
extern "js" fn ffi_extend_to(
  fields : @ffi.Js,
  derive_ : SchemaDerive,
) -> SchemaExtendToOut = "extendTo"

///|
#module("effect/Schema")
extern "js" fn ffi_struct_with_rest(
  schema : @ffi.Js,
  records : Records,
) -> StructWithRest = "StructWithRest"

///|
#module("effect/Schema")
extern "js" fn ffi_tuple_with_rest(
  schema : @ffi.Js,
  rest : @ffi.Js,
) -> TupleWithRest = "TupleWithRest"

///|
#module("effect/Schema")
extern "js" fn ffi_non_empty_array(self_ : @ffi.Js) -> @ffi.Js = "NonEmptyArray"

///|
#module("effect/Schema")
extern "js" fn ffi_array_ensure(schema : @ffi.Js) -> ArrayEnsure = "ArrayEnsure"

///|
#module("effect/Schema")
extern "js" fn ffi_unique_array(item : @ffi.Js) -> UniqueArray = "UniqueArray"

///|
#module("effect/Schema")
extern "js" fn ffi_mutable(self_ : @ffi.Js) -> Mutable = "mutable"

///|
#module("effect/Schema")
extern "js" fn ffi_undefined_or(self_ : @ffi.Js) -> UndefinedOr = "UndefinedOr"

///|
#module("effect/Schema")
extern "js" fn ffi_nullish_or(self_ : @ffi.Js) -> NullishOr = "NullishOr"

///|
#module("effect/Schema")
extern "js" fn ffi_suspend(f : () -> @ffi.Js) -> Suspend = "suspend"

///|
extern "js" fn ffi_opts_schema_annotations(
  message : @ffi.Js,
  identifier : @ffi.Js,
  expected : @ffi.Js,
  title : @ffi.Js,
  description : @ffi.Js,
  documentation : @ffi.Js,
  read_only : @ffi.Js,
  write_only : @ffi.Js,
  format : @ffi.Js,
  content_encoding : @ffi.Js,
  content_media_type : @ffi.Js,
  http_api_status : @ffi.Js,
) -> @ffi.Js =
  #| (message, identifier, expected, title, description, documentation, readOnly, writeOnly, format, contentEncoding, contentMediaType, httpApiStatus) => {
  #|   const _o = {};
  #|   if (message !== undefined) _o["message"] = message;
  #|   if (identifier !== undefined) _o["identifier"] = identifier;
  #|   if (expected !== undefined) _o["expected"] = expected;
  #|   if (title !== undefined) _o["title"] = title;
  #|   if (description !== undefined) _o["description"] = description;
  #|   if (documentation !== undefined) _o["documentation"] = documentation;
  #|   if (readOnly !== undefined) _o["readOnly"] = readOnly;
  #|   if (writeOnly !== undefined) _o["writeOnly"] = writeOnly;
  #|   if (format !== undefined) _o["format"] = format;
  #|   if (contentEncoding !== undefined) _o["contentEncoding"] = contentEncoding;
  #|   if (contentMediaType !== undefined) _o["contentMediaType"] = contentMediaType;
  #|   if (httpApiStatus !== undefined) _o["httpApiStatus"] = httpApiStatus;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/Schema")
extern "js" fn ffi_refine(
  refinement : SchemaRefinement,
  annotations : @ffi.Js,
) -> SchemaRefineOut = "refine"

///|
#module("effect/Schema")
extern "js" fn ffi_brand(identifier : String) -> SchemaBrandOut = "brand"

///|
#module("effect/Schema")
extern "js" fn ffi_from_brand(
  identifier : SchemaIdentifier,
  ctor : Constructor,
) -> SchemaFromBrandOut = "fromBrand"

///|
#module("effect/Schema")
extern "js" fn ffi_middleware_decoding(
  decode : SchemaDecode,
) -> SchemaMiddlewareDecodingOut = "middlewareDecoding"

///|
#module("effect/Schema")
extern "js" fn ffi_middleware_encoding(
  encode : SchemaEncode,
) -> SchemaMiddlewareEncodingOut = "middlewareEncoding"

///|
#module("effect/Schema")
extern "js" fn ffi_catch_decoding(f : SchemaF) -> SchemaCatchDecodingOut = "catchDecoding"

///|
#module("effect/Schema")
extern "js" fn ffi_catch_decoding_with_context(
  f : SchemaF,
) -> SchemaCatchDecodingWithContextOut = "catchDecodingWithContext"

///|
#module("effect/Schema")
extern "js" fn ffi_catch_encoding(f : SchemaF) -> SchemaCatchEncodingOut = "catchEncoding"

///|
#module("effect/Schema")
extern "js" fn ffi_catch_encoding_with_context(
  f : SchemaF,
) -> SchemaCatchEncodingWithContextOut = "catchEncodingWithContext"

///|
#module("effect/Schema")
extern "js" fn ffi_decode(
  transformation : SchemaTransformation,
) -> SchemaDecodeOut = "decode"

///|
#module("effect/Schema")
extern "js" fn ffi_encode_to(
  to : @ffi.Js,
  transformation : SchemaTransformation,
) -> SchemaEncodeToOut = "encodeTo"

///|
#module("effect/Schema")
extern "js" fn ffi_encode(
  transformation : SchemaTransformation,
) -> SchemaEncodeOut = "encode"

///|
#module("effect/Schema")
extern "js" fn ffi_with_constructor_default(
  default_value : @ffi.Js,
) -> SchemaWithConstructorDefaultOut = "withConstructorDefault"

///|
extern "js" fn ffi_opts_schema_options_2(
  encoding_strategy : @ffi.Js,
) -> @ffi.Js =
  #| (encodingStrategy) => {
  #|   const _o = {};
  #|   if (encodingStrategy !== undefined) _o["encodingStrategy"] = encodingStrategy;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/Schema")
extern "js" fn ffi_with_decoding_default_key(
  default_value : @ffi.Js,
  options : @ffi.Js,
) -> SchemaWithDecodingDefaultKeyOut = "withDecodingDefaultKey"

///|
#module("effect/Schema")
extern "js" fn ffi_with_decoding_default_type_key(
  default_value : @ffi.Js,
  options : @ffi.Js,
) -> SchemaWithDecodingDefaultTypeKeyOut = "withDecodingDefaultTypeKey"

///|
#module("effect/Schema")
extern "js" fn ffi_with_decoding_default(
  default_value : @ffi.Js,
  options : @ffi.Js,
) -> SchemaWithDecodingDefaultOut = "withDecodingDefault"

///|
#module("effect/Schema")
extern "js" fn ffi_with_decoding_default_type(
  default_value : @ffi.Js,
  options : @ffi.Js,
) -> SchemaWithDecodingDefaultTypeOut = "withDecodingDefaultType"

///|
#module("effect/Schema")
extern "js" fn ffi_tag(literal : @ffi.Js) -> Tag = "tag"

///|
#module("effect/Schema")
extern "js" fn ffi_tag_default_omit(
  literal : @ffi.Js,
) -> WithDecodingDefaultKey = "tagDefaultOmit"

///|
#module("effect/Schema")
extern "js" fn ffi_tagged_struct(
  value : @ffi.Js,
  fields : @ffi.Js,
) -> TaggedStruct = "TaggedStruct"

///|
#module("effect/Schema")
extern "js" fn ffi_to_tagged_union(tag : @ffi.Js) -> SchemaToTaggedUnionOut = "toTaggedUnion"

///|
#module("effect/Schema")
extern "js" fn ffi_tagged_union_cases(cases_by_tag : CasesByTag) -> TaggedUnion = "TaggedUnion"

///|
#module("effect/Schema")
extern "js" fn ffi_opaque_() -> SchemaOpaqueOut = "Opaque"

///|
extern "js" fn ffi_opts_schema_annotations_2(
  expected : @ffi.Js,
  title : @ffi.Js,
  description : @ffi.Js,
  documentation : @ffi.Js,
  read_only : @ffi.Js,
  write_only : @ffi.Js,
  format : @ffi.Js,
  content_encoding : @ffi.Js,
  content_media_type : @ffi.Js,
  message : @ffi.Js,
  message_unexpected_key : @ffi.Js,
  identifier : @ffi.Js,
  http_api_status : @ffi.Js,
) -> @ffi.Js =
  #| (expected, title, description, documentation, readOnly, writeOnly, format, contentEncoding, contentMediaType, message, messageUnexpectedKey, identifier, httpApiStatus) => {
  #|   const _o = {};
  #|   if (expected !== undefined) _o["expected"] = expected;
  #|   if (title !== undefined) _o["title"] = title;
  #|   if (description !== undefined) _o["description"] = description;
  #|   if (documentation !== undefined) _o["documentation"] = documentation;
  #|   if (readOnly !== undefined) _o["readOnly"] = readOnly;
  #|   if (writeOnly !== undefined) _o["writeOnly"] = writeOnly;
  #|   if (format !== undefined) _o["format"] = format;
  #|   if (contentEncoding !== undefined) _o["contentEncoding"] = contentEncoding;
  #|   if (contentMediaType !== undefined) _o["contentMediaType"] = contentMediaType;
  #|   if (message !== undefined) _o["message"] = message;
  #|   if (messageUnexpectedKey !== undefined) _o["messageUnexpectedKey"] = messageUnexpectedKey;
  #|   if (identifier !== undefined) _o["identifier"] = identifier;
  #|   if (httpApiStatus !== undefined) _o["httpApiStatus"] = httpApiStatus;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/Schema")
extern "js" fn ffi_instance_of(
  constructor_ : @ffi.Js,
  annotations : @ffi.Js,
) -> InstanceOf = "instanceOf"

///|
#module("effect/Schema")
extern "js" fn ffi_link() -> SchemaLinkOut = "link"

///|
#module("effect/Schema")
extern "js" fn ffi_make_filter_group(
  checks : @ffi.Js,
  annotations : @ffi.Js,
) -> FilterGroup = "makeFilterGroup"

///|
#module("effect/Schema")
extern "js" fn ffi_is_string_finite(annotations : @ffi.Js) -> Filter = "isStringFinite"

///|
#module("effect/Schema")
extern "js" fn ffi_is_string_big_int(annotations : @ffi.Js) -> Filter = "isStringBigInt"

///|
#module("effect/Schema")
extern "js" fn ffi_is_string_symbol(annotations : @ffi.Js) -> Filter = "isStringSymbol"

///|
#module("effect/Schema")
extern "js" fn ffi_is_uuid(version : @ffi.Js, annotations : @ffi.Js) -> Filter = "isUUID"

///|
#module("effect/Schema")
extern "js" fn ffi_is_guid(annotations : @ffi.Js) -> Filter = "isGUID"

///|
#module("effect/Schema")
extern "js" fn ffi_is_ulid(annotations : @ffi.Js) -> Filter = "isULID"

///|
#module("effect/Schema")
extern "js" fn ffi_is_ascii(annotations : @ffi.Js) -> Filter = "isAscii"

///|
#module("effect/Schema")
extern "js" fn ffi_is_base64(annotations : @ffi.Js) -> Filter = "isBase64"

///|
#module("effect/Schema")
extern "js" fn ffi_is_base64_url(annotations : @ffi.Js) -> Filter = "isBase64Url"

///|
#module("effect/Schema")
extern "js" fn ffi_is_starting_with(
  starts_with : String,
  annotations : @ffi.Js,
) -> Filter = "isStartingWith"

///|
#module("effect/Schema")
extern "js" fn ffi_is_ending_with(
  ends_with : String,
  annotations : @ffi.Js,
) -> Filter = "isEndingWith"

///|
#module("effect/Schema")
extern "js" fn ffi_is_including(
  includes : String,
  annotations : @ffi.Js,
) -> Filter = "isIncluding"

///|
#module("effect/Schema")
extern "js" fn ffi_is_uppercased(annotations : @ffi.Js) -> Filter = "isUppercased"

///|
#module("effect/Schema")
extern "js" fn ffi_is_lowercased(annotations : @ffi.Js) -> Filter = "isLowercased"

///|
#module("effect/Schema")
extern "js" fn ffi_is_capitalized(annotations : @ffi.Js) -> Filter = "isCapitalized"

///|
#module("effect/Schema")
extern "js" fn ffi_is_uncapitalized(annotations : @ffi.Js) -> Filter = "isUncapitalized"

///|
#module("effect/Schema")
extern "js" fn ffi_is_finite(annotations : @ffi.Js) -> Filter = "isFinite"

///|
#module("effect/Schema")
extern "js" fn ffi_make_is_greater_than(
  options : @ffi.Js,
) -> SchemaMakeIsGreaterThanOut = "makeIsGreaterThan"

///|
#module("effect/Schema")
extern "js" fn ffi_make_is_greater_than_or_equal_to(
  options : @ffi.Js,
) -> SchemaMakeIsGreaterThanOrEqualToOut = "makeIsGreaterThanOrEqualTo"

///|
#module("effect/Schema")
extern "js" fn ffi_make_is_less_than(
  options : @ffi.Js,
) -> SchemaMakeIsLessThanOut = "makeIsLessThan"

///|
#module("effect/Schema")
extern "js" fn ffi_make_is_less_than_or_equal_to(
  options : @ffi.Js,
) -> SchemaMakeIsLessThanOrEqualToOut = "makeIsLessThanOrEqualTo"

///|
#module("effect/Schema")
extern "js" fn ffi_make_is_between(
  derive_options : @ffi.Js,
) -> SchemaMakeIsBetweenOut = "makeIsBetween"

///|
#module("effect/Schema")
extern "js" fn ffi_make_is_multiple_of(
  options : @ffi.Js,
) -> SchemaMakeIsMultipleOfOut = "makeIsMultipleOf"

///|
#module("effect/Schema")
extern "js" fn ffi_is_greater_than_or_equal_to(
  minimum : Double,
  annotations : @ffi.Js,
) -> Filter = "isGreaterThanOrEqualTo"

///|
#module("effect/Schema")
extern "js" fn ffi_is_less_than(
  exclusive_maximum : Double,
  annotations : @ffi.Js,
) -> Filter = "isLessThan"

///|
#module("effect/Schema")
extern "js" fn ffi_is_less_than_or_equal_to(
  maximum : Double,
  annotations : @ffi.Js,
) -> Filter = "isLessThanOrEqualTo"

///|
#module("effect/Schema")
extern "js" fn ffi_is_multiple_of(
  divisor : Double,
  annotations : @ffi.Js,
) -> Filter = "isMultipleOf"

///|
#module("effect/Schema")
extern "js" fn ffi_is_int32(annotations : @ffi.Js) -> FilterGroup = "isInt32"

///|
#module("effect/Schema")
extern "js" fn ffi_is_uint32(annotations : @ffi.Js) -> FilterGroup = "isUint32"

///|
extern "js" fn ffi_gen_date_from_ms(ms : Double) -> @ffi.Js =
  #| (ms) => new Date(ms)

///|
#module("effect/Schema")
extern "js" fn ffi_is_greater_than_date(
  exclusive_minimum : @ffi.Js,
  annotations : @ffi.Js,
) -> Filter = "isGreaterThanDate"

///|
#module("effect/Schema")
extern "js" fn ffi_is_greater_than_or_equal_to_date(
  minimum : @ffi.Js,
  annotations : @ffi.Js,
) -> Filter = "isGreaterThanOrEqualToDate"

///|
#module("effect/Schema")
extern "js" fn ffi_is_less_than_date(
  exclusive_maximum : @ffi.Js,
  annotations : @ffi.Js,
) -> Filter = "isLessThanDate"

///|
#module("effect/Schema")
extern "js" fn ffi_is_less_than_or_equal_to_date(
  maximum : @ffi.Js,
  annotations : @ffi.Js,
) -> Filter = "isLessThanOrEqualToDate"

///|
extern "js" fn ffi_opts_schema_options_3(
  minimum : @ffi.Js,
  maximum : @ffi.Js,
  exclusive_minimum : @ffi.Js,
  exclusive_maximum : @ffi.Js,
) -> @ffi.Js =
  #| (minimum, maximum, exclusiveMinimum, exclusiveMaximum) => {
  #|   const _o = {};
  #|   if (minimum !== undefined) _o["minimum"] = minimum;
  #|   if (maximum !== undefined) _o["maximum"] = maximum;
  #|   if (exclusiveMinimum !== undefined) _o["exclusiveMinimum"] = exclusiveMinimum;
  #|   if (exclusiveMaximum !== undefined) _o["exclusiveMaximum"] = exclusiveMaximum;
  #|   return _o;
  #| }

///|
#module("effect/Schema")
extern "js" fn ffi_is_between_date(
  options : @ffi.Js,
  annotations : @ffi.Js,
) -> Filter = "isBetweenDate"

///|
#module("effect/Schema")
extern "js" fn ffi_is_greater_than_big_int(
  exclusive_minimum : @ffi.Js,
  annotations : @ffi.Js,
) -> Filter = "isGreaterThanBigInt"

///|
#module("effect/Schema")
extern "js" fn ffi_is_greater_than_or_equal_to_big_int(
  minimum : @ffi.Js,
  annotations : @ffi.Js,
) -> Filter = "isGreaterThanOrEqualToBigInt"

///|
#module("effect/Schema")
extern "js" fn ffi_is_less_than_big_int(
  exclusive_maximum : @ffi.Js,
  annotations : @ffi.Js,
) -> Filter = "isLessThanBigInt"

///|
#module("effect/Schema")
extern "js" fn ffi_is_less_than_or_equal_to_big_int(
  maximum : @ffi.Js,
  annotations : @ffi.Js,
) -> Filter = "isLessThanOrEqualToBigInt"

///|
#module("effect/Schema")
extern "js" fn ffi_is_between_big_int(
  options : @ffi.Js,
  annotations : @ffi.Js,
) -> Filter = "isBetweenBigInt"

///|
#module("effect/Schema")
extern "js" fn ffi_is_between_length(
  minimum : Int32,
  maximum : Int32,
  annotations : @ffi.Js,
) -> Filter = "isBetweenLength"

///|
#module("effect/Schema")
extern "js" fn ffi_is_min_code_points(
  min_code_points : Int32,
  annotations : @ffi.Js,
) -> Filter = "isMinCodePoints"

///|
#module("effect/Schema")
extern "js" fn ffi_is_max_code_points(
  max_code_points : Int32,
  annotations : @ffi.Js,
) -> Filter = "isMaxCodePoints"

///|
#module("effect/Schema")
extern "js" fn ffi_is_between_code_points(
  minimum : Int32,
  maximum : Int32,
  annotations : @ffi.Js,
) -> Filter = "isBetweenCodePoints"

///|
#module("effect/Schema")
extern "js" fn ffi_is_min_size(
  min_size : Int32,
  annotations : @ffi.Js,
) -> Filter = "isMinSize"

///|
#module("effect/Schema")
extern "js" fn ffi_is_max_size(
  max_size : Int32,
  annotations : @ffi.Js,
) -> Filter = "isMaxSize"

///|
#module("effect/Schema")
extern "js" fn ffi_is_between_size(
  minimum : Int32,
  maximum : Int32,
  annotations : @ffi.Js,
) -> Filter = "isBetweenSize"

///|
#module("effect/Schema")
extern "js" fn ffi_is_min_properties(
  min_properties : Int32,
  annotations : @ffi.Js,
) -> Filter = "isMinProperties"

///|
#module("effect/Schema")
extern "js" fn ffi_is_max_properties(
  max_properties : Int32,
  annotations : @ffi.Js,
) -> Filter = "isMaxProperties"

///|
#module("effect/Schema")
extern "js" fn ffi_is_between_properties(
  minimum : Int32,
  maximum : Int32,
  annotations : @ffi.Js,
) -> Filter = "isBetweenProperties"

///|
#module("effect/Schema")
extern "js" fn ffi_is_property_names(
  key_schema : Constraint,
  annotations : @ffi.Js,
) -> Filter = "isPropertyNames"

///|
#module("effect/Schema")
extern "js" fn ffi_is_unique(annotations : @ffi.Js) -> Filter = "isUnique"

///|
#module("effect/Schema")
extern "js" fn ffi_is_unique_key(annotations : @ffi.Js) -> Filter = "isUniqueKey"

///|
extern "js" fn ffi_opts_schema_options_4(
  include_stack : @ffi.Js,
  exclude_cause : @ffi.Js,
) -> @ffi.Js =
  #| (includeStack, excludeCause) => {
  #|   const _o = {};
  #|   if (includeStack !== undefined) _o["includeStack"] = includeStack;
  #|   if (excludeCause !== undefined) _o["excludeCause"] = excludeCause;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/Schema")
extern "js" fn ffi_error_instance(options : @ffi.Js) -> ErrorInstance = "ErrorInstance"

///|
#module("effect/Schema")
extern "js" fn ffi_defect(options : @ffi.Js) -> Defect = "Defect"

///|
#module("effect/Schema")
extern "js" fn ffi_readonly_map(
  key : @ffi.Js,
  value : @ffi.Js,
) -> SchemaReadonlyMapOut = "ReadonlyMap"

///|
#module("effect/Schema")
extern "js" fn ffi_readonly_set(value : @ffi.Js) -> SchemaReadonlySetOut = "ReadonlySet"

///|
#module("effect/Schema")
extern "js" fn ffi_from_form_data(schema : @ffi.Js) -> FromFormData = "fromFormData"

///|
#module("effect/Schema")
extern "js" fn ffi_from_url_search_params(
  schema : @ffi.Js,
) -> FromURLSearchParams = "fromURLSearchParams"

///|
#module("effect/Schema")
extern "js" fn ffi_is_greater_than_big_decimal(
  exclusive_minimum : BigDecimal,
  annotations : @ffi.Js,
) -> Filter = "isGreaterThanBigDecimal"

///|
#module("effect/Schema")
extern "js" fn ffi_is_greater_than_or_equal_to_big_decimal(
  minimum : BigDecimal,
  annotations : @ffi.Js,
) -> Filter = "isGreaterThanOrEqualToBigDecimal"

///|
#module("effect/Schema")
extern "js" fn ffi_is_less_than_big_decimal(
  exclusive_maximum : BigDecimal,
  annotations : @ffi.Js,
) -> Filter = "isLessThanBigDecimal"

///|
#module("effect/Schema")
extern "js" fn ffi_is_less_than_or_equal_to_big_decimal(
  maximum : BigDecimal,
  annotations : @ffi.Js,
) -> Filter = "isLessThanOrEqualToBigDecimal"

///|
#module("effect/Schema")
extern "js" fn ffi_is_between_big_decimal(
  options : @ffi.Js,
  annotations : @ffi.Js,
) -> Filter = "isBetweenBigDecimal"

///|
#module("effect/Schema")
extern "js" fn ffi_cause_reason(
  error : @ffi.Js,
  defect : @ffi.Js,
) -> CauseReason = "CauseReason"

///|
#module("effect/Schema")
extern "js" fn ffi_cause(error : @ffi.Js, defect : @ffi.Js) -> Cause = "Cause"

///|
#module("effect/Schema")
extern "js" fn ffi_chunk(value : @ffi.Js) -> @ffi.Js = "Chunk"

///|
#module("effect/Schema")
extern "js" fn ffi_mac_key(algorithm : @ffi.Js) -> MacKey = "MacKey"

///|
extern "js" fn ffi_opts_schema_options_5(allow_encode : @ffi.Js) -> @ffi.Js =
  #| (allowEncode) => {
  #|   const _o = {};
  #|   if (allowEncode !== undefined) _o["allowEncode"] = allowEncode;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/Schema")
extern "js" fn ffi_mac_key_from_bytes(
  algorithm : @ffi.Js,
  options : @ffi.Js,
) -> DecodeTo = "MacKeyFromBytes"

///|
#module("effect/Schema")
extern "js" fn ffi_mac_key_from_format(
  format : Format,
  algorithm : @ffi.Js,
  options : @ffi.Js,
) -> DecodeTo = "MacKeyFromFormat"

///|
#module("effect/Schema")
extern "js" fn ffi_aead_key(algorithm : @ffi.Js) -> AeadKey = "AeadKey"

///|
#module("effect/Schema")
extern "js" fn ffi_aead_key_from_bytes(
  algorithm : @ffi.Js,
  options : @ffi.Js,
) -> DecodeTo = "AeadKeyFromBytes"

///|
#module("effect/Schema")
extern "js" fn ffi_aead_key_from_format(
  format : Format,
  algorithm : @ffi.Js,
  options : @ffi.Js,
) -> DecodeTo = "AeadKeyFromFormat"

///|
#module("effect/Schema")
extern "js" fn ffi_cipher_key(algorithm : @ffi.Js) -> CipherKey = "CipherKey"

///|
#module("effect/Schema")
extern "js" fn ffi_cipher_key_from_bytes(
  algorithm : @ffi.Js,
  options : @ffi.Js,
) -> DecodeTo = "CipherKeyFromBytes"

///|
#module("effect/Schema")
extern "js" fn ffi_cipher_key_from_format(
  format : Format,
  algorithm : @ffi.Js,
  options : @ffi.Js,
) -> DecodeTo = "CipherKeyFromFormat"

///|
#module("effect/Schema")
extern "js" fn ffi_signature_public_key(
  algorithm : @ffi.Js,
) -> SignaturePublicKey = "SignaturePublicKey"

///|
#module("effect/Schema")
extern "js" fn ffi_signature_public_key_from_bytes(
  algorithm : @ffi.Js,
) -> DecodeTo = "SignaturePublicKeyFromBytes"

///|
#module("effect/Schema")
extern "js" fn ffi_signature_public_key_from_format(
  format : Format,
  algorithm : @ffi.Js,
) -> DecodeTo = "SignaturePublicKeyFromFormat"

///|
#module("effect/Schema")
extern "js" fn ffi_signature_private_key(
  algorithm : @ffi.Js,
) -> SignaturePrivateKey = "SignaturePrivateKey"

///|
#module("effect/Schema")
extern "js" fn ffi_signature_private_key_from_bytes(
  algorithm : @ffi.Js,
  options : @ffi.Js,
) -> DecodeTo = "SignaturePrivateKeyFromBytes"

///|
#module("effect/Schema")
extern "js" fn ffi_signature_private_key_from_format(
  format : Format,
  algorithm : @ffi.Js,
  options : @ffi.Js,
) -> DecodeTo = "SignaturePrivateKeyFromFormat"

///|
#module("effect/Schema")
extern "js" fn ffi_key_agreement_public_key(
  algorithm : @ffi.Js,
) -> KeyAgreementPublicKey = "KeyAgreementPublicKey"

///|
#module("effect/Schema")
extern "js" fn ffi_key_agreement_public_key_from_bytes(
  algorithm : @ffi.Js,
) -> DecodeTo = "KeyAgreementPublicKeyFromBytes"

///|
#module("effect/Schema")
extern "js" fn ffi_key_agreement_public_key_from_format(
  format : Format,
  algorithm : @ffi.Js,
) -> DecodeTo = "KeyAgreementPublicKeyFromFormat"

///|
#module("effect/Schema")
extern "js" fn ffi_key_agreement_private_key(
  algorithm : @ffi.Js,
) -> KeyAgreementPrivateKey = "KeyAgreementPrivateKey"

///|
#module("effect/Schema")
extern "js" fn ffi_key_agreement_private_key_from_bytes(
  algorithm : @ffi.Js,
  options : @ffi.Js,
) -> DecodeTo = "KeyAgreementPrivateKeyFromBytes"

///|
#module("effect/Schema")
extern "js" fn ffi_key_agreement_private_key_from_format(
  format : Format,
  algorithm : @ffi.Js,
  options : @ffi.Js,
) -> DecodeTo = "KeyAgreementPrivateKeyFromFormat"

///|
#module("effect/Schema")
extern "js" fn ffi_key_wrap_key(algorithm : @ffi.Js) -> KeyWrapKey = "KeyWrapKey"

///|
#module("effect/Schema")
extern "js" fn ffi_key_wrap_key_from_bytes(
  algorithm : @ffi.Js,
  options : @ffi.Js,
) -> DecodeTo = "KeyWrapKeyFromBytes"

///|
#module("effect/Schema")
extern "js" fn ffi_key_wrap_key_from_format(
  format : Format,
  algorithm : @ffi.Js,
  options : @ffi.Js,
) -> DecodeTo = "KeyWrapKeyFromFormat"

///|
#module("effect/Schema")
extern "js" fn ffi_key_wrap_public_key(algorithm : @ffi.Js) -> KeyWrapPublicKey = "KeyWrapPublicKey"

///|
#module("effect/Schema")
extern "js" fn ffi_key_wrap_public_key_from_format(
  format : Format,
  algorithm : @ffi.Js,
) -> DecodeTo = "KeyWrapPublicKeyFromFormat"

///|
#module("effect/Schema")
extern "js" fn ffi_key_wrap_private_key(
  algorithm : @ffi.Js,
) -> KeyWrapPrivateKey = "KeyWrapPrivateKey"

///|
#module("effect/Schema")
extern "js" fn ffi_key_wrap_private_key_from_format(
  format : Format,
  algorithm : @ffi.Js,
  options : @ffi.Js,
) -> DecodeTo = "KeyWrapPrivateKeyFromFormat"

///|
#module("effect/Schema")
extern "js" fn ffi_exit(
  value : @ffi.Js,
  error : @ffi.Js,
  defect : @ffi.Js,
) -> Exit = "Exit"

///|
#module("effect/Schema")
extern "js" fn ffi_graph(
  type_ : String,
  node : @ffi.Js,
  edge : @ffi.Js,
) -> Graph = "Graph"

///|
#module("effect/Schema")
extern "js" fn ffi_hash_map(key : @ffi.Js, value : @ffi.Js) -> HashMap = "HashMap"

///|
#module("effect/Schema")
extern "js" fn ffi_hash_set(value : @ffi.Js) -> HashSet = "HashSet"

///|
#module("effect/Schema")
extern "js" fn ffi_option(value : @ffi.Js) -> @ffi.Js = "Option"

///|
#module("effect/Schema")
extern "js" fn ffi_option_from_null_or(schema : @ffi.Js) -> OptionFromNullOr = "OptionFromNullOr"

///|
#module("effect/Schema")
extern "js" fn ffi_option_from_undefined_or(
  schema : @ffi.Js,
) -> OptionFromUndefinedOr = "OptionFromUndefinedOr"

///|
#module("effect/Schema")
extern "js" fn ffi_option_from_nullish_or(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> OptionFromNullishOr = "OptionFromNullishOr"

///|
#module("effect/Schema")
extern "js" fn ffi_json_from_url_params_field(
  field : String,
  options : @ffi.Js,
) -> JsonFromUrlParamsField = "JsonFromUrlParamsField"

///|
#module("effect/Schema")
extern "js" fn ffi_option_from_optional_key(
  schema : @ffi.Js,
) -> OptionFromOptionalKey = "OptionFromOptionalKey"

///|
#module("effect/Schema")
extern "js" fn ffi_option_from_optional(schema : @ffi.Js) -> OptionFromOptional = "OptionFromOptional"

///|
extern "js" fn ffi_opts_schema_options_6(on_none_encoding : @ffi.Js) -> @ffi.Js =
  #| (onNoneEncoding) => {
  #|   const _o = {};
  #|   if (onNoneEncoding !== undefined) _o["onNoneEncoding"] = onNoneEncoding;
  #|   return _o;
  #| }

///|
#module("effect/Schema")
extern "js" fn ffi_option_from_optional_null_or(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> OptionFromOptionalNullOr = "OptionFromOptionalNullOr"

///|
extern "js" fn ffi_opts_schema_options_7(
  label : @ffi.Js,
  disallow_json_encode : @ffi.Js,
) -> @ffi.Js =
  #| (label, disallowJsonEncode) => {
  #|   const _o = {};
  #|   if (label !== undefined) _o["label"] = label;
  #|   if (disallowJsonEncode !== undefined) _o["disallowJsonEncode"] = disallowJsonEncode;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/Schema")
extern "js" fn ffi_redacted(
  value : @ffi.Js,
  options : @ffi.Js,
) -> RedactedSecret = "Redacted"

///|
extern "js" fn ffi_opts_schema_options_8(
  label : @ffi.Js,
  disallow_encode : @ffi.Js,
) -> @ffi.Js =
  #| (label, disallowEncode) => {
  #|   const _o = {};
  #|   if (label !== undefined) _o["label"] = label;
  #|   if (disallowEncode !== undefined) _o["disallowEncode"] = disallowEncode;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/Schema")
extern "js" fn ffi_redacted_from_value(
  value : @ffi.Js,
  options : @ffi.Js,
) -> RedactedFromValue = "RedactedFromValue"

///|
#module("effect/Schema")
extern "js" fn ffi_result(success : @ffi.Js, failure : @ffi.Js) -> @ffi.Js = "Result"

///|
#module("effect/Schema")
extern "js" fn ffi_class_(identifier : String) -> SchemaClassOut = "Class"

///|
#module("effect/Schema")
extern "js" fn ffi_tagged_class(identifier : @ffi.Js) -> SchemaTaggedClassOut = "TaggedClass"

///|
#module("effect/Schema")
extern "js" fn ffi_error(identifier : String) -> SchemaErrorOut = "Error"

///|
#module("effect/Schema")
extern "js" fn ffi_tagged_error(identifier : @ffi.Js) -> SchemaTaggedErrorOut = "TaggedError"

///|
#module("effect/Schema")
extern "js" fn ffi_override_to_formatter(
  to_formatter : () -> @ffi.Js,
) -> SchemaOverrideToFormatterOut = "overrideToFormatter"

///|
#module("effect/Schema")
extern "js" fn ffi_to_formatter(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> Formatter = "toFormatter"

///|
#module("effect/Schema")
extern "js" fn ffi_override_to_equivalence(
  to_equivalence : () -> @ffi.Js,
) -> SchemaOverrideToEquivalenceOut = "overrideToEquivalence"

///|
#module("effect/Schema")
extern "js" fn ffi_to_equivalence(schema : @ffi.Js) -> Equivalence = "toEquivalence"

///|
#module("effect/Schema")
extern "js" fn ffi_to_representation(
  schema : Constraint,
  options : @ffi.Js,
) -> Document = "toRepresentation"

///|
#module("effect/Schema")
extern "js" fn ffi_to_codec_json(schema : @ffi.Js) -> ToCodecJson = "toCodecJson"

///|
#module("effect/Schema")
extern "js" fn ffi_to_codec_iso(schema : @ffi.Js) -> @ffi.Js = "toCodecIso"

///|
#module("effect/Schema")
extern "js" fn ffi_to_codec_string_tree(schema : @ffi.Js) -> ToCodecStringTree = "toCodecStringTree"

///|
#module("effect/Schema")
extern "js" fn ffi_to_codec_array_from_single(
  schema : @ffi.Js,
) -> ToCodecArrayFromSingle = "toCodecArrayFromSingle"

///|
#module("effect/Schema")
extern "js" fn ffi_to_codec_go_json(schema : @ffi.Js) -> ToCodecGoJson = "toCodecGoJson"

///|
extern "js" fn ffi_opts_schema_options_9(
  root_name : @ffi.Js,
  array_item_name : @ffi.Js,
  pretty : @ffi.Js,
  indent : @ffi.Js,
  sort_keys : @ffi.Js,
) -> @ffi.Js =
  #| (rootName, arrayItemName, pretty, indent, sortKeys) => {
  #|   const _o = {};
  #|   if (rootName !== undefined) _o["rootName"] = rootName;
  #|   if (arrayItemName !== undefined) _o["arrayItemName"] = arrayItemName;
  #|   if (pretty !== undefined) _o["pretty"] = pretty;
  #|   if (indent !== undefined) _o["indent"] = indent;
  #|   if (sortKeys !== undefined) _o["sortKeys"] = sortKeys;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/Schema")
extern "js" fn ffi_to_encoder_xml(
  codec : @ffi.Js,
  options : @ffi.Js,
) -> SchemaToEncoderXmlOut = "toEncoderXml"

///|
#module("effect/Schema")
extern "js" fn ffi_to_iso(schema : @ffi.Js) -> Iso = "toIso"

///|
#module("effect/Schema")
extern "js" fn ffi_to_iso_source(schema : @ffi.Js) -> Iso = "toIsoSource"

///|
#module("effect/Schema")
extern "js" fn ffi_to_iso_focus(schema : @ffi.Js) -> Iso = "toIsoFocus"

///|
#module("effect/Schema")
extern "js" fn ffi_override_to_codec_iso(
  to : @ffi.Js,
  transformation : SchemaTransformation,
) -> SchemaOverrideToCodecIsoOut = "overrideToCodecIso"

///|
#module("effect/Schema")
extern "js" fn ffi_to_differ_json_patch(schema : @ffi.Js) -> Differ = "toDifferJsonPatch"

///|
#module("effect/Schema")
extern "js" fn ffi_tree(node : @ffi.Js) -> Union = "Tree"

///|
#module("effect/Schema")
extern "js" fn ffi_resolve_annotations(schema : @ffi.Js) -> @ffi.Js = "resolveAnnotations"

///|
#module("effect/Schema")
extern "js" fn ffi_resolve_annotations_key(schema : @ffi.Js) -> @ffi.Js = "resolveAnnotationsKey"

///|
#module("effect/schema/Model")
extern "js" fn ffi_model_fields(self_ : @ffi.Js) -> ModelFieldsOut = "fields"

///|
#module("effect/schema/Model")
extern "js" fn ffi_model_override_(value : @ffi.Js) -> ModelOverrideOut = "Override"

///|
#module("effect/schema/Model")
extern "js" fn ffi_model_generated_by_db(schema : @ffi.Js) -> GeneratedByDb = "GeneratedByDb"

///|
#module("effect/schema/Model")
extern "js" fn ffi_model_generated_by_app(schema : @ffi.Js) -> GeneratedByApp = "GeneratedByApp"

///|
#module("effect/schema/Model")
extern "js" fn ffi_model_sensitive(schema : @ffi.Js) -> Sensitive = "Sensitive"

///|
#module("effect/schema/Model")
extern "js" fn ffi_model_optional_option(schema : @ffi.Js) -> OptionalOption = "optionalOption"

///|
#module("effect/schema/Model")
extern "js" fn ffi_model_field_option(self_ : @ffi.Js) -> ModelFieldOptionOut = "FieldOption"

///|
#module("effect/schema/Model")
extern "js" fn ffi_model_json_from_string(schema : @ffi.Js) -> JsonFromString = "JsonFromString"

///|
#module("effect/schema/Model")
extern "js" fn ffi_model_uuid_v4_bytes_insert(
  schema : Brand,
) -> UuidV4BytesInsert = "UuidV4BytesInsert"

///|
#module("effect/schema/Model")
extern "js" fn ffi_model_uuid_v4_bytes_with_generate(
  schema : Brand,
) -> WithConstructorDefault = "UuidV4BytesWithGenerate"

///|
#module("effect/schema/Model")
extern "js" fn ffi_model_uuid_v4_insert(schema : Brand) -> UuidV4Insert = "UuidV4Insert"

///|
#module("effect/schema/Model")
extern "js" fn ffi_model_uuid_v4_with_generate(
  schema : Brand,
) -> WithConstructorDefault = "UuidV4WithGenerate"

///|
#module("effect/schema/Model")
extern "js" fn ffi_model_uuid_v7_insert(schema : Brand) -> UuidV7Insert = "UuidV7Insert"

///|
#module("effect/schema/Model")
extern "js" fn ffi_model_uuid_v7_with_generate(
  schema : Brand,
) -> WithConstructorDefault = "UuidV7WithGenerate"

///|
#module("effect/schema/Model")
extern "js" fn ffi_model_class_(identifier : String) -> ModelClassOut = "Class"

///|
#module("effect/schema/Model")
extern "js" fn ffi_model_extract(
  self_ : @ffi.Js,
  variant : String,
) -> ModelExtractOut = "extract"

///|
#module("effect/schema/Model")
extern "js" fn ffi_model_field_evolve(self_ : @ffi.Js, f : Mapping) -> FieldRaw = "fieldEvolve"

///|
#module("effect/schema/Model")
extern "js" fn ffi_model_field_except(keys : @ffi.Js) -> ModelFieldExceptOut = "FieldExcept"

///|
#module("effect/schema/Model")
extern "js" fn ffi_model_field_only(keys : @ffi.Js) -> ModelFieldOnlyOut = "FieldOnly"

///|
#module("effect/schema/Model")
extern "js" fn ffi_model_struct_(fields : ModelFields) -> Struct = "Struct"

///|
#module("effect/schema/Model")
extern "js" fn ffi_model_union(members : Members) -> Union = "Union"

///|
#module("effect/schema/VariantSchema")
extern "js" fn ffi_variant_schema_is_struct(u : @ffi.Js) -> Bool = "isStruct"

///|
#module("effect/schema/VariantSchema")
extern "js" fn ffi_variant_schema_is_field(u : @ffi.Js) -> Bool = "isField"

///|
#module("effect/schema/VariantSchema")
extern "js" fn ffi_variant_schema_fields(
  self_ : @ffi.Js,
) -> VariantSchemaFieldsOut = "fields"

///|
#module("effect/schema/VariantSchema")
extern "js" fn ffi_variant_schema_make(
  options : VariantSchemaOptionsHandle,
) -> VariantSchemaMakeOut = "make"

///|
#module("effect/schema/VariantSchema")
extern "js" fn ffi_variant_schema_override_(
  value : @ffi.Js,
) -> VariantSchemaOverrideOut = "Override"

///|
#module("effect/schema/VariantSchema")
extern "js" fn ffi_variant_schema_overrideable(
  schema : @ffi.Js,
  options : VariantSchemaOptionsHandle,
) -> Overrideable = "Overrideable"
