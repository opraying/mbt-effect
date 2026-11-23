// Generated FFI declarations by scripts/gen-effect.mjs for AiOpenaiCompat. Do not edit.

///|
extern "js" fn ffi_svc_open_ai_client_create_response(
  self_ : OpenAiClient,
  options : ChatCompletionRequest,
) -> @ffi.Js =
  #| (self_, options) => self_.createResponse(options)

///|
extern "js" fn ffi_svc_open_ai_client_create_response_stream(
  self_ : OpenAiClient,
  options : OpenAiClientCreateResponseStreamOptions,
) -> @ffi.Js =
  #| (self_, options) => self_.createResponseStream(options)

///|
extern "js" fn ffi_svc_open_ai_client_create_embedding(
  self_ : OpenAiClient,
  options : CreateEmbeddingRequest,
) -> @ffi.Js =
  #| (self_, options) => self_.createEmbedding(options)

///|
extern "js" fn ffi_open_ai_client_make_run(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/ai-openai-compat/OpenAiClient").then((m) => m.make(options))

///|
extern "js" fn ffi_open_ai_client_layer_load(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/ai-openai-compat/OpenAiClient").then((m) => m.layer(options))

///|
extern "js" fn ffi_opts_open_ai_client_options(
  api_key : @ffi.Js,
  api_url : @ffi.Js,
  organization_id : @ffi.Js,
  project_id : @ffi.Js,
) -> @ffi.Js =
  #| (apiKey, apiUrl, organizationId, projectId) => {
  #|   const _o = {};
  #|   if (apiKey !== undefined) _o["apiKey"] = apiKey;
  #|   if (apiUrl !== undefined) _o["apiUrl"] = apiUrl;
  #|   if (organizationId !== undefined) _o["organizationId"] = organizationId;
  #|   if (projectId !== undefined) _o["projectId"] = projectId;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_open_ai_client_layer_config_load(
  options : @ffi.Js,
) -> @ffi.Js =
  #| (options) => import("@effect/ai-openai-compat/OpenAiClient").then((m) => m.layerConfig(options))

///|
extern "js" fn ffi_open_ai_config_with_client_transform_run(
  self_ : @ffi.Js,
  transform : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js =
  #| (arg_self, transform) => import("@effect/ai-openai-compat/OpenAiConfig").then((m) => m.withClientTransform(arg_self, transform))

///|
extern "js" fn ffi_open_ai_embedding_model_model_load(
  model : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (model, options) => import("@effect/ai-openai-compat/OpenAiEmbeddingModel").then((m) => m.model(model, options))

///|
extern "js" fn ffi_open_ai_embedding_model_make_run(
  args_0 : @ffi.Js,
) -> @ffi.Js =
  #| (args_0) => import("@effect/ai-openai-compat/OpenAiEmbeddingModel").then((m) => m.make(args_0))

///|
extern "js" fn ffi_open_ai_embedding_model_layer_load(
  options : @ffi.Js,
) -> @ffi.Js =
  #| (options) => import("@effect/ai-openai-compat/OpenAiEmbeddingModel").then((m) => m.layer(options))

///|
extern "js" fn ffi_opts_open_ai_embedding_model_overrides(
  model : @ffi.Js,
  dimensions : @ffi.Js,
  user : @ffi.Js,
) -> @ffi.Js =
  #| (model, dimensions, user) => {
  #|   const _o = {};
  #|   if (model !== undefined) _o["model"] = model;
  #|   if (dimensions !== undefined) _o["dimensions"] = dimensions;
  #|   if (user !== undefined) _o["user"] = user;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_open_ai_embedding_model_with_config_override_run(
  self_ : @ffi.Js,
  overrides : @ffi.Js,
) -> @ffi.Js =
  #| (arg_self, overrides) => import("@effect/ai-openai-compat/OpenAiEmbeddingModel").then((m) => m.withConfigOverride(arg_self, overrides))

///|
extern "js" fn ffi_open_ai_language_model_model_load(
  model : @ffi.Js,
  config : @ffi.Js,
) -> @ffi.Js =
  #| (model, config) => import("@effect/ai-openai-compat/OpenAiLanguageModel").then((m) => m.model(model, config))

///|
extern "js" fn ffi_open_ai_language_model_make_run(args_0 : @ffi.Js) -> @ffi.Js =
  #| (args_0) => import("@effect/ai-openai-compat/OpenAiLanguageModel").then((m) => m.make(args_0))

///|
extern "js" fn ffi_open_ai_language_model_layer_load(
  options : @ffi.Js,
) -> @ffi.Js =
  #| (options) => import("@effect/ai-openai-compat/OpenAiLanguageModel").then((m) => m.layer(options))

///|
extern "js" fn ffi_open_ai_language_model_with_config_override_run(
  self_ : @ffi.Js,
  overrides : @ffi.Js,
) -> @ffi.Js =
  #| (arg_self, overrides) => import("@effect/ai-openai-compat/OpenAiLanguageModel").then((m) => m.withConfigOverride(arg_self, overrides))

///|
extern "js" fn ffi_open_ai_telemetry_add_gen_ai_annotations_run(
  span : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (span, options) => import("@effect/ai-openai-compat/OpenAiTelemetry").then((m) => m.addGenAIAnnotations(span, options))
