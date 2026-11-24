// Generated auxiliary types and named string-union enums by scripts/gen-effect.mjs for Chat. Do not edit.

///|
/// - **Extension**: Generated opaque handle for `Chat`.
#external
pub type Button

///|
/// - **Extension**: Generated opaque handle for `Chat`.
#external
pub type ChatAdapter

///|
/// - **Extension**: Generated opaque handle for `Chat`.
#external
pub type ChatAdapterActionsItem

///|
/// - **Extension**: Generated opaque handle for `Chat`.
#external
pub type ChatError

///|
/// - **Extension**: Generated opaque handle for `Chat`.
#external
pub type ChatErrorReason

///|
/// - **Extension**: Generated opaque handle for `Chat`.
#external
pub type ChatEventEvent

///|
/// - **Extension**: Generated opaque handle for `Chat`.
#external
pub type ChatHandlerEvent

///|
/// - **Extension**: Generated opaque handle for `Chat`.
#external
pub type ChatHandlerHandle

///|
/// - **Extension**: Generated opaque handle for `Chat`.
#external
pub type ChatInteractionCommand

///|
/// Construct a `ChatInteractionCommand` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn ChatInteractionCommand::from_json(json : Json) -> ChatInteractionCommand {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Chat`.
#external
pub type ChatInteractionDecodeValueOutValue

///|
/// - **Extension**: Generated opaque handle for `Chat`.
#external
pub type ChatInteractionDeferOut

///|
/// Read the `_tag` field of `ChatInteractionDeferOut`.
///
/// - **Extension**: Generated data-record field getter for `effect/chat/ChatInteraction.defer` (`_tag: "Defer"`).
pub fn ChatInteractionDeferOut::tag(self : ChatInteractionDeferOut) -> String {
  ffi_get_chat_interaction_defer_out_tag(self)
}

///|
/// Read the `visibility` field of `ChatInteractionDeferOut`.
///
/// - **Extension**: Generated data-record field getter for `effect/chat/ChatInteraction.defer` (`visibility: "ephemeral" | "public"`).
pub fn ChatInteractionDeferOut::visibility(
  self : ChatInteractionDeferOut,
) -> String {
  ffi_get_chat_interaction_defer_out_visibility(self)
}

///|
/// - **Extension**: Generated opaque handle for `Chat`.
#external
pub type ChatInteractionEvent

///|
/// Construct a `ChatInteractionEvent` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn ChatInteractionEvent::from_json(json : Json) -> ChatInteractionEvent {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Chat`.
#external
pub type ChatInteractionHandleResult

///|
/// - **Extension**: Generated opaque handle for `Chat`.
#external
pub type ChatInteractionOptions

///|
/// Construct a `ChatInteractionOptions` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn ChatInteractionOptions::from_json(json : Json) -> ChatInteractionOptions {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Chat`.
#external
pub type ChatInteractionOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `Chat`.
#external
pub type ChatInteractionRespondOut

///|
/// Read the `_tag` field of `ChatInteractionRespondOut`.
///
/// - **Extension**: Generated data-record field getter for `effect/chat/ChatInteraction.respond` (`_tag: "Respond"`).
pub fn ChatInteractionRespondOut::tag(
  self : ChatInteractionRespondOut,
) -> String {
  ffi_get_chat_interaction_respond_out_tag(self)
}

///|
/// Read the `markdown` field of `ChatInteractionRespondOut`.
///
/// - **Extension**: Generated data-record field getter for `effect/chat/ChatInteraction.respond` (`markdown: string`).
pub fn ChatInteractionRespondOut::markdown(
  self : ChatInteractionRespondOut,
) -> String {
  ffi_get_chat_interaction_respond_out_markdown(self)
}

///|
/// Read the `visibility` field of `ChatInteractionRespondOut`.
///
/// - **Extension**: Generated data-record field getter for `effect/chat/ChatInteraction.respond` (`visibility: "ephemeral" | "public"`).
pub fn ChatInteractionRespondOut::visibility(
  self : ChatInteractionRespondOut,
) -> String {
  ffi_get_chat_interaction_respond_out_visibility(self)
}

///|
/// - **Extension**: Generated opaque handle for `Chat`.
#external
pub type ChatInteractionValue

///|
/// - **Extension**: Generated opaque handle for `Chat`.
#external
pub type ChatMarkdownOptions

///|
/// Construct a `ChatMarkdownOptions` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn ChatMarkdownOptions::from_json(json : Json) -> ChatMarkdownOptions {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Chat`.
#external
pub type ChatMessageMessage

///|
/// - **Extension**: Generated opaque handle for `Chat`.
#external
pub type ChatResult

///|
/// Read the `stopped` field of `ChatResult`.
///
/// - **Extension**: Generated data-record field getter for `effect/chat/ChatMarkdown.post` (`stopped: boolean`).
pub fn ChatResult::stopped(self : ChatResult) -> Bool {
  @ffi.ffi_to_bool(ffi_get_chat_result_stopped(self))
}

///|
/// - **Extension**: Generated opaque handle for `Chat`.
#external
pub type ChatServiceAttachment

///|
/// Construct a `ChatServiceAttachment` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn ChatServiceAttachment::from_json(json : Json) -> ChatServiceAttachment {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Chat`.
#external
pub type ChatServiceContent

///|
/// Construct a `ChatServiceContent` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn ChatServiceContent::from_json(json : Json) -> ChatServiceContent {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Chat`.
#external
pub type ChatServiceDeferred

///|
/// Construct a `ChatServiceDeferred` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn ChatServiceDeferred::from_json(json : Json) -> ChatServiceDeferred {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Chat`.
#external
pub type ChatServiceFetchMessageResult

///|
/// Read the `id` field of `ChatServiceFetchMessageResult`.
///
/// - **Extension**: Generated data-record field getter for `effect/chat/Chat.Chat.fetchMessage` (`id: string`).
pub fn ChatServiceFetchMessageResult::id(
  self : ChatServiceFetchMessageResult,
) -> String {
  ffi_get_chat_service_fetch_message_result_id(self)
}

///|
/// Read the `text` field of `ChatServiceFetchMessageResult`.
///
/// - **Extension**: Generated data-record field getter for `effect/chat/Chat.Chat.fetchMessage` (`text: string`).
pub fn ChatServiceFetchMessageResult::text(
  self : ChatServiceFetchMessageResult,
) -> String {
  ffi_get_chat_service_fetch_message_result_text(self)
}

///|
/// Read the `timestamp` field of `ChatServiceFetchMessageResult`.
///
/// - **Extension**: Generated data-record field getter for `effect/chat/Chat.Chat.fetchMessage` (`timestamp: Utc`).
pub fn ChatServiceFetchMessageResult::timestamp(
  self : ChatServiceFetchMessageResult,
) -> @Data.Utc {
  ffi_get_chat_service_fetch_message_result_timestamp(self).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Chat`.
#external
pub type ChatServiceHistoryElem

///|
/// Read the `id` field of `ChatServiceHistoryElem`.
///
/// - **Extension**: Generated data-record field getter for `effect/chat/Chat.Chat.history` (`id: string`).
pub fn ChatServiceHistoryElem::id(self : ChatServiceHistoryElem) -> String {
  ffi_get_chat_service_history_elem_id(self)
}

///|
/// Read the `text` field of `ChatServiceHistoryElem`.
///
/// - **Extension**: Generated data-record field getter for `effect/chat/Chat.Chat.history` (`text: string`).
pub fn ChatServiceHistoryElem::text(self : ChatServiceHistoryElem) -> String {
  ffi_get_chat_service_history_elem_text(self)
}

///|
/// Read the `timestamp` field of `ChatServiceHistoryElem`.
///
/// - **Extension**: Generated data-record field getter for `effect/chat/Chat.Chat.history` (`timestamp: Utc`).
pub fn ChatServiceHistoryElem::timestamp(
  self : ChatServiceHistoryElem,
) -> @Data.Utc {
  ffi_get_chat_service_history_elem_timestamp(self).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Chat`.
#external
pub type ChatServiceOpenerResultValue

///|
/// Read the `id` field of `ChatServiceOpenerResultValue`.
///
/// - **Extension**: Generated data-record field getter for `effect/chat/Chat.Chat.opener` (`id: string`).
pub fn ChatServiceOpenerResultValue::id(
  self : ChatServiceOpenerResultValue,
) -> String {
  ffi_get_chat_service_opener_result_value_id(self)
}

///|
/// Read the `text` field of `ChatServiceOpenerResultValue`.
///
/// - **Extension**: Generated data-record field getter for `effect/chat/Chat.Chat.opener` (`text: string`).
pub fn ChatServiceOpenerResultValue::text(
  self : ChatServiceOpenerResultValue,
) -> String {
  ffi_get_chat_service_opener_result_value_text(self)
}

///|
/// Read the `timestamp` field of `ChatServiceOpenerResultValue`.
///
/// - **Extension**: Generated data-record field getter for `effect/chat/Chat.Chat.opener` (`timestamp: Utc`).
pub fn ChatServiceOpenerResultValue::timestamp(
  self : ChatServiceOpenerResultValue,
) -> @Data.Utc {
  ffi_get_chat_service_opener_result_value_timestamp(self).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Chat`.
#external
pub type ChatServiceOptions

///|
/// Construct a `ChatServiceOptions` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn ChatServiceOptions::from_json(json : Json) -> ChatServiceOptions {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Chat`.
#external
pub type ChatServiceStartThreadResult

///|
/// Read the `platform` field of `ChatServiceStartThreadResult`.
///
/// - **Extension**: Generated data-record field getter for `effect/chat/Chat.Chat.startThread` (`platform: string`).
pub fn ChatServiceStartThreadResult::platform(
  self : ChatServiceStartThreadResult,
) -> String {
  ffi_get_chat_service_start_thread_result_platform(self)
}

///|
/// Read the `id` field of `ChatServiceStartThreadResult`.
///
/// - **Extension**: Generated data-record field getter for `effect/chat/Chat.Chat.startThread` (`id: string`).
pub fn ChatServiceStartThreadResult::id(
  self : ChatServiceStartThreadResult,
) -> String {
  ffi_get_chat_service_start_thread_result_id(self)
}

///|
/// - **Extension**: Generated opaque handle for `Chat`.
#external
pub type ChatTestA

///|
/// - **Extension**: Generated opaque handle for `Chat`.
#external
pub type ChatTestB

///|
/// - **Extension**: Generated opaque handle for `Chat`.
#external
pub type ChatTestClickResult

///|
/// - **Extension**: Generated opaque handle for `Chat`.
#external
pub type ChatTestCommandResult

///|
/// Read the `_tag` field of `ChatTestCommandResult`.
///
/// - **Extension**: Generated data-record field getter for `effect/chat/ChatTest.ChatTest.command` (`_tag: "CommandInvoked"`).
pub fn ChatTestCommandResult::tag(self : ChatTestCommandResult) -> String {
  ffi_get_chat_test_command_result_tag(self)
}

///|
/// Read the `id` field of `ChatTestCommandResult`.
///
/// - **Extension**: Generated data-record field getter for `effect/chat/ChatTest.ChatTest.command` (`id: string`).
pub fn ChatTestCommandResult::id(self : ChatTestCommandResult) -> String {
  ffi_get_chat_test_command_result_id(self)
}

///|
/// Read the `text` field of `ChatTestCommandResult`.
///
/// - **Extension**: Generated data-record field getter for `effect/chat/ChatTest.ChatTest.command` (`text: string`).
pub fn ChatTestCommandResult::text(self : ChatTestCommandResult) -> String {
  ffi_get_chat_test_command_result_text(self)
}

///|
/// Read the `userId` field of `ChatTestCommandResult`.
///
/// - **Extension**: Generated data-record field getter for `effect/chat/ChatTest.ChatTest.command` (`userId: string`).
pub fn ChatTestCommandResult::user_id(self : ChatTestCommandResult) -> String {
  ffi_get_chat_test_command_result_user_id(self)
}

///|
/// - **Extension**: Generated opaque handle for `Chat`.
#external
pub type ChatTestConformanceOut

///|
/// - **Extension**: Generated opaque handle for `Chat`.
#external
pub type ChatTestEvent

///|
/// - **Extension**: Generated opaque handle for `Chat`.
#external
pub type ChatTestFrom

///|
/// Construct a `ChatTestFrom` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn ChatTestFrom::from_json(json : Json) -> ChatTestFrom {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Chat`.
#external
pub type ChatTestInteraction

///|
/// Construct a `ChatTestInteraction` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn ChatTestInteraction::from_json(json : Json) -> ChatTestInteraction {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Chat`.
#external
pub type ChatTestInteractResult

///|
/// - **Extension**: Generated opaque handle for `Chat`.
#external
pub type ChatTestMakeThreadResult

///|
/// Read the `platform` field of `ChatTestMakeThreadResult`.
///
/// - **Extension**: Generated data-record field getter for `effect/chat/ChatTest.ChatTest.makeThread` (`platform: string`).
pub fn ChatTestMakeThreadResult::platform(
  self : ChatTestMakeThreadResult,
) -> String {
  ffi_get_chat_test_make_thread_result_platform(self)
}

///|
/// Read the `id` field of `ChatTestMakeThreadResult`.
///
/// - **Extension**: Generated data-record field getter for `effect/chat/ChatTest.ChatTest.makeThread` (`id: string`).
pub fn ChatTestMakeThreadResult::id(self : ChatTestMakeThreadResult) -> String {
  ffi_get_chat_test_make_thread_result_id(self)
}

///|
/// - **Extension**: Generated opaque handle for `Chat`.
#external
pub type ChatTestMessage

///|
/// - **Extension**: Generated opaque handle for `Chat`.
#external
pub type ChatTestMessagesResult

///|
/// - **Extension**: Generated opaque handle for `Chat`.
#external
pub type ChatTestOpened

///|
/// Construct a `ChatTestOpened` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn ChatTestOpened::from_json(json : Json) -> ChatTestOpened {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Chat`.
#external
pub type ChatTestOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `Chat`.
#external
pub type ChatTestSubmitResult

///|
/// Read the `_tag` field of `ChatTestSubmitResult`.
///
/// - **Extension**: Generated data-record field getter for `effect/chat/ChatTest.ChatTest.submit` (`_tag: "ModalSubmitted"`).
pub fn ChatTestSubmitResult::tag(self : ChatTestSubmitResult) -> String {
  ffi_get_chat_test_submit_result_tag(self)
}

///|
/// Read the `id` field of `ChatTestSubmitResult`.
///
/// - **Extension**: Generated data-record field getter for `effect/chat/ChatTest.ChatTest.submit` (`id: string`).
pub fn ChatTestSubmitResult::id(self : ChatTestSubmitResult) -> String {
  ffi_get_chat_test_submit_result_id(self)
}

///|
/// Read the `metadata` field of `ChatTestSubmitResult`.
///
/// - **Extension**: Generated data-record field getter for `effect/chat/ChatTest.ChatTest.submit` (`metadata?: string | undefined`).
pub fn ChatTestSubmitResult::metadata(self : ChatTestSubmitResult) -> String? {
  let _jo0 = ffi_get_chat_test_submit_result_metadata(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `messageId` field of `ChatTestSubmitResult`.
///
/// - **Extension**: Generated data-record field getter for `effect/chat/ChatTest.ChatTest.submit` (`messageId?: string | undefined`).
pub fn ChatTestSubmitResult::message_id(self : ChatTestSubmitResult) -> String? {
  let _jo0 = ffi_get_chat_test_submit_result_message_id(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `userId` field of `ChatTestSubmitResult`.
///
/// - **Extension**: Generated data-record field getter for `effect/chat/ChatTest.ChatTest.submit` (`userId: string`).
pub fn ChatTestSubmitResult::user_id(self : ChatTestSubmitResult) -> String {
  ffi_get_chat_test_submit_result_user_id(self)
}

///|
/// - **Extension**: Generated opaque handle for `Chat`.
#external
pub type ChatTestUserPostsResult

///|
/// - **Extension**: Generated opaque handle for `Chat`.
#external
pub type ChatTestValues

///|
/// Construct a `ChatTestValues` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn ChatTestValues::from_json(json : Json) -> ChatTestValues {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Chat`.
#external
pub type ChatThreadFromStringOutValue

///|
/// Read the `platform` field of `ChatThreadFromStringOutValue`.
///
/// - **Extension**: Generated data-record field getter for `effect/chat/ChatThread.fromString` (`platform: string`).
pub fn ChatThreadFromStringOutValue::platform(
  self : ChatThreadFromStringOutValue,
) -> String {
  ffi_get_chat_thread_from_string_out_value_platform(self)
}

///|
/// Read the `id` field of `ChatThreadFromStringOutValue`.
///
/// - **Extension**: Generated data-record field getter for `effect/chat/ChatThread.fromString` (`id: string`).
pub fn ChatThreadFromStringOutValue::id(
  self : ChatThreadFromStringOutValue,
) -> String {
  ffi_get_chat_thread_from_string_out_value_id(self)
}

///|
/// - **Extension**: Generated opaque handle for `Chat`.
#external
pub type ChatThreadMakeOut

///|
/// Read the `platform` field of `ChatThreadMakeOut`.
///
/// - **Extension**: Generated data-record field getter for `effect/chat/ChatThread.make` (`platform: string`).
pub fn ChatThreadMakeOut::platform(self : ChatThreadMakeOut) -> String {
  ffi_get_chat_thread_make_out_platform(self)
}

///|
/// Read the `id` field of `ChatThreadMakeOut`.
///
/// - **Extension**: Generated data-record field getter for `effect/chat/ChatThread.make` (`id: string`).
pub fn ChatThreadMakeOut::id(self : ChatThreadMakeOut) -> String {
  ffi_get_chat_thread_make_out_id(self)
}

///|
/// - **Extension**: Generated opaque handle for `Chat`.
#external
pub type ChatThreadThat

///|
/// Construct a `ChatThreadThat` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn ChatThreadThat::from_json(json : Json) -> ChatThreadThat {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Chat`.
#external
pub type ChatUiLinkButtonOut

///|
/// Read the `_tag` field of `ChatUiLinkButtonOut`.
///
/// - **Extension**: Generated data-record field getter for `effect/chat/ChatUi.linkButton` (`_tag: "LinkButton"`).
pub fn ChatUiLinkButtonOut::tag(self : ChatUiLinkButtonOut) -> String {
  ffi_get_chat_ui_link_button_out_tag(self)
}

///|
/// Read the `label` field of `ChatUiLinkButtonOut`.
///
/// - **Extension**: Generated data-record field getter for `effect/chat/ChatUi.linkButton` (`label: string`).
pub fn ChatUiLinkButtonOut::label(self : ChatUiLinkButtonOut) -> String {
  ffi_get_chat_ui_link_button_out_label(self)
}

///|
/// Read the `url` field of `ChatUiLinkButtonOut`.
///
/// - **Extension**: Generated data-record field getter for `effect/chat/ChatUi.linkButton` (`url: string`).
pub fn ChatUiLinkButtonOut::url(self : ChatUiLinkButtonOut) -> String {
  ffi_get_chat_ui_link_button_out_url(self)
}

///|
/// - **Extension**: Generated opaque handle for `Chat`.
#external
pub type Choice

///|
/// Read the `kind` field of `Choice`.
///
/// - **Upstream**: `effect/chat/ChatInteraction.Choice.kind`
/// - **TS Signature**: `kind: "choice"`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/chat/ChatInteraction#Choice
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/chat/ChatInteraction.ts#L780
pub fn Choice::kind(self : Choice) -> String {
  ffi_get_choice_kind(self)
}

///|
/// Read the `label` field of `Choice`.
///
/// - **Upstream**: `effect/chat/ChatInteraction.Choice.label`
/// - **TS Signature**: `label: string`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/chat/ChatInteraction#Choice
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/chat/ChatInteraction.ts#L782
pub fn Choice::label(self : Choice) -> String {
  ffi_get_choice_label(self)
}

///|
/// Read the `placeholder` field of `Choice`.
///
/// - **Upstream**: `effect/chat/ChatInteraction.Choice.placeholder`
/// - **TS Signature**: `placeholder?: string | undefined`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/chat/ChatInteraction#Choice
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/chat/ChatInteraction.ts#L870
pub fn Choice::placeholder(self : Choice) -> String? {
  let _jo0 = ffi_get_choice_placeholder(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `Chat`.
#external
pub type ClickReply

///|
/// - **Extension**: Generated opaque handle for `Chat`.
#external
pub type CommandReply

///|
/// - **Extension**: Generated opaque handle for `Chat`.
#external
pub type Descriptor

///|
/// - **Extension**: Generated opaque handle for `Chat`.
#external
pub type FieldErrors

///|
/// Read the `_tag` field of `FieldErrors`.
///
/// - **Upstream**: `effect/chat/ChatInteraction.FieldErrors._tag`
/// - **TS Signature**: `_tag: "Errors"`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/chat/ChatInteraction#FieldErrors
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/chat/ChatInteraction.ts
pub fn FieldErrors::tag(self : FieldErrors) -> String {
  ffi_get_field_errors_tag(self)
}

///|
/// - **Extension**: Generated opaque handle for `Chat`.
#external
pub type HandlerEvent

///|
/// Construct a `HandlerEvent` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn HandlerEvent::from_json(json : Json) -> HandlerEvent {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Chat`.
#external
pub type Modal

///|
/// - **Extension**: Generated opaque handle for `Chat`.
#external
pub type NotAccepted

///|
/// - **Extension**: Generated opaque handle for `Chat`.
#external
pub type Posted

///|
/// Read the `id` field of `Posted`.
///
/// - **Upstream**: `effect/chat/ChatAdapter.Posted.id`
/// - **TS Signature**: `id: string`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/chat/ChatAdapter#Posted
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/chat/ChatAdapter.ts#L138
pub fn Posted::id(self : Posted) -> String {
  ffi_get_posted_id(self)
}

///|
/// Read the `timestamp` field of `Posted`.
///
/// - **Upstream**: `effect/chat/ChatAdapter.Posted.timestamp`
/// - **TS Signature**: `timestamp: Utc`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/chat/ChatAdapter#Posted
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/chat/ChatAdapter.ts#L140
pub fn Posted::timestamp(self : Posted) -> @Data.Utc {
  ffi_get_posted_timestamp(self).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Chat`.
#external
pub type Select

///|
/// - **Extension**: Generated opaque handle for `Chat`.
#external
pub type SelectInput

///|
/// Read the `kind` field of `SelectInput`.
///
/// - **Upstream**: `effect/chat/ChatInteraction.SelectInput.kind`
/// - **TS Signature**: `kind: "selectInput"`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/chat/ChatInteraction#SelectInput
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/chat/ChatInteraction.ts#L780
pub fn SelectInput::kind(self : SelectInput) -> String {
  ffi_get_select_input_kind(self)
}

///|
/// Read the `label` field of `SelectInput`.
///
/// - **Upstream**: `effect/chat/ChatInteraction.SelectInput.label`
/// - **TS Signature**: `label: string`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/chat/ChatInteraction#SelectInput
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/chat/ChatInteraction.ts#L782
pub fn SelectInput::label(self : SelectInput) -> String {
  ffi_get_select_input_label(self)
}

///|
/// Read the `placeholder` field of `SelectInput`.
///
/// - **Upstream**: `effect/chat/ChatInteraction.SelectInput.placeholder`
/// - **TS Signature**: `placeholder?: string | undefined`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/chat/ChatInteraction#SelectInput
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/chat/ChatInteraction.ts#L870
pub fn SelectInput::placeholder(self : SelectInput) -> String? {
  let _jo0 = ffi_get_select_input_placeholder(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `Chat`.
#external
pub type SubmitReply

///|
/// - **Extension**: Generated opaque handle for `Chat`.
#external
pub type Text

///|
/// Read the `kind` field of `Text`.
///
/// - **Upstream**: `effect/chat/ChatInteraction.Text.kind`
/// - **TS Signature**: `kind: "text"`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/chat/ChatInteraction#Text
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/chat/ChatInteraction.ts#L780
pub fn Text::kind(self : Text) -> String {
  ffi_get_text_kind(self)
}

///|
/// Read the `text` field of `Text`.
///
/// - **Upstream**: `effect/chat/ChatInteraction.Text.text`
/// - **TS Signature**: `text: string`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/chat/ChatInteraction#Text
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/chat/ChatInteraction.ts#L1053
pub fn Text::text(self : Text) -> String {
  ffi_get_text_text(self)
}

///|
/// - **Extension**: Generated opaque handle for `Chat`.
#external
pub type TextInput

///|
/// Read the `kind` field of `TextInput`.
///
/// - **Upstream**: `effect/chat/ChatInteraction.TextInput.kind`
/// - **TS Signature**: `kind: "textInput"`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/chat/ChatInteraction#TextInput
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/chat/ChatInteraction.ts#L780
pub fn TextInput::kind(self : TextInput) -> String {
  ffi_get_text_input_kind(self)
}

///|
/// Read the `label` field of `TextInput`.
///
/// - **Upstream**: `effect/chat/ChatInteraction.TextInput.label`
/// - **TS Signature**: `label: string`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/chat/ChatInteraction#TextInput
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/chat/ChatInteraction.ts#L782
pub fn TextInput::label(self : TextInput) -> String {
  ffi_get_text_input_label(self)
}

///|
/// Read the `multiline` field of `TextInput`.
///
/// - **Upstream**: `effect/chat/ChatInteraction.TextInput.multiline`
/// - **TS Signature**: `multiline: boolean`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/chat/ChatInteraction#TextInput
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/chat/ChatInteraction.ts#L925
pub fn TextInput::multiline(self : TextInput) -> Bool {
  @ffi.ffi_to_bool(ffi_get_text_input_multiline(self))
}

///|
/// Read the `placeholder` field of `TextInput`.
///
/// - **Upstream**: `effect/chat/ChatInteraction.TextInput.placeholder`
/// - **TS Signature**: `placeholder?: string | undefined`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/chat/ChatInteraction#TextInput
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/chat/ChatInteraction.ts#L870
pub fn TextInput::placeholder(self : TextInput) -> String? {
  let _jo0 = ffi_get_text_input_placeholder(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `minLength` field of `TextInput`.
///
/// - **Upstream**: `effect/chat/ChatInteraction.TextInput.minLength`
/// - **TS Signature**: `minLength?: number | undefined`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/chat/ChatInteraction#TextInput
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/chat/ChatInteraction.ts#L928
pub fn TextInput::min_length(self : TextInput) -> Int32? {
  let _jo0 = ffi_get_text_input_min_length(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(@ffi.ffi_to_int32(_jo0))
  }
}

///|
/// Read the `maxLength` field of `TextInput`.
///
/// - **Upstream**: `effect/chat/ChatInteraction.TextInput.maxLength`
/// - **TS Signature**: `maxLength?: number | undefined`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/chat/ChatInteraction#TextInput
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/chat/ChatInteraction.ts#L929
pub fn TextInput::max_length(self : TextInput) -> Int32? {
  let _jo0 = ffi_get_text_input_max_length(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(@ffi.ffi_to_int32(_jo0))
  }
}

///|
/// - **Extension**: Generated opaque handle for `Chat`.
#external
pub type ThreadInfo

///|
/// Read the `kind` field of `ThreadInfo`.
///
/// - **Upstream**: `effect/chat/ChatAdapter.ThreadInfo.kind`
/// - **TS Signature**: `kind: "channel" | "direct" | "thread"`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/chat/ChatAdapter#ThreadInfo
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/chat/ChatAdapter.ts#L152
pub fn ThreadInfo::kind(self : ThreadInfo) -> String {
  ffi_get_thread_info_kind(self)
}

///|
/// Read the `name` field of `ThreadInfo`.
///
/// - **Upstream**: `effect/chat/ChatAdapter.ThreadInfo.name`
/// - **TS Signature**: `name?: string | undefined`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/chat/ChatAdapter#ThreadInfo
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/chat/ChatAdapter.ts#L125
pub fn ThreadInfo::name(self : ThreadInfo) -> String? {
  let _jo0 = ffi_get_thread_info_name(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `topic` field of `ThreadInfo`.
///
/// - **Upstream**: `effect/chat/ChatAdapter.ThreadInfo.topic`
/// - **TS Signature**: `topic?: string | undefined`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/chat/ChatAdapter#ThreadInfo
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/chat/ChatAdapter.ts#L154
pub fn ThreadInfo::topic(self : ThreadInfo) -> String? {
  let _jo0 = ffi_get_thread_info_topic(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `createdAt` field of `ThreadInfo`.
///
/// - **Upstream**: `effect/chat/ChatAdapter.ThreadInfo.createdAt`
/// - **TS Signature**: `createdAt?: Utc | undefined`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/chat/ChatAdapter#ThreadInfo
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/chat/ChatAdapter.ts#L156
pub fn ThreadInfo::created_at(self : ThreadInfo) -> @Data.Utc? {
  let _jo0 = ffi_get_thread_info_created_at(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `Chat`.
#external
pub type User

///|
/// Read the `id` field of `User`.
///
/// - **Upstream**: `effect/chat/ChatAdapter.User.id`
/// - **TS Signature**: `id: string`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/chat/ChatAdapter#User
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/chat/ChatAdapter.ts#L138
pub fn User::id(self : User) -> String {
  ffi_get_user_id(self)
}

///|
/// Read the `name` field of `User`.
///
/// - **Upstream**: `effect/chat/ChatAdapter.User.name`
/// - **TS Signature**: `name: string`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/chat/ChatAdapter#User
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/chat/ChatAdapter.ts#L125
pub fn User::name(self : User) -> String {
  ffi_get_user_name(self)
}

///|
/// Read the `isBot` field of `User`.
///
/// - **Upstream**: `effect/chat/ChatAdapter.User.isBot`
/// - **TS Signature**: `isBot: boolean`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/chat/ChatAdapter#User
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/chat/ChatAdapter.ts#L177
pub fn User::is_bot(self : User) -> Bool {
  @ffi.ffi_to_bool(ffi_get_user_is_bot(self))
}

///|
/// Read the `isSelf` field of `User`.
///
/// - **Upstream**: `effect/chat/ChatAdapter.User.isSelf`
/// - **TS Signature**: `isSelf: boolean`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/chat/ChatAdapter#User
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/chat/ChatAdapter.ts#L178
pub fn User::is_self(self : User) -> Bool {
  @ffi.ffi_to_bool(ffi_get_user_is_self(self))
}
