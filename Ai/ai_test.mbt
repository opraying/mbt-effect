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
    fn(a, b) -> AddInput { { a, b } },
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
    fn(lm, tools) -> AgentEnv { { lm, tools } },
  )

  let prompt = @Ai.Prompt::system("You are a calculator").concat(
    @Ai.Prompt::user("Compute 19 + 23"),
  )
  let workflow : @Effect.Effect[
    (String, Int32, Array[@Ai.StreamChunk]),
    Error,
    AgentEnv,
  ] = @Effect.gen(g => {
    let r1 = g.bind(@Ai.generate_text_with_tools(prompt, toolkit~))
    let obj = g.bind(
      @Ai.generate_object(@Ai.Prompt::from_text("json"), schema=summary_schema),
    )
    let chunks = g.bind(
      @Ai.stream_text(@Ai.Prompt::from_text("greet"))
      .map_error(fn(e) -> Error { e })
      .run_collect(),
    )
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
    fn(lm, emb) { ChatEmbEnv::{ lm, emb } },
  )
  let prog : @Effect.Effect[
    (String, String, Array[Double], Int32?),
    Error,
    ChatEmbEnv,
  ] = @Effect.gen(g => {
    let chat = g.bind(@Ai.Chat::empty())
    let r1 = g.bind_map(
      chat.generate_text(@Ai.Prompt::from_text("hi")),
      fn(e) -> Error { e },
    )
    let saved = g.bind(chat.export_json())
    let restored = g.bind(@Ai.Chat::from_json(saved))
    let r2 = g.bind_map(
      restored.generate_text(@Ai.Prompt::from_text("again")),
      fn(e) -> Error { e },
    )
    let v1 = g.bind_map(@Ai.embed("holt"), fn(e) -> Error { e })
    let (_vs, toks) = g.bind_map(
      @Ai.embed_many(["a", "bb"]),
      fn(e) -> Error { e },
    )
    (r1.text, r2.text, v1, toks)
  })
  assert_eq(
    prog.provide_layer(layer) |> @Async.wait,
    ("reply#1", "reply#2", [4.0, 0.5], Some(6)),
  )
}
