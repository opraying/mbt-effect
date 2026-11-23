// Generated FFI declarations by scripts/gen-effect.mjs for Chat. Do not edit.

///|
extern "js" fn ffi_svc_chat_service_post(
  self_ : @ffi.Js,
  thread : @ffi.Js,
  content : @ffi.Js,
) -> @ffi.Js =
  #| (self_, thread, content) => self_.post(thread, content)

///|
extern "js" fn ffi_svc_chat_service_edit(
  self_ : @ffi.Js,
  thread : @ffi.Js,
  message_id : @ffi.Js,
  content : @ffi.Js,
) -> @ffi.Js =
  #| (self_, thread, messageId, content) => self_.edit(thread, messageId, content)

///|
extern "js" fn ffi_svc_chat_service_delete_(
  self_ : @ffi.Js,
  thread : @ffi.Js,
  message_id : @ffi.Js,
) -> @ffi.Js =
  #| (self_, thread, messageId) => self_.delete(thread, messageId)

///|
extern "js" fn ffi_svc_chat_service_fetch_message(
  self_ : @ffi.Js,
  thread : @ffi.Js,
  message_id : @ffi.Js,
) -> @ffi.Js =
  #| (self_, thread, messageId) => self_.fetchMessage(thread, messageId)

///|
extern "js" fn ffi_svc_chat_service_history(
  self_ : @ffi.Js,
  thread : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, thread, options) => self_.history(thread, options)

///|
extern "js" fn ffi_svc_chat_service_download(
  self_ : @ffi.Js,
  thread : @ffi.Js,
  attachment : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, thread, attachment, options) => self_.download(thread, attachment, options)

///|
extern "js" fn ffi_svc_chat_service_start_thread(
  self_ : @ffi.Js,
  thread : @ffi.Js,
  message_id : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, thread, messageId, options) => self_.startThread(thread, messageId, options)

///|
extern "js" fn ffi_svc_chat_service_get_thread(
  self_ : @ffi.Js,
  thread : @ffi.Js,
) -> @ffi.Js =
  #| (self_, thread) => self_.getThread(thread)

///|
extern "js" fn ffi_svc_chat_service_opener(
  self_ : @ffi.Js,
  thread : @ffi.Js,
) -> @ffi.Js =
  #| (self_, thread) => self_.opener(thread)

///|
extern "js" fn ffi_svc_chat_service_follow_up(
  self_ : @ffi.Js,
  deferred : @ffi.Js,
  content : @ffi.Js,
) -> @ffi.Js =
  #| (self_, deferred, content) => self_.followUp(deferred, content)

///|
extern "js" fn ffi_svc_chat_service_get_user(
  self_ : @ffi.Js,
  platform : @ffi.Js,
  id : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, platform, id, options) => self_.getUser(platform, id, options)

///|
extern "js" fn ffi_svc_chat_service_descriptor(
  self_ : @ffi.Js,
  platform : @ffi.Js,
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
  self_ : @ffi.Js,
  adapter : @ffi.Js,
) -> @ffi.Js =
  #| (self_, adapter) => self_.register(adapter)

///|
extern "js" fn ffi_svc_registry_get(
  self_ : @ffi.Js,
  platform : @ffi.Js,
) -> @ffi.Js =
  #| (self_, platform) => self_.get(platform)

///|
#module("effect/chat/ChatAdapter")
extern "js" fn ffi_adapter_layer(adapter : @ffi.Js) -> @ffi.Js = "layer"

///|
#module("effect/chat/ChatAdapter")
extern "js" fn ffi_adapter_check_message_length(
  descriptor : @ffi.Js,
  op : @ffi.Js,
  markdown : @ffi.Js,
  actions : @ffi.Js,
) -> @ffi.Js = "checkMessageLength"

///|
#module("effect/chat/ChatAdapter")
extern "js" fn ffi_adapter_retry_safe(effect : @ffi.Js) -> @ffi.Js = "retrySafe"

///|
#module("effect/chat/ChatError")
extern "js" fn ffi_error_is_chat_error(u : @ffi.Js) -> @ffi.Js = "isChatError"

///|
#module("effect/chat/ChatEvent")
extern "js" fn ffi_event_dedupe_key(event : @ffi.Js) -> @ffi.Js = "dedupeKey"

///|
extern "js" fn ffi_svc_chat_handler_handle(
  self_ : @ffi.Js,
  event : @ffi.Js,
) -> @ffi.Js =
  #| (self_, event) => self_.handle(event)

///|
#module("effect/chat/ChatHandler")
extern "js" fn ffi_handler_layer(
  handle : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "layer"

///|
#module("effect/chat/ChatInteraction")
extern "js" fn ffi_interaction_errors(errors : @ffi.Js) -> @ffi.Js = "errors"

///|
#module("effect/chat/ChatInteraction")
extern "js" fn ffi_interaction_respond(options : @ffi.Js) -> @ffi.Js = "respond"

///|
#module("effect/chat/ChatInteraction")
extern "js" fn ffi_interaction_defer_(
  command : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "defer"

///|
#module("effect/chat/ChatInteraction")
extern "js" fn ffi_interaction_encode_value(
  schema : @ffi.Js,
  value : @ffi.Js,
) -> @ffi.Js = "encodeValue"

///|
#module("effect/chat/ChatInteraction")
extern "js" fn ffi_interaction_decode_value(
  schema : @ffi.Js,
  encoded : @ffi.Js,
) -> @ffi.Js = "decodeValue"

///|
#module("effect/chat/ChatInteraction")
extern "js" fn ffi_interaction_button(
  id : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "button"

///|
#module("effect/chat/ChatInteraction")
extern "js" fn ffi_interaction_select(
  id : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "select"

///|
#module("effect/chat/ChatInteraction")
extern "js" fn ffi_interaction_text_input(options : @ffi.Js) -> @ffi.Js = "textInput"

///|
#module("effect/chat/ChatInteraction")
extern "js" fn ffi_interaction_choice(options : @ffi.Js) -> @ffi.Js = "choice"

///|
#module("effect/chat/ChatInteraction")
extern "js" fn ffi_interaction_select_input(options : @ffi.Js) -> @ffi.Js = "selectInput"

///|
#module("effect/chat/ChatInteraction")
extern "js" fn ffi_interaction_text(text : @ffi.Js) -> @ffi.Js = "text"

///|
#module("effect/chat/ChatInteraction")
extern "js" fn ffi_interaction_modal(
  id : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "modal"

///|
#module("effect/chat/ChatInteraction")
extern "js" fn ffi_interaction_command(
  id : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "command"

///|
extern "js" fn ffi_svc_handler_click(
  self_ : @ffi.Js,
  event : @ffi.Js,
) -> @ffi.Js =
  #| (self_, event) => self_.click(event)

///|
extern "js" fn ffi_svc_handler_submit(
  self_ : @ffi.Js,
  event : @ffi.Js,
) -> @ffi.Js =
  #| (self_, event) => self_.submit(event)

///|
extern "js" fn ffi_svc_handler_command(
  self_ : @ffi.Js,
  event : @ffi.Js,
) -> @ffi.Js =
  #| (self_, event) => self_.command(event)

///|
extern "js" fn ffi_svc_handler_refused(
  self_ : @ffi.Js,
  event : @ffi.Js,
  error : @ffi.Js,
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
  markdown : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "post"

///|
#module("effect/chat/ChatMarkdown")
extern "js" fn ffi_markdown_stream(
  thread : @ffi.Js,
  deltas : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "stream"

///|
#module("effect/chat/ChatMessage")
extern "js" fn ffi_message_mentions_self(message : @ffi.Js) -> @ffi.Js = "mentionsSelf"

///|
#module("effect/chat/ChatMessage")
extern "js" fn ffi_message_replies_to_self(message : @ffi.Js) -> @ffi.Js = "repliesToSelf"

///|
extern "js" fn ffi_svc_chat_test_click(
  self_ : @ffi.Js,
  message_id : @ffi.Js,
  id : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, messageId, id, options) => self_.click(messageId, id, options)

///|
extern "js" fn ffi_svc_chat_test_submit(
  self_ : @ffi.Js,
  from : @ffi.Js,
  opened : @ffi.Js,
  values : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, from, opened, values, options) => self_.submit(from, opened, values, options)

///|
extern "js" fn ffi_svc_chat_test_command(
  self_ : @ffi.Js,
  thread : @ffi.Js,
  id : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, thread, id, options) => self_.command(thread, id, options)

///|
extern "js" fn ffi_svc_chat_test_make_thread(
  self_ : @ffi.Js,
  kind : @ffi.Js,
) -> @ffi.Js =
  #| (self_, kind) => self_.makeThread(kind)

///|
extern "js" fn ffi_svc_chat_test_user_posts(
  self_ : @ffi.Js,
  thread : @ffi.Js,
  message : @ffi.Js,
) -> @ffi.Js =
  #| (self_, thread, message) => self_.userPosts(thread, message)

///|
extern "js" fn ffi_svc_chat_test_deliver(
  self_ : @ffi.Js,
  event : @ffi.Js,
) -> @ffi.Js =
  #| (self_, event) => self_.deliver(event)

///|
extern "js" fn ffi_svc_chat_test_messages(
  self_ : @ffi.Js,
  thread : @ffi.Js,
) -> @ffi.Js =
  #| (self_, thread) => self_.messages(thread)

///|
extern "js" fn ffi_svc_chat_test_fail_next(
  self_ : @ffi.Js,
  op : @ffi.Js,
  reason : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, op, reason, options) => self_.failNext(op, reason, options)

///|
extern "js" fn ffi_svc_chat_test_refuse_files(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.refuseFiles(options)

///|
extern "js" fn ffi_svc_chat_test_click_stop(
  self_ : @ffi.Js,
  message_id : @ffi.Js,
) -> @ffi.Js =
  #| (self_, messageId) => self_.clickStop(messageId)

///|
extern "js" fn ffi_svc_chat_test_close_stream(
  self_ : @ffi.Js,
  message_id : @ffi.Js,
) -> @ffi.Js =
  #| (self_, messageId) => self_.closeStream(messageId)

///|
extern "js" fn ffi_svc_chat_test_interact(
  self_ : @ffi.Js,
  event : @ffi.Js,
) -> @ffi.Js =
  #| (self_, event) => self_.interact(event)

///|
#module("effect/chat/ChatTest")
extern "js" fn ffi_test_layer(options : @ffi.Js) -> @ffi.Js = "layer"

///|
#module("effect/chat/ChatTest")
extern "js" fn ffi_test_same_message(a : @ffi.Js, b : @ffi.Js) -> @ffi.Js = "sameMessage"

///|
#module("effect/chat/ChatTest")
extern "js" fn ffi_test_check_message(
  message : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "checkMessage"

///|
#module("effect/chat/ChatTest")
extern "js" fn ffi_test_check_event(
  event : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "checkEvent"

///|
#module("effect/chat/ChatTest")
extern "js" fn ffi_test_check_interaction(
  interaction : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "checkInteraction"

///|
#module("effect/chat/ChatTest")
extern "js" fn ffi_test_conformance(options : @ffi.Js) -> @ffi.Js = "conformance"

///|
#module("effect/chat/ChatThread")
extern "js" fn ffi_thread_make(platform : @ffi.Js, id : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/chat/ChatThread")
extern "js" fn ffi_thread_equals(self_ : @ffi.Js, that : @ffi.Js) -> @ffi.Js = "equals"

///|
#module("effect/chat/ChatThread")
extern "js" fn ffi_thread_to_string(thread : @ffi.Js) -> @ffi.Js = "toString"

///|
#module("effect/chat/ChatThread")
extern "js" fn ffi_thread_from_string(value : @ffi.Js) -> @ffi.Js = "fromString"

///|
#module("effect/chat/ChatUi")
extern "js" fn ffi_ui_link_button(options : @ffi.Js) -> @ffi.Js = "linkButton"
