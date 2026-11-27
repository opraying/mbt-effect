// AG-UI schema constants and protocol version (`effect/ai/AgUiSchema`).

///|
fn ag_ui_schema_prop(name : String) -> @ffi.Js {
  ffi_ai_module_prop(
    @ffi.js(fn(opts : @ffi.Js) { ffi_ag_ui_server_agent(opts) }),
    "effect/ai/AgUiSchema",
    name,
  )
}

///|
fn ag_ui_schema_export(
  name : String,
) -> @Schema.Schema[@Schema.Unknown, @Schema.Unknown] {
  @Schema.unsafe_from_js(ag_ui_schema_prop(name))
}

///|
/// Return the supported AG-UI protocol version string (`"1.0"`).
///
/// - **Upstream**: `effect/ai/AgUiSchema.protocolVersion`
pub fn ag_ui_schema_protocol_version() -> String {
  ag_ui_schema_prop("protocolVersion").cast()
}

///|
/// Return the `ActivityDeltaEvent` schema (`effect/ai/AgUiSchema.ActivityDeltaEvent`).
///
/// - **Upstream**: `effect/ai/AgUiSchema.ActivityDeltaEvent`
pub fn ag_ui_schema_activity_delta_event() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  ag_ui_schema_export("ActivityDeltaEvent")
}

///|
/// Return the `ActivityMessage` schema (`effect/ai/AgUiSchema.ActivityMessage`).
///
/// - **Upstream**: `effect/ai/AgUiSchema.ActivityMessage`
pub fn ag_ui_schema_activity_message() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  ag_ui_schema_export("ActivityMessage")
}

///|
/// Return the `ActivitySnapshotEvent` schema (`effect/ai/AgUiSchema.ActivitySnapshotEvent`).
///
/// - **Upstream**: `effect/ai/AgUiSchema.ActivitySnapshotEvent`
pub fn ag_ui_schema_activity_snapshot_event() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  ag_ui_schema_export("ActivitySnapshotEvent")
}

///|
/// Return the `AssistantMessage` schema (`effect/ai/AgUiSchema.AssistantMessage`).
///
/// - **Upstream**: `effect/ai/AgUiSchema.AssistantMessage`
pub fn ag_ui_schema_assistant_message() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  ag_ui_schema_export("AssistantMessage")
}

///|
/// Return the `AudioPart` schema (`effect/ai/AgUiSchema.AudioPart`).
///
/// - **Upstream**: `effect/ai/AgUiSchema.AudioPart`
pub fn ag_ui_schema_audio_part() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  ag_ui_schema_export("AudioPart")
}

///|
/// Return the `ContentPart` schema (`effect/ai/AgUiSchema.ContentPart`).
///
/// - **Upstream**: `effect/ai/AgUiSchema.ContentPart`
pub fn ag_ui_schema_content_part() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  ag_ui_schema_export("ContentPart")
}

///|
/// Return the `CustomEvent` schema (`effect/ai/AgUiSchema.CustomEvent`).
///
/// - **Upstream**: `effect/ai/AgUiSchema.CustomEvent`
pub fn ag_ui_schema_custom_event() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  ag_ui_schema_export("CustomEvent")
}

///|
/// Return the `DataSource` schema (`effect/ai/AgUiSchema.DataSource`).
///
/// - **Upstream**: `effect/ai/AgUiSchema.DataSource`
pub fn ag_ui_schema_data_source() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  ag_ui_schema_export("DataSource")
}

///|
/// Return the `DeveloperMessage` schema (`effect/ai/AgUiSchema.DeveloperMessage`).
///
/// - **Upstream**: `effect/ai/AgUiSchema.DeveloperMessage`
pub fn ag_ui_schema_developer_message() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  ag_ui_schema_export("DeveloperMessage")
}

///|
/// Return the `DocumentPart` schema (`effect/ai/AgUiSchema.DocumentPart`).
///
/// - **Upstream**: `effect/ai/AgUiSchema.DocumentPart`
pub fn ag_ui_schema_document_part() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  ag_ui_schema_export("DocumentPart")
}

///|
/// Return the `Event` union schema (`effect/ai/AgUiSchema.Event`).
///
/// - **Upstream**: `effect/ai/AgUiSchema.Event`
pub fn ag_ui_schema_event() -> @Schema.Schema[@Schema.Unknown, @Schema.Unknown] {
  ag_ui_schema_export("Event")
}

///|
/// Return the `FileSource` schema (`effect/ai/AgUiSchema.FileSource`).
///
/// - **Upstream**: `effect/ai/AgUiSchema.FileSource`
pub fn ag_ui_schema_file_source() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  ag_ui_schema_export("FileSource")
}

///|
/// Return the `ImagePart` schema (`effect/ai/AgUiSchema.ImagePart`).
///
/// - **Upstream**: `effect/ai/AgUiSchema.ImagePart`
pub fn ag_ui_schema_image_part() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  ag_ui_schema_export("ImagePart")
}

///|
/// Return the `Interrupt` schema (`effect/ai/AgUiSchema.Interrupt`).
///
/// - **Upstream**: `effect/ai/AgUiSchema.Interrupt`
pub fn ag_ui_schema_interrupt() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  ag_ui_schema_export("Interrupt")
}

///|
/// Return the `JsonPatchOperation` schema (`effect/ai/AgUiSchema.JsonPatchOperation`).
///
/// - **Upstream**: `effect/ai/AgUiSchema.JsonPatchOperation`
pub fn ag_ui_schema_json_patch_operation() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  ag_ui_schema_export("JsonPatchOperation")
}

///|
/// Return the `Message` union schema (`effect/ai/AgUiSchema.Message`).
///
/// - **Upstream**: `effect/ai/AgUiSchema.Message`
pub fn ag_ui_schema_message() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  ag_ui_schema_export("Message")
}

///|
/// Return the `MessagesSnapshotEvent` schema (`effect/ai/AgUiSchema.MessagesSnapshotEvent`).
///
/// - **Upstream**: `effect/ai/AgUiSchema.MessagesSnapshotEvent`
pub fn ag_ui_schema_messages_snapshot_event() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  ag_ui_schema_export("MessagesSnapshotEvent")
}

///|
/// Return the `Metadata` record schema (`effect/ai/AgUiSchema.Metadata`).
///
/// - **Upstream**: `effect/ai/AgUiSchema.Metadata`
pub fn ag_ui_schema_metadata() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  ag_ui_schema_export("Metadata")
}

///|
/// Return the `PartSource` schema (`effect/ai/AgUiSchema.PartSource`).
///
/// - **Upstream**: `effect/ai/AgUiSchema.PartSource`
pub fn ag_ui_schema_part_source() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  ag_ui_schema_export("PartSource")
}

///|
/// Return the `RawEvent` schema (`effect/ai/AgUiSchema.RawEvent`).
///
/// - **Upstream**: `effect/ai/AgUiSchema.RawEvent`
pub fn ag_ui_schema_raw_event() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  ag_ui_schema_export("RawEvent")
}

///|
/// Return the `ReasoningEncryptedValueEvent` schema (`effect/ai/AgUiSchema.ReasoningEncryptedValueEvent`).
///
/// - **Upstream**: `effect/ai/AgUiSchema.ReasoningEncryptedValueEvent`
pub fn ag_ui_schema_reasoning_encrypted_value_event() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  ag_ui_schema_export("ReasoningEncryptedValueEvent")
}

///|
/// Return the `ReasoningEndEvent` schema (`effect/ai/AgUiSchema.ReasoningEndEvent`).
///
/// - **Upstream**: `effect/ai/AgUiSchema.ReasoningEndEvent`
pub fn ag_ui_schema_reasoning_end_event() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  ag_ui_schema_export("ReasoningEndEvent")
}

///|
/// Return the `ReasoningMessage` schema (`effect/ai/AgUiSchema.ReasoningMessage`).
///
/// - **Upstream**: `effect/ai/AgUiSchema.ReasoningMessage`
pub fn ag_ui_schema_reasoning_message() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  ag_ui_schema_export("ReasoningMessage")
}

///|
/// Return the `ReasoningMessageChunkEvent` schema (`effect/ai/AgUiSchema.ReasoningMessageChunkEvent`).
///
/// - **Upstream**: `effect/ai/AgUiSchema.ReasoningMessageChunkEvent`
pub fn ag_ui_schema_reasoning_message_chunk_event() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  ag_ui_schema_export("ReasoningMessageChunkEvent")
}

///|
/// Return the `ReasoningMessageContentEvent` schema (`effect/ai/AgUiSchema.ReasoningMessageContentEvent`).
///
/// - **Upstream**: `effect/ai/AgUiSchema.ReasoningMessageContentEvent`
pub fn ag_ui_schema_reasoning_message_content_event() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  ag_ui_schema_export("ReasoningMessageContentEvent")
}

///|
/// Return the `ReasoningMessageEndEvent` schema (`effect/ai/AgUiSchema.ReasoningMessageEndEvent`).
///
/// - **Upstream**: `effect/ai/AgUiSchema.ReasoningMessageEndEvent`
pub fn ag_ui_schema_reasoning_message_end_event() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  ag_ui_schema_export("ReasoningMessageEndEvent")
}

///|
/// Return the `ReasoningMessageStartEvent` schema (`effect/ai/AgUiSchema.ReasoningMessageStartEvent`).
///
/// - **Upstream**: `effect/ai/AgUiSchema.ReasoningMessageStartEvent`
pub fn ag_ui_schema_reasoning_message_start_event() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  ag_ui_schema_export("ReasoningMessageStartEvent")
}

///|
/// Return the `ReasoningStartEvent` schema (`effect/ai/AgUiSchema.ReasoningStartEvent`).
///
/// - **Upstream**: `effect/ai/AgUiSchema.ReasoningStartEvent`
pub fn ag_ui_schema_reasoning_start_event() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  ag_ui_schema_export("ReasoningStartEvent")
}

///|
/// Return the `ResumeEntry` schema (`effect/ai/AgUiSchema.ResumeEntry`).
///
/// - **Upstream**: `effect/ai/AgUiSchema.ResumeEntry`
pub fn ag_ui_schema_resume_entry() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  ag_ui_schema_export("ResumeEntry")
}

///|
/// Return the `RunAgentInput` schema (`effect/ai/AgUiSchema.RunAgentInput`).
///
/// - **Upstream**: `effect/ai/AgUiSchema.RunAgentInput`
pub fn ag_ui_schema_run_agent_input() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  ag_ui_schema_export("RunAgentInput")
}

///|
/// Return the `RunErrorEvent` schema (`effect/ai/AgUiSchema.RunErrorEvent`).
///
/// - **Upstream**: `effect/ai/AgUiSchema.RunErrorEvent`
pub fn ag_ui_schema_run_error_event() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  ag_ui_schema_export("RunErrorEvent")
}

///|
/// Return the `RunFinishedEvent` schema (`effect/ai/AgUiSchema.RunFinishedEvent`).
///
/// - **Upstream**: `effect/ai/AgUiSchema.RunFinishedEvent`
pub fn ag_ui_schema_run_finished_event() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  ag_ui_schema_export("RunFinishedEvent")
}

///|
/// Return the `RunFinishedOutcome` schema (`effect/ai/AgUiSchema.RunFinishedOutcome`).
///
/// - **Upstream**: `effect/ai/AgUiSchema.RunFinishedOutcome`
pub fn ag_ui_schema_run_finished_outcome() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  ag_ui_schema_export("RunFinishedOutcome")
}

///|
/// Return the `RunStartedEvent` schema (`effect/ai/AgUiSchema.RunStartedEvent`).
///
/// - **Upstream**: `effect/ai/AgUiSchema.RunStartedEvent`
pub fn ag_ui_schema_run_started_event() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  ag_ui_schema_export("RunStartedEvent")
}

///|
/// Return the `StateDeltaEvent` schema (`effect/ai/AgUiSchema.StateDeltaEvent`).
///
/// - **Upstream**: `effect/ai/AgUiSchema.StateDeltaEvent`
pub fn ag_ui_schema_state_delta_event() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  ag_ui_schema_export("StateDeltaEvent")
}

///|
/// Return the `StateSnapshotEvent` schema (`effect/ai/AgUiSchema.StateSnapshotEvent`).
///
/// - **Upstream**: `effect/ai/AgUiSchema.StateSnapshotEvent`
pub fn ag_ui_schema_state_snapshot_event() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  ag_ui_schema_export("StateSnapshotEvent")
}

///|
/// Return the `StepFinishedEvent` schema (`effect/ai/AgUiSchema.StepFinishedEvent`).
///
/// - **Upstream**: `effect/ai/AgUiSchema.StepFinishedEvent`
pub fn ag_ui_schema_step_finished_event() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  ag_ui_schema_export("StepFinishedEvent")
}

///|
/// Return the `StepStartedEvent` schema (`effect/ai/AgUiSchema.StepStartedEvent`).
///
/// - **Upstream**: `effect/ai/AgUiSchema.StepStartedEvent`
pub fn ag_ui_schema_step_started_event() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  ag_ui_schema_export("StepStartedEvent")
}

///|
/// Return the `SubagentErrorEvent` schema (`effect/ai/AgUiSchema.SubagentErrorEvent`).
///
/// - **Upstream**: `effect/ai/AgUiSchema.SubagentErrorEvent`
pub fn ag_ui_schema_subagent_error_event() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  ag_ui_schema_export("SubagentErrorEvent")
}

///|
/// Return the `SubagentFinishedEvent` schema (`effect/ai/AgUiSchema.SubagentFinishedEvent`).
///
/// - **Upstream**: `effect/ai/AgUiSchema.SubagentFinishedEvent`
pub fn ag_ui_schema_subagent_finished_event() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  ag_ui_schema_export("SubagentFinishedEvent")
}

///|
/// Return the `SubagentStartedEvent` schema (`effect/ai/AgUiSchema.SubagentStartedEvent`).
///
/// - **Upstream**: `effect/ai/AgUiSchema.SubagentStartedEvent`
pub fn ag_ui_schema_subagent_started_event() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  ag_ui_schema_export("SubagentStartedEvent")
}

///|
/// Return the `SystemMessage` schema (`effect/ai/AgUiSchema.SystemMessage`).
///
/// - **Upstream**: `effect/ai/AgUiSchema.SystemMessage`
pub fn ag_ui_schema_system_message() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  ag_ui_schema_export("SystemMessage")
}

///|
/// Return the `TextMessageChunkEvent` schema (`effect/ai/AgUiSchema.TextMessageChunkEvent`).
///
/// - **Upstream**: `effect/ai/AgUiSchema.TextMessageChunkEvent`
pub fn ag_ui_schema_text_message_chunk_event() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  ag_ui_schema_export("TextMessageChunkEvent")
}

///|
/// Return the `TextMessageContentEvent` schema (`effect/ai/AgUiSchema.TextMessageContentEvent`).
///
/// - **Upstream**: `effect/ai/AgUiSchema.TextMessageContentEvent`
pub fn ag_ui_schema_text_message_content_event() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  ag_ui_schema_export("TextMessageContentEvent")
}

///|
/// Return the `TextMessageEndEvent` schema (`effect/ai/AgUiSchema.TextMessageEndEvent`).
///
/// - **Upstream**: `effect/ai/AgUiSchema.TextMessageEndEvent`
pub fn ag_ui_schema_text_message_end_event() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  ag_ui_schema_export("TextMessageEndEvent")
}

///|
/// Return the `TextMessageRole` literal union schema (`effect/ai/AgUiSchema.TextMessageRole`).
///
/// - **Upstream**: `effect/ai/AgUiSchema.TextMessageRole`
pub fn ag_ui_schema_text_message_role() -> @Schema.Schema[String, String] {
  @Schema.unsafe_from_js(ag_ui_schema_prop("TextMessageRole"))
}

///|
/// Return the `TextMessageStartEvent` schema (`effect/ai/AgUiSchema.TextMessageStartEvent`).
///
/// - **Upstream**: `effect/ai/AgUiSchema.TextMessageStartEvent`
pub fn ag_ui_schema_text_message_start_event() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  ag_ui_schema_export("TextMessageStartEvent")
}

///|
/// Return the `TextPart` schema (`effect/ai/AgUiSchema.TextPart`).
///
/// - **Upstream**: `effect/ai/AgUiSchema.TextPart`
pub fn ag_ui_schema_text_part() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  ag_ui_schema_export("TextPart")
}

///|
/// Return the `TokenUsage` schema (`effect/ai/AgUiSchema.TokenUsage`).
///
/// - **Upstream**: `effect/ai/AgUiSchema.TokenUsage`
pub fn ag_ui_schema_token_usage() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  ag_ui_schema_export("TokenUsage")
}

///|
/// Return the `Tool` schema (`effect/ai/AgUiSchema.Tool`).
///
/// - **Upstream**: `effect/ai/AgUiSchema.Tool`
pub fn ag_ui_schema_tool() -> @Schema.Schema[@Schema.Unknown, @Schema.Unknown] {
  ag_ui_schema_export("Tool")
}

///|
/// Return the `ToolCall` schema (`effect/ai/AgUiSchema.ToolCall`).
///
/// - **Upstream**: `effect/ai/AgUiSchema.ToolCall`
pub fn ag_ui_schema_tool_call() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  ag_ui_schema_export("ToolCall")
}

///|
/// Return the `ToolCallArgsEvent` schema (`effect/ai/AgUiSchema.ToolCallArgsEvent`).
///
/// - **Upstream**: `effect/ai/AgUiSchema.ToolCallArgsEvent`
pub fn ag_ui_schema_tool_call_args_event() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  ag_ui_schema_export("ToolCallArgsEvent")
}

///|
/// Return the `ToolCallChunkEvent` schema (`effect/ai/AgUiSchema.ToolCallChunkEvent`).
///
/// - **Upstream**: `effect/ai/AgUiSchema.ToolCallChunkEvent`
pub fn ag_ui_schema_tool_call_chunk_event() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  ag_ui_schema_export("ToolCallChunkEvent")
}

///|
/// Return the `ToolCallEndEvent` schema (`effect/ai/AgUiSchema.ToolCallEndEvent`).
///
/// - **Upstream**: `effect/ai/AgUiSchema.ToolCallEndEvent`
pub fn ag_ui_schema_tool_call_end_event() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  ag_ui_schema_export("ToolCallEndEvent")
}

///|
/// Return the `ToolCallResultEvent` schema (`effect/ai/AgUiSchema.ToolCallResultEvent`).
///
/// - **Upstream**: `effect/ai/AgUiSchema.ToolCallResultEvent`
pub fn ag_ui_schema_tool_call_result_event() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  ag_ui_schema_export("ToolCallResultEvent")
}

///|
/// Return the `ToolCallStartEvent` schema (`effect/ai/AgUiSchema.ToolCallStartEvent`).
///
/// - **Upstream**: `effect/ai/AgUiSchema.ToolCallStartEvent`
pub fn ag_ui_schema_tool_call_start_event() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  ag_ui_schema_export("ToolCallStartEvent")
}

///|
/// Return the `ToolMessage` schema (`effect/ai/AgUiSchema.ToolMessage`).
///
/// - **Upstream**: `effect/ai/AgUiSchema.ToolMessage`
pub fn ag_ui_schema_tool_message() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  ag_ui_schema_export("ToolMessage")
}

///|
/// Return the `UrlSource` schema (`effect/ai/AgUiSchema.UrlSource`).
///
/// - **Upstream**: `effect/ai/AgUiSchema.UrlSource`
pub fn ag_ui_schema_url_source() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  ag_ui_schema_export("UrlSource")
}

///|
/// Return the `UserMessage` schema (`effect/ai/AgUiSchema.UserMessage`).
///
/// - **Upstream**: `effect/ai/AgUiSchema.UserMessage`
pub fn ag_ui_schema_user_message() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  ag_ui_schema_export("UserMessage")
}

///|
/// Return the `VideoPart` schema (`effect/ai/AgUiSchema.VideoPart`).
///
/// - **Upstream**: `effect/ai/AgUiSchema.VideoPart`
pub fn ag_ui_schema_video_part() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  ag_ui_schema_export("VideoPart")
}
