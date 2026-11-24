// Generated auxiliary types and named string-union enums by scripts/gen-effect.mjs for AiOpenai. Do not edit.

///|
/// - **Extension**: Generated opaque handle for `AiOpenai`.
#external
pub type DecisionModel

///|
/// - **Extension**: Generated opaque handle for `AiOpenai`.
#external
pub type GeneratedOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `AiOpenai`.
#external
pub type OpenAiClientError

///|
/// Read the `request` field of `OpenAiClientError`.
///
/// - **Upstream**: `@effect/ai-openai/Generated.OpenAiClientError.request`
/// - **TS Signature**: `request: HttpClientRequest`
/// - **API Docs**: https://effect.website/docs/v4/api/ai-openai/Generated#OpenAiClientError
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/ai/openai/src/Generated.ts#L77501
pub fn OpenAiClientError::request(
  self : OpenAiClientError,
) -> @Http.HttpClientRequest {
  ffi_get_open_ai_client_error_request(self).cast()
}

///|
/// Read the `response` field of `OpenAiClientError`.
///
/// - **Upstream**: `@effect/ai-openai/Generated.OpenAiClientError.response`
/// - **TS Signature**: `response: HttpClientResponse`
/// - **API Docs**: https://effect.website/docs/v4/api/ai-openai/Generated#OpenAiClientError
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/ai/openai/src/Generated.ts#L77502
pub fn OpenAiClientError::response(
  self : OpenAiClientError,
) -> @Http.HttpClientResponse {
  ffi_get_open_ai_client_error_response(self).cast()
}

///|
/// - **Extension**: Generated opaque handle for `AiOpenai`.
#external
pub type OpenAiClientGeneratedBetaCreateResponseSseElem

///|
/// Read the `event` field of `OpenAiClientGeneratedBetaCreateResponseSseElem`.
///
/// - **Extension**: Generated data-record field getter for `@effect/ai-openai/OpenAiClientGenerated.OpenAiClientGenerated.betaCreateResponseSse` (`event: string`).
pub fn OpenAiClientGeneratedBetaCreateResponseSseElem::event(
  self : OpenAiClientGeneratedBetaCreateResponseSseElem,
) -> String {
  ffi_get_open_ai_client_generated_beta_create_response_sse_elem_event(self)
}

///|
/// Read the `id` field of `OpenAiClientGeneratedBetaCreateResponseSseElem`.
///
/// - **Extension**: Generated data-record field getter for `@effect/ai-openai/OpenAiClientGenerated.OpenAiClientGenerated.betaCreateResponseSse` (`id?: string | undefined`).
pub fn OpenAiClientGeneratedBetaCreateResponseSseElem::id(
  self : OpenAiClientGeneratedBetaCreateResponseSseElem,
) -> String? {
  let _jo0 = ffi_get_open_ai_client_generated_beta_create_response_sse_elem_id(
    self,
  )
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `AiOpenai`.
#external
pub type OpenAiClientGeneratedCreateAgentSessionSseElem

///|
/// Read the `event` field of `OpenAiClientGeneratedCreateAgentSessionSseElem`.
///
/// - **Extension**: Generated data-record field getter for `@effect/ai-openai/OpenAiClientGenerated.OpenAiClientGenerated.createAgentSessionSse` (`event: string`).
pub fn OpenAiClientGeneratedCreateAgentSessionSseElem::event(
  self : OpenAiClientGeneratedCreateAgentSessionSseElem,
) -> String {
  ffi_get_open_ai_client_generated_create_agent_session_sse_elem_event(self)
}

///|
/// Read the `id` field of `OpenAiClientGeneratedCreateAgentSessionSseElem`.
///
/// - **Extension**: Generated data-record field getter for `@effect/ai-openai/OpenAiClientGenerated.OpenAiClientGenerated.createAgentSessionSse` (`id?: string | undefined`).
pub fn OpenAiClientGeneratedCreateAgentSessionSseElem::id(
  self : OpenAiClientGeneratedCreateAgentSessionSseElem,
) -> String? {
  let _jo0 = ffi_get_open_ai_client_generated_create_agent_session_sse_elem_id(
    self,
  )
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `AiOpenai`.
#external
pub type OpenAiClientGeneratedCreateChatCompletionSseElem

///|
/// Read the `event` field of `OpenAiClientGeneratedCreateChatCompletionSseElem`.
///
/// - **Extension**: Generated data-record field getter for `@effect/ai-openai/OpenAiClientGenerated.OpenAiClientGenerated.createChatCompletionSse` (`event: string`).
pub fn OpenAiClientGeneratedCreateChatCompletionSseElem::event(
  self : OpenAiClientGeneratedCreateChatCompletionSseElem,
) -> String {
  ffi_get_open_ai_client_generated_create_chat_completion_sse_elem_event(self)
}

///|
/// Read the `id` field of `OpenAiClientGeneratedCreateChatCompletionSseElem`.
///
/// - **Extension**: Generated data-record field getter for `@effect/ai-openai/OpenAiClientGenerated.OpenAiClientGenerated.createChatCompletionSse` (`id?: string | undefined`).
pub fn OpenAiClientGeneratedCreateChatCompletionSseElem::id(
  self : OpenAiClientGeneratedCreateChatCompletionSseElem,
) -> String? {
  let _jo0 = ffi_get_open_ai_client_generated_create_chat_completion_sse_elem_id(
    self,
  )
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `AiOpenai`.
#external
pub type OpenAiClientGeneratedCreateImageEditSseElem

///|
/// Read the `event` field of `OpenAiClientGeneratedCreateImageEditSseElem`.
///
/// - **Extension**: Generated data-record field getter for `@effect/ai-openai/OpenAiClientGenerated.OpenAiClientGenerated.createImageEditSse` (`event: string`).
pub fn OpenAiClientGeneratedCreateImageEditSseElem::event(
  self : OpenAiClientGeneratedCreateImageEditSseElem,
) -> String {
  ffi_get_open_ai_client_generated_create_image_edit_sse_elem_event(self)
}

///|
/// Read the `id` field of `OpenAiClientGeneratedCreateImageEditSseElem`.
///
/// - **Extension**: Generated data-record field getter for `@effect/ai-openai/OpenAiClientGenerated.OpenAiClientGenerated.createImageEditSse` (`id?: string | undefined`).
pub fn OpenAiClientGeneratedCreateImageEditSseElem::id(
  self : OpenAiClientGeneratedCreateImageEditSseElem,
) -> String? {
  let _jo0 = ffi_get_open_ai_client_generated_create_image_edit_sse_elem_id(
    self,
  )
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `AiOpenai`.
#external
pub type OpenAiClientGeneratedCreateImageSseElem

///|
/// Read the `event` field of `OpenAiClientGeneratedCreateImageSseElem`.
///
/// - **Extension**: Generated data-record field getter for `@effect/ai-openai/OpenAiClientGenerated.OpenAiClientGenerated.createImageSse` (`event: string`).
pub fn OpenAiClientGeneratedCreateImageSseElem::event(
  self : OpenAiClientGeneratedCreateImageSseElem,
) -> String {
  ffi_get_open_ai_client_generated_create_image_sse_elem_event(self)
}

///|
/// Read the `id` field of `OpenAiClientGeneratedCreateImageSseElem`.
///
/// - **Extension**: Generated data-record field getter for `@effect/ai-openai/OpenAiClientGenerated.OpenAiClientGenerated.createImageSse` (`id?: string | undefined`).
pub fn OpenAiClientGeneratedCreateImageSseElem::id(
  self : OpenAiClientGeneratedCreateImageSseElem,
) -> String? {
  let _jo0 = ffi_get_open_ai_client_generated_create_image_sse_elem_id(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `AiOpenai`.
#external
pub type OpenAiClientGeneratedCreateResponseSseElem

///|
/// Read the `event` field of `OpenAiClientGeneratedCreateResponseSseElem`.
///
/// - **Extension**: Generated data-record field getter for `@effect/ai-openai/OpenAiClientGenerated.OpenAiClientGenerated.createResponseSse` (`event: string`).
pub fn OpenAiClientGeneratedCreateResponseSseElem::event(
  self : OpenAiClientGeneratedCreateResponseSseElem,
) -> String {
  ffi_get_open_ai_client_generated_create_response_sse_elem_event(self)
}

///|
/// Read the `id` field of `OpenAiClientGeneratedCreateResponseSseElem`.
///
/// - **Extension**: Generated data-record field getter for `@effect/ai-openai/OpenAiClientGenerated.OpenAiClientGenerated.createResponseSse` (`id?: string | undefined`).
pub fn OpenAiClientGeneratedCreateResponseSseElem::id(
  self : OpenAiClientGeneratedCreateResponseSseElem,
) -> String? {
  let _jo0 = ffi_get_open_ai_client_generated_create_response_sse_elem_id(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `AiOpenai`.
#external
pub type OpenAiClientGeneratedCreateRunSseElem

///|
/// Read the `event` field of `OpenAiClientGeneratedCreateRunSseElem`.
///
/// - **Extension**: Generated data-record field getter for `@effect/ai-openai/OpenAiClientGenerated.OpenAiClientGenerated.createRunSse` (`event: string`).
pub fn OpenAiClientGeneratedCreateRunSseElem::event(
  self : OpenAiClientGeneratedCreateRunSseElem,
) -> String {
  ffi_get_open_ai_client_generated_create_run_sse_elem_event(self)
}

///|
/// Read the `id` field of `OpenAiClientGeneratedCreateRunSseElem`.
///
/// - **Extension**: Generated data-record field getter for `@effect/ai-openai/OpenAiClientGenerated.OpenAiClientGenerated.createRunSse` (`id?: string | undefined`).
pub fn OpenAiClientGeneratedCreateRunSseElem::id(
  self : OpenAiClientGeneratedCreateRunSseElem,
) -> String? {
  let _jo0 = ffi_get_open_ai_client_generated_create_run_sse_elem_id(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `AiOpenai`.
#external
pub type OpenAiClientGeneratedCreateSpeechSseElem

///|
/// Read the `event` field of `OpenAiClientGeneratedCreateSpeechSseElem`.
///
/// - **Extension**: Generated data-record field getter for `@effect/ai-openai/OpenAiClientGenerated.OpenAiClientGenerated.createSpeechSse` (`event: string`).
pub fn OpenAiClientGeneratedCreateSpeechSseElem::event(
  self : OpenAiClientGeneratedCreateSpeechSseElem,
) -> String {
  ffi_get_open_ai_client_generated_create_speech_sse_elem_event(self)
}

///|
/// Read the `id` field of `OpenAiClientGeneratedCreateSpeechSseElem`.
///
/// - **Extension**: Generated data-record field getter for `@effect/ai-openai/OpenAiClientGenerated.OpenAiClientGenerated.createSpeechSse` (`id?: string | undefined`).
pub fn OpenAiClientGeneratedCreateSpeechSseElem::id(
  self : OpenAiClientGeneratedCreateSpeechSseElem,
) -> String? {
  let _jo0 = ffi_get_open_ai_client_generated_create_speech_sse_elem_id(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `AiOpenai`.
#external
pub type OpenAiClientGeneratedCreateThreadAndRunSseElem

///|
/// Read the `event` field of `OpenAiClientGeneratedCreateThreadAndRunSseElem`.
///
/// - **Extension**: Generated data-record field getter for `@effect/ai-openai/OpenAiClientGenerated.OpenAiClientGenerated.createThreadAndRunSse` (`event: string`).
pub fn OpenAiClientGeneratedCreateThreadAndRunSseElem::event(
  self : OpenAiClientGeneratedCreateThreadAndRunSseElem,
) -> String {
  ffi_get_open_ai_client_generated_create_thread_and_run_sse_elem_event(self)
}

///|
/// Read the `id` field of `OpenAiClientGeneratedCreateThreadAndRunSseElem`.
///
/// - **Extension**: Generated data-record field getter for `@effect/ai-openai/OpenAiClientGenerated.OpenAiClientGenerated.createThreadAndRunSse` (`id?: string | undefined`).
pub fn OpenAiClientGeneratedCreateThreadAndRunSseElem::id(
  self : OpenAiClientGeneratedCreateThreadAndRunSseElem,
) -> String? {
  let _jo0 = ffi_get_open_ai_client_generated_create_thread_and_run_sse_elem_id(
    self,
  )
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `AiOpenai`.
#external
pub type OpenAiClientGeneratedCreateTranscriptionSseElem

///|
/// Read the `event` field of `OpenAiClientGeneratedCreateTranscriptionSseElem`.
///
/// - **Extension**: Generated data-record field getter for `@effect/ai-openai/OpenAiClientGenerated.OpenAiClientGenerated.createTranscriptionSse` (`event: string`).
pub fn OpenAiClientGeneratedCreateTranscriptionSseElem::event(
  self : OpenAiClientGeneratedCreateTranscriptionSseElem,
) -> String {
  ffi_get_open_ai_client_generated_create_transcription_sse_elem_event(self)
}

///|
/// Read the `id` field of `OpenAiClientGeneratedCreateTranscriptionSseElem`.
///
/// - **Extension**: Generated data-record field getter for `@effect/ai-openai/OpenAiClientGenerated.OpenAiClientGenerated.createTranscriptionSse` (`id?: string | undefined`).
pub fn OpenAiClientGeneratedCreateTranscriptionSseElem::id(
  self : OpenAiClientGeneratedCreateTranscriptionSseElem,
) -> String? {
  let _jo0 = ffi_get_open_ai_client_generated_create_transcription_sse_elem_id(
    self,
  )
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `AiOpenai`.
#external
pub type OpenAiClientGeneratedListAgentSessionEventsSseElem

///|
/// Read the `event` field of `OpenAiClientGeneratedListAgentSessionEventsSseElem`.
///
/// - **Extension**: Generated data-record field getter for `@effect/ai-openai/OpenAiClientGenerated.OpenAiClientGenerated.listAgentSessionEventsSse` (`event: string`).
pub fn OpenAiClientGeneratedListAgentSessionEventsSseElem::event(
  self : OpenAiClientGeneratedListAgentSessionEventsSseElem,
) -> String {
  ffi_get_open_ai_client_generated_list_agent_session_events_sse_elem_event(
    self,
  )
}

///|
/// Read the `id` field of `OpenAiClientGeneratedListAgentSessionEventsSseElem`.
///
/// - **Extension**: Generated data-record field getter for `@effect/ai-openai/OpenAiClientGenerated.OpenAiClientGenerated.listAgentSessionEventsSse` (`id?: string | undefined`).
pub fn OpenAiClientGeneratedListAgentSessionEventsSseElem::id(
  self : OpenAiClientGeneratedListAgentSessionEventsSseElem,
) -> String? {
  let _jo0 = ffi_get_open_ai_client_generated_list_agent_session_events_sse_elem_id(
    self,
  )
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `AiOpenai`.
#external
pub type OpenAiClientGeneratedOptions

///|
/// Construct a `OpenAiClientGeneratedOptions` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn OpenAiClientGeneratedOptions::from_json(
  json : Json,
) -> OpenAiClientGeneratedOptions {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `AiOpenai`.
#external
pub type OpenAiClientGeneratedOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `AiOpenai`.
#external
pub type OpenAiClientGeneratedSubmitToolOuputsToRunSseElem

///|
/// Read the `event` field of `OpenAiClientGeneratedSubmitToolOuputsToRunSseElem`.
///
/// - **Extension**: Generated data-record field getter for `@effect/ai-openai/OpenAiClientGenerated.OpenAiClientGenerated.submitToolOuputsToRunSse` (`event: string`).
pub fn OpenAiClientGeneratedSubmitToolOuputsToRunSseElem::event(
  self : OpenAiClientGeneratedSubmitToolOuputsToRunSseElem,
) -> String {
  ffi_get_open_ai_client_generated_submit_tool_ouputs_to_run_sse_elem_event(
    self,
  )
}

///|
/// Read the `id` field of `OpenAiClientGeneratedSubmitToolOuputsToRunSseElem`.
///
/// - **Extension**: Generated data-record field getter for `@effect/ai-openai/OpenAiClientGenerated.OpenAiClientGenerated.submitToolOuputsToRunSse` (`id?: string | undefined`).
pub fn OpenAiClientGeneratedSubmitToolOuputsToRunSseElem::id(
  self : OpenAiClientGeneratedSubmitToolOuputsToRunSseElem,
) -> String? {
  let _jo0 = ffi_get_open_ai_client_generated_submit_tool_ouputs_to_run_sse_elem_id(
    self,
  )
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `AiOpenai`.
#external
pub type OpenAiClientOptions

///|
/// Construct a `OpenAiClientOptions` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn OpenAiClientOptions::from_json(json : Json) -> OpenAiClientOptions {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `AiOpenai`.
#external
pub type OpenAiEmbeddingModelArgs0

///|
/// Construct a `OpenAiEmbeddingModelArgs0` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn OpenAiEmbeddingModelArgs0::from_json(
  json : Json,
) -> OpenAiEmbeddingModelArgs0 {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `AiOpenai`.
#external
pub type OpenAiEmbeddingModelModel

///|
/// - **Extension**: Generated opaque handle for `AiOpenai`.
#external
pub type OpenAiEmbeddingModelOptions

///|
/// Construct a `OpenAiEmbeddingModelOptions` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn OpenAiEmbeddingModelOptions::from_json(
  json : Json,
) -> OpenAiEmbeddingModelOptions {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `AiOpenai`.
#external
pub type OpenAiLanguageModelArgs0

///|
/// Construct a `OpenAiLanguageModelArgs0` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn OpenAiLanguageModelArgs0::from_json(
  json : Json,
) -> OpenAiLanguageModelArgs0 {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `AiOpenai`.
#external
pub type OpenAiLanguageModelModel

///|
/// - **Extension**: Generated opaque handle for `AiOpenai`.
#external
pub type OpenAiLanguageModelOptions

///|
/// Construct a `OpenAiLanguageModelOptions` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn OpenAiLanguageModelOptions::from_json(
  json : Json,
) -> OpenAiLanguageModelOptions {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `AiOpenai`.
#external
pub type OpenAiSocketCreateResponseStreamResult

///|
/// - **Extension**: Generated opaque handle for `AiOpenai`.
#external
pub type OpenAiTelemetryAttributeOptions

///|
/// Construct a `OpenAiTelemetryAttributeOptions` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn OpenAiTelemetryAttributeOptions::from_json(
  json : Json,
) -> OpenAiTelemetryAttributeOptions {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `AiOpenai`.
#external
pub type OpenAiToolArgs

///|
/// Construct a `OpenAiToolArgs` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn OpenAiToolArgs::from_json(json : Json) -> OpenAiToolArgs {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `AiOpenai`.
#external
pub type OpenAiWorkloadIdentityMakeResult

///|
/// - **Extension**: Generated opaque handle for `AiOpenai`.
#external
pub type OpenAiWorkloadIdentityOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `AiOpenai`.
#external
pub type ProviderDefined

///|
/// - **Extension**: Generated opaque handle for `AiOpenai`.
#external
pub type Service

///|
/// - **Extension**: Generated opaque handle for `AiOpenai`.
#external
pub type WithOptionalResponse
