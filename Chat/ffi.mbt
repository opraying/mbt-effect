// Curated FFI bindings for effect/chat/* (ChatHandler, ChatTest, ChatError).

///|
#module("effect/chat/ChatHandler")
extern "js" fn ffi_curated_handler_layer(
  handle : (@ffi.Js) -> @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "layer"

///|
extern "js" fn ffi_chat_handler_opts(deliver_self : @ffi.Js) -> @ffi.Js =
  #| (deliverSelf) => (deliverSelf === undefined ? undefined : { deliverSelf })

///|
extern "js" fn ffi_curated_chat_layer() -> @ffi.Js =
  #| () => import("effect/chat/Chat").then((m) => m.layer)

///|
#module("effect/chat/ChatTest")
extern "js" fn ffi_curated_chat_test_layer(options : @ffi.Js) -> @ffi.Js = "layer"

///|
extern "js" fn ffi_curated_chat_test_opts(
  platform : @ffi.Js,
  self_id : @ffi.Js,
  capabilities : @ffi.Js,
  interaction_deadline : @ffi.Js,
) -> @ffi.Js =
  #| (platform, selfId, capabilities, interactionDeadline) => {
  #|   const _o = {};
  #|   if (platform !== undefined) _o.platform = platform;
  #|   if (selfId !== undefined) _o.selfId = selfId;
  #|   if (capabilities !== undefined) _o.capabilities = capabilities;
  #|   if (interactionDeadline !== undefined) _o.interactionDeadline = interactionDeadline;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/chat/ChatAdapter")
extern "js" fn ffi_curated_adapter_layer(adapter : @ffi.Js) -> @ffi.Js = "layer"

///|
extern "js" fn ffi_chat_error_unwrap(e : @ffi.Js) -> @ffi.Js =
  #| (e) => {
  #|   if (e && typeof e === "object" && e._tag === "ChatMarkdownError" && e.cause && typeof e.cause === "object") {
  #|     if (e.cause._tag === "Chat" && e.cause.error) return e.cause.error;
  #|     if (typeof e.cause._tag === "string") {
  #|       return { _tag: e.cause._tag, message: typeof e.message === "string" ? e.message : e.cause._tag };
  #|     }
  #|   }
  #|   return e;
  #| }

///|
extern "js" fn ffi_chat_reason_retry_after_ms(
  reason : @ffi.Js,
  to_millis : (@ffi.Js) -> Double,
) -> @ffi.Js =
  #| (r, toMs) => (r && typeof r === "object" && r.retryAfter !== undefined && r.retryAfter !== null) ? toMs(r.retryAfter) : undefined

///|
extern "js" fn ffi_chat_reason_str_field(
  reason : @ffi.Js,
  key : String,
) -> String? =
  #| (r, k) => (r && typeof r === "object" && typeof r[k] === "string") ? r[k] : undefined

///|
extern "js" fn ffi_chat_reason_to_js(
  tag : String,
  retry : String,
  extra_key : String,
  extra_val : @ffi.Js,
) -> @ffi.Js =
  #| (tag, retry, extraKey, extraVal) => {
  #|   const obj = { _tag: tag, retry, message: tag };
  #|   if (extraKey.length > 0 && extraVal !== undefined) obj[extraKey] = extraVal;
  #|   return obj;
  #| }

///|
extern "js" fn ffi_chat_test_user_posts_text(
  ct : @ffi.Js,
  platform : String,
  id : String,
  text : String,
  author_id : @ffi.Js,
  is_bot : @ffi.Js,
  mentions_self : @ffi.Js,
) -> @ffi.Js =
  #| (ct, platform, id, text, authorId, isBot, mentionsSelf) => {
  #|   const msg = { text };
  #|   if (authorId !== undefined) msg.authorId = authorId;
  #|   if (isBot !== undefined) msg.isBot = isBot;
  #|   if (mentionsSelf !== undefined) msg.mentionsSelf = mentionsSelf;
  #|   return ct.userPosts({ platform, id }, msg);
  #| }

///|
extern "js" fn ffi_chat_test_deliver_event(
  ct : @ffi.Js,
  event : @ffi.Js,
) -> @ffi.Js =
  #| (ct, event) => ct.deliver(event)

///|
extern "js" fn ffi_chat_test_messages_list(
  ct : @ffi.Js,
  platform : String,
  id : String,
) -> @ffi.Js =
  #| (ct, platform, id) => ct.messages({ platform, id })

///|
extern "js" fn ffi_chat_test_fail_next_reason(
  ct : @ffi.Js,
  op : String,
  reason : @ffi.Js,
  times : @ffi.Js,
  landed : @ffi.Js,
) -> @ffi.Js =
  #| (ct, op, reason, times, landed) => {
  #|   const opts = {};
  #|   if (times !== undefined) opts.times = times;
  #|   if (landed !== undefined) opts.landed = landed;
  #|   return ct.failNext(op, reason, opts);
  #| }

///|
extern "js" fn ffi_chat_service_post_text(
  svc : @ffi.Js,
  platform : String,
  id : String,
  markdown : String,
) -> @ffi.Js =
  #| (svc, platform, id, markdown) => svc.post({ platform, id }, { markdown })

///|
extern "js" fn ffi_chat_service_fetch_msg(
  svc : @ffi.Js,
  platform : String,
  id : String,
  message_id : String,
) -> @ffi.Js =
  #| (svc, platform, id, messageId) => svc.fetchMessage({ platform, id }, messageId)

///|
extern "js" fn ffi_inbound_tag(ev : @ffi.Js) -> String =
  #| (ev) => (ev && typeof ev._tag === "string") ? ev._tag : ""

///|
extern "js" fn ffi_inbound_platform(ev : @ffi.Js) -> String =
  #| (ev) => (ev && ev.thread && typeof ev.thread.platform === "string") ? ev.thread.platform : ""

///|
extern "js" fn ffi_inbound_thread_id(ev : @ffi.Js) -> String =
  #| (ev) => (ev && ev.thread && typeof ev.thread.id === "string") ? ev.thread.id : ""

///|
extern "js" fn ffi_inbound_kind(ev : @ffi.Js) -> String =
  #| (ev) => (ev && typeof ev.kind === "string") ? ev.kind : ""

///|
extern "js" fn ffi_inbound_message_id(ev : @ffi.Js) -> String =
  #| (ev) => (ev && ev.message && typeof ev.message.id === "string") ? ev.message.id : ""

///|
extern "js" fn ffi_inbound_text(ev : @ffi.Js) -> String =
  #| (ev) => (ev && ev.message && typeof ev.message.text === "string") ? ev.message.text : ""

///|
extern "js" fn ffi_inbound_author_id(ev : @ffi.Js) -> String =
  #| (ev) => (ev && ev.message && ev.message.author && typeof ev.message.author.id === "string") ? ev.message.author.id : ""

///|
extern "js" fn ffi_inbound_author_is_bot(ev : @ffi.Js) -> Bool =
  #| (ev) => Boolean(ev && ev.message && ev.message.author && ev.message.author.isBot)

///|
extern "js" fn ffi_inbound_author_is_self(ev : @ffi.Js) -> Bool =
  #| (ev) => Boolean(ev && ev.message && ev.message.author && ev.message.author.isSelf)

///|
extern "js" fn ffi_msg_info_id(msg : @ffi.Js) -> String =
  #| (m) => (m && typeof m.id === "string") ? m.id : ""

///|
extern "js" fn ffi_msg_info_text(msg : @ffi.Js) -> String =
  #| (m) => (m && typeof m.text === "string") ? m.text : ""

///|
extern "js" fn ffi_msg_info_author_id(msg : @ffi.Js) -> String =
  #| (m) => (m && m.author && typeof m.author.id === "string") ? m.author.id : ""

///|
extern "js" fn ffi_msg_info_author_is_bot(msg : @ffi.Js) -> Bool =
  #| (m) => Boolean(m && m.author && m.author.isBot)

///|
extern "js" fn ffi_msg_info_author_is_self(msg : @ffi.Js) -> Bool =
  #| (m) => Boolean(m && m.author && m.author.isSelf)

///|
extern "js" fn ffi_chat_test_platform(ct : @ffi.Js) -> String =
  #| (ct) => String(ct.platform ?? "")

///|
extern "js" fn ffi_chat_test_self_id(ct : @ffi.Js) -> String =
  #| (ct) => String(ct.selfId ?? "")

///|
extern "js" fn ffi_chat_test_calls(ct : @ffi.Js) -> @ffi.Js =
  #| (ct) => ct.calls

///|
extern "js" fn ffi_chat_export(spec : String, name : String) -> @ffi.Js =
  #| (spec, name) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   return req(spec)[name];
  #| }

///|
extern "js" fn ffi_chat_adapter_descriptor(adapter : @ffi.Js) -> @ffi.Js =
  #| (adapter) => adapter.descriptor

///|
extern "js" fn ffi_chat_adapter_native_stream(adapter : @ffi.Js) -> @ffi.Js =
  #| (adapter) => adapter.nativeStream

///|
extern "js" fn ffi_chat_registry_descriptors(reg : @ffi.Js) -> @ffi.Js =
  #| (reg) => reg.descriptors

///|
extern "js" fn ffi_descriptor_platform(desc : @ffi.Js) -> String =
  #| (desc) => String(desc.platform ?? "")

///|
extern "js" fn ffi_descriptor_capabilities(desc : @ffi.Js) -> @ffi.Js =
  #| (desc) => Array.from(desc.capabilities ?? [], (c) => String(c))

///|
extern "js" fn ffi_descriptor_message_length(desc : @ffi.Js) -> @ffi.Js =
  #| (desc) => desc.limits?.messageLength ?? 0

///|
extern "js" fn ffi_native_stream_start(
  ns : @ffi.Js,
  platform : String,
  id : String,
  markdown : String,
  recipient : @ffi.Js,
  continues : @ffi.Js,
) -> @ffi.Js =
  #| (ns, platform, id, markdown, recipient, continues) => {
  #|   const opts = { markdown };
  #|   if (recipient !== undefined) opts.recipient = recipient;
  #|   if (continues !== undefined) opts.continues = continues;
  #|   return ns.start({ platform, id }, opts);
  #| }

///|
extern "js" fn ffi_native_stream_append(
  ns : @ffi.Js,
  platform : String,
  id : String,
  message_id : String,
  markdown : String,
  flush : @ffi.Js,
) -> @ffi.Js =
  #| (ns, platform, id, messageId, markdown, flush) => {
  #|   const opts = flush === undefined ? undefined : { flush };
  #|   return ns.append({ platform, id }, messageId, markdown, opts);
  #| }

///|
extern "js" fn ffi_native_stream_stop(
  ns : @ffi.Js,
  platform : String,
  id : String,
  message_id : String,
  end : String,
) -> @ffi.Js =
  #| (ns, platform, id, messageId, end) =>
  #|   ns.stop({ platform, id }, messageId, { end })

///|
extern "js" fn ffi_native_stream_append_state(res : @ffi.Js) -> String =
  #| (res) => String(res.state ?? "")

///|
extern "js" fn ffi_native_stream_append_held(res : @ffi.Js) -> @ffi.Js =
  #| (res) => res.held ?? 0

///|
extern "js" fn ffi_native_stream_stop_stopped(res : @ffi.Js) -> Bool =
  #| (res) => Boolean(res.stopped)

///|
extern "js" fn ffi_chat_tag(obj : @ffi.Js) -> String =
  #| (obj) => String(obj?._tag ?? "")

///|
extern "js" fn ffi_chat_def_id(def : @ffi.Js) -> String =
  #| (def) => String(def.id ?? "")

///|
extern "js" fn ffi_chat_def_kind(def : @ffi.Js) -> String =
  #| (def) => String(def.kind ?? "")

///|
extern "js" fn ffi_ci_group(defs : FixedArray[@ffi.Js]) -> @ffi.Js =
  #| (defs) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   return req("effect/chat/ChatInteraction").group(...defs);
  #| }

///|
extern "js" fn ffi_ci_group_add(
  grp : @ffi.Js,
  defs : FixedArray[@ffi.Js],
) -> @ffi.Js =
  #| (grp, defs) => grp.add(...defs)

///|
extern "js" fn ffi_ci_group_merge(
  grp : @ffi.Js,
  groups : FixedArray[@ffi.Js],
) -> @ffi.Js =
  #| (grp, groups) => grp.merge(...groups)

///|
extern "js" fn ffi_ci_group_ids(grp : @ffi.Js) -> @ffi.Js =
  #| (grp) => Array.from(grp.definitions?.keys?.() ?? [], (k) => String(k))

///|
extern "js" fn ffi_ci_obj_empty() -> @ffi.Js =
  #| () => ({})

///|
extern "js" fn ffi_ci_obj_set_handler(
  obj : @ffi.Js,
  key : String,
  f : (@ffi.Js) -> @ffi.Js,
) -> Unit =
  #| (obj, key, f) => { obj[key] = (ev) => f(ev); }

///|
extern "js" fn ffi_ci_group_to_layer(
  grp : @ffi.Js,
  handlers : @ffi.Js,
) -> @ffi.Js =
  #| (grp, handlers) => grp.toLayer(handlers)

///|
extern "js" fn ffi_ci_layer(unhandled : @ffi.Js) -> @ffi.Js =
  #| (unhandled) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   const mod = req("effect/chat/ChatInteraction");
  #|   return unhandled === undefined ? mod.layer() : mod.layer({ unhandled });
  #| }

///|
extern "js" fn ffi_ci_wrap_unhandled(
  f : (@ffi.Js, @ffi.Js) -> @ffi.Js,
) -> @ffi.Js =
  #| (f) => (ev, why) => f(ev, why)

///|
extern "js" fn ffi_ci_registered_make(
  definition : @ffi.Js,
  handle : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js =
  #| (definition, handle) => ({ definition, handle: (ev) => handle(ev) })

///|
extern "js" fn ffi_ci_registered_def(reg : @ffi.Js) -> @ffi.Js =
  #| (reg) => reg.definition

///|
extern "js" fn ffi_ci_registry_register(
  reg : @ffi.Js,
  entries : FixedArray[@ffi.Js],
) -> @ffi.Js =
  #| (reg, entries) => reg.register(entries)

///|
extern "js" fn ffi_ci_registry_get(reg : @ffi.Js, id : String) -> @ffi.Js =
  #| (reg, id) => reg.get(id)

///|
extern "js" fn ffi_chat_markdown_error_overflow(
  remaining : String,
  posted : FixedArray[@ffi.Js],
  remaining_fence : @ffi.Js,
  uncertain : @ffi.Js,
) -> @ffi.Js =
  #| (remaining, posted, remainingFence, uncertain) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   const Err = req("effect/chat/ChatMarkdown").ChatMarkdownError;
  #|   const opts = { posted, remaining, cause: { _tag: "Overflow" } };
  #|   if (remainingFence !== undefined) opts.remainingFence = remainingFence;
  #|   if (uncertain !== undefined) opts.uncertain = uncertain;
  #|   return new Err(opts);
  #| }

///|
extern "js" fn ffi_chat_markdown_error_message(err : @ffi.Js) -> String =
  #| (err) => String(err.message ?? "")

///|
extern "js" fn ffi_chat_markdown_error_remaining(err : @ffi.Js) -> String =
  #| (err) => String(err.remaining ?? "")
