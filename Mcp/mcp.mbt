///|
/// `McpServer` service (`effect/ai/McpServer`).
#external
pub type McpServer

///|
pub impl @Effect.ServiceTag for McpServer with fn service_id() {
  "effect/ai/McpServer"
}

///|
pub extend McpServer with @Effect.ServiceTag::{service_id}

///|
pub(open) trait HasMcpServer {
  fn mcp_server_cap(Self) -> @Effect.Provided[McpServer]
}

///|
pub impl HasMcpServer for @Effect.Provided[McpServer] with fn mcp_server_cap(
  self,
) {
  self
}

///|
/// - **Upstream**: `effect/ai/McpServer.McpServer`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ai/McpServer#McpServer
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ai/McpServer.ts#L996
pub fn[E, R : HasMcpServer] mcp_server() -> @Effect.Effect[McpServer, E, R] {
  @Effect.service(HasMcpServer::mcp_server_cap)
}

///|
pub(all) suberror McpError {
  McpError(message~ : String)
}

///|
pub impl Show for McpError with fn output(self, logger) {
  let McpError(message~) = self
  logger.write_string(message)
}

///|
pub extend McpError with Show::{to_string, output}

///|
/// - **Extension**: MoonBit `suberror` / standard trait accessor helper.
pub fn McpError::message(self : McpError) -> String {
  let McpError(message~) = self
  message
}

///|
fn decode_mcp_error_val(e : @ffi.Js) -> McpError {
  if @ffi.ffi_is_mbt_error(e) {
    e.cast()
  } else {
    McpError(message=@ffi.ffi_error_message(e))
  }
}

///|
/// Full-fidelity decoder from a raw upstream `McpError` / `McpClientError` into
/// MoonBit `McpError`.
///
/// - **Extension**: MoonBit `suberror` raw error decoder in `opraying/effect/Mcp`.
pub fn McpError::from_raw(raw : @Effect.RawError) -> McpError {
  decode_mcp_error_val(@ffi.js(raw))
}

///|
fn decode_mcp_error(e : @ffi.Js) -> @ffi.Js {
  if @ffi.ffi_is_mbt_error(e) {
    e
  } else {
    @ffi.js(decode_mcp_error_val(e))
  }
}

// ---- Server Registration Layers -------------------------------------------------

///|
/// Expose an `@Ai.Toolkit` + its `@Ai.ToolHandlers` layer on `McpServer`.
///
/// - **Upstream**: `effect/ai/McpServer.toolkit`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ai/McpServer#toolkit
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ai/McpServer.ts#L3585
pub fn[E, RIn : HasMcpServer] toolkit_layer(
  toolkit : @Ai.Toolkit,
  handlers : @Effect.Layer[@Effect.Provided[@Ai.ToolHandlers], E, @Effect.NoEnv],
) -> @Effect.Layer[@Effect.NoEnv, E, RIn] {
  let _cap : (RIn) -> @Effect.Provided[McpServer] = HasMcpServer::mcp_server_cap
  let raw : @Effect.Layer[@Effect.NoEnv, E, @Effect.Provided[@Ai.ToolHandlers]] = @Effect.unsafe_layer_from_js(
    ffi_mcp_toolkit(@ffi.js(toolkit)),
  )
  raw.provide(handlers.relax())
}

///|
/// Expose an `@Ai.Toolkit` + service-ful `@Ai.ToolHandlers` layer requiring `RIn`
/// on `McpServer`, tracking both `HasMcpServer` and all tool handler services in `RIn`.
///
/// - **Upstream**: `effect/ai/McpServer.toolkit`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ai/McpServer#toolkit
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ai/McpServer.ts#L3585
pub fn[E, RIn : HasMcpServer] toolkit_layer_in(
  toolkit : @Ai.Toolkit,
  handlers : @Effect.Layer[@Effect.Provided[@Ai.ToolHandlers], E, RIn],
) -> @Effect.Layer[@Effect.NoEnv, E, RIn] {
  let _cap : (RIn) -> @Effect.Provided[McpServer] = HasMcpServer::mcp_server_cap
  @Effect.unsafe_layer_from_js(
    @ffi.ffi_layer_provide(ffi_mcp_toolkit(@ffi.js(toolkit)), @ffi.js(handlers)),
  )
}

///|
/// Register a static or effectful text resource at `uri` on `McpServer`.
///
/// - **Upstream**: `effect/ai/McpServer.resource`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ai/McpServer#resource
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ai/McpServer.ts#L3902
pub fn[E, RIn : HasMcpServer] resource_layer(
  uri~ : String,
  name~ : String,
  description? : String,
  content : @Effect.Effect[String, E, @Effect.NoEnv],
) -> @Effect.Layer[@Effect.NoEnv, E, RIn] {
  let _cap : (RIn) -> @Effect.Provided[McpServer] = HasMcpServer::mcp_server_cap
  @Effect.unsafe_layer_from_js(
    ffi_mcp_resource(
      ffi_mcp_resource_opts(uri, name, description, @ffi.js(content)),
    ),
  )
}

///|
/// Register a service-ful text resource at `uri` on `McpServer` whose content
/// effect may access any service in `RIn`.
///
/// - **Upstream**: `effect/ai/McpServer.resource`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ai/McpServer#resource
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ai/McpServer.ts#L3902
pub fn[E, RIn : HasMcpServer] resource_layer_in(
  uri~ : String,
  name~ : String,
  description? : String,
  content : @Effect.Effect[String, E, RIn],
) -> @Effect.Layer[@Effect.NoEnv, E, RIn] {
  let _cap : (RIn) -> @Effect.Provided[McpServer] = HasMcpServer::mcp_server_cap
  @Effect.unsafe_layer_from_js(
    ffi_mcp_resource(
      ffi_mcp_resource_opts(uri, name, description, @ffi.js(content)),
    ),
  )
}

///|
/// Register a named prompt template on `McpServer` whose content effect may
/// access any service in `RIn` (`McpServer.prompt`).
///
/// - **Upstream**: `effect/ai/McpServer.prompt`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ai/McpServer#prompt
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ai/McpServer.ts#L4256
pub fn[E, RIn : HasMcpServer] prompt_layer(
  name~ : String,
  description? : String,
  content : @Effect.Effect[String, E, RIn],
) -> @Effect.Layer[@Effect.NoEnv, E, RIn] {
  let _cap : (RIn) -> @Effect.Provided[McpServer] = HasMcpServer::mcp_server_cap
  @Effect.unsafe_layer_from_js(
    ffi_mcp_prompt(
      ffi_mcp_prompt_opts(name, description, fn(_) { @ffi.js(content) }),
    ),
  )
}

// ---- In-Memory Protocol Client (`McpTest.makeClient`) ---------------------------

///|
/// Connected MCP client speaking JSON-RPC v2025-11-25 (`effect/ai/McpTest`).
#external
pub type McpClient

///|
pub impl @Effect.ServiceTag for McpClient with fn service_id() {
  "effect/ai/McpClient"
}

///|
pub extend McpClient with @Effect.ServiceTag::{service_id}

///|
pub(open) trait HasMcpClient {
  fn mcp_client_cap(Self) -> @Effect.Provided[McpClient]
}

///|
pub impl HasMcpClient for @Effect.Provided[McpClient] with fn mcp_client_cap(
  self,
) {
  self
}

///|
/// Retrieve `McpClient` from the Effect environment.
///
/// - **Extension**: MoonBit capability accessor for `McpClient`.
pub fn[E, R : HasMcpClient] mcp_client() -> @Effect.Effect[McpClient, E, R] {
  let _cap : (R) -> @Effect.Provided[McpClient] = HasMcpClient::mcp_client_cap
  ignore(_cap)
  @Effect.service(HasMcpClient::mcp_client_cap)
}

///|
/// Start an in-memory MCP server with `registrations`, complete the MCP
/// handshake, and return a scoped `McpClient`.
///
/// - **Upstream**: `effect/ai/McpProtocol.v2025_11_25`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ai/McpProtocol#v2025_11_25
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ai/McpProtocol.ts#L220
pub fn[E, R, ROut : @Effect.HasScope] make_test_client(
  registrations : @Effect.Layer[@Effect.NoEnv, E, R],
  proof : (ROut, @Effect.Provided[McpServer]) -> R,
) -> @Effect.Effect[McpClient, Error, ROut] {
  ignore(proof)
  let _scope : (ROut) -> @Effect.Provided[@Effect.Scope] = @Effect.HasScope::scope_cap
  let load_eff : @Effect.Effect[@ffi.Js, Error, ROut] = @Effect.from_js_error(
    @ffi.ffi_promise(fn() {
      ffi_mcp_unwrap_promise_eff(fn() {
        ffi_mcp_make_test_client(@ffi.js(registrations))
      })
    }),
  )
  @Effect.gen(g => {
    let eff = load_eff.bind(g)
    let inner : @Effect.Effect[McpClient, Error, ROut] = @Effect.from_js_error(
      eff,
    )
    inner.bind(g)
  })
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Mcp`.
pub fn[R] McpClient::ping(
  self : McpClient,
) -> @Effect.Effect[Unit, McpError, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(
      @ffi.ffi_map_error(ffi_mcp_ping(@ffi.js(self)), decode_mcp_error),
      fn(_) { @ffi.js(()) },
    ),
  )
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Mcp`.
pub fn[R] McpClient::list_tool_names(
  self : McpClient,
) -> @Effect.Effect[Array[String], McpError, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(
      @ffi.ffi_map_error(ffi_mcp_list_tools(@ffi.js(self)), decode_mcp_error),
      fn(res) { @ffi.js(Array::from_fixed_array(ffi_mcp_tool_names(res))) },
    ),
  )
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Mcp`.
pub fn[R] McpClient::call_tool_text(
  self : McpClient,
  name~ : String,
  arguments_json~ : String,
) -> @Effect.Effect[(Array[String], Bool), McpError, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(
      @ffi.ffi_map_error(
        ffi_mcp_call_tool(@ffi.js(self), name, arguments_json),
        decode_mcp_error,
      ),
      fn(res) {
        let texts = Array::from_fixed_array(ffi_mcp_call_result_texts(res))
        let is_err = ffi_mcp_call_result_is_error(res)
        @ffi.js((texts, is_err))
      },
    ),
  )
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Mcp`.
pub fn[R] McpClient::list_resource_uris(
  self : McpClient,
) -> @Effect.Effect[Array[String], McpError, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(
      @ffi.ffi_map_error(
        ffi_mcp_list_resources(@ffi.js(self)),
        decode_mcp_error,
      ),
      fn(res) { @ffi.js(Array::from_fixed_array(ffi_mcp_resource_uris(res))) },
    ),
  )
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Mcp`.
pub fn[R] McpClient::read_resource_text(
  self : McpClient,
  uri : String,
) -> @Effect.Effect[Array[String], McpError, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(
      @ffi.ffi_map_error(
        ffi_mcp_read_resource(@ffi.js(self), uri),
        decode_mcp_error,
      ),
      fn(res) {
        @ffi.js(Array::from_fixed_array(ffi_mcp_read_resource_texts(res)))
      },
    ),
  )
}

///|
/// List registered prompt names from the connected MCP server (`client.listPrompts`).
///
/// - **Extension**: MCP prompt listing helper in `opraying/effect/Mcp`.
pub fn[R] McpClient::list_prompt_names(
  self : McpClient,
) -> @Effect.Effect[Array[String], McpError, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(
      @ffi.ffi_map_error(ffi_mcp_list_prompts(@ffi.js(self)), decode_mcp_error),
      fn(res) { @ffi.js(Array::from_fixed_array(ffi_mcp_prompt_names(res))) },
    ),
  )
}

///|
/// Fetch rendered text messages for a named prompt (`client.getPrompt`).
///
/// - **Extension**: MCP prompt fetching helper in `opraying/effect/Mcp`.
pub fn[R] McpClient::get_prompt_texts(
  self : McpClient,
  name~ : String,
) -> @Effect.Effect[Array[String], McpError, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(
      @ffi.ffi_map_error(
        ffi_mcp_get_prompt(@ffi.js(self), name),
        decode_mcp_error,
      ),
      fn(res) {
        @ffi.js(Array::from_fixed_array(ffi_mcp_prompt_message_texts(res)))
      },
    ),
  )
}

///|
/// Return the MCP protocol version negotiated during handshake.
///
/// - **Upstream**: `effect/ai/McpClient.McpClient.protocolVersion`
pub fn McpClient::protocol_version(self : McpClient) -> String {
  ffi_mcp_protocol_version(@ffi.js(self))
}

///|
/// Return optional server instructions supplied during initialization.
///
/// - **Upstream**: `effect/ai/McpClient.McpClient.instructions`
pub fn McpClient::instructions(self : McpClient) -> String? {
  let raw = ffi_mcp_instructions(@ffi.js(self))
  if @ffi.ffi_is_undefined(raw) {
    None
  } else {
    Some(raw.cast())
  }
}

///|
/// Return advertised MCP server capabilities as `Json`.
///
/// - **Upstream**: `effect/ai/McpClient.McpClient.capabilities`
pub fn McpClient::capabilities_json(self : McpClient) -> Json {
  @ffi.ffi_js_to_json(ffi_mcp_capabilities(@ffi.js(self)))
}

///|
/// Return optional server implementation info as `Json?`.
///
/// - **Upstream**: `effect/ai/McpClient.McpClient.serverInfo`
pub fn McpClient::server_info_json(self : McpClient) -> Json? {
  let raw = ffi_mcp_server_info(@ffi.js(self))
  if @ffi.ffi_is_undefined(raw) {
    None
  } else {
    Some(@ffi.ffi_js_to_json(raw))
  }
}

///|
/// List registered prompts as structured `Json` objects (`client.listPrompts`).
///
/// - **Upstream**: `effect/ai/McpClient.McpClient.listPrompts`
pub fn[R] McpClient::list_prompts_json(
  self : McpClient,
) -> @Effect.Effect[Array[Json], McpError, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(
      @ffi.ffi_map_error(ffi_mcp_list_prompts(@ffi.js(self)), decode_mcp_error),
      fn(res) {
        let items = ffi_mcp_prompt_items(res)
        let out = Array::makei(items.length(), fn(i) {
          @ffi.ffi_js_to_json(items[i])
        })
        @ffi.js(out)
      },
    ),
  )
}

///|
/// Fetch a named prompt response as structured `Json` (`client.getPrompt`).
///
/// - **Upstream**: `effect/ai/McpClient.McpClient.getPrompt`
pub fn[R] McpClient::get_prompt_json(
  self : McpClient,
  name~ : String,
) -> @Effect.Effect[Json, McpError, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(
      @ffi.ffi_map_error(
        ffi_mcp_get_prompt(@ffi.js(self), name),
        decode_mcp_error,
      ),
      fn(res) { @ffi.js(@ffi.ffi_js_to_json(res)) },
    ),
  )
}

// ---- Protocol Versions (effect/ai/McpProtocol) --------------------------------

///|
/// Return the MCP 2024-11-05 protocol adapter (`McpProtocol.v2024_11_05`).
///
/// - **Upstream**: `effect/ai/McpProtocol.v2024_11_05`
pub fn protocol_v2024_11_05() -> @Schema.Unknown {
  ffi_mcp_protocol_const("v2024_11_05").cast()
}

///|
/// Return the MCP 2025-03-26 protocol adapter (`McpProtocol.v2025_03_26`).
///
/// - **Upstream**: `effect/ai/McpProtocol.v2025_03_26`
pub fn protocol_v2025_03_26() -> @Schema.Unknown {
  ffi_mcp_protocol_const("v2025_03_26").cast()
}

///|
/// Return the MCP 2025-06-18 protocol adapter (`McpProtocol.v2025_06_18`).
///
/// - **Upstream**: `effect/ai/McpProtocol.v2025_06_18`
pub fn protocol_v2025_06_18() -> @Schema.Unknown {
  ffi_mcp_protocol_const("v2025_06_18").cast()
}

///|
/// Return the MCP 2026-07-28 protocol adapter (`McpProtocol.v2026_07_28`).
///
/// - **Upstream**: `effect/ai/McpProtocol.v2026_07_28`
pub fn protocol_v2026_07_28() -> @Schema.Unknown {
  ffi_mcp_protocol_const("v2026_07_28").cast()
}

///|
/// Return the MCP 2025-11-25 protocol adapter (`McpProtocol.v2025_11_25`).
///
/// - **Extension**: Protocol adapter constant helper in `opraying/effect/Mcp`.
pub fn protocol_v2025_11_25() -> @Schema.Unknown {
  ffi_mcp_protocol_const("v2025_11_25").cast()
}

///|
/// Return the protocol version string declared by an MCP protocol adapter.
///
/// - **Extension**: Protocol adapter version accessor in `opraying/effect/Mcp`.
pub fn protocol_adapter_version(adapter : @Schema.Unknown) -> String {
  ffi_mcp_protocol_version_of(@ffi.js(adapter))
}

// ---- McpClient Skills & Directory Methods (effect/ai/McpClient) ---------------

///|
fn encode_mcp_client_error_to_internal(e : @ffi.Js) -> @ffi.Js {
  ffi_mcp_internal_error(@ffi.ffi_error_message(e))
}

///|
fn json_effect_to_js(eff : @ffi.Js) -> @ffi.Js {
  @ffi.ffi_map(@ffi.ffi_map_error(eff, encode_mcp_client_error_to_internal), fn(
    res,
  ) {
    let j : Json = res.cast()
    @ffi.ffi_json_to_js(j)
  })
}

///|
/// List every Agent Skill advertised by the connected MCP server (`client.listSkills`).
///
/// - **Upstream**: `effect/ai/McpClient.McpClient.listSkills`
pub fn[R] McpClient::list_skills(
  self : McpClient,
  timeout? : @Effect.Duration,
  max_pages? : Int32,
  max_items? : Int32,
  on_invalid_skill? : (Json, McpError) -> @Effect.Effect[
    Unit,
    @Effect.NoError,
    @Effect.NoEnv,
  ],
) -> @Effect.Effect[Array[Json], McpError, R] {
  let opts = ffi_mcp_skills_opts(
    match timeout {
      Some(t) => @ffi.js(t)
      None => @ffi.ffi_undefined()
    },
    match max_pages {
      Some(n) => @ffi.js(n)
      None => @ffi.ffi_undefined()
    },
    match max_items {
      Some(n) => @ffi.js(n)
      None => @ffi.ffi_undefined()
    },
    match on_invalid_skill {
      Some(cb) =>
        @ffi.js(fn(invalid : @ffi.Js) -> @ffi.Js {
          let entry = @ffi.ffi_js_to_json(@ffi.ffi_get(invalid, "entry"))
          let err = decode_mcp_error_val(@ffi.ffi_get(invalid, "error"))
          @ffi.js(cb(entry, err))
        })
      None => @ffi.ffi_undefined()
    },
  )
  @Effect.unsafe_from_js(
    @ffi.ffi_map(
      @ffi.ffi_map_error(
        ffi_mcp_list_skills(@ffi.js(self), opts),
        decode_mcp_error,
      ),
      fn(raw) {
        let items = ffi_mcp_array_to_fixed(raw)
        @ffi.js(
          Array::makei(items.length(), fn(i) { @ffi.ffi_js_to_json(items[i]) }),
        )
      },
    ),
  )
}

///|
/// Get an Agent Skill descriptor by the URI of its `SKILL.md` (`client.getSkill`).
///
/// - **Upstream**: `effect/ai/McpClient.McpClient.getSkill`
pub fn[R] McpClient::get_skill(
  self : McpClient,
  uri~ : String,
  timeout? : @Effect.Duration,
) -> @Effect.Effect[Json, McpError, R] {
  let opts = ffi_mcp_timeout_opts(
    match timeout {
      Some(t) => @ffi.js(t)
      None => @ffi.ffi_undefined()
    },
  )
  @Effect.unsafe_from_js(
    @ffi.ffi_map(
      @ffi.ffi_map_error(
        ffi_mcp_get_skill(@ffi.js(self), uri, opts),
        decode_mcp_error,
      ),
      fn(res) { @ffi.js(@ffi.ffi_js_to_json(res)) },
    ),
  )
}

///|
/// List direct children of a directory inside a skill namespace (`client.readResourceDirectory`).
///
/// - **Upstream**: `effect/ai/McpClient.McpClient.readResourceDirectory`
pub fn[R] McpClient::read_resource_directory(
  self : McpClient,
  uri~ : String,
  timeout? : @Effect.Duration,
  max_pages? : Int32,
  max_items? : Int32,
) -> @Effect.Effect[Array[Json], McpError, R] {
  let opts = ffi_mcp_skills_opts(
    match timeout {
      Some(t) => @ffi.js(t)
      None => @ffi.ffi_undefined()
    },
    match max_pages {
      Some(n) => @ffi.js(n)
      None => @ffi.ffi_undefined()
    },
    match max_items {
      Some(n) => @ffi.js(n)
      None => @ffi.ffi_undefined()
    },
    @ffi.ffi_undefined(),
  )
  @Effect.unsafe_from_js(
    @ffi.ffi_map(
      @ffi.ffi_map_error(
        ffi_mcp_read_resource_dir(@ffi.js(self), uri, opts),
        decode_mcp_error,
      ),
      fn(raw) {
        let items = ffi_mcp_array_to_fixed(raw)
        @ffi.js(
          Array::makei(items.length(), fn(i) { @ffi.ffi_js_to_json(items[i]) }),
        )
      },
    ),
  )
}

///|
/// Read a verified file from a skill manifest (`client.readSkillResource`).
///
/// - **Upstream**: `effect/ai/McpClient.McpClient.readSkillResource`
pub fn[R] McpClient::read_skill_resource(
  self : McpClient,
  skill~ : Json,
  uri~ : String,
  timeout? : @Effect.Duration,
) -> @Effect.Effect[Json, McpError, R] {
  let opts = ffi_mcp_timeout_opts(
    match timeout {
      Some(t) => @ffi.js(t)
      None => @ffi.ffi_undefined()
    },
  )
  @Effect.unsafe_from_js(
    @ffi.ffi_map(
      @ffi.ffi_map_error(
        ffi_mcp_read_skill_resource(
          @ffi.js(self),
          @ffi.ffi_json_to_js(skill),
          uri,
          opts,
        ),
        decode_mcp_error,
      ),
      fn(res) { @ffi.js(@ffi.ffi_js_to_json(res)) },
    ),
  )
}

// ---- McpServer Direct Accessors & Registration APIs (effect/ai/McpServer) ------

///|
/// Read the current MCP client's capabilities inside a request handler (`McpServer.clientCapabilities`).
///
/// - **Upstream**: `effect/ai/McpServer.clientCapabilities`
pub fn[R] server_client_capabilities() -> @Effect.Effect[
  Json,
  @Effect.NoError,
  R,
] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(ffi_mcp_server_client_capabilities(), fn(caps) {
      @ffi.js(@ffi.ffi_js_to_json(caps))
    }),
  )
}

///|
/// Return all tools currently registered on `McpServer` (`server.tools`).
///
/// - **Upstream**: `effect/ai/McpServer.McpServer.tools`
pub fn McpServer::tools(self : McpServer) -> Array[Json] {
  let items = ffi_mcp_server_prop_array(@ffi.js(self), "tools")
  Array::makei(items.length(), fn(i) { @ffi.ffi_js_to_json(items[i]) })
}

///|
/// Return all resources currently registered on `McpServer` (`server.resources`).
///
/// - **Upstream**: `effect/ai/McpServer.McpServer.resources`
pub fn McpServer::resources(self : McpServer) -> Array[Json] {
  let items = ffi_mcp_server_prop_array(@ffi.js(self), "resources")
  Array::makei(items.length(), fn(i) { @ffi.ffi_js_to_json(items[i]) })
}

///|
/// Return all resource templates currently registered on `McpServer` (`server.resourceTemplates`).
///
/// - **Upstream**: `effect/ai/McpServer.McpServer.resourceTemplates`
pub fn McpServer::resource_templates(self : McpServer) -> Array[Json] {
  let items = ffi_mcp_server_prop_array(@ffi.js(self), "resourceTemplates")
  Array::makei(items.length(), fn(i) { @ffi.ffi_js_to_json(items[i]) })
}

///|
/// Return all prompts currently registered on `McpServer` (`server.prompts`).
///
/// - **Upstream**: `effect/ai/McpServer.McpServer.prompts`
pub fn McpServer::prompts(self : McpServer) -> Array[Json] {
  let items = ffi_mcp_server_prop_array(@ffi.js(self), "prompts")
  Array::makei(items.length(), fn(i) { @ffi.ffi_js_to_json(items[i]) })
}

///|
/// Return the broadcast notification RPC client on `McpServer` (`server.notifications`).
///
/// - **Upstream**: `effect/ai/McpServer.McpServer.notifications`
pub fn McpServer::notifications(self : McpServer) -> @Schema.Unknown {
  ffi_mcp_server_notifications(@ffi.js(self)).cast()
}

///|
/// Broadcast a named server notification (`notifications/*`) on `McpServer`.
///
/// - **Extension**: Notification helper on `McpServer` in `opraying/effect/Mcp`.
pub fn[R] McpServer::send_notification(
  self : McpServer,
  method_name~ : String,
  payload? : Json,
) -> @Effect.Effect[Unit, @Effect.NoError, R] {
  @Effect.unsafe_from_js(
    ffi_mcp_server_notify(
      @ffi.js(self),
      method_name,
      match payload {
        Some(p) => @ffi.ffi_json_to_js(p)
        None => @ffi.ffi_undefined()
      },
    ),
  )
}

///|
/// Send a `notifications/elicitation/complete` notification to `client_id` (`server.notifyElicitationComplete`).
///
/// - **Upstream**: `effect/ai/McpServer.McpServer.notifyElicitationComplete`
pub fn[R] McpServer::notify_elicitation_complete(
  self : McpServer,
  client_id~ : Int32,
  elicitation_id~ : String,
) -> @Effect.Effect[Unit, @Effect.NoError, R] {
  @Effect.unsafe_from_js(
    ffi_mcp_server_notify_elicitation_complete(
      @ffi.js(self),
      client_id,
      elicitation_id,
    ),
  )
}

///|
/// Register a tool dynamically on `McpServer` (`server.addTool`).
///
/// - **Upstream**: `effect/ai/McpServer.McpServer.addTool`
pub fn[R] McpServer::add_tool(
  self : McpServer,
  name~ : String,
  description? : String,
  input_schema? : Json,
  annotations? : @Effect.Context,
  services? : @Effect.Context,
  handle : (Json) -> @Effect.Effect[Json, McpError, @Effect.NoEnv],
) -> @Effect.Effect[Unit, @Effect.NoError, R] {
  @Effect.unsafe_from_js(
    ffi_mcp_server_add_tool(
      @ffi.js(self),
      name,
      match description {
        Some(d) => @ffi.js(d)
        None => @ffi.ffi_undefined()
      },
      match input_schema {
        Some(s) => @ffi.ffi_json_to_js(s)
        None => @ffi.ffi_undefined()
      },
      match annotations {
        Some(a) => @ffi.js(a)
        None => @ffi.ffi_undefined()
      },
      match services {
        Some(s) => @ffi.js(s)
        None => @ffi.ffi_undefined()
      },
      fn(payload) {
        json_effect_to_js(@ffi.js(handle(@ffi.ffi_js_to_json(payload))))
      },
    ),
  )
}

///|
/// Invoke a registered tool on `McpServer` in the context of the active `McpServerClient` (`server.callTool`).
///
/// - **Upstream**: `effect/ai/McpServer.McpServer.callTool`
pub fn[R] McpServer::call_tool(
  self : McpServer,
  name~ : String,
  arguments? : Json,
) -> @Effect.Effect[Json, McpError, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(
      @ffi.ffi_map_error(
        ffi_mcp_server_call_tool(
          @ffi.js(self),
          name,
          match arguments {
            Some(a) => @ffi.ffi_json_to_js(a)
            None => @ffi.ffi_undefined()
          },
        ),
        decode_mcp_error,
      ),
      fn(res) { @ffi.js(@ffi.ffi_js_to_json(res)) },
    ),
  )
}

///|
/// Register a resource dynamically on `McpServer` (`server.addResource`).
///
/// - **Upstream**: `effect/ai/McpServer.McpServer.addResource`
pub fn[R] McpServer::add_resource(
  self : McpServer,
  uri~ : String,
  name~ : String,
  description? : String,
  mime_type? : String,
  annotations? : @Effect.Context,
  services? : @Effect.Context,
  handle : @Effect.Effect[Json, McpError, @Effect.NoEnv],
) -> @Effect.Effect[Unit, @Effect.NoError, R] {
  @Effect.unsafe_from_js(
    ffi_mcp_server_add_resource(
      @ffi.js(self),
      uri,
      name,
      match description {
        Some(d) => @ffi.js(d)
        None => @ffi.ffi_undefined()
      },
      match mime_type {
        Some(m) => @ffi.js(m)
        None => @ffi.ffi_undefined()
      },
      match annotations {
        Some(a) => @ffi.js(a)
        None => @ffi.ffi_undefined()
      },
      match services {
        Some(s) => @ffi.js(s)
        None => @ffi.ffi_undefined()
      },
      json_effect_to_js(@ffi.js(handle)),
    ),
  )
}

///|
fn encode_completions_map(
  completions : Map[
    String,
    (String, Json) -> @Effect.Effect[Json, McpError, @Effect.NoEnv],
  ]?,
) -> @ffi.Js {
  match completions {
    None => @ffi.ffi_undefined()
    Some(m) =>
      @ffi.ffi_map_to_record(m, fn(cb) {
        @ffi.js(fn(input : String, ctx : @ffi.Js) -> @ffi.Js {
          json_effect_to_js(@ffi.js(cb(input, @ffi.ffi_js_to_json(ctx))))
        })
      })
  }
}

///|
/// Register a resource template dynamically on `McpServer` (`server.addResourceTemplate`).
///
/// - **Upstream**: `effect/ai/McpServer.McpServer.addResourceTemplate`
pub fn[R] McpServer::add_resource_template(
  self : McpServer,
  uri_template~ : String,
  name~ : String,
  router_path~ : String,
  description? : String,
  mime_type? : String,
  annotations? : @Effect.Context,
  services? : @Effect.Context,
  completions? : Map[
    String,
    (String, Json) -> @Effect.Effect[Json, McpError, @Effect.NoEnv],
  ],
  handle : (String, Array[String]) -> @Effect.Effect[
    Json,
    McpError,
    @Effect.NoEnv,
  ],
) -> @Effect.Effect[Unit, @Effect.NoError, R] {
  @Effect.unsafe_from_js(
    ffi_mcp_server_add_resource_template(
      @ffi.js(self),
      uri_template,
      name,
      router_path,
      match description {
        Some(d) => @ffi.js(d)
        None => @ffi.ffi_undefined()
      },
      match mime_type {
        Some(m) => @ffi.js(m)
        None => @ffi.ffi_undefined()
      },
      match annotations {
        Some(a) => @ffi.js(a)
        None => @ffi.ffi_undefined()
      },
      match services {
        Some(s) => @ffi.js(s)
        None => @ffi.ffi_undefined()
      },
      encode_completions_map(completions),
      fn(uri, params) {
        json_effect_to_js(@ffi.js(handle(uri, Array::from_fixed_array(params))))
      },
    ),
  )
}

///|
/// Look up and read a registered resource or template matching `uri` (`server.findResource`).
///
/// - **Upstream**: `effect/ai/McpServer.McpServer.findResource`
pub fn[R] McpServer::find_resource(
  self : McpServer,
  uri : String,
) -> @Effect.Effect[Json, McpError, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(
      @ffi.ffi_map_error(
        ffi_mcp_server_find_resource(@ffi.js(self), uri),
        decode_mcp_error,
      ),
      fn(res) { @ffi.js(@ffi.ffi_js_to_json(res)) },
    ),
  )
}

///|
/// Register a prompt dynamically on `McpServer` (`server.addPrompt`).
///
/// - **Upstream**: `effect/ai/McpServer.McpServer.addPrompt`
pub fn[R] McpServer::add_prompt(
  self : McpServer,
  name~ : String,
  description? : String,
  arguments? : Json,
  annotations? : @Effect.Context,
  services? : @Effect.Context,
  completions? : Map[
    String,
    (String, Json) -> @Effect.Effect[Json, McpError, @Effect.NoEnv],
  ],
  handle : (Map[String, String]) -> @Effect.Effect[
    Json,
    McpError,
    @Effect.NoEnv,
  ],
) -> @Effect.Effect[Unit, @Effect.NoError, R] {
  @Effect.unsafe_from_js(
    ffi_mcp_server_add_prompt(
      @ffi.js(self),
      name,
      match description {
        Some(d) => @ffi.js(d)
        None => @ffi.ffi_undefined()
      },
      match arguments {
        Some(a) => @ffi.ffi_json_to_js(a)
        None => @ffi.ffi_undefined()
      },
      match annotations {
        Some(a) => @ffi.js(a)
        None => @ffi.ffi_undefined()
      },
      match services {
        Some(s) => @ffi.js(s)
        None => @ffi.ffi_undefined()
      },
      encode_completions_map(completions),
      fn(params) {
        let map = @ffi.ffi_record_to_map(params, @ffi.ffi_to_string)
        json_effect_to_js(@ffi.js(handle(map)))
      },
    ),
  )
}

///|
/// Resolve a registered prompt by name and arguments (`server.getPromptResult`).
///
/// - **Upstream**: `effect/ai/McpServer.McpServer.getPromptResult`
pub fn[R] McpServer::get_prompt_result(
  self : McpServer,
  name~ : String,
  arguments? : Map[String, String],
) -> @Effect.Effect[Json, McpError, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(
      @ffi.ffi_map_error(
        ffi_mcp_server_get_prompt_result(
          @ffi.js(self),
          name,
          match arguments {
            Some(m) => @ffi.ffi_map_to_record(m, fn(v) { @ffi.js(v) })
            None => @ffi.ffi_undefined()
          },
        ),
        decode_mcp_error,
      ),
      fn(res) { @ffi.js(@ffi.ffi_js_to_json(res)) },
    ),
  )
}

///|
/// Evaluate a prompt or resource-template completion request on `McpServer` (`server.completion`).
///
/// - **Upstream**: `effect/ai/McpServer.McpServer.completion`
pub fn[R] McpServer::completion(
  self : McpServer,
  ref_json~ : Json,
  argument_name~ : String,
  argument_value~ : String,
  context_arguments? : Map[String, String],
) -> @Effect.Effect[Json, McpError, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(
      @ffi.ffi_map_error(
        ffi_mcp_server_completion(
          @ffi.js(self),
          @ffi.ffi_json_to_js(ref_json),
          argument_name,
          argument_value,
          match context_arguments {
            Some(m) => @ffi.ffi_map_to_record(m, fn(v) { @ffi.js(v) })
            None => @ffi.ffi_undefined()
          },
        ),
        decode_mcp_error,
      ),
      fn(res) { @ffi.js(@ffi.ffi_js_to_json(res)) },
    ),
  )
}

// ---- Option & Test Helpers (Extensions) ----------------------------------------

///|
/// Construct `McpServerOptionsHandle` for `server_layer`, `server_layer_http`, and `server_layer_stdio`.
///
/// - **Extension**: Server options constructor in `opraying/effect/Mcp`.
pub fn[E, ROut, RIn] McpServerOptionsHandle::make(
  name~ : String,
  version~ : String,
  path? : String,
  protocols? : ArrayView[@Schema.Unknown],
  registrations? : @Effect.Layer[ROut, E, RIn],
) -> McpServerOptionsHandle {
  let protos = match protocols {
    Some(ps) => FixedArray::makei(ps.length(), fn(i) { @ffi.js(ps[i]) })
    None => [ffi_mcp_protocol_const("v2025_11_25")]
  }
  ffi_mcp_server_options_make(
    name,
    version,
    match path {
      Some(p) => @ffi.js(p)
      None => @ffi.ffi_undefined()
    },
    protos,
    match registrations {
      Some(r) => @ffi.js(r)
      None => @ffi.ffi_undefined()
    },
  ).cast()
}

///|
/// Construct `McpClientOptionsHandle` for `client_http` / `client_layer_http`.
///
/// - **Extension**: HTTP client options constructor in `opraying/effect/Mcp`.
pub fn McpClientOptionsHandle::http(
  name~ : String,
  version~ : String,
  url~ : String,
  protocol~ : @Schema.Unknown,
  skills~ : Bool = false,
) -> McpClientOptionsHandle {
  ffi_mcp_client_options_http(name, version, url, @ffi.js(protocol), skills).cast()
}

///|
/// Construct `McpClientOptionsHandle` for `client_stdio` / `client_layer_stdio`.
///
/// - **Extension**: Stdio client options constructor in `opraying/effect/Mcp`.
pub fn McpClientOptionsHandle::stdio(
  name~ : String,
  version~ : String,
  command~ : String,
  args? : ArrayView[String],
  protocol~ : @Schema.Unknown,
  skills~ : Bool = false,
) -> McpClientOptionsHandle {
  ffi_mcp_client_options_stdio(
    name,
    version,
    command,
    match args {
      Some(xs) => @ffi.js(FixedArray::from_iter(xs.iter()))
      None => @ffi.ffi_undefined()
    },
    @ffi.js(protocol),
    skills,
  ).cast()
}

///|
/// Options object for `client_make_with_transport`.
#external
pub type McpClientOptions

///|
/// Construct `McpClientOptions` for `client_make_with_transport`.
///
/// - **Extension**: Client options constructor in `opraying/effect/Mcp`.
pub fn McpClientOptions::make(
  name~ : String,
  version~ : String,
  skills~ : Bool = false,
) -> McpClientOptions {
  ffi_mcp_client_options_make(name, version, skills).cast()
}

///|
/// Construct `McpTestOptionsHandle` for `test_make_client`.
///
/// - **Extension**: Test client options constructor in `opraying/effect/Mcp`.
pub fn McpTestOptionsHandle::make(
  protocols~ : ArrayView[@Schema.Unknown],
  skills~ : Bool = false,
) -> McpTestOptionsHandle {
  let protos = FixedArray::makei(protocols.length(), fn(i) {
    @ffi.js(protocols[i])
  })
  ffi_mcp_test_options_make(protos, skills).cast()
}

///|
/// Extract the underlying `McpServer` handle from an in-memory `McpTest.Client`.
///
/// - **Extension**: Test client server accessor in `opraying/effect/Mcp`.
pub fn Client::server(self : Client) -> McpServer {
  ffi_mcp_client_from_test_server(@ffi.js(self)).cast()
}

///|
/// Build an `McpClient` connected over an existing `Transport`.
///
/// - **Extension**: Transport-provided `McpClient` constructor in `opraying/effect/Mcp`.
pub fn[R : @Effect.HasScope] client_make_with_transport(
  transport : Transport,
  options? : McpClientOptions,
) -> @Effect.Effect[McpClient, McpError, R] {
  let _cap_scope : (R) -> @Effect.Provided[@Effect.Scope] = @Effect.HasScope::scope_cap
  ignore(_cap_scope)
  let opts_js = match options {
    Some(o) => @ffi.js(o)
    None => @ffi.ffi_undefined()
  }
  let base : @Effect.Effect[McpClient, McpError, @Effect.ScopeOnly] = @Effect.Effect::decode_error_raw(
    @Effect.unsafe_from_js(ffi_mcp_client_make(opts_js)),
    McpError::from_raw,
  )
  @Effect.unsafe_from_js(
    ffi_mcp_effect_provide_one_js(
      @ffi.js(base),
      "effect/ai/McpClient/Transport",
      @ffi.js(transport),
    ),
  )
}

///|
/// Turn an HTTP router layer (such as `server_layer_http`) into a scoped in-memory
/// `@Http.HttpClient` backed by `HttpRouter.toWebHandler`.
///
/// - **Extension**: In-memory HTTP test harness in `opraying/effect/Mcp`.
pub fn[E, R : @Effect.HasScope] server_layer_to_web_client(
  router_layer : @Effect.Layer[
    @Effect.Provided[McpServer],
    E,
    @Effect.Provided[@HttpApi.HttpRouter],
  ],
) -> @Effect.Effect[@Http.HttpClient, E, R] {
  let _cap_scope : (R) -> @Effect.Provided[@Effect.Scope] = @Effect.HasScope::scope_cap
  ignore(_cap_scope)
  @Effect.acquire_release(
    @Effect.sync(fn() { ffi_mcp_router_to_web_handler(@ffi.js(router_layer)) }),
    fn(web_obj) {
      @Effect.unsafe_from_js(
        @ffi.ffi_map(ffi_mcp_dispose_web_handler(@ffi.ffi_promise, web_obj), fn(
          _,
        ) {
          @ffi.js(())
        }),
      )
    },
  ).map(fn(web_obj) {
    ffi_mcp_web_roundtrip_client(
      ffi_mcp_hc_make, ffi_mcp_hreq_to_web, ffi_mcp_hres_from_web, @ffi.ffi_flat_map,
      @ffi.ffi_map, @ffi.ffi_promise, web_obj,
    ).cast()
  })
}

///|
extern "js" fn ffi_mcp_tool_source_options(
  list : @ffi.Js,
  call : (String, @ffi.Js) -> @ffi.Js,
  owns : @ffi.Js,
) -> ToolSourceOptions =
  #| (list, call, owns) => owns === undefined ? { list, call } : { list, call, owns }

///|
/// Construct `ToolSourceOptions` (`{ list, call, owns? }`) for
/// `server_register_tool_source` and `server_tool_source`.
///
/// - **Extension**: Typed options constructor in `opraying/effect/Mcp`.
pub fn ToolSourceOptions::make(
  list~ : @Effect.Effect[Array[Json], McpError, @Effect.NoEnv],
  call~ : (String, Json) -> @Effect.Effect[Json, McpError, @Effect.NoEnv],
  owns? : (String) -> Bool,
) -> ToolSourceOptions {
  let js_list = @ffi.ffi_map(@ffi.js(list), fn(xs) {
    let arr : Array[Json] = xs.cast()
    let fa : FixedArray[@ffi.Js] = FixedArray::makei(arr.length(), fn(i) {
      @ffi.ffi_json_to_js(arr[i])
    })
    @ffi.js(fa)
  })
  let js_call : (String, @ffi.Js) -> @ffi.Js = fn(name, payload) {
    json_effect_to_js(@ffi.js(call(name, @ffi.ffi_js_to_json(payload))))
  }
  let js_owns = match owns {
    Some(f) => @ffi.js(fn(name : String) -> Bool { f(name) })
    None => @ffi.ffi_undefined()
  }
  ffi_mcp_tool_source_options(js_list, js_call, js_owns)
}
