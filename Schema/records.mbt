///|
/// One field of a record: its key on the wire, its schema, and how to read
/// it from the MoonBit value.
pub struct Field[T, A] {
  priv name : String
  priv schema : @ffi.Js
  priv read : (@ffi.Js) -> A
  priv write : (T) -> @ffi.Js
}

///|
/// A required field.
///
/// - **Upstream**: `effect/schema/Model.Field`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/schema/Model#Field
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/schema/Model.ts
pub fn[T, A, E] field(
  name : String,
  schema : Schema[A, E],
  get : (T) -> A,
) -> Field[T, A] {
  {
    name,
    schema: @ffi.js(schema),
    read: fn(v) { v.cast() },
    write: fn(t) { @ffi.js(get(t)) },
  }
}

///|
/// A key that may be absent or `undefined` (`Schema.optional`).
/// The option is built here, in MoonBit, so it is right for every `A`
/// (a `Double?` is boxed, an `Int?` is not).
///
/// - **Upstream**: `effect/Schema.optional`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#optional
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L2435
pub fn[T, A, E] optional_field(
  name : String,
  schema : Schema[A, E],
  get : (T) -> A?,
) -> Field[T, A?] {
  {
    name,
    schema: ffi_optional(@ffi.js(schema)),
    read: fn(v) { if ffi_is_undefined(v) { None } else { Some(v.cast()) } },
    write: fn(t) {
      match get(t) {
        Some(a) => @ffi.js(a)
        None => ffi_omit_sentinel()
      }
    },
  }
}

///|
/// A strict optional key (`Schema.optionalKey`): the key may be absent,
/// rejects `undefined`, and produces clean JSON Schema without a spurious `null` branch.
///
/// - **Upstream**: `effect/Schema.optionalKey`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#optionalKey
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L2398
pub fn[T, A, E] optional_key_field(
  name : String,
  schema : Schema[A, E],
  get : (T) -> A?,
) -> Field[T, A?] {
  {
    name,
    schema: ffi_optional_key_raw(@ffi.js(schema)),
    read: fn(v) { if ffi_is_undefined(v) { None } else { Some(v.cast()) } },
    write: fn(t) {
      match get(t) {
        Some(a) => @ffi.js(a)
        None => ffi_omit_sentinel()
      }
    },
  }
}

// ---- Zero-arity-limit Object Builder (`Obj[T]`) & `HasSchema` trait ----------

///|
/// Stateful field collector for building arbitrary-arity struct schemas via `object`.
pub struct Obj[T] {
  priv fields : Array[(String, @ffi.Js)]
  priv writers : Array[(T, @ffi.Js) -> Unit]
  priv mut current : @ffi.Js
}

///|
fn apply_field_meta(
  raw : @ffi.Js,
  description : String?,
  message_missing_key : String?,
) -> @ffi.Js {
  let with_desc = match description {
    Some(d) =>
      ffi_schema_annotate(
        raw,
        build_annotations_obj(
          None,
          Some(d),
          None,
          None,
          None,
          None,
          None,
          None,
          None,
          None,
        ),
      )
    None => raw
  }
  match message_missing_key {
    Some(m) =>
      ffi_annotate_key_raw(
        build_annotations_obj(
          None,
          None,
          None,
          None,
          None,
          None,
          None,
          None,
          None,
          Some(m),
        ),
      )(with_desc)
    None => with_desc
  }
}

///|
fn push_unique_field(
  fields : Array[(String, @ffi.Js)],
  name : String,
  schema_js : @ffi.Js,
) -> Unit {
  for pair in fields {
    if pair.0 == name {
      abort("Schema.object: duplicate field '" + name + "'")
    }
  }
  fields.push((name, schema_js))
}

///|
/// Declare a required field on an `Obj[T]` builder.
///
/// - **Extension**: Zero-arity-limit struct field builder in `opraying/effect/Schema`.
pub fn[T, A, E] Obj::req(
  self : Obj[T],
  name : String,
  schema : Schema[A, E],
  get : (T) -> A,
  description? : String,
  message_missing_key? : String,
) -> () -> A {
  push_unique_field(
    self.fields,
    name,
    apply_field_meta(@ffi.js(schema), description, message_missing_key),
  )
  self.writers.push(fn(t, out) { @ffi.ffi_obj_set(out, name, @ffi.js(get(t))) })
  fn() { ffi_field(self.current, name).cast() }
}

///|
/// Declare a strict optional key (`Schema.optionalKey`) on an `Obj[T]` builder:
/// `None` truly omits the key on encode and keeps JSON Schema free of spurious `null`.
///
/// - **Extension**: Strict optional key builder in `opraying/effect/Schema`.
pub fn[T, A, E] Obj::opt(
  self : Obj[T],
  name : String,
  schema : Schema[A, E],
  get : (T) -> A?,
  description? : String,
) -> () -> A? {
  let annotated = apply_field_meta(@ffi.js(schema), description, None)
  push_unique_field(self.fields, name, ffi_optional_key_raw(annotated))
  self.writers.push(fn(t, out) {
    match get(t) {
      Some(a) => @ffi.ffi_obj_set(out, name, @ffi.js(a))
      None => ()
    }
  })
  fn() {
    if ffi_obj_has(self.current, name) {
      Some(ffi_field(self.current, name).cast())
    } else {
      None
    }
  }
}

///|
/// Declare a permissive optional/nullable key (`optionalKey(NullOr(schema))`):
/// accepts absent key or `null` as `None`, omits the key on encode.
///
/// - **Extension**: Optional-or-null key builder in `opraying/effect/Schema`.
pub fn[T, A, E] Obj::opt_nullable(
  self : Obj[T],
  name : String,
  schema : Schema[A, E],
  get : (T) -> A?,
  description? : String,
) -> () -> A? {
  let annotated = apply_field_meta(
    ffi_null_or(@ffi.js(schema)),
    description,
    None,
  )
  push_unique_field(self.fields, name, ffi_optional_key_raw(annotated))
  self.writers.push(fn(t, out) {
    match get(t) {
      Some(a) => @ffi.ffi_obj_set(out, name, @ffi.js(a))
      None => ()
    }
  })
  fn() {
    if !ffi_obj_has(self.current, name) {
      None
    } else {
      let v = ffi_field(self.current, name)
      if ffi_is_null(v) || ffi_is_undefined(v) {
        None
      } else {
        Some(v.cast())
      }
    }
  }
}

///|
/// Declare a field that defaults to `default_value()` when absent or `undefined` on decode.
///
/// - **Extension**: Decoding-default field builder in `opraying/effect/Schema`.
pub fn[T, A, E] Obj::with_default(
  self : Obj[T],
  name : String,
  schema : Schema[A, E],
  default_value : () -> A,
  get : (T) -> A,
  description? : String,
) -> () -> A {
  let annotated = apply_field_meta(@ffi.js(schema), description, None)
  push_unique_field(self.fields, name, ffi_optional(annotated))
  self.writers.push(fn(t, out) { @ffi.ffi_obj_set(out, name, @ffi.js(get(t))) })
  fn() {
    if !ffi_obj_has(self.current, name) {
      default_value()
    } else {
      let v = ffi_field(self.current, name)
      if ffi_is_undefined(v) {
        default_value()
      } else {
        v.cast()
      }
    }
  }
}

///|
/// Declare a fixed `_tag` literal discriminator on an `Obj[T]` builder.
///
/// - **Extension**: Tagged object discriminator helper in `opraying/effect/Schema`.
pub fn[T] Obj::tag(self : Obj[T], tag_value : String) -> Unit {
  push_unique_field(self.fields, "_tag", ffi_literal(tag_value))
  self.writers.push(fn(_, out) {
    @ffi.ffi_obj_set(out, "_tag", @ffi.js(tag_value))
  })
}

///|
/// Build a `Schema[T, Wire]` for any struct with arbitrary field count (no arity limit)
/// and re-entrant decoding support (safe inside recursive `suspend` schemas).
///
/// - **Extension**: Zero-arity-limit struct codec builder in `opraying/effect/Schema`.
pub fn[T] object(
  build_spec : (Obj[T]) -> () -> T,
  title? : String,
  description? : String,
  identifier? : String,
) -> Schema[T, Wire] {
  let obj : Obj[T] = { fields: [], writers: [], current: @ffi.ffi_undefined(), }
  let ctor = build_spec(obj)
  let raw_fields = @ffi.ffi_obj_new()
  for pair in obj.fields {
    @ffi.ffi_obj_set(raw_fields, pair.0, pair.1)
  }
  let plain0 = ffi_struct(raw_fields)
  let plain = if title is None && description is None && identifier is None {
    plain0
  } else {
    ffi_schema_annotate(
      plain0,
      build_annotations_obj(
        title,
        description,
        None,
        identifier,
        None,
        None,
        None,
        None,
        None,
        None,
      ),
    )
  }
  let writers = obj.writers
  let target = ffi_declare(fn(_) { true })
  let tr = ffi_transform(
    ffi_transform_options(
      fn(raw) {
        let prev = obj.current
        obj.current = raw
        defer {
          obj.current = prev
        }
        @ffi.js(ctor())
      },
      fn(val) {
        let t : T = val.cast()
        let out = @ffi.ffi_obj_new()
        for w in writers {
          w(t, out)
        }
        out
      },
    ),
  )
  make_schema(ffi_decode_to(target, tr)(plain))
}

// ---- Service-ful Struct Builder (`ObjWith[T, RD, RE]`) ----------------------

///|
/// Stateful field collector for building arbitrary-arity struct schemas whose fields
/// may require Effect services `RD` (decoding) and `RE` (encoding).
pub struct ObjWith[T, RD, RE] {
  priv fields : Array[(String, @ffi.Js)]
  priv writers : Array[(T, @ffi.Js) -> Unit]
  priv mut current : @ffi.Js
  priv _phantom_rd : RD?
  priv _phantom_re : RE?
}

///|
/// Declare a plain (service-free) required field on an `ObjWith[T, RD, RE]` builder.
///
/// - **Extension**: Service-ful struct field builder in `opraying/effect/Schema`.
pub fn[T, RD, RE, A, E] ObjWith::req(
  self : ObjWith[T, RD, RE],
  name : String,
  schema : Schema[A, E],
  get : (T) -> A,
  description? : String,
  message_missing_key? : String,
) -> () -> A {
  push_unique_field(
    self.fields,
    name,
    apply_field_meta(@ffi.js(schema), description, message_missing_key),
  )
  self.writers.push(fn(t, out) { @ffi.ffi_obj_set(out, name, @ffi.js(get(t))) })
  fn() { ffi_field(self.current, name).cast() }
}

///|
/// Declare a service-requiring required field (`SchemaWith[A, E, RD, RE]`) on an
/// `ObjWith[T, RD, RE]` builder, propagating `RD` and `RE` to the enclosing struct schema.
///
/// - **Extension**: Service-ful struct field builder in `opraying/effect/Schema`.
pub fn[T, RD, RE, A, E] ObjWith::req_with(
  self : ObjWith[T, RD, RE],
  name : String,
  schema : SchemaWith[A, E, RD, RE],
  get : (T) -> A,
  description? : String,
  message_missing_key? : String,
) -> () -> A {
  push_unique_field(
    self.fields,
    name,
    apply_field_meta(@ffi.js(schema), description, message_missing_key),
  )
  self.writers.push(fn(t, out) { @ffi.ffi_obj_set(out, name, @ffi.js(get(t))) })
  fn() { ffi_field(self.current, name).cast() }
}

///|
/// Declare a plain (service-free) optional key (`Schema.optionalKey`) on an `ObjWith[T, RD, RE]`.
///
/// - **Extension**: Service-ful struct optional key builder in `opraying/effect/Schema`.
pub fn[T, RD, RE, A, E] ObjWith::opt(
  self : ObjWith[T, RD, RE],
  name : String,
  schema : Schema[A, E],
  get : (T) -> A?,
  description? : String,
) -> () -> A? {
  let annotated = apply_field_meta(@ffi.js(schema), description, None)
  push_unique_field(self.fields, name, ffi_optional_key_raw(annotated))
  self.writers.push(fn(t, out) {
    match get(t) {
      Some(a) => @ffi.ffi_obj_set(out, name, @ffi.js(a))
      None => ()
    }
  })
  fn() {
    if ffi_obj_has(self.current, name) {
      Some(ffi_field(self.current, name).cast())
    } else {
      None
    }
  }
}

///|
/// Declare a service-requiring optional key (`SchemaWith[A, E, RD, RE]`) on an `ObjWith[T, RD, RE]`.
///
/// - **Extension**: Service-ful struct optional key builder in `opraying/effect/Schema`.
pub fn[T, RD, RE, A, E] ObjWith::opt_with(
  self : ObjWith[T, RD, RE],
  name : String,
  schema : SchemaWith[A, E, RD, RE],
  get : (T) -> A?,
  description? : String,
) -> () -> A? {
  let annotated = apply_field_meta(@ffi.js(schema), description, None)
  push_unique_field(self.fields, name, ffi_optional_key_raw(annotated))
  self.writers.push(fn(t, out) {
    match get(t) {
      Some(a) => @ffi.ffi_obj_set(out, name, @ffi.js(a))
      None => ()
    }
  })
  fn() {
    if ffi_obj_has(self.current, name) {
      Some(ffi_field(self.current, name).cast())
    } else {
      None
    }
  }
}

///|
/// Declare a fixed `_tag` literal discriminator on an `ObjWith[T, RD, RE]` builder.
///
/// - **Extension**: Tagged discriminator on `ObjWith` in `opraying/effect/Schema`.
pub fn[T, RD, RE] ObjWith::tag(
  self : ObjWith[T, RD, RE],
  tag_value : String,
) -> Unit {
  push_unique_field(self.fields, "_tag", ffi_literal(tag_value))
  self.writers.push(fn(_, out) {
    @ffi.ffi_obj_set(out, "_tag", @ffi.js(tag_value))
  })
}

///|
/// Build a service-requiring `SchemaWith[T, Wire, RD, RE]` for any struct whose
/// fields may include `SchemaWith` codecs.
///
/// - **Extension**: Service-ful zero-arity-limit struct builder in `opraying/effect/Schema`.
pub fn[T, RD, RE] object_with(
  build_spec : (ObjWith[T, RD, RE]) -> () -> T,
  title? : String,
  description? : String,
  identifier? : String,
) -> SchemaWith[T, Wire, RD, RE] {
  let obj : ObjWith[T, RD, RE] = {
    fields: [],
    writers: [],
    current: @ffi.ffi_undefined(),
    _phantom_rd: None,
    _phantom_re: None,
  }
  let ctor = build_spec(obj)
  let raw_fields = @ffi.ffi_obj_new()
  for pair in obj.fields {
    @ffi.ffi_obj_set(raw_fields, pair.0, pair.1)
  }
  let plain0 = ffi_struct(raw_fields)
  let plain = if title is None && description is None && identifier is None {
    plain0
  } else {
    ffi_schema_annotate(
      plain0,
      build_annotations_obj(
        title,
        description,
        None,
        identifier,
        None,
        None,
        None,
        None,
        None,
        None,
      ),
    )
  }
  let writers = obj.writers
  let target = ffi_declare(fn(_) { true })
  let tr = ffi_transform(
    ffi_transform_options(
      fn(raw) {
        let prev = obj.current
        obj.current = raw
        defer {
          obj.current = prev
        }
        @ffi.js(ctor())
      },
      fn(val) {
        let t : T = val.cast()
        let out = @ffi.ffi_obj_new()
        for w in writers {
          w(t, out)
        }
        out
      },
    ),
  )
  make_with(ffi_decode_to(target, tr)(plain))
}

///|
/// Type-to-runtime Schema trait: implement `HasSchema` on domain structs/enums
/// to derive `schema_of()`, `decode_json_as(...)`, and `encode_json_as(...)` from types.
///
/// Performance tip: return a module-level `let` constant from `schema()` rather than
/// rebuilding `@Schema.object(...)` on every call so Effect's AST-keyed parser cache hits.
pub(open) trait HasSchema {
  fn schema() -> Schema[Self, Wire]
}

///|
/// Retrieve the runtime `Schema[T, Wire]` for any `T : HasSchema` via type inference.
///
/// - **Extension**: Type-driven Schema lookup in `opraying/effect/Schema`.
pub fn[T : HasSchema] schema_of() -> Schema[T, Wire] {
  T::schema()
}

///|
/// Decode JSON text directly into any `T : HasSchema` (`Effect`).
///
/// - **Extension**: Type-driven JSON decode in `opraying/effect/Schema`.
pub fn[T : HasSchema, R] decode_json_as(
  json_text : String,
  errors? : ParseErrors,
  on_excess_property? : ExcessProperty,
  disable_checks? : Bool,
  concurrency? : @Effect.Concurrency,
  report_input? : Bool,
) -> @Effect.Effect[T, SchemaError, R] {
  T::schema().decode_json(
    json_text,
    errors?,
    on_excess_property?,
    disable_checks?,
    concurrency?,
    report_input?,
  )
}

///|
/// Synchronously decode JSON text into any `T : HasSchema`.
///
/// - **Extension**: Type-driven synchronous JSON decode in `opraying/effect/Schema`.
pub fn[T : HasSchema] decode_json_as_sync(
  json_text : String,
  errors? : ParseErrors,
  on_excess_property? : ExcessProperty,
  disable_checks? : Bool,
  report_input? : Bool,
) -> T raise SchemaError {
  T::schema().decode_json_sync(
    json_text,
    errors?,
    on_excess_property?,
    disable_checks?,
    report_input?,
  )
}

///|
/// Encode any `T : HasSchema` directly to JSON text (`Effect`).
///
/// - **Extension**: Type-driven JSON encode in `opraying/effect/Schema`.
pub fn[T : HasSchema, R] encode_json_as(
  value : T,
) -> @Effect.Effect[String, SchemaError, R] {
  T::schema().encode_json(value)
}

///|
/// Synchronously encode any `T : HasSchema` to JSON text.
///
/// - **Extension**: Type-driven synchronous JSON encode in `opraying/effect/Schema`.
pub fn[T : HasSchema] encode_json_as_sync(
  value : T,
  indent? : Int32,
) -> String raise SchemaError {
  T::schema().encode_json_sync(value, indent?)
}

///|
/// Synchronously decode a MoonBit `Json` value into any `T : HasSchema`.
///
/// - **Extension**: Type-driven synchronous `Json` decode in `opraying/effect/Schema`.
pub fn[T : HasSchema] decode_json_value_as_sync(
  value : Json,
  errors? : ParseErrors,
  on_excess_property? : ExcessProperty,
  disable_checks? : Bool,
  report_input? : Bool,
) -> T raise SchemaError {
  T::schema().decode_json_value_sync(
    value,
    errors?,
    on_excess_property?,
    disable_checks?,
    report_input?,
  )
}

///|
/// Synchronously encode any `T : HasSchema` into a MoonBit `Json` value.
///
/// - **Extension**: Type-driven synchronous `Json` encode in `opraying/effect/Schema`.
pub fn[T : HasSchema] encode_json_value_as_sync(
  value : T,
) -> Json raise SchemaError {
  T::schema().encode_json_value_sync(value)
}

///|
/// One payload position of an enum constructor: its key and its schema.
pub struct Slot[A] {
  priv name : String
  priv schema : @ffi.Js
  priv read : (@ffi.Js) -> A
  priv write : (A) -> @ffi.Js
}

///|
/// - **Extension**: MoonBit typed Schema codec / constructor helper in `opraying/effect/Schema`.
pub fn[A, E] slot(name : String, schema : Schema[A, E]) -> Slot[A] {
  {
    name,
    schema: @ffi.js(schema),
    read: fn(v) { v.cast() },
    write: fn(a) { @ffi.js(a) },
  }
}

///|
/// A payload key that may be absent.
///
/// - **Upstream**: `effect/Schema.optional`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#optional
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L2435
pub fn[A, E] optional_slot(name : String, schema : Schema[A, E]) -> Slot[A?] {
  {
    name,
    schema: ffi_optional(@ffi.js(schema)),
    read: fn(v) { if ffi_is_undefined(v) { None } else { Some(v.cast()) } },
    write: fn(a) {
      match a {
        Some(a) => @ffi.js(a)
        None => @ffi.ffi_undefined()
      }
    },
  }
}

///|
/// A plain JavaScript object with these keys <-> a MoonBit value: a
/// `Schema.Struct` joined to the value by `decodeTo(declare(accepts), transform)`.
/// `accepts` is the decoded side: `Schema.Union` asks it which member encodes a value.
fn record(
  names : FixedArray[String],
  schemas : FixedArray[@ffi.Js],
  accepts : (@ffi.Js) -> Bool,
  decode : (@ffi.Js) -> @ffi.Js,
  encode : (@ffi.Js) -> FixedArray[@ffi.Js],
) -> @ffi.Js {
  let plain = ffi_struct(ffi_object(names, schemas))
  let transformation = ffi_transform(
    ffi_transform_options(decode, fn(value) { ffi_object(names, encode(value)) }),
  )
  // `NullOr` / `optional` around a union ask every member about null and
  // undefined too: those are never a MoonBit record or constructor.
  let guarded = fn(v) { !ffi_is_null(v) && !ffi_is_undefined(v) && accepts(v) }
  ffi_decode_to(ffi_declare(guarded), transformation)(plain)
}

///|
/// One constructor of an enum, as a member of a tagged union.
#external
pub type Variant[T]

///|
fn[T] variant(schema : @ffi.Js) -> Variant[T] = "%identity"

///|
/// A tagged union: `{ _tag: "...", ...payload }` on the wire, a MoonBit enum
/// in memory. Decoding picks the member by `_tag`, encoding by the
/// constructor.
///
/// - **Upstream**: `effect/Schema.Union`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#Union
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L4941
pub fn[T] tagged_union(variants : ArrayView[Variant[T]]) -> Schema[T, Wire] {
  make(
    ffi_union(
      FixedArray::makei(variants.length(), fn(i) { @ffi.js(variants[i]) }),
    ),
  )
}

///|
/// A constructor without payload.
///
/// - **Upstream**: `effect/Schema.Literal`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#Literal
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L2718
pub fn[T] variant0(
  tag : String,
  value : T,
  matches : (T) -> Bool,
) -> Variant[T] {
  variant(
    record(
      ["_tag"],
      [ffi_literal(tag)],
      fn(v) { matches(v.cast()) },
      fn(_) { @ffi.js(value) },
      fn(_) { [@ffi.js(tag)] },
    ),
  )
}

///|
/// A record of 1 field: `make` builds the MoonBit value, each field reads it back.
///
/// - **Upstream**: `effect/Schema.Struct`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#Struct
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L3364
pub fn[T, A] struct1(make : (A) -> T, a : Field[T, A]) -> Schema[T, Wire] {
  make_schema(
    record(
      [a.name],
      [a.schema],
      fn(_) { true },
      fn(o) { @ffi.js(make((a.read)(ffi_field(o, a.name)))) },
      fn(t) {
        let t : T = t.cast()
        [(a.write)(t)]
      },
    ),
  )
}

///|
/// A record of 2 fields: `make` builds the MoonBit value, each field reads it back.
///
/// - **Upstream**: `effect/Schema.Struct`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#Struct
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L3364
pub fn[T, A, B] struct2(
  make : (A, B) -> T,
  a : Field[T, A],
  b : Field[T, B],
) -> Schema[T, Wire] {
  make_schema(
    record(
      [a.name, b.name],
      [a.schema, b.schema],
      fn(_) { true },
      fn(o) {
        @ffi.js(
          make((a.read)(ffi_field(o, a.name)), (b.read)(ffi_field(o, b.name))),
        )
      },
      fn(t) {
        let t : T = t.cast()
        [(a.write)(t), (b.write)(t)]
      },
    ),
  )
}

///|
/// A record of 3 fields: `make` builds the MoonBit value, each field reads it back.
///
/// - **Extension**: MoonBit typed Schema codec / constructor helper in `opraying/effect/Schema`.
pub fn[T, A, B, C] struct3(
  make : (A, B, C) -> T,
  a : Field[T, A],
  b : Field[T, B],
  c : Field[T, C],
) -> Schema[T, Wire] {
  make_schema(
    record(
      [a.name, b.name, c.name],
      [a.schema, b.schema, c.schema],
      fn(_) { true },
      fn(o) {
        @ffi.js(
          make(
            (a.read)(ffi_field(o, a.name)),
            (b.read)(ffi_field(o, b.name)),
            (c.read)(ffi_field(o, c.name)),
          ),
        )
      },
      fn(t) {
        let t : T = t.cast()
        [(a.write)(t), (b.write)(t), (c.write)(t)]
      },
    ),
  )
}

///|
/// A record of 4 fields: `make` builds the MoonBit value, each field reads it back.
///
/// - **Extension**: MoonBit typed Schema codec / constructor helper in `opraying/effect/Schema`.
pub fn[T, A, B, C, D] struct4(
  make : (A, B, C, D) -> T,
  a : Field[T, A],
  b : Field[T, B],
  c : Field[T, C],
  d : Field[T, D],
) -> Schema[T, Wire] {
  make_schema(
    record(
      [a.name, b.name, c.name, d.name],
      [a.schema, b.schema, c.schema, d.schema],
      fn(_) { true },
      fn(o) {
        @ffi.js(
          make(
            (a.read)(ffi_field(o, a.name)),
            (b.read)(ffi_field(o, b.name)),
            (c.read)(ffi_field(o, c.name)),
            (d.read)(ffi_field(o, d.name)),
          ),
        )
      },
      fn(t) {
        let t : T = t.cast()
        [(a.write)(t), (b.write)(t), (c.write)(t), (d.write)(t)]
      },
    ),
  )
}

///|
/// A record of 5 fields: `make` builds the MoonBit value, each field reads it back.
///
/// - **Extension**: MoonBit typed Schema codec / constructor helper in `opraying/effect/Schema`.
pub fn[T, A, B, C, D, E] struct5(
  make : (A, B, C, D, E) -> T,
  a : Field[T, A],
  b : Field[T, B],
  c : Field[T, C],
  d : Field[T, D],
  e : Field[T, E],
) -> Schema[T, Wire] {
  make_schema(
    record(
      [a.name, b.name, c.name, d.name, e.name],
      [a.schema, b.schema, c.schema, d.schema, e.schema],
      fn(_) { true },
      fn(o) {
        @ffi.js(
          make(
            (a.read)(ffi_field(o, a.name)),
            (b.read)(ffi_field(o, b.name)),
            (c.read)(ffi_field(o, c.name)),
            (d.read)(ffi_field(o, d.name)),
            (e.read)(ffi_field(o, e.name)),
          ),
        )
      },
      fn(t) {
        let t : T = t.cast()
        [(a.write)(t), (b.write)(t), (c.write)(t), (d.write)(t), (e.write)(t)]
      },
    ),
  )
}

///|
/// A record of 6 fields: `make` builds the MoonBit value, each field reads it back.
///
/// - **Extension**: MoonBit typed Schema codec / constructor helper in `opraying/effect/Schema`.
pub fn[T, A, B, C, D, E, F] struct6(
  make : (A, B, C, D, E, F) -> T,
  a : Field[T, A],
  b : Field[T, B],
  c : Field[T, C],
  d : Field[T, D],
  e : Field[T, E],
  f : Field[T, F],
) -> Schema[T, Wire] {
  make_schema(
    record(
      [a.name, b.name, c.name, d.name, e.name, f.name],
      [a.schema, b.schema, c.schema, d.schema, e.schema, f.schema],
      fn(_) { true },
      fn(o) {
        @ffi.js(
          make(
            (a.read)(ffi_field(o, a.name)),
            (b.read)(ffi_field(o, b.name)),
            (c.read)(ffi_field(o, c.name)),
            (d.read)(ffi_field(o, d.name)),
            (e.read)(ffi_field(o, e.name)),
            (f.read)(ffi_field(o, f.name)),
          ),
        )
      },
      fn(t) {
        let t : T = t.cast()
        [
          (a.write)(t),
          (b.write)(t),
          (c.write)(t),
          (d.write)(t),
          (e.write)(t),
          (f.write)(t),
        ]
      },
    ),
  )
}

///|
/// A record of 7 fields: `make` builds the MoonBit value, each field reads it back.
///
/// - **Extension**: MoonBit typed Schema codec / constructor helper in `opraying/effect/Schema`.
pub fn[T, A, B, C, D, E, F, G] struct7(
  make : (A, B, C, D, E, F, G) -> T,
  a : Field[T, A],
  b : Field[T, B],
  c : Field[T, C],
  d : Field[T, D],
  e : Field[T, E],
  f : Field[T, F],
  g : Field[T, G],
) -> Schema[T, Wire] {
  make_schema(
    record(
      [a.name, b.name, c.name, d.name, e.name, f.name, g.name],
      [a.schema, b.schema, c.schema, d.schema, e.schema, f.schema, g.schema],
      fn(_) { true },
      fn(o) {
        @ffi.js(
          make(
            (a.read)(ffi_field(o, a.name)),
            (b.read)(ffi_field(o, b.name)),
            (c.read)(ffi_field(o, c.name)),
            (d.read)(ffi_field(o, d.name)),
            (e.read)(ffi_field(o, e.name)),
            (f.read)(ffi_field(o, f.name)),
            (g.read)(ffi_field(o, g.name)),
          ),
        )
      },
      fn(t) {
        let t : T = t.cast()
        [
          (a.write)(t),
          (b.write)(t),
          (c.write)(t),
          (d.write)(t),
          (e.write)(t),
          (f.write)(t),
          (g.write)(t),
        ]
      },
    ),
  )
}

///|
/// A record of 8 fields: `make` builds the MoonBit value, each field reads it back.
///
/// - **Extension**: MoonBit typed Schema codec / constructor helper in `opraying/effect/Schema`.
pub fn[T, A, B, C, D, E, F, G, H] struct8(
  make : (A, B, C, D, E, F, G, H) -> T,
  a : Field[T, A],
  b : Field[T, B],
  c : Field[T, C],
  d : Field[T, D],
  e : Field[T, E],
  f : Field[T, F],
  g : Field[T, G],
  h : Field[T, H],
) -> Schema[T, Wire] {
  make_schema(
    record(
      [a.name, b.name, c.name, d.name, e.name, f.name, g.name, h.name],
      [
        a.schema,
        b.schema,
        c.schema,
        d.schema,
        e.schema,
        f.schema,
        g.schema,
        h.schema,
      ],
      fn(_) { true },
      fn(o) {
        @ffi.js(
          make(
            (a.read)(ffi_field(o, a.name)),
            (b.read)(ffi_field(o, b.name)),
            (c.read)(ffi_field(o, c.name)),
            (d.read)(ffi_field(o, d.name)),
            (e.read)(ffi_field(o, e.name)),
            (f.read)(ffi_field(o, f.name)),
            (g.read)(ffi_field(o, g.name)),
            (h.read)(ffi_field(o, h.name)),
          ),
        )
      },
      fn(t) {
        let t : T = t.cast()
        [
          (a.write)(t),
          (b.write)(t),
          (c.write)(t),
          (d.write)(t),
          (e.write)(t),
          (f.write)(t),
          (g.write)(t),
          (h.write)(t),
        ]
      },
    ),
  )
}

///|
/// A record of 9 fields: `make` builds the MoonBit value, each field reads it back.
///
/// - **Extension**: MoonBit typed Schema codec / constructor helper in `opraying/effect/Schema`.
pub fn[T, A, B, C, D, E, F, G, H, I] struct9(
  make : (A, B, C, D, E, F, G, H, I) -> T,
  a : Field[T, A],
  b : Field[T, B],
  c : Field[T, C],
  d : Field[T, D],
  e : Field[T, E],
  f : Field[T, F],
  g : Field[T, G],
  h : Field[T, H],
  i : Field[T, I],
) -> Schema[T, Wire] {
  make_schema(
    record(
      [a.name, b.name, c.name, d.name, e.name, f.name, g.name, h.name, i.name],
      [
        a.schema,
        b.schema,
        c.schema,
        d.schema,
        e.schema,
        f.schema,
        g.schema,
        h.schema,
        i.schema,
      ],
      fn(_) { true },
      fn(o) {
        @ffi.js(
          make(
            (a.read)(ffi_field(o, a.name)),
            (b.read)(ffi_field(o, b.name)),
            (c.read)(ffi_field(o, c.name)),
            (d.read)(ffi_field(o, d.name)),
            (e.read)(ffi_field(o, e.name)),
            (f.read)(ffi_field(o, f.name)),
            (g.read)(ffi_field(o, g.name)),
            (h.read)(ffi_field(o, h.name)),
            (i.read)(ffi_field(o, i.name)),
          ),
        )
      },
      fn(t) {
        let t : T = t.cast()
        [
          (a.write)(t),
          (b.write)(t),
          (c.write)(t),
          (d.write)(t),
          (e.write)(t),
          (f.write)(t),
          (g.write)(t),
          (h.write)(t),
          (i.write)(t),
        ]
      },
    ),
  )
}

///|
/// A record of 10 fields: `make` builds the MoonBit value, each field reads it back.
///
/// - **Extension**: MoonBit typed Schema codec / constructor helper in `opraying/effect/Schema`.
pub fn[T, A, B, C, D, E, F, G, H, I, J] struct10(
  make : (A, B, C, D, E, F, G, H, I, J) -> T,
  a : Field[T, A],
  b : Field[T, B],
  c : Field[T, C],
  d : Field[T, D],
  e : Field[T, E],
  f : Field[T, F],
  g : Field[T, G],
  h : Field[T, H],
  i : Field[T, I],
  j : Field[T, J],
) -> Schema[T, Wire] {
  make_schema(
    record(
      [
        a.name,
        b.name,
        c.name,
        d.name,
        e.name,
        f.name,
        g.name,
        h.name,
        i.name,
        j.name,
      ],
      [
        a.schema,
        b.schema,
        c.schema,
        d.schema,
        e.schema,
        f.schema,
        g.schema,
        h.schema,
        i.schema,
        j.schema,
      ],
      fn(_) { true },
      fn(o) {
        @ffi.js(
          make(
            (a.read)(ffi_field(o, a.name)),
            (b.read)(ffi_field(o, b.name)),
            (c.read)(ffi_field(o, c.name)),
            (d.read)(ffi_field(o, d.name)),
            (e.read)(ffi_field(o, e.name)),
            (f.read)(ffi_field(o, f.name)),
            (g.read)(ffi_field(o, g.name)),
            (h.read)(ffi_field(o, h.name)),
            (i.read)(ffi_field(o, i.name)),
            (j.read)(ffi_field(o, j.name)),
          ),
        )
      },
      fn(t) {
        let t : T = t.cast()
        [
          (a.write)(t),
          (b.write)(t),
          (c.write)(t),
          (d.write)(t),
          (e.write)(t),
          (f.write)(t),
          (g.write)(t),
          (h.write)(t),
          (i.write)(t),
          (j.write)(t),
        ]
      },
    ),
  )
}

///|
/// A record of 11 fields: `make` builds the MoonBit value, each field reads it back.
///
/// - **Extension**: MoonBit typed Schema codec / constructor helper in `opraying/effect/Schema`.
pub fn[T, A, B, C, D, E, F, G, H, I, J, K] struct11(
  make : (A, B, C, D, E, F, G, H, I, J, K) -> T,
  a : Field[T, A],
  b : Field[T, B],
  c : Field[T, C],
  d : Field[T, D],
  e : Field[T, E],
  f : Field[T, F],
  g : Field[T, G],
  h : Field[T, H],
  i : Field[T, I],
  j : Field[T, J],
  k : Field[T, K],
) -> Schema[T, Wire] {
  make_schema(
    record(
      [
        a.name,
        b.name,
        c.name,
        d.name,
        e.name,
        f.name,
        g.name,
        h.name,
        i.name,
        j.name,
        k.name,
      ],
      [
        a.schema,
        b.schema,
        c.schema,
        d.schema,
        e.schema,
        f.schema,
        g.schema,
        h.schema,
        i.schema,
        j.schema,
        k.schema,
      ],
      fn(_) { true },
      fn(o) {
        @ffi.js(
          make(
            (a.read)(ffi_field(o, a.name)),
            (b.read)(ffi_field(o, b.name)),
            (c.read)(ffi_field(o, c.name)),
            (d.read)(ffi_field(o, d.name)),
            (e.read)(ffi_field(o, e.name)),
            (f.read)(ffi_field(o, f.name)),
            (g.read)(ffi_field(o, g.name)),
            (h.read)(ffi_field(o, h.name)),
            (i.read)(ffi_field(o, i.name)),
            (j.read)(ffi_field(o, j.name)),
            (k.read)(ffi_field(o, k.name)),
          ),
        )
      },
      fn(t) {
        let t : T = t.cast()
        [
          (a.write)(t),
          (b.write)(t),
          (c.write)(t),
          (d.write)(t),
          (e.write)(t),
          (f.write)(t),
          (g.write)(t),
          (h.write)(t),
          (i.write)(t),
          (j.write)(t),
          (k.write)(t),
        ]
      },
    ),
  )
}

///|
/// A record of 12 fields: `make` builds the MoonBit value, each field reads it back.
///
/// - **Upstream**: `effect/Schema.Struct`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#Struct
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L3364
pub fn[T, A, B, C, D, E, F, G, H, I, J, K, L] struct12(
  make : (A, B, C, D, E, F, G, H, I, J, K, L) -> T,
  a : Field[T, A],
  b : Field[T, B],
  c : Field[T, C],
  d : Field[T, D],
  e : Field[T, E],
  f : Field[T, F],
  g : Field[T, G],
  h : Field[T, H],
  i : Field[T, I],
  j : Field[T, J],
  k : Field[T, K],
  l : Field[T, L],
) -> Schema[T, Wire] {
  make_schema(
    record(
      [
        a.name,
        b.name,
        c.name,
        d.name,
        e.name,
        f.name,
        g.name,
        h.name,
        i.name,
        j.name,
        k.name,
        l.name,
      ],
      [
        a.schema,
        b.schema,
        c.schema,
        d.schema,
        e.schema,
        f.schema,
        g.schema,
        h.schema,
        i.schema,
        j.schema,
        k.schema,
        l.schema,
      ],
      fn(_) { true },
      fn(o) {
        @ffi.js(
          make(
            (a.read)(ffi_field(o, a.name)),
            (b.read)(ffi_field(o, b.name)),
            (c.read)(ffi_field(o, c.name)),
            (d.read)(ffi_field(o, d.name)),
            (e.read)(ffi_field(o, e.name)),
            (f.read)(ffi_field(o, f.name)),
            (g.read)(ffi_field(o, g.name)),
            (h.read)(ffi_field(o, h.name)),
            (i.read)(ffi_field(o, i.name)),
            (j.read)(ffi_field(o, j.name)),
            (k.read)(ffi_field(o, k.name)),
            (l.read)(ffi_field(o, l.name)),
          ),
        )
      },
      fn(t) {
        let t : T = t.cast()
        [
          (a.write)(t),
          (b.write)(t),
          (c.write)(t),
          (d.write)(t),
          (e.write)(t),
          (f.write)(t),
          (g.write)(t),
          (h.write)(t),
          (i.write)(t),
          (j.write)(t),
          (k.write)(t),
          (l.write)(t),
        ]
      },
    ),
  )
}

///|
/// A record of 14 fields: `make` builds the MoonBit value, each field reads it back.
///
/// - **Upstream**: `effect/Schema.Struct`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#Struct
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L3364
pub fn[T, A, B, C, D, E, F, G, H, I, J, K, L, M, N] struct14(
  make : (A, B, C, D, E, F, G, H, I, J, K, L, M, N) -> T,
  a : Field[T, A],
  b : Field[T, B],
  c : Field[T, C],
  d : Field[T, D],
  e : Field[T, E],
  f : Field[T, F],
  g : Field[T, G],
  h : Field[T, H],
  i : Field[T, I],
  j : Field[T, J],
  k : Field[T, K],
  l : Field[T, L],
  m : Field[T, M],
  n : Field[T, N],
) -> Schema[T, Wire] {
  make_schema(
    record(
      [
        a.name,
        b.name,
        c.name,
        d.name,
        e.name,
        f.name,
        g.name,
        h.name,
        i.name,
        j.name,
        k.name,
        l.name,
        m.name,
        n.name,
      ],
      [
        a.schema,
        b.schema,
        c.schema,
        d.schema,
        e.schema,
        f.schema,
        g.schema,
        h.schema,
        i.schema,
        j.schema,
        k.schema,
        l.schema,
        m.schema,
        n.schema,
      ],
      fn(_) { true },
      fn(o) {
        @ffi.js(
          make(
            (a.read)(ffi_field(o, a.name)),
            (b.read)(ffi_field(o, b.name)),
            (c.read)(ffi_field(o, c.name)),
            (d.read)(ffi_field(o, d.name)),
            (e.read)(ffi_field(o, e.name)),
            (f.read)(ffi_field(o, f.name)),
            (g.read)(ffi_field(o, g.name)),
            (h.read)(ffi_field(o, h.name)),
            (i.read)(ffi_field(o, i.name)),
            (j.read)(ffi_field(o, j.name)),
            (k.read)(ffi_field(o, k.name)),
            (l.read)(ffi_field(o, l.name)),
            (m.read)(ffi_field(o, m.name)),
            (n.read)(ffi_field(o, n.name)),
          ),
        )
      },
      fn(t) {
        let t : T = t.cast()
        [
          (a.write)(t),
          (b.write)(t),
          (c.write)(t),
          (d.write)(t),
          (e.write)(t),
          (f.write)(t),
          (g.write)(t),
          (h.write)(t),
          (i.write)(t),
          (j.write)(t),
          (k.write)(t),
          (l.write)(t),
          (m.write)(t),
          (n.write)(t),
        ]
      },
    ),
  )
}

///|
/// A record of 16 fields: `make` builds the MoonBit value, each field reads it back.
///
/// - **Upstream**: `effect/Schema.Struct`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#Struct
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L3364
pub fn[T, A, B, C, D, E, F, G, H, I, J, K, L, M, N, O, P] struct16(
  make : (A, B, C, D, E, F, G, H, I, J, K, L, M, N, O, P) -> T,
  a : Field[T, A],
  b : Field[T, B],
  c : Field[T, C],
  d : Field[T, D],
  e : Field[T, E],
  f : Field[T, F],
  g : Field[T, G],
  h : Field[T, H],
  i : Field[T, I],
  j : Field[T, J],
  k : Field[T, K],
  l : Field[T, L],
  m : Field[T, M],
  n : Field[T, N],
  o_ : Field[T, O],
  p : Field[T, P],
) -> Schema[T, Wire] {
  make_schema(
    record(
      [
        a.name,
        b.name,
        c.name,
        d.name,
        e.name,
        f.name,
        g.name,
        h.name,
        i.name,
        j.name,
        k.name,
        l.name,
        m.name,
        n.name,
        o_.name,
        p.name,
      ],
      [
        a.schema,
        b.schema,
        c.schema,
        d.schema,
        e.schema,
        f.schema,
        g.schema,
        h.schema,
        i.schema,
        j.schema,
        k.schema,
        l.schema,
        m.schema,
        n.schema,
        o_.schema,
        p.schema,
      ],
      fn(_) { true },
      fn(obj) {
        @ffi.js(
          make(
            (a.read)(ffi_field(obj, a.name)),
            (b.read)(ffi_field(obj, b.name)),
            (c.read)(ffi_field(obj, c.name)),
            (d.read)(ffi_field(obj, d.name)),
            (e.read)(ffi_field(obj, e.name)),
            (f.read)(ffi_field(obj, f.name)),
            (g.read)(ffi_field(obj, g.name)),
            (h.read)(ffi_field(obj, h.name)),
            (i.read)(ffi_field(obj, i.name)),
            (j.read)(ffi_field(obj, j.name)),
            (k.read)(ffi_field(obj, k.name)),
            (l.read)(ffi_field(obj, l.name)),
            (m.read)(ffi_field(obj, m.name)),
            (n.read)(ffi_field(obj, n.name)),
            (o_.read)(ffi_field(obj, o_.name)),
            (p.read)(ffi_field(obj, p.name)),
          ),
        )
      },
      fn(t) {
        let t : T = t.cast()
        [
          (a.write)(t),
          (b.write)(t),
          (c.write)(t),
          (d.write)(t),
          (e.write)(t),
          (f.write)(t),
          (g.write)(t),
          (h.write)(t),
          (i.write)(t),
          (j.write)(t),
          (k.write)(t),
          (l.write)(t),
          (m.write)(t),
          (n.write)(t),
          (o_.write)(t),
          (p.write)(t),
        ]
      },
    ),
  )
}

///|
/// A constructor with 1 payload field. `project` returns the payload if the value was built by this constructor.
///
/// - **Upstream**: `effect/Schema.Literal`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#Literal
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L2718
pub fn[T, A] variant1(
  tag : String,
  make : (A) -> T,
  project : (T) -> A?,
  a : Slot[A],
) -> Variant[T] {
  variant(
    record(
      ["_tag", a.name],
      [ffi_literal(tag), a.schema],
      fn(v) { project(v.cast()) is Some(_) },
      fn(o) { @ffi.js(make((a.read)(ffi_field(o, a.name)))) },
      fn(v) {
        match project(v.cast()) {
          Some(a_) => [@ffi.js(tag), (a.write)(a_)]
          // Schema.Union only encodes with the member whose guard accepted the value.
          None =>
            abort("opraying/effect/Schema: a value reached the wrong variant")
        }
      },
    ),
  )
}

///|
/// A constructor with 2 payload fields. `project` returns the payload if the value was built by this constructor.
///
/// - **Upstream**: `effect/Schema.Literal`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#Literal
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L2718
pub fn[T, A, B] variant2(
  tag : String,
  make : (A, B) -> T,
  project : (T) -> (A, B)?,
  a : Slot[A],
  b : Slot[B],
) -> Variant[T] {
  variant(
    record(
      ["_tag", a.name, b.name],
      [ffi_literal(tag), a.schema, b.schema],
      fn(v) { project(v.cast()) is Some(_) },
      fn(o) {
        @ffi.js(
          make((a.read)(ffi_field(o, a.name)), (b.read)(ffi_field(o, b.name))),
        )
      },
      fn(v) {
        match project(v.cast()) {
          Some((a_, b_)) => [@ffi.js(tag), (a.write)(a_), (b.write)(b_)]
          // Schema.Union only encodes with the member whose guard accepted the value.
          None =>
            abort("opraying/effect/Schema: a value reached the wrong variant")
        }
      },
    ),
  )
}

///|
/// A constructor with 3 payload fields. `project` returns the payload if the value was built by this constructor.
///
/// - **Upstream**: `effect/Schema.Literal`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#Literal
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L2718
pub fn[T, A, B, C] variant3(
  tag : String,
  make : (A, B, C) -> T,
  project : (T) -> (A, B, C)?,
  a : Slot[A],
  b : Slot[B],
  c : Slot[C],
) -> Variant[T] {
  variant(
    record(
      ["_tag", a.name, b.name, c.name],
      [ffi_literal(tag), a.schema, b.schema, c.schema],
      fn(v) { project(v.cast()) is Some(_) },
      fn(o) {
        @ffi.js(
          make(
            (a.read)(ffi_field(o, a.name)),
            (b.read)(ffi_field(o, b.name)),
            (c.read)(ffi_field(o, c.name)),
          ),
        )
      },
      fn(v) {
        match project(v.cast()) {
          Some((a_, b_, c_)) =>
            [@ffi.js(tag), (a.write)(a_), (b.write)(b_), (c.write)(c_)]
          // Schema.Union only encodes with the member whose guard accepted the value.
          None =>
            abort("opraying/effect/Schema: a value reached the wrong variant")
        }
      },
    ),
  )
}

///|
/// A constructor with 4 payload fields. `project` returns the payload if the value was built by this constructor.
///
/// - **Upstream**: `effect/Schema.Literal`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#Literal
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L2718
pub fn[T, A, B, C, D] variant4(
  tag : String,
  make : (A, B, C, D) -> T,
  project : (T) -> (A, B, C, D)?,
  a : Slot[A],
  b : Slot[B],
  c : Slot[C],
  d : Slot[D],
) -> Variant[T] {
  variant(
    record(
      ["_tag", a.name, b.name, c.name, d.name],
      [ffi_literal(tag), a.schema, b.schema, c.schema, d.schema],
      fn(v) { project(v.cast()) is Some(_) },
      fn(o) {
        @ffi.js(
          make(
            (a.read)(ffi_field(o, a.name)),
            (b.read)(ffi_field(o, b.name)),
            (c.read)(ffi_field(o, c.name)),
            (d.read)(ffi_field(o, d.name)),
          ),
        )
      },
      fn(v) {
        match project(v.cast()) {
          Some((a_, b_, c_, d_)) =>
            [
              @ffi.js(tag),
              (a.write)(a_),
              (b.write)(b_),
              (c.write)(c_),
              (d.write)(d_),
            ]
          // Schema.Union only encodes with the member whose guard accepted the value.
          None =>
            abort("opraying/effect/Schema: a value reached the wrong variant")
        }
      },
    ),
  )
}

///|
/// A constructor with 5 payload fields. `project` returns the payload if the value was built by this constructor.
///
/// - **Upstream**: `effect/Schema.Literal`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#Literal
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L2718
pub fn[T, A, B, C, D, E] variant5(
  tag : String,
  make : (A, B, C, D, E) -> T,
  project : (T) -> (A, B, C, D, E)?,
  a : Slot[A],
  b : Slot[B],
  c : Slot[C],
  d : Slot[D],
  e : Slot[E],
) -> Variant[T] {
  variant(
    record(
      ["_tag", a.name, b.name, c.name, d.name, e.name],
      [ffi_literal(tag), a.schema, b.schema, c.schema, d.schema, e.schema],
      fn(v) { project(v.cast()) is Some(_) },
      fn(o) {
        @ffi.js(
          make(
            (a.read)(ffi_field(o, a.name)),
            (b.read)(ffi_field(o, b.name)),
            (c.read)(ffi_field(o, c.name)),
            (d.read)(ffi_field(o, d.name)),
            (e.read)(ffi_field(o, e.name)),
          ),
        )
      },
      fn(v) {
        match project(v.cast()) {
          Some((a_, b_, c_, d_, e_)) =>
            [
              @ffi.js(tag),
              (a.write)(a_),
              (b.write)(b_),
              (c.write)(c_),
              (d.write)(d_),
              (e.write)(e_),
            ]
          // Schema.Union only encodes with the member whose guard accepted the value.
          None =>
            abort("opraying/effect/Schema: a value reached the wrong variant")
        }
      },
    ),
  )
}

///|
/// A constructor with 6 payload fields. `project` returns the payload if the value was built by this constructor.
///
/// - **Upstream**: `effect/Schema.Literal`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#Literal
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L2718
pub fn[T, A, B, C, D, E, F] variant6(
  tag : String,
  make : (A, B, C, D, E, F) -> T,
  project : (T) -> (A, B, C, D, E, F)?,
  a : Slot[A],
  b : Slot[B],
  c : Slot[C],
  d : Slot[D],
  e : Slot[E],
  f : Slot[F],
) -> Variant[T] {
  variant(
    record(
      ["_tag", a.name, b.name, c.name, d.name, e.name, f.name],
      [
        ffi_literal(tag),
        a.schema,
        b.schema,
        c.schema,
        d.schema,
        e.schema,
        f.schema,
      ],
      fn(v) { project(v.cast()) is Some(_) },
      fn(o) {
        @ffi.js(
          make(
            (a.read)(ffi_field(o, a.name)),
            (b.read)(ffi_field(o, b.name)),
            (c.read)(ffi_field(o, c.name)),
            (d.read)(ffi_field(o, d.name)),
            (e.read)(ffi_field(o, e.name)),
            (f.read)(ffi_field(o, f.name)),
          ),
        )
      },
      fn(v) {
        match project(v.cast()) {
          Some((a_, b_, c_, d_, e_, f_)) =>
            [
              @ffi.js(tag),
              (a.write)(a_),
              (b.write)(b_),
              (c.write)(c_),
              (d.write)(d_),
              (e.write)(e_),
              (f.write)(f_),
            ]
          // Schema.Union only encodes with the member whose guard accepted the value.
          None =>
            abort("opraying/effect/Schema: a value reached the wrong variant")
        }
      },
    ),
  )
}

///|
/// A single tagged unit record `{ _tag }` (`Schema.TaggedStruct(tag, {})`).
///
/// - **Upstream**: `effect/Schema.Literal`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#Literal
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L2718
pub fn[T] tagged_struct0(tag : String, value : T) -> Schema[T, Wire] {
  make_schema(
    record(
      ["_tag"],
      [ffi_literal(tag)],
      fn(_) { true },
      fn(_) { @ffi.js(value) },
      fn(_) { [@ffi.js(tag)] },
    ),
  )
}

///|
/// A single 1-field tagged record `{ _tag, ... }` (`Schema.TaggedStruct(tag, { a })`).
///
/// - **Upstream**: `effect/Schema.Literal`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#Literal
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L2718
pub fn[T, A] tagged_struct1(
  tag : String,
  make : (A) -> T,
  a : Field[T, A],
) -> Schema[T, Wire] {
  make_schema(
    record(
      ["_tag", a.name],
      [ffi_literal(tag), a.schema],
      fn(_) { true },
      fn(o) { @ffi.js(make((a.read)(ffi_field(o, a.name)))) },
      fn(t) {
        let t : T = t.cast()
        [@ffi.js(tag), (a.write)(t)]
      },
    ),
  )
}

///|
/// A single 2-field tagged record `{ _tag, a, b }`.
///
/// - **Upstream**: `effect/Schema.Literal`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#Literal
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L2718
pub fn[T, A, B] tagged_struct2(
  tag : String,
  make : (A, B) -> T,
  a : Field[T, A],
  b : Field[T, B],
) -> Schema[T, Wire] {
  make_schema(
    record(
      ["_tag", a.name, b.name],
      [ffi_literal(tag), a.schema, b.schema],
      fn(_) { true },
      fn(o) {
        @ffi.js(
          make((a.read)(ffi_field(o, a.name)), (b.read)(ffi_field(o, b.name))),
        )
      },
      fn(t) {
        let t : T = t.cast()
        [@ffi.js(tag), (a.write)(t), (b.write)(t)]
      },
    ),
  )
}

///|
/// A single 3-field tagged record `{ _tag, a, b, c }`.
///
/// - **Upstream**: `effect/Schema.Literal`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#Literal
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L2718
pub fn[T, A, B, C] tagged_struct3(
  tag : String,
  make : (A, B, C) -> T,
  a : Field[T, A],
  b : Field[T, B],
  c : Field[T, C],
) -> Schema[T, Wire] {
  make_schema(
    record(
      ["_tag", a.name, b.name, c.name],
      [ffi_literal(tag), a.schema, b.schema, c.schema],
      fn(_) { true },
      fn(o) {
        @ffi.js(
          make(
            (a.read)(ffi_field(o, a.name)),
            (b.read)(ffi_field(o, b.name)),
            (c.read)(ffi_field(o, c.name)),
          ),
        )
      },
      fn(t) {
        let t : T = t.cast()
        [@ffi.js(tag), (a.write)(t), (b.write)(t), (c.write)(t)]
      },
    ),
  )
}

///|
/// A single 4-field tagged record `{ _tag, a, b, c, d }`.
///
/// - **Upstream**: `effect/Schema.Literal`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#Literal
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts#L2718
pub fn[T, A, B, C, D] tagged_struct4(
  tag : String,
  make : (A, B, C, D) -> T,
  a : Field[T, A],
  b : Field[T, B],
  c : Field[T, C],
  d : Field[T, D],
) -> Schema[T, Wire] {
  make_schema(
    record(
      ["_tag", a.name, b.name, c.name, d.name],
      [ffi_literal(tag), a.schema, b.schema, c.schema, d.schema],
      fn(_) { true },
      fn(o) {
        @ffi.js(
          make(
            (a.read)(ffi_field(o, a.name)),
            (b.read)(ffi_field(o, b.name)),
            (c.read)(ffi_field(o, c.name)),
            (d.read)(ffi_field(o, d.name)),
          ),
        )
      },
      fn(t) {
        let t : T = t.cast()
        [@ffi.js(tag), (a.write)(t), (b.write)(t), (c.write)(t), (d.write)(t)]
      },
    ),
  )
}
