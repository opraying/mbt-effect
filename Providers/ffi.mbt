// ---- Redacted & Stdio & Otlp ----------------------------------------------------

///|
#module("effect/Redacted")
extern "js" fn ffi_redacted_make(value : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/Redacted")
extern "js" fn ffi_redacted_value(redacted : @ffi.Js) -> @ffi.Js = "value"

///|
#module("effect/Stdio")
extern "js" fn ffi_stdio_layer_test(impl_ : @ffi.Js) -> @ffi.Js = "layerTest"

///|
#module("effect/observability/Otlp")
extern "js" fn ffi_otlp_layer_json(options : @ffi.Js) -> @ffi.Js = "layerJson"

///|
extern "js" fn ffi_stdio_test_opts(
  args : FixedArray[String],
  succeed : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js =
  #| (args, succeed) => ({ args: succeed(args) })

///|
extern "js" fn ffi_otlp_opts(
  base_url : String,
  service_name : String?,
  service_version : String?,
  header_pairs : FixedArray[@ffi.Js],
  has_headers : Bool,
) -> @ffi.Js =
  #| (baseUrl, serviceName, serviceVersion, headerPairs, hasHeaders) => {
  #|   const opts = { baseUrl };
  #|   if (serviceName !== undefined || serviceVersion !== undefined) {
  #|     opts.resource = {};
  #|     if (serviceName !== undefined) opts.resource.serviceName = serviceName;
  #|     if (serviceVersion !== undefined) opts.resource.serviceVersion = serviceVersion;
  #|   }
  #|   if (hasHeaders) opts.headers = Object.fromEntries(headerPairs);
  #|   return opts;
  #| }

// ---- Dynamic @effect/* Layer Loaders --------------------------------------------
// Loaded via literal `import(...)` inside `Layer::unsafe_from_promise` so that:
//   1. `opraying/effect` itself requires only `"effect"` in `package.json`;
//   2. Hermes / Web bundles never pull in Node/Bun/SQLite modules;
//   3. Bundlers in Node/Bun apps (like Holt) resolve only the adapters called.

///|
extern "js" fn ffi_import_node_services() -> @ffi.Js =
  #| () => import("@effect/platform-node/NodeServices").then((m) => m.layer)

///|
extern "js" fn ffi_import_node_fs() -> @ffi.Js =
  #| () => import("@effect/platform-node/NodeFileSystem").then((m) => m.layer)

///|
extern "js" fn ffi_import_node_path() -> @ffi.Js =
  #| () => import("@effect/platform-node/NodePath").then((m) => m.layer)

///|
extern "js" fn ffi_import_node_spawner() -> @ffi.Js =
  #| () => import("@effect/platform-node/NodeChildProcessSpawner").then((m) => m.layer)

///|
extern "js" fn ffi_import_node_http() -> @ffi.Js =
  #| () => import("@effect/platform-node/NodeHttpClient").then((m) => m.layerFetch)

///|
extern "js" fn ffi_import_bun_services() -> @ffi.Js =
  #| () => import("@effect/platform-bun/BunServices").then((m) => m.layer)

///|
extern "js" fn ffi_import_bun_fs() -> @ffi.Js =
  #| () => import("@effect/platform-bun/BunFileSystem").then((m) => m.layer)

///|
extern "js" fn ffi_import_bun_http() -> @ffi.Js =
  #| () => import("@effect/platform-bun/BunHttpClient").then((m) => m.layer)

///|
extern "js" fn ffi_import_sqlite_bun(
  filename : String,
  create : Bool,
  read_only : Bool,
) -> () -> @ffi.Js =
  #| (filename, create, readonly) => () => import("@effect/sql-sqlite-bun/SqliteClient").then((m) => m.layer({ filename, create, readonly }))

///|
extern "js" fn ffi_import_sqlite_node(
  filename : String,
  read_only : Bool,
) -> () -> @ffi.Js =
  #| (filename, readonly) => () => import("@effect/sql-sqlite-node/SqliteClient").then((m) => m.layer({ filename, readonly }))

///|
extern "js" fn ffi_import_openai(
  layer_provide : (@ffi.Js, @ffi.Js) -> @ffi.Js,
  model : String,
  api_key : @ffi.Js,
  api_url : String?,
  org_id : @ffi.Js,
) -> () -> @ffi.Js =
  #| (provide, model, apiKey, apiUrl, organizationId) => () =>
  #|   Promise.all([import("@effect/ai-openai/OpenAiClient"), import("@effect/ai-openai/OpenAiLanguageModel")]).then(([C, M]) => {
  #|     const opts = {};
  #|     if (apiKey !== undefined) opts.apiKey = apiKey;
  #|     if (apiUrl !== undefined) opts.apiUrl = apiUrl;
  #|     if (organizationId !== undefined) opts.organizationId = organizationId;
  #|     return provide(M.layer({ model }), C.layer(opts));
  #|   })

///|
extern "js" fn ffi_import_openai_compat(
  layer_provide : (@ffi.Js, @ffi.Js) -> @ffi.Js,
  model : String,
  api_url : String,
  api_key : @ffi.Js,
) -> () -> @ffi.Js =
  #| (provide, model, apiUrl, apiKey) => () =>
  #|   Promise.all([import("@effect/ai-openai-compat/OpenAiClient"), import("@effect/ai-openai-compat/OpenAiLanguageModel")]).then(([C, M]) => {
  #|     const opts = { apiUrl };
  #|     if (apiKey !== undefined) opts.apiKey = apiKey;
  #|     return provide(M.layer({ model }), C.layer(opts));
  #|   })

///|
extern "js" fn ffi_import_anthropic(
  layer_provide : (@ffi.Js, @ffi.Js) -> @ffi.Js,
  model : String,
  api_key : @ffi.Js,
  api_url : String?,
) -> () -> @ffi.Js =
  #| (provide, model, apiKey, apiUrl) => () =>
  #|   Promise.all([import("@effect/ai-anthropic/AnthropicClient"), import("@effect/ai-anthropic/AnthropicLanguageModel")]).then(([C, M]) => {
  #|     const opts = {};
  #|     if (apiKey !== undefined) opts.apiKey = apiKey;
  #|     if (apiUrl !== undefined) opts.apiUrl = apiUrl;
  #|     return provide(M.layer({ model }), C.layer(opts));
  #|   })
