#!/usr/bin/env node
// Automated TypeScript (effect@4.x) <-> MoonBit (opraying/effect) API surface
// & module parity analyzer.
//
// Usage:
//   node scripts/check-parity.mjs                       # summary across all effect/* modules & MBT packages
//   node scripts/check-parity.mjs <filter>              # drill down into matching module(s) or MBT package (e.g. effect/Effect, Stream, Sql)
//   node scripts/check-parity.mjs --markdown <file.md>  # write full Markdown parity report
//   node scripts/check-parity.mjs --json                # machine-readable JSON output
//   node scripts/check-parity.mjs --check               # CI gate: 0 unclassified modules + coverage ratchet
import { spawnSync } from "node:child_process"
import { existsSync, mkdtempSync, readdirSync, readFileSync, rmSync, statSync, writeFileSync } from "node:fs"
import { tmpdir } from "node:os"
import { join, resolve } from "node:path"
import { pathToFileURL } from "node:url"
import * as ast from "typescript/unstable/ast"
import { API } from "typescript/unstable/sync"

const argv = process.argv.slice(2)
const checkMode = argv.includes("--check")
const jsonMode = argv.includes("--json")
const mdIdx = argv.indexOf("--markdown")
const mdOut = mdIdx >= 0 ? argv[mdIdx + 1] : undefined
const filters = argv.filter((a, i) => !a.startsWith("--") && (mdIdx < 0 || i !== mdIdx + 1))

const snake = (s) =>
  s
    .replace(/([A-Z]+)([A-Z][a-z])/g, "$1_$2")
    .replace(/([a-z0-9])([A-Z])/g, "$1_$2")
    .toLowerCase()

// ---- 1. Complete classification of Effect 4.x public modules ------------------

// Modules bound by opraying/effect packages: specifier -> { pkg: PrimaryPkg, extraPkgs?: [...], interfaces?: [...] }
const BOUND_MODULES = {
  // Core Effect, Layer, Scope, Fiber, Exit, Cause, Context, Runtime, Duration
  "effect/Effect": { pkg: "Effect", extraPkgs: ["Async", "Observe", "Schedule"] },
  "effect/Layer": { pkg: "Effect" },
  "effect/Scope": { pkg: "Effect" },
  "effect/Fiber": { pkg: "Effect" },
  "effect/Exit": { pkg: "Effect" },
  "effect/Cause": { pkg: "Effect" },
  "effect/Context": { pkg: "Effect" },
  "effect/ManagedRuntime": { pkg: "Effect", extraPkgs: ["Async"] },
  "effect/Runtime": { pkg: "Effect" },
  "effect/Duration": { pkg: "Effect", extraPkgs: ["Schedule"] },

  // Schema
  "effect/Schema": { pkg: "Schema" },

  // Schedule
  "effect/Schedule": { pkg: "Schedule" },

  // Stream & Sink
  "effect/Stream": { pkg: "Stream" },
  "effect/Sink": { pkg: "Stream" },

  // State & Concurrency
  "effect/Ref": { pkg: "State" },
  "effect/Deferred": { pkg: "State" },
  "effect/Queue": { pkg: "State" },
  "effect/SubscriptionRef": { pkg: "State", extraPkgs: ["Stream"] },
  "effect/SynchronizedRef": { pkg: "State" },
  "effect/PubSub": { pkg: "State", extraPkgs: ["Stream"] },
  "effect/Latch": { pkg: "State" },
  "effect/Semaphore": { pkg: "State" },
  "effect/Cache": { pkg: "State" },
  "effect/Pool": { pkg: "State" },
  "effect/FiberSet": { pkg: "State" },
  "effect/FiberMap": { pkg: "State" },
  "effect/TxRef": { pkg: "State" },

  // Reactivity / Atom
  "effect/reactivity/Atom": { pkg: "Atom", extraPkgs: ["Persistence"] },
  "effect/reactivity/AtomRef": { pkg: "Atom" },
  "effect/reactivity/AtomRegistry": { pkg: "Atom", interfaces: ["AtomRegistry"] },
  "effect/reactivity/Reactivity": { pkg: "Sql", extraPkgs: ["EventLog"] },

  // Config & Observability
  "effect/Config": { pkg: "Config" },
  "effect/ConfigProvider": { pkg: "Config" },
  "effect/Clock": { pkg: "Observe", extraPkgs: ["Data"] },
  "effect/Logger": { pkg: "Observe" },
  "effect/LogLevel": { pkg: "Observe" },
  "effect/Tracer": { pkg: "Observe" },
  "effect/Metric": { pkg: "Observe" },
  "effect/observability/PrometheusMetrics": { pkg: "Observe" },
  "effect/observability/Otlp": { pkg: "Providers" },
  "effect/testing/TestClock": { pkg: "Observe" },

  // FileSystem, Path, Process, Persistence
  "effect/FileSystem": { pkg: "FileSystem", interfaces: ["FileSystem"] },
  "effect/PlatformError": { pkg: "FileSystem" },
  "effect/ByteSize": { pkg: "FileSystem" },
  "effect/Path": { pkg: "Path", interfaces: ["Path"] },
  "effect/process/ChildProcess": { pkg: "Process" },
  "effect/process/ChildProcessSpawner": { pkg: "Process", interfaces: ["ChildProcessSpawner"] },
  "effect/persistence/KeyValueStore": { pkg: "Persistence", interfaces: ["KeyValueStore"] },
  "effect/persistence/CircuitBreaker": { pkg: "Persistence" },
  "effect/persistence/RateLimiter": { pkg: "Persistence" },

  // HTTP, RPC, HttpApi
  "effect/http/HttpClient": { pkg: "Http", interfaces: ["HttpClient"] },
  "effect/http/HttpClientRequest": { pkg: "Http" },
  "effect/http/HttpClientResponse": { pkg: "Http", interfaces: ["HttpClientResponse"] },
  "effect/http/HttpClientError": { pkg: "Http" },
  "effect/http/Headers": { pkg: "Http" },
  "effect/http/UrlParams": { pkg: "Http" },
  "effect/http/FetchHttpClient": { pkg: "Http" },
  "effect/http/HttpRouter": { pkg: "HttpApi" },
  "effect/http/HttpServer": { pkg: "HttpApi" },
  "effect/http-api/HttpApi": { pkg: "HttpApi" },
  "effect/http-api/HttpApiGroup": { pkg: "HttpApi" },
  "effect/http-api/HttpApiEndpoint": { pkg: "HttpApi" },
  "effect/http-api/HttpApiBuilder": { pkg: "HttpApi" },
  "effect/http-api/HttpApiClient": { pkg: "HttpApi" },
  "effect/http-api/OpenApi": { pkg: "HttpApi" },
  "effect/rpc/Rpc": { pkg: "Rpc" },
  "effect/rpc/RpcGroup": { pkg: "Rpc" },
  "effect/rpc/RpcClient": { pkg: "Rpc" },
  "effect/rpc/RpcSchema": { pkg: "Rpc" },
  "effect/rpc/RpcSerialization": { pkg: "Rpc" },
  "effect/rpc/RpcTest": { pkg: "Rpc" },

  // SQL
  "effect/sql/SqlClient": { pkg: "Sql", interfaces: ["SqlClient"] },
  "effect/sql/SqlSchema": { pkg: "Sql" },
  "effect/sql/SqlError": { pkg: "Sql" },
  "effect/sql/Migrator": { pkg: "Sql" },
  "effect/sql/Statement": { pkg: "Sql" },

  // AI & MCP
  "effect/ai/LanguageModel": { pkg: "Ai", interfaces: ["Service"] },
  "effect/ai/Chat": { pkg: "Ai", interfaces: ["Service"] },
  "effect/ai/EmbeddingModel": { pkg: "Ai", interfaces: ["Service"] },
  "effect/ai/Prompt": { pkg: "Ai" },
  "effect/ai/Tool": { pkg: "Ai" },
  "effect/ai/Toolkit": { pkg: "Ai" },
  "effect/ai/McpServer": { pkg: "Mcp" },
  "effect/ai/McpClient": { pkg: "Mcp" },
  "effect/ai/McpProtocol": { pkg: "Mcp" },
  "effect/ai/McpTest": { pkg: "Mcp" },

  // CLI
  "effect/cli/Flag": { pkg: "Cli" },
  "effect/cli/Argument": { pkg: "Cli" },
  "effect/cli/Command": { pkg: "Cli" },
  "effect/cli/CliConfig": { pkg: "Cli" },

  // Workflow, EventLog, Cluster
  "effect/workflow/Workflow": { pkg: "Workflow" },
  "effect/workflow/Activity": { pkg: "Workflow" },
  "effect/workflow/DurableClock": { pkg: "Workflow" },
  "effect/workflow/DurableDeferred": { pkg: "Workflow" },
  "effect/workflow/WorkflowEngine": { pkg: "Workflow" },
  "effect/eventlog/EventGroup": { pkg: "EventLog" },
  "effect/eventlog/EventJournal": { pkg: "EventLog" },
  "effect/eventlog/EventLog": { pkg: "EventLog" },
  "effect/eventlog/EventLogEncryption": { pkg: "EventLog" },
  "effect/cluster/Entity": { pkg: "Cluster" },
  "effect/cluster/Sharding": { pkg: "Cluster" },
  "effect/cluster/ShardingConfig": { pkg: "Cluster" },
  "effect/cluster/TestRunner": { pkg: "Cluster" },

  // Encoding, Crypto, JOSE, Socket
  "effect/encoding/Base64": { pkg: "Encoding" },
  "effect/encoding/Base64Url": { pkg: "Encoding" },
  "effect/encoding/Hex": { pkg: "Encoding" },
  "effect/encoding/Toml": { pkg: "Encoding" },
  "effect/encoding/Yaml": { pkg: "Encoding" },
  "effect/encoding/Ini": { pkg: "Encoding" },
  "effect/encoding/Json5": { pkg: "Encoding" },
  "effect/encoding/Jsonc": { pkg: "Encoding" },
  "effect/encoding/Csv": { pkg: "Encoding" },
  "effect/encoding/Ndjson": { pkg: "Encoding" },
  "effect/encoding/Sse": { pkg: "Encoding" },
  "effect/crypto/Digest": { pkg: "Crypto" },
  "effect/crypto/Mac": { pkg: "Crypto" },
  "effect/crypto/Aead": { pkg: "Crypto" },
  "effect/crypto/Signature": { pkg: "Crypto" },
  "effect/crypto/SecureRandom": { pkg: "Crypto" },
  "effect/jose/Jwt": { pkg: "Crypto" },
  "effect/jose/Jwk": { pkg: "Crypto" },
  "effect/socket/Socket": { pkg: "Socket" },

  // GraphQL, Protobuf, Data, Testing, Providers
  "effect/graphql/GraphQL": { pkg: "GraphQL" },
  "effect/graphql/GraphQLGroup": { pkg: "GraphQL" },
  "effect/graphql/GraphQLClient": { pkg: "GraphQL" },
  "effect/graphql/GraphQLClientError": { pkg: "GraphQL" },
  "effect/graphql/GraphQLProtocol": { pkg: "GraphQL" },
  "effect/graphql/GraphQLResolver": { pkg: "GraphQL" },
  "effect/protobuf/ProtobufWriter": { pkg: "Protobuf" },
  "effect/protobuf/ProtobufReader": { pkg: "Protobuf" },
  "effect/protobuf/ProtobufDescriptor": { pkg: "Protobuf" },
  "effect/protobuf/ProtobufMessage": { pkg: "Protobuf" },
  "effect/JsonPatch": { pkg: "Data" },
  "effect/JsonPointer": { pkg: "Data" },
  "effect/Cron": { pkg: "Data", extraPkgs: ["Schedule"] },
  "effect/SemVer": { pkg: "Data" },
  "effect/SemVerRange": { pkg: "Data" },
  "effect/DateTime": { pkg: "Data" },
  "effect/Arbitrary": { pkg: "Testing" },
  "effect/Console": { pkg: "Testing" },
  "effect/testing/TestConsole": { pkg: "Testing" },
  "effect/devtools/DevTools": { pkg: "Testing" },
  "effect/Redacted": { pkg: "Providers" },
  "effect/Stdio": { pkg: "Providers" },
  "effect/Terminal": { pkg: "Providers" },
}

// Provided natively by MoonBit language syntax or moonbitlang/core standard library.
const MBT_STDLIB_MODULES = new Set([
  "effect/Array",
  "effect/BigDecimal",
  "effect/BigInt",
  "effect/Boolean",
  "effect/Bytes",
  "effect/Chunk",
  "effect/Combiner",
  "effect/Data",
  "effect/Equal",
  "effect/Equivalence",
  "effect/Filter",
  "effect/Formatter",
  "effect/Function",
  "effect/Glob",
  "effect/Graph",
  "effect/Hash",
  "effect/HashMap",
  "effect/HashRing",
  "effect/HashSet",
  "effect/Inspectable",
  "effect/Iterable",
  "effect/Match",
  "effect/MutableHashMap",
  "effect/MutableHashSet",
  "effect/MutableList",
  "effect/MutableRef",
  "effect/NonEmptyIterable",
  "effect/Number",
  "effect/Option",
  "effect/Order",
  "effect/Ordering",
  "effect/Predicate",
  "effect/Random",
  "effect/Rational",
  "effect/Record",
  "effect/Reducer",
  "effect/RegExp",
  "effect/Result",
  "effect/String",
  "effect/Struct",
  "effect/TextDiff",
  "effect/Trie",
  "effect/Tuple",
])

// TypeScript-only HKT / compiler / internal AST / protocol-wire helper modules.
const TS_PLUMBING_MODULES = new Set([
  "effect/Brand",
  "effect/Channel",
  "effect/ChannelSchema",
  "effect/Codegen",
  "effect/Differ",
  "effect/Effectable",
  "effect/ErrorReporter",
  "effect/ExecutionPlan",
  "effect/FiberHandle",
  "effect/HKT",
  "effect/JsonSchema",
  "effect/LayerMap",
  "effect/LayerRef",
  "effect/Newtype",
  "effect/Optic",
  "effect/PartitionedSemaphore",
  "effect/Pipeable",
  "effect/PrimaryKey",
  "effect/Pull",
  "effect/RcMap",
  "effect/RcRef",
  "effect/Redactable",
  "effect/References",
  "effect/Request",
  "effect/RequestResolver",
  "effect/Resource",
  "effect/Scheduler",
  "effect/SchemaAST",
  "effect/SchemaGetter",
  "effect/SchemaIssue",
  "effect/SchemaParser",
  "effect/SchemaRepresentation",
  "effect/SchemaTransformation",
  "effect/ScopedCache",
  "effect/ScopedRef",
  "effect/StandardSchema",
  "effect/Symbol",
  "effect/Take",
  "effect/TxChunk",
  "effect/TxDeferred",
  "effect/TxHashMap",
  "effect/TxHashSet",
  "effect/TxPriorityQueue",
  "effect/TxPubSub",
  "effect/TxQueue",
  "effect/TxReentrantLock",
  "effect/TxSemaphore",
  "effect/TxSubscriptionRef",
  "effect/Types",
  "effect/UndefinedOr",
  "effect/Unify",
  "effect/Utils",
  "effect/Version",
  "effect/ai/AiError",
  "effect/ai/AnthropicStructuredOutput",
  "effect/ai/Decision",
  "effect/ai/DecisionModel",
  "effect/ai/IdGenerator",
  "effect/ai/McpClientError",
  "effect/ai/McpSchema",
  "effect/ai/Model",
  "effect/ai/OpenAiStructuredOutput",
  "effect/ai/Response",
  "effect/ai/ResponseIdTracker",
  "effect/ai/Telemetry",
  "effect/ai/Tokenizer",
  "effect/ai/WorkloadIdentity",
  "effect/cli/CliError",
  "effect/cli/CliOutput",
  "effect/cli/CommandSpec",
  "effect/cli/Completions",
  "effect/cli/GlobalFlag",
  "effect/cli/HelpDoc",
  "effect/cli/Param",
  "effect/cli/Primitive",
  "effect/cli/Prompt",
  "effect/cli/TerminalCapabilities",
  "effect/crypto/Cipher",
  "effect/crypto/CryptoError",
  "effect/crypto/KeyFormat",
  "effect/devtools/DevToolsClient",
  "effect/devtools/DevToolsSchema",
  "effect/devtools/DevToolsServer",
  "effect/encoding/EncodingError",
  "effect/eventlog/Event",
  "effect/eventlog/EventLogMessage",
  "effect/eventlog/EventRow",
  "effect/graphql/GraphQLMiddleware",
  "effect/http/FindMyWay",
  "effect/http/HttpBody",
  "effect/http/HttpEffect",
  "effect/http/HttpIncomingMessage",
  "effect/http/HttpMethod",
  "effect/http/HttpPlatform",
  "effect/http/HttpServerRespondable",
  "effect/http/HttpStatus",
  "effect/http/HttpTraceContext",
  "effect/http/Mime",
  "effect/http/MultipartParser",
  "effect/http/ProblemDetails",
  "effect/http/Template",
  "effect/http/Url",
  "effect/http-api/HttpApiError",
  "effect/http-api/HttpApiMiddleware",
  "effect/http-api/HttpApiScalar",
  "effect/http-api/HttpApiSchema",
  "effect/http-api/HttpApiSecurity",
  "effect/http-api/HttpApiSwagger",
  "effect/http-api/HttpApiTest",
  "effect/jose/JoseError",
  "effect/observability/OtlpExporter",
  "effect/observability/OtlpLogger",
  "effect/observability/OtlpMetrics",
  "effect/observability/OtlpProxy",
  "effect/observability/OtlpResource",
  "effect/observability/OtlpSerialization",
  "effect/observability/OtlpTracer",
  "effect/persistence/Persistable",
  "effect/persistence/Persistence",
  "effect/process/CommandLine",
  "effect/protobuf/ProtobufDescriptorProto",
  "effect/reactivity/AsyncResult",
  "effect/reactivity/Hydration",
  "effect/rpc/RpcClientError",
  "effect/rpc/RpcMessage",
  "effect/rpc/RpcMiddleware",
  "effect/rpc/Utils",
  "effect/schema/Model",
  "effect/schema/SchemaAOTCompiler",
  "effect/schema/SchemaCompiler",
  "effect/schema/SchemaJITCompiler",
  "effect/schema/VariantSchema",
  "effect/sql/SqlConnection",
  "effect/sql/SqlModel",
  "effect/sql/SqlResolver",
  "effect/sql/SqlStream",
  "effect/testing/TestSchema",
])

// Server-only / K8s / Worker / specialized host modules deferred outside portable client+app SDK scope.
const OUT_OF_SCOPE_PREFIXES = [
  "effect/ai/AgUi",
  "effect/chat/",
  "effect/cluster/",
  "effect/net/",
  "effect/workers/",
]
const OUT_OF_SCOPE_MODULES = new Set([
  "effect/crypto/Kdf",
  "effect/crypto/KeyAgreement",
  "effect/crypto/KeyWrap",
  "effect/crypto/Password",
  "effect/crypto/WebCrypto",
  "effect/encoding/JsonArray",
  "effect/encoding/SchemaBinary",
  "effect/encoding/Tar",
  "effect/encoding/Xml",
  "effect/encoding/Zip",
  "effect/eventlog/EventLogRemote",
  "effect/eventlog/EventLogServer",
  "effect/eventlog/EventLogServerEncrypted",
  "effect/eventlog/EventLogServerUnencrypted",
  "effect/eventlog/EventLogSessionAuth",
  "effect/eventlog/SqlEventJournal",
  "effect/eventlog/SqlEventLogServerEncrypted",
  "effect/eventlog/SqlEventLogServerUnencrypted",
  "effect/http/Cookies",
  "effect/http/Etag",
  "effect/http/HttpMiddleware",
  "effect/http/HttpServerError",
  "effect/http/HttpServerRequest",
  "effect/http/HttpServerResponse",
  "effect/http/HttpStaticServer",
  "effect/http/Multipart",
  "effect/jose/Jwe",
  "effect/jose/Jwks",
  "effect/jose/Jws",
  "effect/persistence/PersistedCache",
  "effect/persistence/PersistedQueue",
  "effect/persistence/Redis",
  "effect/persistence/UserDirectories",
  "effect/reactivity/AtomHttpApi",
  "effect/reactivity/AtomRpc",
  "effect/rpc/OpenRpc",
  "effect/rpc/RpcServer",
  "effect/rpc/RpcWorker",
  "effect/socket/DatagramSocket",
  "effect/socket/SocketServer",
  "effect/sql/MigratorFileSystem",
  "effect/workflow/DurableQueue",
  "effect/workflow/WorkflowProxy",
  "effect/workflow/WorkflowProxyServer",
])

const TS_PLUMBING_PREFIXES = [
  "effect/http/MultipartParser/",
  "effect/schema/",
]

function classifyModule(spec) {
  if (BOUND_MODULES[spec]) return "bound"
  if (MBT_STDLIB_MODULES.has(spec)) return "mbt_stdlib"
  if (TS_PLUMBING_MODULES.has(spec) || TS_PLUMBING_PREFIXES.some((p) => spec.startsWith(p))) return "ts_plumbing"
  if (OUT_OF_SCOPE_MODULES.has(spec) || OUT_OF_SCOPE_PREFIXES.some((p) => spec.startsWith(p))) {
    return "out_of_scope_host"
  }
  return "unclassified"
}

// Explicit semantic mappings where MoonBit uses an idiomatic name rather than 1:1 snake_case.
const SEMANTIC_EQUIV = {
  "effect/Effect": {
    try: "attempt",
    suspend: "defer_",
    catch: "catch_",
    as: "as_",
    asVoid: "as_unit / ignore",
    void: "unit",
    provide: "provide_layer / provide_one",
    provideService: "provide_service / provide_one",
    forkChild: "fork",
    timeoutOption: "timeout",
    fromNullishOr: "from_option",
    succeedNone: "succeed(None)",
    succeedSome: "succeed(Some(_))",
    tryPromise: "@Async.from_async",
    callback: "@Async.from_async",
    runPromise: "@Async.wait",
    runPromiseExit: "@Async.wait",
    annotateCurrentSpan: "@Observe.annotate_current_span",
    annotateLogs: "@Observe.annotate_logs",
    withSpan: "@Observe.with_span",
    withLogSpan: "@Observe.with_log_span",
    log: "@Observe.log",
    logDebug: "@Observe.log_debug",
    logInfo: "@Observe.log_info",
    logWarning: "@Observe.log_warn",
    logError: "@Observe.log_error",
    logFatal: "@Observe.log_fatal",
    logTrace: "@Observe.log_trace",
    retry: "retry_n / @Schedule.retry",
    repeat: "repeat_n / @Schedule.repeat",
  },
  "effect/Layer": {
    mergeAll: "merge2..merge5",
    merge: "merge2",
    unwrap: "unsafe_from_promise",
    catch: "map_error",
  },
  "effect/Schema": {
    String: "string",
    Number: "number",
    Int: "int",
    Boolean: "bool",
    Unknown: "unknown",
    Literal: "literal",
    Literals: "literals",
    Array: "array / array_of",
    NullOr: "nullable",
    Struct: "struct1..struct12 / gen-schema",
    Union: "tagged_union / gen-schema",
    Tuple: "tuple2..tuple4 / gen-schema",
    Record: "record_map / gen-schema",
    Json: "json",
    Uint8ArrayFromBase64: "bytes_base64",
    Uint8ArrayFromHex: "bytes_hex",
    is: "is_valid",
    decodeUnknownSync: "decode_sync / decode_unknown_sync",
    encodeUnknownSync: "encode_sync",
    decodeUnknownOption: "decode_option",
    decodeUnknownEffect: "decode / decode_unknown",
    encodeUnknownEffect: "encode",
    toJsonSchemaDocument: "to_json_schema",
  },
  "effect/Schedule": {
    max: "both",
    min: "either",
    while: "while_input / while_output",
  },
  "effect/Duration": {
    fromInput: "Duration::parse / ToDuration",
    fromInputUnsafe: "ToDuration for String",
    sum: "Duration::add (+)",
    isLessThan: "Duration::compare (<)",
  },
  "effect/http/HttpClient": {
    delete: "del",
  },
  "effect/http/HttpClientRequest": {
    delete: "del",
    method: "method_",
  },
}

// Members superseded by native MoonBit syntax (`|>`, `match`, `gen`, `suberror`) or TS-only type guards.
const NATIVE_MBT_MEMBERS = new Set([
  "Do", "bind", "bindTo", "let", // @Effect.gen direct style
  "pipe", // MoonBit |> operator
  "catchTag", "catchTags", "catchReason", "catchReasons", // MoonBit exhaustive match on suberror
  "match", "matchCause", // MoonBit match on Exit / Cause / Result
  "gen", // @Effect.gen
])

const SKIP_PATTERNS = [
  /TypeId$/,
  /^TypeId$/,
  /^Variance$/,
  /^Symbol$/,
  /^_/,
  /^is[A-Z]/, // TS runtime unknown predicate guards (MoonBit is statically nominal)
  /^makeProto/,
  /^ Proto$/,
  /^Context$/,
]

// ---- 2. Walk upstream Effect modules -------------------------------------------

function walkDist(dir, rel = "") {
  const out = []
  for (const name of readdirSync(dir).sort()) {
    if (name === "internal") continue
    const p = join(dir, name)
    const r = rel ? `${rel}/${name}` : name
    if (statSync(p).isDirectory()) out.push(...walkDist(p, r))
    else if (name.endsWith(".d.ts") && name !== "index.d.ts") {
      out.push("effect/" + r.replace(/\.d\.ts$/, ""))
    }
  }
  return out
}

const allModules = walkDist("node_modules/effect/dist")

// ---- 3. Scan MoonBit .mbti interfaces and FFI #module bindings -----------------

// Ensure .mbti files exist
const pkgs = readdirSync(".")
  .filter((d) => /^[A-Z]/.test(d) && statSync(d).isDirectory() && existsSync(join(d, "moon.pkg")))
  .sort()
if (pkgs.some((p) => !existsSync(join(p, "pkg.generated.mbti")))) {
  spawnSync("moon", ["info", "--target", "js"], { stdio: "inherit" })
}

// pkg -> Set of snake_case member/fn names in pkg.generated.mbti
const mbtExportsByPkg = new Map()
const mbtCountsByPkg = new Map()
for (const p of pkgs) {
  const mbti = existsSync(join(p, "pkg.generated.mbti")) ? readFileSync(join(p, "pkg.generated.mbti"), "utf8") : ""
  const names = new Set()
  let fnCount = 0
  for (const m of mbti.matchAll(/^pub (?:async )?fn(?:\[[^\]]*\])? (?:(\w+)::)?(\w+)\(/gm)) {
    fnCount++
    const method = m[2]
    names.add(method)
    if (method.endsWith("_")) names.add(method.slice(0, -1))
  }
  mbtExportsByPkg.set(p, names)
  mbtCountsByPkg.set(p, fnCount)
}

// spec -> Set of TS export names directly referenced in .mbt FFI (#module or service.<m>)
const ffiBoundBySpec = new Map()
const addFfi = (spec, name) => {
  if (!ffiBoundBySpec.has(spec)) ffiBoundBySpec.set(spec, new Set())
  ffiBoundBySpec.get(spec).add(name)
}

const mbtScanDirs = ["internal/ffi", ...pkgs]
for (const dir of mbtScanDirs) {
  if (!existsSync(dir)) continue
  for (const file of readdirSync(dir).filter((f) => f.endsWith(".mbt") && !f.endsWith("_test.mbt"))) {
    const src = readFileSync(join(dir, file), "utf8")
    for (const m of src.matchAll(/#module\("([^"]+)"\)\s*(?:pub\s+)?extern\s+"js"\s+fn\s+\w+\([\s\S]*?\)\s*->\s*[^\n=]+=\s*"([^"]+)"/g)) {
      addFfi(m[1], m[2])
    }
    // Generated service.<member>(...) calls in *.generated.mbt
    const genSpec = /^\/\/ Generated by scripts\/gen-mbt\.mjs from (\S+)/.exec(src)?.[1]
    if (genSpec) {
      for (const m of src.matchAll(/=>\s*service\.(\w+)/g)) addFfi(genSpec, m[1])
    }
  }
}

// ---- 4. Extract TS exports (runtime + .d.ts service interfaces) ----------------

const distFile = (spec, ext) => resolve("node_modules/effect/dist", spec.replace(/^effect\//, "") + ext)
const boundSpecs = Object.keys(BOUND_MODULES).sort()
const dtsPaths = boundSpecs.map((s) => distFile(s, ".d.ts")).filter((p) => existsSync(p))

const K = ast.SyntaxKind
const work = mkdtempSync(join(tmpdir(), "parity-ts-"))
const dtsMembersBySpec = new Map()
const api = new API({ cwd: work })
try {
  const tsconfig = join(work, "tsconfig.json")
  writeFileSync(tsconfig, JSON.stringify({ compilerOptions: { noEmit: true, skipLibCheck: true, types: [] }, files: dtsPaths }))
  const snapshot = api.updateSnapshot({ openProject: tsconfig })
  const program = snapshot.getProjects()[0]?.program
  for (const spec of boundSpecs) {
    const p = distFile(spec, ".d.ts")
    const sf = program?.getSourceFile(p)
    if (!sf) continue
    const wantIfaces = new Set(BOUND_MODULES[spec].interfaces ?? [])
    const ifaceMethods = new Set()
    for (const st of sf.statements) {
      if (st.kind === K.InterfaceDeclaration && (wantIfaces.has(st.name.text) || st.name.text === spec.split("/").pop())) {
        for (const m of st.members) {
          if ((m.kind === K.MethodSignature || m.kind === K.PropertySignature) && m.name?.kind === K.Identifier) {
            ifaceMethods.add(m.name.text)
          }
        }
      }
      if (st.kind === K.VariableStatement) {
        for (const decl of st.declarationList.declarations) {
          if (decl.name?.kind === K.Identifier && decl.name.text.endsWith("_base") && decl.type?.typeArguments?.[2]?.kind === K.TypeLiteral) {
            for (const m of decl.type.typeArguments[2].members) {
              if ((m.kind === K.MethodSignature || m.kind === K.PropertySignature) && m.name?.kind === K.Identifier) {
                ifaceMethods.add(m.name.text)
              }
            }
          }
        }
      }
    }
    dtsMembersBySpec.set(spec, ifaceMethods)
  }
} finally {
  api.close()
  rmSync(work, { recursive: true, force: true })
}

const moduleReports = []
for (const spec of boundSpecs) {
  const info = BOUND_MODULES[spec]
  const jsPath = distFile(spec, ".js")
  const rtKeys = existsSync(jsPath) ? Object.keys(await import(pathToFileURL(jsPath).href)) : []
  const ifaceKeys = [...(dtsMembersBySpec.get(spec) ?? [])]
  const rawAll = [...new Set([...rtKeys, ...ifaceKeys])].sort()

  const targetPkgs = [info.pkg, ...(info.extraPkgs ?? [])]
  const mbtNames = new Set()
  for (const tp of targetPkgs) {
    for (const n of mbtExportsByPkg.get(tp) ?? []) mbtNames.add(n)
  }
  const directFfi = ffiBoundBySpec.get(spec) ?? new Set()
  const semMap = SEMANTIC_EQUIV[spec] ?? {}

  const bound = []
  const nativeMbt = []
  const skipped = []
  const unbound = []

  const moduleBase = spec.split("/").pop()
  for (const name of rawAll) {
    if (name === moduleBase) {
      // Service tag / constructor namespace object itself
      bound.push({ ts: name, how: `${info.pkg}::${moduleBase}` })
      continue
    }
    if (SKIP_PATTERNS.some((re) => re.test(name))) {
      skipped.push(name)
      continue
    }
    if (semMap[name]) {
      bound.push({ ts: name, how: semMap[name] })
      continue
    }
    if (directFfi.has(name)) {
      bound.push({ ts: name, how: `ffi:${name}` })
      continue
    }
    const sn = snake(name)
    if (mbtNames.has(sn) || mbtNames.has(sn + "_")) {
      bound.push({ ts: name, how: sn })
      continue
    }
    if (NATIVE_MBT_MEMBERS.has(name)) {
      nativeMbt.push(name)
      continue
    }
    // Lowercase-checked / PascalCase class constructors when snake matches
    unbound.push(name)
  }

  const actionableTotal = bound.length + nativeMbt.length + unbound.length
  const covered = bound.length + nativeMbt.length
  moduleReports.push({
    spec,
    pkg: info.pkg,
    extraPkgs: info.extraPkgs ?? [],
    totalRaw: rawAll.length,
    actionableTotal,
    covered,
    bound,
    nativeMbt,
    skipped,
    unbound,
    pct: actionableTotal === 0 ? 100 : Math.round((covered / actionableTotal) * 1000) / 10,
  })
}

// ---- 5. Summarize module-level classification ----------------------------------

const buckets = { bound: [], mbt_stdlib: [], ts_plumbing: [], out_of_scope_host: [], unclassified: [] }
for (const m of allModules) {
  buckets[classifyModule(m)].push(m)
}

const totalBoundMembers = moduleReports.reduce((s, r) => s + r.bound.length, 0)
const totalNativeMembers = moduleReports.reduce((s, r) => s + r.nativeMbt.length, 0)
const totalUnboundMembers = moduleReports.reduce((s, r) => s + r.unbound.length, 0)
const totalActionable = totalBoundMembers + totalNativeMembers + totalUnboundMembers
const totalMbtPubFns = [...mbtCountsByPkg.values()].reduce((a, b) => a + b, 0)

// Aggregate by MoonBit package
const byPkg = new Map()
for (const p of pkgs) {
  byPkg.set(p, { pkg: p, mbtPubFns: mbtCountsByPkg.get(p) ?? 0, modules: [], bound: 0, nativeMbt: 0, unbound: 0 })
}
for (const r of moduleReports) {
  const row = byPkg.get(r.pkg)
  if (!row) continue
  row.modules.push(r.spec)
  row.bound += r.bound.length
  row.nativeMbt += r.nativeMbt.length
  row.unbound += r.unbound.length
}

// ---- 6. Output modes -----------------------------------------------------------

if (jsonMode) {
  console.log(
    JSON.stringify(
      {
        effectVersion: JSON.parse(readFileSync("node_modules/effect/package.json", "utf8")).version,
        modules: {
          total: allModules.length,
          bound: buckets.bound.length,
          mbt_stdlib: buckets.mbt_stdlib.length,
          ts_plumbing: buckets.ts_plumbing.length,
          out_of_scope_host: buckets.out_of_scope_host.length,
          unclassified: buckets.unclassified,
        },
        members: {
          mbtPubFns: totalMbtPubFns,
          bound: totalBoundMembers,
          nativeMbt: totalNativeMembers,
          unbound: totalUnboundMembers,
          actionableTotal: totalActionable,
          coveragePct: Math.round(((totalBoundMembers + totalNativeMembers) / totalActionable) * 1000) / 10,
        },
        packages: [...byPkg.values()],
        moduleReports,
      },
      null,
      2,
    ),
  )
  process.exit(0)
}

if (mdOut) {
  const ver = JSON.parse(readFileSync("node_modules/effect/package.json", "utf8")).version
  const lines = [
    `# TypeScript (\`effect@${ver}\`) ↔ MoonBit (\`opraying/effect\`) API Parity Report`,
    "",
    "Generated automatically by `./scripts/effect-build.sh parity --markdown` from `node_modules/effect/dist/**/*.d.ts` + runtime exports and `*/pkg.generated.mbti`.",
    "",
    "## 1. Upstream Module Coverage Summary",
    "",
    "| Category | Module Count | Share | Meaning |",
    "| :--- | ---: | ---: | :--- |",
    `| **Bound in \`opraying/effect\`** | **${buckets.bound.length}** | ${((buckets.bound.length / allModules.length) * 100).toFixed(1)}% | Mapped to the 32 public MoonBit packages and audited member-by-member below |`,
    `| **MoonBit Stdlib / Syntax (\`mbt_stdlib\`)** | **${buckets.mbt_stdlib.length}** | ${((buckets.mbt_stdlib.length / allModules.length) * 100).toFixed(1)}% | Idiomatic in \`moonbitlang/core\` (\`Option\`, \`Result\`, \`Array\`, \`Map\`, \`String\`, \`|> \`, \`match\`) |`,
    `| **TS Type/Compiler Plumbing (\`ts_plumbing\`)** | **${buckets.ts_plumbing.length}** | ${((buckets.ts_plumbing.length / allModules.length) * 100).toFixed(1)}% | HKT, \`Pipeable\`, \`Brand\`, internal AST/wire helpers not exposed to end users |`,
    `| **Deferred Host/Server (\`out_of_scope_host\`)** | **${buckets.out_of_scope_host.length}** | ${((buckets.out_of_scope_host.length / allModules.length) * 100).toFixed(1)}% | K8s/Redis/Worker/UI/server-only modules outside portable client+app scope |`,
    `| **Unclassified** | **${buckets.unclassified.length}** | 0.0% | Must stay **0** in CI (flags new modules when upgrading \`effect\`) |`,
    `| **Total \`effect/*\` Modules** | **${allModules.length}** | 100.0% | All non-internal modules in \`effect@${ver}\` |`,
    "",
    `- **MoonBit public functions/methods across 32 packages**: **${totalMbtPubFns}**`,
    `- **Bound + MoonBit-native members across ${buckets.bound.length} bound Effect modules**: **${totalBoundMembers + totalNativeMembers} / ${totalActionable}** (**${(((totalBoundMembers + totalNativeMembers) / totalActionable) * 100).toFixed(1)}%**)`,
    "",
    "## 2. Per-Package Summary",
    "",
    "| MoonBit Package | Public MBT Fns | Bound `effect/*` Modules | TS Members Bound (`✓`) | Native MBT (`⊕`) | Unbound Candidates (`·`) | Coverage |",
    "| :--- | ---: | ---: | ---: | ---: | ---: | ---: |",
    ...[...byPkg.values()].map((r) => {
      const tot = r.bound + r.nativeMbt + r.unbound
      const pct = tot === 0 ? "100.0%" : (((r.bound + r.nativeMbt) / tot) * 100).toFixed(1) + "%"
      return `| \`${r.pkg}\` | ${r.mbtPubFns} | ${r.modules.length} | ${r.bound} | ${r.nativeMbt} | ${r.unbound} | ${pct} |`
    }),
    "",
    "## 3. Module-by-Module Member Breakdown",
    "",
    "| Effect Module | MBT Package | Covered / Actionable | Coverage | Sample Unbound Candidates |",
    "| :--- | :--- | ---: | ---: | :--- |",
    ...moduleReports.map(
      (r) =>
        `| \`${r.spec}\` | \`${r.pkg}\` | ${r.covered} / ${r.actionableTotal} | ${r.pct.toFixed(1)}% | ${r.unbound.slice(0, 8).map((u) => `\`${u}\``).join(", ") || "—"} |`,
    ),
    "",
  ]
  writeFileSync(mdOut, lines.join("\n"))
  console.log(`parity: wrote ${mdOut} (${allModules.length} modules, ${totalMbtPubFns} MBT pub fns)`)
}

if (filters.length > 0) {
  const hits = moduleReports.filter((r) =>
    filters.some((f) => r.spec.toLowerCase().includes(f.toLowerCase()) || r.pkg.toLowerCase() === f.toLowerCase()),
  )
  if (hits.length === 0) {
    console.error(`parity: no bound module or package matched: ${filters.join(", ")}`)
    process.exit(1)
  }
  for (const r of hits) {
    console.log(`\n=== ${r.spec} -> @${r.pkg} (${r.covered}/${r.actionableTotal} covered, ${r.pct}%) ===`)
    console.log(`  Bound (${r.bound.length}): ${r.bound.map((b) => `${b.ts}->${b.how}`).join(", ") || "(none)"}`)
    if (r.nativeMbt.length) console.log(`  Native MBT (${r.nativeMbt.length}): ${r.nativeMbt.join(", ")}`)
    console.log(`  Unbound (${r.unbound.length}): ${r.unbound.join(", ") || "(none)"}`)
  }
  process.exit(0)
}

if (!mdOut) {
  console.log(`=== Effect TS <-> MoonBit Parity Summary (${allModules.length} upstream modules) ===`)
  console.log(
    `Modules: bound=${buckets.bound.length}, mbt_stdlib=${buckets.mbt_stdlib.length}, ts_plumbing=${buckets.ts_plumbing.length}, out_of_scope=${buckets.out_of_scope_host.length}, unclassified=${buckets.unclassified.length}`,
  )
  console.log(
    `Members (across ${buckets.bound.length} bound modules): bound=${totalBoundMembers}, native_mbt=${totalNativeMembers}, unbound=${totalUnboundMembers} -> ${totalBoundMembers + totalNativeMembers}/${totalActionable} (${(((totalBoundMembers + totalNativeMembers) / totalActionable) * 100).toFixed(1)}%), total MBT pub fns=${totalMbtPubFns}`,
  )
  console.log("\nPackage        MBT Fns  Mods  Bound  Native  Unbound  Coverage")
  console.log("-------------  -------  ----  -----  ------  -------  --------")
  for (const r of byPkg.values()) {
    const tot = r.bound + r.nativeMbt + r.unbound
    const pct = tot === 0 ? "100.0%" : (((r.bound + r.nativeMbt) / tot) * 100).toFixed(1) + "%"
    console.log(
      `${r.pkg.padEnd(13)}  ${String(r.mbtPubFns).padStart(7)}  ${String(r.modules.length).padStart(4)}  ${String(r.bound).padStart(5)}  ${String(r.nativeMbt).padStart(6)}  ${String(r.unbound).padStart(7)}  ${pct.padStart(8)}`,
    )
  }
}

if (buckets.unclassified.length > 0) {
  console.error(`\nparity: ${buckets.unclassified.length} unclassified Effect module(s):`)
  for (const u of buckets.unclassified) console.error(`  - ${u}`)
  if (checkMode) process.exit(1)
}

const MIN_BOUND_RATCHET = 320
if (checkMode) {
  if (totalBoundMembers < MIN_BOUND_RATCHET) {
    console.error(`parity: bound member count ${totalBoundMembers} fell below ratchet ${MIN_BOUND_RATCHET}`)
    process.exit(1)
  }
  console.log(
    `parity: ok (0 unclassified of ${allModules.length} modules, ${totalBoundMembers} bound TS members >= ${MIN_BOUND_RATCHET}, ${totalMbtPubFns} MBT pub fns)`,
  )
}
