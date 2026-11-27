// Bidirectional transformations, service-ful codecs (`SchemaWith`),
// defaults, error recovery, recursion, unions, and derived codecs.

///|
fn issue_to_schema_error(issue : @ffi.Js) -> SchemaError {
  SchemaError(message=ffi_issue_formatter_default()(issue))
}

///|
fn schema_error_to_issue(err : @ffi.Js) -> @ffi.Js {
  let SchemaError(message~) = decode_schema_error_val(err)
  make_invalid_value_issue(message)
}

///|
/// Single-pass fallible bidirectional transformation (`SchemaTransformation.transformEffect`).
/// Both `decode` and `encode` may raise `SchemaError`; decoding never double-parses.
///
/// - **Extension**: Single-pass fallible transformation in `opraying/effect/Schema`.
pub fn[A, B, Enc] Schema::transform_try(
  self : Schema[A, Enc],
  decode : (A) -> B raise SchemaError,
  encode : (B) -> A raise SchemaError,
) -> Schema[B, Enc] {
  let target = ffi_declare(fn(_) { true })
  let tr = ffi_transform_effect(
    ffi_transform_options(
      fn(a) {
        try decode(a.cast()) catch {
          SchemaError(message~) =>
            ffi_eff_fail(make_invalid_value_issue(message))
        } noraise {
          b => ffi_eff_succeed(@ffi.js(b))
        }
      },
      fn(b) {
        try encode(b.cast()) catch {
          SchemaError(message~) =>
            ffi_eff_fail(make_invalid_value_issue(message))
        } noraise {
          a => ffi_eff_succeed(@ffi.js(a))
        }
      },
    ),
  )
  make(ffi_decode_to(target, tr)(@ffi.js(self)))
}

///|
/// Single-pass fallible decode with infallible encode (`SchemaTransformation.transformEffect`).
/// Ideal for parsing strings/numbers into validated domain types without double parsing.
///
/// - **Extension**: Single-pass fallible decode transformation in `opraying/effect/Schema`.
pub fn[A, B, Enc] Schema::transform_decode_try(
  self : Schema[A, Enc],
  decode : (A) -> B raise SchemaError,
  encode : (B) -> A,
) -> Schema[B, Enc] {
  let target = ffi_declare(fn(_) { true })
  let tr = ffi_transform_effect(
    ffi_transform_options(
      fn(a) {
        try decode(a.cast()) catch {
          SchemaError(message~) =>
            ffi_eff_fail(make_invalid_value_issue(message))
        } noraise {
          b => ffi_eff_succeed(@ffi.js(b))
        }
      },
      fn(b) { ffi_eff_succeed(@ffi.js(encode(b.cast()))) },
    ),
  )
  make(ffi_decode_to(target, tr)(@ffi.js(self)))
}

///|
/// Compose two schemas in sequence (`Schema.decodeTo` with `passthrough`):
/// decodes `Enc -> Mid -> T` and encodes `T -> Mid -> Enc`.
///
/// - **Upstream**: `effect/Schema.decodeTo`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#decodeTo
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L5663
pub fn[Mid, T, Enc] Schema::decode_to(
  self : Schema[Mid, Enc],
  to : Schema[T, Mid],
) -> Schema[T, Enc] {
  make(ffi_decode_to_passthrough(@ffi.js(to))(@ffi.js(self)))
}

///|
/// Compose two schemas with custom fallible decode/encode bridges (`Schema.decodeTo`).
///
/// - **Extension**: Custom-bridge `decodeTo` combinator in `opraying/effect/Schema`.
pub fn[A, Enc, B, T] Schema::decode_to_with(
  self : Schema[A, Enc],
  to : Schema[T, B],
  decode : (A) -> B raise SchemaError,
  encode : (B) -> A raise SchemaError,
) -> Schema[T, Enc] {
  let tr = ffi_transform_effect(
    ffi_transform_options(
      fn(a) {
        try decode(a.cast()) catch {
          SchemaError(message~) =>
            ffi_eff_fail(make_invalid_value_issue(message))
        } noraise {
          b => ffi_eff_succeed(@ffi.js(b))
        }
      },
      fn(b) {
        try encode(b.cast()) catch {
          SchemaError(message~) =>
            ffi_eff_fail(make_invalid_value_issue(message))
        } noraise {
          a => ffi_eff_succeed(@ffi.js(a))
        }
      },
    ),
  )
  make(ffi_decode_to(@ffi.js(to), tr)(@ffi.js(self)))
}

///|
/// Reverse-order composition (`Schema.encodeTo`): `target.encode_to(source)`
/// is equivalent to `source.decode_to(target)`.
///
/// - **Upstream**: `effect/Schema.encodeTo`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#encodeTo
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L5806
pub fn[T, Mid, Enc] Schema::encode_to(
  self : Schema[T, Mid],
  to : Schema[Mid, Enc],
) -> Schema[T, Enc] {
  make(ffi_encode_to_passthrough(@ffi.js(to))(@ffi.js(self)))
}

///|
/// Swap decoding and encoding directions (`Schema.flip`):
/// `Schema[T, Enc]` becomes `Schema[Enc, T]`.
///
/// - **Upstream**: `effect/Schema.flip`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#flip
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L2695
pub fn[T, Enc] Schema::flip(self : Schema[T, Enc]) -> Schema[Enc, T] {
  make(ffi_flip_raw(@ffi.js(self)))
}

///|
/// Strip encoding transformations to keep only the decoded (Type) side (`Schema.toType`).
///
/// - **Upstream**: `effect/Schema.toType`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#toType
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L2590
pub fn[T, Enc] Schema::to_type(self : Schema[T, Enc]) -> Schema[T, T] {
  make(ffi_to_type_raw(@ffi.js(self)))
}

///|
/// Strip decoding transformations to keep only the encoded (wire) side (`Schema.toEncoded`).
///
/// - **Upstream**: `effect/Schema.toEncoded`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#toEncoded
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L2633
pub fn[T, Enc] Schema::to_encoded(self : Schema[T, Enc]) -> Schema[Enc, Enc] {
  make(ffi_to_encoded(@ffi.js(self)))
}

// ---- Effectful & Service-ful Codecs (`SchemaWith[T, Enc, RD, RE]`) -----------

///|
/// View a service-free `Schema[T, Enc]` as a `SchemaWith[T, Enc, RD, RE]`
/// usable in any service context.
///
/// - **Extension**: Zero-cost upcast from `Schema` to `SchemaWith`.
pub fn[T, Enc, RD, RE] Schema::with_services(
  self : Schema[T, Enc],
) -> SchemaWith[T, Enc, RD, RE] = "%identity"

///|
/// Effectful bidirectional transformation with Effect service requirements `RD` (decode)
/// and `RE` (encode), producing a `SchemaWith[B, Enc, RD, RE]`.
///
/// - **Extension**: Effectful & service-ful transformation in `opraying/effect/Schema`.
pub fn[A, B, Enc, RD, RE] Schema::transform_effect(
  self : Schema[A, Enc],
  decode : (A) -> @Effect.Effect[B, SchemaError, RD],
  encode : (B) -> @Effect.Effect[A, SchemaError, RE],
) -> SchemaWith[B, Enc, RD, RE] {
  let target = ffi_declare(fn(_) { true })
  let tr = ffi_transform_effect(
    ffi_transform_options(
      fn(a) {
        @ffi.ffi_map_error(@ffi.js(decode(a.cast())), schema_error_to_issue)
      },
      fn(b) {
        @ffi.ffi_map_error(@ffi.js(encode(b.cast())), schema_error_to_issue)
      },
    ),
  )
  make_with(ffi_decode_to(target, tr)(@ffi.js(self)))
}

///|
/// Effectful bridge connecting two schemas with service requirements `RD` and `RE`.
///
/// - **Extension**: Effectful `decodeTo` bridge in `opraying/effect/Schema`.
pub fn[A, Enc, B, T, RD, RE] Schema::decode_to_effect(
  self : Schema[A, Enc],
  to : Schema[T, B],
  decode : (A) -> @Effect.Effect[B, SchemaError, RD],
  encode : (B) -> @Effect.Effect[A, SchemaError, RE],
) -> SchemaWith[T, Enc, RD, RE] {
  let tr = ffi_transform_effect(
    ffi_transform_options(
      fn(a) {
        @ffi.ffi_map_error(@ffi.js(decode(a.cast())), schema_error_to_issue)
      },
      fn(b) {
        @ffi.ffi_map_error(@ffi.js(encode(b.cast())), schema_error_to_issue)
      },
    ),
  )
  make_with(ffi_decode_to(@ffi.js(to), tr)(@ffi.js(self)))
}

///|
/// Decode a typed `Enc` value using a service-ful `SchemaWith[T, Enc, RD, RE]`.
///
/// - **Extension**: Typed decode helper on `SchemaWith`.
pub fn[T, Enc, RD, RE] SchemaWith::decode_in(
  self : SchemaWith[T, Enc, RD, RE],
  input : Enc,
  errors? : ParseErrors,
  on_excess_property? : ExcessProperty,
  disable_checks? : Bool,
  concurrency? : @Effect.Concurrency,
  report_input? : Bool,
) -> @Effect.Effect[T, SchemaError, RD] {
  self.decode_unknown_in(
    input,
    errors?,
    on_excess_property?,
    disable_checks?,
    concurrency?,
    report_input?,
  )
}

///|
/// Decode JSON text using a service-ful `SchemaWith[T, Enc, RD, RE]`.
///
/// - **Extension**: JSON text decode helper on `SchemaWith`.
pub fn[T, Enc, RD, RE] SchemaWith::decode_json_in(
  self : SchemaWith[T, Enc, RD, RE],
  json_text : String,
  errors? : ParseErrors,
  on_excess_property? : ExcessProperty,
  disable_checks? : Bool,
  concurrency? : @Effect.Concurrency,
  report_input? : Bool,
) -> @Effect.Effect[T, SchemaError, RD] {
  let s : SchemaWith[T, String, RD, RE] = make_with(
    ffi_from_json_string(@ffi.js(self)),
  )
  s.decode_in(
    json_text,
    errors?,
    on_excess_property?,
    disable_checks?,
    concurrency?,
    report_input?,
  )
}

///|
/// Encode to JSON text using a service-ful `SchemaWith[T, Enc, RD, RE]`.
///
/// - **Extension**: JSON text encode helper on `SchemaWith`.
pub fn[T, Enc, RD, RE] SchemaWith::encode_json_in(
  self : SchemaWith[T, Enc, RD, RE],
  value : T,
  errors? : ParseErrors,
  on_excess_property? : ExcessProperty,
  disable_checks? : Bool,
  concurrency? : @Effect.Concurrency,
  report_input? : Bool,
) -> @Effect.Effect[String, SchemaError, RE] {
  let s : SchemaWith[T, String, RD, RE] = make_with(
    ffi_from_json_string(@ffi.js(self)),
  )
  s.encode_in(
    value,
    errors?,
    on_excess_property?,
    disable_checks?,
    concurrency?,
    report_input?,
  )
}

///|
/// Attach a typed `Filter[T]` to a `SchemaWith[T, Enc, RD, RE]`.
///
/// - **Extension**: Filter check on `SchemaWith`.
pub fn[T, Enc, RD, RE] SchemaWith::check(
  self : SchemaWith[T, Enc, RD, RE],
  filter : Filter[T],
) -> SchemaWith[T, Enc, RD, RE] {
  make_with(ffi_check(@ffi.js(self), @ffi.js(filter)))
}

///|
/// Swap decode/encode directions and their service requirements on `SchemaWith`.
///
/// - **Extension**: Flip on `SchemaWith`.
pub fn[T, Enc, RD, RE] SchemaWith::flip(
  self : SchemaWith[T, Enc, RD, RE],
) -> SchemaWith[Enc, T, RE, RD] {
  make_with(ffi_flip_raw(@ffi.js(self)))
}

///|
/// Export JSON Schema text for the encoded side of a `SchemaWith`.
///
/// - **Extension**: JSON Schema export on `SchemaWith`.
pub fn[T, Enc, RD, RE] SchemaWith::to_json_schema(
  self : SchemaWith[T, Enc, RD, RE],
) -> String {
  ffi_json_schema_text(
    ffi_to_json_schema_document(ffi_to_encoded(@ffi.js(self))),
  )
}

// ---- Error Recovery & Decoding Defaults --------------------------------------

///|
/// Recover from a decoding error with a synchronous fallback (which may itself raise `SchemaError`).
///
/// - **Upstream**: `effect/Schema.catchDecoding`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#catchDecoding
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L5501
pub fn[T, Enc] Schema::catch_decoding(
  self : Schema[T, Enc],
  recover : (SchemaError) -> T raise SchemaError,
) -> Schema[T, Enc] {
  make(
    ffi_catch_decoding_ctx_raw(fn(issue) {
      try recover(issue_to_schema_error(issue)) catch {
        SchemaError(message~) => ffi_eff_fail(make_invalid_value_issue(message))
      } noraise {
        v => ffi_eff_succeed(ffi_opt_some(@ffi.js(v)))
      }
    })(@ffi.js(self)),
  )
}

///|
/// Recover from a decoding error using an `Effect` that may require services `R`.
///
/// - **Upstream**: `effect/Schema.catchDecodingWithContext`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#catchDecodingWithContext
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L5527
pub fn[T, Enc, R] Schema::catch_decoding_effect(
  self : Schema[T, Enc],
  recover : (SchemaError) -> @Effect.Effect[T, SchemaError, R],
) -> SchemaWith[T, Enc, R, @Effect.NoEnv] {
  make_with(
    ffi_catch_decoding_ctx_raw(fn(issue) {
      let eff = @ffi.js(recover(issue_to_schema_error(issue)))
      let mapped_ok = @ffi.ffi_map(eff, fn(v) { ffi_opt_some(v) })
      @ffi.ffi_map_error(mapped_ok, schema_error_to_issue)
    })(@ffi.js(self)),
  )
}

///|
/// Recover from an encoding error with a synchronous fallback.
///
/// - **Upstream**: `effect/Schema.catchEncoding`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#catchEncoding
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L5546
pub fn[T, Enc] Schema::catch_encoding(
  self : Schema[T, Enc],
  recover : (SchemaError) -> Enc raise SchemaError,
) -> Schema[T, Enc] {
  make(
    ffi_catch_encoding_ctx_raw(fn(issue) {
      try recover(issue_to_schema_error(issue)) catch {
        SchemaError(message~) => ffi_eff_fail(make_invalid_value_issue(message))
      } noraise {
        v => ffi_eff_succeed(ffi_opt_some(@ffi.js(v)))
      }
    })(@ffi.js(self)),
  )
}

///|
/// Recover from an encoding error using an `Effect` that may require services `R`.
///
/// - **Upstream**: `effect/Schema.catchEncodingWithContext`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#catchEncodingWithContext
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L5572
pub fn[T, Enc, R] Schema::catch_encoding_effect(
  self : Schema[T, Enc],
  recover : (SchemaError) -> @Effect.Effect[Enc, SchemaError, R],
) -> SchemaWith[T, Enc, @Effect.NoEnv, R] {
  make_with(
    ffi_catch_encoding_ctx_raw(fn(issue) {
      let eff = @ffi.js(recover(issue_to_schema_error(issue)))
      let mapped_ok = @ffi.ffi_map(eff, fn(v) { ffi_opt_some(v) })
      @ffi.ffi_map_error(mapped_ok, schema_error_to_issue)
    })(@ffi.js(self)),
  )
}

///|
fn[T] decode_opt_js(o : @ffi.Js) -> T? {
  if @ffi.ffi_option_is_some(o) {
    Some(@ffi.ffi_option_value(o).cast())
  } else {
    None
  }
}

///|
fn[T] encode_opt_js(o : T?) -> @ffi.Js {
  match o {
    Some(v) => @ffi.ffi_option_some(@ffi.js(v))
    None => @ffi.ffi_option_none()
  }
}

///|
/// Wrap the decoding `Effect` of a `SchemaWith` with middleware (for logging,
/// timing, error mapping, or discharging services via `provide_service`).
///
/// - **Upstream**: `effect/Schema.middlewareDecoding`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#middlewareDecoding
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L5611
pub fn[T, Enc, RD, RE, RD2] SchemaWith::middleware_decoding(
  self : SchemaWith[T, Enc, RD, RE],
  middleware : (@Effect.Effect[T?, SchemaError, RD]) -> @Effect.Effect[
    T?,
    SchemaError,
    RD2,
  ],
) -> SchemaWith[T, Enc, RD2, RE] {
  make_with(
    ffi_middleware_decoding_raw(fn(sr, _opts) {
      let mut saved : (@ffi.Js, String)? = None
      let mapped_sr = @ffi.ffi_map_error(
        @ffi.ffi_map(sr, fn(o) { @ffi.js((decode_opt_js(o) : T?)) }),
        fn(issue) {
          let err = issue_to_schema_error(issue)
          let SchemaError(message~) = err
          saved = Some((issue, message))
          @ffi.js(err)
        },
      )
      let out = @ffi.js(middleware(mapped_sr.cast()))
      @ffi.ffi_map_error(
        @ffi.ffi_map(out, fn(o) { encode_opt_js((o.cast() : T?)) }),
        fn(err_js) {
          let SchemaError(message~) = decode_schema_error_val(err_js)
          match saved {
            Some((orig_issue, orig_msg)) if orig_msg == message => orig_issue
            _ => make_invalid_value_issue(message)
          }
        },
      )
    })(@ffi.js(self)),
  )
}

///|
/// Wrap the encoding `Effect` of a `SchemaWith` with middleware (for logging,
/// timing, error mapping, or discharging services via `provide_service`).
///
/// - **Upstream**: `effect/Schema.middlewareEncoding`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#middlewareEncoding
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L5635
pub fn[T, Enc, RD, RE, RE2] SchemaWith::middleware_encoding(
  self : SchemaWith[T, Enc, RD, RE],
  middleware : (@Effect.Effect[Enc?, SchemaError, RE]) -> @Effect.Effect[
    Enc?,
    SchemaError,
    RE2,
  ],
) -> SchemaWith[T, Enc, RD, RE2] {
  make_with(
    ffi_middleware_encoding_raw(fn(sr, _opts) {
      let mut saved : (@ffi.Js, String)? = None
      let mapped_sr = @ffi.ffi_map_error(
        @ffi.ffi_map(sr, fn(o) { @ffi.js((decode_opt_js(o) : Enc?)) }),
        fn(issue) {
          let err = issue_to_schema_error(issue)
          let SchemaError(message~) = err
          saved = Some((issue, message))
          @ffi.js(err)
        },
      )
      let out = @ffi.js(middleware(mapped_sr.cast()))
      @ffi.ffi_map_error(
        @ffi.ffi_map(out, fn(o) { encode_opt_js((o.cast() : Enc?)) }),
        fn(err_js) {
          let SchemaError(message~) = decode_schema_error_val(err_js)
          match saved {
            Some((orig_issue, orig_msg)) if orig_msg == message => orig_issue
            _ => make_invalid_value_issue(message)
          }
        },
      )
    })(@ffi.js(self)),
  )
}

///|
fn encoding_strategy_js(strategy : EncodingStrategy?) -> @ffi.Js {
  match strategy {
    Some(Passthrough) => @ffi.js("passthrough")
    Some(Omit) => @ffi.js("omit")
    None => @ffi.ffi_undefined()
  }
}

///|
/// Provide an encoded-side default value when a struct field is absent or `undefined`
/// during decoding (`Schema.withDecodingDefault`).
///
/// - **Upstream**: `effect/Schema.withDecodingDefault`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#withDecodingDefault
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L6119
pub fn[T, Enc] Schema::with_decoding_default(
  self : Schema[T, Enc],
  default_value : () -> Enc,
  encoding_strategy? : EncodingStrategy,
) -> Schema[T, Wire] {
  let opts = ffi_decoding_default_opts(encoding_strategy_js(encoding_strategy))
  make(
    ffi_with_decoding_default_raw(
      ffi_eff_sync(fn() { @ffi.js(default_value()) }),
      opts,
    )(@ffi.js(self)),
  )
}

///|
/// Provide an encoded-side default value when a struct key is absent (strict `optionalKey`,
/// rejects `undefined`) during decoding (`Schema.withDecodingDefaultKey`).
///
/// - **Upstream**: `effect/Schema.withDecodingDefaultKey`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#withDecodingDefaultKey
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L6012
pub fn[T, Enc] Schema::with_decoding_default_key(
  self : Schema[T, Enc],
  default_value : () -> Enc,
  encoding_strategy? : EncodingStrategy,
) -> Schema[T, Wire] {
  let opts = ffi_decoding_default_opts(encoding_strategy_js(encoding_strategy))
  make(
    ffi_with_decoding_default_key_raw(
      ffi_eff_sync(fn() { @ffi.js(default_value()) }),
      opts,
    )(@ffi.js(self)),
  )
}

///|
/// Provide a decoded (`Type`) default value when a struct field is absent or `undefined`
/// during decoding (`Schema.withDecodingDefaultType`).
///
/// - **Upstream**: `effect/Schema.withDecodingDefaultType`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#withDecodingDefaultType
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L6171
pub fn[T, Enc] Schema::with_decoding_default_type(
  self : Schema[T, Enc],
  default_value : () -> T,
  encoding_strategy? : EncodingStrategy,
) -> Schema[T, Wire] {
  let opts = ffi_decoding_default_opts(encoding_strategy_js(encoding_strategy))
  make(
    ffi_with_decoding_default_type_raw(
      ffi_eff_sync(fn() { @ffi.js(default_value()) }),
      opts,
    )(@ffi.js(self)),
  )
}

///|
/// Provide a decoded (`Type`) default value when a struct key is absent (strict `optionalKey`)
/// during decoding (`Schema.withDecodingDefaultTypeKey`).
///
/// - **Upstream**: `effect/Schema.withDecodingDefaultTypeKey`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#withDecodingDefaultTypeKey
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L6059
pub fn[T, Enc] Schema::with_decoding_default_type_key(
  self : Schema[T, Enc],
  default_value : () -> T,
  encoding_strategy? : EncodingStrategy,
) -> Schema[T, Wire] {
  let opts = ffi_decoding_default_opts(encoding_strategy_js(encoding_strategy))
  make(
    ffi_with_decoding_default_type_key_raw(
      ffi_eff_sync(fn() { @ffi.js(default_value()) }),
      opts,
    )(@ffi.js(self)),
  )
}

// ---- Recursion, Collections, Optionals, Unions & Derived Codecs --------------

///|
/// Lazily construct a recursive schema (`Schema.suspend`).
///
/// - **Upstream**: `effect/Schema.suspend`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#suspend
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L5165
pub fn[T, Enc] suspend(thunk : () -> Schema[T, Enc]) -> Schema[T, Enc] {
  make(ffi_suspend_raw(fn() { @ffi.js(thunk()) }))
}

///|
/// Tie the knot for a self-recursive schema with a single identity-stable `suspend`
/// node (safe for decoding, encoding, flipping, and JSON Schema `$defs` generation).
///
/// - **Extension**: Identity-stable recursive schema combinator in `opraying/effect/Schema`.
pub fn[T, Enc] recursive(
  build : (Schema[T, Enc]) -> Schema[T, Enc],
) -> Schema[T, Enc] {
  let slot : Ref[Schema[T, Enc]?] = { val: None, }
  let self_ref = suspend(fn() {
    match slot.val {
      Some(s) => s
      None => abort("Schema.recursive: schema referenced before initialization")
    }
  })
  let built = build(self_ref)
  slot.val = Some(built)
  built
}

///|
/// A non-empty JavaScript array (`Schema.NonEmptyArray`), decoded to a MoonBit `Array[T]`.
///
/// - **Upstream**: `effect/Schema.NonEmptyArray`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#NonEmptyArray
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L4743
pub fn[T, E] non_empty_array(
  item : Schema[T, E],
) -> Schema[Array[T], FixedArray[E]] {
  let plain = ffi_non_empty_array_raw(@ffi.js(item))
  let target = ffi_declare(fn(v) { !ffi_is_null(v) && !ffi_is_undefined(v) })
  let tr = ffi_transform(
    ffi_transform_options(
      fn(xs) {
        let xs : FixedArray[T] = xs.cast()
        @ffi.js(Array::from_fixed_array(xs))
      },
      fn(xs) {
        let xs : Array[T] = xs.cast()
        @ffi.js(FixedArray::from_array(xs))
      },
    ),
  )
  make(ffi_decode_to(target, tr)(plain))
}

///|
/// An array whose elements are unique (`Schema.UniqueArray`), decoded to `Array[T]`.
///
/// - **Upstream**: `effect/Schema.UniqueArray`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#UniqueArray
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L4817
pub fn[T, E] unique_array(
  item : Schema[T, E],
) -> Schema[Array[T], FixedArray[E]] {
  let plain = ffi_unique_array_raw(@ffi.js(item))
  let target = ffi_declare(fn(v) { !ffi_is_null(v) && !ffi_is_undefined(v) })
  let tr = ffi_transform(
    ffi_transform_options(
      fn(xs) {
        let xs : FixedArray[T] = xs.cast()
        @ffi.js(Array::from_fixed_array(xs))
      },
      fn(xs) {
        let xs : Array[T] = xs.cast()
        @ffi.js(FixedArray::from_array(xs))
      },
    ),
  )
  make(ffi_decode_to(target, tr)(plain))
}

///|
/// Decodes either a single `T` or an array of `T` into `Array[T]` (`Schema.ArrayEnsure`).
///
/// - **Upstream**: `effect/Schema.ArrayEnsure`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#ArrayEnsure
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L4783
pub fn[T, E] array_ensure(item : Schema[T, E]) -> Schema[Array[T], Wire] {
  let plain = ffi_array_ensure_raw(@ffi.js(item))
  let target = ffi_declare(fn(v) { !ffi_is_null(v) && !ffi_is_undefined(v) })
  let tr = ffi_transform(
    ffi_transform_options(
      fn(xs) {
        let xs : FixedArray[T] = xs.cast()
        @ffi.js(Array::from_fixed_array(xs))
      },
      fn(xs) {
        let xs : Array[T] = xs.cast()
        @ffi.js(FixedArray::from_array(xs))
      },
    ),
  )
  make(ffi_decode_to(target, tr)(plain))
}

///|
/// `T | undefined` on the wire, `T?` in MoonBit (`Schema.UndefinedOr`).
///
/// - **Upstream**: `effect/Schema.UndefinedOr`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#UndefinedOr
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L5089
pub fn[T, E] undefined_or(item : Schema[T, E]) -> Schema[T?, Wire] {
  let plain = ffi_undefined_or_raw(@ffi.js(item))
  let target = ffi_declare(fn(_) { true })
  let tr = ffi_transform(
    ffi_transform_options(
      fn(v) {
        let r : T? = if ffi_is_undefined(v) { None } else { Some(v.cast()) }
        @ffi.js(r)
      },
      fn(v) {
        let v : T? = v.cast()
        match v {
          Some(a) => @ffi.js(a)
          None => @ffi.ffi_undefined()
        }
      },
    ),
  )
  make(ffi_decode_to(target, tr)(plain))
}

///|
/// `T | null | undefined` on the wire, `T?` in MoonBit (`Schema.NullishOr`).
///
/// - **Upstream**: `effect/Schema.NullishOr`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#NullishOr
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L5111
pub fn[T, E] nullish_or(item : Schema[T, E]) -> Schema[T?, Wire] {
  let plain = ffi_nullish_or_raw(@ffi.js(item))
  let target = ffi_declare(fn(_) { true })
  let tr = ffi_transform(
    ffi_transform_options(
      fn(v) {
        let r : T? = if ffi_is_null(v) || ffi_is_undefined(v) {
          None
        } else {
          Some(v.cast())
        }
        @ffi.js(r)
      },
      fn(v) {
        let v : T? = v.cast()
        match v {
          Some(a) => @ffi.js(a)
          None => ffi_null()
        }
      },
    ),
  )
  make(ffi_decode_to(target, tr)(plain))
}

///|
/// General encoding-safe union of member schemas (`Schema.Union`).
/// Every member carries an explicit `accepts : (T) -> Bool` guard via `union_member(...)`
/// so both decoding AND encoding dispatch to the exact matching branch.
///
/// - **Extension**: Encoding-safe general typed union combinator in `opraying/effect/Schema`.
pub fn[T] union(
  members : ArrayView[UnionMember[T]],
  mode? : UnionMode,
) -> Schema[T, Wire] {
  union_guarded(members, mode?)
}

///|
/// Derive the canonical JSON codec for `self` (`Schema.toCodecJson`).
///
/// - **Upstream**: `effect/Schema.toCodecJson`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#toCodecJson
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L16843
pub fn[T, Enc] Schema::to_codec_json(
  self : Schema[T, Enc],
) -> Schema[T, Unknown] {
  make(ffi_to_codec_json_raw(@ffi.js(self)))
}

///|
/// Derive a Go-`encoding/json`-tolerant JSON codec (`Schema.toCodecGoJson`):
/// accepts `null` for optional keys, arrays (`[]`), and records (`{}`).
///
/// - **Upstream**: `effect/Schema.toCodecGoJson`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#toCodecGoJson
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L17076
pub fn[T, Enc] Schema::to_codec_go_json(
  self : Schema[T, Enc],
) -> Schema[T, Unknown] {
  make(ffi_to_codec_go_json_raw(@ffi.js(self)))
}

///|
/// Derive structural equality from `self` (`Schema.toEquivalence`).
///
/// - **Upstream**: `effect/Schema.toEquivalence`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#toEquivalence
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L16591
pub fn[T, Enc] Schema::equals(self : Schema[T, Enc], a : T, b : T) -> Bool {
  ffi_to_equivalence_raw(@ffi.js(self))(@ffi.js(a), @ffi.js(b))
}

///|
/// Format a decoded value into a human-readable string (`Schema.toFormatter`).
///
/// - **Upstream**: `effect/Schema.toFormatter`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#toFormatter
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L16548
pub fn[T, Enc] Schema::format(self : Schema[T, Enc], value : T) -> String {
  ffi_to_formatter_raw(@ffi.js(self))(@ffi.js(value))
}

///|
/// Lift a service-requiring `SchemaWith[T, E, RD, RE]` into a MoonBit `Array[T]` codec
/// preserving `RD` and `RE`.
///
/// - **Extension**: Service-ful array container combinator in `opraying/effect/Schema`.
pub fn[T, E, RD, RE] SchemaWith::array_of(
  self : SchemaWith[T, E, RD, RE],
) -> SchemaWith[Array[T], FixedArray[E], RD, RE] {
  let plain = ffi_array(@ffi.js(self))
  let target = ffi_declare(fn(v) { !ffi_is_null(v) && !ffi_is_undefined(v) })
  let tr = ffi_transform(
    ffi_transform_options(
      fn(xs) {
        let xs : FixedArray[T] = xs.cast()
        @ffi.js(Array::from_fixed_array(xs))
      },
      fn(xs) {
        let xs : Array[T] = xs.cast()
        @ffi.js(FixedArray::from_array(xs))
      },
    ),
  )
  make_with(ffi_decode_to(target, tr)(plain))
}

///|
/// Lift a service-requiring `SchemaWith[T, E, RD, RE]` into a nullable `T?` codec
/// (`T | null` on the wire) preserving `RD` and `RE`.
///
/// - **Extension**: Service-ful nullable container combinator in `opraying/effect/Schema`.
pub fn[T, E, RD, RE] SchemaWith::nullable(
  self : SchemaWith[T, E, RD, RE],
) -> SchemaWith[T?, Wire, RD, RE] {
  let plain = ffi_null_or(@ffi.js(self))
  let target = ffi_declare(fn(_) { true })
  let tr = ffi_transform(
    ffi_transform_options(
      fn(v) {
        let r : T? = if ffi_is_null(v) { None } else { Some(v.cast()) }
        @ffi.js(r)
      },
      fn(v) {
        let v : T? = v.cast()
        match v {
          Some(a) => @ffi.js(a)
          None => ffi_null()
        }
      },
    ),
  )
  make_with(ffi_decode_to(target, tr)(plain))
}

///|
/// Compose two service-requiring schemas sequentially (`Enc -> Mid -> T`) sharing
/// service bundles `RD` and `RE`.
///
/// - **Extension**: Service-ful `decodeTo` composition in `opraying/effect/Schema`.
pub fn[Mid, T, Enc, RD, RE] SchemaWith::decode_to(
  self : SchemaWith[Mid, Enc, RD, RE],
  to : SchemaWith[T, Mid, RD, RE],
) -> SchemaWith[T, Enc, RD, RE] {
  make_with(ffi_decode_to_passthrough(@ffi.js(to))(@ffi.js(self)))
}
