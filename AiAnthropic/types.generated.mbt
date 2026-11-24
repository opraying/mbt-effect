// Generated auxiliary types and named string-union enums by scripts/gen-effect.mjs for AiAnthropic. Do not edit.

///|
/// - **Extension**: Generated opaque handle for `AiAnthropic`.
#external
pub type AnthropicClientCreateMessageResult

///|
/// - **Extension**: Generated opaque handle for `AiAnthropic`.
#external
pub type AnthropicClientError

///|
/// Read the `request` field of `AnthropicClientError`.
///
/// - **Upstream**: `@effect/ai-anthropic/Generated.AnthropicClientError.request`
/// - **TS Signature**: `request: HttpClientRequest`
/// - **API Docs**: https://effect.website/docs/v4/api/ai-anthropic/Generated#AnthropicClientError
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/ai/anthropic/src/Generated.ts#L22750
pub fn AnthropicClientError::request(
  self : AnthropicClientError,
) -> @Http.HttpClientRequest {
  ffi_get_anthropic_client_error_request(self).cast()
}

///|
/// Read the `response` field of `AnthropicClientError`.
///
/// - **Upstream**: `@effect/ai-anthropic/Generated.AnthropicClientError.response`
/// - **TS Signature**: `response: HttpClientResponse`
/// - **API Docs**: https://effect.website/docs/v4/api/ai-anthropic/Generated#AnthropicClientError
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/ai/anthropic/src/Generated.ts#L22751
pub fn AnthropicClientError::response(
  self : AnthropicClientError,
) -> @Http.HttpClientResponse {
  ffi_get_anthropic_client_error_response(self).cast()
}

///|
/// - **Extension**: Generated opaque handle for `AiAnthropic`.
#external
pub type AnthropicClientOptions

///|
/// Construct a `AnthropicClientOptions` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn AnthropicClientOptions::from_json(json : Json) -> AnthropicClientOptions {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `AiAnthropic`.
#external
pub type AnthropicClientStreamRequestOut

///|
/// - **Extension**: Generated opaque handle for `AiAnthropic`.
#external
pub type AnthropicLanguageModelArgs0

///|
/// Construct a `AnthropicLanguageModelArgs0` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn AnthropicLanguageModelArgs0::from_json(
  json : Json,
) -> AnthropicLanguageModelArgs0 {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `AiAnthropic`.
#external
pub type AnthropicLanguageModelOptions

///|
/// Construct a `AnthropicLanguageModelOptions` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn AnthropicLanguageModelOptions::from_json(
  json : Json,
) -> AnthropicLanguageModelOptions {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `AiAnthropic`.
#external
pub type AnthropicTelemetryAttributeOptions

///|
/// Construct a `AnthropicTelemetryAttributeOptions` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn AnthropicTelemetryAttributeOptions::from_json(
  json : Json,
) -> AnthropicTelemetryAttributeOptions {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `AiAnthropic`.
#external
pub type AnthropicWorkloadIdentityMakeResult

///|
/// - **Extension**: Generated opaque handle for `AiAnthropic`.
#external
pub type AnthropicWorkloadIdentityOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `AiAnthropic`.
#external
pub type GeneratedOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `AiAnthropic`.
#external
pub type MessageStreamEvent

///|
/// - **Extension**: Generated opaque handle for `AiAnthropic`.
#external
pub type ProviderDefined

///|
/// - **Extension**: Generated opaque handle for `AiAnthropic`.
#external
pub type Service
