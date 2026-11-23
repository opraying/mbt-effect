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
