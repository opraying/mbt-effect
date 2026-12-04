///|
struct AddInput {
  a : Int32
  b : Int32
}

///|
struct Summary {
  answer : Int32
}

///|
struct AgentEnv {
  lm : @Effect.Provided[@Ai.LanguageModel]
  tools : @Effect.Provided[@Ai.ToolHandlers]
}

///|
impl @Ai.HasLanguageModel for AgentEnv with fn language_model_cap(self) {
  self.lm
}

///|
impl @Ai.HasToolHandlers for AgentEnv with fn tool_handlers_cap(self) {
  self.tools
}

///|
async test "Ai: Prompt, Tool + Toolkit execution, structured generate_object, and stream_text" {
  let add_schema : @Schema.Schema[AddInput, @Schema.Wire] = @Schema.struct2(
    fn(a, b) -> AddInput { { a, b, } },
    @Schema.field("a", @Schema.int(), fn(x) { x.a }),
    @Schema.field("b", @Schema.int(), fn(x) { x.b }),
  )
  let summary_schema : @Schema.Schema[Summary, @Schema.Wire] = @Schema.struct1(
    fn(answer) -> Summary { { answer, } },
    @Schema.field("answer", @Schema.int(), fn(s) { s.answer }),
  )

  let executed_sums : Array[Int32] = []
  let add_tool = @Ai.Tool::make(
    "Add",
    description="Sum two integers",
    parameters=add_schema,
    success=@Schema.int(),
  )
  let toolkit = @Ai.Toolkit::empty().add(add_tool)
  let tools_layer = toolkit.to_layer([
    add_tool.handler(fn(inp) {
      let sum = inp.a + inp.b
      executed_sums.push(sum)
      @Effect.succeed(sum)
    }),
  ])

  let lm_layer = @Ai.LanguageModel::mock_layer(
    fn(tool_names) {
      if tool_names.contains("Add") {
        [
          @Ai.ToolCallJson(
            id="call-1",
            name="Add",
            params_json="{\"a\":19,\"b\":23}",
          ),
          @Ai.Text("The sum is 42"),
        ]
      } else {
        [@Ai.Text("{\"answer\":42}")]
      }
    },
    on_stream=fn() { ["Hel", "lo!"] },
  )

  let env_layer : @Effect.Layer[AgentEnv, Error, @Effect.NoEnv] = @Effect.Layer::merge2(
    lm_layer,
    tools_layer,
    fn(lm, tools) -> AgentEnv { { lm, tools, } },
  )

  let prompt = @Ai.Prompt::system("You are a calculator").concat(
    @Ai.Prompt::user("Compute 19 + 23"),
  )
  let workflow : @Effect.Effect[
    (String, Int32, Array[@Ai.StreamChunk]),
    Error,
    AgentEnv,
  ] = @Effect.gen(g => {
    let r1 = @Ai.generate_text_with_tools(prompt, toolkit~).bind(g)
    let obj = @Ai.generate_object(
      @Ai.Prompt::from_text("json"),
      schema=summary_schema,
    ).bind(g)
    let chunks = @Ai.stream_text(@Ai.Prompt::from_text("greet"))
      .map_error(fn(e) -> Error { e })
      .run_collect()
      .bind(g)
    (r1.text, obj.answer, chunks)
  })

  let (txt, ans, chunks) = workflow.provide_layer(env_layer) |> @Async.wait
  assert_eq(txt, "The sum is 42")
  assert_eq(executed_sums, [42])
  assert_eq(ans, 42)
  assert_eq(chunks, [
    @Ai.TextDelta("Hel"),
    @Ai.TextDelta("lo!"),
    @Ai.Finish("stop"),
  ])
}

///|
struct ChatEmbEnv {
  lm : @Effect.Provided[@Ai.LanguageModel]
  emb : @Effect.Provided[@Ai.EmbeddingModel]
}

///|
impl @Ai.HasLanguageModel for ChatEmbEnv with fn language_model_cap(self) {
  self.lm
}

///|
impl @Ai.HasEmbeddingModel for ChatEmbEnv with fn embedding_model_cap(self) {
  self.emb
}

///|
async test "multi-turn Chat json persistence and EmbeddingModel batching" {
  let mut turns : Int32 = 0
  let lm_layer = @Ai.LanguageModel::mock_layer(fn(_tools) {
    turns += 1
    [@Ai.Text("reply#\{turns}")]
  })
  let emb_layer = @Ai.EmbeddingModel::mock_layer(
    fn(inputs) { inputs.map(fn(s) { [s.length().to_double(), 0.5] }) },
    tokens_per_input=3,
  )
  let layer : @Effect.Layer[ChatEmbEnv, Error, @Effect.NoEnv] = @Effect.Layer::merge2(
    lm_layer,
    emb_layer,
    fn(lm, emb) { ChatEmbEnv::{ lm, emb, } },
  )
  let prog : @Effect.Effect[
    (String, String, Array[Double], Int32?),
    Error,
    ChatEmbEnv,
  ] = @Effect.gen(g => {
    let chat = @Ai.Chat::empty().bind(g)
    let r1 = chat
      .generate_text(@Ai.Prompt::from_text("hi"))
      .bind_map(g, fn(e) -> Error { e })
    let saved = chat.export_json().bind(g)
    let restored = @Ai.Chat::from_json(saved).bind(g)
    let r2 = restored
      .generate_text(@Ai.Prompt::from_text("again"))
      .bind_map(g, fn(e) -> Error { e })
    let v1 = @Ai.embed("holt").bind_map(g, fn(e) -> Error { e })
    let (_vs, toks) = @Ai.embed_many(["a", "bb"]).bind_map(g, fn(e) -> Error {
      e
    })
    (r1.text, r2.text, v1, toks)
  })
  assert_eq(
    prog.provide_layer(layer) |> @Async.wait,
    ("reply#1", "reply#2", [4.0, 0.5], Some(6)),
  )
}

///|
/// A test decision model answering with fixed provider answers.
extern "js" fn scripted_decision_model_layer(answers_json : String) -> @ffi.Js =
  #| (answersJson) => Promise.all([import("effect/Effect"), import("effect/Layer"), import("effect/ai/DecisionModel")])
  #|   .then(([Effect, Layer, DM]) => Layer.effect(DM.DecisionModel, DM.make({
  #|     decide: () => Effect.succeed({
  #|       answers: JSON.parse(answersJson),
  #|       usage: { inputTokens: 1, outputTokens: 1 },
  #|       id: "resp-1",
  #|     }),
  #|   })))

///|
async test "DecisionSpec::decide answers classify / rate / probability decisions" {
  let triage : @Ai.DecisionSpec[String] = @Ai.DecisionSpec::new(
    input=@Schema.string(),
    [
      (
        "topic",
        Classify(instructions="What is it about?", criteria=[
          ("billing", Some("Payments and invoices")),
          ("bug", None),
        ]),
      ),
      (
        "severity",
        Rate(instructions="How severe?", levels=[("low", None), ("high", None)]),
      ),
      (
        "spam",
        Probability(instructions="Is it spam?", when_true=None, when_false=None),
      ),
    ],
  )
  let answers : Json = {
    "topic": {
      "_tag": "Classify",
      "label": "bug",
      "probabilities": { "billing": 0.1, "bug": 0.9 },
    },
    "severity": {
      "_tag": "Rate",
      "rating": 1,
      "probabilities": { "low": 0.3, "high": 0.7 },
    },
    "spam": { "_tag": "Probability", "probability": 0.25 },
  }
  let layer : @Effect.Layer[
    @Effect.Provided[@Ai.DecisionModel],
    @Ai.AiError,
    @Effect.NoEnv,
  ] = @Effect.Layer::unsafe_from_promise(fn() {
    scripted_decision_model_layer(answers.stringify())
  })
  let result = @Async.wait(
    triage.decide("the app crashes on login").provide_layer(layer),
  )
  assert_eq(result.id, Some("resp-1"))
  guard result.answers.get("topic") is Some(Label(label~, probabilities~, ..)) else {
    fail("topic is not a Label")
  }
  assert_eq(label, "bug")
  assert_eq(probabilities.get("bug"), Some(0.9))
  guard result.answers.get("severity") is Some(Rating(label~, ..)) else {
    fail("severity is not a Rating")
  }
  assert_eq(label, "high")
  assert_eq(result.answers.get("spam"), Some(Chance(0.25)))
}

///|
priv struct CalcBias {
  offset : Int32
}

///|
impl @Effect.ServiceTag for CalcBias with fn service_id() {
  "test/AiCalcBias"
}

///|
priv struct WireSumResult {
  total : Int64
  label : String
}

///|
async test "Ai: service-ful Tool::handler_in, wire encodedResult with Int64, Toolkit::merge, and stream_text_with_tools" {
  let add_schema : @Schema.Schema[AddInput, @Schema.Wire] = @Schema.object(fn(
    o,
  ) {
    let a = o.req("a", @Schema.int32(), x => x.a)
    let b = o.req("b", @Schema.int32(), x => x.b)
    fn() { AddInput::{ a: a(), b: b(), } }
  })
  let wire_res_schema : @Schema.Schema[WireSumResult, @Schema.Wire] = @Schema.object(fn(
      o,
    ) {
      let total = o.req("big_total", @Schema.big_int_from_string(), r => r.total)
      let label = o.req("wire_tag", @Schema.string(), r => r.label)
      fn() { WireSumResult::{ total: total(), label: label(), } }
    },
  )
  let biased_add = @Ai.Tool::make(
    "BiasedAdd",
    description="Sum with ambient CalcBias service returning wire-encoded Int64 struct",
    parameters=add_schema,
    success=wire_res_schema,
  )
  let ping_tool = @Ai.Tool::make(
    "PingTool",
    description="Pure ping tool",
    parameters=@Schema.string(),
    success=@Schema.string(),
  )
  let toolkit = @Ai.Toolkit::empty()
    .add(biased_add)
    .merge(@Ai.Toolkit::empty().add(ping_tool))

  let tools_in : @Effect.Layer[
    @Effect.Provided[@Ai.ToolHandlers],
    Error,
    @Effect.Provided[CalcBias],
  ] = toolkit.to_layer_in([
    biased_add.handler_in(fn(inp) {
      @Effect.service(fn(c : @Effect.Provided[CalcBias]) { c }).map(fn(bias) {
        let sum = (inp.a + inp.b + bias.offset).to_int64()
        WireSumResult::{ total: sum, label: "ok", }
      })
    }),
    ping_tool.handler(fn(s) { @Effect.succeed("pong:" + s) }).lift(),
  ])
  let bias_layer : @Effect.Layer[
    @Effect.Provided[CalcBias],
    Error,
    @Effect.NoEnv,
  ] = @Effect.Layer::succeed(CalcBias::{ offset: 100, })
  let tools_layer = tools_in.provide(bias_layer)

  let lm_layer = @Ai.LanguageModel::mock_layer(
    fn(tool_names) {
      if tool_names.contains("BiasedAdd") && tool_names.contains("PingTool") {
        [
          @Ai.ToolCallJson(
            id="tc-1",
            name="BiasedAdd",
            params_json="{\"a\":3,\"b\":4}",
          ),
          @Ai.Text("done"),
        ]
      } else {
        [@Ai.Text("no-tools")]
      }
    },
    on_stream=fn() { ["s1", "s2"] },
  )

  let env_layer : @Effect.Layer[AgentEnv, Error, @Effect.NoEnv] = @Effect.Layer::merge2(
    lm_layer,
    tools_layer,
    fn(lm, tools) -> AgentEnv { { lm, tools, } },
  )

  let prog : @Effect.Effect[
    (String, String, String, Array[@Ai.StreamChunk], Array[@Ai.StreamChunk]),
    Error,
    AgentEnv,
  ] = @Effect.gen(g => {
    let det = @Ai.generate_text_with_tools_detailed(
      @Ai.Prompt::from_text("add"),
      toolkit~,
    ).bind(g)
    let chat = @Ai.Chat::empty().bind(g)
    let chat_res = chat
      .generate_text_with_tools(@Ai.Prompt::from_text("add2"), toolkit~)
      .bind(g)
    let lm_stream = @Ai.stream_text_with_tools(
        @Ai.Prompt::from_text("s"),
        toolkit~,
      )
      .run_collect()
      .bind(g)
    let chat_stream = chat
      .stream_text_with_tools(@Ai.Prompt::from_text("cs"), toolkit~)
      .run_collect()
      .bind(g)
    let call_json = if det.tool_calls.length() > 0 {
      det.tool_calls[0].params_json
    } else {
      ""
    }
    let res_json = if det.tool_results.length() > 0 {
      det.tool_results[0].result_json
    } else {
      ""
    }
    (
      det.text + ":" + chat_res.text,
      call_json,
      res_json,
      lm_stream,
      chat_stream,
    )
  })
  let (summary, call_json, res_json, lm_chunks, chat_chunks) = prog.provide_layer(
      env_layer,
    )
    |> @Async.wait
  assert_eq(summary, "done:done")
  assert_eq(call_json, "{\"a\":3,\"b\":4}")
  // Wire-encoded JSON (Int64 encoded as string "107", renamed wire keys preserved!)
  assert_eq(res_json, "{\"big_total\":\"107\",\"wire_tag\":\"ok\"}")
  assert_true(lm_chunks.contains(@Ai.TextDelta("s1")))
  assert_true(chat_chunks.contains(@Ai.TextDelta("s2")))
}

///|
async test "Ai: Prompt::empty, Tool inspection/schemas, and Chat history_prompt / export_value" {
  let empty_p = @Ai.Prompt::empty()
  assert_true(empty_p.to_json() is Object(_))

  let calc = @Ai.Tool::make(
    "Calc",
    description="Evaluate pair",
    parameters=@Schema.string(),
    success=@Schema.int(),
  )
  assert_eq(calc.id(), "effect/ai/Tool/Calc")
  assert_eq(calc.description(), Some("Evaluate pair"))
  assert_eq(calc.failure_mode(), "error")
  assert_eq(calc.needs_approval(), false)
  assert_eq(
    calc
    .parameters_schema()
    .decode_sync(calc.parameters_schema().encode_sync("x")),
    "x",
  )
  assert_eq(
    calc.success_schema().decode_sync(calc.success_schema().encode_sync(9)),
    9,
  )
  let _fail_schema = calc.failure_schema()

  let prog : @Effect.Effect[(Bool, Bool), Error, @Effect.NoEnv] = @Effect.gen(g => {
    let chat = @Ai.Chat::from_prompt(@Ai.Prompt::user("hello")).bind(g)
    let hist = chat.history_prompt().bind(g)
    let exported = chat.export_value().bind_map(g, fn(e) -> Error { e })
    (hist.to_json() is Object(_), exported is Object(_))
  })
  assert_eq(prog |> @Async.wait, (true, true))
}

///|
test "AgUiSchema: protocol version and schema decode/encode checks" {
  assert_eq(@Ai.ag_ui_schema_protocol_version(), "1.0")
  let role_s = @Ai.ag_ui_schema_text_message_role()
  assert_eq(role_s.decode_sync("assistant"), "assistant")
  assert_eq(role_s.encode_sync("user"), "user")
  assert_false(role_s.is_valid(@Schema.json_to_unknown("moderator")))

  let text_part_s = @Ai.ag_ui_schema_text_part()
  let decoded_tp = text_part_s.decode_json_value_sync({
    "type": "text",
    "text": "hello",
  })
  assert_eq(@Schema.unknown_to_json(decoded_tp), {
    "type": "text",
    "text": "hello",
  })

  let meta_s = @Ai.ag_ui_schema_metadata()
  let decoded_meta = meta_s.decode_json_value_sync({ "trace": "abc", "n": 1 })
  assert_true(
    meta_s.encode_json_value_sync(decoded_meta)
    is Object({ "trace": String("abc"), .. }),
  )

  let tc_s = @Ai.ag_ui_schema_tool_call()
  assert_true(
    tc_s.is_valid(
      @Schema.json_to_unknown({
        "id": "call-1",
        "type": "function",
        "function": { "name": "ping", "arguments": "{}" },
      }),
    ),
  )

  let event_s = @Ai.ag_ui_schema_event()
  assert_true(
    event_s.is_valid(
      @Schema.json_to_unknown({
        "type": "RUN_STARTED",
        "threadId": "t-1",
        "runId": "r-1",
      }),
    ),
  )

  let patch_s = @Ai.ag_ui_schema_json_patch_operation()
  assert_true(
    patch_s.is_valid(
      @Schema.json_to_unknown({ "op": "add", "path": "/a", "value": 1 }),
    ),
  )

  // Verify remaining AgUiSchema schema exports load cleanly as valid schemas
  let schemas = [
    @Ai.ag_ui_schema_activity_delta_event(),
    @Ai.ag_ui_schema_activity_message(),
    @Ai.ag_ui_schema_activity_snapshot_event(),
    @Ai.ag_ui_schema_assistant_message(),
    @Ai.ag_ui_schema_audio_part(),
    @Ai.ag_ui_schema_content_part(),
    @Ai.ag_ui_schema_custom_event(),
    @Ai.ag_ui_schema_data_source(),
    @Ai.ag_ui_schema_developer_message(),
    @Ai.ag_ui_schema_document_part(),
    @Ai.ag_ui_schema_file_source(),
    @Ai.ag_ui_schema_image_part(),
    @Ai.ag_ui_schema_interrupt(),
    @Ai.ag_ui_schema_message(),
    @Ai.ag_ui_schema_messages_snapshot_event(),
    @Ai.ag_ui_schema_part_source(),
    @Ai.ag_ui_schema_raw_event(),
    @Ai.ag_ui_schema_reasoning_encrypted_value_event(),
    @Ai.ag_ui_schema_reasoning_end_event(),
    @Ai.ag_ui_schema_reasoning_message(),
    @Ai.ag_ui_schema_reasoning_message_chunk_event(),
    @Ai.ag_ui_schema_reasoning_message_content_event(),
    @Ai.ag_ui_schema_reasoning_message_end_event(),
    @Ai.ag_ui_schema_reasoning_message_start_event(),
    @Ai.ag_ui_schema_reasoning_start_event(),
    @Ai.ag_ui_schema_resume_entry(),
    @Ai.ag_ui_schema_run_agent_input(),
    @Ai.ag_ui_schema_run_error_event(),
    @Ai.ag_ui_schema_run_finished_event(),
    @Ai.ag_ui_schema_run_finished_outcome(),
    @Ai.ag_ui_schema_run_started_event(),
    @Ai.ag_ui_schema_state_delta_event(),
    @Ai.ag_ui_schema_state_snapshot_event(),
    @Ai.ag_ui_schema_step_finished_event(),
    @Ai.ag_ui_schema_step_started_event(),
    @Ai.ag_ui_schema_subagent_error_event(),
    @Ai.ag_ui_schema_subagent_finished_event(),
    @Ai.ag_ui_schema_subagent_started_event(),
    @Ai.ag_ui_schema_system_message(),
    @Ai.ag_ui_schema_text_message_chunk_event(),
    @Ai.ag_ui_schema_text_message_content_event(),
    @Ai.ag_ui_schema_text_message_end_event(),
    @Ai.ag_ui_schema_text_message_start_event(),
    @Ai.ag_ui_schema_token_usage(),
    @Ai.ag_ui_schema_tool(),
    @Ai.ag_ui_schema_tool_call_args_event(),
    @Ai.ag_ui_schema_tool_call_chunk_event(),
    @Ai.ag_ui_schema_tool_call_end_event(),
    @Ai.ag_ui_schema_tool_call_result_event(),
    @Ai.ag_ui_schema_tool_call_start_event(),
    @Ai.ag_ui_schema_tool_message(),
    @Ai.ag_ui_schema_url_source(),
    @Ai.ag_ui_schema_user_message(),
    @Ai.ag_ui_schema_video_part(),
  ]
  for s in schemas {
    assert_true(s.to_json_schema_document() is Object(_))
  }
}

///|
async test "AgUiServer: RunInput accessors via RunInput service" {
  let raw_input : Json = {
    "threadId": "thread-1",
    "runId": "run-2",
    "protocolVersion": "1.0",
    "parentRunId": "run-1",
    "state": { "step": 1 },
    "messages": [{ "id": "m-1", "role": "user", "content": "hi" }],
    "tools": [
      {
        "name": "client_alert",
        "description": "Show alert",
        "parameters": { "type": "object" },
      },
    ],
    "context": [{ "description": "locale", "value": "en-US" }],
    "forwardedProps": { "trace": true },
    "resume": [{ "interruptId": "int-1", "status": "resolved", "payload": 42 }],
  }
  let parsed = @Ai.RunInput::from_json(raw_input)
  let layer : @Effect.Layer[
    @Effect.Provided[@Ai.RunInput],
    Error,
    @Effect.NoEnv,
  ] = @Effect.Layer::succeed(parsed)
  let prog : @Effect.Effect[
    (
      String,
      String,
      String?,
      String?,
      Json?,
      Int32,
      Array[@Ai.AgUiTool],
      Array[@Ai.AgUiContextEntry],
      Json?,
      Array[@Ai.AgUiResumeEntry]?,
    ),
    Error,
    @Effect.Provided[@Ai.RunInput],
  ] = @Effect.gen(g => {
    let inp : @Ai.RunInput = @Ai.run_input().bind(g)
    (
      inp.thread_id(),
      inp.run_id(),
      inp.protocol_version(),
      inp.parent_run_id(),
      inp.state(),
      inp.messages().length(),
      inp.tools(),
      inp.context(),
      inp.forwarded_props(),
      inp.resume_(),
    )
  })
  let (tid, rid, pv, prid, st, msg_len, tools, ctx, fp, res) = prog.provide_layer(
      layer,
    )
    |> @Async.wait
  assert_eq(tid, "thread-1")
  assert_eq(rid, "run-2")
  assert_eq(pv, Some("1.0"))
  assert_eq(prid, Some("run-1"))
  assert_eq(st, Some({ "step": 1 }))
  assert_eq(msg_len, 1)
  assert_eq(tools.length(), 1)
  assert_eq(tools[0].name, "client_alert")
  assert_eq(tools[0].description, "Show alert")
  assert_eq(ctx, [
    @Ai.AgUiContextEntry::{ description: "locale", value: "en-US", },
  ])
  assert_eq(fp, Some({ "trace": true }))
  guard res is Some(entries) else { fail("expected resume entries") }
  assert_eq(entries.length(), 1)
  assert_eq(entries[0].interrupt_id, "int-1")
  assert_eq(entries[0].status, "resolved")
  assert_eq(entries[0].payload, Some(42))
}

///|
async test "ChatNotFoundError, DecisionUsage, EmbeddingModel classes/resolver, and IdGenerator::default_id_generator" {
  // ChatNotFoundError
  let err = @Ai.ChatNotFoundError::make("chat-99")
  assert_eq(err.chat_id(), "chat-99")
  let raw_err = err.to_raw_error()
  assert_eq(@Ai.ChatNotFoundError::from_raw(raw_err), Some(err))
  assert_true(@Ai.ChatNotFoundError::schema().is_valid(raw_err))
  let decoded_cnf = @Ai.ChatNotFoundError::schema().decode_json_value_sync({
    "_tag": "ChatNotFoundError",
    "chatId": "c-1",
  })
  assert_true(@Ai.ChatNotFoundError::schema().is_valid(decoded_cnf))

  // DecisionUsage
  let du = @Ai.DecisionUsage::make(input_tokens=12.0, output_tokens=5.0)
  let du_s = @Ai.DecisionUsage::schema()
  let du_json = du_s.encode_json_value_sync(du)
  assert_eq(du_s.decode_json_value_sync(du_json), du)

  // EmbeddingModel classes & resolver
  let eu = @Ai.EmbeddingUsage::make(input_tokens=9.0)
  let eu_s = @Ai.EmbeddingUsage::schema()
  assert_eq(eu_s.decode_json_value_sync(eu_s.encode_json_value_sync(eu)), eu)

  let er = @Ai.EmbedResponse::make([0.25, 0.75])
  let er_s = @Ai.EmbedResponse::schema()
  assert_eq(er_s.decode_json_value_sync(er_s.encode_json_value_sync(er)), er)

  let emr = @Ai.EmbedManyResponse::make([er], eu)
  let emr_s = @Ai.EmbedManyResponse::schema()
  assert_eq(
    emr_s.decode_json_value_sync(emr_s.encode_json_value_sync(emr)),
    emr,
  )

  let req = @Ai.EmbeddingRequest::make("hello")
  assert_eq(req.input(), "hello")
  assert_eq(req.tag(), "EmbeddingRequest")

  let emb_layer : @Effect.Layer[
    @Effect.Provided[@Ai.EmbeddingModel],
    Error,
    @Effect.NoEnv,
  ] = @Ai.EmbeddingModel::mock_layer(fn(inputs) {
    inputs.map(fn(s) { [s.length().to_double()] })
  })
  let resolved : Array[Double] = []
  let resolver_prog : @Effect.Effect[
    Unit,
    Error,
    @Effect.Provided[@Ai.EmbeddingModel],
  ] = @Effect.gen(g => {
    let model = @Ai.embedding_model().bind(g)
    let r = model.resolver()
    let entry = @Effect.Entry::make(req.as_raw(), @Effect.context_empty(), on_complete=fn(
      exit : @Effect.Exit[@Schema.Unknown, Error],
    ) {
      if exit is @Effect.Success(raw) {
        let decoded = er_s.decode_unknown_sync(raw) catch {
          _ => @Ai.EmbedResponse::make([])
        }
        for v in decoded.vector {
          resolved.push(v)
        }
      }
    })
    r.run_all([entry], ()).bind(g)
  })
  resolver_prog.provide_layer(emb_layer) |> @Async.wait
  assert_eq(resolved, [5.0])

  // IdGenerator defaultIdGenerator
  let def_gen = @Ai.default_id_generator()
  let id1_eff : @Effect.Effect[String, @Effect.NoError, @Effect.NoEnv] = def_gen.generate_id()
  let id1 = id1_eff.run_sync()
  assert_true(id1.has_prefix("id_"))
  assert_eq(id1.length(), 19)
  let id_layer : @Effect.Layer[
    @Effect.Provided[@Ai.IdGenerator],
    Error,
    @Effect.NoEnv,
  ] = @Effect.Layer::succeed(def_gen)
  let id2 = @Ai.id_generator()
    .flat_map(fn(ig) { ig.generate_id() })
    .provide_layer(id_layer)
    |> @Async.wait
  assert_true(id2.has_prefix("id_"))
}

///|
async test "LanguageModel responses/getObjectName/capability, Model, Prompt, Tool, and Toolkit parity" {
  // LanguageModel response classes & getObjectName & supportsSystemMessagesInHistory
  let gtr = @Ai.GenerateTextResponse::make([
    @Ai.AnyPart::from_json({ "type": "text", "text": "hello " }),
    @Ai.AnyPart::from_json({ "type": "text", "text": "world" }),
    @Ai.AnyPart::from_json({ "type": "reasoning", "text": "think" }),
    @Ai.AnyPart::from_json({
      "type": "finish",
      "reason": "stop",
      "usage": {
        "inputTokens": { "total": 4 },
        "outputTokens": { "total": 6, "reasoning": 2 },
      },
    }),
  ])
  assert_eq(gtr.text(), "hello world")
  assert_eq(gtr.reasoning_text(), Some("think"))
  assert_eq(gtr.finish_reason(), "stop")
  assert_eq(gtr.content().length(), 4)
  assert_eq(gtr.to_text_response().text, "hello world")
  assert_eq(gtr.to_detailed_text_response().usage.total_tokens, Some(10))

  let gor = @Ai.GenerateObjectResponse::make(Summary::{ answer: 7, }, [
    @Ai.AnyPart::from_json({ "type": "text", "text": "{\"answer\":7}" }),
  ])
  assert_eq(gor.value().answer, 7)
  assert_eq(gor.text(), "{\"answer\":7}")
  assert_eq(gor.as_text_response().text(), "{\"answer\":7}")

  let annotated_schema = @Schema.string().annotate(identifier="MyPromptId")
  assert_eq(@Ai.get_object_name(annotated_schema), "MyPromptId")
  assert_eq(
    @Ai.get_object_name(annotated_schema, object_name="OverrideName"),
    "OverrideName",
  )
  assert_eq(@Ai.get_object_name(@Schema.int32()), "generateObject")

  let lm_plain : @Effect.Layer[
    @Effect.Provided[@Ai.LanguageModel],
    Error,
    @Effect.NoEnv,
  ] = @Ai.LanguageModel::mock_layer(fn(_) { [@Ai.Text("ok")] })
  let lm_sys : @Effect.Layer[
    @Effect.Provided[@Ai.LanguageModel],
    Error,
    @Effect.NoEnv,
  ] = @Ai.LanguageModel::mock_layer_with_options(
    fn(_) { [@Ai.Text("ok")] },
    supports_system_messages_in_history=true,
  )
  let cap_eff : @Effect.Effect[
    Bool?,
    Error,
    @Effect.Provided[@Ai.LanguageModel],
  ] = @Ai.language_model().flat_map(fn(lm) {
    match lm.supports_system_messages_in_history() {
      Some(eff) => eff.map(fn(b) { Some(b) })
      None => @Effect.succeed(None)
    }
  })
  let cap_none : Bool? = cap_eff.provide_layer(lm_plain) |> @Async.wait
  assert_eq(cap_none, None)
  let cap_some : Bool? = cap_eff.provide_layer(lm_sys) |> @Async.wait
  assert_eq(cap_some, Some(true))

  // Model::make, provider, capture_requirements
  let bias_layer : @Effect.Layer[
    @Effect.Provided[CalcBias],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @Effect.Layer::succeed(CalcBias::{ offset: 5, })
  let inner_layer : @Effect.Layer[
    @Effect.Provided[CalcBias],
    @Effect.NoError,
    @Effect.Provided[CalcBias],
  ] = @Effect.Layer::effect(@Effect.service(fn(c) { c }))
  let model = @Ai.Model::make("anthropic", "claude-test", inner_layer)
  assert_eq(model.provider(), "anthropic")
  let captured_layer = model.capture_requirements().provide_layer(bias_layer)
    |> @Async.wait
  let bias_val = @Effect.service(fn(c : @Effect.Provided[CalcBias]) { c }).provide_layer(
      captured_layer,
    )
    |> @Async.wait
  assert_eq(bias_val.offset, 5)

  // Prompt::content & Prompt schemas
  let prompt = @Ai.Prompt::system("be concise").concat(@Ai.Prompt::user("hi"))
  let msgs = prompt.content()
  assert_eq(msgs.length(), 2)
  assert_eq(msgs[0].role(), "system")
  assert_eq(msgs[1].role(), "user")

  let tp = @Ai.prompt_text_part_schema().decode_json_value_sync({
    "type": "text",
    "text": "x",
  })
  assert_true(@Ai.prompt_text_part_schema().is_valid(tp))
  assert_true(@Ai.prompt_user_message_part_schema().is_valid(tp))
  let rp = @Ai.prompt_assistant_message_part_schema().decode_json_value_sync({
    "type": "reasoning",
    "text": "r",
  })
  assert_true(@Ai.prompt_assistant_message_part_schema().is_valid(rp))
  let arp = @Ai.prompt_tool_message_part_schema().decode_json_value_sync({
    "type": "tool-approval-response",
    "approvalId": "a1",
    "approved": true,
  })
  assert_true(@Ai.prompt_tool_message_part_schema().is_valid(arp))
  assert_true(@Ai.prompt_part_schema().is_valid(tp))
  let sys_msg = @Ai.prompt_system_message_schema().decode_json_value_sync({
    "role": "system",
    "content": "sys",
  })
  assert_true(@Ai.prompt_system_message_schema().is_valid(sys_msg))
  let user_msg = @Ai.prompt_user_message_schema().decode_json_value_sync({
    "role": "user",
    "content": [{ "type": "text", "text": "u" }],
  })
  assert_true(@Ai.prompt_user_message_schema().is_valid(user_msg))
  let asst_msg = @Ai.prompt_assistant_message_schema().decode_json_value_sync({
    "role": "assistant",
    "content": [{ "type": "text", "text": "a" }],
  })
  assert_true(@Ai.prompt_assistant_message_schema().is_valid(asst_msg))
  let cfs = @Ai.prompt_content_from_string_schema().decode_sync("hello")
  assert_true(@Schema.unknown_to_json(cfs) is Array(_))
  assert_true(
    @Ai.prompt_provider_options_schema().is_valid(
      @Schema.json_to_unknown({ "openai": { "temp": 0 } }),
    ),
  )

  // Tool schemas, NameMapper, and Tool combinators
  assert_true(@Ai.tool_empty_params().is_valid(@Schema.json_to_unknown({})))
  assert_false(
    @Ai.tool_empty_params().is_valid(@Schema.json_to_unknown({ "x": 1 })),
  )
  assert_true(
    @Ai.tool_execution_failure_schema().is_valid(
      @Schema.json_to_unknown({ "type": "execution-denied", "reason": "no" }),
    ),
  )

  let pd_factory = @Ai.tool_provider_defined(
    @Ai.ToolOptionsHandle::from_json({
      "id": "p.search",
      "customName": "my_search",
      "providerName": "web_search",
    }),
  )
  let pd_tool = pd_factory.call_with_json({})
  let mapper = @Ai.NameMapper::make([pd_tool])
  assert_eq(mapper.custom_names(), ["my_search"])
  assert_eq(mapper.provider_names(), ["web_search"])
  assert_eq(mapper.get_custom_name("web_search"), "my_search")
  assert_eq(mapper.get_provider_name("my_search"), "web_search")
  assert_eq(mapper.get_custom_name("other"), "other")

  let title_key = @Effect.context_service(@Ai.Title::service_id()).as_key()
  let dep_key = @Effect.context_service("test/ToolDep").as_key()
  let err_schema : @Schema.Schema[@Schema.SchemaError, String] = @Schema.string().transform(
    fn(s) { @Schema.SchemaError(message=s) },
    fn(e) { e.message() },
  )
  let base_tool = @Ai.Tool::make_with_model_output(
    "Echo",
    description="Echo tool",
    parameters=@Schema.string(),
    success=@Schema.string(),
    to_model_output=fn(s) {
      [@Ai.ToolModelOutputPart::from_json({ "type": "text", "text": s })]
    },
  )
  assert_eq(base_tool.execution(), None)
  guard base_tool.to_model_output() is Some(to_mo) else {
    fail("expected to_model_output")
  }
  assert_eq(to_mo("hi").length(), 1)
  assert_eq(to_mo("hi")[0].to_json(), { "type": "text", "text": "hi" })

  let updated_tool = base_tool
    .set_parameters(@Schema.int32())
    .set_success(@Schema.int32())
    .set_failure(err_schema)
    .set_needs_approval(true)
    .add_dependency(dep_key)
    .annotate(title_key, @Ai.Title("Echo Title"))
  assert_eq(updated_tool.needs_approval(), true)
  assert_true(updated_tool.to_model_output() is None)
  let ann_title : @Ai.Title? = updated_tool.annotations().get_service_option()
  assert_eq(ann_title.map(fn(t) { t.0 }), Some("Echo Title"))

  let merged_tool = base_tool.annotate_merge(
    @Effect.Context::make(title_key, @Ai.Title("Merged Title")),
  )
  let merged_title : @Ai.Title? = merged_tool.annotations().get_service_option()
  assert_eq(merged_title.map(fn(t) { t.0 }), Some("Merged Title"))
  let dyn_approval = base_tool.set_needs_approval_fn(fn(s) { s == "danger" })
  assert_eq(dyn_approval.needs_approval(), true)

  // Toolkit additions
  assert_eq(@Ai.toolkit_stringify_tool_arguments({ "x": 1 }), "{\"x\":1}")
  assert_eq(
    @Ai.toolkit_stringify_tool_arguments_unknown(
      @Schema.json_to_unknown({ "y": "ok" }),
    ),
    "{\"y\":\"ok\"}",
  )
  let tk = @Ai.Toolkit::empty().add(base_tool)
  let tools_map = tk.tools()
  assert_eq(tools_map.length(), 1)
  assert_true(tools_map.contains("Echo"))
  let h1 = base_tool.handler(fn(s) { @Effect.succeed("echo:" + s) })
  let checked = tk.of([h1])
  assert_eq(checked.length(), 1)
  let ctx_h_eff : @Effect.Effect[@Effect.Context, Error, @Effect.NoEnv] = tk.to_handlers([
      h1,
    ],
  )
  let ctx_h = ctx_h_eff |> @Async.wait
  assert_true(ctx_h.map_unsafe().size() >= 1)
  let h_in = base_tool.handler_in(fn(s) {
    @Effect.service(fn(c : @Effect.Provided[CalcBias]) { c }).map(fn(b) {
      "\{s}:\{b.offset}"
    })
  })
  let ctx_in_eff : @Effect.Effect[
    @Effect.Context,
    @Effect.NoError,
    @Effect.Provided[CalcBias],
  ] = tk.to_handlers_in([h_in])
  let ctx_in = ctx_in_eff.provide_layer(bias_layer) |> @Async.wait
  assert_true(ctx_in.map_unsafe().size() >= 1)
}

///|
async test "Ai: TranscriptionModel::make and transcription_model_transcribe end-to-end" {
  let params = @Ai.TranscriptionModelParams::make(transcribe=fn(_opts) {
    @Effect.succeed(
      @Ai.ProviderResponse::make(
        text="hello transcription",
        language="en",
        duration=@Effect.seconds(2),
      ),
    )
  })
  let model_layer : @Effect.Layer[
    @Effect.Provided[@Ai.TranscriptionModel],
    @Ai.AiError,
    @Effect.NoEnv,
  ] = @Effect.Layer::effect(@Ai.TranscriptionModel::make(params))
  let prog : @Effect.Effect[
    (String, String?),
    @Ai.AiError,
    @Effect.Provided[@Ai.TranscriptionModel],
  ] = @Effect.gen(g => {
    let opts = @Ai.TranscribeOptions::make(
      media_type="audio/wav",
      data=b"RIFF",
      file_name="sample.wav",
      language="en",
    )
    let resp = @Ai.transcription_model_transcribe(opts).bind(g)
    (resp.text(), resp.language())
  })
  let (text, lang) = prog.provide_layer(model_layer) |> @Async.wait
  assert_eq(text, "hello transcription")
  assert_eq(lang, Some("en"))
}
