///|
#module("effect/ai/McpServer")
extern "js" fn ffi_mcp_toolkit(toolkit : @ffi.Js) -> @ffi.Js = "toolkit"

///|
#module("effect/ai/McpServer")
extern "js" fn ffi_mcp_resource(options : @ffi.Js) -> @ffi.Js = "resource"

///|
extern "js" fn ffi_mcp_resource_opts(
  uri : String,
  name : String,
  description : String?,
  content : @ffi.Js,
) -> @ffi.Js =
  #| (uri, name, description, content) => (description === undefined ? { uri, name, content } : { uri, name, description, content })

///|
extern "js" fn ffi_mcp_make_test_client(registrations : @ffi.Js) -> @ffi.Js =
  #| (registrations) => Promise.all([
  #|   import("effect/Effect"),
  #|   import("effect/ai/McpProtocol"),
  #|   import("effect/ai/McpTest"),
  #| ]).then(([E, MP, MT]) => MT.makeClient(registrations, { protocols: [MP.v2025_11_25] }))

///|
extern "js" fn ffi_mcp_unwrap_promise_eff(
  promise_fn : () -> @ffi.Js,
) -> @ffi.Js =
  #| (promiseFn) => import("effect/Effect").then((E) => promiseFn().then((eff) => eff))

///|
extern "js" fn ffi_mcp_ping(client : @ffi.Js) -> @ffi.Js =
  #| (client) => client.ping

///|
extern "js" fn ffi_mcp_list_tools(client : @ffi.Js) -> @ffi.Js =
  #| (client) => client.listTools()

///|
extern "js" fn ffi_mcp_tool_names(res : @ffi.Js) -> FixedArray[String] =
  #| (res) => (res.tools ?? []).map((t) => String(t.name))

///|
extern "js" fn ffi_mcp_call_tool(
  client : @ffi.Js,
  name : String,
  args_json : String,
) -> @ffi.Js =
  #| (client, name, argsJson) => client.callTool({ name, arguments: JSON.parse(argsJson) })

///|
extern "js" fn ffi_mcp_call_result_texts(res : @ffi.Js) -> FixedArray[String] =
  #| (res) => (res.content ?? []).filter((c) => c.type === "text").map((c) => String(c.text))

///|
extern "js" fn ffi_mcp_call_result_is_error(res : @ffi.Js) -> Bool =
  #| (res) => Boolean(res.isError)

///|
extern "js" fn ffi_mcp_list_resources(client : @ffi.Js) -> @ffi.Js =
  #| (client) => client.listResources()

///|
extern "js" fn ffi_mcp_resource_uris(res : @ffi.Js) -> FixedArray[String] =
  #| (res) => (res.resources ?? []).map((r) => String(r.uri))

///|
extern "js" fn ffi_mcp_read_resource(client : @ffi.Js, uri : String) -> @ffi.Js =
  #| (client, uri) => client.readResource({ uri })

///|
extern "js" fn ffi_mcp_read_resource_texts(res : @ffi.Js) -> FixedArray[String] =
  #| (res) => (res.contents ?? []).map((c) => String(c.text ?? ""))
