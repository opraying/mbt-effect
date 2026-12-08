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
extern "js" fn ffi_mcp_make_test_client_raw(
  registrations : @ffi.Js,
  make_client : (@ffi.Js, @ffi.Js) -> @ffi.Js,
) -> @ffi.Js =
  #| (registrations, makeClient) => {
  #|   const req = typeof require === "function" ? require : null;
  #|   const protocolPromise = req !== null
  #|     ? Promise.resolve(req("effect/ai/McpProtocol"))
  #|     : import("effect/ai/McpProtocol");
  #|   return protocolPromise.then((MP) => makeClient(registrations, { protocols: [MP.v2025_11_25] }));
  #| }

///|
/// Reuses the generated static `effect/ai/McpTest.makeClient` binding
/// (`ffi_test_make_client`, ffi.generated.mbt). A hand-written
/// `#module("effect/ai/McpTest") ... = "makeClient"` extern here would count as
/// an overlay for that export, and gen-effect.mjs would then stop emitting the
/// public `test_make_client` / `Client` / `McpTestOptionsHandle` API.
fn ffi_mcp_make_test_client(registrations : @ffi.Js) -> @ffi.Js {
  ffi_mcp_make_test_client_raw(registrations, fn(regs, opts) {
    ffi_test_make_client(regs, opts.cast())
  })
}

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
#module("effect/ai/McpServer")
extern "js" fn ffi_mcp_prompt(options : @ffi.Js) -> @ffi.Js = "prompt"

///|
extern "js" fn ffi_mcp_prompt_opts(
  name : String,
  description : String?,
  content_fn : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js =
  #| (name, description, content) => (description === undefined ? { name, content } : { name, description, content })

///|
extern "js" fn ffi_mcp_list_prompts(client : @ffi.Js) -> @ffi.Js =
  #| (client) => client.listPrompts()

///|
extern "js" fn ffi_mcp_prompt_names(res : @ffi.Js) -> FixedArray[String] =
  #| (res) => (res.prompts ?? []).map((p) => String(p.name))

///|
extern "js" fn ffi_mcp_get_prompt(client : @ffi.Js, name : String) -> @ffi.Js =
  #| (client, name) => client.getPrompt({ name })

///|
extern "js" fn ffi_mcp_prompt_message_texts(
  res : @ffi.Js,
) -> FixedArray[String] =
  #| (res) => (res.messages ?? []).map((m) => (m && m.content && typeof m.content.text === "string") ? m.content.text : "")

///|
extern "js" fn ffi_mcp_read_resource_texts(res : @ffi.Js) -> FixedArray[String] =
  #| (res) => (res.contents ?? []).map((c) => String(c.text ?? ""))

///|
extern "js" fn ffi_mcp_protocol_version(client : @ffi.Js) -> String =
  #| (c) => String(c.protocolVersion ?? "")

///|
extern "js" fn ffi_mcp_instructions(client : @ffi.Js) -> @ffi.Js =
  #| (c) => typeof c.instructions === "string" ? c.instructions : undefined

///|
extern "js" fn ffi_mcp_capabilities(client : @ffi.Js) -> @ffi.Js =
  #| (c) => c.capabilities ?? {}

///|
extern "js" fn ffi_mcp_server_info(client : @ffi.Js) -> @ffi.Js =
  #| (c) => (c.serverInfo === undefined || c.serverInfo === null) ? undefined : c.serverInfo

///|
extern "js" fn ffi_mcp_prompt_items(res : @ffi.Js) -> FixedArray[@ffi.Js] =
  #| (res) => Array.isArray(res) ? res : (res && Array.isArray(res.prompts) ? res.prompts : [])

///|
extern "js" fn ffi_mcp_protocol_const(name : String) -> @ffi.Js =
  #| (name) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   return req("effect/ai/McpProtocol")[name];
  #| }

///|
extern "js" fn ffi_mcp_protocol_version_of(adapter : @ffi.Js) -> String =
  #| (a) => String((a && a.protocolVersion) ?? "")

///|
extern "js" fn ffi_mcp_skills_opts(
  timeout : @ffi.Js,
  max_pages : @ffi.Js,
  max_items : @ffi.Js,
  on_invalid : @ffi.Js,
) -> @ffi.Js =
  #| (timeout, maxPages, maxItems, onInvalidSkill) => {
  #|   const o = {};
  #|   if (timeout !== undefined) o.timeout = timeout;
  #|   if (maxPages !== undefined || maxItems !== undefined) {
  #|     const limits = {};
  #|     if (maxPages !== undefined) limits.maxPages = maxPages;
  #|     if (maxItems !== undefined) limits.maxItems = maxItems;
  #|     o.limits = limits;
  #|   }
  #|   if (onInvalidSkill !== undefined) o.onInvalidSkill = onInvalidSkill;
  #|   return Object.keys(o).length > 0 ? o : undefined;
  #| }

///|
extern "js" fn ffi_mcp_timeout_opts(timeout : @ffi.Js) -> @ffi.Js =
  #| (timeout) => timeout === undefined ? undefined : { timeout }

///|
extern "js" fn ffi_mcp_list_skills(client : @ffi.Js, opts : @ffi.Js) -> @ffi.Js =
  #| (client, opts) => opts === undefined ? client.listSkills() : client.listSkills(opts)

///|
extern "js" fn ffi_mcp_get_skill(
  client : @ffi.Js,
  uri : String,
  opts : @ffi.Js,
) -> @ffi.Js =
  #| (client, uri, opts) => opts === undefined ? client.getSkill({ uri }) : client.getSkill({ uri }, opts)

///|
extern "js" fn ffi_mcp_read_resource_dir(
  client : @ffi.Js,
  uri : String,
  opts : @ffi.Js,
) -> @ffi.Js =
  #| (client, uri, opts) => opts === undefined ? client.readResourceDirectory({ uri }) : client.readResourceDirectory({ uri }, opts)

///|
extern "js" fn ffi_mcp_read_skill_resource(
  client : @ffi.Js,
  skill : @ffi.Js,
  uri : String,
  opts : @ffi.Js,
) -> @ffi.Js =
  #| (client, skill, uri, opts) => opts === undefined ? client.readSkillResource({ skill, uri }) : client.readSkillResource({ skill, uri }, opts)

///|
extern "js" fn ffi_mcp_array_to_fixed(arr : @ffi.Js) -> FixedArray[@ffi.Js] =
  #| (arr) => Array.isArray(arr) ? arr : Array.from(arr ?? [])

///|
extern "js" fn ffi_mcp_server_client_capabilities() -> @ffi.Js =
  #| () => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   return req("effect/ai/McpServer").clientCapabilities;
  #| }

///|
extern "js" fn ffi_mcp_server_prop_array(
  srv : @ffi.Js,
  prop : String,
) -> FixedArray[@ffi.Js] =
  #| (srv, prop) => Array.isArray(srv && srv[prop]) ? srv[prop] : []

///|
extern "js" fn ffi_mcp_server_notifications(srv : @ffi.Js) -> @ffi.Js =
  #| (srv) => srv.notifications

///|
extern "js" fn ffi_mcp_server_notify(
  srv : @ffi.Js,
  method_name : String,
  payload : @ffi.Js,
) -> @ffi.Js =
  #| (srv, methodName, payload) => srv.notifications[methodName](payload === undefined ? {} : payload)

///|
extern "js" fn ffi_mcp_server_notify_elicitation_complete(
  srv : @ffi.Js,
  client_id : Int32,
  elicitation_id : String,
) -> @ffi.Js =
  #| (srv, clientId, elicitationId) => srv.notifyElicitationComplete({ clientId, elicitationId })

///|
extern "js" fn ffi_mcp_internal_error(message : String) -> @ffi.Js =
  #| (message) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   const { InternalError } = req("effect/ai/McpSchema");
  #|   return new InternalError({ message });
  #| }

///|
extern "js" fn ffi_mcp_server_add_tool(
  srv : @ffi.Js,
  name : String,
  description : @ffi.Js,
  input_schema : @ffi.Js,
  annotations : @ffi.Js,
  services : @ffi.Js,
  handle : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js =
  #| (srv, name, description, inputSchema, annotations, services, handle) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   const { Tool } = req("effect/ai/McpSchema");
  #|   const { empty } = req("effect/Context");
  #|   const toolOpts = {
  #|     name,
  #|     inputSchema: inputSchema === undefined ? { type: "object", properties: {} } : inputSchema,
  #|   };
  #|   if (description !== undefined) toolOpts.description = description;
  #|   const opts = {
  #|     tool: new Tool(toolOpts),
  #|     annotations: annotations === undefined ? empty() : annotations,
  #|     handle,
  #|   };
  #|   if (services !== undefined) opts.services = services;
  #|   return srv.addTool(opts);
  #| }

///|
extern "js" fn ffi_mcp_server_call_tool(
  srv : @ffi.Js,
  name : String,
  arguments : @ffi.Js,
) -> @ffi.Js =
  #| (srv, name, args) => srv.callTool(args === undefined ? { name } : { name, arguments: args })

///|
extern "js" fn ffi_mcp_server_add_resource(
  srv : @ffi.Js,
  uri : String,
  name : String,
  description : @ffi.Js,
  mime_type : @ffi.Js,
  annotations : @ffi.Js,
  services : @ffi.Js,
  handle : @ffi.Js,
) -> @ffi.Js =
  #| (srv, uri, name, description, mimeType, annotations, services, handle) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   const { Resource } = req("effect/ai/McpSchema");
  #|   const { empty } = req("effect/Context");
  #|   const resOpts = { uri, name };
  #|   if (description !== undefined) resOpts.description = description;
  #|   if (mimeType !== undefined) resOpts.mimeType = mimeType;
  #|   const opts = {
  #|     resource: new Resource(resOpts),
  #|     annotations: annotations === undefined ? empty() : annotations,
  #|     handle,
  #|   };
  #|   if (services !== undefined) opts.services = services;
  #|   return srv.addResource(opts);
  #| }

///|
extern "js" fn ffi_mcp_server_add_resource_template(
  srv : @ffi.Js,
  uri_template : String,
  name : String,
  router_path : String,
  description : @ffi.Js,
  mime_type : @ffi.Js,
  annotations : @ffi.Js,
  services : @ffi.Js,
  completions : @ffi.Js,
  handle : (String, FixedArray[String]) -> @ffi.Js,
) -> @ffi.Js =
  #| (srv, uriTemplate, name, routerPath, description, mimeType, annotations, services, completions, handle) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   const { ResourceTemplate } = req("effect/ai/McpSchema");
  #|   const { empty } = req("effect/Context");
  #|   const tmplOpts = { uriTemplate, name };
  #|   if (description !== undefined) tmplOpts.description = description;
  #|   if (mimeType !== undefined) tmplOpts.mimeType = mimeType;
  #|   const opts = {
  #|     template: new ResourceTemplate(tmplOpts),
  #|     routerPath,
  #|     completions: completions === undefined ? {} : completions,
  #|     annotations: annotations === undefined ? empty() : annotations,
  #|     handle: (uri, params) => handle(uri, params),
  #|   };
  #|   if (services !== undefined) opts.services = services;
  #|   return srv.addResourceTemplate(opts);
  #| }

///|
extern "js" fn ffi_mcp_server_find_resource(
  srv : @ffi.Js,
  uri : String,
) -> @ffi.Js =
  #| (srv, uri) => srv.findResource(uri)

///|
extern "js" fn ffi_mcp_server_add_prompt(
  srv : @ffi.Js,
  name : String,
  description : @ffi.Js,
  arguments : @ffi.Js,
  annotations : @ffi.Js,
  services : @ffi.Js,
  completions : @ffi.Js,
  handle : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js =
  #| (srv, name, description, args, annotations, services, completions, handle) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   const { Prompt } = req("effect/ai/McpSchema");
  #|   const { empty } = req("effect/Context");
  #|   const pOpts = { name };
  #|   if (description !== undefined) pOpts.description = description;
  #|   if (args !== undefined) pOpts.arguments = args;
  #|   const opts = {
  #|     prompt: new Prompt(pOpts),
  #|     completions: completions === undefined ? {} : completions,
  #|     annotations: annotations === undefined ? empty() : annotations,
  #|     handle,
  #|   };
  #|   if (services !== undefined) opts.services = services;
  #|   return srv.addPrompt(opts);
  #| }

///|
extern "js" fn ffi_mcp_server_get_prompt_result(
  srv : @ffi.Js,
  name : String,
  arguments : @ffi.Js,
) -> @ffi.Js =
  #| (srv, name, args) => srv.getPromptResult(args === undefined ? { name } : { name, arguments: args })

///|
extern "js" fn ffi_mcp_server_completion(
  srv : @ffi.Js,
  ref_obj : @ffi.Js,
  arg_name : String,
  arg_val : String,
  ctx_args : @ffi.Js,
) -> @ffi.Js =
  #| (srv, ref, name, value, args) => srv.completion(args === undefined ? { ref, argument: { name, value } } : { ref, argument: { name, value }, context: { arguments: args } })

///|
extern "js" fn ffi_mcp_server_options_make(
  name : String,
  version : String,
  path : @ffi.Js,
  protocols : FixedArray[@ffi.Js],
  registrations : @ffi.Js,
) -> @ffi.Js =
  #| (name, version, path, protocols, registrations) => {
  #|   const o = { name, version, protocols };
  #|   if (path !== undefined) o.path = path;
  #|   if (registrations !== undefined) o.registrations = registrations;
  #|   return o;
  #| }

///|
extern "js" fn ffi_mcp_client_options_http(
  name : String,
  version : String,
  url : String,
  protocol : @ffi.Js,
  skills : Bool,
) -> @ffi.Js =
  #| (name, version, url, protocol, skills) => ({
  #|   name,
  #|   version,
  #|   url,
  #|   protocol,
  #|   extensions: { skills },
  #| })

///|
extern "js" fn ffi_mcp_client_options_stdio(
  name : String,
  version : String,
  command : String,
  args : @ffi.Js,
  protocol : @ffi.Js,
  skills : Bool,
) -> @ffi.Js =
  #| (name, version, command, args, protocol, skills) => ({
  #|   name,
  #|   version,
  #|   command,
  #|   ...(args !== undefined ? { args } : {}),
  #|   protocol,
  #|   extensions: { skills },
  #| })

///|
extern "js" fn ffi_mcp_client_options_make(
  name : String,
  version : String,
  skills : Bool,
) -> @ffi.Js =
  #| (name, version, skills) => ({
  #|   name,
  #|   version,
  #|   extensions: { skills },
  #| })

///|
extern "js" fn ffi_mcp_test_options_make(
  protocols : FixedArray[@ffi.Js],
  extensions_skills : Bool,
) -> @ffi.Js =
  #| (protocols, skills) => ({ protocols, extensions: { skills } })

///|
extern "js" fn ffi_mcp_client_from_test_server(client : @ffi.Js) -> @ffi.Js =
  #| (client) => client.server

///|
#module("effect/http/HttpRouter")
extern "js" fn ffi_mcp_router_to_web_handler(layer : @ffi.Js) -> @ffi.Js = "toWebHandler"

///|
#module("effect/http/HttpClient")
extern "js" fn ffi_mcp_hc_make(exec : (@ffi.Js) -> @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/http/HttpClientRequest")
extern "js" fn ffi_mcp_hreq_to_web(req : @ffi.Js) -> @ffi.Js = "toWeb"

///|
#module("effect/http/HttpClientResponse")
extern "js" fn ffi_mcp_hres_from_web(req : @ffi.Js, web : @ffi.Js) -> @ffi.Js = "fromWeb"

///|
extern "js" fn ffi_mcp_web_roundtrip_client(
  make_client : ((@ffi.Js) -> @ffi.Js) -> @ffi.Js,
  to_web : (@ffi.Js) -> @ffi.Js,
  from_web : (@ffi.Js, @ffi.Js) -> @ffi.Js,
  flat_map : (@ffi.Js, (@ffi.Js) -> @ffi.Js) -> @ffi.Js,
  map_eff : (@ffi.Js, (@ffi.Js) -> @ffi.Js) -> @ffi.Js,
  promise_eff : (() -> @ffi.Js) -> @ffi.Js,
  web_handler_obj : @ffi.Js,
) -> @ffi.Js =
  #| (makeClient, toWeb, fromWeb, flatMap, mapEff, promiseEff, webObj) =>
  #|   makeClient((req) =>
  #|     flatMap(toWeb(req), (webReq) =>
  #|       mapEff(promiseEff(() => webObj.handler(webReq)), (webRes) => fromWeb(req, webRes))
  #|     )
  #|   )

///|
extern "js" fn ffi_mcp_dispose_web_handler(
  promise_eff : (() -> @ffi.Js) -> @ffi.Js,
  web_obj : @ffi.Js,
) -> @ffi.Js =
  #| (promiseEff, webObj) => promiseEff(() => webObj.dispose())

///|
#module("effect/Effect")
extern "js" fn ffi_mcp_provide_context(eff : @ffi.Js, ctx : @ffi.Js) -> @ffi.Js = "provideContext"

///|
#module("effect/Context")
extern "js" fn ffi_mcp_context_make_unsafe(entries : @ffi.Js) -> @ffi.Js = "makeUnsafe"

///|
extern "js" fn ffi_mcp_singleton_map(
  service_id : String,
  svc : @ffi.Js,
) -> @ffi.Js =
  #| (serviceId, svc) => new Map([[serviceId, svc]])

///|
fn ffi_mcp_effect_provide_one_js(
  eff : @ffi.Js,
  service_id : String,
  svc : @ffi.Js,
) -> @ffi.Js {
  ffi_mcp_provide_context(
    eff,
    ffi_mcp_context_make_unsafe(ffi_mcp_singleton_map(service_id, svc)),
  )
}
