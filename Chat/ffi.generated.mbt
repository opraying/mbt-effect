// Generated FFI declarations by scripts/gen-effect.mjs for Chat. Do not edit.

///|
extern "js" fn ffi_svc_chat_service_post(
  self_ : ChatService,
  thread : ChatServicePostThread,
  content : @ffi.Js,
) -> @ffi.Js =
  #| (self_, thread, content) => self_.post(thread, content)

///|
extern "js" fn ffi_svc_chat_service_edit(
  self_ : ChatService,
  thread : ChatServiceEditThread,
  message_id : String,
  content : @ffi.Js,
) -> @ffi.Js =
  #| (self_, thread, messageId, content) => self_.edit(thread, messageId, content)

///|
extern "js" fn ffi_svc_chat_service_delete_(
  self_ : ChatService,
  thread : ChatServiceDeleteThread,
  message_id : String,
) -> @ffi.Js =
  #| (self_, thread, messageId) => self_.delete(thread, messageId)

///|
extern "js" fn ffi_svc_chat_service_fetch_message(
  self_ : ChatService,
  thread : ChatServiceFetchMessageThread,
  message_id : String,
) -> @ffi.Js =
  #| (self_, thread, messageId) => self_.fetchMessage(thread, messageId)

///|
extern "js" fn ffi_svc_chat_service_history(
  self_ : ChatService,
  thread : ChatServiceHistoryThread,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, thread, options) => self_.history(thread, options)

///|
extern "js" fn ffi_svc_chat_service_download(
  self_ : ChatService,
  thread : ChatServiceDownloadThread,
  attachment : @ffi.Js,
  options : ChatServiceDownloadOptions,
) -> @ffi.Js =
  #| (self_, thread, attachment, options) => self_.download(thread, attachment, options)

///|
extern "js" fn ffi_opts_chat_service_start_thread_options(
  name : @ffi.Js,
) -> @ffi.Js =
  #| (name) => {
  #|   const _o = {};
  #|   if (name !== undefined) _o["name"] = name;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_svc_chat_service_start_thread(
  self_ : ChatService,
  thread : ChatServiceStartThreadThread,
  message_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, thread, messageId, options) => self_.startThread(thread, messageId, options)

///|
extern "js" fn ffi_svc_chat_service_get_thread(
  self_ : ChatService,
  thread : ChatServiceGetThreadThread,
) -> @ffi.Js =
  #| (self_, thread) => self_.getThread(thread)

///|
extern "js" fn ffi_svc_chat_service_opener(
  self_ : ChatService,
  thread : ChatServiceOpenerThread,
) -> @ffi.Js =
  #| (self_, thread) => self_.opener(thread)

///|
extern "js" fn ffi_svc_chat_service_follow_up(
  self_ : ChatService,
  deferred : ChatServiceFollowUpDeferred,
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
extern "js" fn ffi_event_dedupe_key(event : ChatEventEvent) -> String = "dedupeKey"

///|
extern "js" fn ffi_svc_chat_handler_handle(
  self_ : ChatHandler,
  event : ChatHandlerHandleEvent,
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
  handle : ChatHandlerHandle,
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
#module("effect/chat/ChatInteraction")
extern "js" fn ffi_interaction_button(
  id : @ffi.Js,
  options : @ffi.Js,
) -> Button = "button"

///|
extern "js" fn ffi_opts_chat_interaction_options(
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
extern "js" fn ffi_interaction_select(
  id : @ffi.Js,
  options : @ffi.Js,
) -> Select = "select"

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
extern "js" fn ffi_interaction_modal(id : @ffi.Js, options : @ffi.Js) -> Modal = "modal"

///|
#module("effect/chat/ChatInteraction")
extern "js" fn ffi_interaction_command(
  id : @ffi.Js,
  options : @ffi.Js,
) -> Command = "command"

///|
extern "js" fn ffi_svc_handler_click(
  self_ : Handler,
  event : HandlerClickEvent,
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
  event : HandlerCommandEvent,
) -> @ffi.Js =
  #| (self_, event) => self_.command(event)

///|
extern "js" fn ffi_svc_handler_refused(
  self_ : Handler,
  event : HandlerRefusedEvent,
  error : ChatError,
) -> @ffi.Js =
  #| (self_, event, error) => self_.refused(event, error)

///|
#module("effect/chat/ChatInteraction")
extern "js" fn ffi_interaction_handle(
  event : ChatInteractionEvent,
  deadline : @ffi.Js,
) -> @ffi.Js = "handle"

///|
#module("effect/chat/ChatInteraction")
extern "js" fn ffi_interaction_layer(options : @ffi.Js) -> @ffi.Js = "layer"

///|
#module("effect/chat/ChatMarkdown")
extern "js" fn ffi_markdown_post(
  thread : ChatMarkdownThread,
  markdown : String,
  options : @ffi.Js,
) -> @ffi.Js = "post"

///|
#module("effect/chat/ChatMarkdown")
extern "js" fn ffi_markdown_stream(
  thread : ChatMarkdownThread,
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
extern "js" fn ffi_opts_chat_test_click_options(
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
extern "js" fn ffi_opts_chat_test_submit_options(user_id : @ffi.Js) -> @ffi.Js =
  #| (userId) => {
  #|   const _o = {};
  #|   if (userId !== undefined) _o["userId"] = userId;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_svc_chat_test_submit(
  self_ : ChatTest,
  from : ChatTestSubmitFrom,
  opened : @ffi.Js,
  values : ChatTestSubmitValues,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, from, opened, values, options) => self_.submit(from, opened, values, options)

///|
extern "js" fn ffi_opts_chat_test_command_options(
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
  thread : ChatTestCommandThread,
  id : String,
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
  thread : ChatTestUserPostsThread,
  message : @ffi.Js,
) -> @ffi.Js =
  #| (self_, thread, message) => self_.userPosts(thread, message)

///|
extern "js" fn ffi_svc_chat_test_deliver(
  self_ : ChatTest,
  event : ChatTestDeliverEvent,
) -> @ffi.Js =
  #| (self_, event) => self_.deliver(event)

///|
extern "js" fn ffi_svc_chat_test_messages(
  self_ : ChatTest,
  thread : ChatTestMessagesThread,
) -> @ffi.Js =
  #| (self_, thread) => self_.messages(thread)

///|
extern "js" fn ffi_opts_chat_test_fail_next_options(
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
extern "js" fn ffi_opts_chat_test_refuse_files_options(
  times : @ffi.Js,
) -> @ffi.Js =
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
  event : ChatTestInteractEvent,
) -> @ffi.Js =
  #| (self_, event) => self_.interact(event)

///|
extern "js" fn ffi_opts_chat_test_options(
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
  options : ChatTestOptions,
) -> @ffi.Js = "checkMessage"

///|
#module("effect/chat/ChatTest")
extern "js" fn ffi_test_check_event(
  event : ChatTestEvent,
  options : ChatTestOptions,
) -> @ffi.Js = "checkEvent"

///|
#module("effect/chat/ChatTest")
extern "js" fn ffi_test_check_interaction(
  interaction : ChatTestInteraction,
  options : ChatTestOptions,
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
extern "js" fn ffi_chat_thread_self_equals(
  self_ : ChatThreadSelf,
  that : ChatThreadThat,
) -> Bool = "equals"

///|
#module("effect/chat/ChatThread")
extern "js" fn ffi_thread_to_string(thread : ChatThreadThread) -> String = "toString"

///|
#module("effect/chat/ChatThread")
extern "js" fn ffi_thread_from_string(value : String) -> @ffi.Js = "fromString"

///|
#module("effect/chat/ChatUi")
extern "js" fn ffi_ui_link_button(
  options : ChatUiOptions,
) -> ChatUiLinkButtonOut = "linkButton"
