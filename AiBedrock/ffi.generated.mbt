// Generated FFI declarations by scripts/gen-effect.mjs for AiBedrock. Do not edit.

///|
extern "js" fn ffi_svc_amazon_bedrock_client_converse(
  self_ : @ffi.Js,
  request : @ffi.Js,
) -> @ffi.Js =
  #| (self_, request) => self_.converse(request)

///|
extern "js" fn ffi_svc_amazon_bedrock_client_converse_stream(
  self_ : @ffi.Js,
  request : @ffi.Js,
) -> @ffi.Js =
  #| (self_, request) => self_.converseStream(request)

///|
extern "js" fn ffi_amazon_bedrock_client_make_run(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/ai-amazon-bedrock/AmazonBedrockClient").then((m) => m.make(options))

///|
extern "js" fn ffi_amazon_bedrock_client_layer_load(
  options : @ffi.Js,
) -> @ffi.Js =
  #| (options) => import("@effect/ai-amazon-bedrock/AmazonBedrockClient").then((m) => m.layer(options))

///|
extern "js" fn ffi_amazon_bedrock_client_layer_config_load(
  options : @ffi.Js,
) -> @ffi.Js =
  #| (options) => import("@effect/ai-amazon-bedrock/AmazonBedrockClient").then((m) => m.layerConfig(options))

///|
extern "js" fn ffi_amazon_bedrock_config_with_client_transform_run(
  self_ : @ffi.Js,
  transform : @ffi.Js,
) -> @ffi.Js =
  #| (arg_self, transform) => import("@effect/ai-amazon-bedrock/AmazonBedrockConfig").then((m) => m.withClientTransform(arg_self, transform))

///|
extern "js" fn ffi_amazon_bedrock_language_model_model_load(
  model : @ffi.Js,
  config : @ffi.Js,
) -> @ffi.Js =
  #| (model, config) => import("@effect/ai-amazon-bedrock/AmazonBedrockLanguageModel").then((m) => m.model(model, config))

///|
extern "js" fn ffi_amazon_bedrock_language_model_make_run(
  args_0 : @ffi.Js,
) -> @ffi.Js =
  #| (args_0) => import("@effect/ai-amazon-bedrock/AmazonBedrockLanguageModel").then((m) => m.make(args_0))

///|
extern "js" fn ffi_amazon_bedrock_language_model_layer_load(
  options : @ffi.Js,
) -> @ffi.Js =
  #| (options) => import("@effect/ai-amazon-bedrock/AmazonBedrockLanguageModel").then((m) => m.layer(options))

///|
extern "js" fn ffi_amazon_bedrock_language_model_with_config_override_run(
  self_ : @ffi.Js,
  overrides : @ffi.Js,
) -> @ffi.Js =
  #| (arg_self, overrides) => import("@effect/ai-amazon-bedrock/AmazonBedrockLanguageModel").then((m) => m.withConfigOverride(arg_self, overrides))
