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
/// A key that may be absent. The option is built here, in MoonBit, so it is
/// right for every `A` (a `Double?` is boxed, an `Int?` is not).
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
        None => @ffi.ffi_undefined()
      }
    },
  }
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
pub fn[T] tagged_union(variants : Array[Variant[T]]) -> Schema[T, Wire] {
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
