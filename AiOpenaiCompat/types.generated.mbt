// Generated auxiliary types and named string-union enums by scripts/gen-effect.mjs for AiOpenaiCompat. Do not edit.

///|
/// - **Extension**: Generated opaque handle for `AiOpenaiCompat`.
#external
pub type ChatCompletionRequest

///|
/// - **Extension**: Generated opaque handle for `AiOpenaiCompat`.
#external
pub type ChatCompletionStreamEvent

///|
/// - **Extension**: Generated opaque handle for `AiOpenaiCompat`.
#external
pub type CreateEmbeddingRequest

///|
/// Construct a `CreateEmbeddingRequest` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn CreateEmbeddingRequest::from_json(json : Json) -> CreateEmbeddingRequest {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `AiOpenaiCompat`.
#external
pub type CreateEmbeddingResponse

///|
/// Read the `model` field of `CreateEmbeddingResponse`.
///
/// - **Extension**: Generated data-record field getter for `@effect/ai-openai-compat/OpenAiClient.OpenAiClient.createEmbedding` (`model: string`).
pub fn CreateEmbeddingResponse::model(self : CreateEmbeddingResponse) -> String {
  ffi_get_create_embedding_response_model(self)
}

///|
/// Read the `object` field of `CreateEmbeddingResponse`.
///
/// - **Extension**: Generated data-record field getter for `@effect/ai-openai-compat/OpenAiClient.OpenAiClient.createEmbedding` (`object?: "list" | null | undefined`).
pub fn CreateEmbeddingResponse::object(
  self : CreateEmbeddingResponse,
) -> String? {
  let _jo0 = ffi_get_create_embedding_response_object(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `AiOpenaiCompat`.
#external
pub type OpenAiClientCreateResponseResult

///|
/// - **Extension**: Generated opaque handle for `AiOpenaiCompat`.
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
/// - **Extension**: Generated opaque handle for `AiOpenaiCompat`.
#external
pub type OpenAiClientOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `AiOpenaiCompat`.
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
/// - **Extension**: Generated opaque handle for `AiOpenaiCompat`.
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
/// - **Extension**: Generated opaque handle for `AiOpenaiCompat`.
#external
pub type OpenAiEmbeddingModelOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `AiOpenaiCompat`.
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
/// - **Extension**: Generated opaque handle for `AiOpenaiCompat`.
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
/// - **Extension**: Generated opaque handle for `AiOpenaiCompat`.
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
/// - **Extension**: Generated opaque handle for `AiOpenaiCompat`.
#external
pub type Service
