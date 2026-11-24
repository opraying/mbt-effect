// Generated FFI declarations by scripts/gen-effect.mjs for AiOpenai. Do not edit.

///|
#module("@effect/ai-openai/Generated")
extern "js" fn ffi_generated_make(
  http_client : @ffi.Js,
  options : @ffi.Js,
) -> OpenAiClient = "make"

///|
#module("@effect/ai-openai/Generated")
extern "js" fn ffi_generated_open_ai_client_error(
  tag : String,
  cause : @ffi.Js,
  response : @ffi.Js,
) -> OpenAiClientError = "OpenAiClientError"

///|
#module("@effect/ai-openai/OpenAiClient")
extern "js" fn ffi_open_ai_client_make(
  options : OpenAiClientOptions,
) -> @ffi.Js = "make"

///|
#module("@effect/ai-openai/OpenAiClient")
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
#module("@effect/ai-openai/OpenAiClient")
extern "js" fn ffi_open_ai_client_layer_config(options : @ffi.Js) -> @ffi.Js = "layerConfig"

///|
extern "js" fn ffi_opts_open_ai_socket_options(
  top_logprobs : @ffi.Js,
  temperature : @ffi.Js,
  top_p : @ffi.Js,
  user : @ffi.Js,
  safety_identifier : @ffi.Js,
  prompt_cache_key : @ffi.Js,
  prompt_cache_retention : @ffi.Js,
  service_tier : @ffi.Js,
  previous_response_id : @ffi.Js,
  model : @ffi.Js,
  background : @ffi.Js,
  max_output_tokens : @ffi.Js,
  max_tool_calls : @ffi.Js,
  truncation : @ffi.Js,
  include_ : @ffi.Js,
  store : @ffi.Js,
  instructions : @ffi.Js,
  conversation : @ffi.Js,
  modalities : @ffi.Js,
  seed : @ffi.Js,
) -> @ffi.Js =
  #| (top_logprobs, temperature, top_p, user, safety_identifier, prompt_cache_key, prompt_cache_retention, service_tier, previous_response_id, model, background, max_output_tokens, max_tool_calls, truncation, opt_include, store, instructions, conversation, modalities, seed) => {
  #|   const _o = {};
  #|   if (top_logprobs !== undefined) _o["top_logprobs"] = top_logprobs;
  #|   if (temperature !== undefined) _o["temperature"] = temperature;
  #|   if (top_p !== undefined) _o["top_p"] = top_p;
  #|   if (user !== undefined) _o["user"] = user;
  #|   if (safety_identifier !== undefined) _o["safety_identifier"] = safety_identifier;
  #|   if (prompt_cache_key !== undefined) _o["prompt_cache_key"] = prompt_cache_key;
  #|   if (prompt_cache_retention !== undefined) _o["prompt_cache_retention"] = prompt_cache_retention;
  #|   if (service_tier !== undefined) _o["service_tier"] = service_tier;
  #|   if (previous_response_id !== undefined) _o["previous_response_id"] = previous_response_id;
  #|   if (model !== undefined) _o["model"] = model;
  #|   if (background !== undefined) _o["background"] = background;
  #|   if (max_output_tokens !== undefined) _o["max_output_tokens"] = max_output_tokens;
  #|   if (max_tool_calls !== undefined) _o["max_tool_calls"] = max_tool_calls;
  #|   if (truncation !== undefined) _o["truncation"] = truncation;
  #|   if (opt_include !== undefined) _o["include"] = opt_include;
  #|   if (store !== undefined) _o["store"] = store;
  #|   if (instructions !== undefined) _o["instructions"] = instructions;
  #|   if (conversation !== undefined) _o["conversation"] = conversation;
  #|   if (modalities !== undefined) _o["modalities"] = modalities;
  #|   if (seed !== undefined) _o["seed"] = seed;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_svc_open_ai_socket_create_response_stream(
  self_ : OpenAiSocket,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.createResponseStream(options)

///|
#module("@effect/ai-openai/OpenAiClient")
extern "js" fn ffi_open_ai_client_with_web_socket_mode(
  effect : @ffi.Js,
) -> @ffi.Js = "withWebSocketMode"

///|
extern "js" fn ffi_open_ai_client_layer_web_socket_mode() -> @ffi.Js =
  #| () => import("@effect/ai-openai/OpenAiClient").then((m) => m.layerWebSocketMode)

///|
extern "js" fn ffi_svc_open_ai_client_generated_list_assistants(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.listAssistants(options)

///|
fn _gen_try_decode_union_479fff17(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "HttpClientError"
    | "TransportError"
    | "StatusCodeError"
    | "DecodeError"
    | "EncodeError"
    | "InvalidUrlError"
    | "EmptyBodyError" => {
      let _e : Error = @Http.HttpClientError::from_raw(_raw)
      Some(_e)
    }
    "SchemaError" => {
      let _e : Error = @Schema.SchemaError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_svc_open_ai_client_generated_create_assistant(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.createAssistant(options)

///|
extern "js" fn ffi_opts_open_ai_client_generated_options(
  config : @ffi.Js,
) -> @ffi.Js =
  #| (config) => {
  #|   const _o = {};
  #|   if (config !== undefined) _o["config"] = config;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_svc_open_ai_client_generated_get_assistant(
  self_ : OpenAiClientGenerated,
  assistant_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, assistantId, options) => self_.getAssistant(assistantId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_modify_assistant(
  self_ : OpenAiClientGenerated,
  assistant_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, assistantId, options) => self_.modifyAssistant(assistantId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_delete_assistant(
  self_ : OpenAiClientGenerated,
  assistant_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, assistantId, options) => self_.deleteAssistant(assistantId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_create_speech(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.createSpeech(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_create_speech_sse(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.createSpeechSse(options)

///|
fn _gen_try_decode_union_479fff17_js(e : @ffi.Js) -> @ffi.Js {
  if @ffi.ffi_is_mbt_error(e) {
    e
  } else {
    @ffi.js(
      @Effect.raw_error_or_upstream(e.cast(), _gen_try_decode_union_479fff17),
    )
  }
}

///|
extern "js" fn ffi_svc_open_ai_client_generated_create_speech_stream(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.createSpeechStream(options)

///|
fn _gen_decode_err_http_client_error(e : @ffi.Js) -> @ffi.Js {
  if @ffi.ffi_is_mbt_error(e) {
    e
  } else {
    @ffi.js(@Http.HttpClientError::from_raw(e.cast()))
  }
}

///|
extern "js" fn ffi_svc_open_ai_client_generated_create_transcription(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.createTranscription(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_create_transcription_sse(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.createTranscriptionSse(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_create_translation(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.createTranslation(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_list_voice_consents(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.listVoiceConsents(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_create_voice_consent(
  self_ : OpenAiClientGenerated,
  options : OpenAiClientGeneratedOptionsHandle,
) -> @ffi.Js =
  #| (self_, options) => self_.createVoiceConsent(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_get_voice_consent(
  self_ : OpenAiClientGenerated,
  consent_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, consentId, options) => self_.getVoiceConsent(consentId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_update_voice_consent(
  self_ : OpenAiClientGenerated,
  consent_id : String,
  options : OpenAiClientGeneratedOptions,
) -> @ffi.Js =
  #| (self_, consentId, options) => self_.updateVoiceConsent(consentId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_delete_voice_consent(
  self_ : OpenAiClientGenerated,
  consent_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, consentId, options) => self_.deleteVoiceConsent(consentId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_create_voice(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.createVoice(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_list_batches(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.listBatches(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_create_batch(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.createBatch(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_retrieve_batch(
  self_ : OpenAiClientGenerated,
  batch_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, batchId, options) => self_.retrieveBatch(batchId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_cancel_batch(
  self_ : OpenAiClientGenerated,
  batch_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, batchId, options) => self_.cancelBatch(batchId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_list_chat_completions(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.listChatCompletions(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_create_chat_completion(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.createChatCompletion(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_create_chat_completion_sse(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.createChatCompletionSse(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_get_chat_completion(
  self_ : OpenAiClientGenerated,
  completion_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, completionId, options) => self_.getChatCompletion(completionId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_update_chat_completion(
  self_ : OpenAiClientGenerated,
  completion_id : String,
  options : OpenAiClientGeneratedOptions,
) -> @ffi.Js =
  #| (self_, completionId, options) => self_.updateChatCompletion(completionId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_delete_chat_completion(
  self_ : OpenAiClientGenerated,
  completion_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, completionId, options) => self_.deleteChatCompletion(completionId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_get_chat_completion_messages(
  self_ : OpenAiClientGenerated,
  completion_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, completionId, options) => self_.getChatCompletionMessages(completionId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_create_completion(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.createCompletion(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_list_containers(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.ListContainers(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_create_container(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.CreateContainer(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_retrieve_container(
  self_ : OpenAiClientGenerated,
  container_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, containerId, options) => self_.RetrieveContainer(containerId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_delete_container(
  self_ : OpenAiClientGenerated,
  container_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, containerId, options) => self_.DeleteContainer(containerId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_list_container_files(
  self_ : OpenAiClientGenerated,
  container_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, containerId, options) => self_.ListContainerFiles(containerId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_create_container_file(
  self_ : OpenAiClientGenerated,
  container_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, containerId, options) => self_.CreateContainerFile(containerId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_retrieve_container_file(
  self_ : OpenAiClientGenerated,
  container_id : String,
  file_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, containerId, fileId, options) => self_.RetrieveContainerFile(containerId, fileId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_delete_container_file(
  self_ : OpenAiClientGenerated,
  container_id : String,
  file_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, containerId, fileId, options) => self_.DeleteContainerFile(containerId, fileId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_retrieve_container_file_content(
  self_ : OpenAiClientGenerated,
  container_id : String,
  file_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, containerId, fileId, options) => self_.RetrieveContainerFileContent(containerId, fileId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_retrieve_container_file_content_stream(
  self_ : OpenAiClientGenerated,
  container_id : String,
  file_id : String,
) -> @ffi.Js =
  #| (self_, containerId, fileId) => self_.RetrieveContainerFileContentStream(containerId, fileId)

///|
extern "js" fn ffi_svc_open_ai_client_generated_list_conversation_items(
  self_ : OpenAiClientGenerated,
  conversation_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, conversationId, options) => self_.listConversationItems(conversationId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_create_conversation_items(
  self_ : OpenAiClientGenerated,
  conversation_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, conversationId, options) => self_.createConversationItems(conversationId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_get_conversation_item(
  self_ : OpenAiClientGenerated,
  conversation_id : String,
  item_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, conversationId, itemId, options) => self_.getConversationItem(conversationId, itemId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_delete_conversation_item(
  self_ : OpenAiClientGenerated,
  conversation_id : String,
  item_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, conversationId, itemId, options) => self_.deleteConversationItem(conversationId, itemId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_create_embedding(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.createEmbedding(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_list_evals(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.listEvals(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_create_eval(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.createEval(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_get_eval(
  self_ : OpenAiClientGenerated,
  eval_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, evalId, options) => self_.getEval(evalId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_update_eval(
  self_ : OpenAiClientGenerated,
  eval_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, evalId, options) => self_.updateEval(evalId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_delete_eval(
  self_ : OpenAiClientGenerated,
  eval_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, evalId, options) => self_.deleteEval(evalId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_get_eval_runs(
  self_ : OpenAiClientGenerated,
  eval_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, evalId, options) => self_.getEvalRuns(evalId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_create_eval_run(
  self_ : OpenAiClientGenerated,
  eval_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, evalId, options) => self_.createEvalRun(evalId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_get_eval_run(
  self_ : OpenAiClientGenerated,
  eval_id : String,
  run_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, evalId, runId, options) => self_.getEvalRun(evalId, runId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_delete_eval_run(
  self_ : OpenAiClientGenerated,
  eval_id : String,
  run_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, evalId, runId, options) => self_.deleteEvalRun(evalId, runId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_cancel_eval_run(
  self_ : OpenAiClientGenerated,
  eval_id : String,
  run_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, evalId, runId, options) => self_.cancelEvalRun(evalId, runId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_get_eval_run_output_items(
  self_ : OpenAiClientGenerated,
  eval_id : String,
  run_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, evalId, runId, options) => self_.getEvalRunOutputItems(evalId, runId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_get_eval_run_output_item(
  self_ : OpenAiClientGenerated,
  eval_id : String,
  run_id : String,
  output_item_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, evalId, runId, outputItemId, options) => self_.getEvalRunOutputItem(evalId, runId, outputItemId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_list_files(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.listFiles(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_create_file(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.createFile(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_retrieve_file(
  self_ : OpenAiClientGenerated,
  file_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, fileId, options) => self_.retrieveFile(fileId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_delete_file(
  self_ : OpenAiClientGenerated,
  file_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, fileId, options) => self_.deleteFile(fileId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_download_file(
  self_ : OpenAiClientGenerated,
  file_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, fileId, options) => self_.downloadFile(fileId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_download_file_stream(
  self_ : OpenAiClientGenerated,
  file_id : String,
) -> @ffi.Js =
  #| (self_, fileId) => self_.downloadFileStream(fileId)

///|
extern "js" fn ffi_svc_open_ai_client_generated_run_grader(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.runGrader(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_validate_grader(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.validateGrader(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_list_fine_tuning_checkpoint_permissions(
  self_ : OpenAiClientGenerated,
  fine_tuned_model_checkpoint : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, fineTunedModelCheckpoint, options) => self_.listFineTuningCheckpointPermissions(fineTunedModelCheckpoint, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_create_fine_tuning_checkpoint_permission(
  self_ : OpenAiClientGenerated,
  fine_tuned_model_checkpoint : String,
  options : OpenAiClientGeneratedOptions,
) -> @ffi.Js =
  #| (self_, fineTunedModelCheckpoint, options) => self_.createFineTuningCheckpointPermission(fineTunedModelCheckpoint, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_delete_fine_tuning_checkpoint_permission(
  self_ : OpenAiClientGenerated,
  fine_tuned_model_checkpoint : String,
  permission_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, fineTunedModelCheckpoint, permissionId, options) => self_.deleteFineTuningCheckpointPermission(fineTunedModelCheckpoint, permissionId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_list_paginated_fine_tuning_jobs(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.listPaginatedFineTuningJobs(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_create_fine_tuning_job(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.createFineTuningJob(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_retrieve_fine_tuning_job(
  self_ : OpenAiClientGenerated,
  fine_tuning_job_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, fineTuningJobId, options) => self_.retrieveFineTuningJob(fineTuningJobId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_cancel_fine_tuning_job(
  self_ : OpenAiClientGenerated,
  fine_tuning_job_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, fineTuningJobId, options) => self_.cancelFineTuningJob(fineTuningJobId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_list_fine_tuning_job_checkpoints(
  self_ : OpenAiClientGenerated,
  fine_tuning_job_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, fineTuningJobId, options) => self_.listFineTuningJobCheckpoints(fineTuningJobId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_list_fine_tuning_events(
  self_ : OpenAiClientGenerated,
  fine_tuning_job_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, fineTuningJobId, options) => self_.listFineTuningEvents(fineTuningJobId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_pause_fine_tuning_job(
  self_ : OpenAiClientGenerated,
  fine_tuning_job_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, fineTuningJobId, options) => self_.pauseFineTuningJob(fineTuningJobId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_resume_fine_tuning_job(
  self_ : OpenAiClientGenerated,
  fine_tuning_job_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, fineTuningJobId, options) => self_.resumeFineTuningJob(fineTuningJobId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_create_image_edit(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.createImageEdit(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_create_image_edit_sse(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.createImageEditSse(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_create_image(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.createImage(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_create_image_sse(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.createImageSse(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_create_image_variation(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.createImageVariation(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_create_live(
  self_ : OpenAiClientGenerated,
  options : OpenAiClientGeneratedOptions,
) -> @ffi.Js =
  #| (self_, options) => self_.createLive(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_accept_live_session(
  self_ : OpenAiClientGenerated,
  session_id : String,
  options : OpenAiClientGeneratedOptions,
) -> @ffi.Js =
  #| (self_, sessionId, options) => self_.acceptLiveSession(sessionId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_fork_live_session(
  self_ : OpenAiClientGenerated,
  session_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, sessionId, options) => self_.forkLiveSession(sessionId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_hangup_live_session(
  self_ : OpenAiClientGenerated,
  session_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, sessionId, options) => self_.hangupLiveSession(sessionId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_refer_live_session(
  self_ : OpenAiClientGenerated,
  session_id : String,
  options : OpenAiClientGeneratedOptions,
) -> @ffi.Js =
  #| (self_, sessionId, options) => self_.referLiveSession(sessionId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_reject_live_session(
  self_ : OpenAiClientGenerated,
  session_id : String,
  options : OpenAiClientGeneratedOptions,
) -> @ffi.Js =
  #| (self_, sessionId, options) => self_.rejectLiveSession(sessionId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_list_models(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.listModels(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_retrieve_model(
  self_ : OpenAiClientGenerated,
  model : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, model, options) => self_.retrieveModel(model, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_delete_model(
  self_ : OpenAiClientGenerated,
  model : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, model, options) => self_.deleteModel(model, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_create_moderation(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.createModeration(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_admin_api_keys_list(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.adminApiKeysList(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_admin_api_keys_create(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.adminApiKeysCreate(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_admin_api_keys_get(
  self_ : OpenAiClientGenerated,
  key_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, keyId, options) => self_.adminApiKeysGet(keyId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_admin_api_keys_delete(
  self_ : OpenAiClientGenerated,
  key_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, keyId, options) => self_.adminApiKeysDelete(keyId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_list_audit_logs(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.listAuditLogs(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_list_organization_certificates(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.listOrganizationCertificates(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_upload_certificate(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.uploadCertificate(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_activate_organization_certificates(
  self_ : OpenAiClientGenerated,
  options : OpenAiClientGeneratedOptions,
) -> @ffi.Js =
  #| (self_, options) => self_.activateOrganizationCertificates(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_deactivate_organization_certificates(
  self_ : OpenAiClientGenerated,
  options : OpenAiClientGeneratedOptions,
) -> @ffi.Js =
  #| (self_, options) => self_.deactivateOrganizationCertificates(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_get_certificate(
  self_ : OpenAiClientGenerated,
  certificate_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, certificateId, options) => self_.getCertificate(certificateId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_modify_certificate(
  self_ : OpenAiClientGenerated,
  certificate_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, certificateId, options) => self_.modifyCertificate(certificateId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_delete_certificate(
  self_ : OpenAiClientGenerated,
  certificate_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, certificateId, options) => self_.deleteCertificate(certificateId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_usage_costs(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.usageCosts(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_retrieve_organization_data_retention(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.retrieveOrganizationDataRetention(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_update_organization_data_retention(
  self_ : OpenAiClientGenerated,
  options : OpenAiClientGeneratedOptions,
) -> @ffi.Js =
  #| (self_, options) => self_.updateOrganizationDataRetention(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_list_groups(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.listGroups(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_create_group(
  self_ : OpenAiClientGenerated,
  options : OpenAiClientGeneratedOptions,
) -> @ffi.Js =
  #| (self_, options) => self_.createGroup(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_retrieve_group(
  self_ : OpenAiClientGenerated,
  group_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, groupId, options) => self_.retrieveGroup(groupId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_update_group(
  self_ : OpenAiClientGenerated,
  group_id : String,
  options : OpenAiClientGeneratedOptions,
) -> @ffi.Js =
  #| (self_, groupId, options) => self_.updateGroup(groupId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_delete_group(
  self_ : OpenAiClientGenerated,
  group_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, groupId, options) => self_.deleteGroup(groupId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_list_group_role_assignments(
  self_ : OpenAiClientGenerated,
  group_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, groupId, options) => self_.listGroupRoleAssignments(groupId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_assign_group_role(
  self_ : OpenAiClientGenerated,
  group_id : String,
  options : OpenAiClientGeneratedOptions,
) -> @ffi.Js =
  #| (self_, groupId, options) => self_.assignGroupRole(groupId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_retrieve_group_role(
  self_ : OpenAiClientGenerated,
  group_id : String,
  role_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, groupId, roleId, options) => self_.retrieveGroupRole(groupId, roleId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_unassign_group_role(
  self_ : OpenAiClientGenerated,
  group_id : String,
  role_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, groupId, roleId, options) => self_.unassignGroupRole(groupId, roleId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_list_group_users(
  self_ : OpenAiClientGenerated,
  group_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, groupId, options) => self_.listGroupUsers(groupId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_add_group_user(
  self_ : OpenAiClientGenerated,
  group_id : String,
  options : OpenAiClientGeneratedOptions,
) -> @ffi.Js =
  #| (self_, groupId, options) => self_.addGroupUser(groupId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_retrieve_group_user(
  self_ : OpenAiClientGenerated,
  group_id : String,
  user_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, groupId, userId, options) => self_.retrieveGroupUser(groupId, userId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_remove_group_user(
  self_ : OpenAiClientGenerated,
  group_id : String,
  user_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, groupId, userId, options) => self_.removeGroupUser(groupId, userId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_list_invites(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.listInvites(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_invite_user(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.inviteUser(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_retrieve_invite(
  self_ : OpenAiClientGenerated,
  invite_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, inviteId, options) => self_.retrieveInvite(inviteId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_delete_invite(
  self_ : OpenAiClientGenerated,
  invite_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, inviteId, options) => self_.deleteInvite(inviteId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_list_projects(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.listProjects(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_create_project(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.createProject(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_retrieve_project(
  self_ : OpenAiClientGenerated,
  project_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, projectId, options) => self_.retrieveProject(projectId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_modify_project(
  self_ : OpenAiClientGenerated,
  project_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, projectId, options) => self_.modifyProject(projectId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_list_project_api_keys(
  self_ : OpenAiClientGenerated,
  project_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, projectId, options) => self_.listProjectApiKeys(projectId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_retrieve_project_api_key(
  self_ : OpenAiClientGenerated,
  project_id : String,
  api_key_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, projectId, apiKeyId, options) => self_.retrieveProjectApiKey(projectId, apiKeyId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_delete_project_api_key(
  self_ : OpenAiClientGenerated,
  project_id : String,
  api_key_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, projectId, apiKeyId, options) => self_.deleteProjectApiKey(projectId, apiKeyId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_archive_project(
  self_ : OpenAiClientGenerated,
  project_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, projectId, options) => self_.archiveProject(projectId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_list_project_certificates(
  self_ : OpenAiClientGenerated,
  project_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, projectId, options) => self_.listProjectCertificates(projectId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_activate_project_certificates(
  self_ : OpenAiClientGenerated,
  project_id : String,
  options : OpenAiClientGeneratedOptions,
) -> @ffi.Js =
  #| (self_, projectId, options) => self_.activateProjectCertificates(projectId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_deactivate_project_certificates(
  self_ : OpenAiClientGenerated,
  project_id : String,
  options : OpenAiClientGeneratedOptions,
) -> @ffi.Js =
  #| (self_, projectId, options) => self_.deactivateProjectCertificates(projectId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_retrieve_project_data_retention(
  self_ : OpenAiClientGenerated,
  project_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, projectId, options) => self_.retrieveProjectDataRetention(projectId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_update_project_data_retention(
  self_ : OpenAiClientGenerated,
  project_id : String,
  options : OpenAiClientGeneratedOptions,
) -> @ffi.Js =
  #| (self_, projectId, options) => self_.updateProjectDataRetention(projectId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_list_project_groups(
  self_ : OpenAiClientGenerated,
  project_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, projectId, options) => self_.listProjectGroups(projectId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_add_project_group(
  self_ : OpenAiClientGenerated,
  project_id : String,
  options : OpenAiClientGeneratedOptions,
) -> @ffi.Js =
  #| (self_, projectId, options) => self_.addProjectGroup(projectId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_retrieve_project_group(
  self_ : OpenAiClientGenerated,
  project_id : String,
  group_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, projectId, groupId, options) => self_.retrieveProjectGroup(projectId, groupId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_remove_project_group(
  self_ : OpenAiClientGenerated,
  project_id : String,
  group_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, projectId, groupId, options) => self_.removeProjectGroup(projectId, groupId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_retrieve_project_hosted_tool_permissions(
  self_ : OpenAiClientGenerated,
  project_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, projectId, options) => self_.retrieveProjectHostedToolPermissions(projectId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_update_project_hosted_tool_permissions(
  self_ : OpenAiClientGenerated,
  project_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, projectId, options) => self_.updateProjectHostedToolPermissions(projectId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_retrieve_project_model_permissions(
  self_ : OpenAiClientGenerated,
  project_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, projectId, options) => self_.retrieveProjectModelPermissions(projectId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_update_project_model_permissions(
  self_ : OpenAiClientGenerated,
  project_id : String,
  options : OpenAiClientGeneratedOptions,
) -> @ffi.Js =
  #| (self_, projectId, options) => self_.updateProjectModelPermissions(projectId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_delete_project_model_permissions(
  self_ : OpenAiClientGenerated,
  project_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, projectId, options) => self_.deleteProjectModelPermissions(projectId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_list_project_rate_limits(
  self_ : OpenAiClientGenerated,
  project_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, projectId, options) => self_.listProjectRateLimits(projectId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_update_project_rate_limits(
  self_ : OpenAiClientGenerated,
  project_id : String,
  rate_limit_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, projectId, rateLimitId, options) => self_.updateProjectRateLimits(projectId, rateLimitId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_list_project_service_accounts(
  self_ : OpenAiClientGenerated,
  project_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, projectId, options) => self_.listProjectServiceAccounts(projectId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_create_project_service_account(
  self_ : OpenAiClientGenerated,
  project_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, projectId, options) => self_.createProjectServiceAccount(projectId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_retrieve_project_service_account(
  self_ : OpenAiClientGenerated,
  project_id : String,
  service_account_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, projectId, serviceAccountId, options) => self_.retrieveProjectServiceAccount(projectId, serviceAccountId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_update_project_service_account(
  self_ : OpenAiClientGenerated,
  project_id : String,
  service_account_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, projectId, serviceAccountId, options) => self_.updateProjectServiceAccount(projectId, serviceAccountId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_delete_project_service_account(
  self_ : OpenAiClientGenerated,
  project_id : String,
  service_account_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, projectId, serviceAccountId, options) => self_.deleteProjectServiceAccount(projectId, serviceAccountId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_list_project_spend_alerts(
  self_ : OpenAiClientGenerated,
  project_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, projectId, options) => self_.listProjectSpendAlerts(projectId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_create_project_spend_alert(
  self_ : OpenAiClientGenerated,
  project_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, projectId, options) => self_.createProjectSpendAlert(projectId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_retrieve_project_spend_alert(
  self_ : OpenAiClientGenerated,
  project_id : String,
  alert_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, projectId, alertId, options) => self_.retrieveProjectSpendAlert(projectId, alertId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_update_project_spend_alert(
  self_ : OpenAiClientGenerated,
  project_id : String,
  alert_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, projectId, alertId, options) => self_.updateProjectSpendAlert(projectId, alertId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_delete_project_spend_alert(
  self_ : OpenAiClientGenerated,
  project_id : String,
  alert_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, projectId, alertId, options) => self_.deleteProjectSpendAlert(projectId, alertId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_list_project_users(
  self_ : OpenAiClientGenerated,
  project_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, projectId, options) => self_.listProjectUsers(projectId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_create_project_user(
  self_ : OpenAiClientGenerated,
  project_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, projectId, options) => self_.createProjectUser(projectId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_retrieve_project_user(
  self_ : OpenAiClientGenerated,
  project_id : String,
  user_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, projectId, userId, options) => self_.retrieveProjectUser(projectId, userId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_modify_project_user(
  self_ : OpenAiClientGenerated,
  project_id : String,
  user_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, projectId, userId, options) => self_.modifyProjectUser(projectId, userId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_delete_project_user(
  self_ : OpenAiClientGenerated,
  project_id : String,
  user_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, projectId, userId, options) => self_.deleteProjectUser(projectId, userId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_list_roles(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.listRoles(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_create_role(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.createRole(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_retrieve_role(
  self_ : OpenAiClientGenerated,
  role_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, roleId, options) => self_.retrieveRole(roleId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_update_role(
  self_ : OpenAiClientGenerated,
  role_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, roleId, options) => self_.updateRole(roleId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_delete_role(
  self_ : OpenAiClientGenerated,
  role_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, roleId, options) => self_.deleteRole(roleId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_list_organization_spend_alerts(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.listOrganizationSpendAlerts(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_create_organization_spend_alert(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.createOrganizationSpendAlert(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_retrieve_organization_spend_alert(
  self_ : OpenAiClientGenerated,
  alert_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, alertId, options) => self_.retrieveOrganizationSpendAlert(alertId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_update_organization_spend_alert(
  self_ : OpenAiClientGenerated,
  alert_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, alertId, options) => self_.updateOrganizationSpendAlert(alertId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_delete_organization_spend_alert(
  self_ : OpenAiClientGenerated,
  alert_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, alertId, options) => self_.deleteOrganizationSpendAlert(alertId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_usage_audio_speeches(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.usageAudioSpeeches(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_usage_audio_transcriptions(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.usageAudioTranscriptions(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_usage_code_interpreter_sessions(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.usageCodeInterpreterSessions(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_usage_completions(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.usageCompletions(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_usage_embeddings(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.usageEmbeddings(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_usage_file_search_calls(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.usageFileSearchCalls(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_usage_images(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.usageImages(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_usage_moderations(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.usageModerations(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_usage_vector_stores(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.usageVectorStores(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_usage_web_search_calls(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.usageWebSearchCalls(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_list_users(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.listUsers(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_retrieve_user(
  self_ : OpenAiClientGenerated,
  user_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, userId, options) => self_.retrieveUser(userId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_modify_user(
  self_ : OpenAiClientGenerated,
  user_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, userId, options) => self_.modifyUser(userId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_delete_user(
  self_ : OpenAiClientGenerated,
  user_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, userId, options) => self_.deleteUser(userId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_list_user_role_assignments(
  self_ : OpenAiClientGenerated,
  user_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, userId, options) => self_.listUserRoleAssignments(userId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_assign_user_role(
  self_ : OpenAiClientGenerated,
  user_id : String,
  options : OpenAiClientGeneratedOptions,
) -> @ffi.Js =
  #| (self_, userId, options) => self_.assignUserRole(userId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_retrieve_user_role(
  self_ : OpenAiClientGenerated,
  user_id : String,
  role_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, userId, roleId, options) => self_.retrieveUserRole(userId, roleId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_unassign_user_role(
  self_ : OpenAiClientGenerated,
  user_id : String,
  role_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, userId, roleId, options) => self_.unassignUserRole(userId, roleId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_list_project_group_role_assignments(
  self_ : OpenAiClientGenerated,
  project_id : String,
  group_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, projectId, groupId, options) => self_.listProjectGroupRoleAssignments(projectId, groupId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_assign_project_group_role(
  self_ : OpenAiClientGenerated,
  project_id : String,
  group_id : String,
  options : OpenAiClientGeneratedOptions,
) -> @ffi.Js =
  #| (self_, projectId, groupId, options) => self_.assignProjectGroupRole(projectId, groupId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_retrieve_project_group_role(
  self_ : OpenAiClientGenerated,
  project_id : String,
  group_id : String,
  role_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, projectId, groupId, roleId, options) => self_.retrieveProjectGroupRole(projectId, groupId, roleId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_unassign_project_group_role(
  self_ : OpenAiClientGenerated,
  project_id : String,
  group_id : String,
  role_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, projectId, groupId, roleId, options) => self_.unassignProjectGroupRole(projectId, groupId, roleId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_list_project_roles(
  self_ : OpenAiClientGenerated,
  project_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, projectId, options) => self_.listProjectRoles(projectId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_create_project_role(
  self_ : OpenAiClientGenerated,
  project_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, projectId, options) => self_.createProjectRole(projectId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_retrieve_project_role(
  self_ : OpenAiClientGenerated,
  project_id : String,
  role_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, projectId, roleId, options) => self_.retrieveProjectRole(projectId, roleId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_update_project_role(
  self_ : OpenAiClientGenerated,
  project_id : String,
  role_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, projectId, roleId, options) => self_.updateProjectRole(projectId, roleId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_delete_project_role(
  self_ : OpenAiClientGenerated,
  project_id : String,
  role_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, projectId, roleId, options) => self_.deleteProjectRole(projectId, roleId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_list_project_user_role_assignments(
  self_ : OpenAiClientGenerated,
  project_id : String,
  user_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, projectId, userId, options) => self_.listProjectUserRoleAssignments(projectId, userId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_assign_project_user_role(
  self_ : OpenAiClientGenerated,
  project_id : String,
  user_id : String,
  options : OpenAiClientGeneratedOptions,
) -> @ffi.Js =
  #| (self_, projectId, userId, options) => self_.assignProjectUserRole(projectId, userId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_retrieve_project_user_role(
  self_ : OpenAiClientGenerated,
  project_id : String,
  user_id : String,
  role_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, projectId, userId, roleId, options) => self_.retrieveProjectUserRole(projectId, userId, roleId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_unassign_project_user_role(
  self_ : OpenAiClientGenerated,
  project_id : String,
  user_id : String,
  role_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, projectId, userId, roleId, options) => self_.unassignProjectUserRole(projectId, userId, roleId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_create_realtime_call(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.createRealtimeCall(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_accept_realtime_call(
  self_ : OpenAiClientGenerated,
  call_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, callId, options) => self_.acceptRealtimeCall(callId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_hangup_realtime_call(
  self_ : OpenAiClientGenerated,
  call_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, callId, options) => self_.hangupRealtimeCall(callId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_refer_realtime_call(
  self_ : OpenAiClientGenerated,
  call_id : String,
  options : OpenAiClientGeneratedOptions,
) -> @ffi.Js =
  #| (self_, callId, options) => self_.referRealtimeCall(callId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_reject_realtime_call(
  self_ : OpenAiClientGenerated,
  call_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, callId, options) => self_.rejectRealtimeCall(callId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_create_realtime_client_secret(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.createRealtimeClientSecret(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_create_realtime_session(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.createRealtimeSession(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_create_realtime_transcription_session(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.createRealtimeTranscriptionSession(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_create_realtime_translation_client_secret(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.createRealtimeTranslationClientSecret(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_create_response(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.createResponse(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_create_response_sse(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.createResponseSse(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_get_response(
  self_ : OpenAiClientGenerated,
  response_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, responseId, options) => self_.getResponse(responseId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_delete_response(
  self_ : OpenAiClientGenerated,
  response_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, responseId, options) => self_.deleteResponse(responseId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_cancel_response(
  self_ : OpenAiClientGenerated,
  response_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, responseId, options) => self_.cancelResponse(responseId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_list_input_items(
  self_ : OpenAiClientGenerated,
  response_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, responseId, options) => self_.listInputItems(responseId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_create_thread(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.createThread(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_create_thread_and_run(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.createThreadAndRun(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_create_thread_and_run_sse(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.createThreadAndRunSse(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_get_thread(
  self_ : OpenAiClientGenerated,
  thread_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, threadId, options) => self_.getThread(threadId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_modify_thread(
  self_ : OpenAiClientGenerated,
  thread_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, threadId, options) => self_.modifyThread(threadId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_delete_thread(
  self_ : OpenAiClientGenerated,
  thread_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, threadId, options) => self_.deleteThread(threadId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_list_messages(
  self_ : OpenAiClientGenerated,
  thread_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, threadId, options) => self_.listMessages(threadId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_create_message(
  self_ : OpenAiClientGenerated,
  thread_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, threadId, options) => self_.createMessage(threadId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_get_message(
  self_ : OpenAiClientGenerated,
  thread_id : String,
  message_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, threadId, messageId, options) => self_.getMessage(threadId, messageId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_modify_message(
  self_ : OpenAiClientGenerated,
  thread_id : String,
  message_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, threadId, messageId, options) => self_.modifyMessage(threadId, messageId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_delete_message(
  self_ : OpenAiClientGenerated,
  thread_id : String,
  message_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, threadId, messageId, options) => self_.deleteMessage(threadId, messageId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_list_runs(
  self_ : OpenAiClientGenerated,
  thread_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, threadId, options) => self_.listRuns(threadId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_create_run(
  self_ : OpenAiClientGenerated,
  thread_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, threadId, options) => self_.createRun(threadId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_create_run_sse(
  self_ : OpenAiClientGenerated,
  thread_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, threadId, options) => self_.createRunSse(threadId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_get_run(
  self_ : OpenAiClientGenerated,
  thread_id : String,
  run_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, threadId, runId, options) => self_.getRun(threadId, runId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_modify_run(
  self_ : OpenAiClientGenerated,
  thread_id : String,
  run_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, threadId, runId, options) => self_.modifyRun(threadId, runId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_cancel_run(
  self_ : OpenAiClientGenerated,
  thread_id : String,
  run_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, threadId, runId, options) => self_.cancelRun(threadId, runId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_list_run_steps(
  self_ : OpenAiClientGenerated,
  thread_id : String,
  run_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, threadId, runId, options) => self_.listRunSteps(threadId, runId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_get_run_step(
  self_ : OpenAiClientGenerated,
  thread_id : String,
  run_id : String,
  step_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, threadId, runId, stepId, options) => self_.getRunStep(threadId, runId, stepId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_submit_tool_ouputs_to_run(
  self_ : OpenAiClientGenerated,
  thread_id : String,
  run_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, threadId, runId, options) => self_.submitToolOuputsToRun(threadId, runId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_submit_tool_ouputs_to_run_sse(
  self_ : OpenAiClientGenerated,
  thread_id : String,
  run_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, threadId, runId, options) => self_.submitToolOuputsToRunSse(threadId, runId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_create_upload(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.createUpload(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_cancel_upload(
  self_ : OpenAiClientGenerated,
  upload_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, uploadId, options) => self_.cancelUpload(uploadId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_complete_upload(
  self_ : OpenAiClientGenerated,
  upload_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, uploadId, options) => self_.completeUpload(uploadId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_add_upload_part(
  self_ : OpenAiClientGenerated,
  upload_id : String,
  options : OpenAiClientGeneratedOptionsHandle,
) -> @ffi.Js =
  #| (self_, uploadId, options) => self_.addUploadPart(uploadId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_list_vector_stores(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.listVectorStores(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_create_vector_store(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.createVectorStore(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_get_vector_store(
  self_ : OpenAiClientGenerated,
  vector_store_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, vectorStoreId, options) => self_.getVectorStore(vectorStoreId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_modify_vector_store(
  self_ : OpenAiClientGenerated,
  vector_store_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, vectorStoreId, options) => self_.modifyVectorStore(vectorStoreId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_delete_vector_store(
  self_ : OpenAiClientGenerated,
  vector_store_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, vectorStoreId, options) => self_.deleteVectorStore(vectorStoreId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_create_vector_store_file_batch(
  self_ : OpenAiClientGenerated,
  vector_store_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, vectorStoreId, options) => self_.createVectorStoreFileBatch(vectorStoreId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_get_vector_store_file_batch(
  self_ : OpenAiClientGenerated,
  vector_store_id : String,
  batch_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, vectorStoreId, batchId, options) => self_.getVectorStoreFileBatch(vectorStoreId, batchId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_cancel_vector_store_file_batch(
  self_ : OpenAiClientGenerated,
  vector_store_id : String,
  batch_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, vectorStoreId, batchId, options) => self_.cancelVectorStoreFileBatch(vectorStoreId, batchId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_list_files_in_vector_store_batch(
  self_ : OpenAiClientGenerated,
  vector_store_id : String,
  batch_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, vectorStoreId, batchId, options) => self_.listFilesInVectorStoreBatch(vectorStoreId, batchId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_list_vector_store_files(
  self_ : OpenAiClientGenerated,
  vector_store_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, vectorStoreId, options) => self_.listVectorStoreFiles(vectorStoreId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_create_vector_store_file(
  self_ : OpenAiClientGenerated,
  vector_store_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, vectorStoreId, options) => self_.createVectorStoreFile(vectorStoreId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_get_vector_store_file(
  self_ : OpenAiClientGenerated,
  vector_store_id : String,
  file_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, vectorStoreId, fileId, options) => self_.getVectorStoreFile(vectorStoreId, fileId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_update_vector_store_file_attributes(
  self_ : OpenAiClientGenerated,
  vector_store_id : String,
  file_id : String,
  options : OpenAiClientGeneratedOptions,
) -> @ffi.Js =
  #| (self_, vectorStoreId, fileId, options) => self_.updateVectorStoreFileAttributes(vectorStoreId, fileId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_delete_vector_store_file(
  self_ : OpenAiClientGenerated,
  vector_store_id : String,
  file_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, vectorStoreId, fileId, options) => self_.deleteVectorStoreFile(vectorStoreId, fileId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_retrieve_vector_store_file_content(
  self_ : OpenAiClientGenerated,
  vector_store_id : String,
  file_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, vectorStoreId, fileId, options) => self_.retrieveVectorStoreFileContent(vectorStoreId, fileId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_search_vector_store(
  self_ : OpenAiClientGenerated,
  vector_store_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, vectorStoreId, options) => self_.searchVectorStore(vectorStoreId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_create_conversation(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.createConversation(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_get_conversation(
  self_ : OpenAiClientGenerated,
  conversation_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, conversationId, options) => self_.getConversation(conversationId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_update_conversation(
  self_ : OpenAiClientGenerated,
  conversation_id : String,
  options : OpenAiClientGeneratedOptions,
) -> @ffi.Js =
  #| (self_, conversationId, options) => self_.updateConversation(conversationId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_delete_conversation(
  self_ : OpenAiClientGenerated,
  conversation_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, conversationId, options) => self_.deleteConversation(conversationId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_getsafetycase(
  self_ : OpenAiClientGenerated,
  id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, id, options) => self_.Getsafetycase(id, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_getprojectsafetyalert(
  self_ : OpenAiClientGenerated,
  id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, id, options) => self_.Getprojectsafetyalert(id, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_download_live_recording(
  self_ : OpenAiClientGenerated,
  session_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, sessionId, options) => self_.downloadLiveRecording(sessionId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_download_live_recording_stream(
  self_ : OpenAiClientGenerated,
  session_id : String,
) -> @ffi.Js =
  #| (self_, sessionId) => self_.downloadLiveRecordingStream(sessionId)

///|
extern "js" fn ffi_svc_open_ai_client_generated_organization_decisionsusage(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.OrganizationDecisionsusage(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_listexternalstorageconfigurations(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.Listexternalstorageconfigurations(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_createanexternalstorageconfiguration(
  self_ : OpenAiClientGenerated,
  options : OpenAiClientGeneratedOptions,
) -> @ffi.Js =
  #| (self_, options) => self_.Createanexternalstorageconfiguration(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_getanexternalstorageconfiguration(
  self_ : OpenAiClientGenerated,
  external_storage_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, externalStorageId, options) => self_.Getanexternalstorageconfiguration(externalStorageId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_deleteanexternalstorageconfiguration(
  self_ : OpenAiClientGenerated,
  external_storage_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, externalStorageId, options) => self_.Deleteanexternalstorageconfiguration(externalStorageId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_validateanexternalstorageconfiguration(
  self_ : OpenAiClientGenerated,
  external_storage_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, externalStorageId, options) => self_.Validateanexternalstorageconfiguration(externalStorageId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_getorganizationspendlimit(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.Getorganizationspendlimit(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_updateorganizationspendlimit(
  self_ : OpenAiClientGenerated,
  options : OpenAiClientGeneratedOptions,
) -> @ffi.Js =
  #| (self_, options) => self_.Updateorganizationspendlimit(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_deleteorganizationspendlimit(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.Deleteorganizationspendlimit(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_getprojectspendlimit(
  self_ : OpenAiClientGenerated,
  project_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, projectId, options) => self_.Getprojectspendlimit(projectId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_updateprojectspendlimit(
  self_ : OpenAiClientGenerated,
  project_id : String,
  options : OpenAiClientGeneratedOptions,
) -> @ffi.Js =
  #| (self_, projectId, options) => self_.Updateprojectspendlimit(projectId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_deleteprojectspendlimit(
  self_ : OpenAiClientGenerated,
  project_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, projectId, options) => self_.Deleteprojectspendlimit(projectId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_createan_ap_ikeyforaserviceaccount(
  self_ : OpenAiClientGenerated,
  project_id : String,
  service_account_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, projectId, serviceAccountId, options) => self_.CreateanAPIkeyforaserviceaccount(projectId, serviceAccountId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_createcontentprovenancecheck(
  self_ : OpenAiClientGenerated,
  options : OpenAiClientGeneratedOptionsHandle,
) -> @ffi.Js =
  #| (self_, options) => self_.Createcontentprovenancecheck(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_list_videos(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.ListVideos(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_create_video(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.createVideo(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_create_video_character(
  self_ : OpenAiClientGenerated,
  options : OpenAiClientGeneratedOptionsHandle,
) -> @ffi.Js =
  #| (self_, options) => self_.CreateVideoCharacter(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_get_video_character(
  self_ : OpenAiClientGenerated,
  character_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, characterId, options) => self_.GetVideoCharacter(characterId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_create_video_edit(
  self_ : OpenAiClientGenerated,
  options : OpenAiClientGeneratedOptionsHandle,
) -> @ffi.Js =
  #| (self_, options) => self_.CreateVideoEdit(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_create_video_extend(
  self_ : OpenAiClientGenerated,
  options : OpenAiClientGeneratedOptionsHandle,
) -> @ffi.Js =
  #| (self_, options) => self_.CreateVideoExtend(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_get_video(
  self_ : OpenAiClientGenerated,
  video_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, videoId, options) => self_.GetVideo(videoId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_delete_video(
  self_ : OpenAiClientGenerated,
  video_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, videoId, options) => self_.DeleteVideo(videoId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_retrieve_video_content(
  self_ : OpenAiClientGenerated,
  video_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, videoId, options) => self_.RetrieveVideoContent(videoId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_retrieve_video_content_stream(
  self_ : OpenAiClientGenerated,
  video_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, videoId, options) => self_.RetrieveVideoContentStream(videoId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_create_video_remix(
  self_ : OpenAiClientGenerated,
  video_id : String,
  options : OpenAiClientGeneratedOptions,
) -> @ffi.Js =
  #| (self_, videoId, options) => self_.CreateVideoRemix(videoId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_getinputtokencounts(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.Getinputtokencounts(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_compactconversation(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.Compactconversation(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_list_skills(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.ListSkills(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_create_skill(
  self_ : OpenAiClientGenerated,
  options : OpenAiClientGeneratedOptionsHandle,
) -> @ffi.Js =
  #| (self_, options) => self_.CreateSkill(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_get_skill(
  self_ : OpenAiClientGenerated,
  skill_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, skillId, options) => self_.GetSkill(skillId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_update_skill_default_version(
  self_ : OpenAiClientGenerated,
  skill_id : String,
  options : OpenAiClientGeneratedOptions,
) -> @ffi.Js =
  #| (self_, skillId, options) => self_.UpdateSkillDefaultVersion(skillId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_delete_skill(
  self_ : OpenAiClientGenerated,
  skill_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, skillId, options) => self_.DeleteSkill(skillId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_get_skill_content(
  self_ : OpenAiClientGenerated,
  skill_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, skillId, options) => self_.GetSkillContent(skillId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_get_skill_content_stream(
  self_ : OpenAiClientGenerated,
  skill_id : String,
) -> @ffi.Js =
  #| (self_, skillId) => self_.GetSkillContentStream(skillId)

///|
extern "js" fn ffi_svc_open_ai_client_generated_list_skill_versions(
  self_ : OpenAiClientGenerated,
  skill_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, skillId, options) => self_.ListSkillVersions(skillId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_create_skill_version(
  self_ : OpenAiClientGenerated,
  skill_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, skillId, options) => self_.CreateSkillVersion(skillId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_get_skill_version(
  self_ : OpenAiClientGenerated,
  skill_id : String,
  version : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, skillId, version, options) => self_.GetSkillVersion(skillId, version, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_delete_skill_version(
  self_ : OpenAiClientGenerated,
  skill_id : String,
  version : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, skillId, version, options) => self_.DeleteSkillVersion(skillId, version, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_get_skill_version_content(
  self_ : OpenAiClientGenerated,
  skill_id : String,
  version : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, skillId, version, options) => self_.GetSkillVersionContent(skillId, version, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_get_skill_version_content_stream(
  self_ : OpenAiClientGenerated,
  skill_id : String,
  version : String,
) -> @ffi.Js =
  #| (self_, skillId, version) => self_.GetSkillVersionContentStream(skillId, version)

///|
extern "js" fn ffi_svc_open_ai_client_generated_cancel_chat_session_method(
  self_ : OpenAiClientGenerated,
  session_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, sessionId, options) => self_.CancelChatSessionMethod(sessionId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_create_chat_session_method(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.CreateChatSessionMethod(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_list_thread_items_method(
  self_ : OpenAiClientGenerated,
  thread_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, threadId, options) => self_.ListThreadItemsMethod(threadId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_get_thread_method(
  self_ : OpenAiClientGenerated,
  thread_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, threadId, options) => self_.GetThreadMethod(threadId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_delete_thread_method(
  self_ : OpenAiClientGenerated,
  thread_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, threadId, options) => self_.DeleteThreadMethod(threadId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_list_threads_method(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.ListThreadsMethod(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_create_decision(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.createDecision(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_list_agent_environments(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.listAgentEnvironments(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_create_agent_environment(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.createAgentEnvironment(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_retrieve_agent_environment(
  self_ : OpenAiClientGenerated,
  environment_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, environmentId, options) => self_.retrieveAgentEnvironment(environmentId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_list_agent_environment_files(
  self_ : OpenAiClientGenerated,
  environment_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, environmentId, options) => self_.listAgentEnvironmentFiles(environmentId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_create_agent_environment_file(
  self_ : OpenAiClientGenerated,
  environment_id : String,
  options : OpenAiClientGeneratedOptions,
) -> @ffi.Js =
  #| (self_, environmentId, options) => self_.createAgentEnvironmentFile(environmentId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_list_agent_session_subagents(
  self_ : OpenAiClientGenerated,
  session_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, sessionId, options) => self_.listAgentSessionSubagents(sessionId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_retrieve_agent_session_subagent(
  self_ : OpenAiClientGenerated,
  session_id : String,
  subagent_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, sessionId, subagentId, options) => self_.retrieveAgentSessionSubagent(sessionId, subagentId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_list_agent_session_subagent_items(
  self_ : OpenAiClientGenerated,
  session_id : String,
  subagent_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, sessionId, subagentId, options) => self_.listAgentSessionSubagentItems(sessionId, subagentId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_list_agent_session_subagent_turns(
  self_ : OpenAiClientGenerated,
  session_id : String,
  subagent_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, sessionId, subagentId, options) => self_.listAgentSessionSubagentTurns(sessionId, subagentId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_retrieve_agent_session_subagent_turn(
  self_ : OpenAiClientGenerated,
  session_id : String,
  subagent_id : String,
  turn_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, sessionId, subagentId, turnId, options) => self_.retrieveAgentSessionSubagentTurn(sessionId, subagentId, turnId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_list_agent_session_subagent_turn_items(
  self_ : OpenAiClientGenerated,
  session_id : String,
  subagent_id : String,
  turn_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, sessionId, subagentId, turnId, options) => self_.listAgentSessionSubagentTurnItems(sessionId, subagentId, turnId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_list_agents(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.listAgents(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_create_agent(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.createAgent(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_retrieve_agent(
  self_ : OpenAiClientGenerated,
  agent_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, agentId, options) => self_.retrieveAgent(agentId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_update_agent(
  self_ : OpenAiClientGenerated,
  agent_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, agentId, options) => self_.updateAgent(agentId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_delete_agent(
  self_ : OpenAiClientGenerated,
  agent_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, agentId, options) => self_.deleteAgent(agentId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_list_agent_environment_templates(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.listAgentEnvironmentTemplates(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_create_agent_environment_template(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.createAgentEnvironmentTemplate(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_retrieve_agent_environment_template(
  self_ : OpenAiClientGenerated,
  environment_template_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, environmentTemplateId, options) => self_.retrieveAgentEnvironmentTemplate(environmentTemplateId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_update_agent_environment_template(
  self_ : OpenAiClientGenerated,
  environment_template_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, environmentTemplateId, options) => self_.updateAgentEnvironmentTemplate(environmentTemplateId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_delete_agent_environment_template(
  self_ : OpenAiClientGenerated,
  environment_template_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, environmentTemplateId, options) => self_.deleteAgentEnvironmentTemplate(environmentTemplateId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_list_agent_sessions(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.listAgentSessions(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_create_agent_session(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.createAgentSession(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_create_agent_session_sse(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.createAgentSessionSse(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_retrieve_agent_session(
  self_ : OpenAiClientGenerated,
  session_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, sessionId, options) => self_.retrieveAgentSession(sessionId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_update_agent_session(
  self_ : OpenAiClientGenerated,
  session_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, sessionId, options) => self_.updateAgentSession(sessionId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_delete_agent_session(
  self_ : OpenAiClientGenerated,
  session_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, sessionId, options) => self_.deleteAgentSession(sessionId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_list_agent_session_artifacts(
  self_ : OpenAiClientGenerated,
  session_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, sessionId, options) => self_.listAgentSessionArtifacts(sessionId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_retrieve_agent_session_artifact(
  self_ : OpenAiClientGenerated,
  session_id : String,
  artifact_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, sessionId, artifactId, options) => self_.retrieveAgentSessionArtifact(sessionId, artifactId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_delete_agent_session_artifact(
  self_ : OpenAiClientGenerated,
  session_id : String,
  artifact_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, sessionId, artifactId, options) => self_.deleteAgentSessionArtifact(sessionId, artifactId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_retrieve_agent_session_artifact_content(
  self_ : OpenAiClientGenerated,
  session_id : String,
  artifact_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, sessionId, artifactId, options) => self_.retrieveAgentSessionArtifactContent(sessionId, artifactId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_retrieve_agent_session_artifact_content_stream(
  self_ : OpenAiClientGenerated,
  session_id : String,
  artifact_id : String,
) -> @ffi.Js =
  #| (self_, sessionId, artifactId) => self_.retrieveAgentSessionArtifactContentStream(sessionId, artifactId)

///|
extern "js" fn ffi_svc_open_ai_client_generated_list_agent_session_events(
  self_ : OpenAiClientGenerated,
  session_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, sessionId, options) => self_.listAgentSessionEvents(sessionId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_list_agent_session_events_sse(
  self_ : OpenAiClientGenerated,
  session_id : String,
) -> @ffi.Js =
  #| (self_, sessionId) => self_.listAgentSessionEventsSse(sessionId)

///|
extern "js" fn ffi_svc_open_ai_client_generated_create_agent_session_events(
  self_ : OpenAiClientGenerated,
  session_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, sessionId, options) => self_.createAgentSessionEvents(sessionId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_list_agent_session_items(
  self_ : OpenAiClientGenerated,
  session_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, sessionId, options) => self_.listAgentSessionItems(sessionId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_list_agent_session_traces(
  self_ : OpenAiClientGenerated,
  session_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, sessionId, options) => self_.listAgentSessionTraces(sessionId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_list_agent_session_turns(
  self_ : OpenAiClientGenerated,
  session_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, sessionId, options) => self_.listAgentSessionTurns(sessionId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_retrieve_agent_session_turn(
  self_ : OpenAiClientGenerated,
  session_id : String,
  turn_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, sessionId, turnId, options) => self_.retrieveAgentSessionTurn(sessionId, turnId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_list_agent_session_turn_items(
  self_ : OpenAiClientGenerated,
  session_id : String,
  turn_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, sessionId, turnId, options) => self_.listAgentSessionTurnItems(sessionId, turnId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_list_vaults(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.listVaults(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_create_vault(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.createVault(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_retrieve_vault(
  self_ : OpenAiClientGenerated,
  vault_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, vaultId, options) => self_.retrieveVault(vaultId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_update_vault(
  self_ : OpenAiClientGenerated,
  vault_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, vaultId, options) => self_.updateVault(vaultId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_delete_vault(
  self_ : OpenAiClientGenerated,
  vault_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, vaultId, options) => self_.deleteVault(vaultId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_list_vault_credentials(
  self_ : OpenAiClientGenerated,
  vault_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, vaultId, options) => self_.listVaultCredentials(vaultId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_create_vault_credential(
  self_ : OpenAiClientGenerated,
  vault_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, vaultId, options) => self_.createVaultCredential(vaultId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_retrieve_vault_credential(
  self_ : OpenAiClientGenerated,
  vault_id : String,
  credential_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, vaultId, credentialId, options) => self_.retrieveVaultCredential(vaultId, credentialId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_rotate_vault_credential(
  self_ : OpenAiClientGenerated,
  vault_id : String,
  credential_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, vaultId, credentialId, options) => self_.rotateVaultCredential(vaultId, credentialId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_delete_vault_credential(
  self_ : OpenAiClientGenerated,
  vault_id : String,
  credential_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, vaultId, credentialId, options) => self_.deleteVaultCredential(vaultId, credentialId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_list_webhook_endpoints(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.ListWebhookEndpoints(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_create_webhook_endpoint(
  self_ : OpenAiClientGenerated,
  options : OpenAiClientGeneratedOptions,
) -> @ffi.Js =
  #| (self_, options) => self_.CreateWebhookEndpoint(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_retrieve_webhook_endpoint(
  self_ : OpenAiClientGenerated,
  webhook_endpoint_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, webhookEndpointId, options) => self_.RetrieveWebhookEndpoint(webhookEndpointId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_update_webhook_endpoint(
  self_ : OpenAiClientGenerated,
  webhook_endpoint_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, webhookEndpointId, options) => self_.UpdateWebhookEndpoint(webhookEndpointId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_delete_webhook_endpoint(
  self_ : OpenAiClientGenerated,
  webhook_endpoint_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, webhookEndpointId, options) => self_.DeleteWebhookEndpoint(webhookEndpointId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_rotate_webhook_endpoint_signing_secret(
  self_ : OpenAiClientGenerated,
  webhook_endpoint_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, webhookEndpointId, options) => self_.RotateWebhookEndpointSigningSecret(webhookEndpointId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_test_webhook_endpoint(
  self_ : OpenAiClientGenerated,
  webhook_endpoint_id : String,
  options : OpenAiClientGeneratedOptions,
) -> @ffi.Js =
  #| (self_, webhookEndpointId, options) => self_.TestWebhookEndpoint(webhookEndpointId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_list_webhook_event_types(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.ListWebhookEventTypes(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_beta_create_response(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.betaCreateResponse(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_beta_create_response_sse(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.betaCreateResponseSse(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_beta_get_response(
  self_ : OpenAiClientGenerated,
  response_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, responseId, options) => self_.betaGetResponse(responseId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_beta_delete_response(
  self_ : OpenAiClientGenerated,
  response_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, responseId, options) => self_.betaDeleteResponse(responseId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_beta_cancel_response(
  self_ : OpenAiClientGenerated,
  response_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, responseId, options) => self_.betaCancelResponse(responseId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_beta_compactconversation(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.betaCompactconversation(options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_beta_list_input_items(
  self_ : OpenAiClientGenerated,
  response_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, responseId, options) => self_.betaListInputItems(responseId, options)

///|
extern "js" fn ffi_svc_open_ai_client_generated_beta_getinputtokencounts(
  self_ : OpenAiClientGenerated,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.betaGetinputtokencounts(options)

///|
#module("@effect/ai-openai/OpenAiClientGenerated")
extern "js" fn ffi_open_ai_client_generated_make(
  options : OpenAiClientGeneratedOptions,
) -> @ffi.Js = "make"

///|
#module("@effect/ai-openai/OpenAiClientGenerated")
extern "js" fn ffi_open_ai_client_generated_layer(
  options : OpenAiClientGeneratedOptions,
) -> @ffi.Js = "layer"

///|
#module("@effect/ai-openai/OpenAiClientGenerated")
extern "js" fn ffi_open_ai_client_generated_layer_config(
  options : @ffi.Js,
) -> @ffi.Js = "layerConfig"

///|
#module("@effect/ai-openai/OpenAiConfig")
extern "js" fn ffi_open_ai_config_with_client_transform(
  self_ : @ffi.Js,
  transform : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "withClientTransform"

///|
#module("@effect/ai-openai/OpenAiDecisionModel")
extern "js" fn ffi_open_ai_decision_model_model(model : String) -> @ffi.Js = "model"

///|
extern "js" fn ffi_opts_open_ai_decision_model_options(
  model : @ffi.Js,
) -> @ffi.Js =
  #| (model) => {
  #|   const _o = {};
  #|   if (model !== undefined) _o["model"] = model;
  #|   return _o;
  #| }

///|
#module("@effect/ai-openai/OpenAiDecisionModel")
extern "js" fn ffi_open_ai_decision_model_make(options : @ffi.Js) -> @ffi.Js = "make"

///|
#module("@effect/ai-openai/OpenAiDecisionModel")
extern "js" fn ffi_open_ai_decision_model_layer(options : @ffi.Js) -> @ffi.Js = "layer"

///|
#module("@effect/ai-openai/OpenAiEmbeddingModel")
extern "js" fn ffi_open_ai_embedding_model_model(
  model : OpenAiEmbeddingModelModel,
  options : @ffi.Js,
) -> @ffi.Js = "model"

///|
#module("@effect/ai-openai/OpenAiEmbeddingModel")
extern "js" fn ffi_open_ai_embedding_model_make(args_0 : @ffi.Js) -> @ffi.Js = "make"

///|
#module("@effect/ai-openai/OpenAiEmbeddingModel")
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
#module("@effect/ai-openai/OpenAiEmbeddingModel")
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
  prompt_cache_retention : @ffi.Js,
  service_tier : @ffi.Js,
  previous_response_id : @ffi.Js,
  background : @ffi.Js,
  max_output_tokens : @ffi.Js,
  max_tool_calls : @ffi.Js,
  truncation : @ffi.Js,
  include_ : @ffi.Js,
  store : @ffi.Js,
  instructions : @ffi.Js,
  conversation : @ffi.Js,
  modalities : @ffi.Js,
  seed : @ffi.Js,
  file_id_prefixes : @ffi.Js,
  strict_json_schema : @ffi.Js,
  use_item_references : @ffi.Js,
  reasoning_model : @ffi.Js,
) -> @ffi.Js =
  #| (top_logprobs, temperature, top_p, user, safety_identifier, prompt_cache_key, prompt_cache_retention, service_tier, previous_response_id, background, max_output_tokens, max_tool_calls, truncation, opt_include, store, instructions, conversation, modalities, seed, fileIdPrefixes, strictJsonSchema, useItemReferences, reasoningModel) => {
  #|   const _o = {};
  #|   if (top_logprobs !== undefined) _o["top_logprobs"] = top_logprobs;
  #|   if (temperature !== undefined) _o["temperature"] = temperature;
  #|   if (top_p !== undefined) _o["top_p"] = top_p;
  #|   if (user !== undefined) _o["user"] = user;
  #|   if (safety_identifier !== undefined) _o["safety_identifier"] = safety_identifier;
  #|   if (prompt_cache_key !== undefined) _o["prompt_cache_key"] = prompt_cache_key;
  #|   if (prompt_cache_retention !== undefined) _o["prompt_cache_retention"] = prompt_cache_retention;
  #|   if (service_tier !== undefined) _o["service_tier"] = service_tier;
  #|   if (previous_response_id !== undefined) _o["previous_response_id"] = previous_response_id;
  #|   if (background !== undefined) _o["background"] = background;
  #|   if (max_output_tokens !== undefined) _o["max_output_tokens"] = max_output_tokens;
  #|   if (max_tool_calls !== undefined) _o["max_tool_calls"] = max_tool_calls;
  #|   if (truncation !== undefined) _o["truncation"] = truncation;
  #|   if (opt_include !== undefined) _o["include"] = opt_include;
  #|   if (store !== undefined) _o["store"] = store;
  #|   if (instructions !== undefined) _o["instructions"] = instructions;
  #|   if (conversation !== undefined) _o["conversation"] = conversation;
  #|   if (modalities !== undefined) _o["modalities"] = modalities;
  #|   if (seed !== undefined) _o["seed"] = seed;
  #|   if (fileIdPrefixes !== undefined) _o["fileIdPrefixes"] = fileIdPrefixes;
  #|   if (strictJsonSchema !== undefined) _o["strictJsonSchema"] = strictJsonSchema;
  #|   if (useItemReferences !== undefined) _o["useItemReferences"] = useItemReferences;
  #|   if (reasoningModel !== undefined) _o["reasoningModel"] = reasoningModel;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("@effect/ai-openai/OpenAiLanguageModel")
extern "js" fn ffi_open_ai_language_model_model(
  model : OpenAiLanguageModelModel,
  config : @ffi.Js,
) -> @ffi.Js = "model"

///|
#module("@effect/ai-openai/OpenAiLanguageModel")
extern "js" fn ffi_open_ai_language_model_make(args_0 : @ffi.Js) -> @ffi.Js = "make"

///|
#module("@effect/ai-openai/OpenAiLanguageModel")
extern "js" fn ffi_open_ai_language_model_layer(options : @ffi.Js) -> @ffi.Js = "layer"

///|
extern "js" fn ffi_opts_open_ai_language_model_overrides(
  top_logprobs : @ffi.Js,
  temperature : @ffi.Js,
  top_p : @ffi.Js,
  user : @ffi.Js,
  safety_identifier : @ffi.Js,
  prompt_cache_key : @ffi.Js,
  prompt_cache_retention : @ffi.Js,
  service_tier : @ffi.Js,
  previous_response_id : @ffi.Js,
  model : @ffi.Js,
  background : @ffi.Js,
  max_output_tokens : @ffi.Js,
  max_tool_calls : @ffi.Js,
  truncation : @ffi.Js,
  include_ : @ffi.Js,
  store : @ffi.Js,
  instructions : @ffi.Js,
  conversation : @ffi.Js,
  modalities : @ffi.Js,
  seed : @ffi.Js,
  file_id_prefixes : @ffi.Js,
  strict_json_schema : @ffi.Js,
  use_item_references : @ffi.Js,
  reasoning_model : @ffi.Js,
) -> @ffi.Js =
  #| (top_logprobs, temperature, top_p, user, safety_identifier, prompt_cache_key, prompt_cache_retention, service_tier, previous_response_id, model, background, max_output_tokens, max_tool_calls, truncation, opt_include, store, instructions, conversation, modalities, seed, fileIdPrefixes, strictJsonSchema, useItemReferences, reasoningModel) => {
  #|   const _o = {};
  #|   if (top_logprobs !== undefined) _o["top_logprobs"] = top_logprobs;
  #|   if (temperature !== undefined) _o["temperature"] = temperature;
  #|   if (top_p !== undefined) _o["top_p"] = top_p;
  #|   if (user !== undefined) _o["user"] = user;
  #|   if (safety_identifier !== undefined) _o["safety_identifier"] = safety_identifier;
  #|   if (prompt_cache_key !== undefined) _o["prompt_cache_key"] = prompt_cache_key;
  #|   if (prompt_cache_retention !== undefined) _o["prompt_cache_retention"] = prompt_cache_retention;
  #|   if (service_tier !== undefined) _o["service_tier"] = service_tier;
  #|   if (previous_response_id !== undefined) _o["previous_response_id"] = previous_response_id;
  #|   if (model !== undefined) _o["model"] = model;
  #|   if (background !== undefined) _o["background"] = background;
  #|   if (max_output_tokens !== undefined) _o["max_output_tokens"] = max_output_tokens;
  #|   if (max_tool_calls !== undefined) _o["max_tool_calls"] = max_tool_calls;
  #|   if (truncation !== undefined) _o["truncation"] = truncation;
  #|   if (opt_include !== undefined) _o["include"] = opt_include;
  #|   if (store !== undefined) _o["store"] = store;
  #|   if (instructions !== undefined) _o["instructions"] = instructions;
  #|   if (conversation !== undefined) _o["conversation"] = conversation;
  #|   if (modalities !== undefined) _o["modalities"] = modalities;
  #|   if (seed !== undefined) _o["seed"] = seed;
  #|   if (fileIdPrefixes !== undefined) _o["fileIdPrefixes"] = fileIdPrefixes;
  #|   if (strictJsonSchema !== undefined) _o["strictJsonSchema"] = strictJsonSchema;
  #|   if (useItemReferences !== undefined) _o["useItemReferences"] = useItemReferences;
  #|   if (reasoningModel !== undefined) _o["reasoningModel"] = reasoningModel;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("@effect/ai-openai/OpenAiLanguageModel")
extern "js" fn ffi_open_ai_language_model_with_config_override(
  self_ : @ffi.Js,
  overrides : @ffi.Js,
) -> @ffi.Js = "withConfigOverride"

///|
#module("@effect/ai-openai/OpenAiTelemetry")
extern "js" fn ffi_open_ai_telemetry_add_gen_ai_annotations(
  span : @ffi.Js,
  options : OpenAiTelemetryAttributeOptions,
) -> Unit = "addGenAIAnnotations"

///|
extern "js" fn ffi_opts_open_ai_tool_args(failure_mode : @ffi.Js) -> @ffi.Js =
  #| (failureMode) => {
  #|   const _o = {};
  #|   if (failureMode !== undefined) _o["failureMode"] = failureMode;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("@effect/ai-openai/OpenAiTool")
extern "js" fn ffi_open_ai_tool_apply_patch(args : @ffi.Js) -> ProviderDefined = "ApplyPatch"

///|
#module("@effect/ai-openai/OpenAiTool")
extern "js" fn ffi_open_ai_tool_code_interpreter(
  args : @ffi.Js,
) -> ProviderDefined = "CodeInterpreter"

///|
#module("@effect/ai-openai/OpenAiTool")
extern "js" fn ffi_open_ai_tool_file_search(args : @ffi.Js) -> ProviderDefined = "FileSearch"

///|
extern "js" fn ffi_opts_open_ai_tool_args_2(
  background : @ffi.Js,
  input_fidelity : @ffi.Js,
  model : @ffi.Js,
  moderation : @ffi.Js,
  output_compression : @ffi.Js,
  output_format : @ffi.Js,
  partial_images : @ffi.Js,
  quality : @ffi.Js,
  size : @ffi.Js,
) -> @ffi.Js =
  #| (background, input_fidelity, model, moderation, output_compression, output_format, partial_images, quality, size) => {
  #|   const _o = {};
  #|   if (background !== undefined) _o["background"] = background;
  #|   if (input_fidelity !== undefined) _o["input_fidelity"] = input_fidelity;
  #|   if (model !== undefined) _o["model"] = model;
  #|   if (moderation !== undefined) _o["moderation"] = moderation;
  #|   if (output_compression !== undefined) _o["output_compression"] = output_compression;
  #|   if (output_format !== undefined) _o["output_format"] = output_format;
  #|   if (partial_images !== undefined) _o["partial_images"] = partial_images;
  #|   if (quality !== undefined) _o["quality"] = quality;
  #|   if (size !== undefined) _o["size"] = size;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("@effect/ai-openai/OpenAiTool")
extern "js" fn ffi_open_ai_tool_image_generation(
  args : @ffi.Js,
) -> ProviderDefined = "ImageGeneration"

///|
#module("@effect/ai-openai/OpenAiTool")
extern "js" fn ffi_open_ai_tool_local_shell(args : @ffi.Js) -> ProviderDefined = "LocalShell"

///|
#module("@effect/ai-openai/OpenAiTool")
extern "js" fn ffi_open_ai_tool_mcp(args : @ffi.Js) -> ProviderDefined = "Mcp"

///|
#module("@effect/ai-openai/OpenAiTool")
extern "js" fn ffi_open_ai_tool_shell(args : @ffi.Js) -> ProviderDefined = "Shell"

///|
extern "js" fn ffi_opts_open_ai_tool_args_3(
  search_context_size : @ffi.Js,
) -> @ffi.Js =
  #| (search_context_size) => {
  #|   const _o = {};
  #|   if (search_context_size !== undefined) _o["search_context_size"] = search_context_size;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("@effect/ai-openai/OpenAiTool")
extern "js" fn ffi_open_ai_tool_web_search(args : @ffi.Js) -> ProviderDefined = "WebSearch"

///|
#module("@effect/ai-openai/OpenAiTool")
extern "js" fn ffi_open_ai_tool_web_search_preview(
  args : @ffi.Js,
) -> ProviderDefined = "WebSearchPreview"

///|
#module("@effect/ai-openai/OpenAiWorkloadIdentity")
extern "js" fn ffi_open_ai_workload_identity_make(
  options : OpenAiWorkloadIdentityOptionsHandle,
) -> @ffi.Js = "make"

///|
#module("@effect/ai-openai/OpenAiWorkloadIdentity")
extern "js" fn ffi_open_ai_workload_identity_layer(
  options : OpenAiWorkloadIdentityOptionsHandle,
) -> @ffi.Js = "layer"

///|
extern "js" fn ffi_get_open_ai_client_error_request(
  self_ : OpenAiClientError,
) -> @ffi.Js =
  #| (self_) => self_.request

///|
extern "js" fn ffi_get_open_ai_client_error_response(
  self_ : OpenAiClientError,
) -> @ffi.Js =
  #| (self_) => self_.response

///|
extern "js" fn ffi_get_open_ai_client_generated_beta_create_response_sse_elem_event(
  self_ : OpenAiClientGeneratedBetaCreateResponseSseElem,
) -> String =
  #| (self_) => self_.event

///|
extern "js" fn ffi_get_open_ai_client_generated_beta_create_response_sse_elem_id(
  self_ : OpenAiClientGeneratedBetaCreateResponseSseElem,
) -> @ffi.Js =
  #| (self_) => self_.id

///|
extern "js" fn ffi_get_open_ai_client_generated_create_agent_session_sse_elem_event(
  self_ : OpenAiClientGeneratedCreateAgentSessionSseElem,
) -> String =
  #| (self_) => self_.event

///|
extern "js" fn ffi_get_open_ai_client_generated_create_agent_session_sse_elem_id(
  self_ : OpenAiClientGeneratedCreateAgentSessionSseElem,
) -> @ffi.Js =
  #| (self_) => self_.id

///|
extern "js" fn ffi_get_open_ai_client_generated_create_chat_completion_sse_elem_event(
  self_ : OpenAiClientGeneratedCreateChatCompletionSseElem,
) -> String =
  #| (self_) => self_.event

///|
extern "js" fn ffi_get_open_ai_client_generated_create_chat_completion_sse_elem_id(
  self_ : OpenAiClientGeneratedCreateChatCompletionSseElem,
) -> @ffi.Js =
  #| (self_) => self_.id

///|
extern "js" fn ffi_get_open_ai_client_generated_create_image_edit_sse_elem_event(
  self_ : OpenAiClientGeneratedCreateImageEditSseElem,
) -> String =
  #| (self_) => self_.event

///|
extern "js" fn ffi_get_open_ai_client_generated_create_image_edit_sse_elem_id(
  self_ : OpenAiClientGeneratedCreateImageEditSseElem,
) -> @ffi.Js =
  #| (self_) => self_.id

///|
extern "js" fn ffi_get_open_ai_client_generated_create_image_sse_elem_event(
  self_ : OpenAiClientGeneratedCreateImageSseElem,
) -> String =
  #| (self_) => self_.event

///|
extern "js" fn ffi_get_open_ai_client_generated_create_image_sse_elem_id(
  self_ : OpenAiClientGeneratedCreateImageSseElem,
) -> @ffi.Js =
  #| (self_) => self_.id

///|
extern "js" fn ffi_get_open_ai_client_generated_create_response_sse_elem_event(
  self_ : OpenAiClientGeneratedCreateResponseSseElem,
) -> String =
  #| (self_) => self_.event

///|
extern "js" fn ffi_get_open_ai_client_generated_create_response_sse_elem_id(
  self_ : OpenAiClientGeneratedCreateResponseSseElem,
) -> @ffi.Js =
  #| (self_) => self_.id

///|
extern "js" fn ffi_get_open_ai_client_generated_create_run_sse_elem_event(
  self_ : OpenAiClientGeneratedCreateRunSseElem,
) -> String =
  #| (self_) => self_.event

///|
extern "js" fn ffi_get_open_ai_client_generated_create_run_sse_elem_id(
  self_ : OpenAiClientGeneratedCreateRunSseElem,
) -> @ffi.Js =
  #| (self_) => self_.id

///|
extern "js" fn ffi_get_open_ai_client_generated_create_speech_sse_elem_event(
  self_ : OpenAiClientGeneratedCreateSpeechSseElem,
) -> String =
  #| (self_) => self_.event

///|
extern "js" fn ffi_get_open_ai_client_generated_create_speech_sse_elem_id(
  self_ : OpenAiClientGeneratedCreateSpeechSseElem,
) -> @ffi.Js =
  #| (self_) => self_.id

///|
extern "js" fn ffi_get_open_ai_client_generated_create_thread_and_run_sse_elem_event(
  self_ : OpenAiClientGeneratedCreateThreadAndRunSseElem,
) -> String =
  #| (self_) => self_.event

///|
extern "js" fn ffi_get_open_ai_client_generated_create_thread_and_run_sse_elem_id(
  self_ : OpenAiClientGeneratedCreateThreadAndRunSseElem,
) -> @ffi.Js =
  #| (self_) => self_.id

///|
extern "js" fn ffi_get_open_ai_client_generated_create_transcription_sse_elem_event(
  self_ : OpenAiClientGeneratedCreateTranscriptionSseElem,
) -> String =
  #| (self_) => self_.event

///|
extern "js" fn ffi_get_open_ai_client_generated_create_transcription_sse_elem_id(
  self_ : OpenAiClientGeneratedCreateTranscriptionSseElem,
) -> @ffi.Js =
  #| (self_) => self_.id

///|
extern "js" fn ffi_get_open_ai_client_generated_list_agent_session_events_sse_elem_event(
  self_ : OpenAiClientGeneratedListAgentSessionEventsSseElem,
) -> String =
  #| (self_) => self_.event

///|
extern "js" fn ffi_get_open_ai_client_generated_list_agent_session_events_sse_elem_id(
  self_ : OpenAiClientGeneratedListAgentSessionEventsSseElem,
) -> @ffi.Js =
  #| (self_) => self_.id

///|
extern "js" fn ffi_get_open_ai_client_generated_submit_tool_ouputs_to_run_sse_elem_event(
  self_ : OpenAiClientGeneratedSubmitToolOuputsToRunSseElem,
) -> String =
  #| (self_) => self_.event

///|
extern "js" fn ffi_get_open_ai_client_generated_submit_tool_ouputs_to_run_sse_elem_id(
  self_ : OpenAiClientGeneratedSubmitToolOuputsToRunSseElem,
) -> @ffi.Js =
  #| (self_) => self_.id
