// Generated auxiliary types and named string-union enums by scripts/gen-effect.mjs for Cli. Do not edit.

///|
/// - **Extension**: Generated opaque handle for `Cli`.
#external
pub type Action

///|
/// - **Extension**: Generated opaque handle for `Cli`.
#external
pub type ArgumentRaw

///|
/// - **Extension**: Generated opaque handle for `Cli`.
#external
pub type AutoCompleteOptions

///|
/// - **Extension**: Generated opaque handle for `Cli`.
#external
pub type Choices

///|
/// - **Extension**: Generated opaque handle for `Cli`.
#external
pub type CliAny

///|
/// - **Extension**: Generated opaque handle for `Cli`.
#external
pub type CliConfigOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `Cli`.
#external
pub type CommandDescriptor

///|
/// Read the `name` field of `CommandDescriptor`.
///
/// - **Upstream**: `effect/cli/Completions.CommandDescriptor.name`
/// - **TS Signature**: `name: string`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/cli/Completions#CommandDescriptor
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/cli/Completions.ts#L34
pub fn CommandDescriptor::name(self : CommandDescriptor) -> String {
  ffi_get_command_descriptor_name(self)
}

///|
/// Read the `description` field of `CommandDescriptor`.
///
/// - **Upstream**: `effect/cli/Completions.CommandDescriptor.description`
/// - **TS Signature**: `description?: string | undefined`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/cli/Completions#CommandDescriptor
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/cli/Completions.ts#L35
pub fn CommandDescriptor::description(self : CommandDescriptor) -> String? {
  let _jo0 = ffi_get_command_descriptor_description(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `subcommands` field of `CommandDescriptor`.
///
/// - **Upstream**: `effect/cli/Completions.CommandDescriptor.subcommands`
/// - **TS Signature**: `subcommands: readonly CommandDescriptor[]`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/cli/Completions#CommandDescriptor
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/cli/Completions.ts#L38
pub fn CommandDescriptor::subcommands(
  self : CommandDescriptor,
) -> Array[CommandDescriptor] {
  let _ja0 : FixedArray[CommandDescriptor] = ffi_get_command_descriptor_subcommands(
    self,
  ).cast()
  Array::from_fixed_array(_ja0)
}

///|
/// - **Extension**: Generated opaque handle for `Cli`.
#external
pub type CommandEffect

///|
/// - **Extension**: Generated opaque handle for `Cli`.
#external
pub type CommandExamples

///|
/// - **Extension**: Generated opaque handle for `Cli`.
#external
pub type CommandImplementation

///|
/// - **Extension**: Generated opaque handle for `Cli`.
#external
pub type CommandLayer

///|
/// - **Extension**: Generated opaque handle for `Cli`.
#external
pub type ConfirmOptions

///|
/// Construct a `ConfirmOptions` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn ConfirmOptions::from_json(json : Json) -> ConfirmOptions {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Cli`.
#external
pub type ContextInput

///|
/// - **Extension**: Generated opaque handle for `Cli`.
#external
pub type DateOptions

///|
/// Construct a `DateOptions` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn DateOptions::from_json(json : Json) -> DateOptions {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Cli`.
#external
pub type Environment

///|
/// - **Extension**: Generated opaque handle for `Cli`.
#external
pub type FallbackPrompt

///|
/// - **Extension**: Generated opaque handle for `Cli`.
#external
pub type FlagRaw

///|
/// - **Extension**: Generated opaque handle for `Cli`.
#external
pub type GlobalFlagOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `Cli`.
#external
pub type GlobalFlags

///|
/// - **Extension**: Generated opaque handle for `Cli`.
#external
pub type GlobalFlagSettingOut

///|
/// - **Extension**: Generated opaque handle for `Cli`.
#external
pub type Handlers

///|
/// - **Extension**: Generated opaque handle for `Cli`.
#external
pub type IntOptions

///|
/// Construct a `IntOptions` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn IntOptions::from_json(json : Json) -> IntOptions {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Cli`.
#external
pub type Key

///|
/// - **Extension**: Generated opaque handle for `Cli`.
#external
pub type ListOptions

///|
/// Construct a `ListOptions` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn ListOptions::from_json(json : Json) -> ListOptions {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Cli`.
#external
pub type Literals

///|
/// - **Extension**: Generated opaque handle for `Cli`.
#external
pub type NumberOptions

///|
/// Construct a `NumberOptions` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn NumberOptions::from_json(json : Json) -> NumberOptions {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Cli`.
#external
pub type Prompt

///|
/// - **Extension**: Generated opaque handle for `Cli`.
#external
pub type PromptAllResult

///|
/// - **Extension**: Generated opaque handle for `Cli`.
#external
pub type PromptInitialState

///|
/// - **Extension**: Generated opaque handle for `Cli`.
#external
pub type PromptOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `Cli`.
#external
pub type SelectOptions

///|
/// - **Extension**: Generated opaque handle for `Cli`.
#external
pub type Service

///|
/// Read the `builtIns` field of `Service`.
///
/// - **Extension**: Generated data-record field getter for `effect/cli/CliConfig.make` (`builtIns: readonly (Action<Option<Shell>> | Action<boolean> | Setting<"log-level", Option<LogLevel>>)[]`).
pub fn Service::built_ins(self : Service) -> Array[Action] {
  let _ja0 : FixedArray[Action] = ffi_get_service_built_ins(self).cast()
  Array::from_fixed_array(_ja0)
}

///|
/// - **Extension**: Generated opaque handle for `Cli`.
#external
pub type SharedFlags

///|
/// - **Extension**: Generated opaque handle for `Cli`.
#external
pub type Simplify

///|
/// - **Extension**: Generated opaque handle for `Cli`.
#external
pub type TextOptions

///|
/// Construct a `TextOptions` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn TextOptions::from_json(json : Json) -> TextOptions {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Cli`.
#external
pub type ToggleOptions

///|
/// Construct a `ToggleOptions` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn ToggleOptions::from_json(json : Json) -> ToggleOptions {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// String-literal union `Shell` from `effect/cli/Completions`.
///
/// - **Extension**: Generated named string-union enum for `Cli`.
#derive(Eq)
pub(all) enum Shell {
  Bash
  Fish
  Powershell
  Zsh
}

///|
pub extend Shell with Eq::{equal, not_equal}

///|
pub impl Show for Shell with fn output(self, logger) {
  let s = match self {
    Bash => "bash"
    Fish => "fish"
    Powershell => "powershell"
    Zsh => "zsh"
  }
  logger.write_string(s)
}

///|
pub extend Shell with Show::{to_string, output}

///|
/// Parse an upstream string literal into `Shell`.
///
/// - **Extension**: Generated enum string parser.
pub fn Shell::from_string(s : String) -> Shell? {
  match s {
    "bash" => Some(Bash)
    "fish" => Some(Fish)
    "powershell" => Some(Powershell)
    "zsh" => Some(Zsh)
    _ => None
  }
}
