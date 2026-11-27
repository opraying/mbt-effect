///|
struct BedrockDeps {
  http : @Effect.Provided[@Http.HttpClient]
  crypto : @Crypto.CryptoServices
}

///|
impl @Http.HasHttpClient for BedrockDeps with fn http_client_cap(self) {
  self.http
}

///|
impl @Crypto.HasDigest for BedrockDeps with fn digest_cap(self) {
  self.crypto.digest_cap()
}

///|
impl @Crypto.HasMac for BedrockDeps with fn mac_cap(self) {
  self.crypto.mac_cap()
}

///|
async test "AiBedrock: typed client_layer, language_model_layer, and model_layer discharge" {
  let mock_http = @Http.HttpClient::make(fn(req) {
    Ok(@Http.HttpClientResponse::mock(req, status=200, body="{}"))
  })
  let http_layer : @Effect.Layer[
    @Effect.Provided[@Http.HttpClient],
    @Crypto.CryptoError,
    @Effect.NoEnv,
  ] = @Http.layer(mock_http)
  let crypto_layer : @Effect.Layer[
    @Crypto.CryptoServices,
    @Crypto.CryptoError,
    @Effect.NoEnv,
  ] = @Crypto.web_crypto_layer_async()
  let deps_layer : @Effect.Layer[
    BedrockDeps,
    @Crypto.CryptoError,
    @Effect.NoEnv,
  ] = @Effect.Layer::merge2(http_layer, crypto_layer, fn(
    http,
    crypto,
  ) -> BedrockDeps {
    { http, crypto, }
  })

  let api_key = @Providers.Redacted::make("br-test-key")
  let lm_layer : @Effect.Layer[
    @Effect.Provided[@Ai.LanguageModel],
    @Crypto.CryptoError,
    @Effect.NoEnv,
  ] = @AiBedrock.model_layer(
    "anthropic.claude-3-5-sonnet",
    region="us-east-1",
    api_key~,
  ).provide(deps_layer)
  let client_only : @Effect.Layer[
    @Effect.Provided[@AiBedrock.AmazonBedrockClient],
    @Crypto.CryptoError,
    @Effect.NoEnv,
  ] = @AiBedrock.client_layer(region="us-west-2", api_key~).provide(deps_layer)

  let check_lm : @Effect.Effect[
    Bool,
    @Crypto.CryptoError,
    @Effect.Provided[@Ai.LanguageModel],
  ] = @Ai.language_model().map(fn(_lm) { true })
  let check_client : @Effect.Effect[
    Bool,
    @Crypto.CryptoError,
    @Effect.Provided[@AiBedrock.AmazonBedrockClient],
  ] = @AiBedrock.amazon_bedrock_client().map(fn(_c) { true })

  assert_eq(check_lm.provide_layer(lm_layer) |> @Async.wait, true)
  assert_eq(check_client.provide_layer(client_only) |> @Async.wait, true)
}

///|
async test "AiBedrock: typed generated layer overrides and converse accessors" {
  let converse_body = "{\"output\":{\"message\":{\"role\":\"assistant\",\"content\":[{\"text\":\"hello bedrock\"}]}},\"usage\":{\"inputTokens\":2,\"outputTokens\":4,\"totalTokens\":6},\"stopReason\":\"end_turn\"}"
  let mock_http = @Http.HttpClient::make(fn(req) {
    Ok(@Http.HttpClientResponse::mock(req, status=200, body=converse_body))
  })
  let http_layer : @Effect.Layer[
    @Effect.Provided[@Http.HttpClient],
    @Crypto.CryptoError,
    @Effect.NoEnv,
  ] = @Http.layer(mock_http)
  let crypto_layer : @Effect.Layer[
    @Crypto.CryptoServices,
    @Crypto.CryptoError,
    @Effect.NoEnv,
  ] = @Crypto.web_crypto_layer_async()
  let deps_layer : @Effect.Layer[
    BedrockDeps,
    @Crypto.CryptoError,
    @Effect.NoEnv,
  ] = @Effect.Layer::merge2(http_layer, crypto_layer, fn(
    http,
    crypto,
  ) -> BedrockDeps {
    { http, crypto, }
  })
  let client_opts = @AiBedrock.AmazonBedrockClientOptions::from_json({
    "region": "us-east-1",
    "apiUrl": "https://bedrock.example.test",
    "apiKey": "br-test-key",
  })
  let br_client_layer : @Effect.Layer[
    @Effect.Provided[@AiBedrock.AmazonBedrockClient],
    @Crypto.CryptoError,
    @Effect.NoEnv,
  ] = @AiBedrock.amazon_bedrock_client_layer(client_opts).provide(deps_layer)
  let br_lm_layer : @Effect.Layer[
    @Effect.Provided[@Ai.LanguageModel],
    @Crypto.CryptoError,
    @Effect.NoEnv,
  ] = @AiBedrock.amazon_bedrock_language_model_model(
    "anthropic.claude-3-5-sonnet",
    structured_outputs=true,
  ).provide(br_client_layer)

  let check_lm : @Effect.Effect[
    Bool,
    @Crypto.CryptoError,
    @Effect.Provided[@Ai.LanguageModel],
  ] = @Ai.language_model().map(fn(_m) { true })
  assert_eq(check_lm.provide_layer(br_lm_layer) |> @Async.wait, true)

  let req = @AiBedrock.AmazonBedrockClientRequest::from_json({
    "modelId": "anthropic.claude-3-5-sonnet",
    "messages": [{ "role": "user", "content": [{ "text": "hi" }] }],
  })
  let prog : @Effect.Effect[
    String,
    @Ai.AiError,
    @Effect.Provided[@AiBedrock.AmazonBedrockClient],
  ] = @AiBedrock.amazon_bedrock_client().flat_map(fn(cli) {
    cli.converse(request=req).map(fn(res) { res.to_json().stringify() })
  })
  let err_prog : @Effect.Effect[
    String,
    Error,
    @Effect.Provided[@AiBedrock.AmazonBedrockClient],
  ] = prog.map_error(fn(e) -> Error { e })
  let err_layer : @Effect.Layer[
    @Effect.Provided[@AiBedrock.AmazonBedrockClient],
    Error,
    @Effect.NoEnv,
  ] = br_client_layer.map_error(fn(e) -> Error { e })
  let json_str = err_prog.provide_layer(err_layer) |> @Async.wait
  assert_true(json_str.contains("hello bedrock"))
}

///|
test "AiBedrock: AmazonBedrockSchema exports decode, encode, validate, and JSON schema" {
  // KnownStopReason & StopReason
  let ksr = @AiBedrock.amazon_bedrock_schema_known_stop_reason()
  let decoded_ksr = ksr.decode_json_value_sync("end_turn")
  assert_eq(@Schema.unknown_to_json(decoded_ksr), "end_turn")
  assert_false(ksr.is_valid(@Schema.json_to_unknown("custom_reason")))

  let sr = @AiBedrock.amazon_bedrock_schema_stop_reason()
  assert_eq(
    @Schema.unknown_to_json(sr.decode_json_value_sync("tool_use")),
    "tool_use",
  )
  assert_true(sr.is_valid(@Schema.json_to_unknown("custom_reason")))

  // TokenUsage
  let usage_s = @AiBedrock.amazon_bedrock_schema_token_usage()
  let decoded_usage = usage_s.decode_json_value_sync({
    "inputTokens": 10,
    "outputTokens": 5,
    "totalTokens": 15,
  })
  assert_true(
    usage_s.encode_json_value_sync(decoded_usage)
    is Object(
      {
        "inputTokens": Number(10.0, ..),
        "outputTokens": Number(5.0, ..),
        "totalTokens": Number(15.0, ..),
        ..
      },
    ),
  )

  // CachePointBlock
  let cp_s = @AiBedrock.amazon_bedrock_schema_cache_point_block()
  let decoded_cp = cp_s.decode_json_value_sync({
    "type": "default",
    "ttl": "5m",
  })
  assert_true(cp_s.is_valid(decoded_cp))

  // ConverseRequest & ConverseResponse & Message & ContentBlock
  let req_s = @AiBedrock.amazon_bedrock_schema_converse_request()
  let decoded_req = req_s.decode_json_value_sync({
    "modelId": "anthropic.claude-3-5-sonnet-20241022-v2:0",
    "messages": [{ "role": "user", "content": [{ "text": "hello" }] }],
  })
  assert_true(req_s.is_valid(decoded_req))
  assert_true(req_s.to_json_schema_document() is Object(_))
  assert_true(usage_s.to_json_schema_document() is Object(_))
  assert_true(cp_s.to_json_schema_document() is Object(_))

  let resp_s = @AiBedrock.amazon_bedrock_schema_converse_response()
  let decoded_resp = resp_s.decode_json_value_sync({
    "output": {
      "message": { "role": "assistant", "content": [{ "text": "hi" }] },
    },
    "usage": { "inputTokens": 3, "outputTokens": 2, "totalTokens": 5 },
    "stopReason": "end_turn",
  })
  assert_true(resp_s.is_valid(decoded_resp))

  // Stream events & exception
  let stream_ev_s = @AiBedrock.amazon_bedrock_schema_converse_stream_event()
  let decoded_ev = stream_ev_s.decode_json_value_sync({
    "messageStart": { "role": "assistant" },
  })
  assert_true(stream_ev_s.is_valid(decoded_ev))

  let unk_ev_s = @AiBedrock.amazon_bedrock_schema_unknown_converse_stream_event()
  let decoded_unk = unk_ev_s.decode_json_value_sync({
    "vendorEvent": { "ok": true },
  })
  assert_true(unk_ev_s.is_valid(decoded_unk))

  let exc_s = @AiBedrock.amazon_bedrock_schema_converse_stream_exception()
  let decoded_exc = exc_s.decode_json_value_sync({ "message": "throttled" })
  assert_true(exc_s.is_valid(decoded_exc))

  // All 38 exported schemas resolve cleanly and reject non-matching primitive input
  let all_schemas : Array[@Schema.Schema[@Schema.Unknown, @Schema.Unknown]] = [
    @AiBedrock.amazon_bedrock_schema_known_stop_reason(),
    @AiBedrock.amazon_bedrock_schema_stop_reason(),
    @AiBedrock.amazon_bedrock_schema_token_usage(),
    @AiBedrock.amazon_bedrock_schema_tool_use_block(),
    @AiBedrock.amazon_bedrock_schema_tool_result_content_block(),
    @AiBedrock.amazon_bedrock_schema_tool_result_block(),
    @AiBedrock.amazon_bedrock_schema_reasoning_text_block(),
    @AiBedrock.amazon_bedrock_schema_reasoning_content_block(),
    @AiBedrock.amazon_bedrock_schema_cache_point_block(),
    @AiBedrock.amazon_bedrock_schema_image_format(),
    @AiBedrock.amazon_bedrock_schema_image_block(),
    @AiBedrock.amazon_bedrock_schema_document_format(),
    @AiBedrock.amazon_bedrock_schema_document_block(),
    @AiBedrock.amazon_bedrock_schema_content_block(),
    @AiBedrock.amazon_bedrock_schema_message(),
    @AiBedrock.amazon_bedrock_schema_system_content_block(),
    @AiBedrock.amazon_bedrock_schema_inference_configuration(),
    @AiBedrock.amazon_bedrock_schema_tool_specification(),
    @AiBedrock.amazon_bedrock_schema_tool(),
    @AiBedrock.amazon_bedrock_schema_tool_choice(),
    @AiBedrock.amazon_bedrock_schema_tool_configuration(),
    @AiBedrock.amazon_bedrock_schema_json_schema_definition(),
    @AiBedrock.amazon_bedrock_schema_output_format(),
    @AiBedrock.amazon_bedrock_schema_output_config(),
    @AiBedrock.amazon_bedrock_schema_guardrail_configuration(),
    @AiBedrock.amazon_bedrock_schema_converse_request(),
    @AiBedrock.amazon_bedrock_schema_converse_metrics(),
    @AiBedrock.amazon_bedrock_schema_converse_response(),
    @AiBedrock.amazon_bedrock_schema_message_start_event(),
    @AiBedrock.amazon_bedrock_schema_content_block_start_event(),
    @AiBedrock.amazon_bedrock_schema_content_block_delta(),
    @AiBedrock.amazon_bedrock_schema_content_block_delta_event(),
    @AiBedrock.amazon_bedrock_schema_content_block_stop_event(),
    @AiBedrock.amazon_bedrock_schema_message_stop_event(),
    @AiBedrock.amazon_bedrock_schema_converse_stream_metadata_event(),
    @AiBedrock.amazon_bedrock_schema_unknown_converse_stream_event(),
    @AiBedrock.amazon_bedrock_schema_converse_stream_event(),
    @AiBedrock.amazon_bedrock_schema_converse_stream_exception(),
  ]
  assert_eq(all_schemas.length(), 38)
  let invalid = @Schema.json_to_unknown(12345)
  for s in all_schemas {
    assert_false(s.is_valid(invalid))
  }
}
