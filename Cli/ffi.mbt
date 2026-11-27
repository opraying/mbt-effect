///|
#module("effect/cli/Flag")
extern "js" fn ffi_flag_string(name : String) -> @ffi.Js = "String"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_flag_int(name : String) -> @ffi.Js = "Int"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_flag_bool(name : String) -> @ffi.Js = "Boolean"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_flag_optional(flag : @ffi.Js) -> @ffi.Js = "optional"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_flag_with_default(
  flag : @ffi.Js,
  value : @ffi.Js,
) -> @ffi.Js = "withDefault"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_flag_with_alias(flag : @ffi.Js, alias_ : String) -> @ffi.Js = "withAlias"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_flag_with_description(
  flag : @ffi.Js,
  desc : String,
) -> @ffi.Js = "withDescription"

///|
#module("effect/cli/Argument")
extern "js" fn ffi_arg_string(name : String) -> @ffi.Js = "String"

///|
#module("effect/cli/Argument")
extern "js" fn ffi_arg_int(name : String) -> @ffi.Js = "Int"

///|
#module("effect/cli/Argument")
extern "js" fn ffi_arg_optional(arg : @ffi.Js) -> @ffi.Js = "optional"

///|
#module("effect/cli/Argument")
extern "js" fn ffi_arg_variadic(arg : @ffi.Js) -> @ffi.Js = "variadic"

///|
#module("effect/cli/Argument")
extern "js" fn ffi_arg_with_default(arg : @ffi.Js, value : @ffi.Js) -> @ffi.Js = "withDefault"

///|
#module("effect/cli/Argument")
extern "js" fn ffi_arg_with_description(
  arg : @ffi.Js,
  desc : String,
) -> @ffi.Js = "withDescription"

///|
#module("effect/cli/Command")
extern "js" fn ffi_cmd_make(
  name : String,
  config : @ffi.Js,
  handler : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "make"

///|
#module("effect/cli/Command")
extern "js" fn ffi_cmd_with_description(
  cmd : @ffi.Js,
  desc : String,
) -> @ffi.Js = "withDescription"

///|
#module("effect/cli/Command")
extern "js" fn ffi_cmd_with_subcommands(
  cmd : @ffi.Js,
  subs : FixedArray[@ffi.Js],
) -> @ffi.Js = "withSubcommands"

///|
#module("effect/cli/Command")
extern "js" fn ffi_cmd_run_with(
  cmd : @ffi.Js,
  config : @ffi.Js,
) -> (FixedArray[String]) -> @ffi.Js = "runWith"

///|
#module("effect/cli/CliConfig")
extern "js" fn ffi_cli_config_layer() -> @ffi.Js = "layer"

///|
extern "js" fn ffi_cli_config_obj(
  keys : FixedArray[String],
  params : FixedArray[@ffi.Js],
) -> @ffi.Js =
  #| (keys, params) => Object.fromEntries(keys.map((k, i) => [k, params[i]]))

///|
extern "js" fn ffi_cli_version_opts(version : String) -> @ffi.Js =
  #| (version) => ({ version })

///|
#module("effect/cli/Flag")
extern "js" fn ffi_typed_flag_choice(
  name : String,
  choices : FixedArray[@ffi.Js],
) -> @ffi.Js = "ChoiceWithValue"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_typed_flag_with_schema(
  flag : @ffi.Js,
  schema : @ffi.Js,
) -> @ffi.Js = "withSchema"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_typed_flag_with_metavar(
  flag : @ffi.Js,
  metavar : String,
) -> @ffi.Js = "withMetavar"

///|
#module("effect/cli/Argument")
extern "js" fn ffi_typed_arg_choice(
  name : String,
  choices : FixedArray[@ffi.Js],
) -> @ffi.Js = "ChoiceWithValue"

///|
#module("effect/cli/Argument")
extern "js" fn ffi_typed_arg_with_schema(
  arg : @ffi.Js,
  schema : @ffi.Js,
) -> @ffi.Js = "withSchema"

///|
#module("effect/cli/Argument")
extern "js" fn ffi_typed_arg_with_metavar(
  arg : @ffi.Js,
  metavar : String,
) -> @ffi.Js = "withMetavar"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_curated_flag_finite(name : String) -> @ffi.Js = "Finite"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_curated_flag_redacted(name : String) -> @ffi.Js = "Redacted"

///|
#module("effect/cli/Flag")
extern "js" fn ffi_curated_flag_key_value_pair(name : String) -> @ffi.Js = "KeyValuePair"

///|
#module("effect/cli/Argument")
extern "js" fn ffi_curated_arg_finite(name : String) -> @ffi.Js = "Finite"

///|
#module("effect/cli/Argument")
extern "js" fn ffi_curated_arg_redacted(name : String) -> @ffi.Js = "Redacted"

///|
extern "js" fn ffi_cli_entries(obj : @ffi.Js) -> FixedArray[@ffi.Js] =
  #| (obj) => (obj && typeof obj === "object") ? Object.entries(obj) : []

///|
extern "js" fn ffi_cli_config_defaults() -> @ffi.Js =
  #| () => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   return req("effect/cli/CliConfig").defaults;
  #| }

///|
extern "js" fn ffi_cmd_name(cmd : @ffi.Js) -> String =
  #| (c) => String(c.name ?? "")

///|
extern "js" fn ffi_cmd_str_field(cmd : @ffi.Js, key : String) -> @ffi.Js =
  #| (c, k) => typeof c[k] === "string" ? c[k] : undefined

///|
extern "js" fn ffi_global_flag_const(name : String) -> @ffi.Js =
  #| (name) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   return req("effect/cli/GlobalFlag")[name];
  #| }

///|
extern "js" fn ffi_flag_never() -> @ffi.Js =
  #| () => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   return req("effect/cli/Flag").Never;
  #| }

///|
extern "js" fn ffi_arg_never() -> @ffi.Js =
  #| () => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   return req("effect/cli/Argument").Never;
  #| }

///|
extern "js" fn ffi_command_subcommands_count(cmd : @ffi.Js) -> @ffi.Js =
  #| (cmd) => Array.isArray(cmd.subcommands) ? cmd.subcommands.reduce((n, g) => n + (Array.isArray(g.commands) ? g.commands.length : 0), 0) : 0

///|
extern "js" fn ffi_command_examples_count(cmd : @ffi.Js) -> @ffi.Js =
  #| (cmd) => Array.isArray(cmd.examples) ? cmd.examples.length : 0

///|
extern "js" fn ffi_command_annotations(cmd : @ffi.Js) -> @ffi.Js =
  #| (cmd) => cmd.annotations
