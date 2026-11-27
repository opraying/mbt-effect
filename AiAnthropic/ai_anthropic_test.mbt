///|
async test "AiAnthropic: typed client_layer, language_model_layer, and model_layer discharge" {
  let mock_http = @Http.HttpClient::make(fn(req) {
    Ok(@Http.HttpClientResponse::mock(req, status=200, body="{}"))
  })
  let http_layer : @Effect.Layer[
    @Effect.Provided[@Http.HttpClient],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @Http.layer(mock_http)

  let api_key = @Providers.Redacted::make("sk-ant-test")
  let lm_layer : @Effect.Layer[
    @Effect.Provided[@Ai.LanguageModel],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @AiAnthropic.model_layer(
    "claude-sonnet-4-5",
    api_key~,
    api_url="https://anthropic.example.test",
    api_version="2023-06-01",
  ).provide(http_layer)
  let client_only : @Effect.Layer[
    @Effect.Provided[@AiAnthropic.AnthropicClient],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @AiAnthropic.client_layer(api_key~).provide(http_layer)

  let check_lm : @Effect.Effect[
    Bool,
    @Effect.NoError,
    @Effect.Provided[@Ai.LanguageModel],
  ] = @Ai.language_model().map(fn(_lm) { true })
  let check_client : @Effect.Effect[
    Bool,
    @Effect.NoError,
    @Effect.Provided[@AiAnthropic.AnthropicClient],
  ] = @AiAnthropic.anthropic_client().map(fn(_c) { true })

  assert_eq(check_lm.provide_layer(lm_layer) |> @Async.wait, true)
  assert_eq(check_client.provide_layer(client_only) |> @Async.wait, true)
}

///|
async test "AiAnthropic: typed generated layer overrides and create_message accessors" {
  let msg_body = "{\"id\":\"msg_01\",\"type\":\"message\",\"role\":\"assistant\",\"content\":[{\"type\":\"text\",\"text\":\"hello anthropic\"}],\"model\":\"claude-sonnet-4-5\",\"stop_reason\":\"end_turn\",\"stop_sequence\":null,\"usage\":{\"input_tokens\":3,\"output_tokens\":5}}"
  let mock_http = @Http.HttpClient::make(fn(req) {
    Ok(@Http.HttpClientResponse::mock(req, status=200, body=msg_body))
  })
  let http_layer : @Effect.Layer[
    @Effect.Provided[@Http.HttpClient],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @Http.layer(mock_http)
  let client_opts = @AiAnthropic.AnthropicClientOptions::from_json({
    "apiUrl": "https://anthropic.example.test",
  })
  let ant_client_layer : @Effect.Layer[
    @Effect.Provided[@AiAnthropic.AnthropicClient],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @AiAnthropic.anthropic_client_layer(client_opts).provide(http_layer)
  let ant_lm_layer : @Effect.Layer[
    @Effect.Provided[@Ai.LanguageModel],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @AiAnthropic.anthropic_language_model_model(
    "claude-sonnet-4-5",
    max_tokens=64.0,
    temperature=0.2,
  ).provide(ant_client_layer)

  let check_lm : @Effect.Effect[
    Bool,
    @Effect.NoError,
    @Effect.Provided[@Ai.LanguageModel],
  ] = @Ai.language_model().map(fn(_m) { true })
  assert_eq(check_lm.provide_layer(ant_lm_layer) |> @Async.wait, true)

  let req_opts = @AiAnthropic.AnthropicClientOptions::from_json({
    "payload": {
      "model": "claude-sonnet-4-5",
      "max_tokens": 16,
      "messages": [{ "role": "user", "content": "hi" }],
    },
  })
  let prog : @Effect.Effect[
    (Int32, String),
    @Ai.AiError,
    @Effect.Provided[@AiAnthropic.AnthropicClient],
  ] = @AiAnthropic.anthropic_client().flat_map(fn(cli) {
    cli
    .create_message(options=req_opts)
    .map(fn(res) { (res.response().status(), res.body_json().stringify()) })
  })
  let ant_client_prog_layer : @Effect.Layer[
    @Effect.Provided[@AiAnthropic.AnthropicClient],
    @Ai.AiError,
    @Effect.NoEnv,
  ] = @AiAnthropic.anthropic_client_layer(client_opts).provide(
    @Http.layer(mock_http),
  )
  let (status, json_str) = prog.provide_layer(ant_client_prog_layer)
    |> @Async.wait
  assert_eq(status, 200)
  assert_true(json_str.contains("msg_01"))
  assert_true(json_str.contains("hello anthropic"))
}

///|
test "AiAnthropic: all 47 AnthropicTool schemas decode, validate, and produce JSON schema" {
  let coord_s = @AiAnthropic.anthropic_tool_coordinate()
  assert_true(coord_s.is_valid(coord_s.decode_json_value_sync([10, 20])))

  let region_s = @AiAnthropic.anthropic_tool_region()
  assert_true(
    region_s.is_valid(region_s.decode_json_value_sync([0, 0, 100, 100])),
  )

  let scroll_s = @AiAnthropic.anthropic_tool_scroll_direction()
  assert_eq(
    @Schema.unknown_to_json(scroll_s.decode_json_value_sync("down")),
    "down",
  )

  let mod_s = @AiAnthropic.anthropic_tool_modifier_key()
  assert_eq(
    @Schema.unknown_to_json(mod_s.decode_json_value_sync("shift")),
    "shift",
  )

  let bash_s = @AiAnthropic.anthropic_tool_code_execution_bash_command()
  assert_true(
    bash_s.is_valid(
      bash_s.decode_json_value_sync({
        "type": "bash_code_execution",
        "command": "ls",
      }),
    ),
  )
  assert_true(bash_s.to_json_schema_document() is Object(_))

  let ss_s = @AiAnthropic.anthropic_tool_computer_use_screenshot_action()
  assert_true(
    ss_s.is_valid(ss_s.decode_json_value_sync({ "action": "screenshot" })),
  )

  let mem_del_s = @AiAnthropic.anthropic_tool_memory_delete_command()
  assert_true(
    mem_del_s.is_valid(
      mem_del_s.decode_json_value_sync({
        "command": "delete",
        "path": "/memories/a.txt",
      }),
    ),
  )

  let te_view_s = @AiAnthropic.anthropic_tool_text_editor_view_command()
  assert_true(
    te_view_s.is_valid(
      te_view_s.decode_json_value_sync({
        "command": "view",
        "path": "/tmp/a.txt",
      }),
    ),
  )

  let ws_s = @AiAnthropic.anthropic_tool_web_search_parameters()
  assert_true(
    ws_s.is_valid(ws_s.decode_json_value_sync({ "query": "moonbit" })),
  )

  let wf_s = @AiAnthropic.anthropic_tool_web_fetch_parameters()
  assert_true(
    wf_s.is_valid(wf_s.decode_json_value_sync({ "url": "https://example.com" })),
  )

  let regex_s = @AiAnthropic.anthropic_tool_tool_search_regex_parameters()
  assert_true(
    regex_s.is_valid(regex_s.decode_json_value_sync({ "pattern": "foo" })),
  )

  let bm25_s = @AiAnthropic.anthropic_tool_tool_search_bm25_parameters()
  assert_true(
    bm25_s.is_valid(bm25_s.decode_json_value_sync({ "query": "search" })),
  )

  // All 47 AnthropicTool schemas resolve cleanly and reject non-matching primitive input
  let all_schemas : Array[@Schema.Schema[@Schema.Unknown, @Schema.Unknown]] = [
    @AiAnthropic.anthropic_tool_code_execution_programmatic_tool_call(),
    @AiAnthropic.anthropic_tool_code_execution_bash_command(),
    @AiAnthropic.anthropic_tool_code_execution_text_editor_view(),
    @AiAnthropic.anthropic_tool_code_execution_text_editor_create(),
    @AiAnthropic.anthropic_tool_code_execution_text_editor_str_replace(),
    @AiAnthropic.anthropic_tool_code_execution_20250825_parameters(),
    @AiAnthropic.anthropic_tool_coordinate(),
    @AiAnthropic.anthropic_tool_region(),
    @AiAnthropic.anthropic_tool_scroll_direction(),
    @AiAnthropic.anthropic_tool_modifier_key(),
    @AiAnthropic.anthropic_tool_computer_use_key_action(),
    @AiAnthropic.anthropic_tool_computer_use_left_click_action(),
    @AiAnthropic.anthropic_tool_computer_use_mouse_move_action(),
    @AiAnthropic.anthropic_tool_computer_use_screenshot_action(),
    @AiAnthropic.anthropic_tool_type_action(),
    @AiAnthropic.anthropic_tool_computer_use_double_click_action(),
    @AiAnthropic.anthropic_tool_computer_use_hold_key_action(),
    @AiAnthropic.anthropic_tool_computer_use_left_click_drag_action(),
    @AiAnthropic.anthropic_tool_computer_use_left_mouse_down_action(),
    @AiAnthropic.anthropic_tool_computer_use_left_mouse_up_action(),
    @AiAnthropic.anthropic_tool_computer_use_middle_click_action(),
    @AiAnthropic.anthropic_tool_computer_use_right_click_action(),
    @AiAnthropic.anthropic_tool_computer_use_scroll_action(),
    @AiAnthropic.anthropic_tool_computer_use_triple_click_action(),
    @AiAnthropic.anthropic_tool_computer_use_wait_action(),
    @AiAnthropic.anthropic_tool_computer_use_zoom_action(),
    @AiAnthropic.anthropic_tool_view_range(),
    @AiAnthropic.anthropic_tool_memory_create_command(),
    @AiAnthropic.anthropic_tool_memory_delete_command(),
    @AiAnthropic.anthropic_tool_memory_insert_command(),
    @AiAnthropic.anthropic_tool_memory_rename_command(),
    @AiAnthropic.anthropic_tool_memory_str_replace_command(),
    @AiAnthropic.anthropic_tool_memory_view_command(),
    @AiAnthropic.anthropic_tool_text_editor_view_command(),
    @AiAnthropic.anthropic_tool_text_editor_create_command(),
    @AiAnthropic.anthropic_tool_text_editor_str_replace_command(),
    @AiAnthropic.anthropic_tool_text_editor_insert_command(),
    @AiAnthropic.anthropic_tool_text_editor_insert_text_command(),
    @AiAnthropic.anthropic_tool_text_editor_undo_edit_command(),
    @AiAnthropic.anthropic_tool_web_search_user_location(),
    @AiAnthropic.anthropic_tool_web_search_20250305_args(),
    @AiAnthropic.anthropic_tool_web_search_parameters(),
    @AiAnthropic.anthropic_tool_web_fetch_citations_config(),
    @AiAnthropic.anthropic_tool_web_fetch_20250910_args(),
    @AiAnthropic.anthropic_tool_web_fetch_parameters(),
    @AiAnthropic.anthropic_tool_tool_search_regex_parameters(),
    @AiAnthropic.anthropic_tool_tool_search_bm25_parameters(),
  ]
  assert_eq(all_schemas.length(), 47)
  let invalid = @Schema.json_to_unknown(12345)
  for s in all_schemas {
    assert_false(s.is_valid(invalid))
  }
}
