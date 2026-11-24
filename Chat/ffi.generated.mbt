// Generated FFI declarations by scripts/gen-effect.mjs for Chat. Do not edit.

///|
extern "js" fn ffi_opts_chat_service_thread(
  platform : @ffi.Js,
  id : @ffi.Js,
) -> @ffi.Js =
  #| (platform, id) => {
  #|   const _o = {};
  #|   if (platform !== undefined) _o["platform"] = platform;
  #|   if (id !== undefined) _o["id"] = id;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_svc_chat_service_post(
  self_ : ChatService,
  thread : @ffi.Js,
  content : @ffi.Js,
) -> @ffi.Js =
  #| (self_, thread, content) => self_.post(thread, content)

///|
extern "js" fn ffi_svc_chat_service_edit(
  self_ : ChatService,
  thread : @ffi.Js,
  message_id : String,
  content : @ffi.Js,
) -> @ffi.Js =
  #| (self_, thread, messageId, content) => self_.edit(thread, messageId, content)

///|
extern "js" fn ffi_svc_chat_service_delete_(
  self_ : ChatService,
  thread : @ffi.Js,
  message_id : String,
) -> @ffi.Js =
  #| (self_, thread, messageId) => self_.delete(thread, messageId)

///|
extern "js" fn ffi_svc_chat_service_fetch_message(
  self_ : ChatService,
  thread : @ffi.Js,
  message_id : String,
) -> @ffi.Js =
  #| (self_, thread, messageId) => self_.fetchMessage(thread, messageId)

///|
extern "js" fn ffi_opts_chat_service_options(
  direction : @ffi.Js,
  from : @ffi.Js,
) -> @ffi.Js =
  #| (direction, from) => {
  #|   const _o = {};
  #|   if (direction !== undefined) _o["direction"] = direction;
  #|   if (from !== undefined) _o["from"] = from;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_svc_chat_service_history(
  self_ : ChatService,
  thread : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, thread, options) => self_.history(thread, options)

///|
fn _gen_decode_upstream_err(e : @ffi.Js) -> @ffi.Js {
  if @ffi.ffi_is_mbt_error(e) {
    e
  } else {
    @ffi.js(@Effect.upstream_error_from_js(e))
  }
}

///|
extern "js" fn ffi_opts_chat_service_options_2(max_bytes : @ffi.Js) -> @ffi.Js =
  #| (maxBytes) => {
  #|   const _o = {};
  #|   if (maxBytes !== undefined) _o["maxBytes"] = maxBytes;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_svc_chat_service_download(
  self_ : ChatService,
  thread : @ffi.Js,
  attachment : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, thread, attachment, options) => self_.download(thread, attachment, options)

///|
extern "js" fn ffi_opts_chat_service_options_3(name : @ffi.Js) -> @ffi.Js =
  #| (name) => {
  #|   const _o = {};
  #|   if (name !== undefined) _o["name"] = name;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_svc_chat_service_start_thread(
  self_ : ChatService,
  thread : @ffi.Js,
  message_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, thread, messageId, options) => self_.startThread(thread, messageId, options)

///|
extern "js" fn ffi_svc_chat_service_get_thread(
  self_ : ChatService,
  thread : @ffi.Js,
) -> @ffi.Js =
  #| (self_, thread) => self_.getThread(thread)

///|
extern "js" fn ffi_svc_chat_service_opener(
  self_ : ChatService,
  thread : @ffi.Js,
) -> @ffi.Js =
  #| (self_, thread) => self_.opener(thread)

///|
extern "js" fn ffi_svc_chat_service_follow_up(
  self_ : ChatService,
  deferred : ChatServiceDeferred,
  content : @ffi.Js,
) -> @ffi.Js =
  #| (self_, deferred, content) => self_.followUp(deferred, content)

///|
extern "js" fn ffi_svc_chat_service_get_user(
  self_ : ChatService,
  platform : String,
  id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, platform, id, options) => self_.getUser(platform, id, options)

///|
extern "js" fn ffi_svc_chat_service_descriptor(
  self_ : ChatService,
  platform : String,
) -> @ffi.Js =
  #| (self_, platform) => self_.descriptor(platform)

///|
extern "js" fn ffi_layer() -> @ffi.Js =
  #| () => import("effect/chat/Chat").then((m) => m.layer)

///|
#module("effect/chat/Chat")
extern "js" fn ffi_without_retries(effect : @ffi.Js) -> @ffi.Js = "withoutRetries"

///|
extern "js" fn ffi_svc_registry_register(
  self_ : Registry,
  adapter : ChatAdapter,
) -> @ffi.Js =
  #| (self_, adapter) => self_.register(adapter)

///|
extern "js" fn ffi_svc_registry_get(
  self_ : Registry,
  platform : String,
) -> @ffi.Js =
  #| (self_, platform) => self_.get(platform)

///|
#module("effect/chat/ChatAdapter")
extern "js" fn ffi_adapter_layer(adapter : @ffi.Js) -> @ffi.Js = "layer"

///|
#module("effect/chat/ChatAdapter")
extern "js" fn ffi_adapter_check_message_length(
  descriptor : Descriptor,
  op : String,
  markdown : String,
  actions : @ffi.Js,
) -> @ffi.Js = "checkMessageLength"

///|
#module("effect/chat/ChatAdapter")
extern "js" fn ffi_adapter_retry_safe(effect : @ffi.Js) -> @ffi.Js = "retrySafe"

///|
#module("effect/chat/ChatError")
extern "js" fn ffi_error_is_chat_error(u : @ffi.Js) -> Bool = "isChatError"

///|
#module("effect/chat/ChatEvent")
extern "js" fn ffi_event_dedupe_key(event : @ffi.Js) -> String = "dedupeKey"

///|
extern "js" fn ffi_svc_chat_handler_handle(
  self_ : ChatHandler,
  event : @ffi.Js,
) -> @ffi.Js =
  #| (self_, event) => self_.handle(event)

///|
extern "js" fn ffi_opts_chat_handler_options(deliver_self : @ffi.Js) -> @ffi.Js =
  #| (deliverSelf) => {
  #|   const _o = {};
  #|   if (deliverSelf !== undefined) _o["deliverSelf"] = deliverSelf;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/chat/ChatHandler")
extern "js" fn ffi_handler_layer(
  handle : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "layer"

///|
#module("effect/chat/ChatInteraction")
extern "js" fn ffi_interaction_errors(errors : @ffi.Js) -> FieldErrors = "errors"

///|
#module("effect/chat/ChatInteraction")
extern "js" fn ffi_interaction_respond(
  options : @ffi.Js,
) -> ChatInteractionRespondOut = "respond"

///|
extern "js" fn ffi_opts_chat_interaction_options(
  visibility : @ffi.Js,
) -> @ffi.Js =
  #| (visibility) => {
  #|   const _o = {};
  #|   if (visibility !== undefined) _o["visibility"] = visibility;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/chat/ChatInteraction")
extern "js" fn ffi_interaction_defer_(
  command : ChatInteractionCommand,
  options : @ffi.Js,
) -> ChatInteractionDeferOut = "defer"

///|
#module("effect/chat/ChatInteraction")
extern "js" fn ffi_interaction_encode_value(
  schema : @ffi.Js,
  value : ChatInteractionValue,
) -> String = "encodeValue"

///|
#module("effect/chat/ChatInteraction")
extern "js" fn ffi_interaction_decode_value(
  schema : @ffi.Js,
  encoded : String,
) -> @ffi.Js = "decodeValue"

///|
extern "js" fn ffi_opts_chat_interaction_options_2(
  label : @ffi.Js,
  style : @ffi.Js,
  value : @ffi.Js,
) -> @ffi.Js =
  #| (label, style, value) => {
  #|   const _o = {};
  #|   if (label !== undefined) _o["label"] = label;
  #|   if (style !== undefined) _o["style"] = style;
  #|   if (value !== undefined) _o["value"] = value;
  #|   return _o;
  #| }

///|
#module("effect/chat/ChatInteraction")
extern "js" fn ffi_interaction_button(id : String, options : @ffi.Js) -> Button = "button"

///|
extern "js" fn ffi_opts_chat_interaction_options_3(
  placeholder : @ffi.Js,
  value : @ffi.Js,
) -> @ffi.Js =
  #| (placeholder, value) => {
  #|   const _o = {};
  #|   if (placeholder !== undefined) _o["placeholder"] = placeholder;
  #|   if (value !== undefined) _o["value"] = value;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/chat/ChatInteraction")
extern "js" fn ffi_interaction_select(id : String, options : @ffi.Js) -> Select = "select"

///|
#module("effect/chat/ChatInteraction")
extern "js" fn ffi_interaction_text_input(options : @ffi.Js) -> TextInput = "textInput"

///|
#module("effect/chat/ChatInteraction")
extern "js" fn ffi_interaction_choice(options : @ffi.Js) -> Choice = "choice"

///|
#module("effect/chat/ChatInteraction")
extern "js" fn ffi_interaction_select_input(options : @ffi.Js) -> SelectInput = "selectInput"

///|
#module("effect/chat/ChatInteraction")
extern "js" fn ffi_interaction_text(text : String) -> Text = "text"

///|
#module("effect/chat/ChatInteraction")
extern "js" fn ffi_interaction_modal(id : String, options : @ffi.Js) -> Modal = "modal"

///|
#module("effect/chat/ChatInteraction")
extern "js" fn ffi_interaction_command(
  id : String,
  options : @ffi.Js,
) -> @ffi.Js = "command"

///|
extern "js" fn ffi_svc_handler_click(
  self_ : Handler,
  event : @ffi.Js,
) -> @ffi.Js =
  #| (self_, event) => self_.click(event)

///|
extern "js" fn ffi_svc_handler_submit(
  self_ : Handler,
  event : @ffi.Js,
) -> @ffi.Js =
  #| (self_, event) => self_.submit(event)

///|
extern "js" fn ffi_svc_handler_command(
  self_ : Handler,
  event : HandlerEvent,
) -> @ffi.Js =
  #| (self_, event) => self_.command(event)

///|
extern "js" fn ffi_svc_handler_refused(
  self_ : Handler,
  event : @ffi.Js,
  error : ChatError,
) -> @ffi.Js =
  #| (self_, event, error) => self_.refused(event, error)

///|
#module("effect/chat/ChatInteraction")
extern "js" fn ffi_interaction_handle(
  event : @ffi.Js,
  deadline : @ffi.Js,
) -> @ffi.Js = "handle"

///|
#module("effect/chat/ChatInteraction")
extern "js" fn ffi_interaction_layer(options : @ffi.Js) -> @ffi.Js = "layer"

///|
#module("effect/chat/ChatMarkdown")
extern "js" fn ffi_markdown_post(
  thread : @ffi.Js,
  markdown : String,
  options : @ffi.Js,
) -> @ffi.Js = "post"

///|
extern "js" fn ffi_opts_chat_markdown_options(
  max_parts : @ffi.Js,
  min_write_interval : @ffi.Js,
  recipient : @ffi.Js,
) -> @ffi.Js =
  #| (maxParts, minWriteInterval, recipient) => {
  #|   const _o = {};
  #|   if (maxParts !== undefined) _o["maxParts"] = maxParts;
  #|   if (minWriteInterval !== undefined) _o["minWriteInterval"] = minWriteInterval;
  #|   if (recipient !== undefined) _o["recipient"] = recipient;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/chat/ChatMarkdown")
extern "js" fn ffi_markdown_stream(
  thread : @ffi.Js,
  deltas : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "stream"

///|
#module("effect/chat/ChatMessage")
extern "js" fn ffi_message_mentions_self(message : @ffi.Js) -> Bool = "mentionsSelf"

///|
#module("effect/chat/ChatMessage")
extern "js" fn ffi_message_replies_to_self(message : @ffi.Js) -> Bool = "repliesToSelf"

///|
extern "js" fn ffi_opts_chat_test_options(
  user_id : @ffi.Js,
  option : @ffi.Js,
) -> @ffi.Js =
  #| (userId, option) => {
  #|   const _o = {};
  #|   if (userId !== undefined) _o["userId"] = userId;
  #|   if (option !== undefined) _o["option"] = option;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_svc_chat_test_click(
  self_ : ChatTest,
  message_id : String,
  id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, messageId, id, options) => self_.click(messageId, id, options)

///|
extern "js" fn ffi_opts_chat_test_options_2(user_id : @ffi.Js) -> @ffi.Js =
  #| (userId) => {
  #|   const _o = {};
  #|   if (userId !== undefined) _o["userId"] = userId;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_svc_chat_test_submit(
  self_ : ChatTest,
  from : @ffi.Js,
  opened : @ffi.Js,
  values : ChatTestValues,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, from, opened, values, options) => self_.submit(from, opened, values, options)

///|
extern "js" fn ffi_opts_chat_test_options_3(
  text : @ffi.Js,
  user_id : @ffi.Js,
) -> @ffi.Js =
  #| (text, userId) => {
  #|   const _o = {};
  #|   if (text !== undefined) _o["text"] = text;
  #|   if (userId !== undefined) _o["userId"] = userId;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_svc_chat_test_command(
  self_ : ChatTest,
  thread : @ffi.Js,
  id_ : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, thread, id, options) => self_.command(thread, id, options)

///|
extern "js" fn ffi_svc_chat_test_make_thread(
  self_ : ChatTest,
  kind : @ffi.Js,
) -> @ffi.Js =
  #| (self_, kind) => self_.makeThread(kind)

///|
extern "js" fn ffi_svc_chat_test_user_posts(
  self_ : ChatTest,
  thread : @ffi.Js,
  message : @ffi.Js,
) -> @ffi.Js =
  #| (self_, thread, message) => self_.userPosts(thread, message)

///|
extern "js" fn ffi_svc_chat_test_deliver(
  self_ : ChatTest,
  event : @ffi.Js,
) -> @ffi.Js =
  #| (self_, event) => self_.deliver(event)

///|
extern "js" fn ffi_svc_chat_test_messages(
  self_ : ChatTest,
  thread : @ffi.Js,
) -> @ffi.Js =
  #| (self_, thread) => self_.messages(thread)

///|
extern "js" fn ffi_opts_chat_test_options_4(
  times : @ffi.Js,
  landed : @ffi.Js,
) -> @ffi.Js =
  #| (times, landed) => {
  #|   const _o = {};
  #|   if (times !== undefined) _o["times"] = times;
  #|   if (landed !== undefined) _o["landed"] = landed;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_svc_chat_test_fail_next(
  self_ : ChatTest,
  op : String,
  reason : ChatErrorReason,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, op, reason, options) => self_.failNext(op, reason, options)

///|
extern "js" fn ffi_opts_chat_test_options_5(times : @ffi.Js) -> @ffi.Js =
  #| (times) => {
  #|   const _o = {};
  #|   if (times !== undefined) _o["times"] = times;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_svc_chat_test_refuse_files(
  self_ : ChatTest,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.refuseFiles(options)

///|
extern "js" fn ffi_svc_chat_test_click_stop(
  self_ : ChatTest,
  message_id : String,
) -> @ffi.Js =
  #| (self_, messageId) => self_.clickStop(messageId)

///|
extern "js" fn ffi_svc_chat_test_close_stream(
  self_ : ChatTest,
  message_id : String,
) -> @ffi.Js =
  #| (self_, messageId) => self_.closeStream(messageId)

///|
extern "js" fn ffi_svc_chat_test_interact(
  self_ : ChatTest,
  event : @ffi.Js,
) -> @ffi.Js =
  #| (self_, event) => self_.interact(event)

///|
extern "js" fn ffi_opts_chat_test_options_6(
  platform : @ffi.Js,
  self_id : @ffi.Js,
  capabilities : @ffi.Js,
  interaction_deadline : @ffi.Js,
) -> @ffi.Js =
  #| (platform, selfId, capabilities, interactionDeadline) => {
  #|   const _o = {};
  #|   if (platform !== undefined) _o["platform"] = platform;
  #|   if (selfId !== undefined) _o["selfId"] = selfId;
  #|   if (capabilities !== undefined) _o["capabilities"] = capabilities;
  #|   if (interactionDeadline !== undefined) _o["interactionDeadline"] = interactionDeadline;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/chat/ChatTest")
extern "js" fn ffi_test_layer(options : @ffi.Js) -> @ffi.Js = "layer"

///|
#module("effect/chat/ChatTest")
extern "js" fn ffi_test_same_message(a : @ffi.Js, b : @ffi.Js) -> Bool = "sameMessage"

///|
#module("effect/chat/ChatTest")
extern "js" fn ffi_test_check_message(
  message : @ffi.Js,
  options : ChatTestOptionsHandle,
) -> @ffi.Js = "checkMessage"

///|
#module("effect/chat/ChatTest")
extern "js" fn ffi_test_check_event(
  event : @ffi.Js,
  options : ChatTestOptionsHandle,
) -> @ffi.Js = "checkEvent"

///|
extern "js" fn ffi_opts_chat_test_options_7(platform : @ffi.Js) -> @ffi.Js =
  #| (platform) => {
  #|   const _o = {};
  #|   if (platform !== undefined) _o["platform"] = platform;
  #|   return _o;
  #| }

///|
#module("effect/chat/ChatTest")
extern "js" fn ffi_test_check_interaction(
  interaction : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "checkInteraction"

///|
#module("effect/chat/ChatTest")
extern "js" fn ffi_test_conformance(
  options : @ffi.Js,
) -> ChatTestConformanceOut = "conformance"

///|
#module("effect/chat/ChatThread")
extern "js" fn ffi_thread_make(
  platform : String,
  id : String,
) -> ChatThreadMakeOut = "make"

///|
#module("effect/chat/ChatThread")
extern "js" fn ffi_thread_equals(
  self_ : @ffi.Js,
  that : ChatThreadThat,
) -> Bool = "equals"

///|
#module("effect/chat/ChatThread")
extern "js" fn ffi_thread_to_string(thread : @ffi.Js) -> String = "toString"

///|
#module("effect/chat/ChatThread")
extern "js" fn ffi_thread_from_string(value : String) -> @ffi.Js = "fromString"

///|
extern "js" fn ffi_opts_chat_ui_options(
  label : @ffi.Js,
  url : @ffi.Js,
) -> @ffi.Js =
  #| (label, url) => {
  #|   const _o = {};
  #|   if (label !== undefined) _o["label"] = label;
  #|   if (url !== undefined) _o["url"] = url;
  #|   return _o;
  #| }

///|
#module("effect/chat/ChatUi")
extern "js" fn ffi_ui_link_button(options : @ffi.Js) -> ChatUiLinkButtonOut = "linkButton"

///|
extern "js" fn ffi_get_chat_interaction_defer_out_tag(
  self_ : ChatInteractionDeferOut,
) -> String =
  #| (self_) => self_._tag

///|
extern "js" fn ffi_get_chat_interaction_defer_out_visibility(
  self_ : ChatInteractionDeferOut,
) -> String =
  #| (self_) => self_.visibility

///|
extern "js" fn ffi_get_chat_interaction_respond_out_tag(
  self_ : ChatInteractionRespondOut,
) -> String =
  #| (self_) => self_._tag

///|
extern "js" fn ffi_get_chat_interaction_respond_out_markdown(
  self_ : ChatInteractionRespondOut,
) -> String =
  #| (self_) => self_.markdown

///|
extern "js" fn ffi_get_chat_interaction_respond_out_visibility(
  self_ : ChatInteractionRespondOut,
) -> String =
  #| (self_) => self_.visibility

///|
extern "js" fn ffi_get_chat_result_stopped(self_ : ChatResult) -> @ffi.Js =
  #| (self_) => self_.stopped

///|
extern "js" fn ffi_get_chat_service_fetch_message_result_id(
  self_ : ChatServiceFetchMessageResult,
) -> String =
  #| (self_) => self_.id

///|
extern "js" fn ffi_get_chat_service_fetch_message_result_text(
  self_ : ChatServiceFetchMessageResult,
) -> String =
  #| (self_) => self_.text

///|
extern "js" fn ffi_get_chat_service_fetch_message_result_timestamp(
  self_ : ChatServiceFetchMessageResult,
) -> @ffi.Js =
  #| (self_) => self_.timestamp

///|
extern "js" fn ffi_get_chat_service_history_elem_id(
  self_ : ChatServiceHistoryElem,
) -> String =
  #| (self_) => self_.id

///|
extern "js" fn ffi_get_chat_service_history_elem_text(
  self_ : ChatServiceHistoryElem,
) -> String =
  #| (self_) => self_.text

///|
extern "js" fn ffi_get_chat_service_history_elem_timestamp(
  self_ : ChatServiceHistoryElem,
) -> @ffi.Js =
  #| (self_) => self_.timestamp

///|
extern "js" fn ffi_get_chat_service_opener_result_value_id(
  self_ : ChatServiceOpenerResultValue,
) -> String =
  #| (self_) => self_.id

///|
extern "js" fn ffi_get_chat_service_opener_result_value_text(
  self_ : ChatServiceOpenerResultValue,
) -> String =
  #| (self_) => self_.text

///|
extern "js" fn ffi_get_chat_service_opener_result_value_timestamp(
  self_ : ChatServiceOpenerResultValue,
) -> @ffi.Js =
  #| (self_) => self_.timestamp

///|
extern "js" fn ffi_get_chat_service_start_thread_result_platform(
  self_ : ChatServiceStartThreadResult,
) -> String =
  #| (self_) => self_.platform

///|
extern "js" fn ffi_get_chat_service_start_thread_result_id(
  self_ : ChatServiceStartThreadResult,
) -> String =
  #| (self_) => self_.id

///|
extern "js" fn ffi_get_chat_test_command_result_tag(
  self_ : ChatTestCommandResult,
) -> String =
  #| (self_) => self_._tag

///|
extern "js" fn ffi_get_chat_test_command_result_id(
  self_ : ChatTestCommandResult,
) -> String =
  #| (self_) => self_.id

///|
extern "js" fn ffi_get_chat_test_command_result_text(
  self_ : ChatTestCommandResult,
) -> String =
  #| (self_) => self_.text

///|
extern "js" fn ffi_get_chat_test_command_result_user_id(
  self_ : ChatTestCommandResult,
) -> String =
  #| (self_) => self_.userId

///|
extern "js" fn ffi_get_chat_test_make_thread_result_platform(
  self_ : ChatTestMakeThreadResult,
) -> String =
  #| (self_) => self_.platform

///|
extern "js" fn ffi_get_chat_test_make_thread_result_id(
  self_ : ChatTestMakeThreadResult,
) -> String =
  #| (self_) => self_.id

///|
extern "js" fn ffi_get_chat_test_submit_result_tag(
  self_ : ChatTestSubmitResult,
) -> String =
  #| (self_) => self_._tag

///|
extern "js" fn ffi_get_chat_test_submit_result_id(
  self_ : ChatTestSubmitResult,
) -> String =
  #| (self_) => self_.id

///|
extern "js" fn ffi_get_chat_test_submit_result_metadata(
  self_ : ChatTestSubmitResult,
) -> @ffi.Js =
  #| (self_) => self_.metadata

///|
extern "js" fn ffi_get_chat_test_submit_result_message_id(
  self_ : ChatTestSubmitResult,
) -> @ffi.Js =
  #| (self_) => self_.messageId

///|
extern "js" fn ffi_get_chat_test_submit_result_user_id(
  self_ : ChatTestSubmitResult,
) -> String =
  #| (self_) => self_.userId

///|
extern "js" fn ffi_get_chat_thread_from_string_out_value_platform(
  self_ : ChatThreadFromStringOutValue,
) -> String =
  #| (self_) => self_.platform

///|
extern "js" fn ffi_get_chat_thread_from_string_out_value_id(
  self_ : ChatThreadFromStringOutValue,
) -> String =
  #| (self_) => self_.id

///|
extern "js" fn ffi_get_chat_thread_make_out_platform(
  self_ : ChatThreadMakeOut,
) -> String =
  #| (self_) => self_.platform

///|
extern "js" fn ffi_get_chat_thread_make_out_id(
  self_ : ChatThreadMakeOut,
) -> String =
  #| (self_) => self_.id

///|
extern "js" fn ffi_get_chat_ui_link_button_out_tag(
  self_ : ChatUiLinkButtonOut,
) -> String =
  #| (self_) => self_._tag

///|
extern "js" fn ffi_get_chat_ui_link_button_out_label(
  self_ : ChatUiLinkButtonOut,
) -> String =
  #| (self_) => self_.label

///|
extern "js" fn ffi_get_chat_ui_link_button_out_url(
  self_ : ChatUiLinkButtonOut,
) -> String =
  #| (self_) => self_.url

///|
extern "js" fn ffi_get_choice_kind(self_ : Choice) -> String =
  #| (self_) => self_.kind

///|
extern "js" fn ffi_get_choice_label(self_ : Choice) -> String =
  #| (self_) => self_.label

///|
extern "js" fn ffi_get_choice_placeholder(self_ : Choice) -> @ffi.Js =
  #| (self_) => self_.placeholder

///|
extern "js" fn ffi_get_field_errors_tag(self_ : FieldErrors) -> String =
  #| (self_) => self_._tag

///|
extern "js" fn ffi_get_posted_id(self_ : Posted) -> String =
  #| (self_) => self_.id

///|
extern "js" fn ffi_get_posted_timestamp(self_ : Posted) -> @ffi.Js =
  #| (self_) => self_.timestamp

///|
extern "js" fn ffi_get_select_input_kind(self_ : SelectInput) -> String =
  #| (self_) => self_.kind

///|
extern "js" fn ffi_get_select_input_label(self_ : SelectInput) -> String =
  #| (self_) => self_.label

///|
extern "js" fn ffi_get_select_input_placeholder(self_ : SelectInput) -> @ffi.Js =
  #| (self_) => self_.placeholder

///|
extern "js" fn ffi_get_text_kind(self_ : Text) -> String =
  #| (self_) => self_.kind

///|
extern "js" fn ffi_get_text_text(self_ : Text) -> String =
  #| (self_) => self_.text

///|
extern "js" fn ffi_get_text_input_kind(self_ : TextInput) -> String =
  #| (self_) => self_.kind

///|
extern "js" fn ffi_get_text_input_label(self_ : TextInput) -> String =
  #| (self_) => self_.label

///|
extern "js" fn ffi_get_text_input_multiline(self_ : TextInput) -> @ffi.Js =
  #| (self_) => self_.multiline

///|
extern "js" fn ffi_get_text_input_placeholder(self_ : TextInput) -> @ffi.Js =
  #| (self_) => self_.placeholder

///|
extern "js" fn ffi_get_text_input_min_length(self_ : TextInput) -> @ffi.Js =
  #| (self_) => self_.minLength

///|
extern "js" fn ffi_get_text_input_max_length(self_ : TextInput) -> @ffi.Js =
  #| (self_) => self_.maxLength

///|
extern "js" fn ffi_get_thread_info_kind(self_ : ThreadInfo) -> String =
  #| (self_) => self_.kind

///|
extern "js" fn ffi_get_thread_info_name(self_ : ThreadInfo) -> @ffi.Js =
  #| (self_) => self_.name

///|
extern "js" fn ffi_get_thread_info_topic(self_ : ThreadInfo) -> @ffi.Js =
  #| (self_) => self_.topic

///|
extern "js" fn ffi_get_thread_info_created_at(self_ : ThreadInfo) -> @ffi.Js =
  #| (self_) => self_.createdAt

///|
extern "js" fn ffi_get_user_id(self_ : User) -> String =
  #| (self_) => self_.id

///|
extern "js" fn ffi_get_user_name(self_ : User) -> String =
  #| (self_) => self_.name

///|
extern "js" fn ffi_get_user_is_bot(self_ : User) -> @ffi.Js =
  #| (self_) => self_.isBot

///|
extern "js" fn ffi_get_user_is_self(self_ : User) -> @ffi.Js =
  #| (self_) => self_.isSelf
