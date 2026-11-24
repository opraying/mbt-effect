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
  options : OpenAiClientOptionsHandle,
) -> @ffi.Js =
  #| (self_, options) => self_.createResponseStream(options)

///|
fn _gen_decode_err_ai_error(e : @ffi.Js) -> @ffi.Js {
  if @ffi.ffi_is_mbt_error(e) {
    e
  } else {
    @ffi.js(@Ai.AiError::from_raw(e.cast()))
  }
}

///|
extern "js" fn ffi_svc_open_ai_client_create_embedding(
  self_ : OpenAiClient,
  options : CreateEmbeddingRequest,
) -> @ffi.Js =
  #| (self_, options) => self_.createEmbedding(options)

///|
#module("@effect/ai-openai-compat/OpenAiClient")
extern "js" fn ffi_open_ai_client_make(
  options : OpenAiClientOptions,
) -> @ffi.Js = "make"

///|
#module("@effect/ai-openai-compat/OpenAiClient")
extern "js" fn ffi_open_ai_client_layer(
  options : OpenAiClientOptions,
) -> @ffi.Js = "layer"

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
#module("@effect/ai-openai-compat/OpenAiClient")
extern "js" fn ffi_open_ai_client_layer_config(options : @ffi.Js) -> @ffi.Js = "layerConfig"

///|
#module("@effect/ai-openai-compat/OpenAiConfig")
extern "js" fn ffi_open_ai_config_with_client_transform(
  self_ : @ffi.Js,
  transform : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "withClientTransform"

///|
#module("@effect/ai-openai-compat/OpenAiEmbeddingModel")
extern "js" fn ffi_open_ai_embedding_model_model(
  model : String,
  options : @ffi.Js,
) -> @ffi.Js = "model"

///|
#module("@effect/ai-openai-compat/OpenAiEmbeddingModel")
extern "js" fn ffi_open_ai_embedding_model_make(args_0 : @ffi.Js) -> @ffi.Js = "make"

///|
#module("@effect/ai-openai-compat/OpenAiEmbeddingModel")
extern "js" fn ffi_open_ai_embedding_model_layer(options : @ffi.Js) -> @ffi.Js = "layer"

///|
extern "js" fn ffi_opts_open_ai_embedding_model_overrides(
  model : @ffi.Js,
  encoding_format : @ffi.Js,
  dimensions : @ffi.Js,
  user : @ffi.Js,
) -> @ffi.Js =
  #| (model, encoding_format, dimensions, user) => {
  #|   const _o = {};
  #|   if (model !== undefined) _o["model"] = model;
  #|   if (encoding_format !== undefined) _o["encoding_format"] = encoding_format;
  #|   if (dimensions !== undefined) _o["dimensions"] = dimensions;
  #|   if (user !== undefined) _o["user"] = user;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("@effect/ai-openai-compat/OpenAiEmbeddingModel")
extern "js" fn ffi_open_ai_embedding_model_with_config_override(
  self_ : @ffi.Js,
  overrides : @ffi.Js,
) -> @ffi.Js = "withConfigOverride"

///|
extern "js" fn ffi_opts_open_ai_language_model_config(
  top_logprobs : @ffi.Js,
  temperature : @ffi.Js,
  top_p : @ffi.Js,
  user : @ffi.Js,
  safety_identifier : @ffi.Js,
  prompt_cache_key : @ffi.Js,
  service_tier : @ffi.Js,
  prompt_cache_retention : @ffi.Js,
  previous_response_id : @ffi.Js,
  reasoning : @ffi.Js,
  background : @ffi.Js,
  max_output_tokens : @ffi.Js,
  max_tool_calls : @ffi.Js,
  truncation : @ffi.Js,
  parallel_tool_calls : @ffi.Js,
  instructions : @ffi.Js,
  modalities : @ffi.Js,
  seed : @ffi.Js,
  file_id_prefixes : @ffi.Js,
  strict_json_schema : @ffi.Js,
) -> @ffi.Js =
  #| (top_logprobs, temperature, top_p, user, safety_identifier, prompt_cache_key, service_tier, prompt_cache_retention, previous_response_id, reasoning, background, max_output_tokens, max_tool_calls, truncation, parallel_tool_calls, instructions, modalities, seed, fileIdPrefixes, strictJsonSchema) => {
  #|   const _o = {};
  #|   if (top_logprobs !== undefined) _o["top_logprobs"] = top_logprobs;
  #|   if (temperature !== undefined) _o["temperature"] = temperature;
  #|   if (top_p !== undefined) _o["top_p"] = top_p;
  #|   if (user !== undefined) _o["user"] = user;
  #|   if (safety_identifier !== undefined) _o["safety_identifier"] = safety_identifier;
  #|   if (prompt_cache_key !== undefined) _o["prompt_cache_key"] = prompt_cache_key;
  #|   if (service_tier !== undefined) _o["service_tier"] = service_tier;
  #|   if (prompt_cache_retention !== undefined) _o["prompt_cache_retention"] = prompt_cache_retention;
  #|   if (previous_response_id !== undefined) _o["previous_response_id"] = previous_response_id;
  #|   if (reasoning !== undefined) _o["reasoning"] = reasoning;
  #|   if (background !== undefined) _o["background"] = background;
  #|   if (max_output_tokens !== undefined) _o["max_output_tokens"] = max_output_tokens;
  #|   if (max_tool_calls !== undefined) _o["max_tool_calls"] = max_tool_calls;
  #|   if (truncation !== undefined) _o["truncation"] = truncation;
  #|   if (parallel_tool_calls !== undefined) _o["parallel_tool_calls"] = parallel_tool_calls;
  #|   if (instructions !== undefined) _o["instructions"] = instructions;
  #|   if (modalities !== undefined) _o["modalities"] = modalities;
  #|   if (seed !== undefined) _o["seed"] = seed;
  #|   if (fileIdPrefixes !== undefined) _o["fileIdPrefixes"] = fileIdPrefixes;
  #|   if (strictJsonSchema !== undefined) _o["strictJsonSchema"] = strictJsonSchema;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("@effect/ai-openai-compat/OpenAiLanguageModel")
extern "js" fn ffi_open_ai_language_model_model(
  model : String,
  config : @ffi.Js,
) -> @ffi.Js = "model"

///|
#module("@effect/ai-openai-compat/OpenAiLanguageModel")
extern "js" fn ffi_open_ai_language_model_make(args_0 : @ffi.Js) -> @ffi.Js = "make"

///|
#module("@effect/ai-openai-compat/OpenAiLanguageModel")
extern "js" fn ffi_open_ai_language_model_layer(options : @ffi.Js) -> @ffi.Js = "layer"

///|
extern "js" fn ffi_opts_open_ai_language_model_overrides(
  top_logprobs : @ffi.Js,
  temperature : @ffi.Js,
  top_p : @ffi.Js,
  user : @ffi.Js,
  safety_identifier : @ffi.Js,
  prompt_cache_key : @ffi.Js,
  service_tier : @ffi.Js,
  prompt_cache_retention : @ffi.Js,
  previous_response_id : @ffi.Js,
  model : @ffi.Js,
  reasoning : @ffi.Js,
  background : @ffi.Js,
  max_output_tokens : @ffi.Js,
  max_tool_calls : @ffi.Js,
  truncation : @ffi.Js,
  parallel_tool_calls : @ffi.Js,
  instructions : @ffi.Js,
  modalities : @ffi.Js,
  seed : @ffi.Js,
  file_id_prefixes : @ffi.Js,
  strict_json_schema : @ffi.Js,
) -> @ffi.Js =
  #| (top_logprobs, temperature, top_p, user, safety_identifier, prompt_cache_key, service_tier, prompt_cache_retention, previous_response_id, model, reasoning, background, max_output_tokens, max_tool_calls, truncation, parallel_tool_calls, instructions, modalities, seed, fileIdPrefixes, strictJsonSchema) => {
  #|   const _o = {};
  #|   if (top_logprobs !== undefined) _o["top_logprobs"] = top_logprobs;
  #|   if (temperature !== undefined) _o["temperature"] = temperature;
  #|   if (top_p !== undefined) _o["top_p"] = top_p;
  #|   if (user !== undefined) _o["user"] = user;
  #|   if (safety_identifier !== undefined) _o["safety_identifier"] = safety_identifier;
  #|   if (prompt_cache_key !== undefined) _o["prompt_cache_key"] = prompt_cache_key;
  #|   if (service_tier !== undefined) _o["service_tier"] = service_tier;
  #|   if (prompt_cache_retention !== undefined) _o["prompt_cache_retention"] = prompt_cache_retention;
  #|   if (previous_response_id !== undefined) _o["previous_response_id"] = previous_response_id;
  #|   if (model !== undefined) _o["model"] = model;
  #|   if (reasoning !== undefined) _o["reasoning"] = reasoning;
  #|   if (background !== undefined) _o["background"] = background;
  #|   if (max_output_tokens !== undefined) _o["max_output_tokens"] = max_output_tokens;
  #|   if (max_tool_calls !== undefined) _o["max_tool_calls"] = max_tool_calls;
  #|   if (truncation !== undefined) _o["truncation"] = truncation;
  #|   if (parallel_tool_calls !== undefined) _o["parallel_tool_calls"] = parallel_tool_calls;
  #|   if (instructions !== undefined) _o["instructions"] = instructions;
  #|   if (modalities !== undefined) _o["modalities"] = modalities;
  #|   if (seed !== undefined) _o["seed"] = seed;
  #|   if (fileIdPrefixes !== undefined) _o["fileIdPrefixes"] = fileIdPrefixes;
  #|   if (strictJsonSchema !== undefined) _o["strictJsonSchema"] = strictJsonSchema;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("@effect/ai-openai-compat/OpenAiLanguageModel")
extern "js" fn ffi_open_ai_language_model_with_config_override(
  self_ : @ffi.Js,
  overrides : @ffi.Js,
) -> @ffi.Js = "withConfigOverride"

///|
#module("@effect/ai-openai-compat/OpenAiTelemetry")
extern "js" fn ffi_open_ai_telemetry_add_gen_ai_annotations(
  span : @ffi.Js,
  options : OpenAiTelemetryAttributeOptions,
) -> Unit = "addGenAIAnnotations"

///|
extern "js" fn ffi_get_create_embedding_response_model(
  self_ : CreateEmbeddingResponse,
) -> String =
  #| (self_) => self_.model

///|
extern "js" fn ffi_get_create_embedding_response_object(
  self_ : CreateEmbeddingResponse,
) -> @ffi.Js =
  #| (self_) => self_.object
