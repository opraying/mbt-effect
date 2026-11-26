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
