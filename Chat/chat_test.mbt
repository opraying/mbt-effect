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
test "Chat: Effect.run_sync with ChatTest.layer" {
  let eff : @Effect.Effect[String, @Effect.NoError, @Effect.NoEnv] = @Effect.gen(g => {
      ignore(g.bind(@Effect.succeed(1)))
      "chat-ready"
    },
  )
  let out = eff.provide_layer(@Chat.test_layer()).run_sync()
  assert_eq(out, "chat-ready")
}
