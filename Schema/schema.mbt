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
pub fn[X] Unknown::from(value : X) -> Unknown = "%identity"

///|
/// Why a value does not fit a schema.
pub(all) suberror SchemaError {
  SchemaError(message~ : String)
}

///|
pub impl Show for SchemaError with fn output(self, logger) {
  let SchemaError(message~) = self
  logger.write_string(message)
}

///|
pub extend SchemaError with Show::{to_string, output}

///|
fn schema_error(e : @ffi.Js) -> @ffi.Js {
  @ffi.js(SchemaError(message=ffi_message(e)))
}

///|
/// View a JavaScript value as a schema. Unchecked: how a binding states the
/// types of a schema made elsewhere.
pub fn[V, T, Enc] unsafe_from_js(value : V) -> Schema[T, Enc] = "%identity"

///|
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
pub fn string() -> Schema[String, String] {
  make(primitive("String"))
}

///|
/// Any JavaScript number.
pub fn number() -> Schema[Double, Double] {
  make(primitive("Number"))
}

///|
/// An integer (`Schema.Int`): a number that passes `Schema.isInt()`.
pub fn int() -> Schema[Int32, Int32] {
  make(ffi_check(primitive("Number"), ffi_is_int()))
}

///|
pub fn bool() -> Schema[Bool, Bool] {
  make(primitive("Boolean"))
}

///|
pub fn unknown() -> Schema[Unknown, Unknown] {
  make(primitive("Unknown"))
}

///|
/// Exactly this string.
pub fn literal(value : String) -> Schema[String, String] {
  make(ffi_literal(value))
}

///|
/// One of these strings.
pub fn literals(values : Array[String]) -> Schema[String, String] {
  make(ffi_literals(FixedArray::from_array(values)))
}

// ---- containers ---------------------------------------------------------------

///|
/// A JavaScript array, as a `FixedArray` (no copy).
pub fn[T, E] array(item : Schema[T, E]) -> Schema[FixedArray[T], FixedArray[E]] {
  make(ffi_array(@ffi.js(item)))
}

///|
/// A JavaScript array, as a growable `Array` (copied on decode and encode).
pub fn[T, E] array_of(item : Schema[T, E]) -> Schema[Array[T], FixedArray[E]] {
  let plain = ffi_array(@ffi.js(item))
  let target = ffi_declare(fn(_) { true })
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
pub fn[T, E] from_json_string(schema : Schema[T, E]) -> Schema[T, String] {
  make(ffi_from_json_string(@ffi.js(schema)))
}

// ---- use ----------------------------------------------------------------------

///|
/// Decode an encoded value. The effect needs nothing, so it fits any `R`.
pub fn[T, Enc, R] Schema::decode(
  self : Schema[T, Enc],
  input : Enc,
) -> @Effect.Effect[T, SchemaError, R] {
  self.decode_unknown(input)
}

///|
/// Validate and decode any value.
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
pub fn[T, Enc] Schema::to_json_schema(self : Schema[T, Enc]) -> String {
  ffi_json_schema_text(
    ffi_to_json_schema_document(ffi_to_encoded(@ffi.js(self))),
  )
}

///|
/// A schema with services seen as a plain one, when both bundles are `NoEnv`.
pub fn[T, Enc] SchemaWith::plain(
  self : SchemaWith[T, Enc, @Effect.NoEnv, @Effect.NoEnv],
) -> Schema[T, Enc] = "%identity"

///|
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
