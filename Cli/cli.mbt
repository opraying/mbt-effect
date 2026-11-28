///|
pub(all) suberror CliError {
  CliError(message~ : String)
}

///|
pub impl Show for CliError with fn output(self, logger) {
  let CliError(message~) = self
  logger.write_string(message)
}

///|
pub extend CliError with Show::{to_string, output}

///|
/// - **Extension**: MoonBit `suberror` / standard trait accessor helper.
pub fn CliError::message(self : CliError) -> String {
  let CliError(message~) = self
  message
}

///|
/// Full-fidelity decoder from a raw upstream `CliError` into MoonBit
/// `CliError`.
///
/// - **Extension**: MoonBit `suberror` raw error decoder in `opraying/effect/Cli`.
pub fn CliError::from_raw(raw : @Effect.RawError) -> CliError {
  let e = @ffi.js(raw)
  if @ffi.ffi_is_mbt_error(e) {
    e.cast()
  } else {
    CliError(message=@ffi.ffi_error_message(e))
  }
}

///|
/// A CLI parameter (`Flag` or `Argument`) carrying both its Effect spec and its
/// MoonBit decoder.
pub struct Param[A] {
  priv raw : @ffi.Js
  priv decode : (@ffi.Js) -> A
}

// ---- Flags ----------------------------------------------------------------------

///|
/// Named CLI option flag (`--name`, `effect/cli/Flag`).
pub struct Flag[A] {
  priv raw : @ffi.Js
  priv decode : (@ffi.Js) -> A
}

///|
/// - **Upstream**: `effect/cli/Flag.String`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/cli/Flag#String
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/cli/Flag.ts#L62
pub fn Flag::string(name : String) -> Flag[String] {
  { raw: ffi_flag_string(name), decode: fn(v) { v.cast() }, }
}

///|
/// - **Upstream**: `effect/cli/Flag.Int`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/cli/Flag#Int
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/cli/Flag.ts#L101
pub fn Flag::int(name : String) -> Flag[Int32] {
  { raw: ffi_flag_int(name), decode: fn(v) { @ffi.ffi_to_int32(v) }, }
}

///|
/// - **Upstream**: `effect/cli/Flag.Boolean`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/cli/Flag#Boolean
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/cli/Flag.ts#L82
pub fn Flag::bool(name : String) -> Flag[Bool] {
  { raw: ffi_flag_bool(name), decode: fn(v) { v.cast() }, }
}

///|
/// - **Upstream**: `effect/cli/Flag.Finite`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/cli/Flag#Finite
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/cli/Flag.ts#L120
pub fn Flag::float(name : String) -> Flag[Double] {
  { raw: ffi_curated_flag_finite(name), decode: fn(v) { v.cast() }, }
}

///|
/// - **Upstream**: `effect/cli/Flag.Redacted`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/cli/Flag#Redacted
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/cli/Flag.ts#L323
pub fn Flag::redacted(name : String) -> Flag[@Providers.Redacted[String]] {
  { raw: ffi_curated_flag_redacted(name), decode: fn(v) { v.cast() }, }
}

///|
/// - **Upstream**: `effect/cli/Flag.KeyValuePair`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/cli/Flag#KeyValuePair
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/cli/Flag.ts#L431
pub fn Flag::key_value_pair(name : String) -> Flag[Map[String, String]] {
  {
    raw: ffi_curated_flag_key_value_pair(name),
    decode: fn(v) {
      let out : Map[String, String] = Map([])
      let entries = ffi_cli_entries(v)
      for pair in entries {
        let k : String = @ffi.ffi_tuple_at(pair, 0).cast()
        let val : String = @ffi.ffi_tuple_at(pair, 1).cast()
        out[k] = val
      }
      out
    },
  }
}

///|
/// - **Upstream**: `effect/cli/Flag.withDefault`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/cli/Flag#withDefault
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/cli/Flag.ts#L1145
pub fn[A] Flag::with_default(self : Flag[A], default_value : A) -> Flag[A] {
  {
    raw: ffi_flag_with_default(self.raw, @ffi.js(default_value)),
    decode: self.decode,
  }
}

///|
/// - **Upstream**: `effect/cli/Flag.optional`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/cli/Flag#optional
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/cli/Flag.ts#L1119
pub fn[A] Flag::optional(self : Flag[A]) -> Flag[A?] {
  let dec = self.decode
  {
    raw: ffi_flag_optional(self.raw),
    decode: fn(o) {
      if @ffi.ffi_option_is_some(o) {
        Some(dec(@ffi.ffi_option_value(o)))
      } else {
        None
      }
    },
  }
}

///|
/// - **Upstream**: `effect/cli/Flag.withAlias`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/cli/Flag#withAlias
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/cli/Flag.ts#L483
pub fn[A] Flag::with_alias(self : Flag[A], alias_ : String) -> Flag[A] {
  { raw: ffi_flag_with_alias(self.raw, alias_), decode: self.decode, }
}

///|
/// - **Upstream**: `effect/cli/Flag.withDescription`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/cli/Flag#withDescription
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/cli/Flag.ts#L568
pub fn[A] Flag::with_description(self : Flag[A], desc : String) -> Flag[A] {
  { raw: ffi_flag_with_description(self.raw, desc), decode: self.decode, }
}

///|
/// Parse one of the enumerated `(label, value)` choices directly into MoonBit type `A`
/// (`effect/cli/Flag.ChoiceWithValue`). Invalid values are rejected at parse time and
/// valid labels appear automatically in `--help`.
///
/// - **Upstream**: `effect/cli/Flag.ChoiceWithValue`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/cli/Flag#ChoiceWithValue
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/cli/Flag.ts#L166
pub fn[A] Flag::choice(
  name : String,
  choices : ArrayView[(String, A)],
) -> Flag[A] {
  let pairs = FixedArray::makei(choices.length(), fn(i) {
    let (label, val) = choices[i]
    @ffi.ffi_pair(@ffi.js(label), @ffi.js(val))
  })
  { raw: ffi_typed_flag_choice(name, pairs), decode: fn(v) { v.cast() }, }
}

///|
/// Transform the parsed value of a `Flag[A]` into `B`.
///
/// - **Upstream**: `effect/cli/Flag.map`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/cli/Flag#map
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/cli/Flag.ts
pub fn[A, B] Flag::map(self : Flag[A], f : (A) -> B) -> Flag[B] {
  let dec = self.decode
  { raw: self.raw, decode: fn(v) { f(dec(v)) }, }
}

///|
/// Validate and decode this flag's wire value `A` through an Effect `Schema[B, A]`.
///
/// - **Upstream**: `effect/cli/Flag.withSchema`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/cli/Flag#withSchema
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/cli/Flag.ts
pub fn[A, B] Flag::with_schema(
  self : Flag[A],
  schema : @Schema.Schema[B, A],
) -> Flag[B] {
  {
    raw: ffi_typed_flag_with_schema(self.raw, @ffi.js(schema)),
    decode: fn(v) { v.cast() },
  }
}

///|
/// Set the placeholder metavar shown in `--help` for this flag.
///
/// - **Upstream**: `effect/cli/Flag.withMetavar`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/cli/Flag#withMetavar
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/cli/Flag.ts#L869
pub fn[A] Flag::with_metavar(self : Flag[A], metavar : String) -> Flag[A] {
  { raw: ffi_typed_flag_with_metavar(self.raw, metavar), decode: self.decode, }
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Cli`.
pub fn[A] Flag::param(self : Flag[A]) -> Param[A] {
  { raw: self.raw, decode: self.decode, }
}

// ---- Positional Arguments -------------------------------------------------------

///|
/// Positional CLI argument (`effect/cli/Argument`).
pub struct Argument[A] {
  priv raw : @ffi.Js
  priv decode : (@ffi.Js) -> A
}

///|
/// - **Upstream**: `effect/cli/Argument.String`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/cli/Argument#String
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/cli/Argument.ts#L64
pub fn Argument::string(name : String) -> Argument[String] {
  { raw: ffi_arg_string(name), decode: fn(v) { v.cast() }, }
}

///|
/// - **Upstream**: `effect/cli/Argument.Int`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/cli/Argument#Int
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/cli/Argument.ts#L82
pub fn Argument::int(name : String) -> Argument[Int32] {
  { raw: ffi_arg_int(name), decode: fn(v) { @ffi.ffi_to_int32(v) }, }
}

///|
/// - **Upstream**: `effect/cli/Argument.Finite`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/cli/Argument#Finite
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/cli/Argument.ts#L141
pub fn Argument::float(name : String) -> Argument[Double] {
  { raw: ffi_curated_arg_finite(name), decode: fn(v) { v.cast() }, }
}

///|
/// - **Upstream**: `effect/cli/Argument.Redacted`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/cli/Argument#Redacted
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/cli/Argument.ts#L219
pub fn Argument::redacted(
  name : String,
) -> Argument[@Providers.Redacted[String]] {
  { raw: ffi_curated_arg_redacted(name), decode: fn(v) { v.cast() }, }
}

///|
/// - **Upstream**: `effect/cli/Argument.withDefault`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/cli/Argument#withDefault
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/cli/Argument.ts#L409
pub fn[A] Argument::with_default(
  self : Argument[A],
  default_value : A,
) -> Argument[A] {
  {
    raw: ffi_arg_with_default(self.raw, @ffi.js(default_value)),
    decode: self.decode,
  }
}

///|
/// - **Upstream**: `effect/cli/Argument.optional`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/cli/Argument#optional
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/cli/Argument.ts#L332
pub fn[A] Argument::optional(self : Argument[A]) -> Argument[A?] {
  let dec = self.decode
  {
    raw: ffi_arg_optional(self.raw),
    decode: fn(o) {
      if @ffi.ffi_option_is_some(o) {
        Some(dec(@ffi.ffi_option_value(o)))
      } else {
        None
      }
    },
  }
}

///|
/// - **Upstream**: `effect/cli/Argument.variadic`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/cli/Argument#variadic
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/cli/Argument.ts#L613
pub fn[A] Argument::variadic(self : Argument[A]) -> Argument[Array[A]] {
  let dec = self.decode
  {
    raw: ffi_arg_variadic(self.raw),
    decode: fn(arr) {
      let xs : FixedArray[@ffi.Js] = arr.cast()
      Array::makei(xs.length(), fn(i) { dec(xs[i]) })
    },
  }
}

///|
/// - **Upstream**: `effect/cli/Argument.withDescription`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/cli/Argument#withDescription
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/cli/Argument.ts#L352
pub fn[A] Argument::with_description(
  self : Argument[A],
  desc : String,
) -> Argument[A] {
  { raw: ffi_arg_with_description(self.raw, desc), decode: self.decode, }
}

///|
/// Parse a positional argument from enumerated `(label, value)` choices into type `A`
/// (`effect/cli/Argument.ChoiceWithValue`).
///
/// - **Upstream**: `effect/cli/Argument.ChoiceWithValue`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/cli/Argument#ChoiceWithValue
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/cli/Argument.ts#L1296
pub fn[A] Argument::choice(
  name : String,
  choices : ArrayView[(String, A)],
) -> Argument[A] {
  let pairs = FixedArray::makei(choices.length(), fn(i) {
    let (label, val) = choices[i]
    @ffi.ffi_pair(@ffi.js(label), @ffi.js(val))
  })
  { raw: ffi_typed_arg_choice(name, pairs), decode: fn(v) { v.cast() }, }
}

///|
/// Transform the parsed value of an `Argument[A]` into `B`.
///
/// - **Upstream**: `effect/cli/Argument.map`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/cli/Argument#map
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/cli/Argument.ts#L695
pub fn[A, B] Argument::map(self : Argument[A], f : (A) -> B) -> Argument[B] {
  let dec = self.decode
  { raw: self.raw, decode: fn(v) { f(dec(v)) }, }
}

///|
/// Validate and decode this positional argument through an Effect `Schema[B, A]`.
///
/// - **Upstream**: `effect/cli/Argument.withSchema`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/cli/Argument#withSchema
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/cli/Argument.ts#L1225
pub fn[A, B] Argument::with_schema(
  self : Argument[A],
  schema : @Schema.Schema[B, A],
) -> Argument[B] {
  {
    raw: ffi_typed_arg_with_schema(self.raw, @ffi.js(schema)),
    decode: fn(v) { v.cast() },
  }
}

///|
/// Set the placeholder metavar shown in `--help` for this positional argument.
///
/// - **Upstream**: `effect/cli/Argument.withMetavar`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/cli/Argument#withMetavar
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/cli/Argument.ts#L1328
pub fn[A] Argument::with_metavar(
  self : Argument[A],
  metavar : String,
) -> Argument[A] {
  { raw: ffi_typed_arg_with_metavar(self.raw, metavar), decode: self.decode, }
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Cli`.
pub fn[A] Argument::param(self : Argument[A]) -> Param[A] {
  { raw: self.raw, decode: self.decode, }
}

// ---- Commands -------------------------------------------------------------------

///|
/// Declarative CLI command (`effect/cli/Command`).
#external
pub type Command[E, R]

///|
/// - **Upstream**: `effect/cli/Command.make`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/cli/Command#make
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/cli/Command.ts#L650
pub fn[E, R] Command::make0(
  name : String,
  handler : () -> @Effect.Effect[Unit, E, R],
) -> Command[E, R] {
  let cfg = ffi_cli_config_obj([], [])
  ffi_cmd_make(name, cfg, fn(_) { @ffi.js(handler()) }).cast()
}

///|
/// - **Upstream**: `effect/cli/Command.make`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/cli/Command#make
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/cli/Command.ts#L650
pub fn[A, E, R] Command::make1(
  name : String,
  p0 : Param[A],
  handler : (A) -> @Effect.Effect[Unit, E, R],
) -> Command[E, R] {
  let cfg = ffi_cli_config_obj(["p0"], [p0.raw])
  ffi_cmd_make(name, cfg, fn(parsed) {
    let a = (p0.decode)(@ffi.ffi_get(parsed, "p0"))
    @ffi.js(handler(a))
  }).cast()
}

///|
/// - **Upstream**: `effect/cli/Command.make`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/cli/Command#make
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/cli/Command.ts#L650
pub fn[A, B, E, R] Command::make2(
  name : String,
  p0 : Param[A],
  p1 : Param[B],
  handler : (A, B) -> @Effect.Effect[Unit, E, R],
) -> Command[E, R] {
  let cfg = ffi_cli_config_obj(["p0", "p1"], [p0.raw, p1.raw])
  ffi_cmd_make(name, cfg, fn(parsed) {
    let a = (p0.decode)(@ffi.ffi_get(parsed, "p0"))
    let b = (p1.decode)(@ffi.ffi_get(parsed, "p1"))
    @ffi.js(handler(a, b))
  }).cast()
}

///|
/// - **Upstream**: `effect/cli/Command.make`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/cli/Command#make
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/cli/Command.ts#L650
pub fn[A, B, C, E, R] Command::make3(
  name : String,
  p0 : Param[A],
  p1 : Param[B],
  p2 : Param[C],
  handler : (A, B, C) -> @Effect.Effect[Unit, E, R],
) -> Command[E, R] {
  let cfg = ffi_cli_config_obj(["p0", "p1", "p2"], [p0.raw, p1.raw, p2.raw])
  ffi_cmd_make(name, cfg, fn(parsed) {
    let a = (p0.decode)(@ffi.ffi_get(parsed, "p0"))
    let b = (p1.decode)(@ffi.ffi_get(parsed, "p1"))
    let c = (p2.decode)(@ffi.ffi_get(parsed, "p2"))
    @ffi.js(handler(a, b, c))
  }).cast()
}

///|
/// - **Upstream**: `effect/cli/Command.make`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/cli/Command#make
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/cli/Command.ts#L650
pub fn[A, B, C, D, E, R] Command::make4(
  name : String,
  p0 : Param[A],
  p1 : Param[B],
  p2 : Param[C],
  p3 : Param[D],
  handler : (A, B, C, D) -> @Effect.Effect[Unit, E, R],
) -> Command[E, R] {
  let cfg = ffi_cli_config_obj(["p0", "p1", "p2", "p3"], [
    p0.raw,
    p1.raw,
    p2.raw,
    p3.raw,
  ])
  ffi_cmd_make(name, cfg, fn(parsed) {
    let a = (p0.decode)(@ffi.ffi_get(parsed, "p0"))
    let b = (p1.decode)(@ffi.ffi_get(parsed, "p1"))
    let c = (p2.decode)(@ffi.ffi_get(parsed, "p2"))
    let d = (p3.decode)(@ffi.ffi_get(parsed, "p3"))
    @ffi.js(handler(a, b, c, d))
  }).cast()
}

///|
/// - **Upstream**: `effect/cli/Command.make`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/cli/Command#make
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/cli/Command.ts#L650
pub fn[A, B, C, D, F, E, R] Command::make5(
  name : String,
  p0 : Param[A],
  p1 : Param[B],
  p2 : Param[C],
  p3 : Param[D],
  p4 : Param[F],
  handler : (A, B, C, D, F) -> @Effect.Effect[Unit, E, R],
) -> Command[E, R] {
  let cfg = ffi_cli_config_obj(["p0", "p1", "p2", "p3", "p4"], [
    p0.raw,
    p1.raw,
    p2.raw,
    p3.raw,
    p4.raw,
  ])
  ffi_cmd_make(name, cfg, fn(parsed) {
    let a = (p0.decode)(@ffi.ffi_get(parsed, "p0"))
    let b = (p1.decode)(@ffi.ffi_get(parsed, "p1"))
    let c = (p2.decode)(@ffi.ffi_get(parsed, "p2"))
    let d = (p3.decode)(@ffi.ffi_get(parsed, "p3"))
    let f = (p4.decode)(@ffi.ffi_get(parsed, "p4"))
    @ffi.js(handler(a, b, c, d, f))
  }).cast()
}

///|
/// - **Upstream**: `effect/cli/Command.make`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/cli/Command#make
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/cli/Command.ts#L650
pub fn[A, B, C, D, F, G, E, R] Command::make6(
  name : String,
  p0 : Param[A],
  p1 : Param[B],
  p2 : Param[C],
  p3 : Param[D],
  p4 : Param[F],
  p5 : Param[G],
  handler : (A, B, C, D, F, G) -> @Effect.Effect[Unit, E, R],
) -> Command[E, R] {
  let cfg = ffi_cli_config_obj(["p0", "p1", "p2", "p3", "p4", "p5"], [
    p0.raw,
    p1.raw,
    p2.raw,
    p3.raw,
    p4.raw,
    p5.raw,
  ])
  ffi_cmd_make(name, cfg, fn(parsed) {
    let a = (p0.decode)(@ffi.ffi_get(parsed, "p0"))
    let b = (p1.decode)(@ffi.ffi_get(parsed, "p1"))
    let c = (p2.decode)(@ffi.ffi_get(parsed, "p2"))
    let d = (p3.decode)(@ffi.ffi_get(parsed, "p3"))
    let f = (p4.decode)(@ffi.ffi_get(parsed, "p4"))
    let g = (p5.decode)(@ffi.ffi_get(parsed, "p5"))
    @ffi.js(handler(a, b, c, d, f, g))
  }).cast()
}

///|
/// - **Upstream**: `effect/cli/Command.make`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/cli/Command#make
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/cli/Command.ts#L650
pub fn[A, B, C, D, F, G, H, E, R] Command::make7(
  name : String,
  p0 : Param[A],
  p1 : Param[B],
  p2 : Param[C],
  p3 : Param[D],
  p4 : Param[F],
  p5 : Param[G],
  p6 : Param[H],
  handler : (A, B, C, D, F, G, H) -> @Effect.Effect[Unit, E, R],
) -> Command[E, R] {
  let cfg = ffi_cli_config_obj(["p0", "p1", "p2", "p3", "p4", "p5", "p6"], [
    p0.raw,
    p1.raw,
    p2.raw,
    p3.raw,
    p4.raw,
    p5.raw,
    p6.raw,
  ])
  ffi_cmd_make(name, cfg, fn(parsed) {
    let a = (p0.decode)(@ffi.ffi_get(parsed, "p0"))
    let b = (p1.decode)(@ffi.ffi_get(parsed, "p1"))
    let c = (p2.decode)(@ffi.ffi_get(parsed, "p2"))
    let d = (p3.decode)(@ffi.ffi_get(parsed, "p3"))
    let f = (p4.decode)(@ffi.ffi_get(parsed, "p4"))
    let g = (p5.decode)(@ffi.ffi_get(parsed, "p5"))
    let h = (p6.decode)(@ffi.ffi_get(parsed, "p6"))
    @ffi.js(handler(a, b, c, d, f, g, h))
  }).cast()
}

///|
/// - **Upstream**: `effect/cli/Command.make`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/cli/Command#make
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/cli/Command.ts#L650
pub fn[A, B, C, D, F, G, H, I, E, R] Command::make8(
  name : String,
  p0 : Param[A],
  p1 : Param[B],
  p2 : Param[C],
  p3 : Param[D],
  p4 : Param[F],
  p5 : Param[G],
  p6 : Param[H],
  p7 : Param[I],
  handler : (A, B, C, D, F, G, H, I) -> @Effect.Effect[Unit, E, R],
) -> Command[E, R] {
  let cfg = ffi_cli_config_obj(
    ["p0", "p1", "p2", "p3", "p4", "p5", "p6", "p7"],
    [p0.raw, p1.raw, p2.raw, p3.raw, p4.raw, p5.raw, p6.raw, p7.raw],
  )
  ffi_cmd_make(name, cfg, fn(parsed) {
    let a = (p0.decode)(@ffi.ffi_get(parsed, "p0"))
    let b = (p1.decode)(@ffi.ffi_get(parsed, "p1"))
    let c = (p2.decode)(@ffi.ffi_get(parsed, "p2"))
    let d = (p3.decode)(@ffi.ffi_get(parsed, "p3"))
    let f = (p4.decode)(@ffi.ffi_get(parsed, "p4"))
    let g = (p5.decode)(@ffi.ffi_get(parsed, "p5"))
    let h = (p6.decode)(@ffi.ffi_get(parsed, "p6"))
    let i = (p7.decode)(@ffi.ffi_get(parsed, "p7"))
    @ffi.js(handler(a, b, c, d, f, g, h, i))
  }).cast()
}

///|
/// - **Upstream**: `effect/cli/Command.make`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/cli/Command#make
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/cli/Command.ts#L650
pub fn[A, B, C, D, F, G, H, I, J, E, R] Command::make9(
  name : String,
  p0 : Param[A],
  p1 : Param[B],
  p2 : Param[C],
  p3 : Param[D],
  p4 : Param[F],
  p5 : Param[G],
  p6 : Param[H],
  p7 : Param[I],
  p8 : Param[J],
  handler : (A, B, C, D, F, G, H, I, J) -> @Effect.Effect[Unit, E, R],
) -> Command[E, R] {
  let cfg = ffi_cli_config_obj(
    ["p0", "p1", "p2", "p3", "p4", "p5", "p6", "p7", "p8"],
    [p0.raw, p1.raw, p2.raw, p3.raw, p4.raw, p5.raw, p6.raw, p7.raw, p8.raw],
  )
  ffi_cmd_make(name, cfg, fn(parsed) {
    let a = (p0.decode)(@ffi.ffi_get(parsed, "p0"))
    let b = (p1.decode)(@ffi.ffi_get(parsed, "p1"))
    let c = (p2.decode)(@ffi.ffi_get(parsed, "p2"))
    let d = (p3.decode)(@ffi.ffi_get(parsed, "p3"))
    let f = (p4.decode)(@ffi.ffi_get(parsed, "p4"))
    let g = (p5.decode)(@ffi.ffi_get(parsed, "p5"))
    let h = (p6.decode)(@ffi.ffi_get(parsed, "p6"))
    let i = (p7.decode)(@ffi.ffi_get(parsed, "p7"))
    let j = (p8.decode)(@ffi.ffi_get(parsed, "p8"))
    @ffi.js(handler(a, b, c, d, f, g, h, i, j))
  }).cast()
}

///|
/// - **Upstream**: `effect/cli/Command.make`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/cli/Command#make
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/cli/Command.ts#L650
pub fn[A, B, C, D, F, G, H, I, J, K, E, R] Command::make10(
  name : String,
  p0 : Param[A],
  p1 : Param[B],
  p2 : Param[C],
  p3 : Param[D],
  p4 : Param[F],
  p5 : Param[G],
  p6 : Param[H],
  p7 : Param[I],
  p8 : Param[J],
  p9 : Param[K],
  handler : (A, B, C, D, F, G, H, I, J, K) -> @Effect.Effect[Unit, E, R],
) -> Command[E, R] {
  let cfg = ffi_cli_config_obj(
    ["p0", "p1", "p2", "p3", "p4", "p5", "p6", "p7", "p8", "p9"],
    [
      p0.raw,
      p1.raw,
      p2.raw,
      p3.raw,
      p4.raw,
      p5.raw,
      p6.raw,
      p7.raw,
      p8.raw,
      p9.raw,
    ],
  )
  ffi_cmd_make(name, cfg, fn(parsed) {
    let a = (p0.decode)(@ffi.ffi_get(parsed, "p0"))
    let b = (p1.decode)(@ffi.ffi_get(parsed, "p1"))
    let c = (p2.decode)(@ffi.ffi_get(parsed, "p2"))
    let d = (p3.decode)(@ffi.ffi_get(parsed, "p3"))
    let f = (p4.decode)(@ffi.ffi_get(parsed, "p4"))
    let g = (p5.decode)(@ffi.ffi_get(parsed, "p5"))
    let h = (p6.decode)(@ffi.ffi_get(parsed, "p6"))
    let i = (p7.decode)(@ffi.ffi_get(parsed, "p7"))
    let j = (p8.decode)(@ffi.ffi_get(parsed, "p8"))
    let k = (p9.decode)(@ffi.ffi_get(parsed, "p9"))
    @ffi.js(handler(a, b, c, d, f, g, h, i, j, k))
  }).cast()
}

///|
/// - **Upstream**: `effect/cli/Command.withDescription`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/cli/Command#withDescription
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/cli/Command.ts#L2230
pub fn[E, R] Command::with_description(
  self : Command[E, R],
  desc : String,
) -> Command[E, R] {
  ffi_cmd_with_description(@ffi.js(self), desc).cast()
}

///|
/// - **Upstream**: `effect/cli/Command.withSubcommands`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/cli/Command#withSubcommands
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/cli/Command.ts#L1728
pub fn[E, R] Command::with_subcommands(
  self : Command[E, R],
  subcommands : ArrayView[Command[E, R]],
) -> Command[E, R] {
  let subs = FixedArray::makei(subcommands.length(), fn(i) {
    @ffi.js(subcommands[i])
  })
  ffi_cmd_with_subcommands(@ffi.js(self), subs).cast()
}

///|
/// Parse `args` and execute `self` under Effect's default `CliConfig` layer.
///
/// - **Upstream**: `effect/cli/Command.runWith`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/cli/Command#runWith
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/cli/Command.ts#L3636
pub fn[E, R] Command::run_with_args(
  self : Command[E, R],
  version~ : String,
  args : ArrayView[String],
) -> @Effect.Effect[Unit, Error, R] {
  let raw_eff = ffi_cmd_run_with(@ffi.js(self), ffi_cli_version_opts(version))(
    FixedArray::makei(args.length(), fn(i) { args[i] }),
  )
  let provided = @ffi.ffi_provide_layer(raw_eff, ffi_cli_config_layer())
  let mapped = @ffi.ffi_map_error(provided, fn(e) {
    if @ffi.ffi_is_mbt_error(e) {
      e
    } else {
      let err : Error = CliError(message=@ffi.ffi_error_message(e))
      @ffi.js(err)
    }
  })
  @Effect.unsafe_from_js(@ffi.ffi_map(mapped, fn(_) { @ffi.js(()) }))
}

///|
/// Parse CLI arguments directly from `@Providers.Stdio::args` (already stripped of
/// runtime executable & script path by `NodeStdio`/`BunStdio`/`Stdio::test_layer`)
/// and execute `self`.
///
/// - **Extension**: MoonBit idiomatic argv runner in `opraying/effect/Cli`.
pub fn[E, R : @Providers.HasStdio] Command::run_argv(
  self : Command[E, R],
  version~ : String,
) -> @Effect.Effect[Unit, Error, R] {
  @Effect.gen(g => {
    let io = @Providers.stdio().bind(g)
    let args = io.args().bind(g)
    self.run_with_args(version~, args).bind(g)
  })
}

///|
/// Return the configured default CLI configuration (`CliConfig.defaults`).
///
/// - **Upstream**: `effect/cli/CliConfig.defaults`
pub fn CliConfig::defaults() -> CliConfig {
  ffi_cli_config_defaults().cast()
}

///|
/// Return the primary subcommand or binary name of this `Command`.
///
/// - **Upstream**: `effect/cli/Command.Command.name`
pub fn[E, R] Command::name(self : Command[E, R]) -> String {
  ffi_cmd_name(@ffi.js(self))
}

///|
/// Return the optional long description attached to this `Command`.
///
/// - **Upstream**: `effect/cli/Command.Command.description`
pub fn[E, R] Command::description(self : Command[E, R]) -> String? {
  let raw = ffi_cmd_str_field(@ffi.js(self), "description")
  if @ffi.ffi_is_undefined(raw) {
    None
  } else {
    Some(raw.cast())
  }
}

///|
/// Return the optional short summary attached to this `Command`.
///
/// - **Upstream**: `effect/cli/Command.Command.shortDescription`
pub fn[E, R] Command::short_description(self : Command[E, R]) -> String? {
  let raw = ffi_cmd_str_field(@ffi.js(self), "shortDescription")
  if @ffi.ffi_is_undefined(raw) {
    None
  } else {
    Some(raw.cast())
  }
}

///|
/// Return the optional command alias string attached to this `Command`.
///
/// - **Upstream**: `effect/cli/Command.Command.alias`
pub fn[E, R] Command::alias_(self : Command[E, R]) -> String? {
  let raw = ffi_cmd_str_field(@ffi.js(self), "alias")
  if @ffi.ffi_is_undefined(raw) {
    None
  } else {
    Some(raw.cast())
  }
}

///|
/// Built-in `--help` / `-h` global CLI action (`GlobalFlag.Help`).
///
/// - **Upstream**: `effect/cli/GlobalFlag.Help`
pub fn global_flag_help() -> Action {
  ffi_global_flag_const("Help").cast()
}

///|
/// Built-in `--version` global CLI action (`GlobalFlag.Version`).
///
/// - **Upstream**: `effect/cli/GlobalFlag.Version`
pub fn global_flag_version() -> Action {
  ffi_global_flag_const("Version").cast()
}

///|
/// Built-in `--wizard` global CLI action (`GlobalFlag.Wizard`).
///
/// - **Upstream**: `effect/cli/GlobalFlag.Wizard`
pub fn global_flag_wizard() -> Action {
  ffi_global_flag_const("Wizard").cast()
}

///|
/// Built-in `--completions` global CLI action (`GlobalFlag.Completions`).
///
/// - **Upstream**: `effect/cli/GlobalFlag.Completions`
pub fn global_flag_completions() -> Action {
  ffi_global_flag_const("Completions").cast()
}

///|
/// Built-in default set of global CLI flags (`GlobalFlag.BuiltIns`).
///
/// - **Upstream**: `effect/cli/GlobalFlag.BuiltIns`
pub fn global_flag_built_ins() -> GlobalFlags {
  ffi_global_flag_const("BuiltIns").cast()
}

///|
/// A CLI `Flag` that never succeeds (`Flag.Never`).
///
/// - **Upstream**: `effect/cli/Flag.Never`
pub fn[A] Flag::never() -> Flag[A] {
  { raw: ffi_flag_never(), decode: fn(v) { v.cast() }, }
}

///|
/// A positional CLI `Argument` that never succeeds (`Argument.Never`).
///
/// - **Upstream**: `effect/cli/Argument.Never`
pub fn[A] Argument::never() -> Argument[A] {
  { raw: ffi_arg_never(), decode: fn(v) { v.cast() }, }
}

///|
/// Return the total number of registered subcommands on `self` (`Command.subcommands`).
///
/// - **Upstream**: `effect/cli/Command.Command.subcommands`
pub fn[E, R] Command::subcommands_count(self : Command[E, R]) -> Int32 {
  @ffi.ffi_to_int32(ffi_command_subcommands_count(@ffi.js(self)))
}

///|
/// Return the number of usage examples attached to `self` (`Command.examples`).
///
/// - **Upstream**: `effect/cli/Command.Command.examples`
pub fn[E, R] Command::examples_count(self : Command[E, R]) -> Int32 {
  @ffi.ffi_to_int32(ffi_command_examples_count(@ffi.js(self)))
}

///|
/// Read the annotation `Context` attached to `self` (`Command.annotations`).
///
/// - **Upstream**: `effect/cli/Command.Command.annotations`
pub fn[E, R] Command::annotations(self : Command[E, R]) -> @Effect.Context {
  ffi_command_annotations(@ffi.js(self)).cast()
}
