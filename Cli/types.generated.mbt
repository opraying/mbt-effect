// Generated auxiliary types and named string-union enums by scripts/gen-effect.mjs for Cli. Do not edit.

///|
/// - **Extension**: Generated opaque handle for `Cli`.
#external
pub type Action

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
pub type CliArgument

///|
/// - **Extension**: Generated opaque handle for `Cli`.
#external
pub type CliCommand

///|
/// - **Extension**: Generated opaque handle for `Cli`.
#external
pub type CliConfigOptions

///|
/// - **Extension**: Generated opaque handle for `Cli`.
#external
pub type CliFlag

///|
/// - **Extension**: Generated opaque handle for `Cli`.
#external
pub type CommandConfig

///|
/// - **Extension**: Generated opaque handle for `Cli`.
#external
pub type CommandDescriptor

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
/// - **Extension**: Generated opaque handle for `Cli`.
#external
pub type ConstraintCodec

///|
/// - **Extension**: Generated opaque handle for `Cli`.
#external
pub type ConstraintDecoder

///|
/// - **Extension**: Generated opaque handle for `Cli`.
#external
pub type Context

///|
/// - **Extension**: Generated opaque handle for `Cli`.
#external
pub type ContextInput

///|
/// - **Extension**: Generated opaque handle for `Cli`.
#external
pub type DateOptions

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
pub type GlobalFlagOptions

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
/// - **Extension**: Generated opaque handle for `Cli`.
#external
pub type Key

///|
/// - **Extension**: Generated opaque handle for `Cli`.
#external
pub type LazyArg

///|
/// - **Extension**: Generated opaque handle for `Cli`.
#external
pub type ListOptions

///|
/// - **Extension**: Generated opaque handle for `Cli`.
#external
pub type Literals

///|
/// - **Extension**: Generated opaque handle for `Cli`.
#external
pub type NoInfer

///|
/// - **Extension**: Generated opaque handle for `Cli`.
#external
pub type NumberOptions

///|
/// - **Extension**: Generated opaque handle for `Cli`.
#external
pub type Output2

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
pub type PromptF

///|
/// - **Extension**: Generated opaque handle for `Cli`.
#external
pub type PromptInitialState

///|
/// - **Extension**: Generated opaque handle for `Cli`.
#external
pub type PromptOptions

///|
/// - **Extension**: Generated opaque handle for `Cli`.
#external
pub type SelectOptions

///|
/// - **Extension**: Generated opaque handle for `Cli`.
#external
pub type Service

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
/// - **Extension**: Generated opaque handle for `Cli`.
#external
pub type ToggleOptions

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
