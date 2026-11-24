///|
/// An Effect schema without services: `Schema.Codec<T, Enc, never, never>`.
/// `T` is the decoded MoonBit value, `Enc` what it encodes to.
///
/// Schemas are built with the functions of this package, in MoonBit; the
/// value is a real Effect schema, so everything that takes one in Effect
/// (JSON Schema generation, `fromJsonString`, rpc and AI tool definitions)
/// accepts it.
#external
pub type Schema[T, Enc]

///|
/// A schema whose decoding / encoding needs services (`RD`, `RE`, proof
/// bundles like the `R` of an effect). Only JavaScript can make one.
#external
pub type SchemaWith[T, Enc, RD, RE]

///|
/// What a record or union built here encodes to: a plain JSON-like
/// JavaScript value. `from_json_string` turns it into a `String`.
#external
pub type Wire

///|
/// A JavaScript value of unknown shape (a parsed JSON, an input to validate).
#external
pub type Unknown

///|
/// - **Extension**: MoonBit typed Schema codec / constructor helper in `opraying/effect/Schema`.
pub fn[X] Unknown::from(value : X) -> Unknown = "%identity"

///|
/// Why a value does not fit a schema.
#derive(Eq, @debug.Debug)
pub(all) suberror SchemaError {
  SchemaError(message~ : String)
}

///|
pub extend SchemaError with Eq::{equal, not_equal}

///|
pub extend SchemaError with @debug.Debug::{to_repr}

///|
pub impl Show for SchemaError with fn output(self, logger) {
  let SchemaError(message~) = self
  logger.write_string(message)
}

///|
pub extend SchemaError with Show::{to_string, output}

///|
/// - **Extension**: MoonBit `suberror` / standard trait accessor helper.
pub fn SchemaError::message(self : SchemaError) -> String {
  let SchemaError(message~) = self
  message
}

///|
fn decode_schema_error_val(e : @ffi.Js) -> SchemaError {
  if @ffi.ffi_is_mbt_error(e) {
    e.cast()
  } else {
    SchemaError(message=ffi_message(e))
  }
}

///|
/// Full-fidelity decoder from a raw upstream `SchemaError` into MoonBit
/// `SchemaError`.
///
/// - **Extension**: MoonBit `suberror` raw error decoder in `opraying/effect/Schema`.
pub fn SchemaError::from_raw(raw : @Effect.RawError) -> SchemaError {
  decode_schema_error_val(@ffi.js(raw))
}

///|
fn schema_error(e : @ffi.Js) -> @ffi.Js {
  if @ffi.ffi_is_mbt_error(e) {
    e
  } else {
    @ffi.js(decode_schema_error_val(e))
  }
}

///|
/// View a JavaScript value as a schema. Unchecked: how a binding states the
/// types of a schema made elsewhere.
///
/// - **Extension**: MoonBit JS FFI / `ServiceTag` capability bridge.
pub fn[V, T, Enc] unsafe_from_js(value : V) -> Schema[T, Enc] = "%identity"

///|
/// - **Upstream**: `effect/SchemaRepresentation.fromRepresentation`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/SchemaRepresentation#fromRepresentation
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/SchemaRepresentation.ts#L3109
pub fn[V, T, Enc, RD, RE] unsafe_with_from_js(
  value : V,
) -> SchemaWith[T, Enc, RD, RE] = "%identity"

///|
fn[T, Enc] make(value : @ffi.Js) -> Schema[T, Enc] = "%identity"

///|
/// `make` under another name: the record builders have a parameter called `make`.
fn[T, Enc] make_schema(value : @ffi.Js) -> Schema[T, Enc] = "%identity"

// ---- primitives -------------------------------------------------------------
// `effect/Schema` exports its primitives as values, which MoonBit cannot import.
// `SchemaRepresentation.fromRepresentation` builds them from data and returns the
// same AST singletons (`Schema.String.ast` etc.).

///|
fn primitive(tag : String) -> @ffi.Js {
  ffi_from_representation(ffi_primitive_document(tag), ffi_no_revivers())
}

///|
/// - **Upstream**: `effect/Schema.String`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#String
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L3114
pub fn string() -> Schema[String, String] {
  make(primitive("String"))
}

///|
/// Any JavaScript number.
///
/// - **Upstream**: `effect/Schema.Number`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#Number
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L3184
pub fn number() -> Schema[Double, Double] {
  make(primitive("Number"))
}

///|
/// An integer (`Schema.Int`): a number that passes `Schema.isInt()`.
///
/// - **Upstream**: `effect/Schema.isInt`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#isInt
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L8026
pub fn int() -> Schema[Int32, Int32] {
  make(ffi_check(primitive("Number"), ffi_is_int()))
}

///|
/// - **Upstream**: `effect/Schema.Boolean`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#Boolean
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L3208
pub fn bool() -> Schema[Bool, Bool] {
  make(primitive("Boolean"))
}

///|
/// - **Upstream**: `effect/Schema.Unknown`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#Unknown
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L3058
pub fn unknown() -> Schema[Unknown, Unknown] {
  make(primitive("Unknown"))
}

///|
/// Exactly this string.
///
/// - **Upstream**: `effect/Schema.Literal`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#Literal
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L2718
pub fn literal(value : String) -> Schema[String, String] {
  make(ffi_literal(value))
}

///|
/// One of these strings.
///
/// - **Upstream**: `effect/Schema.Literals`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#Literals
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L5045
pub fn literals(values : Array[String]) -> Schema[String, String] {
  make(ffi_literals(FixedArray::from_array(values)))
}

///|
/// Schema for a closed MoonBit enum encoded as one of the given wire string literals.
/// Produces an exact JSON Schema `"enum": [...]` while decoding directly into `T`.
///
/// - **Extension**: MoonBit typed enum codec in `opraying/effect/Schema`.
pub fn[T] enum_string(
  variants : Array[(String, T)],
  to_str : (T) -> String,
) -> Schema[T, String] {
  let keys = variants.map(fn(p) { p.0 })
  let lookup : Map[String, T] = Map([])
  for p in variants {
    lookup[p.0] = p.1
  }
  let fallback = variants[0].1
  literals(keys).transform(
    fn(s) {
      match lookup.get(s) {
        Some(v) => v
        None => fallback
      }
    },
    to_str,
  )
}

// ---- containers ---------------------------------------------------------------

///|
/// A JavaScript array, as a `FixedArray` (no copy).
///
/// - **Upstream**: `effect/Schema.Array`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#Array
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts
pub fn[T, E] array(item : Schema[T, E]) -> Schema[FixedArray[T], FixedArray[E]] {
  make(ffi_array(@ffi.js(item)))
}

///|
/// A JavaScript array, as a growable `Array` (copied on decode and encode).
///
/// - **Upstream**: `effect/Schema.Array`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#Array
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts
pub fn[T, E] array_of(item : Schema[T, E]) -> Schema[Array[T], FixedArray[E]] {
  let plain = ffi_array(@ffi.js(item))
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
/// `T | null` on the wire, `T?` in MoonBit (the option is built here, so it
/// is right for every `T`, also the ones MoonBit boxes).
///
/// - **Upstream**: `effect/Schema.NullOr`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#NullOr
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L5120
pub fn[T, E] nullable(item : Schema[T, E]) -> Schema[T?, Wire] {
  let plain = ffi_null_or(@ffi.js(item))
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
  make(ffi_decode_to(target, tr)(plain))
}

///|
/// The same schema over JSON text: decode parses, encode stringifies.
///
/// - **Upstream**: `effect/Schema.fromJsonString`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#fromJsonString
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L9895
pub fn[T, E] from_json_string(schema : Schema[T, E]) -> Schema[T, String] {
  make(ffi_from_json_string(@ffi.js(schema)))
}

// ---- refinements, transforms & additional containers -------------------------

///|
/// - **Upstream**: `effect/Schema.isNonEmpty`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#isNonEmpty
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L8601
pub fn[Enc] non_empty(schema : Schema[String, Enc]) -> Schema[String, Enc] {
  make(ffi_check(@ffi.js(schema), ffi_is_non_empty()))
}

///|
/// - **Upstream**: `effect/Schema.isMinLength`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#isMinLength
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L8548
pub fn[Enc] min_length(
  schema : Schema[String, Enc],
  n : Int32,
) -> Schema[String, Enc] {
  make(ffi_check(@ffi.js(schema), ffi_is_min_length(n)))
}

///|
/// - **Upstream**: `effect/Schema.isMaxLength`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#isMaxLength
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L8627
pub fn[Enc] max_length(
  schema : Schema[String, Enc],
  n : Int32,
) -> Schema[String, Enc] {
  make(ffi_check(@ffi.js(schema), ffi_is_max_length(n)))
}

///|
/// - **Upstream**: `effect/Schema.isTrimmed`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#isTrimmed
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L6905
pub fn[Enc] trimmed(schema : Schema[String, Enc]) -> Schema[String, Enc] {
  make(ffi_check(@ffi.js(schema), ffi_is_trimmed()))
}

///|
/// - **Upstream**: `effect/Schema.isPattern`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#isPattern
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L6944
pub fn[Enc] pattern(
  schema : Schema[String, Enc],
  regex_pattern : String,
) -> Schema[String, Enc] {
  make(ffi_check(@ffi.js(schema), ffi_is_pattern(ffi_regex(regex_pattern))))
}

///|
/// - **Upstream**: `effect/Schema.isBetween`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#isBetween
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L7933
pub fn[Enc] between(
  schema : Schema[Double, Enc],
  min : Double,
  max : Double,
) -> Schema[Double, Enc] {
  make(
    ffi_check(@ffi.js(schema), ffi_is_between(ffi_between_options(min, max))),
  )
}

///|
/// - **Upstream**: `effect/Schema.isGreaterThan`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#isGreaterThan
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L7806
pub fn[Enc] positive(schema : Schema[Double, Enc]) -> Schema[Double, Enc] {
  make(ffi_check(@ffi.js(schema), ffi_is_greater_than(0.0)))
}

///|
/// - **Upstream**: `effect/Schema.isBetween`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#isBetween
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L7933
pub fn[Enc] int_between(
  schema : Schema[Int32, Enc],
  min : Int32,
  max : Int32,
) -> Schema[Int32, Enc] {
  make(
    ffi_check(
      @ffi.js(schema),
      ffi_is_between(ffi_between_options(min.to_double(), max.to_double())),
    ),
  )
}

///|
/// Attach a custom validation predicate (`Schema.makeFilter`): return `None`
/// when `value` is valid, or `Some(message)` to fail with `SchemaError`.
///
/// - **Upstream**: `effect/Schema.makeFilter`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#makeFilter
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L6816
pub fn[T, Enc] Schema::filter(
  self : Schema[T, Enc],
  check_fn : (T) -> String?,
) -> Schema[T, Enc] {
  let flt = ffi_make_filter(fn(v) {
    match check_fn(v.cast()) {
      None => @ffi.ffi_undefined()
      Some(msg) => @ffi.js(msg)
    }
  })
  make(ffi_check(@ffi.js(self), flt))
}

///|
/// Pure total isomorphism on the decoded side (`SchemaTransformation.transform`).
///
/// - **Upstream**: `effect/Schema.declare`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#declare
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L555
pub fn[A, B, Enc] Schema::transform(
  self : Schema[A, Enc],
  decode : (A) -> B,
  encode : (B) -> A,
) -> Schema[B, Enc] {
  let target = ffi_declare(fn(v) { !ffi_is_null(v) && !ffi_is_undefined(v) })
  let tr = ffi_transform(
    ffi_transform_options(fn(a) { @ffi.js(decode(a.cast())) }, fn(b) {
      @ffi.js(encode(b.cast()))
    }),
  )
  make(ffi_decode_to(target, tr)(@ffi.js(self)))
}

///|
/// Fixed-length 2-element tuple on the wire (`[EA, EB]`), `(A, B)` in MoonBit.
///
/// - **Upstream**: `effect/Schema.Tuple`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#Tuple
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L4296
pub fn[A, EA, B, EB] tuple2(
  first : Schema[A, EA],
  second : Schema[B, EB],
) -> Schema[(A, B), Wire] {
  let raw = ffi_tuple([@ffi.js(first), @ffi.js(second)])
  let target = ffi_declare(fn(v) { !ffi_is_null(v) && !ffi_is_undefined(v) })
  let tr = ffi_transform(
    ffi_transform_options(
      fn(arr) {
        let a : A = ffi_tuple_at(arr, 0).cast()
        let b : B = ffi_tuple_at(arr, 1).cast()
        @ffi.js((a, b))
      },
      fn(pair) {
        let (a, b) : (A, B) = pair.cast()
        let out : FixedArray[@ffi.Js] = [@ffi.js(a), @ffi.js(b)]
        @ffi.js(out)
      },
    ),
  )
  make(ffi_decode_to(target, tr)(raw))
}

///|
/// Fixed-length 3-element tuple on the wire (`[EA, EB, EC]`), `(A, B, C)` in MoonBit.
///
/// - **Upstream**: `effect/Schema.Tuple`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#Tuple
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L4296
pub fn[A, EA, B, EB, C, EC] tuple3(
  first : Schema[A, EA],
  second : Schema[B, EB],
  third : Schema[C, EC],
) -> Schema[(A, B, C), Wire] {
  let raw = ffi_tuple([@ffi.js(first), @ffi.js(second), @ffi.js(third)])
  let target = ffi_declare(fn(v) { !ffi_is_null(v) && !ffi_is_undefined(v) })
  let tr = ffi_transform(
    ffi_transform_options(
      fn(arr) {
        let a : A = ffi_tuple_at(arr, 0).cast()
        let b : B = ffi_tuple_at(arr, 1).cast()
        let c : C = ffi_tuple_at(arr, 2).cast()
        @ffi.js((a, b, c))
      },
      fn(triple) {
        let (a, b, c) : (A, B, C) = triple.cast()
        let out : FixedArray[@ffi.Js] = [@ffi.js(a), @ffi.js(b), @ffi.js(c)]
        @ffi.js(out)
      },
    ),
  )
  make(ffi_decode_to(target, tr)(raw))
}

///|
/// JSON object with string keys (`Schema.Record(Schema.String, value)`),
/// decoded into a MoonBit `Map[String, V]`.
///
/// - **Upstream**: `effect/Schema.Record`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#Record
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L3822
pub fn[V, EV] record_map(value : Schema[V, EV]) -> Schema[Map[String, V], Wire] {
  let raw = ffi_record(primitive("String"), @ffi.js(value))
  let target = ffi_declare(fn(v) { !ffi_is_null(v) && !ffi_is_undefined(v) })
  let tr = ffi_transform(
    ffi_transform_options(
      fn(obj) {
        let out : Map[String, V] = Map([])
        for entry in ffi_entries(obj) {
          out[ffi_entry_key(entry)] = ffi_entry_val(entry).cast()
        }
        @ffi.js(out)
      },
      fn(m) {
        let m : Map[String, V] = m.cast()
        let names : Array[String] = []
        let vals : Array[@ffi.Js] = []
        for k, v in m {
          names.push(k)
          vals.push(@ffi.js(v))
        }
        ffi_object(FixedArray::from_array(names), FixedArray::from_array(vals))
      },
    ),
  )
  make(ffi_decode_to(target, tr)(raw))
}

// ---- use ----------------------------------------------------------------------

///|
/// Decode an encoded value. The effect needs nothing, so it fits any `R`.
///
/// - **Upstream**: `effect/Schema.decodeUnknownEffect`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#decodeUnknownEffect
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L1536
pub fn[T, Enc, R] Schema::decode(
  self : Schema[T, Enc],
  input : Enc,
) -> @Effect.Effect[T, SchemaError, R] {
  self.decode_unknown(input)
}

///|
/// Validate and decode any value.
///
/// - **Upstream**: `effect/Schema.decodeUnknownEffect`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#decodeUnknownEffect
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L1536
pub fn[T, Enc, X, R] Schema::decode_unknown(
  self : Schema[T, Enc],
  input : X,
) -> @Effect.Effect[T, SchemaError, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map_error(
      ffi_decode_unknown_effect(@ffi.js(self))(@ffi.js(input)),
      schema_error,
    ),
  )
}

///|
/// Validate and encode.
///
/// - **Upstream**: `effect/Schema.encodeUnknownEffect`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#encodeUnknownEffect
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L1953
pub fn[T, Enc, R] Schema::encode(
  self : Schema[T, Enc],
  value : T,
) -> @Effect.Effect[Enc, SchemaError, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map_error(
      ffi_encode_unknown_effect(@ffi.js(self))(@ffi.js(value)),
      schema_error,
    ),
  )
}

///|
/// The JSON Schema (draft 2020-12) of the encoded side, as JSON text: what
/// a tool definition or a settings file format needs.
///
/// - **Upstream**: `effect/Schema.toJsonSchemaDocument`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#toJsonSchemaDocument
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L18430
pub fn[T, Enc] Schema::to_json_schema(self : Schema[T, Enc]) -> String {
  ffi_json_schema_text(
    ffi_to_json_schema_document(ffi_to_encoded(@ffi.js(self))),
  )
}

///|
/// A schema with services seen as a plain one, when both bundles are `NoEnv`.
///
/// - **Extension**: MoonBit typed Schema codec / constructor helper in `opraying/effect/Schema`.
pub fn[T, Enc] SchemaWith::plain(
  self : SchemaWith[T, Enc, @Effect.NoEnv, @Effect.NoEnv],
) -> Schema[T, Enc] = "%identity"

///|
/// - **Upstream**: `effect/Schema.decodeUnknownEffect`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#decodeUnknownEffect
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L1536
pub fn[T, Enc, RD, RE, X] SchemaWith::decode_unknown_in(
  self : SchemaWith[T, Enc, RD, RE],
  input : X,
) -> @Effect.Effect[T, SchemaError, RD] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map_error(
      ffi_decode_unknown_effect(@ffi.js(self))(@ffi.js(input)),
      schema_error,
    ),
  )
}

///|
/// - **Upstream**: `effect/Schema.encodeUnknownEffect`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#encodeUnknownEffect
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L1953
pub fn[T, Enc, RD, RE] SchemaWith::encode_in(
  self : SchemaWith[T, Enc, RD, RE],
  value : T,
) -> @Effect.Effect[Enc, SchemaError, RE] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map_error(
      ffi_encode_unknown_effect(@ffi.js(self))(@ffi.js(value)),
      schema_error,
    ),
  )
}
