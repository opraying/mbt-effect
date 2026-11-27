// expect: ok
// Ai Tool::handler_in tracks required services into Toolkit::to_layer_in and
// discharges them via Layer::provide.

///|
impl HasLog for @Effect.Provided[Log] with fn log_cap(self) {
  self
}

///|
fn ai_tool_service_ful_ok() -> @Effect.Layer[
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
  let handlers : @Effect.Layer[
    @Effect.Provided[@Ai.ToolHandlers],
    @Effect.NoError,
    @Effect.Provided[Log],
  ] = tk.to_layer_in([
    tool.handler_in(fn(s) {
      @Effect.gen(e => {
        let _ = e.bind(log(s))
        s
      })
    }),
  ])
  let log_layer : @Effect.Layer[
    @Effect.Provided[Log],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @Effect.Layer::succeed(Log::{ lines: [], })
  handlers.provide(log_layer)
}
