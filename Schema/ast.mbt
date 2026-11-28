// AST & Representation inspection, JSON IR serialization/revival, and JSON Schema import.

///|
/// Opaque Effect `SchemaAST.AST` handle.
#external
pub type SchemaAst

///|
/// Access the underlying Effect `SchemaAst` of a `Schema`.
///
/// - **Extension**: Schema AST accessor in `opraying/effect/Schema`.
pub fn[T, Enc] Schema::ast(self : Schema[T, Enc]) -> SchemaAst {
  ffi_schema_ast(@ffi.js(self)).cast()
}

///|
/// Access the underlying Effect `SchemaAst` of a `SchemaWith`.
///
/// - **Extension**: SchemaWith AST accessor in `opraying/effect/Schema`.
pub fn[T, Enc, RD, RE] SchemaWith::ast(
  self : SchemaWith[T, Enc, RD, RE],
) -> SchemaAst {
  ffi_schema_ast(@ffi.js(self)).cast()
}

///|
/// Read the Effect AST node tag (e.g. `"String"`, `"Number"`, `"Objects"`,
/// `"Arrays"`, `"Union"`, `"Declaration"`, `"Suspend"`).
///
/// - **Extension**: SchemaAst tag inspector in `opraying/effect/Schema`.
pub fn SchemaAst::tag(self : SchemaAst) -> String {
  ffi_ast_tag(@ffi.js(self))
}

///|
/// Read JSON-serializable annotations attached to a `SchemaAst` node.
///
/// - **Extension**: SchemaAst annotations inspector in `opraying/effect/Schema`.
pub fn SchemaAst::annotations(self : SchemaAst) -> Json {
  js_to_json(ffi_ast_annotations(@ffi.js(self)))
}

///|
/// Reconstruct a runtime `Schema[Unknown, Unknown]` directly from a `SchemaAst`
/// (`Schema.make`).
///
/// - **Upstream**: `effect/Schema.make`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#make
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L2341
pub fn from_ast(ast : SchemaAst) -> Schema[Unknown, Unknown] {
  make(ffi_schema_make_from_ast(@ffi.js(ast)))
}

///|
/// Lower the encoded side of a schema into Effect's canonical `SchemaRepresentation`
/// JSON IR (`{ representation: { _tag, ... }, references: { ... } }`) so MoonBit
/// code can inspect, analyze, compile (to SQL/UI/docs), or rewrite the schema AST.
/// Raises `SchemaError` if any AST node or custom filter cannot be serialized into
/// a `SchemaRepresentation` document (e.g. custom `make_filter`, `declare_type`, or `uint8_array`).
///
/// - **Extension**: `SchemaRepresentation.toRepresentation` + `toJson` bridge in `opraying/effect/Schema`.
pub fn[T, Enc] Schema::to_representation(
  self : Schema[T, Enc],
) -> Json raise SchemaError {
  let encoded_ast = ffi_schema_ast(ffi_to_encoded(@ffi.js(self)))
  let res = ffi_to_representation_try(
    ffi_sr_to_representation, ffi_sr_to_json, encoded_ast,
  )
  if ffi_sync_ok(res) {
    js_to_json(ffi_sync_val(res))
  } else {
    raise SchemaError(message=ffi_sync_err(res))
  }
}

///|
fn payload_num_schema(key : String) -> @ffi.Js {
  let f = @ffi.ffi_obj_new()
  @ffi.ffi_obj_set(f, key, primitive("Number"))
  ffi_struct(f)
}

///|
fn payload_str_schema(key : String) -> @ffi.Js {
  let f = @ffi.ffi_obj_new()
  @ffi.ffi_obj_set(f, key, primitive("String"))
  ffi_struct(f)
}

///|
fn payload_between_schema() -> @ffi.Js {
  let f = @ffi.ffi_obj_new()
  @ffi.ffi_obj_set(f, "minimum", primitive("Number"))
  @ffi.ffi_obj_set(f, "maximum", primitive("Number"))
  @ffi.ffi_obj_set(f, "exclusiveMinimum", ffi_optional(primitive("Boolean")))
  @ffi.ffi_obj_set(f, "exclusiveMaximum", ffi_optional(primitive("Boolean")))
  ffi_struct(f)
}

///|
fn payload_range_int_schema() -> @ffi.Js {
  let f = @ffi.ffi_obj_new()
  @ffi.ffi_obj_set(f, "minimum", primitive("Number"))
  @ffi.ffi_obj_set(f, "maximum", primitive("Number"))
  ffi_struct(f)
}

///|
fn payload_pattern_schema() -> @ffi.Js {
  let f = @ffi.ffi_obj_new()
  @ffi.ffi_obj_set(f, "source", primitive("String"))
  @ffi.ffi_obj_set(f, "flags", primitive("String"))
  ffi_struct(f)
}

///|
fn payload_uuid_schema() -> @ffi.Js {
  let f = @ffi.ffi_obj_new()
  @ffi.ffi_obj_set(f, "version", ffi_null_or(primitive("Number")))
  ffi_struct(f)
}

///|
fn standard_revivers() -> FixedArray[@ffi.Js] {
  let nul = primitive("Null")
  [
    ffi_sr_make_reviver_filter("effect/schema/isInt", nul, fn(_) {
      @ffi.js(is_int())
    }),
    ffi_sr_make_reviver_filter("effect/schema/isFinite", nul, fn(_) {
      @ffi.js(is_finite())
    }),
    ffi_sr_make_reviver_filter("effect/schema/isTrimmed", nul, fn(_) {
      @ffi.js(is_trimmed())
    }),
    ffi_sr_make_reviver_filter("effect/schema/isUint32", nul, fn(_) {
      @ffi.js(is_uint32())
    }),
    ffi_sr_make_reviver_filter("effect/schema/isGUID", nul, fn(_) {
      @ffi.js(is_guid())
    }),
    ffi_sr_make_reviver_filter("effect/schema/isULID", nul, fn(_) {
      @ffi.js(is_ulid())
    }),
    ffi_sr_make_reviver_filter("effect/schema/isAscii", nul, fn(_) {
      @ffi.js(is_ascii())
    }),
    ffi_sr_make_reviver_filter("effect/schema/isBase64", nul, fn(_) {
      @ffi.js(is_base64())
    }),
    ffi_sr_make_reviver_filter("effect/schema/isBase64Url", nul, fn(_) {
      @ffi.js(is_base64_url())
    }),
    ffi_sr_make_reviver_filter("effect/schema/isUppercased", nul, fn(_) {
      @ffi.js(is_uppercased())
    }),
    ffi_sr_make_reviver_filter("effect/schema/isLowercased", nul, fn(_) {
      @ffi.js(is_lowercased())
    }),
    ffi_sr_make_reviver_filter("effect/schema/isCapitalized", nul, fn(_) {
      @ffi.js(is_capitalized())
    }),
    ffi_sr_make_reviver_filter("effect/schema/isUncapitalized", nul, fn(_) {
      @ffi.js(is_uncapitalized())
    }),
    ffi_sr_make_reviver_filter("effect/schema/isStringFinite", nul, fn(_) {
      @ffi.js(is_string_finite())
    }),
    ffi_sr_make_reviver_filter("effect/schema/isStringBigInt", nul, fn(_) {
      @ffi.js(is_string_big_int())
    }),
    ffi_sr_make_reviver_filter("effect/schema/isStringSymbol", nul, fn(_) {
      @ffi.js(is_string_symbol())
    }),
    ffi_sr_make_reviver_filter("effect/schema/isUnique", nul, fn(_) {
      let flt : Filter[FixedArray[Unknown]] = is_unique()
      @ffi.js(flt)
    }),
    ffi_sr_make_reviver_filter(
      "effect/schema/isStartingWith",
      payload_str_schema("startsWith"),
      fn(inp) {
        let s : String = ffi_field(ffi_reviver_payload(inp), "startsWith").cast()
        @ffi.js(is_starting_with(s))
      },
    ),
    ffi_sr_make_reviver_filter(
      "effect/schema/isEndingWith",
      payload_str_schema("endsWith"),
      fn(inp) {
        let s : String = ffi_field(ffi_reviver_payload(inp), "endsWith").cast()
        @ffi.js(is_ending_with(s))
      },
    ),
    ffi_sr_make_reviver_filter(
      "effect/schema/isIncluding",
      payload_str_schema("includes"),
      fn(inp) {
        let s : String = ffi_field(ffi_reviver_payload(inp), "includes").cast()
        @ffi.js(is_including(s))
      },
    ),
    ffi_sr_make_reviver_filter(
      "effect/schema/isBetween",
      payload_between_schema(),
      fn(inp) {
        let p = ffi_reviver_payload(inp)
        let min : Double = ffi_field(p, "minimum").cast()
        let max : Double = ffi_field(p, "maximum").cast()
        let ex_min_raw = ffi_field(p, "exclusiveMinimum")
        let ex_max_raw = ffi_field(p, "exclusiveMaximum")
        let ex_min : Bool? = if ffi_is_undefined(ex_min_raw) {
          None
        } else {
          Some(ex_min_raw.cast())
        }
        let ex_max : Bool? = if ffi_is_undefined(ex_max_raw) {
          None
        } else {
          Some(ex_max_raw.cast())
        }
        @ffi.js(
          is_between(
            minimum=min,
            maximum=max,
            exclusive_minimum?=ex_min,
            exclusive_maximum?=ex_max,
          ),
        )
      },
    ),
    ffi_sr_make_reviver_filter(
      "effect/schema/isGreaterThan",
      payload_num_schema("exclusiveMinimum"),
      fn(inp) {
        let v : Double = ffi_field(ffi_reviver_payload(inp), "exclusiveMinimum").cast()
        @ffi.js(is_greater_than(v))
      },
    ),
    ffi_sr_make_reviver_filter(
      "effect/schema/isGreaterThanOrEqualTo",
      payload_num_schema("minimum"),
      fn(inp) {
        let v : Double = ffi_field(ffi_reviver_payload(inp), "minimum").cast()
        @ffi.js(is_greater_than_or_equal_to(v))
      },
    ),
    ffi_sr_make_reviver_filter(
      "effect/schema/isLessThan",
      payload_num_schema("exclusiveMaximum"),
      fn(inp) {
        let v : Double = ffi_field(ffi_reviver_payload(inp), "exclusiveMaximum").cast()
        @ffi.js(is_less_than(v))
      },
    ),
    ffi_sr_make_reviver_filter(
      "effect/schema/isLessThanOrEqualTo",
      payload_num_schema("maximum"),
      fn(inp) {
        let v : Double = ffi_field(ffi_reviver_payload(inp), "maximum").cast()
        @ffi.js(is_less_than_or_equal_to(v))
      },
    ),
    ffi_sr_make_reviver_filter(
      "effect/schema/isMultipleOf",
      payload_num_schema("divisor"),
      fn(inp) {
        let v : Double = ffi_field(ffi_reviver_payload(inp), "divisor").cast()
        @ffi.js(is_multiple_of(v))
      },
    ),
    ffi_sr_make_reviver_filter(
      "effect/schema/isMinLength",
      payload_num_schema("minLength"),
      fn(inp) {
        let n = @ffi.ffi_to_int32(
          ffi_field(ffi_reviver_payload(inp), "minLength"),
        )
        let flt : Filter[String] = is_min_length(n)
        @ffi.js(flt)
      },
    ),
    ffi_sr_make_reviver_filter(
      "effect/schema/isMaxLength",
      payload_num_schema("maxLength"),
      fn(inp) {
        let n = @ffi.ffi_to_int32(
          ffi_field(ffi_reviver_payload(inp), "maxLength"),
        )
        let flt : Filter[String] = is_max_length(n)
        @ffi.js(flt)
      },
    ),
    ffi_sr_make_reviver_filter(
      "effect/schema/isBetweenLength",
      payload_range_int_schema(),
      fn(inp) {
        let p = ffi_reviver_payload(inp)
        let min = @ffi.ffi_to_int32(ffi_field(p, "minimum"))
        let max = @ffi.ffi_to_int32(ffi_field(p, "maximum"))
        let flt : Filter[String] = is_between_length(min, max)
        @ffi.js(flt)
      },
    ),
    ffi_sr_make_reviver_filter(
      "effect/schema/isMinCodePoints",
      payload_num_schema("minCodePoints"),
      fn(inp) {
        let n = @ffi.ffi_to_int32(
          ffi_field(ffi_reviver_payload(inp), "minCodePoints"),
        )
        @ffi.js(is_min_code_points(n))
      },
    ),
    ffi_sr_make_reviver_filter(
      "effect/schema/isMaxCodePoints",
      payload_num_schema("maxCodePoints"),
      fn(inp) {
        let n = @ffi.ffi_to_int32(
          ffi_field(ffi_reviver_payload(inp), "maxCodePoints"),
        )
        @ffi.js(is_max_code_points(n))
      },
    ),
    ffi_sr_make_reviver_filter(
      "effect/schema/isBetweenCodePoints",
      payload_range_int_schema(),
      fn(inp) {
        let p = ffi_reviver_payload(inp)
        let min = @ffi.ffi_to_int32(ffi_field(p, "minimum"))
        let max = @ffi.ffi_to_int32(ffi_field(p, "maximum"))
        @ffi.js(is_between_code_points(min, max))
      },
    ),
    ffi_sr_make_reviver_filter(
      "effect/schema/isPattern",
      payload_pattern_schema(),
      fn(inp) {
        let p = ffi_reviver_payload(inp)
        let src : String = ffi_field(p, "source").cast()
        let flags : String = ffi_field(p, "flags").cast()
        ffi_is_pattern(ffi_regex_flags(src, flags), @ffi.ffi_undefined())
      },
    ),
    ffi_sr_make_reviver_filter("effect/schema/isUUID", payload_uuid_schema(), fn(
      inp,
    ) {
      let p = ffi_reviver_payload(inp)
      let v = ffi_field(p, "version")
      if ffi_is_null(v) || ffi_is_undefined(v) {
        @ffi.js(is_uuid())
      } else {
        let ver = @ffi.ffi_to_int32(v)
        @ffi.js(is_uuid(version=ver))
      }
    }),
  ]
}

///|
/// Revive a `SchemaRepresentation` JSON IR document (including one rewritten in
/// MoonBit) back into a live runtime `Schema[Unknown, Unknown]`.
/// Includes built-in revivers for standard String, Number, Length, CodePoints,
/// Pattern, UUID, and Unique filters. Strictly raises `SchemaError` for
/// unsupported or custom filters (such as Date, BigInt, BigDecimal, Properties,
/// Size, or user-defined filters) rather than silently dropping validation checks.
///
/// - **Extension**: `SchemaRepresentation.fromJson` + `fromRepresentation` bridge in `opraying/effect/Schema`.
pub fn from_representation(
  document : Json,
) -> Schema[Unknown, Unknown] raise SchemaError {
  let res = ffi_revive_representation_try(
    ffi_sr_from_json,
    ffi_from_representation,
    standard_revivers(),
    json_to_js(document),
  )
  if ffi_sync_ok(res) {
    make(ffi_sync_val(res))
  } else {
    raise SchemaError(message=ffi_sync_err(res))
  }
}

///|
/// Import any JSON Schema Draft 2020-12 document (either a full `{ dialect, schema, definitions }`
/// document or a bare JSON Schema object) into a live runtime `Schema[Unknown, Unknown]`.
///
/// - **Extension**: `SchemaRepresentation.fromJsonSchemaDocument` bridge in `opraying/effect/Schema`.
pub fn from_json_schema_document(
  document : Json,
) -> Schema[Unknown, Unknown] raise SchemaError {
  let res = ffi_from_json_schema_try(
    ffi_sr_from_json_schema_doc,
    json_to_js(document),
  )
  if ffi_sync_ok(res) {
    make(ffi_sync_val(res))
  } else {
    raise SchemaError(message=ffi_sync_err(res))
  }
}
