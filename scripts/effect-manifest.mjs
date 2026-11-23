// Single source of truth mapping Effect v4 (`effect@4.1.5` + all 24 `@effect/*@4.1.5`
// packages) modules & services into the 59 MoonBit packages of `opraying/effect`.

// 1. All 24 official @effect/* packages -> MoonBit subpackages
export const AT_EFFECT_PACKAGES = {
  "@effect/platform-node": { pkg: "PlatformNode", sharedDeps: ["@effect/platform-node-shared"] },
  "@effect/platform-bun": { pkg: "PlatformBun", sharedDeps: ["@effect/platform-node-shared"] },
  "@effect/platform-browser": { pkg: "PlatformBrowser" },
  "@effect/opentelemetry": { pkg: "OpenTelemetry" },
  "@effect/sql-pg": { pkg: "SqlPg" },
  "@effect/sql-mysql2": { pkg: "SqlMysql2" },
  "@effect/sql-mssql": { pkg: "SqlMssql" },
  "@effect/sql-clickhouse": { pkg: "SqlClickhouse" },
  "@effect/sql-libsql": { pkg: "SqlLibsql" },
  "@effect/sql-d1": { pkg: "SqlD1" },
  "@effect/sql-sqlite-node": { pkg: "SqlSqliteNode" },
  "@effect/sql-sqlite-bun": { pkg: "SqlSqliteBun" },
  "@effect/sql-sqlite-wasm": { pkg: "SqlSqliteWasm" },
  "@effect/sql-sqlite-do": { pkg: "SqlSqliteDo" },
  "@effect/sql-sqlite-react-native": { pkg: "SqlSqliteRn" },
  "@effect/ai-openai": { pkg: "AiOpenai" },
  "@effect/ai-openai-compat": { pkg: "AiOpenaiCompat" },
  "@effect/ai-anthropic": { pkg: "AiAnthropic" },
  "@effect/ai-openrouter": { pkg: "AiOpenrouter" },
  "@effect/ai-amazon-bedrock": { pkg: "AiBedrock" },
  "@effect/vitest": { pkg: "Vitest" },
  "@effect/atom-react": { pkg: "AtomReact" },
  "@effect/atom-solid": { pkg: "AtomSolid" },
  "@effect/atom-vue": { pkg: "AtomVue" },
}

// Transitive shared package under node_modules/@effect whose modules are re-exported by Bun/Node
export const EXTRA_AT_EFFECT_SCOPES = {
  "@effect/platform-node-shared": { pkg: "PlatformNode" },
}

// 2. Previously deferred / uncategorized effect/* modules -> target MoonBit package
export const EXPANDED_EFFECT_MODULES = {
  // New domains (26 / 26 effect subpath domains covered)
  "effect/chat/*": "Chat",
  "effect/net/*": "Net",
  "effect/workers/*": "Workers",

  // Newly expanded in existing 32 packages
  "effect/ExecutionPlan": "Effect",
  "effect/FiberHandle": "Effect",
  "effect/LayerMap": "Effect",
  "effect/LayerRef": "Effect",
  "effect/RcMap": "Effect",
  "effect/RcRef": "Effect",
  "effect/Request": "Effect",
  "effect/RequestResolver": "Effect",
  "effect/Resource": "Effect",
  "effect/ScopedRef": "Effect",

  "effect/PartitionedSemaphore": "State",
  "effect/ScopedCache": "State",
  "effect/TxChunk": "State",
  "effect/TxDeferred": "State",
  "effect/TxHashMap": "State",
  "effect/TxHashSet": "State",
  "effect/TxPriorityQueue": "State",
  "effect/TxPubSub": "State",
  "effect/TxQueue": "State",
  "effect/TxReentrantLock": "State",
  "effect/TxSemaphore": "State",
  "effect/TxSubscriptionRef": "State",

  "effect/Channel": "Stream",
  "effect/Pull": "Stream",
  "effect/Take": "Stream",

  "effect/reactivity/AtomHttpApi": "Atom",
  "effect/reactivity/AtomRpc": "Atom",
  "effect/reactivity/Hydration": "Atom",

  "effect/process/CommandLine": "Process",
  "effect/persistence/PersistedCache": "Persistence",
  "effect/persistence/PersistedQueue": "Persistence",
  "effect/persistence/Redis": "Persistence",
  "effect/persistence/UserDirectories": "Persistence",

  "effect/http/Cookies": "Http",
  "effect/http/Etag": "Http",
  "effect/http/FindMyWay": "Http",
  "effect/http/HttpBody": "Http",
  "effect/http/HttpEffect": "Http",
  "effect/http/HttpIncomingMessage": "Http",
  "effect/http/HttpMethod": "Http",
  "effect/http/HttpMiddleware": "Http",
  "effect/http/HttpPlatform": "Http",
  "effect/http/HttpServerError": "Http",
  "effect/http/HttpServerRequest": "Http",
  "effect/http/HttpServerRespondable": "Http",
  "effect/http/HttpServerResponse": "Http",
  "effect/http/HttpStaticServer": "Http",
  "effect/http/HttpStatus": "Http",
  "effect/http/HttpTraceContext": "Http",
  "effect/http/Mime": "Http",
  "effect/http/Multipart": "Http",
  "effect/http/MultipartParser": "Http",
  "effect/http/ProblemDetails": "Http",
  "effect/http/Template": "Http",
  "effect/http/Url": "Http",

  "effect/http-api/HttpApiMiddleware": "HttpApi",
  "effect/http-api/HttpApiScalar": "HttpApi",
  "effect/http-api/HttpApiSchema": "HttpApi",
  "effect/http-api/HttpApiSecurity": "HttpApi",
  "effect/http-api/HttpApiSwagger": "HttpApi",
  "effect/http-api/HttpApiTest": "HttpApi",

  "effect/rpc/OpenRpc": "Rpc",
  "effect/rpc/RpcMiddleware": "Rpc",
  "effect/rpc/RpcServer": "Rpc",
  "effect/rpc/RpcWorker": "Rpc",

  "effect/sql/MigratorFileSystem": "Sql",
  "effect/sql/SqlConnection": "Sql",
  "effect/sql/SqlModel": "Sql",
  "effect/sql/SqlResolver": "Sql",
  "effect/sql/SqlStream": "Sql",

  "effect/ai/AgUi": "Ai",
  "effect/ai/AgUiSchema": "Ai",
  "effect/ai/AgUiServer": "Ai",
  "effect/ai/IdGenerator": "Ai",
  "effect/ai/Model": "Ai",
  "effect/ai/Telemetry": "Ai",
  "effect/ai/Tokenizer": "Ai",
  "effect/ai/WorkloadIdentity": "Ai",

  "effect/cli/Completions": "Cli",
  "effect/cli/GlobalFlag": "Cli",
  "effect/cli/Prompt": "Cli",

  "effect/workflow/DurableQueue": "Workflow",
  "effect/workflow/WorkflowProxy": "Workflow",
  "effect/workflow/WorkflowProxyServer": "Workflow",

  "effect/eventlog/EventLogRemote": "EventLog",
  "effect/eventlog/EventLogServer": "EventLog",
  "effect/eventlog/EventLogServerEncrypted": "EventLog",
  "effect/eventlog/EventLogServerUnencrypted": "EventLog",
  "effect/eventlog/EventLogSessionAuth": "EventLog",
  "effect/eventlog/SqlEventJournal": "EventLog",
  "effect/eventlog/SqlEventLogServerEncrypted": "EventLog",
  "effect/eventlog/SqlEventLogServerUnencrypted": "EventLog",

  "effect/cluster/*": "Cluster",

  "effect/encoding/JsonArray": "Encoding",
  "effect/encoding/SchemaBinary": "Encoding",
  "effect/encoding/Tar": "Encoding",
  "effect/encoding/Xml": "Encoding",
  "effect/encoding/Zip": "Encoding",

  "effect/crypto/Kdf": "Crypto",
  "effect/crypto/KeyAgreement": "Crypto",
  "effect/crypto/KeyWrap": "Crypto",
  "effect/crypto/Password": "Crypto",
  "effect/crypto/WebCrypto": "Crypto",
  "effect/jose/Jwe": "Crypto",
  "effect/jose/Jwks": "Crypto",
  "effect/jose/Jws": "Crypto",

  "effect/socket/DatagramSocket": "Socket",
  "effect/socket/SocketServer": "Socket",

  "effect/graphql/GraphQLMiddleware": "GraphQL",

  "effect/observability/OtlpExporter": "Observe",
  "effect/observability/OtlpLogger": "Observe",
  "effect/observability/OtlpMetrics": "Observe",
  "effect/observability/OtlpProxy": "Observe",
  "effect/observability/OtlpResource": "Observe",
  "effect/observability/OtlpSerialization": "Observe",
  "effect/observability/OtlpTracer": "Observe",

  "effect/schema/Model": "Schema",
  "effect/schema/VariantSchema": "Schema",

  "effect/devtools/DevToolsClient": "Testing",
  "effect/devtools/DevToolsSchema": "Testing",
  "effect/devtools/DevToolsServer": "Testing",
}

// 3. Cross-package Effect Context.Service capabilities known to `opraying/effect`
export const KNOWN_MBT_SERVICES = {
  Scope: { pkg: "Effect", type: "@Effect.Scope", trait: "@Effect.HasScope", cap: "scope_cap" },
  FileSystem: { pkg: "FileSystem", type: "@FileSystem.FileSystem", trait: "@FileSystem.HasFileSystem", cap: "file_system_cap" },
  Path: { pkg: "Path", type: "@Path.Path", trait: "@Path.HasPath", cap: "path_cap" },
  ChildProcessSpawner: { pkg: "Process", type: "@Process.ChildProcessSpawner", trait: "@Process.HasChildProcessSpawner", cap: "child_process_spawner_cap" },
  AtomRegistry: { pkg: "Atom", type: "@Atom.Registry", trait: "@Atom.HasRegistry", cap: "registry_cap" },
  KeyValueStore: { pkg: "Persistence", type: "@Persistence.KeyValueStore", trait: "@Persistence.HasKeyValueStore", cap: "key_value_store_cap" },
  CircuitBreaker: { pkg: "Persistence", type: "@Persistence.CircuitBreaker", trait: "@Persistence.HasCircuitBreaker", cap: "circuit_breaker_cap" },
  RateLimiter: { pkg: "Persistence", type: "@Persistence.RateLimiter", trait: "@Persistence.HasRateLimiter", cap: "rate_limiter_cap" },
  HttpClient: { pkg: "Http", type: "@Http.HttpClient", trait: "@Http.HasHttpClient", cap: "http_client_cap" },
  SqlClient: { pkg: "Sql", type: "@Sql.SqlClient", trait: "@Sql.HasSqlClient", cap: "sql_client_cap" },
  LanguageModel: { pkg: "Ai", type: "@Ai.LanguageModel", trait: "@Ai.HasLanguageModel", cap: "language_model_cap" },
  EmbeddingModel: { pkg: "Ai", type: "@Ai.EmbeddingModel", trait: "@Ai.HasEmbeddingModel", cap: "embedding_model_cap" },
  ToolHandlers: { pkg: "Ai", type: "@Ai.ToolHandlers", trait: "@Ai.HasToolHandlers", cap: "tool_handlers_cap" },
  Stdio: { pkg: "Providers", type: "@Providers.Stdio", trait: "@Providers.HasStdio", cap: "stdio_cap" },
  Terminal: { pkg: "Providers", type: "@Providers.Terminal", trait: "@Providers.HasTerminal", cap: "terminal_cap" },
  WorkflowEngine: { pkg: "Workflow", type: "@Workflow.WorkflowEngine", trait: "@Workflow.HasWorkflowEngine", cap: "workflow_engine_cap" },
  EventLog: { pkg: "EventLog", type: "@EventLog.EventLog", trait: "@EventLog.HasEventLog", cap: "event_log_cap" },
  EventJournal: { pkg: "EventLog", type: "@EventLog.EventJournal", trait: "@EventLog.HasEventJournal", cap: "event_journal_cap" },
  Sharding: { pkg: "Cluster", type: "@Cluster.Sharding", trait: "@Cluster.HasSharding", cap: "sharding_cap" },
  McpServer: { pkg: "Mcp", type: "@Mcp.McpServer", trait: "@Mcp.HasMcpServer", cap: "mcp_server_cap" },
  Digest: { pkg: "Crypto", type: "@Crypto.Digest", trait: "@Crypto.HasDigest", cap: "digest_cap" },
  Mac: { pkg: "Crypto", type: "@Crypto.Mac", trait: "@Crypto.HasMac", cap: "mac_cap" },
  Aead: { pkg: "Crypto", type: "@Crypto.Aead", trait: "@Crypto.HasAead", cap: "aead_cap" },
  Signature: { pkg: "Crypto", type: "@Crypto.Signature", trait: "@Crypto.HasSignature", cap: "signature_cap" },
  SecureRandom: { pkg: "Crypto", type: "@Crypto.SecureRandom", trait: "@Crypto.HasSecureRandom", cap: "secure_random_cap" },
  Socket: { pkg: "Socket", type: "@Socket.Socket", trait: "@Socket.HasSocket", cap: "socket_cap" },
  WebSocketConstructor: { pkg: "Socket", type: "@Socket.WebSocketConstructor", trait: "@Socket.HasWebSocketConstructor", cap: "web_socket_constructor_cap" },
  GraphQLClient: { pkg: "GraphQL", type: "@GraphQL.GraphQLClient", trait: "@GraphQL.HasGraphQLClient", cap: "graphql_client_cap" },
  GraphQLProtocol: { pkg: "GraphQL", type: "@GraphQL.GraphQLProtocol", trait: "@GraphQL.HasGraphQLProtocol", cap: "graphql_protocol_cap" },
}

// Service aliases returned by driver packages (`PgClient | SqlClient` -> provides `SqlClient`)
export const DRIVER_PROVIDED_SERVICES = {
  PgClient: "SqlClient",
  MysqlClient: "SqlClient",
  MssqlClient: "SqlClient",
  ClickhouseClient: "SqlClient",
  LibsqlClient: "SqlClient",
  D1Client: "SqlClient",
  SqliteClient: "SqlClient",
}

// 4. All 59 MoonBit package names (used by check-inference, api-snapshot, check-parity)
export const ALL_MBT_PACKAGES = [
  // Core 32
  "Effect",
  "Schema",
  "Schedule",
  "State",
  "Stream",
  "Atom",
  "Config",
  "Observe",
  "FileSystem",
  "Path",
  "Process",
  "Persistence",
  "Http",
  "Rpc",
  "HttpApi",
  "Sql",
  "Ai",
  "Mcp",
  "Cli",
  "Workflow",
  "EventLog",
  "Cluster",
  "Encoding",
  "Crypto",
  "Socket",
  "GraphQL",
  "Protobuf",
  "Data",
  "Testing",
  "Providers",
  "Async",
  "Interop",
  // 3 new effect/* subpath domains
  "Chat",
  "Net",
  "Workers",
  // 24 @effect/* packages
  "PlatformNode",
  "PlatformBun",
  "PlatformBrowser",
  "OpenTelemetry",
  "SqlPg",
  "SqlMysql2",
  "SqlMssql",
  "SqlClickhouse",
  "SqlLibsql",
  "SqlD1",
  "SqlSqliteNode",
  "SqlSqliteBun",
  "SqlSqliteWasm",
  "SqlSqliteDo",
  "SqlSqliteRn",
  "AiOpenai",
  "AiOpenaiCompat",
  "AiAnthropic",
  "AiOpenrouter",
  "AiBedrock",
  "Vitest",
  "AtomReact",
  "AtomSolid",
  "AtomVue",
]

export function resolveExpandedEffectPkg(spec) {
  if (Object.hasOwn(EXPANDED_EFFECT_MODULES, spec)) return EXPANDED_EFFECT_MODULES[spec]
  for (const [pat, pkg] of Object.entries(EXPANDED_EFFECT_MODULES)) {
    if (pat.endsWith("/*") && spec.startsWith(pat.slice(0, -1))) return pkg
  }
  return undefined
}
