// Hand-written typed Cli Command combinators (Phase 10 WS-2 #22).

///|
/// A CLI command specification carrying parsed configuration type `A` before a
/// handler is attached via `CommandSpec::with_handler`.
pub struct CommandSpec[A] {
  priv raw : @ffi.Js
  priv decode : (@ffi.Js) -> A
}

///|
/// Create a handler-less `CommandSpec` with no parameters (`Command.make(name)`).
///
/// Attach a handler with `CommandSpec::with_handler`, or convert to a parent
/// command with `CommandSpec::to_command` before adding subcommands.
///
/// - **Upstream**: `effect/cli/Command.make`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/cli/Command#make
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/cli/Command.ts
pub fn CommandSpec::make0(name : String) -> CommandSpec[Unit] {
  let cfg = ffi_cli_config_obj([], [])
  { raw: ffi_cli_cmd_make_spec(name, cfg), decode: fn(_) { () }, }
}

///|
/// Create a handler-less `CommandSpec` with one typed `Param[A]` (`Command.make`).
///
/// - **Upstream**: `effect/cli/Command.make`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/cli/Command#make
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/cli/Command.ts
pub fn[A] CommandSpec::make1(name : String, p0 : Param[A]) -> CommandSpec[A] {
  let cfg = ffi_cli_config_obj(["p0"], [p0.raw])
  {
    raw: ffi_cli_cmd_make_spec(name, cfg),
    decode: fn(parsed) { (p0.decode)(@ffi.ffi_get(parsed, "p0")) },
  }
}

///|
/// Create a handler-less `CommandSpec` with two typed parameters (`Command.make`).
///
/// - **Upstream**: `effect/cli/Command.make`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/cli/Command#make
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/cli/Command.ts
pub fn[A, B] CommandSpec::make2(
  name : String,
  p0 : Param[A],
  p1 : Param[B],
) -> CommandSpec[(A, B)] {
  let cfg = ffi_cli_config_obj(["p0", "p1"], [p0.raw, p1.raw])
  {
    raw: ffi_cli_cmd_make_spec(name, cfg),
    decode: fn(parsed) {
      let a = (p0.decode)(@ffi.ffi_get(parsed, "p0"))
      let b = (p1.decode)(@ffi.ffi_get(parsed, "p1"))
      (a, b)
    },
  }
}

///|
/// Create a handler-less `CommandSpec` with three typed parameters (`Command.make`).
///
/// - **Upstream**: `effect/cli/Command.make`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/cli/Command#make
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/cli/Command.ts
pub fn[A, B, C] CommandSpec::make3(
  name : String,
  p0 : Param[A],
  p1 : Param[B],
  p2 : Param[C],
) -> CommandSpec[(A, B, C)] {
  let cfg = ffi_cli_config_obj(["p0", "p1", "p2"], [p0.raw, p1.raw, p2.raw])
  {
    raw: ffi_cli_cmd_make_spec(name, cfg),
    decode: fn(parsed) {
      let a = (p0.decode)(@ffi.ffi_get(parsed, "p0"))
      let b = (p1.decode)(@ffi.ffi_get(parsed, "p1"))
      let c = (p2.decode)(@ffi.ffi_get(parsed, "p2"))
      (a, b, c)
    },
  }
}

///|
/// Create a handler-less `CommandSpec` with four typed parameters (`Command.make`).
///
/// - **Upstream**: `effect/cli/Command.make`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/cli/Command#make
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/cli/Command.ts
pub fn[A, B, C, D] CommandSpec::make4(
  name : String,
  p0 : Param[A],
  p1 : Param[B],
  p2 : Param[C],
  p3 : Param[D],
) -> CommandSpec[(A, B, C, D)] {
  let cfg = ffi_cli_config_obj(["p0", "p1", "p2", "p3"], [
    p0.raw,
    p1.raw,
    p2.raw,
    p3.raw,
  ])
  {
    raw: ffi_cli_cmd_make_spec(name, cfg),
    decode: fn(parsed) {
      let a = (p0.decode)(@ffi.ffi_get(parsed, "p0"))
      let b = (p1.decode)(@ffi.ffi_get(parsed, "p1"))
      let c = (p2.decode)(@ffi.ffi_get(parsed, "p2"))
      let d = (p3.decode)(@ffi.ffi_get(parsed, "p3"))
      (a, b, c, d)
    },
  }
}

///|
/// Create a handler-less `CommandSpec` with five typed parameters (`Command.make`).
///
/// - **Upstream**: `effect/cli/Command.make`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/cli/Command#make
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/cli/Command.ts
pub fn[A, B, C, D, F] CommandSpec::make5(
  name : String,
  p0 : Param[A],
  p1 : Param[B],
  p2 : Param[C],
  p3 : Param[D],
  p4 : Param[F],
) -> CommandSpec[(A, B, C, D, F)] {
  let cfg = ffi_cli_config_obj(["p0", "p1", "p2", "p3", "p4"], [
    p0.raw,
    p1.raw,
    p2.raw,
    p3.raw,
    p4.raw,
  ])
  {
    raw: ffi_cli_cmd_make_spec(name, cfg),
    decode: fn(parsed) {
      let a = (p0.decode)(@ffi.ffi_get(parsed, "p0"))
      let b = (p1.decode)(@ffi.ffi_get(parsed, "p1"))
      let c = (p2.decode)(@ffi.ffi_get(parsed, "p2"))
      let d = (p3.decode)(@ffi.ffi_get(parsed, "p3"))
      let f = (p4.decode)(@ffi.ffi_get(parsed, "p4"))
      (a, b, c, d, f)
    },
  }
}

///|
/// Set the help description on a `CommandSpec` (`Command.withDescription`).
///
/// - **Upstream**: `effect/cli/Command.withDescription`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/cli/Command#withDescription
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/cli/Command.ts
pub fn[A] CommandSpec::with_description(
  self : CommandSpec[A],
  desc : String,
) -> CommandSpec[A] {
  { raw: ffi_cmd_with_description(self.raw, desc), decode: self.decode, }
}

///|
/// Add a short command alias on a `CommandSpec` (`Command.withAlias`).
///
/// - **Upstream**: `effect/cli/Command.withAlias`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/cli/Command#withAlias
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/cli/Command.ts
pub fn[A] CommandSpec::with_alias(
  self : CommandSpec[A],
  alias_ : String,
) -> CommandSpec[A] {
  { raw: ffi_cli_cmd_with_alias(self.raw, alias_), decode: self.decode, }
}

///|
/// Attach a typed effectful handler to `self`, producing an executable
/// `Command[E, R]` (`Command.withHandler`).
///
/// - **Upstream**: `effect/cli/Command.withHandler`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/cli/Command#withHandler
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/cli/Command.ts
pub fn[A, E, R] CommandSpec::with_handler(
  self : CommandSpec[A],
  handler : (A) -> @Effect.Effect[Unit, E, R],
) -> Command[E, R] {
  let decode = self.decode
  ffi_cli_cmd_with_handler(self.raw, fn(parsed) {
    @ffi.js(handler(decode(parsed)))
  }).cast()
}

///|
/// Convert a handler-less `CommandSpec` into a `Command[E, R]` suitable as a
/// parent container for subcommands.
///
/// - **Extension**: MoonBit builder helper for handler-less parent commands.
pub fn[A, E, R] CommandSpec::to_command(self : CommandSpec[A]) -> Command[E, R] {
  self.raw.cast()
}

///|
/// Create a handler-less parent `Command[E, R]` (e.g. for grouping subcommands
/// via `Command::with_subcommands`) (`Command.make(name)`).
///
/// - **Upstream**: `effect/cli/Command.make`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/cli/Command#make
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/cli/Command.ts
pub fn[E, R] Command::make(name : String) -> Command[E, R] {
  CommandSpec::make0(name).to_command()
}

///|
/// Attach or replace a zero-argument handler on an existing `Command[E, R]`
/// (`Command.withHandler`).
///
/// - **Upstream**: `effect/cli/Command.withHandler`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/cli/Command#withHandler
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/cli/Command.ts
pub fn[E, R] Command::with_handler(
  self : Command[E, R],
  handler : () -> @Effect.Effect[Unit, E, R],
) -> Command[E, R] {
  ffi_cli_cmd_with_handler(@ffi.js(self), fn(_) { @ffi.js(handler()) }).cast()
}

///|
/// Add a short alias for `self` (e.g. `"ls"` for `"list"`) (`Command.withAlias`).
///
/// - **Upstream**: `effect/cli/Command.withAlias`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/cli/Command#withAlias
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/cli/Command.ts
pub fn[E, R] Command::with_alias(
  self : Command[E, R],
  alias_ : String,
) -> Command[E, R] {
  ffi_cli_cmd_with_alias(@ffi.js(self), alias_).cast()
}

///|
/// Attach subcommands from an `ArrayView` (`Command.withSubcommands`).
///
/// - **Upstream**: `effect/cli/Command.withSubcommands`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/cli/Command#withSubcommands
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/cli/Command.ts
pub fn[E, R] Command::with_subcommands_view(
  self : Command[E, R],
  subcommands : ArrayView[Command[E, R]],
) -> Command[E, R] {
  let subs = FixedArray::makei(subcommands.length(), fn(i) {
    @ffi.js(subcommands[i])
  })
  ffi_cmd_with_subcommands(@ffi.js(self), subs).cast()
}
