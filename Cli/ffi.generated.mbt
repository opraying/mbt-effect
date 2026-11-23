// Generated FFI declarations by scripts/gen-effect.mjs for Cli. Do not edit.

///|
#module("effect/cli/Argument")
extern "js" fn ffi_argument_file(name : @ffi.Js, options : @ffi.Js) -> @ffi.Js = "File"

///|
#module("effect/cli/Argument")
extern "js" fn ffi_argument_directory(
  name : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "Directory"

///|
#module("effect/cli/Argument")
extern "js" fn ffi_argument_finite(name : @ffi.Js) -> @ffi.Js = "Finite"

///|
#module("effect/cli/Argument")
extern "js" fn ffi_argument_date(name : @ffi.Js) -> @ffi.Js = "Date"

///|
#module("effect/cli/Argument")
extern "js" fn ffi_argument_literals(
  name : @ffi.Js,
  choices : @ffi.Js,
) -> @ffi.Js = "Literals"

///|
#module("effect/cli/Argument")
extern "js" fn ffi_argument_path(name : @ffi.Js, options : @ffi.Js) -> @ffi.Js = "Path"

///|
#module("effect/cli/Argument")
extern "js" fn ffi_argument_redacted(name : @ffi.Js) -> @ffi.Js = "Redacted"

///|
#module("effect/cli/Argument")
extern "js" fn ffi_argument_file_text(name : @ffi.Js) -> @ffi.Js = "FileText"

///|
#module("effect/cli/Argument")
extern "js" fn ffi_argument_file_parse(
  name : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "FileParse"

///|
#module("effect/cli/Argument")
extern "js" fn ffi_argument_file_schema(
  name : @ffi.Js,
  schema : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "FileSchema"

///|
#module("effect/cli/Argument")
extern "js" fn ffi_argument_with_fallback_config(
  self_ : @ffi.Js,
  config : @ffi.Js,
) -> @ffi.Js = "withFallbackConfig"

///|
#module("effect/cli/Argument")
extern "js" fn ffi_argument_with_fallback_prompt(
  self_ : @ffi.Js,
  prompt : @ffi.Js,
) -> @ffi.Js = "withFallbackPrompt"

///|
#module("effect/cli/Argument")
extern "js" fn ffi_argument_map(self_ : @ffi.Js, f : @ffi.Js) -> @ffi.Js = "map"

///|
#module("effect/cli/Argument")
extern "js" fn ffi_argument_map_effect(self_ : @ffi.Js, f : @ffi.Js) -> @ffi.Js = "mapEffect"

///|
#module("effect/cli/Argument")
extern "js" fn ffi_argument_map_try_catch(
  self_ : @ffi.Js,
  f : @ffi.Js,
  on_error : @ffi.Js,
) -> @ffi.Js = "mapTryCatch"

///|
#module("effect/cli/Argument")
extern "js" fn ffi_argument_at_least(self_ : @ffi.Js, min : @ffi.Js) -> @ffi.Js = "atLeast"

///|
#module("effect/cli/Argument")
extern "js" fn ffi_argument_at_most(self_ : @ffi.Js, max : @ffi.Js) -> @ffi.Js = "atMost"

///|
#module("effect/cli/Argument")
extern "js" fn ffi_argument_between(
  self_ : @ffi.Js,
  min : @ffi.Js,
  max : @ffi.Js,
) -> @ffi.Js = "between"

///|
#module("effect/cli/Argument")
extern "js" fn ffi_argument_with_schema(
  self_ : @ffi.Js,
  schema : @ffi.Js,
) -> @ffi.Js = "withSchema"

///|
#module("effect/cli/Argument")
extern "js" fn ffi_argument_choice_with_value(
  name : @ffi.Js,
  choices : @ffi.Js,
) -> @ffi.Js = "ChoiceWithValue"

///|
#module("effect/cli/Argument")
extern "js" fn ffi_argument_with_metavar(
  self_ : @ffi.Js,
  metavar : @ffi.Js,
) -> @ffi.Js = "withMetavar"

///|
#module("effect/cli/Argument")
extern "js" fn ffi_argument_filter(
  self_ : @ffi.Js,
  predicate : @ffi.Js,
  on_false : @ffi.Js,
) -> @ffi.Js = "filter"

///|
#module("effect/cli/Argument")
extern "js" fn ffi_argument_filter_map(
  self_ : @ffi.Js,
  f : @ffi.Js,
  on_none : @ffi.Js,
) -> @ffi.Js = "filterMap"

///|
#module("effect/cli/Argument")
extern "js" fn ffi_argument_or_else(self_ : @ffi.Js, that : @ffi.Js) -> @ffi.Js = "orElse"

///|
#module("effect/cli/Argument")
extern "js" fn ffi_argument_or_else_result(
  self_ : @ffi.Js,
  that : @ffi.Js,
) -> @ffi.Js = "orElseResult"

///|
#module("effect/cli/Argument")
extern "js" fn ffi_argument_annotate(
  self_ : @ffi.Js,
  key : @ffi.Js,
  value : @ffi.Js,
) -> @ffi.Js = "annotate"

///|
#module("effect/cli/CliConfig")
extern "js" fn ffi_config_make(options : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/cli/Command")
extern "js" fn ffi_command_is_command(u : @ffi.Js) -> @ffi.Js = "isCommand"

///|
#module("effect/cli/Command")
extern "js" fn ffi_command_with_handler(
  self_ : @ffi.Js,
  handler : @ffi.Js,
) -> @ffi.Js = "withHandler"

///|
#module("effect/cli/Command")
extern "js" fn ffi_command_validate(self_ : @ffi.Js, f : @ffi.Js) -> @ffi.Js = "validate"

///|
#module("effect/cli/Command")
extern "js" fn ffi_command_with_shared_flags(
  self_ : @ffi.Js,
  shared_flags : @ffi.Js,
) -> @ffi.Js = "withSharedFlags"

///|
#module("effect/cli/Command")
extern "js" fn ffi_command_with_global_flags(
  self_ : @ffi.Js,
  global_flags : @ffi.Js,
) -> @ffi.Js = "withGlobalFlags"

///|
#module("effect/cli/Command")
extern "js" fn ffi_command_with_short_description(
  self_ : @ffi.Js,
  short_description : @ffi.Js,
) -> @ffi.Js = "withShortDescription"

///|
#module("effect/cli/Command")
extern "js" fn ffi_command_with_alias(
  self_ : @ffi.Js,
  alias_ : @ffi.Js,
) -> @ffi.Js = "withAlias"

///|
#module("effect/cli/Command")
extern "js" fn ffi_command_unlisted(self_ : @ffi.Js) -> @ffi.Js = "unlisted"

///|
#module("effect/cli/Command")
extern "js" fn ffi_command_annotate(
  self_ : @ffi.Js,
  service : @ffi.Js,
  value : @ffi.Js,
) -> @ffi.Js = "annotate"

///|
#module("effect/cli/Command")
extern "js" fn ffi_command_annotate_merge(
  self_ : @ffi.Js,
  annotations : @ffi.Js,
) -> @ffi.Js = "annotateMerge"

///|
#module("effect/cli/Command")
extern "js" fn ffi_command_with_examples(
  self_ : @ffi.Js,
  examples : @ffi.Js,
) -> @ffi.Js = "withExamples"

///|
#module("effect/cli/Command")
extern "js" fn ffi_command_provide(
  self_ : @ffi.Js,
  layer : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "provide"

///|
#module("effect/cli/Command")
extern "js" fn ffi_command_provide_sync(
  self_ : @ffi.Js,
  service : @ffi.Js,
  implementation : @ffi.Js,
) -> @ffi.Js = "provideSync"

///|
#module("effect/cli/Command")
extern "js" fn ffi_command_provide_effect(
  self_ : @ffi.Js,
  service : @ffi.Js,
  effect : @ffi.Js,
) -> @ffi.Js = "provideEffect"

///|
#module("effect/cli/Command")
extern "js" fn ffi_command_provide_effect_discard(
  self_ : @ffi.Js,
  effect : @ffi.Js,
) -> @ffi.Js = "provideEffectDiscard"

///|
#module("effect/cli/Command")
extern "js" fn ffi_command_wizard(
  command : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "wizard"

///|
#module("effect/cli/Command")
extern "js" fn ffi_command_run(command : @ffi.Js, config : @ffi.Js) -> @ffi.Js = "run"

///|
#module("effect/cli/Completions")
extern "js" fn ffi_completions_from_command(command : @ffi.Js) -> @ffi.Js = "fromCommand"

///|
#module("effect/cli/Completions")
extern "js" fn ffi_completions_generate(
  executable_name : @ffi.Js,
  shell : @ffi.Js,
  descriptor : @ffi.Js,
) -> @ffi.Js = "generate"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_flag_finite(name : @ffi.Js) -> @ffi.Js = "Finite"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_flag_date(name : @ffi.Js) -> @ffi.Js = "Date"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_flag_choice_with_value(
  name : @ffi.Js,
  choices : @ffi.Js,
) -> @ffi.Js = "ChoiceWithValue"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_flag_literals(name : @ffi.Js, literals : @ffi.Js) -> @ffi.Js = "Literals"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_flag_path(name : @ffi.Js, options : @ffi.Js) -> @ffi.Js = "Path"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_flag_file(name : @ffi.Js, options : @ffi.Js) -> @ffi.Js = "File"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_flag_directory(name : @ffi.Js, options : @ffi.Js) -> @ffi.Js = "Directory"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_flag_redacted(name : @ffi.Js) -> @ffi.Js = "Redacted"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_flag_file_text(name : @ffi.Js) -> @ffi.Js = "FileText"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_flag_file_parse(
  name : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "FileParse"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_flag_file_schema(
  name : @ffi.Js,
  schema : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "FileSchema"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_flag_key_value_pair(name : @ffi.Js) -> @ffi.Js = "KeyValuePair"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_flag_with_optional_value(
  self_ : @ffi.Js,
  value : @ffi.Js,
) -> @ffi.Js = "withOptionalValue"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_flag_with_negation(
  self_ : @ffi.Js,
  name : @ffi.Js,
) -> @ffi.Js = "withNegation"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_flag_without_negation(self_ : @ffi.Js) -> @ffi.Js = "withoutNegation"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_flag_with_metavar(
  self_ : @ffi.Js,
  metavar : @ffi.Js,
) -> @ffi.Js = "withMetavar"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_flag_with_hidden(self_ : @ffi.Js) -> @ffi.Js = "withHidden"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_flag_annotate(
  self_ : @ffi.Js,
  key : @ffi.Js,
  value : @ffi.Js,
) -> @ffi.Js = "annotate"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_flag_with_fallback_config(
  self_ : @ffi.Js,
  config : @ffi.Js,
) -> @ffi.Js = "withFallbackConfig"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_flag_with_fallback_prompt(
  self_ : @ffi.Js,
  prompt : @ffi.Js,
) -> @ffi.Js = "withFallbackPrompt"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_flag_map(self_ : @ffi.Js, f : @ffi.Js) -> @ffi.Js = "map"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_flag_map_effect(self_ : @ffi.Js, f : @ffi.Js) -> @ffi.Js = "mapEffect"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_flag_map_try_catch(
  self_ : @ffi.Js,
  f : @ffi.Js,
  on_error : @ffi.Js,
) -> @ffi.Js = "mapTryCatch"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_flag_at_least(self_ : @ffi.Js, min : @ffi.Js) -> @ffi.Js = "atLeast"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_flag_at_most(self_ : @ffi.Js, max : @ffi.Js) -> @ffi.Js = "atMost"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_flag_between(
  self_ : @ffi.Js,
  min : @ffi.Js,
  max : @ffi.Js,
) -> @ffi.Js = "between"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_flag_filter_map(
  self_ : @ffi.Js,
  f : @ffi.Js,
  on_none : @ffi.Js,
) -> @ffi.Js = "filterMap"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_flag_filter(
  self_ : @ffi.Js,
  predicate : @ffi.Js,
  on_false : @ffi.Js,
) -> @ffi.Js = "filter"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_flag_or_else(self_ : @ffi.Js, that : @ffi.Js) -> @ffi.Js = "orElse"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_flag_or_else_result(
  self_ : @ffi.Js,
  that : @ffi.Js,
) -> @ffi.Js = "orElseResult"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_flag_with_schema(
  self_ : @ffi.Js,
  schema : @ffi.Js,
) -> @ffi.Js = "withSchema"

///|
#module("effect/cli/GlobalFlag")
extern "js" fn ffi_global_flag_action(options : @ffi.Js) -> @ffi.Js = "Action"

///|
#module("effect/cli/GlobalFlag")
extern "js" fn ffi_global_flag_setting(id : @ffi.Js) -> @ffi.Js = "Setting"

///|
extern "js" fn ffi_svc_log_level_iterator_281474976710661(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.__@iterator@281474976710661()

///|
extern "js" fn ffi_svc_log_level_to_string(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.toString()

///|
extern "js" fn ffi_svc_log_level_to_json(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.toJSON()

///|
extern "js" fn ffi_svc_log_level_node_inspect_symbol_281474976710704(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.__@NodeInspectSymbol@281474976710704()

///|
extern "js" fn ffi_svc_log_level_pipe(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.pipe()

///|
#module("effect/cli/Prompt")
extern "js" fn ffi_prompt_is_prompt(u : @ffi.Js) -> @ffi.Js = "isPrompt"

///|
#module("effect/cli/Prompt")
extern "js" fn ffi_prompt_make_theme(options : @ffi.Js) -> @ffi.Js = "makeTheme"

///|
#module("effect/cli/Prompt")
extern "js" fn ffi_prompt_all(arg : @ffi.Js) -> @ffi.Js = "all"

///|
#module("effect/cli/Prompt")
extern "js" fn ffi_prompt_confirm(options : @ffi.Js) -> @ffi.Js = "Confirm"

///|
#module("effect/cli/Prompt")
extern "js" fn ffi_prompt_custom(
  initial_state : @ffi.Js,
  handlers : @ffi.Js,
) -> @ffi.Js = "Custom"

///|
#module("effect/cli/Prompt")
extern "js" fn ffi_prompt_date(options : @ffi.Js) -> @ffi.Js = "Date"

///|
#module("effect/cli/Prompt")
extern "js" fn ffi_prompt_file(options : @ffi.Js) -> @ffi.Js = "File"

///|
#module("effect/cli/Prompt")
extern "js" fn ffi_prompt_flat_map(self_ : @ffi.Js, f : @ffi.Js) -> @ffi.Js = "flatMap"

///|
#module("effect/cli/Prompt")
extern "js" fn ffi_prompt_number(options : @ffi.Js) -> @ffi.Js = "Number"

///|
#module("effect/cli/Prompt")
extern "js" fn ffi_prompt_hidden(options : @ffi.Js) -> @ffi.Js = "Hidden"

///|
#module("effect/cli/Prompt")
extern "js" fn ffi_prompt_int(options : @ffi.Js) -> @ffi.Js = "Int"

///|
#module("effect/cli/Prompt")
extern "js" fn ffi_prompt_list(options : @ffi.Js) -> @ffi.Js = "List"

///|
#module("effect/cli/Prompt")
extern "js" fn ffi_prompt_map(self_ : @ffi.Js, f : @ffi.Js) -> @ffi.Js = "map"

///|
#module("effect/cli/Prompt")
extern "js" fn ffi_prompt_password(options : @ffi.Js) -> @ffi.Js = "Password"

///|
#module("effect/cli/Prompt")
extern "js" fn ffi_prompt_run(self_ : @ffi.Js) -> @ffi.Js = "run"

///|
#module("effect/cli/Prompt")
extern "js" fn ffi_prompt_select(options : @ffi.Js) -> @ffi.Js = "Select"

///|
#module("effect/cli/Prompt")
extern "js" fn ffi_prompt_auto_complete(options : @ffi.Js) -> @ffi.Js = "AutoComplete"

///|
#module("effect/cli/Prompt")
extern "js" fn ffi_prompt_multi_select(options : @ffi.Js) -> @ffi.Js = "MultiSelect"

///|
#module("effect/cli/Prompt")
extern "js" fn ffi_prompt_succeed(value : @ffi.Js) -> @ffi.Js = "succeed"

///|
#module("effect/cli/Prompt")
extern "js" fn ffi_prompt_string(options : @ffi.Js) -> @ffi.Js = "String"

///|
#module("effect/cli/Prompt")
extern "js" fn ffi_prompt_toggle(options : @ffi.Js) -> @ffi.Js = "Toggle"
