///|
struct ChatWithHandlerEnv {
  chat : @Effect.Provided[@Chat.ChatService]
  chat_test : @Effect.Provided[@Chat.ChatTest]
  handler : @Effect.Provided[@Chat.ChatHandler]
}

///|
impl @Chat.HasChatService for ChatWithHandlerEnv with fn chat_service_cap(self) {
  self.chat
}

///|
impl @Chat.HasChatTest for ChatWithHandlerEnv with fn chat_test_cap(self) {
  self.chat_test
}

///|
impl @Chat.HasChatHandler for ChatWithHandlerEnv with fn chat_handler_cap(self) {
  self.handler
}

///|
suberror ForeignChatSuberror {
  ForeignBoom(String)
}

///|
test "Chat: ServiceTag IDs, thread builders, interaction text, and error guard" {
  assert_eq(@Chat.ChatService::service_id(), "effect/chat/Chat")
  assert_eq(@Chat.Registry::service_id(), "effect/chat/ChatAdapter/Registry")
  assert_eq(@Chat.ChatHandler::service_id(), "effect/chat/ChatHandler")
  assert_eq(@Chat.Handler::service_id(), "effect/chat/ChatInteraction/Handler")
  assert_eq(@Chat.ChatTest::service_id(), "effect/chat/ChatTest")

  assert_eq(
    @Chat.error_is_chat_error(@Schema.Unknown::from("not-an-error")),
    false,
  )
  assert_eq(@Chat.error_is_chat_error(@Schema.Unknown::from(42)), false)

  let _ = @Chat.thread_make("slack", "C123")
  let _ = @Chat.thread_from_string("slack:C123")
  let _ = @Chat.interaction_text("hello")
}

///|
async test "Chat: end-to-end chat_test_layer + handler_layer_in + post_markdown + ChatError decoding" {
  let base_layer : @Effect.Layer[
    @Chat.ChatTestEnv,
    @Chat.ChatError,
    @Effect.NoEnv,
  ] = @Chat.chat_test_layer(platform="test", self_id="bot")
  let echo_handler : @Effect.Layer[
    @Effect.Provided[@Chat.ChatHandler],
    @Chat.ChatError,
    @Chat.ChatTestEnv,
  ] = @Chat.handler_layer_in(fn(
    ev,
  ) -> @Effect.Effect[Unit, @Chat.ChatError, @Chat.ChatTestEnv] {
    @Effect.gen(g => {
      let svc = @Chat.chat_service().bind(g)
      let _ = svc
        .post_text(
          platform=ev.platform(),
          id=ev.thread_id(),
          "echo: " + ev.text(),
        )
        .bind(g)
    })
  })
  let full_layer : @Effect.Layer[
    ChatWithHandlerEnv,
    @Chat.ChatError,
    @Effect.NoEnv,
  ] = @Effect.Layer::provide_merge(echo_handler, base_layer, fn(handler, env) {
    ChatWithHandlerEnv::{
      chat: @Chat.HasChatService::chat_service_cap(env),
      chat_test: @Chat.HasChatTest::chat_test_cap(env),
      handler,
    }
  })

  let prog : @Effect.Effect[
    (String, String, Array[String], String, Bool, @Chat.ChatErrorReason?),
    @Chat.ChatError,
    ChatWithHandlerEnv,
  ] = @Effect.gen(g => {
    let ct = @Chat.chat_test().bind(g)
    let svc = @Chat.chat_service().bind(g)
    let thread = ct.make_thread(kind="channel").bind(g)
    let ev = ct
      .user_post_text(
        platform=thread.platform(),
        id=thread.id(),
        text="hello bot",
        author_id="alice",
      )
      .bind(g)
    ct.deliver_event(ev).bind(g)

    let md_res = @Chat.post_markdown(
      platform=thread.platform(),
      id=thread.id(),
      "markdown reply",
    ).bind(g)
    let posted = svc
      .post_text(platform=thread.platform(), id=thread.id(), "direct post")
      .bind(g)
    let fetched = svc
      .fetch_message_checked(
        platform=thread.platform(),
        id=thread.id(),
        posted.id(),
      )
      .bind(g)
    let msgs = ct
      .thread_messages(platform=thread.platform(), id=thread.id())
      .bind(g)
    let texts = msgs.map(fn(m) { m.text() })

    // Inject RateLimited failure and verify ChatError decoding without retries
    ct.fail_next("post", @Chat.RateLimited(retry_after_ms=Some(500.0))).bind(g)
    let fail_exit = @Chat.without_retries(
        @Chat.post_markdown(
          platform=thread.platform(),
          id=thread.id(),
          "blocked",
        ),
      )
      .exit()
      .bind(g)
    let decoded_reason = match fail_exit {
      Failure(Fail(ChatError(reason~, ..))) => Some(reason)
      _ => None
    }
    (
      ev.tag(),
      ev.author_id(),
      texts,
      fetched.text(),
      md_res.stopped(),
      decoded_reason,
    )
  })

  let (ev_tag, ev_author, texts, fetched_text, stopped, decoded_reason) = prog.provide_layer(
      full_layer,
    )
    |> @Async.wait
  assert_eq(ev_tag, "MessageCreated")
  assert_eq(ev_author, "alice")
  assert_eq(texts, [
    "hello bot", "echo: hello bot", "markdown reply", "direct post",
  ])
  assert_eq(fetched_text, "direct post")
  assert_eq(stopped, false)
  assert_eq(decoded_reason, Some(@Chat.RateLimited(retry_after_ms=Some(500.0))))
}

///|
test "Chat: ChatError::from_raw preserves ChatError and guards against foreign suberrors" {
  let orig = @Chat.ChatError(
    reason=@Chat.Forbidden,
    message="missing permission",
  )
  let roundtrip = @Chat.ChatError::from_raw(@ffi.js(orig).cast())
  assert_eq(roundtrip, orig)

  let foreign_err = ForeignBoom("not a chat error")
  let decoded = @Chat.ChatError::from_raw(@ffi.js(foreign_err).cast())
  assert_eq(decoded.reason(), @Chat.Unknown("ChatError"))
}

///|
extern "js" fn ffi_test_chat_circ_null_proto() -> @Effect.RawError =
  #| () => {
  #|   const o = Object.create(null);
  #|   o.self = o;
  #|   return o;
  #| }

///|
extern "js" fn ffi_test_chat_markdown_overflow() -> @Effect.RawError =
  #| () => ({
  #|   _tag: "ChatMarkdownError",
  #|   message: "ChatMarkdown failed after 2 part(s): Overflow",
  #|   cause: { _tag: "Overflow" },
  #| })

///|
test "Chat: ChatError::from_raw guards circular null-proto and preserves ChatMarkdownError non-Chat cause tag" {
  let circ_dec = @Chat.ChatError::from_raw(ffi_test_chat_circ_null_proto())
  assert_eq(circ_dec.reason(), @Chat.Unknown("ChatError"))
  assert_true(circ_dec.message().length() > 0)

  let ov_dec = @Chat.ChatError::from_raw(ffi_test_chat_markdown_overflow())
  assert_eq(ov_dec.reason(), @Chat.Unknown("Overflow"))
}

///|
async test "Chat: ChatTest platform, self_id, and calls_json inspection" {
  let base_layer : @Effect.Layer[
    @Chat.ChatTestEnv,
    @Chat.ChatError,
    @Effect.NoEnv,
  ] = @Chat.chat_test_layer(platform="slack", self_id="bot-42")
  let prog : @Effect.Effect[
    (String, String, Int32),
    @Chat.ChatError,
    @Chat.ChatTestEnv,
  ] = @Effect.gen(g => {
    let ct = @Chat.chat_test().bind(g)
    let svc = @Chat.chat_service().bind(g)
    let thread = ct.make_thread(kind="channel").bind(g)
    let _ = svc
      .post_text(platform=thread.platform(), id=thread.id(), "probe-call")
      .bind(g)
    let calls = ct.calls_json().bind(g)
    (ct.platform(), ct.self_id(), calls.length())
  })
  let (platform, self_id, call_count) = prog.provide_layer(base_layer)
    |> @Async.wait
  assert_eq(platform, "slack")
  assert_eq(self_id, "bot-42")
  assert_true(call_count >= 1)
}

///|
struct ChatInteractionParityEnv {
  chat : @Effect.Provided[@Chat.ChatService]
  test_ : @Effect.Provided[@Chat.ChatTest]
  registry : @Effect.Provided[@Chat.Registry]
  handler : @Effect.Provided[@Chat.Handler]
  interaction_registry : @Effect.Provided[@Chat.InteractionRegistry]
}

///|
impl @Chat.HasChatService for ChatInteractionParityEnv with fn chat_service_cap(
  self,
) {
  self.chat
}

///|
impl @Chat.HasChatTest for ChatInteractionParityEnv with fn chat_test_cap(self) {
  self.test_
}

///|
impl @Chat.HasRegistry for ChatInteractionParityEnv with fn registry_cap(self) {
  self.registry
}

///|
impl @Chat.HasHandler for ChatInteractionParityEnv with fn handler_cap(self) {
  self.handler
}

///|
impl @Chat.HasInteractionRegistry for ChatInteractionParityEnv with fn interaction_registry_cap(
  self,
) {
  self.interaction_registry
}

///|
async test "ChatAdapter descriptor/nativeStream, ChatInteraction group/layer/Registry, and Chat schemas" {
  // Constants & error types
  assert_eq(@Chat.chat_error_file_refused(), "file_refused")
  assert_eq(@Chat.chat_error_interaction_expired(), "interaction_expired")
  let md_err = @Chat.ChatMarkdownError::overflow(
    remaining="unposted tail",
    remaining_fence="```ts",
  )
  assert_eq(md_err.remaining(), "unposted tail")
  assert_true(md_err.message().length() > 0)
  assert_eq(@Chat.interaction_ack().tag(), "Ack")
  assert_eq(@Chat.interaction_close().tag(), "Close")

  // Schema checks across ChatError, ChatEvent, ChatHandler, ChatInteraction, ChatMessage, ChatTest, ChatThread, ChatUi
  assert_eq(
    @Chat.chat_error_capability_schema().decode_sync("buttons"),
    "buttons",
  )
  assert_eq(@Chat.chat_error_retry_schema().decode_sync("retry"), "retry")
  assert_eq(
    @Chat.chat_event_thread_kind_schema().decode_sync("channel"),
    "channel",
  )
  assert_eq(
    @Chat.chat_interaction_visibility_schema().decode_sync("ephemeral"),
    "ephemeral",
  )
  assert_eq(
    @Chat.chat_ui_button_style_schema().decode_sync("primary"),
    "primary",
  )

  let parsed_thread = @Chat.chat_thread_from_string_schema().decode_sync(
    "slack:C123",
  )
  assert_eq(parsed_thread.platform(), "slack")
  assert_eq(parsed_thread.id(), "C123")
  let thread_json = Json::object({
    "platform": Json::string("slack"),
    "id": Json::string("C123"),
  })
  let decoded_thread = @Chat.chat_thread_schema()
    .to_codec_json()
    .decode_json_value_sync(thread_json)
  assert_eq(decoded_thread.id(), "C123")

  let _ = @Chat.chat_error_forbidden_schema()
    .to_codec_json()
    .decode_json_value_sync(Json::object({ "_tag": Json::string("Forbidden") }))
  let _ = @Chat.chat_error_invalid_request_schema()
    .to_codec_json()
    .decode_json_value_sync(
      Json::object({ "_tag": Json::string("InvalidRequest") }),
    )
  let _ = @Chat.chat_error_invalid_response_schema()
    .to_codec_json()
    .decode_json_value_sync(
      Json::object({ "_tag": Json::string("InvalidResponse") }),
    )
  let _ = @Chat.chat_error_no_adapter_schema()
    .to_codec_json()
    .decode_json_value_sync(Json::object({ "_tag": Json::string("NoAdapter") }))
  let _ = @Chat.chat_error_not_found_schema()
    .to_codec_json()
    .decode_json_value_sync(Json::object({ "_tag": Json::string("NotFound") }))
  let _ = @Chat.chat_error_platform_unavailable_schema()
    .to_codec_json()
    .decode_json_value_sync(
      Json::object({
        "_tag": Json::string("PlatformUnavailable"),
        "retry": Json::string("retry"),
      }),
    )
  let _ = @Chat.chat_error_rate_limited_schema()
    .to_codec_json()
    .decode_json_value_sync(
      Json::object({ "_tag": Json::string("RateLimited") }),
    )
  let _ = @Chat.chat_error_too_large_schema()
    .to_codec_json()
    .decode_json_value_sync(Json::object({ "_tag": Json::string("TooLarge") }))
  let _ = @Chat.chat_error_transport_schema()
    .to_codec_json()
    .decode_json_value_sync(
      Json::object({
        "_tag": Json::string("Transport"),
        "retry": Json::string("uncertain"),
      }),
    )
  let _ = @Chat.chat_error_unauthenticated_schema()
    .to_codec_json()
    .decode_json_value_sync(
      Json::object({ "_tag": Json::string("Unauthenticated") }),
    )
  let _ = @Chat.chat_error_unknown_schema()
    .to_codec_json()
    .decode_json_value_sync(Json::object({ "_tag": Json::string("Unknown") }))
  let _ = @Chat.chat_error_unsupported_schema()
    .to_codec_json()
    .decode_json_value_sync(
      Json::object({
        "_tag": Json::string("Unsupported"),
        "capability": Json::string("modals"),
      }),
    )

  let _ = @Chat.chat_handler_not_accepted_schema()
    .to_codec_json()
    .decode_json_value_sync(
      Json::object({ "_tag": Json::string("NotAccepted") }),
    )
  let _ = @Chat.chat_test_no_such_element_schema()
    .to_codec_json()
    .decode_json_value_sync(
      Json::object({
        "_tag": Json::string("NoSuchElement"),
        "messageId": Json::string("m1"),
        "id": Json::string("b1"),
      }),
    )
  let _ = @Chat.chat_test_conformance_failure_schema()
    .to_codec_json()
    .decode_json_value_sync(
      Json::object({
        "_tag": Json::string("ConformanceFailure"),
        "rule": Json::string("r"),
        "expected": Json::string("e"),
        "actual": Json::string("a"),
      }),
    )

  let author_json = Json::object({
    "id": Json::string("u1"),
    "isBot": Json::boolean(false),
    "isSelf": Json::boolean(false),
  })
  let msg_json = Json::object({
    "id": Json::string("m1"),
    "thread": thread_json,
    "author": author_json,
    "text": Json::string("hi"),
    "mentions": Json::array([]),
    "attachments": Json::array([]),
    "timestamp": Json::string("2026-01-01T00:00:00.000Z"),
    "raw": Json::object({}),
  })
  let mc_json = Json::object({
    "_tag": Json::string("MessageCreated"),
    "thread": thread_json,
    "kind": Json::string("channel"),
    "message": msg_json,
    "raw": Json::object({}),
  })
  let _ = @Chat.chat_message_attachment_schema()
    .to_codec_json()
    .decode_json_value_sync(Json::object({ "id": Json::string("a1") }))
  let _ = @Chat.chat_message_author_schema()
    .to_codec_json()
    .decode_json_value_sync(author_json)
  let _ = @Chat.chat_message_mention_schema()
    .to_codec_json()
    .decode_json_value_sync(
      Json::object({
        "kind": Json::string("user"),
        "id": Json::string("u1"),
        "start": Json::number(0.0),
        "end": Json::number(3.0),
        "isSelf": Json::boolean(false),
      }),
    )
  let _ = @Chat.chat_message_reply_to_schema()
    .to_codec_json()
    .decode_json_value_sync(Json::object({ "messageId": Json::string("m0") }))
  let _ = @Chat.chat_message_schema()
    .to_codec_json()
    .decode_json_value_sync(msg_json)
  let _ = @Chat.chat_event_message_created_schema()
    .to_codec_json()
    .decode_json_value_sync(mc_json)
  let _ = @Chat.chat_event_reaction_added_schema()
    .to_codec_json()
    .decode_json_value_sync(
      Json::object({
        "_tag": Json::string("ReactionAdded"),
        "thread": thread_json,
        "messageId": Json::string("m1"),
        "userId": Json::string("u2"),
        "emoji": Json::string("👍"),
        "raw": Json::object({}),
      }),
    )
  let _ = @Chat.chat_event_reaction_removed_schema()
    .to_codec_json()
    .decode_json_value_sync(
      Json::object({
        "_tag": Json::string("ReactionRemoved"),
        "thread": thread_json,
        "messageId": Json::string("m1"),
        "userId": Json::string("u2"),
        "emoji": Json::string("👍"),
        "raw": Json::object({}),
      }),
    )
  let _ = @Chat.chat_event_stop_requested_schema()
    .to_codec_json()
    .decode_json_value_sync(
      Json::object({
        "_tag": Json::string("StopRequested"),
        "thread": thread_json,
        "id": Json::string("m1"),
        "userId": Json::string("u2"),
        "messageIds": Json::array([Json::string("m1")]),
        "raw": Json::object({}),
      }),
    )
  let _ = @Chat.chat_event_schema()
    .to_codec_json()
    .decode_json_value_sync(mc_json)

  let link_btn = @Chat.chat_ui_link_button_schema()
    .to_codec_json()
    .decode_json_value_sync(
      Json::object({
        "_tag": Json::string("LinkButton"),
        "label": Json::string("Docs"),
        "url": Json::string("https://example.com"),
      }),
    )
  assert_eq(link_btn.label(), "Docs")
  let _ = @Chat.chat_ui_select_option_schema()
    .to_codec_json()
    .decode_json_value_sync(
      Json::object({ "label": Json::string("One"), "value": Json::string("1") }),
    )
  let _ = @Chat.chat_ui_modal_element_schema()
    .to_codec_json()
    .decode_json_value_sync(
      Json::object({
        "_tag": Json::string("Text"),
        "text": Json::string("Hello"),
      }),
    )
  let _ = @Chat.chat_ui_action_schema()
    .to_codec_json()
    .decode_json_value_sync(
      Json::object({
        "_tag": Json::string("Button"),
        "id": Json::string("b1"),
        "label": Json::string("Go"),
      }),
    )

  let btn_ev_json = Json::object({
    "_tag": Json::string("ButtonClicked"),
    "thread": thread_json,
    "messageId": Json::string("m1"),
    "userId": Json::string("u1"),
    "raw": Json::object({}),
    "id": Json::string("b1"),
  })
  let cmd_ev_json = Json::object({
    "_tag": Json::string("CommandInvoked"),
    "id": Json::string("ping"),
    "text": Json::string("hi"),
    "thread": thread_json,
    "userId": Json::string("u1"),
    "raw": Json::object({}),
  })
  let _ = @Chat.chat_interaction_ack_schema()
    .to_codec_json()
    .decode_json_value_sync(Json::object({ "_tag": Json::string("Ack") }))
  let _ = @Chat.chat_interaction_close_schema()
    .to_codec_json()
    .decode_json_value_sync(Json::object({ "_tag": Json::string("Close") }))
  let _ = @Chat.chat_interaction_late_schema()
    .to_codec_json()
    .decode_json_value_sync(Json::object({ "_tag": Json::string("Late") }))
  let _ = @Chat.chat_interaction_errors_schema()
    .to_codec_json()
    .decode_json_value_sync(
      Json::object({
        "_tag": Json::string("Errors"),
        "errors": Json::object({ "name": Json::string("bad") }),
      }),
    )
  let _ = @Chat.chat_interaction_button_clicked_schema()
    .to_codec_json()
    .decode_json_value_sync(btn_ev_json)
  let _ = @Chat.chat_interaction_select_changed_schema()
    .to_codec_json()
    .decode_json_value_sync(
      Json::object({
        "_tag": Json::string("SelectChanged"),
        "thread": thread_json,
        "messageId": Json::string("m1"),
        "userId": Json::string("u1"),
        "raw": Json::object({}),
        "id": Json::string("s1"),
        "value": Json::string("v1"),
      }),
    )
  let _ = @Chat.chat_interaction_command_invoked_schema()
    .to_codec_json()
    .decode_json_value_sync(cmd_ev_json)
  let _ = @Chat.chat_interaction_modal_submitted_schema()
    .to_codec_json()
    .decode_json_value_sync(
      Json::object({
        "_tag": Json::string("ModalSubmitted"),
        "id": Json::string("mod1"),
        "values": Json::object({ "f": Json::string("v") }),
        "thread": thread_json,
        "userId": Json::string("u1"),
        "raw": Json::object({}),
      }),
    )
  let _ = @Chat.chat_interaction_defer_schema()
    .to_codec_json()
    .decode_json_value_sync(
      Json::object({
        "_tag": Json::string("Defer"),
        "command": cmd_ev_json,
        "visibility": Json::string("ephemeral"),
      }),
    )
  let _ = @Chat.chat_interaction_respond_schema()
    .to_codec_json()
    .decode_json_value_sync(
      Json::object({
        "_tag": Json::string("Respond"),
        "markdown": Json::string("ok"),
        "visibility": Json::string("public"),
      }),
    )
  let _ = @Chat.chat_interaction_open_modal_schema()
    .to_codec_json()
    .decode_json_value_sync(
      Json::object({
        "_tag": Json::string("OpenModal"),
        "modal": Json::object({
          "_tag": Json::string("Modal"),
          "id": Json::string("mod1"),
          "title": Json::string("Title"),
          "elements": Json::array([
            Json::object({
              "_tag": Json::string("Text"),
              "text": Json::string("Hello"),
            }),
          ]),
        }),
      }),
    )
  let _ = @Chat.chat_interaction_schema()
    .to_codec_json()
    .decode_json_value_sync(btn_ev_json)

  // Runtime ChatAdapter + ChatInteraction group/layer/Registry test
  let btn_go : @Chat.Button = @Chat.interaction_button(
    "btn-go",
    label="Go",
    value=@Schema.string(),
  )
  let cmd_ping = @Chat.interaction_command(
    "ping",
    options=@Chat.ChatInteractionOptions::from_json(
      Json::object({ "description": Json::string("Ping") }),
    ),
  )
  let grp = @Chat.interaction_group([btn_go.as_definition()]).add([
    cmd_ping.as_definition(),
  ])
  assert_eq(grp.ids(), ["btn-go", "ping"])

  let test_layer : @Effect.Layer[@Chat.ChatTestEnv, Error, @Effect.NoEnv] = @Chat.chat_test_layer(
    platform="slack",
    self_id="bot-9",
  )
  let int_layer : @Effect.Layer[@Chat.InteractionEnv, Error, @Effect.NoEnv] = @Chat.interaction_layer()
  let merged_base : @Effect.Layer[
    ChatInteractionParityEnv,
    Error,
    @Effect.NoEnv,
  ] = test_layer.merge2(int_layer, fn(t, i) {
    ChatInteractionParityEnv::{
      chat: t.chat,
      test_: t.chat_test,
      registry: t.registry,
      handler: i.handler,
      interaction_registry: i.registry,
    }
  })

  let prog : @Effect.Effect[
    (Int32, Int32, Bool, Bool),
    Error,
    ChatInteractionParityEnv,
  ] = @Effect.gen(g => {
    let _cs = @Chat.chat_service().bind(g)
    let _hd = @Chat.handler().bind(g)
    let reg = @Chat.registry().bind(g)
    let ct = @Chat.chat_test().bind(g)
    let ireg = @Chat.interaction_registry().bind(g)

    let descs = reg.descriptors().bind(g)
    let adapter = reg.get("slack").or_die().bind(g)
    let ad_desc = adapter.descriptor()
    assert_eq(ad_desc.platform(), "slack")
    assert_true(ad_desc.message_length() > 0)
    assert_true(ad_desc.capabilities().length() > 0)

    let thread = ct.make_thread().bind(g)
    let stream_ok = match adapter.native_stream() {
      Some(ns) => {
        let posted = ns
          .start(platform=thread.platform(), id=thread.id(), markdown="Hello ")
          .or_die()
          .bind(g)
        let app = ns
          .append(
            platform=thread.platform(),
            id=thread.id(),
            message_id=posted.id(),
            markdown="world",
            flush=true,
          )
          .or_die()
          .bind(g)
        let stopped = ns
          .stop(
            platform=thread.platform(),
            id=thread.id(),
            message_id=posted.id(),
          )
          .or_die()
          .bind(g)
        app.state == "open" && app.held == 0 && !stopped
      }
      None => false
    }

    let handlers : Map[
      String,
      (@Chat.ChatInteractionEvent) -> @Effect.Effect[
        @Schema.Unknown,
        @Effect.NoError,
        @Effect.NoEnv,
      ],
    ] = Map([])
    handlers.set("btn-go", fn(_ev) {
      @Effect.succeed(@Chat.interaction_ack().to_unknown())
    })
    handlers.set("ping", fn(_ev) {
      @Effect.succeed(@Chat.interaction_ack().to_unknown())
    })
    let reg_layer : @Effect.Layer[
      @Effect.NoEnv,
      Error,
      ChatInteractionParityEnv,
    ] = grp.to_layer(handlers)
    let built_ok : @Effect.Effect[Bool, Error, @Effect.NoEnv] = @Effect.succeed(
      true,
    )
    let _ = built_ok.provide_layer(reg_layer).bind(g)
    let got_btn = ireg.get("btn-go").bind(g)
    assert_true(got_btn is Some(_))

    let extra_btn : @Chat.Button = @Chat.interaction_button(
      "btn-extra",
      label="Extra",
      value=@Schema.string(),
    )
    let reg_entry = @Chat.InteractionRegistered::make(
      definition=extra_btn.as_definition(),
      handle=fn(_ev) { @Effect.succeed(@Chat.interaction_ack().to_unknown()) },
    )
    assert_eq(reg_entry.definition().id(), "btn-extra")
    assert_eq(reg_entry.definition().kind(), "button")
    ireg.register([reg_entry]).bind(g)
    let got_some = ireg.get("btn-extra").bind(g)
    let got_none = ireg.get("nonexistent").bind(g)
    (
      descs.length(),
      ad_desc.message_length(),
      stream_ok,
      got_some is Some(_) && got_none is None,
    )
  })
  let (desc_len, msg_len, stream_ok, ireg_ok) = prog.provide_layer(merged_base)
    |> @Async.wait
  assert_eq(desc_len, 1)
  assert_true(msg_len > 0)
  assert_true(stream_ok)
  assert_true(ireg_ok)
}
