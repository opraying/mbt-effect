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
    let client = @Mcp.make_test_client(regs, fn(_scope, mcp) {
      McpOnly::{ mcp, }
    }).bind(g)
    client.ping().bind_map(g, fn(e) -> Error { e })
    let tools = client.list_tool_names().bind_map(g, fn(e) -> Error { e })
    let out = client
      .call_tool_text(name="echo", arguments_json="{\"text\":\"holt\"}")
      .bind_map(g, fn(e) -> Error { e })
    let uris = client.list_resource_uris().bind_map(g, fn(e) -> Error { e })
    let body = client
      .read_resource_text("holt://status")
      .bind_map(g, fn(e) -> Error { e })
    (tools, out, uris, body)
  })
  assert_eq(
    prog |> @Effect.scoped |> @Async.wait,
    (["echo"], (["mcp:holt"], false), ["holt://status"], ["ready"]),
  )
}

///|
priv struct McpPrefix {
  tag : String
}

///|
impl @Effect.ServiceTag for McpPrefix with fn service_id() {
  "test/McpPrefix"
}

///|
priv struct McpWithPrefix {
  mcp : @Effect.Provided[@Mcp.McpServer]
  pfx : @Effect.Provided[McpPrefix]
}

///|
impl @Mcp.HasMcpServer for McpWithPrefix with fn mcp_server_cap(self) {
  self.mcp
}

///|
async test "McpServer: service-ful toolkit_layer_in, resource_layer_in, and prompt_layer" {
  let greet_tool = @Ai.Tool::make(
    "greet",
    description="Greet with ambient prefix",
    parameters=echo_args_schema(),
    success=@Schema.string(),
  )
  let tk = @Ai.Toolkit::empty().add(greet_tool)
  let handlers_in : @Effect.Layer[
    @Effect.Provided[@Ai.ToolHandlers],
    Error,
    McpWithPrefix,
  ] = tk.to_layer_in([
    greet_tool.handler_in(fn(args) {
      @Effect.service(fn(r : McpWithPrefix) { r.pfx }).map(fn(p) {
        p.tag + ":" + args.text
      })
    }),
  ])
  let regs : @Effect.Layer[@Effect.NoEnv, Error, McpWithPrefix] = @Effect.Layer::merge3(
    @Mcp.toolkit_layer_in(tk, handlers_in),
    @Mcp.resource_layer_in(
      uri="holt://env",
      name="env",
      @Effect.service(fn(r : McpWithPrefix) { r.pfx }).map(fn(p) {
        "res:" + p.tag
      }),
    ),
    @Mcp.prompt_layer(
      name="welcome",
      description="Welcome prompt",
      @Effect.service(fn(r : McpWithPrefix) { r.pfx }).map(fn(p) {
        "prompt:" + p.tag
      }),
    ),
    fn(a, _b, _c) { a },
  )
  let pfx_layer : @Effect.Layer[
    @Effect.Provided[McpPrefix],
    Error,
    @Effect.NoEnv,
  ] = @Effect.Layer::succeed(McpPrefix::{ tag: "v4", })
  let regs_with_pfx : @Effect.Layer[@Effect.NoEnv, Error, McpOnly] = regs.provide_some(
    pfx_layer.relax(),
    fn(only : McpOnly, pfx) { McpWithPrefix::{ mcp: only.mcp, pfx, } },
  )

  let prog : @Effect.Effect[
    (Array[String], Array[String], Array[String], Array[String]),
    Error,
    @Effect.ScopeOnly,
  ] = @Effect.gen(g => {
    let client = @Mcp.make_test_client(regs_with_pfx, fn(_scope, mcp) {
      McpOnly::{ mcp, }
    }).bind(g)
    let (tool_out, _) = client
      .call_tool_text(name="greet", arguments_json="{\"text\":\"world\"}")
      .bind_map(g, fn(e) -> Error { e })
    let res_out = client
      .read_resource_text("holt://env")
      .bind_map(g, fn(e) -> Error { e })
    let prompts = client.list_prompt_names().bind_map(g, fn(e) -> Error { e })
    let prompt_out = client
      .get_prompt_texts(name="welcome")
      .bind_map(g, fn(e) -> Error { e })
    let pv = client.protocol_version()
    let caps = client.capabilities_json()
    let instr = client.instructions()
    let sinfo = client.server_info_json()
    let prompts_json = client
      .list_prompts_json()
      .bind_map(g, fn(e) -> Error { e })
    let prompt_json = client
      .get_prompt_json(name="welcome")
      .bind_map(g, fn(e) -> Error { e })
    assert_eq(pv, "2025-11-25")
    assert_true(caps is Object(_))
    assert_true(instr is None)
    assert_true(sinfo is None)
    assert_eq(prompts_json.length(), 1)
    assert_true(prompt_json is Object(_))
    (tool_out, res_out, prompts, prompt_out)
  })
  assert_eq(
    prog |> @Effect.scoped |> @Async.wait,
    (["v4:world"], ["res:v4"], ["welcome"], ["prompt:v4"]),
  )
}

///|

///|
priv struct McpHttpScopeEnv {
  http : @Effect.Provided[@Http.HttpClient]
  scope : @Effect.Provided[@Effect.Scope]
}

///|
impl @Http.HasHttpClient for McpHttpScopeEnv with fn http_client_cap(self) {
  self.http
}

///|
impl @Effect.HasScope for McpHttpScopeEnv with fn scope_cap(self) {
  self.scope
}

///|
async test "McpProtocol adapters, McpClient skills, and McpServer direct APIs" {
  // 1. All McpProtocol adapter versions
  assert_eq(
    @Mcp.protocol_adapter_version(@Mcp.protocol_v2024_11_05()),
    "2024-11-05",
  )
  assert_eq(
    @Mcp.protocol_adapter_version(@Mcp.protocol_v2025_03_26()),
    "2025-03-26",
  )
  assert_eq(
    @Mcp.protocol_adapter_version(@Mcp.protocol_v2025_06_18()),
    "2025-06-18",
  )
  assert_eq(
    @Mcp.protocol_adapter_version(@Mcp.protocol_v2025_11_25()),
    "2025-11-25",
  )
  assert_eq(
    @Mcp.protocol_adapter_version(@Mcp.protocol_v2026_07_28()),
    "2026-07-28",
  )

  // 2. McpClient skills over in-memory HTTP transport (list_skills, get_skill,
  //    read_resource_directory, read_skill_resource)
  let skill_layer : @Effect.Layer[
    @Effect.NoEnv,
    @Effect.UpstreamError,
    @Effect.Provided[@Mcp.McpServer],
  ] = @Mcp.server_skill(
    @Mcp.SkillOptions::make(
      uri="skill://demo/hello/SKILL.md",
      files=Map([
        (
          "SKILL.md", "---\nname: hello\ndescription: Hello skill\n---\n\n# Hello\nBody\n",
        ),
        ("references/info.txt", "extra info\n"),
      ]),
    ),
  )
  let srv_opts = @Mcp.McpServerOptionsHandle::make(
    name="skill-srv",
    version="1.0.0",
    path="/mcp",
    protocols=[@Mcp.protocol_v2025_11_25(), @Mcp.protocol_v2026_07_28()],
    registrations=skill_layer,
  )
  let srv_layer : @Effect.Layer[
    @Effect.Provided[@Mcp.McpServer],
    Error,
    @Effect.Provided[@HttpApi.HttpRouter],
  ] = @Mcp.server_layer_http(options=srv_opts)
  let skills_prog : @Effect.Effect[
    (Int32, String, Int32, String),
    Error,
    @Effect.ScopeOnly,
  ] = @Effect.gen(g => {
    let http_cli = @Mcp.server_layer_to_web_client(srv_layer).bind(g)
    let cli_opts = @Mcp.McpClientOptionsHandle::http(
      name="cli",
      version="1.0.0",
      url="http://localhost/mcp",
      protocol=@Mcp.protocol_v2025_11_25(),
      skills=true,
    )
    let transport = @Mcp.client_http(options=cli_opts)
      .provide_service_some(http_cli, fn(s : @Effect.ScopeOnly, http) {
        McpHttpScopeEnv::{ http, scope: s.scope_cap(), }
      })
      .bind_map(g, fn(e) -> Error { e })
    let client = @Mcp.client_make_with_transport(
      transport,
      options=@Mcp.McpClientOptions::make(
        name="cli",
        version="1.0.0",
        skills=true,
      ),
    ).bind_map(g, fn(e) -> Error { e })
    let skills = client.list_skills().bind_map(g, fn(e) -> Error { e })
    let skill = client
      .get_skill(uri="skill://demo/hello/SKILL.md")
      .bind_map(g, fn(e) -> Error { e })
    let dir = client
      .read_resource_directory(uri="skill://demo/hello")
      .bind_map(g, fn(e) -> Error { e })
    let res = client
      .read_skill_resource(skill~, uri="skill://demo/hello/references/info.txt")
      .bind_map(g, fn(e) -> Error { e })
    let skill_uri = match skill {
      Object(m) =>
        match m.get("uri") {
          Some(String(u)) => u
          _ => ""
        }
      _ => ""
    }
    let res_text = match res {
      Object(m) =>
        match m.get("contents") {
          Some(Array(items)) =>
            if items.length() > 0 {
              match items[0] {
                Object(c) =>
                  match c.get("text") {
                    Some(String(t)) => t
                    _ => ""
                  }
                _ => ""
              }
            } else {
              ""
            }
          _ => ""
        }
      _ => ""
    }
    (skills.length(), skill_uri, dir.length(), res_text)
  })
  assert_eq(
    skills_prog |> @Effect.scoped |> @Async.wait,
    (1, "skill://demo/hello/SKILL.md", 2, "extra info\n"),
  )

  // 3. McpServer direct registration, invocation, inspection, notifications,
  //    and clientCapabilities inside request handlers
  let reg_layer : @Effect.Layer[@Effect.NoEnv, @Effect.NoError, McpOnly] = @Effect.Layer::effect_discard(
    @Effect.gen(g => {
      let srv = @Mcp.mcp_server().bind(g)
      srv
      .add_tool(
        name="add_one",
        description="Increment x",
        input_schema=Json::object(
          Map([
            ("type", Json::string("object")),
            (
              "properties",
              Json::object(
                Map([
                  ("x", Json::object(Map([("type", Json::string("number"))]))),
                ]),
              ),
            ),
          ]),
        ),
        fn(payload) {
          let eff : @Effect.Effect[Json, @Mcp.McpError, @Effect.NoEnv] = @Effect.gen(g2 => {
              let caps = @Mcp.server_client_capabilities().bind_ok(g2)
              let caps_ok = caps is Object(_)
              let x_num : Double = match payload {
                Object(m) =>
                  match m.get("x") {
                    Some(Number(n, ..)) => n
                    _ => 0.0
                  }
                _ => 0.0
              }
              let out_n = x_num.to_int() + 1
              Json::object(
                Map([
                  ("isError", Json::boolean(false)),
                  (
                    "content",
                    Json::array([
                      Json::object(
                        Map([
                          ("type", Json::string("text")),
                          ("text", Json::string("\{out_n}:\{caps_ok}")),
                        ]),
                      ),
                    ]),
                  ),
                ]),
              )
            },
          )
          eff
        },
      )
      .bind(g)
      srv
      .add_resource(
        uri="res://alpha",
        name="alpha",
        @Effect.succeed(
          Json::object(
            Map([
              (
                "contents",
                Json::array([
                  Json::object(
                    Map([
                      ("uri", Json::string("res://alpha")),
                      ("text", Json::string("alpha-body")),
                    ]),
                  ),
                ]),
              ),
            ]),
          ),
        ),
      )
      .bind(g)
      srv
      .add_resource_template(
        uri_template="res://items/{id}",
        name="item",
        router_path="res:://items/:0",
        completions=Map([
          (
            "id",
            fn(input, _ctx) {
              @Effect.succeed(
                Json::object(
                  Map([
                    (
                      "completion",
                      Json::object(
                        Map([
                          ("values", Json::array([Json::string(input + "_1")])),
                          ("total", Json::number(1.0)),
                          ("hasMore", Json::boolean(false)),
                        ]),
                      ),
                    ),
                  ]),
                ),
              )
            },
          ),
        ]),
        fn(uri, params) {
          let id = if params.length() > 0 { params[0] } else { "" }
          @Effect.succeed(
            Json::object(
              Map([
                (
                  "contents",
                  Json::array([
                    Json::object(
                      Map([
                        ("uri", Json::string(uri)),
                        ("text", Json::string("item:" + id)),
                      ]),
                    ),
                  ]),
                ),
              ]),
            ),
          )
        },
      )
      .bind(g)
      srv
      .add_prompt(
        name="greet",
        arguments=Json::array([
          Json::object(
            Map([
              ("name", Json::string("who")),
              ("required", Json::boolean(true)),
            ]),
          ),
        ]),
        completions=Map([
          (
            "who",
            fn(input, _ctx) {
              @Effect.succeed(
                Json::object(
                  Map([
                    (
                      "completion",
                      Json::object(
                        Map([
                          (
                            "values",
                            Json::array([Json::string(input + "_alice")]),
                          ),
                          ("total", Json::number(1.0)),
                          ("hasMore", Json::boolean(false)),
                        ]),
                      ),
                    ),
                  ]),
                ),
              )
            },
          ),
        ]),
        fn(params) {
          let who = params.get("who").unwrap_or("anon")
          @Effect.succeed(
            Json::object(
              Map([
                (
                  "messages",
                  Json::array([
                    Json::object(
                      Map([
                        ("role", Json::string("user")),
                        (
                          "content",
                          Json::object(
                            Map([
                              ("type", Json::string("text")),
                              ("text", Json::string("hi " + who)),
                            ]),
                          ),
                        ),
                      ]),
                    ),
                  ]),
                ),
              ]),
            ),
          )
        },
      )
      .bind(g)
      srv
      .add_tool(name="meta_call", fn(_payload) {
        let eff : @Effect.Effect[Json, @Mcp.McpError, @Effect.NoEnv] = @Effect.gen(g2 => {
            let t = srv
              .call_tool(
                name="add_one",
                arguments=Json::object(Map([("x", Json::number(41.0))])),
              )
              .bind(g2)
            let r = srv.find_resource("res://alpha").bind(g2)
            let p = srv
              .get_prompt_result(name="greet", arguments=Map([("who", "bob")]))
              .bind(g2)
            let c = srv
              .completion(
                ref_json=Json::object(
                  Map([
                    ("type", Json::string("ref/prompt")),
                    ("name", Json::string("greet")),
                  ]),
                ),
                argument_name="who",
                argument_value="a",
              )
              .bind(g2)
            let summary = Json::object(
              Map([("t", t), ("r", r), ("p", p), ("c", c)]),
            ).stringify()
            Json::object(
              Map([
                ("isError", Json::boolean(false)),
                (
                  "content",
                  Json::array([
                    Json::object(
                      Map([
                        ("type", Json::string("text")),
                        ("text", Json::string(summary)),
                      ]),
                    ),
                  ]),
                ),
              ]),
            )
          },
        )
        eff
      })
      .bind(g)
    }),
  )

  let direct_prog : @Effect.Effect[
    (Int32, Int32, Int32, Int32, String, String, String),
    Error,
    @Effect.ScopeOnly,
  ] = @Effect.gen(g => {
    let tc = @Mcp.test_make_client(
      reg_layer,
      options=@Mcp.McpTestOptionsHandle::make(protocols=[
        @Mcp.protocol_v2025_11_25(),
      ]),
    ).bind(g)
    let srv = tc.server()
    ignore(srv.notifications())
    srv
    .notify_elicitation_complete(client_id=0, elicitation_id="el-1")
    .bind_ok(g)
    srv
    .send_notification(method_name="notifications/tools/list_changed")
    .bind_ok(g)
    let cli = @Mcp.make_test_client(reg_layer, fn(_s, mcp) { McpOnly::{ mcp, } }).bind(
      g,
    )
    let (meta_texts, meta_err) = cli
      .call_tool_text(name="meta_call", arguments_json="{}")
      .bind_map(g, fn(e) -> Error { e })
    assert_false(meta_err)
    let tmpl_texts = cli
      .read_resource_text("res://items/42")
      .bind_map(g, fn(e) -> Error { e })
    let meta_str = if meta_texts.length() > 0 { meta_texts[0] } else { "" }
    let tmpl_str = if tmpl_texts.length() > 0 { tmpl_texts[0] } else { "" }
    (
      srv.tools().length(),
      srv.resources().length(),
      srv.resource_templates().length(),
      srv.prompts().length(),
      meta_str,
      tmpl_str,
      @Mcp.protocol_adapter_version(@Mcp.protocol_v2025_11_25()),
    )
  })
  let (nt, nr, nrt, np, meta_str, tmpl_str, pv) = direct_prog
    |> @Effect.scoped
    |> @Async.wait
  assert_eq((nt, nr, nrt, np), (2, 1, 1, 1))
  assert_true(meta_str.contains("42:true"))
  assert_true(meta_str.contains("alpha-body"))
  assert_true(meta_str.contains("hi bob"))
  assert_true(meta_str.contains("a_alice"))
  assert_eq(tmpl_str, "item:42")
  assert_eq(pv, "2025-11-25")
}
