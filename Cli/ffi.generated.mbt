// Generated FFI declarations by scripts/gen-effect.mjs for Cli. Do not edit.

///|
extern "js" fn ffi_opts_argument_options(must_exist : @ffi.Js) -> @ffi.Js =
  #| (mustExist) => {
  #|   const _o = {};
  #|   if (mustExist !== undefined) _o["mustExist"] = mustExist;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/cli/Argument")
extern "js" fn ffi_argument_file(
  name : String,
  options : @ffi.Js,
) -> CliArgument = "File"

///|
extern "js" fn ffi_opts_argument_options_2(must_exist : @ffi.Js) -> @ffi.Js =
  #| (mustExist) => {
  #|   const _o = {};
  #|   if (mustExist !== undefined) _o["mustExist"] = mustExist;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/cli/Argument")
extern "js" fn ffi_argument_directory(
  name : String,
  options : @ffi.Js,
) -> CliArgument = "Directory"

///|
#module("effect/cli/Argument")
extern "js" fn ffi_argument_finite(name : String) -> CliArgument = "Finite"

///|
#module("effect/cli/Argument")
extern "js" fn ffi_argument_date(name : String) -> CliArgument = "Date"

///|
#module("effect/cli/Argument")
extern "js" fn ffi_argument_literals(
  name : String,
  choices : Choices,
) -> CliArgument = "Literals"

///|
extern "js" fn ffi_opts_argument_options_3(must_exist : @ffi.Js) -> @ffi.Js =
  #| (mustExist) => {
  #|   const _o = {};
  #|   if (mustExist !== undefined) _o["mustExist"] = mustExist;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/cli/Argument")
extern "js" fn ffi_argument_path(
  name : String,
  options : @ffi.Js,
) -> CliArgument = "Path"

///|
#module("effect/cli/Argument")
extern "js" fn ffi_argument_redacted(name : String) -> CliArgument = "Redacted"

///|
#module("effect/cli/Argument")
extern "js" fn ffi_argument_file_text(name : String) -> CliArgument = "FileText"

///|
#module("effect/cli/Argument")
extern "js" fn ffi_argument_file_parse(
  name : String,
  options : @ffi.Js,
) -> CliArgument = "FileParse"

///|
#module("effect/cli/Argument")
extern "js" fn ffi_argument_file_schema(
  name : String,
  schema : ConstraintDecoder,
  options : @ffi.Js,
) -> CliArgument = "FileSchema"

///|
#module("effect/cli/Argument")
extern "js" fn ffi_cli_argument_with_fallback_config(
  self_ : CliArgument,
  config : CliConfig,
) -> CliArgument = "withFallbackConfig"

///|
#module("effect/cli/Argument")
extern "js" fn ffi_cli_argument_with_fallback_prompt(
  self_ : CliArgument,
  prompt : FallbackPrompt,
) -> CliArgument = "withFallbackPrompt"

///|
#module("effect/cli/Argument")
extern "js" fn ffi_cli_argument_map(
  self_ : CliArgument,
  f : (@ffi.Js) -> @ffi.Js,
) -> CliArgument = "map"

///|
#module("effect/cli/Argument")
extern "js" fn ffi_cli_argument_map_effect(
  self_ : CliArgument,
  f : (@ffi.Js) -> @ffi.Js,
) -> CliArgument = "mapEffect"

///|
#module("effect/cli/Argument")
extern "js" fn ffi_cli_argument_map_try_catch(
  self_ : CliArgument,
  f : (@ffi.Js) -> @ffi.Js,
  on_error : (@ffi.Js) -> @ffi.Js,
) -> CliArgument = "mapTryCatch"

///|
#module("effect/cli/Argument")
extern "js" fn ffi_cli_argument_at_least(
  self_ : CliArgument,
  min : Int32,
) -> CliArgument = "atLeast"

///|
#module("effect/cli/Argument")
extern "js" fn ffi_cli_argument_at_most(
  self_ : CliArgument,
  max : Int32,
) -> CliArgument = "atMost"

///|
#module("effect/cli/Argument")
extern "js" fn ffi_cli_argument_between(
  self_ : CliArgument,
  min : Int32,
  max : Int32,
) -> CliArgument = "between"

///|
#module("effect/cli/Argument")
extern "js" fn ffi_cli_argument_with_schema(
  self_ : CliArgument,
  schema : ConstraintCodec,
) -> CliArgument = "withSchema"

///|
#module("effect/cli/Argument")
extern "js" fn ffi_argument_choice_with_value(
  name : String,
  choices : Choices,
) -> CliArgument = "ChoiceWithValue"

///|
#module("effect/cli/Argument")
extern "js" fn ffi_cli_argument_with_metavar(
  self_ : CliArgument,
  metavar : String,
) -> CliArgument = "withMetavar"

///|
#module("effect/cli/Argument")
extern "js" fn ffi_cli_argument_filter(
  self_ : CliArgument,
  predicate : (@ffi.Js) -> Bool,
  on_false : (@ffi.Js) -> @ffi.Js,
) -> CliArgument = "filter"

///|
#module("effect/cli/Argument")
extern "js" fn ffi_cli_argument_filter_map(
  self_ : CliArgument,
  f : (@ffi.Js) -> @ffi.Js,
  on_none : (@ffi.Js) -> @ffi.Js,
) -> CliArgument = "filterMap"

///|
#module("effect/cli/Argument")
extern "js" fn ffi_cli_argument_or_else(
  self_ : CliArgument,
  that : LazyArg,
) -> CliArgument = "orElse"

///|
#module("effect/cli/Argument")
extern "js" fn ffi_cli_argument_or_else_result(
  self_ : CliArgument,
  that : LazyArg,
) -> CliArgument = "orElseResult"

///|
#module("effect/cli/Argument")
extern "js" fn ffi_cli_argument_annotate(
  self_ : CliArgument,
  key : Key,
  value : NoInfer,
) -> CliArgument = "annotate"

///|
#module("effect/cli/CliConfig")
extern "js" fn ffi_config_make(options : @ffi.Js) -> Service = "make"

///|
#module("effect/cli/Command")
extern "js" fn ffi_command_is_command(u : @ffi.Js) -> Bool = "isCommand"

///|
#module("effect/cli/Command")
extern "js" fn ffi_cli_command_with_handler(
  self_ : CliCommand,
  handler : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "withHandler"

///|
#module("effect/cli/Command")
extern "js" fn ffi_cli_command_validate(
  self_ : CliCommand,
  f : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "validate"

///|
#module("effect/cli/Command")
extern "js" fn ffi_cli_command_with_shared_flags(
  self_ : CliCommand,
  shared_flags : SharedFlags,
) -> @ffi.Js = "withSharedFlags"

///|
#module("effect/cli/Command")
extern "js" fn ffi_cli_command_with_global_flags(
  self_ : CliCommand,
  global_flags : GlobalFlags,
) -> @ffi.Js = "withGlobalFlags"

///|
#module("effect/cli/Command")
extern "js" fn ffi_cli_command_with_short_description(
  self_ : CliCommand,
  short_description : String,
) -> @ffi.Js = "withShortDescription"

///|
#module("effect/cli/Command")
extern "js" fn ffi_cli_command_with_alias(
  self_ : CliCommand,
  alias_ : String,
) -> @ffi.Js = "withAlias"

///|
#module("effect/cli/Command")
extern "js" fn ffi_cli_command_unlisted(self_ : CliCommand) -> @ffi.Js = "unlisted"

///|
#module("effect/cli/Command")
extern "js" fn ffi_cli_command_annotate(
  self_ : CliCommand,
  service : Key,
  value : NoInfer,
) -> @ffi.Js = "annotate"

///|
#module("effect/cli/Command")
extern "js" fn ffi_cli_command_annotate_merge(
  self_ : CliCommand,
  annotations : Context,
) -> @ffi.Js = "annotateMerge"

///|
#module("effect/cli/Command")
extern "js" fn ffi_cli_command_with_examples(
  self_ : CliCommand,
  examples : CommandExamples,
) -> @ffi.Js = "withExamples"

///|
extern "js" fn ffi_opts_command_options(local_ : @ffi.Js) -> @ffi.Js =
  #| (opt_local) => {
  #|   const _o = {};
  #|   if (opt_local !== undefined) _o["local"] = opt_local;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/cli/Command")
extern "js" fn ffi_cli_command_provide(
  self_ : CliCommand,
  layer : CommandLayer,
  options : @ffi.Js,
) -> @ffi.Js = "provide"

///|
#module("effect/cli/Command")
extern "js" fn ffi_cli_command_provide_sync(
  self_ : CliCommand,
  service : Key,
  implementation : CommandImplementation,
) -> @ffi.Js = "provideSync"

///|
#module("effect/cli/Command")
extern "js" fn ffi_cli_command_provide_effect(
  self_ : CliCommand,
  service : Key,
  effect : CommandEffect,
) -> @ffi.Js = "provideEffect"

///|
#module("effect/cli/Command")
extern "js" fn ffi_cli_command_provide_effect_discard(
  self_ : CliCommand,
  effect : CommandEffect,
) -> @ffi.Js = "provideEffectDiscard"

///|
extern "js" fn ffi_opts_command_options_2(prefix : @ffi.Js) -> @ffi.Js =
  #| (prefix) => {
  #|   const _o = {};
  #|   if (prefix !== undefined) _o["prefix"] = prefix;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/cli/Command")
extern "js" fn ffi_command_wizard(
  command : CliCommand,
  options : @ffi.Js,
) -> @ffi.Js = "wizard"

///|
#module("effect/cli/Command")
extern "js" fn ffi_command_run(
  command : CliCommand,
  config : @ffi.Js,
) -> @ffi.Js = "run"

///|
#module("effect/cli/Completions")
extern "js" fn ffi_completions_from_command(
  command : CliAny,
) -> CommandDescriptor = "fromCommand"

///|
#module("effect/cli/Completions")
extern "js" fn ffi_completions_generate(
  executable_name : String,
  shell : Shell,
  descriptor : CommandDescriptor,
) -> String = "generate"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_flag_finite(name : String) -> CliFlag = "Finite"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_flag_date(name : String) -> CliFlag = "Date"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_flag_choice_with_value(
  name : String,
  choices : @ffi.Js,
) -> CliFlag = "ChoiceWithValue"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_flag_literals(name : String, literals : Literals) -> CliFlag = "Literals"

///|
extern "js" fn ffi_opts_flag_options(
  must_exist : @ffi.Js,
  type_name : @ffi.Js,
) -> @ffi.Js =
  #| (mustExist, typeName) => {
  #|   const _o = {};
  #|   if (mustExist !== undefined) _o["mustExist"] = mustExist;
  #|   if (typeName !== undefined) _o["typeName"] = typeName;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/cli/Flag")
extern "js" fn ffi_flag_path(name : String, options : @ffi.Js) -> CliFlag = "Path"

///|
extern "js" fn ffi_opts_flag_options_2(must_exist : @ffi.Js) -> @ffi.Js =
  #| (mustExist) => {
  #|   const _o = {};
  #|   if (mustExist !== undefined) _o["mustExist"] = mustExist;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/cli/Flag")
extern "js" fn ffi_flag_file(name : String, options : @ffi.Js) -> CliFlag = "File"

///|
extern "js" fn ffi_opts_flag_options_3(must_exist : @ffi.Js) -> @ffi.Js =
  #| (mustExist) => {
  #|   const _o = {};
  #|   if (mustExist !== undefined) _o["mustExist"] = mustExist;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/cli/Flag")
extern "js" fn ffi_flag_directory(name : String, options : @ffi.Js) -> CliFlag = "Directory"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_flag_redacted(name : String) -> CliFlag = "Redacted"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_flag_file_text(name : String) -> CliFlag = "FileText"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_flag_file_parse(name : String, options : @ffi.Js) -> CliFlag = "FileParse"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_flag_file_schema(
  name : String,
  schema : ConstraintDecoder,
  options : @ffi.Js,
) -> CliFlag = "FileSchema"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_flag_key_value_pair(name : String) -> CliFlag = "KeyValuePair"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_cli_flag_with_optional_value(
  self_ : CliFlag,
  value : String,
) -> CliFlag = "withOptionalValue"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_cli_flag_with_negation(
  self_ : CliFlag,
  name : String,
) -> CliFlag = "withNegation"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_cli_flag_without_negation(self_ : CliFlag) -> CliFlag = "withoutNegation"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_cli_flag_with_metavar(
  self_ : CliFlag,
  metavar : String,
) -> CliFlag = "withMetavar"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_cli_flag_with_hidden(self_ : CliFlag) -> CliFlag = "withHidden"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_cli_flag_annotate(
  self_ : CliFlag,
  key : Key,
  value : NoInfer,
) -> CliFlag = "annotate"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_cli_flag_with_fallback_config(
  self_ : CliFlag,
  config : CliConfig,
) -> CliFlag = "withFallbackConfig"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_cli_flag_with_fallback_prompt(
  self_ : CliFlag,
  prompt : FallbackPrompt,
) -> CliFlag = "withFallbackPrompt"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_cli_flag_map(
  self_ : CliFlag,
  f : (@ffi.Js) -> @ffi.Js,
) -> CliFlag = "map"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_cli_flag_map_effect(
  self_ : CliFlag,
  f : (@ffi.Js) -> @ffi.Js,
) -> CliFlag = "mapEffect"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_cli_flag_map_try_catch(
  self_ : CliFlag,
  f : (@ffi.Js) -> @ffi.Js,
  on_error : (@ffi.Js) -> @ffi.Js,
) -> CliFlag = "mapTryCatch"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_cli_flag_at_least(self_ : CliFlag, min : Int32) -> CliFlag = "atLeast"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_cli_flag_at_most(self_ : CliFlag, max : Int32) -> CliFlag = "atMost"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_cli_flag_between(
  self_ : CliFlag,
  min : Int32,
  max : Int32,
) -> CliFlag = "between"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_cli_flag_filter_map(
  self_ : CliFlag,
  f : (@ffi.Js) -> @ffi.Js,
  on_none : (@ffi.Js) -> @ffi.Js,
) -> CliFlag = "filterMap"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_cli_flag_filter(
  self_ : CliFlag,
  predicate : (@ffi.Js) -> Bool,
  on_false : (@ffi.Js) -> @ffi.Js,
) -> CliFlag = "filter"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_cli_flag_or_else(self_ : CliFlag, that : LazyArg) -> CliFlag = "orElse"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_cli_flag_or_else_result(
  self_ : CliFlag,
  that : LazyArg,
) -> CliFlag = "orElseResult"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_cli_flag_with_schema(
  self_ : CliFlag,
  schema : ConstraintCodec,
) -> CliFlag = "withSchema"

///|
#module("effect/cli/GlobalFlag")
extern "js" fn ffi_global_flag_action(options : GlobalFlagOptions) -> Action = "Action"

///|
#module("effect/cli/GlobalFlag")
extern "js" fn ffi_global_flag_setting(id : @ffi.Js) -> GlobalFlagSettingOut = "Setting"

///|
extern "js" fn ffi_svc_log_level_iterator_281474976710661(
  self_ : LogLevel,
) -> @ffi.Js =
  #| (self_) => self_.__@iterator@281474976710661()

///|
extern "js" fn ffi_svc_log_level_to_string(self_ : LogLevel) -> @ffi.Js =
  #| (self_) => self_.toString()

///|
extern "js" fn ffi_svc_log_level_to_json(self_ : LogLevel) -> @ffi.Js =
  #| (self_) => self_.toJSON()

///|
extern "js" fn ffi_svc_log_level_node_inspect_symbol_281474976710706(
  self_ : LogLevel,
) -> @ffi.Js =
  #| (self_) => self_.__@NodeInspectSymbol@281474976710706()

///|
extern "js" fn ffi_svc_log_level_pipe(self_ : LogLevel) -> @ffi.Js =
  #| (self_) => self_.pipe()

///|
#module("effect/cli/Prompt")
extern "js" fn ffi_prompt_is_prompt(u : @ffi.Js) -> Bool = "isPrompt"

///|
#module("effect/cli/Prompt")
extern "js" fn ffi_prompt_make_theme(options : @ffi.Js) -> Theme = "makeTheme"

///|
#module("effect/cli/Prompt")
extern "js" fn ffi_prompt_all(arg : @ffi.Js) -> @ffi.Js = "all"

///|
#module("effect/cli/Prompt")
extern "js" fn ffi_prompt_confirm(options : ConfirmOptions) -> @ffi.Js = "Confirm"

///|
#module("effect/cli/Prompt")
extern "js" fn ffi_prompt_custom(
  initial_state : PromptInitialState,
  handlers : Handlers,
) -> @ffi.Js = "Custom"

///|
#module("effect/cli/Prompt")
extern "js" fn ffi_prompt_date(options : DateOptions) -> @ffi.Js = "Date"

///|
extern "js" fn ffi_opts_prompt_options(
  message : @ffi.Js,
  starting_path : @ffi.Js,
  default_ : @ffi.Js,
  max_per_page : @ffi.Js,
) -> @ffi.Js =
  #| (message, startingPath, opt_default, maxPerPage) => {
  #|   const _o = {};
  #|   if (message !== undefined) _o["message"] = message;
  #|   if (startingPath !== undefined) _o["startingPath"] = startingPath;
  #|   if (opt_default !== undefined) _o["default"] = opt_default;
  #|   if (maxPerPage !== undefined) _o["maxPerPage"] = maxPerPage;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/cli/Prompt")
extern "js" fn ffi_prompt_file(options : @ffi.Js) -> @ffi.Js = "File"

///|
#module("effect/cli/Prompt")
extern "js" fn ffi_prompt_flat_map(self_ : Prompt, f : PromptF) -> @ffi.Js = "flatMap"

///|
#module("effect/cli/Prompt")
extern "js" fn ffi_prompt_number(options : NumberOptions) -> @ffi.Js = "Number"

///|
#module("effect/cli/Prompt")
extern "js" fn ffi_prompt_hidden(options : TextOptions) -> @ffi.Js = "Hidden"

///|
#module("effect/cli/Prompt")
extern "js" fn ffi_prompt_int(options : IntOptions) -> @ffi.Js = "Int"

///|
#module("effect/cli/Prompt")
extern "js" fn ffi_prompt_list(options : ListOptions) -> @ffi.Js = "List"

///|
#module("effect/cli/Prompt")
extern "js" fn ffi_prompt_map(self_ : Prompt, f : PromptF) -> @ffi.Js = "map"

///|
#module("effect/cli/Prompt")
extern "js" fn ffi_prompt_password(options : TextOptions) -> @ffi.Js = "Password"

///|
#module("effect/cli/Prompt")
extern "js" fn ffi_prompt_run(self_ : Prompt) -> @ffi.Js = "run"

///|
#module("effect/cli/Prompt")
extern "js" fn ffi_prompt_select(options : SelectOptions) -> @ffi.Js = "Select"

///|
#module("effect/cli/Prompt")
extern "js" fn ffi_prompt_auto_complete(
  options : AutoCompleteOptions,
) -> @ffi.Js = "AutoComplete"

///|
#module("effect/cli/Prompt")
extern "js" fn ffi_prompt_multi_select(options : PromptOptions) -> @ffi.Js = "MultiSelect"

///|
#module("effect/cli/Prompt")
extern "js" fn ffi_prompt_succeed(value : @ffi.Js) -> @ffi.Js = "succeed"

///|
#module("effect/cli/Prompt")
extern "js" fn ffi_prompt_string(options : TextOptions) -> @ffi.Js = "String"

///|
#module("effect/cli/Prompt")
extern "js" fn ffi_prompt_toggle(options : ToggleOptions) -> @ffi.Js = "Toggle"
