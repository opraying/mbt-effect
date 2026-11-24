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

// ---- In-Memory Protocol Client (`McpTest.makeClient`) ---------------------------

///|
/// Connected MCP client speaking JSON-RPC v2025-11-25 (`effect/ai/McpTest`).
#external
pub type McpClient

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
  let load_eff : @Effect.Effect[@ffi.Js, Error, ROut] = @Effect.unsafe_from_js(
    @ffi.ffi_promise(fn() {
      ffi_mcp_unwrap_promise_eff(fn() {
        ffi_mcp_make_test_client(@ffi.js(registrations))
      })
    }),
  )
  @Effect.gen(g => {
    let eff = load_eff.bind(g)
    @Effect.unsafe_from_js(eff).bind(g)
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
