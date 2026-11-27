// expect: error 4018 HasLog
// Building a service-ful Toolkit::to_layer_in requiring HasLog at NoEnv must fail at compile time.

///|
fn ai_tool_missing_service_neg() -> @Effect.Layer[
  @Effect.Provided[@Ai.ToolHandlers],
  @Effect.NoError,
  @Effect.NoEnv,
] {
  let tool = @Ai.Tool::make(
    "echo",
    description="echo",
    parameters=@Schema.string(),
    success=@Schema.string(),
  )
  let tk = @Ai.Toolkit::empty().add(tool)
  tk.to_layer_in([
    tool.handler_in(fn(s) {
      @Effect.gen(e => {
        let _ = e.bind(log(s))
        s
      })
    }),
  ])
}
