///|
struct EchoArgs {
  text : String
}

///|
fn echo_args_schema() -> @Schema.Schema[EchoArgs, @Schema.Wire] {
  @Schema.struct1(
    fn(text) { EchoArgs::{ text, } },
    @Schema.field("text", @Schema.string(), fn(a) { a.text }),
  )
}

///|
struct McpOnly {
  mcp : @Effect.Provided[@Mcp.McpServer]
}

///|
impl @Mcp.HasMcpServer for McpOnly with fn mcp_server_cap(self) {
  self.mcp
}

///|
async test "McpServer toolkit + resource round-trip over JSON-RPC v2025-11-25" {
  let echo_tool = @Ai.Tool::make(
    "echo",
    description="Echo text",
    parameters=echo_args_schema(),
    success=@Schema.string(),
  )
  let tk = @Ai.Toolkit::empty().add(echo_tool)
  let handlers = tk.to_layer([
    echo_tool.handler(fn(args) { @Effect.succeed("mcp:\{args.text}") }),
  ])
  let regs : @Effect.Layer[@Effect.NoEnv, Error, McpOnly] = @Effect.Layer::merge2(
    @Mcp.toolkit_layer(tk, handlers),
    @Mcp.resource_layer(
      uri="holt://status",
      name="status",
      @Effect.succeed("ready"),
    ),
    fn(a, _b) { a },
  )
  let prog : @Effect.Effect[
    (Array[String], (Array[String], Bool), Array[String], Array[String]),
    Error,
    @Effect.ScopeOnly,
  ] = @Effect.gen(g => {
    let client = g.bind(
      @Mcp.make_test_client(regs, fn(_scope, mcp) { McpOnly::{ mcp, } }),
    )
    g.bind_map(client.ping(), fn(e) -> Error { e })
    let tools = g.bind_map(client.list_tool_names(), fn(e) -> Error { e })
    let out = g.bind_map(
      client.call_tool_text(name="echo", arguments_json="{\"text\":\"holt\"}"),
      fn(e) -> Error { e },
    )
    let uris = g.bind_map(client.list_resource_uris(), fn(e) -> Error { e })
    let body = g.bind_map(client.read_resource_text("holt://status"), fn(
      e,
    ) -> Error {
      e
    })
    (tools, out, uris, body)
  })
  assert_eq(
    prog |> @Effect.scoped |> @Async.wait,
    (["echo"], (["mcp:holt"], false), ["holt://status"], ["ready"]),
  )
}
