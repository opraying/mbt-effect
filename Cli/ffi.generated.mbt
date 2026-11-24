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
) -> ArgumentRaw = "File"

///|
#module("effect/cli/Argument")
extern "js" fn ffi_argument_directory(
  name : String,
  options : @ffi.Js,
) -> ArgumentRaw = "Directory"

///|
#module("effect/cli/Argument")
extern "js" fn ffi_argument_finite(name : String) -> ArgumentRaw = "Finite"

///|
#module("effect/cli/Argument")
extern "js" fn ffi_argument_date(name : String) -> ArgumentRaw = "Date"

///|
#module("effect/cli/Argument")
extern "js" fn ffi_argument_literals(
  name : String,
  choices : Choices,
) -> ArgumentRaw = "Literals"

///|
extern "js" fn ffi_opts_argument_options_2(
  path_type : @ffi.Js,
  must_exist : @ffi.Js,
) -> @ffi.Js =
  #| (pathType, mustExist) => {
  #|   const _o = {};
  #|   if (pathType !== undefined) _o["pathType"] = pathType;
  #|   if (mustExist !== undefined) _o["mustExist"] = mustExist;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/cli/Argument")
extern "js" fn ffi_argument_path(
  name : String,
  options : @ffi.Js,
) -> ArgumentRaw = "Path"

///|
#module("effect/cli/Argument")
extern "js" fn ffi_argument_redacted(name : String) -> ArgumentRaw = "Redacted"

///|
#module("effect/cli/Argument")
extern "js" fn ffi_argument_file_text(name : String) -> ArgumentRaw = "FileText"

///|
extern "js" fn ffi_opts_argument_options_3(format : @ffi.Js) -> @ffi.Js =
  #| (format) => {
  #|   const _o = {};
  #|   if (format !== undefined) _o["format"] = format;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/cli/Argument")
extern "js" fn ffi_argument_file_parse(
  name : String,
  options : @ffi.Js,
) -> ArgumentRaw = "FileParse"

///|
#module("effect/cli/Argument")
extern "js" fn ffi_argument_file_schema(
  name : String,
  schema : @ffi.Js,
  options : @ffi.Js,
) -> ArgumentRaw = "FileSchema"

///|
#module("effect/cli/Argument")
extern "js" fn ffi_argument_raw_with_fallback_config(
  self_ : ArgumentRaw,
  config : @ffi.Js,
) -> ArgumentRaw = "withFallbackConfig"

///|
#module("effect/cli/Argument")
extern "js" fn ffi_argument_raw_with_fallback_prompt(
  self_ : ArgumentRaw,
  prompt : FallbackPrompt,
) -> ArgumentRaw = "withFallbackPrompt"

///|
#module("effect/cli/Argument")
extern "js" fn ffi_argument_raw_map(
  self_ : ArgumentRaw,
  f : (@ffi.Js) -> @ffi.Js,
) -> ArgumentRaw = "map"

///|
#module("effect/cli/Argument")
extern "js" fn ffi_argument_raw_map_effect(
  self_ : ArgumentRaw,
  f : (@ffi.Js) -> @ffi.Js,
) -> ArgumentRaw = "mapEffect"

///|
#module("effect/cli/Argument")
extern "js" fn ffi_argument_raw_map_try_catch(
  self_ : ArgumentRaw,
  f : (@ffi.Js) -> @ffi.Js,
  on_error : (@ffi.Js) -> @ffi.Js,
) -> ArgumentRaw = "mapTryCatch"

///|
#module("effect/cli/Argument")
extern "js" fn ffi_argument_raw_at_least(
  self_ : ArgumentRaw,
  min : Int32,
) -> ArgumentRaw = "atLeast"

///|
#module("effect/cli/Argument")
extern "js" fn ffi_argument_raw_at_most(
  self_ : ArgumentRaw,
  max : Int32,
) -> ArgumentRaw = "atMost"

///|
#module("effect/cli/Argument")
extern "js" fn ffi_argument_raw_between(
  self_ : ArgumentRaw,
  min : Int32,
  max : Int32,
) -> ArgumentRaw = "between"

///|
#module("effect/cli/Argument")
extern "js" fn ffi_argument_raw_with_schema(
  self_ : ArgumentRaw,
  schema : @ffi.Js,
) -> ArgumentRaw = "withSchema"

///|
#module("effect/cli/Argument")
extern "js" fn ffi_argument_choice_with_value(
  name : String,
  choices : Choices,
) -> ArgumentRaw = "ChoiceWithValue"

///|
#module("effect/cli/Argument")
extern "js" fn ffi_argument_raw_with_metavar(
  self_ : ArgumentRaw,
  metavar : String,
) -> ArgumentRaw = "withMetavar"

///|
#module("effect/cli/Argument")
extern "js" fn ffi_argument_raw_filter(
  self_ : ArgumentRaw,
  predicate : (@ffi.Js) -> Bool,
  on_false : (@ffi.Js) -> @ffi.Js,
) -> ArgumentRaw = "filter"

///|
#module("effect/cli/Argument")
extern "js" fn ffi_argument_raw_filter_map(
  self_ : ArgumentRaw,
  f : (@ffi.Js) -> @ffi.Js,
  on_none : (@ffi.Js) -> @ffi.Js,
) -> ArgumentRaw = "filterMap"

///|
#module("effect/cli/Argument")
extern "js" fn ffi_argument_raw_or_else(
  self_ : ArgumentRaw,
  that : () -> @ffi.Js,
) -> ArgumentRaw = "orElse"

///|
#module("effect/cli/Argument")
extern "js" fn ffi_argument_raw_or_else_result(
  self_ : ArgumentRaw,
  that : () -> @ffi.Js,
) -> ArgumentRaw = "orElseResult"

///|
#module("effect/cli/Argument")
extern "js" fn ffi_argument_raw_annotate(
  self_ : ArgumentRaw,
  key : Key,
  value : @ffi.Js,
) -> ArgumentRaw = "annotate"

///|
#module("effect/cli/CliConfig")
extern "js" fn ffi_config_make(options : @ffi.Js) -> Service = "make"

///|
#module("effect/cli/Command")
extern "js" fn ffi_command_is_command(u : @ffi.Js) -> Bool = "isCommand"

///|
#module("effect/cli/Command")
extern "js" fn ffi_command_validate(
  self_ : @ffi.Js,
  f : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "validate"

///|
#module("effect/cli/Command")
extern "js" fn ffi_command_with_shared_flags(
  self_ : @ffi.Js,
  shared_flags : SharedFlags,
) -> @ffi.Js = "withSharedFlags"

///|
#module("effect/cli/Command")
extern "js" fn ffi_command_with_global_flags(
  self_ : @ffi.Js,
  global_flags : GlobalFlags,
) -> @ffi.Js = "withGlobalFlags"

///|
#module("effect/cli/Command")
extern "js" fn ffi_command_with_short_description(
  self_ : @ffi.Js,
  short_description : String,
) -> @ffi.Js = "withShortDescription"

///|
#module("effect/cli/Command")
extern "js" fn ffi_command_unlisted(self_ : @ffi.Js) -> @ffi.Js = "unlisted"

///|
#module("effect/cli/Command")
extern "js" fn ffi_command_annotate(
  self_ : @ffi.Js,
  service : Key,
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
extern "js" fn ffi_command_provide(
  self_ : @ffi.Js,
  layer : CommandLayer,
  options : @ffi.Js,
) -> @ffi.Js = "provide"

///|
#module("effect/cli/Command")
extern "js" fn ffi_command_provide_sync(
  self_ : @ffi.Js,
  service : Key,
  implementation : CommandImplementation,
) -> @ffi.Js = "provideSync"

///|
#module("effect/cli/Command")
extern "js" fn ffi_command_provide_effect(
  self_ : @ffi.Js,
  service : Key,
  effect : CommandEffect,
) -> @ffi.Js = "provideEffect"

///|
#module("effect/cli/Command")
extern "js" fn ffi_command_provide_effect_discard(
  self_ : @ffi.Js,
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
  command : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "wizard"

///|
fn _gen_try_decode_union_1108d4db(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "CliError" => {
      let _e : Error = CliError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_opts_command_config(
  version : @ffi.Js,
  render_errors : @ffi.Js,
) -> @ffi.Js =
  #| (version, renderErrors) => {
  #|   const _o = {};
  #|   if (version !== undefined) _o["version"] = version;
  #|   if (renderErrors !== undefined) _o["renderErrors"] = renderErrors;
  #|   return _o;
  #| }

///|
#module("effect/cli/Command")
extern "js" fn ffi_command_run(command : @ffi.Js, config : @ffi.Js) -> @ffi.Js = "run"

///|
#module("effect/cli/Completions")
extern "js" fn ffi_completions_from_command(
  command : CliAny,
) -> CommandDescriptor = "fromCommand"

///|
#module("effect/cli/Completions")
extern "js" fn ffi_completions_generate(
  executable_name : String,
  shell : @ffi.Js,
  descriptor : CommandDescriptor,
) -> String = "generate"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_flag_finite(name : String) -> FlagRaw = "Finite"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_flag_date(name : String) -> FlagRaw = "Date"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_flag_choice_with_value(
  name : String,
  choices : @ffi.Js,
) -> FlagRaw = "ChoiceWithValue"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_flag_literals(name : String, literals : Literals) -> FlagRaw = "Literals"

///|
extern "js" fn ffi_opts_flag_options(
  path_type : @ffi.Js,
  must_exist : @ffi.Js,
  type_name : @ffi.Js,
) -> @ffi.Js =
  #| (pathType, mustExist, typeName) => {
  #|   const _o = {};
  #|   if (pathType !== undefined) _o["pathType"] = pathType;
  #|   if (mustExist !== undefined) _o["mustExist"] = mustExist;
  #|   if (typeName !== undefined) _o["typeName"] = typeName;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/cli/Flag")
extern "js" fn ffi_flag_path(name : String, options : @ffi.Js) -> FlagRaw = "Path"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_flag_file(name : String, options : @ffi.Js) -> FlagRaw = "File"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_flag_directory(name : String, options : @ffi.Js) -> FlagRaw = "Directory"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_flag_redacted(name : String) -> FlagRaw = "Redacted"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_flag_file_text(name : String) -> FlagRaw = "FileText"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_flag_file_parse(name : String, options : @ffi.Js) -> FlagRaw = "FileParse"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_flag_file_schema(
  name : String,
  schema : @ffi.Js,
  options : @ffi.Js,
) -> FlagRaw = "FileSchema"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_flag_key_value_pair(name : String) -> FlagRaw = "KeyValuePair"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_flag_raw_with_optional_value(
  self_ : FlagRaw,
  value : String,
) -> FlagRaw = "withOptionalValue"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_flag_raw_with_negation(
  self_ : FlagRaw,
  name : String,
) -> FlagRaw = "withNegation"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_flag_raw_without_negation(self_ : FlagRaw) -> FlagRaw = "withoutNegation"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_flag_raw_with_metavar(
  self_ : FlagRaw,
  metavar : String,
) -> FlagRaw = "withMetavar"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_flag_raw_with_hidden(self_ : FlagRaw) -> FlagRaw = "withHidden"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_flag_raw_annotate(
  self_ : FlagRaw,
  key : Key,
  value : @ffi.Js,
) -> FlagRaw = "annotate"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_flag_raw_with_fallback_config(
  self_ : FlagRaw,
  config : @ffi.Js,
) -> FlagRaw = "withFallbackConfig"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_flag_raw_with_fallback_prompt(
  self_ : FlagRaw,
  prompt : FallbackPrompt,
) -> FlagRaw = "withFallbackPrompt"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_flag_raw_map(
  self_ : FlagRaw,
  f : (@ffi.Js) -> @ffi.Js,
) -> FlagRaw = "map"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_flag_raw_map_effect(
  self_ : FlagRaw,
  f : (@ffi.Js) -> @ffi.Js,
) -> FlagRaw = "mapEffect"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_flag_raw_map_try_catch(
  self_ : FlagRaw,
  f : (@ffi.Js) -> @ffi.Js,
  on_error : (@ffi.Js) -> @ffi.Js,
) -> FlagRaw = "mapTryCatch"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_flag_raw_at_least(self_ : FlagRaw, min : Int32) -> FlagRaw = "atLeast"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_flag_raw_at_most(self_ : FlagRaw, max : Int32) -> FlagRaw = "atMost"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_flag_raw_between(
  self_ : FlagRaw,
  min : Int32,
  max : Int32,
) -> FlagRaw = "between"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_flag_raw_filter_map(
  self_ : FlagRaw,
  f : (@ffi.Js) -> @ffi.Js,
  on_none : (@ffi.Js) -> @ffi.Js,
) -> FlagRaw = "filterMap"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_flag_raw_filter(
  self_ : FlagRaw,
  predicate : (@ffi.Js) -> Bool,
  on_false : (@ffi.Js) -> @ffi.Js,
) -> FlagRaw = "filter"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_flag_raw_or_else(
  self_ : FlagRaw,
  that : () -> @ffi.Js,
) -> FlagRaw = "orElse"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_flag_raw_or_else_result(
  self_ : FlagRaw,
  that : () -> @ffi.Js,
) -> FlagRaw = "orElseResult"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_flag_raw_with_schema(
  self_ : FlagRaw,
  schema : @ffi.Js,
) -> FlagRaw = "withSchema"

///|
#module("effect/cli/GlobalFlag")
extern "js" fn ffi_global_flag_action(
  options : GlobalFlagOptionsHandle,
) -> Action = "Action"

///|
#module("effect/cli/GlobalFlag")
extern "js" fn ffi_global_flag_setting(id : String) -> GlobalFlagSettingOut = "Setting"

///|
#module("effect/cli/Prompt")
extern "js" fn ffi_prompt_is_prompt(u : @ffi.Js) -> Bool = "isPrompt"

///|
extern "js" fn ffi_opts_prompt_options(
  prefix : @ffi.Js,
  pointer : @ffi.Js,
  pointer_small : @ffi.Js,
  ellipsis : @ffi.Js,
  tick : @ffi.Js,
  arrow_up : @ffi.Js,
  arrow_down : @ffi.Js,
  checkbox_on : @ffi.Js,
  checkbox_off : @ffi.Js,
  description_separator : @ffi.Js,
  password_mask : @ffi.Js,
  toggle_separator : @ffi.Js,
  primary_color : @ffi.Js,
  muted_color : @ffi.Js,
  success_color : @ffi.Js,
  error_color : @ffi.Js,
  submitted_color : @ffi.Js,
  colors : @ffi.Js,
) -> @ffi.Js =
  #| (prefix, pointer, pointerSmall, ellipsis, tick, arrowUp, arrowDown, checkboxOn, checkboxOff, descriptionSeparator, passwordMask, toggleSeparator, primaryColor, mutedColor, successColor, errorColor, submittedColor, colors) => {
  #|   const _o = {};
  #|   if (prefix !== undefined) _o["prefix"] = prefix;
  #|   if (pointer !== undefined) _o["pointer"] = pointer;
  #|   if (pointerSmall !== undefined) _o["pointerSmall"] = pointerSmall;
  #|   if (ellipsis !== undefined) _o["ellipsis"] = ellipsis;
  #|   if (tick !== undefined) _o["tick"] = tick;
  #|   if (arrowUp !== undefined) _o["arrowUp"] = arrowUp;
  #|   if (arrowDown !== undefined) _o["arrowDown"] = arrowDown;
  #|   if (checkboxOn !== undefined) _o["checkboxOn"] = checkboxOn;
  #|   if (checkboxOff !== undefined) _o["checkboxOff"] = checkboxOff;
  #|   if (descriptionSeparator !== undefined) _o["descriptionSeparator"] = descriptionSeparator;
  #|   if (passwordMask !== undefined) _o["passwordMask"] = passwordMask;
  #|   if (toggleSeparator !== undefined) _o["toggleSeparator"] = toggleSeparator;
  #|   if (primaryColor !== undefined) _o["primaryColor"] = primaryColor;
  #|   if (mutedColor !== undefined) _o["mutedColor"] = mutedColor;
  #|   if (successColor !== undefined) _o["successColor"] = successColor;
  #|   if (errorColor !== undefined) _o["errorColor"] = errorColor;
  #|   if (submittedColor !== undefined) _o["submittedColor"] = submittedColor;
  #|   if (colors !== undefined) _o["colors"] = colors;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/cli/Prompt")
extern "js" fn ffi_prompt_make_theme(options : @ffi.Js) -> @ffi.Js = "makeTheme"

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
extern "js" fn ffi_opts_prompt_options_2(
  type_ : @ffi.Js,
  message : @ffi.Js,
  starting_path : @ffi.Js,
  default_ : @ffi.Js,
  max_per_page : @ffi.Js,
) -> @ffi.Js =
  #| (opt_type, message, startingPath, opt_default, maxPerPage) => {
  #|   const _o = {};
  #|   if (opt_type !== undefined) _o["type"] = opt_type;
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
extern "js" fn ffi_prompt_flat_map(
  self_ : Prompt,
  f : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "flatMap"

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
extern "js" fn ffi_prompt_map(
  self_ : Prompt,
  f : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "map"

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
extern "js" fn ffi_prompt_multi_select(
  options : PromptOptionsHandle,
) -> @ffi.Js = "MultiSelect"

///|
#module("effect/cli/Prompt")
extern "js" fn ffi_prompt_succeed(value : @ffi.Js) -> @ffi.Js = "succeed"

///|
#module("effect/cli/Prompt")
extern "js" fn ffi_prompt_string(options : TextOptions) -> @ffi.Js = "String"

///|
#module("effect/cli/Prompt")
extern "js" fn ffi_prompt_toggle(options : ToggleOptions) -> @ffi.Js = "Toggle"

///|
extern "js" fn ffi_get_command_descriptor_name(
  self_ : CommandDescriptor,
) -> String =
  #| (self_) => self_.name

///|
extern "js" fn ffi_get_command_descriptor_description(
  self_ : CommandDescriptor,
) -> @ffi.Js =
  #| (self_) => self_.description

///|
extern "js" fn ffi_get_command_descriptor_subcommands(
  self_ : CommandDescriptor,
) -> @ffi.Js =
  #| (self_) => self_.subcommands

///|
extern "js" fn ffi_get_service_built_ins(self_ : Service) -> @ffi.Js =
  #| (self_) => self_.builtIns
