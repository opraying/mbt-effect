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
  { raw: ffi_flag_int(name), decode: fn(v) { v.cast() }, }
}

///|
/// - **Upstream**: `effect/cli/Flag.Boolean`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/cli/Flag#Boolean
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/cli/Flag.ts#L82
pub fn Flag::bool(name : String) -> Flag[Bool] {
  { raw: ffi_flag_bool(name), decode: fn(v) { v.cast() }, }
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
  { raw: ffi_arg_int(name), decode: fn(v) { v.cast() }, }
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
  subcommands : Array[Command[E, R]],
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
  args : Array[String],
) -> @Effect.Effect[Unit, Error, R] {
  let raw_eff = ffi_cmd_run_with(@ffi.js(self), ffi_cli_version_opts(version))(
    FixedArray::from_array(args),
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
