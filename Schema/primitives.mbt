// First-class low-level codec primitives:
// - `declare` (custom root schemas with exact runtime type guards)
// - `WireOf[T]` (phantom-tagged wire encoding preventing cross-struct wire mixups)
// - Encoding-safe `transform_guarded` / `transform_try_guarded` / `union_guarded`
// - First-class `Getter[T, E, R]` and `Transformation[T, E, RD, RE]` (including `transform_optional`)

///|
/// A phantom-tagged wire object corresponding specifically to `T`, preventing
/// accidentally decoding a `WireOf[User]` with a `Schema[Order, WireOf[Order]]`.
#external
pub type WireOf[T]

///|
/// Widen a phantom-tagged `WireOf[T]` to untagged `Wire` (zero-cost).
///
/// - **Extension**: Phantom wire widening helper in `opraying/effect/Schema`.
pub fn[T] WireOf::to_wire(self : WireOf[T]) -> Wire = "%identity"

///|
/// Convert a `WireOf[T]` value to a MoonBit `Json` tree.
///
/// - **Extension**: Phantom wire JSON conversion in `opraying/effect/Schema`.
pub fn[T] WireOf::to_json(self : WireOf[T]) -> Json {
  js_to_json(@ffi.js(self))
}

///|
/// Upgrade a `Schema[T, Wire]` to a phantom-tagged `Schema[T, WireOf[T]]` (zero-cost)
/// so encoded wire values cannot be accidentally decoded by a different struct's schema.
///
/// - **Extension**: Phantom-tagged wire codec helper in `opraying/effect/Schema`.
pub fn[T] Schema::typed_wire(self : Schema[T, Wire]) -> Schema[T, WireOf[T]] = "%identity"

///|
/// Declare a root `Schema[T, T]` for a custom MoonBit type or FFI handle using an
/// exact runtime type guard (`Schema.declare`).
///
/// - **Upstream**: `effect/Schema.declare`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#declare
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Schema.ts
pub fn[T] declare_type(
  accepts : (Unknown) -> Bool,
  title? : String,
  description? : String,
  identifier? : String,
  expected? : String,
  message? : String,
) -> Schema[T, T] {
  let ann = build_annotations_obj(
    title,
    description,
    None,
    identifier,
    expected,
    message,
    None,
    None,
    None,
    None,
  )
  make(ffi_declare_annotated(fn(u) { accepts(Unknown::from(u)) }, ann))
}

///|
/// Bidirectional transformation with an explicit runtime type guard `is_target` on
/// the decoded side, making the resulting schema safe to use inside `union` for both
/// decoding AND encoding.
///
/// - **Extension**: Encoding-safe guarded transform in `opraying/effect/Schema`.
pub fn[A, B, Enc] Schema::transform_guarded(
  self : Schema[A, Enc],
  decode : (A) -> B,
  encode : (B) -> A,
  is_target : (Unknown) -> Bool,
) -> Schema[B, Enc] {
  let target = ffi_declare(fn(v) { is_target(Unknown::from(v)) })
  let tr = ffi_transform(
    ffi_transform_options(fn(a) { @ffi.js(decode(a.cast())) }, fn(b) {
      @ffi.js(encode(b.cast()))
    }),
  )
  make(ffi_decode_to(target, tr)(@ffi.js(self)))
}

///|
/// Fallible single-pass bidirectional transformation with an explicit runtime type
/// guard `is_target` on the decoded side (encoding-safe inside `union`).
///
/// - **Extension**: Encoding-safe guarded fallible transform in `opraying/effect/Schema`.
pub fn[A, B, Enc] Schema::transform_try_guarded(
  self : Schema[A, Enc],
  decode : (A) -> B raise SchemaError,
  encode : (B) -> A raise SchemaError,
  is_target : (Unknown) -> Bool,
) -> Schema[B, Enc] {
  let target = ffi_declare(fn(v) { is_target(Unknown::from(v)) })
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
/// Single-pass transformation with fallible decode, infallible encode, and an
/// explicit runtime type guard `is_target` on the decoded side (encoding-safe inside `union`).
///
/// - **Extension**: Encoding-safe guarded fallible-decode transform in `opraying/effect/Schema`.
pub fn[A, B, Enc] Schema::transform_decode_try_guarded(
  self : Schema[A, Enc],
  decode : (A) -> B raise SchemaError,
  encode : (B) -> A,
  is_target : (Unknown) -> Bool,
) -> Schema[B, Enc] {
  let target = ffi_declare(fn(v) { is_target(Unknown::from(v)) })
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
/// One member of an encoding-safe `union` / `union_guarded`, pairing a member schema with
/// a MoonBit predicate `accepts : (T) -> Bool` so encoding always dispatches to
/// the exact matching branch.
#external
pub type UnionMember[T]

///|
/// Build an encoding-safe `UnionMember[T]` from any `Schema[T, Enc]` and an exact
/// predicate matching values belonging to this union branch.
///
/// - **Extension**: Encoding-safe union branch constructor in `opraying/effect/Schema`.
pub fn[T, Enc] union_member(
  schema : Schema[T, Enc],
  accepts : (T) -> Bool,
) -> UnionMember[T] {
  let guarded_target = ffi_declare_guarded(ffi_declare, fn(v) {
    accepts(v.cast())
  })
  ffi_decode_to_passthrough(guarded_target)(@ffi.js(schema)).cast()
}

///|
/// Encoding-safe general union (`Schema.Union`) where every member carries an
/// explicit `accepts : (T) -> Bool` dispatch guard for lossless bidirectional
/// decoding and encoding.
///
/// - **Extension**: Encoding-safe general union combinator in `opraying/effect/Schema`.
pub fn[T] union_guarded(
  members : ArrayView[UnionMember[T]],
  mode? : UnionMode,
) -> Schema[T, Wire] {
  let arr : FixedArray[@ffi.Js] = FixedArray::makei(members.length(), fn(i) {
    @ffi.js(members[i])
  })
  let opts = ffi_union_mode_opts(
    match mode {
      Some(AnyOf) => @ffi.js("anyOf")
      Some(OneOf) => @ffi.js("oneOf")
      None => @ffi.ffi_undefined()
    },
  )
  make(ffi_union_opts(arr, opts))
}

// ---- First-class `Getter[T, E, R]` & `Transformation[T, E, RD, RE]` ---------

///|
/// A first-class one-way schema getter (`effect/SchemaGetter.Getter<T, E, R>`),
/// operating on `E? -> Effect[T?, SchemaError, R]` (distinguishing absent keys
/// from present values).
#external
pub type Getter[T, E, R]

///|
fn[T, E, R] make_getter(v : @ffi.Js) -> Getter[T, E, R] = "%identity"

///|
/// Identity getter passing values and absences through unchanged.
///
/// - **Extension**: First-class `SchemaGetter.passthrough` in `opraying/effect/Schema`.
pub fn[T, R] Getter::passthrough() -> Getter[T, T, R] {
  make_getter(ffi_sg_passthrough())
}

///|
/// Pure getter transforming present values (`SchemaGetter.transform`).
///
/// - **Extension**: First-class `SchemaGetter.transform` in `opraying/effect/Schema`.
pub fn[T, E, R] Getter::transform(f : (E) -> T) -> Getter[T, E, R] {
  make_getter(ffi_sg_transform(fn(e) { @ffi.js(f(e.cast())) }))
}

///|
/// Fallible synchronous getter transforming present values.
///
/// - **Extension**: First-class fallible `SchemaGetter` in `opraying/effect/Schema`.
pub fn[T, E, R] Getter::transform_try(
  f : (E) -> T raise SchemaError,
) -> Getter[T, E, R] {
  make_getter(
    ffi_sg_transform_effect(fn(e) {
      try f(e.cast()) catch {
        SchemaError(message~) => ffi_eff_fail(make_invalid_value_issue(message))
      } noraise {
        v => ffi_eff_succeed(@ffi.js(v))
      }
    }),
  )
}

///|
/// Pure getter transforming both presence and absence (`E? -> T?`, `SchemaGetter.transformOptional`).
///
/// - **Extension**: First-class `SchemaGetter.transformOptional` in `opraying/effect/Schema`.
pub fn[T, E, R] Getter::transform_optional(f : (E?) -> T?) -> Getter[T, E, R] {
  make_getter(
    ffi_sg_transform_optional(fn(opt) { encode_opt_js(f(decode_opt_js(opt))) }),
  )
}

///|
/// Effectful getter transforming present values with service requirements `R`.
///
/// - **Extension**: First-class `SchemaGetter.transformEffect` in `opraying/effect/Schema`.
pub fn[T, E, R] Getter::transform_effect(
  f : (E) -> @Effect.Effect[T, SchemaError, R],
) -> Getter[T, E, R] {
  make_getter(
    ffi_sg_transform_effect(fn(e) {
      @ffi.ffi_map_error(@ffi.js(f(e.cast())), schema_error_to_issue)
    }),
  )
}

///|
/// Effectful getter transforming both presence and absence (`E? -> Effect[T?, SchemaError, R]`).
///
/// - **Extension**: First-class `SchemaGetter.transformOptionalEffect` in `opraying/effect/Schema`.
pub fn[T, E, R] Getter::transform_optional_effect(
  f : (E?) -> @Effect.Effect[T?, SchemaError, R],
) -> Getter[T, E, R] {
  make_getter(
    ffi_sg_transform_optional_effect(fn(opt) {
      let eff = @ffi.js(f(decode_opt_js(opt)))
      let mapped = @ffi.ffi_map(eff, fn(o) { encode_opt_js((o.cast() : T?)) })
      @ffi.ffi_map_error(mapped, schema_error_to_issue)
    }),
  )
}

///|
/// Getter that always succeeds with `value` (`SchemaGetter.succeed`).
///
/// - **Extension**: First-class `SchemaGetter.succeed` in `opraying/effect/Schema`.
pub fn[T, E, R] Getter::succeed(value : T) -> Getter[T, E, R] {
  make_getter(ffi_sg_succeed(@ffi.js(value)))
}

///|
/// Getter that omits the value / property key (`SchemaGetter.omit`).
///
/// - **Extension**: First-class `SchemaGetter.omit` in `opraying/effect/Schema`.
pub fn[T, E, R] Getter::omit() -> Getter[T, E, R] {
  make_getter(ffi_sg_omit())
}

///|
/// Getter that supplies `default_value()` when the input is absent (`SchemaGetter.withDefault`).
///
/// - **Extension**: First-class `SchemaGetter.withDefault` in `opraying/effect/Schema`.
pub fn[T, R] Getter::with_default(default_value : () -> T) -> Getter[T, T, R] {
  make_getter(
    ffi_sg_with_default(ffi_eff_sync(fn() { @ffi.js(default_value()) })),
  )
}

///|
/// Compose two getters sequentially (`A -> B -> C`, `SchemaGetter.compose`).
///
/// - **Extension**: First-class `SchemaGetter.compose` in `opraying/effect/Schema`.
pub fn[A, B, C, R] Getter::compose(
  self : Getter[B, A, R],
  next : Getter[C, B, R],
) -> Getter[C, A, R] {
  make_getter(ffi_sg_compose(@ffi.js(self), @ffi.js(next)))
}

///|
/// Run a `Getter` directly on an optional input (`SchemaGetter.run`).
///
/// - **Extension**: First-class `SchemaGetter.run` in `opraying/effect/Schema`.
pub fn[T, E, R] Getter::run(
  self : Getter[T, E, R],
  input : E?,
) -> @Effect.Effect[T?, SchemaError, R] {
  let raw = ffi_sg_run(@ffi.js(self), encode_opt_js(input), @ffi.ffi_obj_new())
  let mapped_ok = @ffi.ffi_map(raw, fn(o) { @ffi.js((decode_opt_js(o) : T?)) })
  @Effect.unsafe_from_js(
    @ffi.ffi_map_error(mapped_ok, fn(issue) {
      @ffi.js(issue_to_schema_error(issue))
    }),
  )
}

///|
/// A first-class bidirectional schema transformation
/// (`effect/SchemaTransformation.Transformation<T, E, RD, RE>`).
#external
pub type Transformation[T, E, RD, RE]

///|
fn[T, E, RD, RE] make_transformation_val(
  v : @ffi.Js,
) -> Transformation[T, E, RD, RE] = "%identity"

///|
/// Construct a `Transformation` from explicit `decode` and `encode` `Getter`s.
///
/// - **Extension**: First-class `SchemaTransformation.makeTransformation` in `opraying/effect/Schema`.
pub fn[T, E, RD, RE] Transformation::make(
  decode~ : Getter[T, E, RD],
  encode~ : Getter[E, T, RE],
) -> Transformation[T, E, RD, RE] {
  make_transformation_val(
    ffi_st_make(ffi_getter_pair(@ffi.js(decode), @ffi.js(encode))),
  )
}

///|
/// Construct a pure bidirectional `Transformation` on present values.
///
/// - **Extension**: First-class `SchemaTransformation.transform` in `opraying/effect/Schema`.
pub fn[T, E, RD, RE] Transformation::transform(
  decode : (E) -> T,
  encode : (T) -> E,
) -> Transformation[T, E, RD, RE] {
  make_transformation_val(
    ffi_transform(
      ffi_transform_options(fn(e) { @ffi.js(decode(e.cast())) }, fn(t) {
        @ffi.js(encode(t.cast()))
      }),
    ),
  )
}

///|
/// Construct a pure bidirectional `Transformation` operating on optional presence
/// (`E? <-> T?`, `SchemaTransformation.transformOptional`).
///
/// - **Extension**: First-class `SchemaTransformation.transformOptional` in `opraying/effect/Schema`.
pub fn[T, E, RD, RE] Transformation::transform_optional(
  decode : (E?) -> T?,
  encode : (T?) -> E?,
) -> Transformation[T, E, RD, RE] {
  make_transformation_val(
    ffi_st_transform_optional(
      ffi_transform_options(fn(o) { encode_opt_js(decode(decode_opt_js(o))) }, fn(
        o,
      ) {
        encode_opt_js(encode(decode_opt_js(o)))
      }),
    ),
  )
}

///|
/// Construct a fallible single-pass synchronous `Transformation`.
///
/// - **Extension**: First-class fallible `SchemaTransformation` in `opraying/effect/Schema`.
pub fn[T, E, RD, RE] Transformation::transform_try(
  decode : (E) -> T raise SchemaError,
  encode : (T) -> E raise SchemaError,
) -> Transformation[T, E, RD, RE] {
  make_transformation_val(
    ffi_transform_effect(
      ffi_transform_options(
        fn(e) {
          try decode(e.cast()) catch {
            SchemaError(message~) =>
              ffi_eff_fail(make_invalid_value_issue(message))
          } noraise {
            t => ffi_eff_succeed(@ffi.js(t))
          }
        },
        fn(t) {
          try encode(t.cast()) catch {
            SchemaError(message~) =>
              ffi_eff_fail(make_invalid_value_issue(message))
          } noraise {
            e => ffi_eff_succeed(@ffi.js(e))
          }
        },
      ),
    ),
  )
}

///|
/// Construct an effectful bidirectional `Transformation` requiring services `RD` / `RE`.
///
/// - **Extension**: First-class `SchemaTransformation.transformEffect` in `opraying/effect/Schema`.
pub fn[T, E, RD, RE] Transformation::transform_effect(
  decode : (E) -> @Effect.Effect[T, SchemaError, RD],
  encode : (T) -> @Effect.Effect[E, SchemaError, RE],
) -> Transformation[T, E, RD, RE] {
  make_transformation_val(
    ffi_transform_effect(
      ffi_transform_options(
        fn(e) {
          @ffi.ffi_map_error(@ffi.js(decode(e.cast())), schema_error_to_issue)
        },
        fn(t) {
          @ffi.ffi_map_error(@ffi.js(encode(t.cast())), schema_error_to_issue)
        },
      ),
    ),
  )
}

///|
/// Compose two transformations sequentially (`A <-> B` and `B <-> C` into `A <-> C`).
///
/// - **Extension**: First-class `SchemaTransformation.composeTransformation` in `opraying/effect/Schema`.
pub fn[A, B, C, RD, RE] Transformation::compose(
  self : Transformation[B, A, RD, RE],
  next : Transformation[C, B, RD, RE],
) -> Transformation[C, A, RD, RE] {
  make_transformation_val(ffi_st_compose(@ffi.js(self), @ffi.js(next)))
}

///|
/// Invert a `Transformation` (`T <-> E` becomes `E <-> T`, swapping `RD` and `RE`).
///
/// - **Extension**: First-class `Transformation::flip` in `opraying/effect/Schema`.
pub fn[T, E, RD, RE] Transformation::flip(
  self : Transformation[T, E, RD, RE],
) -> Transformation[E, T, RE, RD] {
  make_transformation_val(ffi_st_flip(@ffi.js(self)))
}

///|
/// Built-in string trim transformation (`SchemaTransformation.trim`).
///
/// - **Extension**: Built-in `SchemaTransformation.trim` in `opraying/effect/Schema`.
pub fn Transformation::trim() -> Transformation[
  String,
  String,
  @Effect.NoEnv,
  @Effect.NoEnv,
] {
  make_transformation_val(ffi_tr_trim())
}

///|
/// Built-in string lowercase transformation (`SchemaTransformation.toLowerCase`).
///
/// - **Extension**: Built-in `SchemaTransformation.toLowerCase` in `opraying/effect/Schema`.
pub fn Transformation::to_lower_case() -> Transformation[
  String,
  String,
  @Effect.NoEnv,
  @Effect.NoEnv,
] {
  make_transformation_val(ffi_st_to_lower_case())
}

///|
/// Built-in string uppercase transformation (`SchemaTransformation.toUpperCase`).
///
/// - **Extension**: Built-in `SchemaTransformation.toUpperCase` in `opraying/effect/Schema`.
pub fn Transformation::to_upper_case() -> Transformation[
  String,
  String,
  @Effect.NoEnv,
  @Effect.NoEnv,
] {
  make_transformation_val(ffi_st_to_upper_case())
}

///|
/// Built-in string capitalize transformation (`SchemaTransformation.capitalize`).
///
/// - **Extension**: Built-in `SchemaTransformation.capitalize` in `opraying/effect/Schema`.
pub fn Transformation::capitalize() -> Transformation[
  String,
  String,
  @Effect.NoEnv,
  @Effect.NoEnv,
] {
  make_transformation_val(ffi_st_capitalize())
}

///|
/// Built-in string uncapitalize transformation (`SchemaTransformation.uncapitalize`).
///
/// - **Extension**: Built-in `SchemaTransformation.uncapitalize` in `opraying/effect/Schema`.
pub fn Transformation::uncapitalize() -> Transformation[
  String,
  String,
  @Effect.NoEnv,
  @Effect.NoEnv,
] {
  make_transformation_val(ffi_st_uncapitalize())
}

///|
/// Built-in `snake_case` -> `camelCase` transformation (`SchemaTransformation.snakeToCamel`).
///
/// - **Extension**: Built-in `SchemaTransformation.snakeToCamel` in `opraying/effect/Schema`.
pub fn Transformation::snake_to_camel() -> Transformation[
  String,
  String,
  @Effect.NoEnv,
  @Effect.NoEnv,
] {
  make_transformation_val(ffi_st_snake_to_camel())
}

///|
/// Compose `self` with `to` via a pure/synchronous `Transformation[B, A, NoEnv, NoEnv]`.
///
/// - **Extension**: First-class `Transformation` composition on `Schema` in `opraying/effect/Schema`.
pub fn[A, Enc, B, T] Schema::decode_via(
  self : Schema[A, Enc],
  to : Schema[T, B],
  transformation : Transformation[B, A, @Effect.NoEnv, @Effect.NoEnv],
) -> Schema[T, Enc] {
  make(ffi_decode_to(@ffi.js(to), @ffi.js(transformation))(@ffi.js(self)))
}

///|
/// Compose `self` with `to` via an effectful `Transformation[B, A, RD, RE]`, returning `SchemaWith`.
///
/// - **Extension**: First-class effectful `Transformation` composition on `Schema` in `opraying/effect/Schema`.
pub fn[A, Enc, B, T, RD, RE] Schema::decode_via_with(
  self : Schema[A, Enc],
  to : Schema[T, B],
  transformation : Transformation[B, A, RD, RE],
) -> SchemaWith[T, Enc, RD, RE] {
  make_with(ffi_decode_to(@ffi.js(to), @ffi.js(transformation))(@ffi.js(self)))
}

///|
/// Apply an endomorphic `Transformation[A, A, NoEnv, NoEnv]` directly to `self`
/// (e.g. `Schema.string().apply_transformation(Transformation::trim().compose(Transformation::to_lower_case()))`).
///
/// - **Extension**: First-class self-transformation on `Schema` in `opraying/effect/Schema`.
pub fn[A, Enc] Schema::apply_transformation(
  self : Schema[A, Enc],
  transformation : Transformation[A, A, @Effect.NoEnv, @Effect.NoEnv],
) -> Schema[A, Enc] {
  make(ffi_decode_self(@ffi.js(transformation))(@ffi.js(self)))
}

///|
/// Accept any value unchanged (`Schema.Any`).
///
/// - **Upstream**: `effect/Schema.Any`
pub fn any() -> Schema[Unknown, Unknown] {
  make(primitive("Any"))
}

///|
/// Valid TCP/UDP port integer (`1..65535`).
///
/// - **Upstream**: `effect/Schema.Port`
pub fn port() -> Schema[Int32, Int32] {
  make(
    ffi_check(
      ffi_check(primitive("Number"), @ffi.js(is_int32())),
      @ffi.js(is_between(minimum=1.0, maximum=65535.0)),
    ),
  )
}

///|
/// Literal strings accepted as truthy booleans (`"true" | "1" | "yes" | "on" | "y"`).
///
/// - **Upstream**: `effect/Schema.TrueLiterals`
pub fn true_literals() -> Schema[String, String] {
  literals(["true", "1", "yes", "on", "y"])
}

///|
/// Literal strings accepted as falsy booleans (`"false" | "0" | "no" | "off" | "n"`).
///
/// - **Upstream**: `effect/Schema.FalseLiterals`
pub fn false_literals() -> Schema[String, String] {
  literals(["false", "0", "no", "off", "n"])
}

///|
/// Parse truthy/falsy string literals into `Bool` and encode back as `"true"` / `"false"`.
///
/// - **Upstream**: `effect/Schema.BooleanLiterals`
pub fn boolean_literals() -> Schema[Bool, String] {
  literals(["true", "1", "yes", "on", "y", "false", "0", "no", "off", "n"]).transform(
    fn(s) { s == "true" || s == "1" || s == "yes" || s == "on" || s == "y" },
    fn(b) { if b { "true" } else { "false" } },
  )
}

///|
/// Decode non-negative millisecond numbers (`Double`) into `@Effect.Duration`
/// and encode back to milliseconds (`DurationFromMillis`).
///
/// - **Upstream**: `effect/Schema.DurationFromMillis`
pub fn duration_from_millis() -> Schema[@Effect.Duration, Double] {
  finite()
  .check(is_greater_than_or_equal_to(0.0))
  .transform(fn(ms) { @Effect.Duration::millis_f(ms) }, fn(d) { d.to_millis() })
}
