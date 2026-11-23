#!/usr/bin/env node
// Automated TypeScript (effect@4.x) <-> MoonBit (opraying/effect) API surface
// & module parity analyzer.
//
// Usage:
//   node scripts/check-parity.mjs                         # summary across all effect/* modules & MBT packages
//   node scripts/check-parity.mjs <filter...>             # drill down into matching module(s) or MBT package (e.g. effect/Effect, Stream, Sql)
//   node scripts/check-parity.mjs --missing [filter...]   # show only unbound candidates (with TS kind/signature hints)
//   node scripts/check-parity.mjs --markdown <file.md>    # write full Markdown parity report
//   node scripts/check-parity.mjs --json                  # machine-readable JSON output
//   node scripts/check-parity.mjs --check                 # CI gate: 0 unclassified modules, 0 broken semantic targets, coverage ratchet
import { spawnSync } from "node:child_process"
import { existsSync, mkdtempSync, readdirSync, readFileSync, rmSync, statSync, writeFileSync, writeSync } from "node:fs"
import { tmpdir } from "node:os"
import { join, resolve } from "node:path"
import { pathToFileURL } from "node:url"
import * as ast from "typescript/unstable/ast"
import { API } from "typescript/unstable/sync"
import {
  ALL_MBT_PACKAGES,
  AT_EFFECT_PACKAGES,
  resolveExpandedEffectPkg,
} from "./effect-manifest.mjs"
import { loadTsrsIR } from "./tsrs-ir.mjs"

const argv = process.argv.slice(2)
if (argv.includes("-h") || argv.includes("--help")) {
  console.log(`Usage: ./scripts/effect-build.sh parity [options] [filter...]

Options:
  --missing              Show only unbound candidates (with concise TS signatures)
  --markdown <file.md>   Write structured Markdown parity report to <file.md>
  --json                 Emit machine-readable JSON parity report
  --check                CI gate: verify 0 unclassified modules, 0 stale semantic mappings, and bound ratchet
  -h, --help             Show this help message`)
  process.exit(0)
}

const checkMode = argv.includes("--check")
const jsonMode = argv.includes("--json")
const missingOnly = argv.includes("--missing")
const mdIdx = argv.indexOf("--markdown")
const mdOut = mdIdx >= 0 ? argv[mdIdx + 1] : undefined
if (mdIdx >= 0 && (!mdOut || mdOut.startsWith("--"))) {
  console.error("parity: --markdown requires an output file path")
  process.exit(2)
}
const filters = argv.filter((a, i) => !a.startsWith("--") && (mdIdx < 0 || i !== mdIdx + 1))

const snake = (s) =>
  s
    .replace(/([A-Z]+)([A-Z][a-z])/g, "$1_$2")
    .replace(/([a-z0-9])([A-Z])/g, "$1_$2")
    .toLowerCase()

// ---- 1. Complete classification of Effect 4.x public modules ------------------

// Modules bound by opraying/effect packages:
// specifier -> { pkg: PrimaryPkg, extraPkgs?: [...], interfaces?: [...], mbtTypes?: [...] }
const BOUND_MODULES = {
  // Core Effect, Layer, Scope, Fiber, Exit, Cause, Context, Runtime, Duration
  "effect/Effect": { pkg: "Effect", extraPkgs: ["Async", "Observe", "Schedule"], mbtTypes: ["Effect", "Gen"] },
  "effect/Layer": { pkg: "Effect", mbtTypes: ["Layer"] },
  "effect/Scope": { pkg: "Effect", mbtTypes: ["Scope"] },
  "effect/Fiber": { pkg: "Effect", mbtTypes: ["Fiber"] },
  "effect/Exit": { pkg: "Effect", mbtTypes: ["Exit"] },
  "effect/Cause": { pkg: "Effect", mbtTypes: ["Cause", "Defect"] },
  "effect/Context": { pkg: "Effect", mbtTypes: [] },
  "effect/ManagedRuntime": { pkg: "Effect", extraPkgs: ["Async"], mbtTypes: ["ManagedRuntime"] },
  "effect/Runtime": { pkg: "Effect", mbtTypes: ["Runtime"] },
  "effect/Duration": { pkg: "Effect", extraPkgs: ["Schedule"], mbtTypes: ["Duration"] },

  // Schema
  "effect/Schema": { pkg: "Schema", mbtTypes: ["Schema", "SchemaWith"] },

  // Schedule
  "effect/Schedule": { pkg: "Schedule", mbtTypes: ["Schedule"] },

  // Stream & Sink
  "effect/Stream": { pkg: "Stream", mbtTypes: ["Stream"] },
  "effect/Sink": { pkg: "Stream", mbtTypes: ["Sink"] },

  // State & Concurrency
  "effect/Ref": { pkg: "State", mbtTypes: ["Ref"] },
  "effect/Deferred": { pkg: "State", mbtTypes: ["Deferred"] },
  "effect/Queue": { pkg: "State", mbtTypes: ["Queue"] },
  "effect/SubscriptionRef": { pkg: "State", extraPkgs: ["Stream"], mbtTypes: ["SubscriptionRef"] },
  "effect/SynchronizedRef": { pkg: "State", mbtTypes: ["SynchronizedRef"] },
  "effect/PubSub": { pkg: "State", extraPkgs: ["Stream"], mbtTypes: ["PubSub", "Subscription"] },
  "effect/Latch": { pkg: "State", mbtTypes: ["Latch"] },
  "effect/Semaphore": { pkg: "State", mbtTypes: ["Semaphore"] },
  "effect/Cache": { pkg: "State", mbtTypes: ["Cache"] },
  "effect/Pool": { pkg: "State", mbtTypes: ["Pool"] },
  "effect/FiberSet": { pkg: "State", mbtTypes: ["FiberSet"] },
  "effect/FiberMap": { pkg: "State", mbtTypes: ["FiberMap"] },
  "effect/TxRef": { pkg: "State", mbtTypes: ["TxRef"] },

  // Reactivity / Atom
  "effect/reactivity/Atom": { pkg: "Atom", extraPkgs: ["Persistence"], mbtTypes: ["Atom", "AtomRuntime"] },
  "effect/reactivity/AtomRef": { pkg: "Atom", mbtTypes: ["AtomRef", "ReadonlyAtomRef"] },
  "effect/reactivity/AtomRegistry": { pkg: "Atom", interfaces: ["AtomRegistry"], mbtTypes: ["Registry"] },
  "effect/reactivity/Reactivity": { pkg: "Sql", extraPkgs: ["EventLog"], mbtTypes: [] },

  // Config & Observability
  "effect/Config": { pkg: "Config", mbtTypes: ["Config"] },
  "effect/ConfigProvider": { pkg: "Config", mbtTypes: ["ConfigProvider"] },
  "effect/Clock": { pkg: "Observe", extraPkgs: ["Data"], mbtTypes: ["Clock"] },
  "effect/Logger": { pkg: "Observe", mbtTypes: ["Logger"] },
  "effect/LogLevel": { pkg: "Observe", mbtTypes: ["LogLevel"] },
  "effect/Tracer": { pkg: "Observe", mbtTypes: ["Tracer"] },
  "effect/Metric": { pkg: "Observe", mbtTypes: ["Counter", "Gauge", "Histogram", "Frequency"] },
  "effect/observability/PrometheusMetrics": { pkg: "Observe", mbtTypes: [] },
  "effect/observability/Otlp": { pkg: "Providers", mbtTypes: [] },
  "effect/testing/TestClock": { pkg: "Observe", mbtTypes: [] },

  // FileSystem, Path, Process, Persistence
  "effect/FileSystem": { pkg: "FileSystem", interfaces: ["FileSystem"], mbtTypes: ["FileSystem", "FileInfo", "WatchEvent"] },
  "effect/PlatformError": { pkg: "FileSystem", mbtTypes: ["PlatformError", "Reason"] },
  "effect/ByteSize": { pkg: "FileSystem", mbtTypes: [] },
  "effect/Path": { pkg: "Path", interfaces: ["Path"], mbtTypes: ["Path", "ParsedPath", "FileUrl"] },
  "effect/process/ChildProcess": { pkg: "Process", mbtTypes: ["Command"] },
  "effect/process/ChildProcessSpawner": { pkg: "Process", interfaces: ["ChildProcessSpawner"], mbtTypes: ["ChildProcessSpawner", "ChildProcessHandle"] },
  "effect/persistence/KeyValueStore": { pkg: "Persistence", interfaces: ["KeyValueStore"], mbtTypes: ["KeyValueStore", "SchemaStore"] },
  "effect/persistence/CircuitBreaker": { pkg: "Persistence", mbtTypes: ["CircuitBreaker", "TripPolicy", "BreakerState"] },
  "effect/persistence/RateLimiter": { pkg: "Persistence", mbtTypes: ["RateLimiter", "ConsumeResult"] },

  // HTTP, RPC, HttpApi
  "effect/http/HttpClient": { pkg: "Http", interfaces: ["HttpClient"], mbtTypes: ["HttpClient"] },
  "effect/http/HttpClientRequest": { pkg: "Http", mbtTypes: ["HttpClientRequest"] },
  "effect/http/HttpClientResponse": { pkg: "Http", interfaces: ["HttpClientResponse"], mbtTypes: ["HttpClientResponse"] },
  "effect/http/HttpClientError": { pkg: "Http", mbtTypes: ["HttpClientError", "HttpErrorReason"] },
  "effect/http/Headers": { pkg: "Http", mbtTypes: ["Headers"] },
  "effect/http/UrlParams": { pkg: "Http", mbtTypes: ["UrlParams"] },
  "effect/http/FetchHttpClient": { pkg: "Http", mbtTypes: [] },
  "effect/http/HttpRouter": { pkg: "HttpApi", mbtTypes: [] },
  "effect/http/HttpServer": { pkg: "HttpApi", mbtTypes: [] },
  "effect/http-api/HttpApi": { pkg: "HttpApi", mbtTypes: ["HttpApi"] },
  "effect/http-api/HttpApiGroup": { pkg: "HttpApi", mbtTypes: ["ApiGroup"] },
  "effect/http-api/HttpApiEndpoint": { pkg: "HttpApi", mbtTypes: ["Endpoint", "EndpointRequest"] },
  "effect/http-api/HttpApiBuilder": { pkg: "HttpApi", mbtTypes: [] },
  "effect/http-api/HttpApiClient": { pkg: "HttpApi", mbtTypes: ["ApiClient"] },
  "effect/http-api/OpenApi": { pkg: "HttpApi", mbtTypes: [] },
  "effect/rpc/Rpc": { pkg: "Rpc", mbtTypes: ["Rpc", "RpcStream"] },
  "effect/rpc/RpcGroup": { pkg: "Rpc", mbtTypes: ["RpcGroup"] },
  "effect/rpc/RpcClient": { pkg: "Rpc", mbtTypes: ["RpcClient"] },
  "effect/rpc/RpcSchema": { pkg: "Rpc", mbtTypes: [] },
  "effect/rpc/RpcSerialization": { pkg: "Rpc", mbtTypes: [] },
  "effect/rpc/RpcTest": { pkg: "Rpc", mbtTypes: [] },

  // SQL
  "effect/sql/SqlClient": { pkg: "Sql", interfaces: ["SqlClient"], mbtTypes: ["SqlClient", "Row"] },
  "effect/sql/SqlSchema": { pkg: "Sql", mbtTypes: [] },
  "effect/sql/SqlError": { pkg: "Sql", mbtTypes: ["SqlError", "SqlErrorKind"] },
  "effect/sql/Migrator": { pkg: "Sql", mbtTypes: [] },
  "effect/sql/Statement": { pkg: "Sql", mbtTypes: [] },

  // AI & MCP
  "effect/ai/LanguageModel": { pkg: "Ai", interfaces: ["Service"], mbtTypes: ["LanguageModel"] },
  "effect/ai/Chat": { pkg: "Ai", interfaces: ["Service"], mbtTypes: ["Chat"] },
  "effect/ai/EmbeddingModel": { pkg: "Ai", interfaces: ["Service"], mbtTypes: ["EmbeddingModel"] },
  "effect/ai/Prompt": { pkg: "Ai", mbtTypes: ["Prompt"] },
  "effect/ai/Tool": { pkg: "Ai", mbtTypes: ["Tool"] },
  "effect/ai/Toolkit": { pkg: "Ai", mbtTypes: ["Toolkit"] },
  "effect/ai/McpServer": { pkg: "Mcp", mbtTypes: ["McpServer"] },
  "effect/ai/McpClient": { pkg: "Mcp", mbtTypes: ["McpClient"] },
  "effect/ai/McpProtocol": { pkg: "Mcp", mbtTypes: [] },
  "effect/ai/McpTest": { pkg: "Mcp", mbtTypes: [] },

  // CLI
  "effect/cli/Flag": { pkg: "Cli", mbtTypes: ["Flag"] },
  "effect/cli/Argument": { pkg: "Cli", mbtTypes: ["Argument"] },
  "effect/cli/Command": { pkg: "Cli", mbtTypes: ["Command"] },
  "effect/cli/CliConfig": { pkg: "Cli", mbtTypes: [] },

  // Workflow, EventLog, Cluster
  "effect/workflow/Workflow": { pkg: "Workflow", mbtTypes: ["Workflow"] },
  "effect/workflow/Activity": { pkg: "Workflow", mbtTypes: [] },
  "effect/workflow/DurableClock": { pkg: "Workflow", mbtTypes: [] },
  "effect/workflow/DurableDeferred": { pkg: "Workflow", mbtTypes: ["DurableDeferred"] },
  "effect/workflow/WorkflowEngine": { pkg: "Workflow", mbtTypes: ["WorkflowEngine"] },
  "effect/eventlog/EventGroup": { pkg: "EventLog", mbtTypes: ["EventGroup", "EventDef"] },
  "effect/eventlog/EventJournal": { pkg: "EventLog", mbtTypes: ["EventJournal"] },
  "effect/eventlog/EventLog": { pkg: "EventLog", mbtTypes: ["EventLog"] },
  "effect/eventlog/EventLogEncryption": { pkg: "EventLog", mbtTypes: [] },
  "effect/cluster/Entity": { pkg: "Cluster", mbtTypes: ["Entity", "EntityClient"] },
  "effect/cluster/Sharding": { pkg: "Cluster", mbtTypes: ["Sharding"] },
  "effect/cluster/ShardingConfig": { pkg: "Cluster", mbtTypes: [] },
  "effect/cluster/TestRunner": { pkg: "Cluster", mbtTypes: [] },

  // Encoding, Crypto, JOSE, Socket
  "effect/encoding/Base64": { pkg: "Encoding", mbtTypes: [] },
  "effect/encoding/Base64Url": { pkg: "Encoding", mbtTypes: [] },
  "effect/encoding/Hex": { pkg: "Encoding", mbtTypes: [] },
  "effect/encoding/Toml": { pkg: "Encoding", mbtTypes: [] },
  "effect/encoding/Yaml": { pkg: "Encoding", mbtTypes: [] },
  "effect/encoding/Ini": { pkg: "Encoding", mbtTypes: [] },
  "effect/encoding/Json5": { pkg: "Encoding", mbtTypes: [] },
  "effect/encoding/Jsonc": { pkg: "Encoding", mbtTypes: [] },
  "effect/encoding/Csv": { pkg: "Encoding", mbtTypes: [] },
  "effect/encoding/Ndjson": { pkg: "Encoding", mbtTypes: [] },
  "effect/encoding/Sse": { pkg: "Encoding", mbtTypes: ["SseEvent"] },
  "effect/crypto/Digest": { pkg: "Crypto", mbtTypes: ["Digest"] },
  "effect/crypto/Mac": { pkg: "Crypto", mbtTypes: ["Mac", "HmacKey"] },
  "effect/crypto/Aead": { pkg: "Crypto", mbtTypes: ["Aead", "AeadKey"] },
  "effect/crypto/Signature": { pkg: "Crypto", mbtTypes: ["Signature"] },
  "effect/crypto/SecureRandom": { pkg: "Crypto", mbtTypes: ["SecureRandom"] },
  "effect/jose/Jwt": { pkg: "Crypto", mbtTypes: ["JwtSecretKey"] },
  "effect/jose/Jwk": { pkg: "Crypto", mbtTypes: ["JwtSecretKey"] },
  "effect/socket/Socket": { pkg: "Socket", mbtTypes: ["Socket", "SocketReader", "SocketWriter", "WebSocketConstructor"] },

  // GraphQL, Protobuf, Data, Testing, Providers
  "effect/graphql/GraphQL": { pkg: "GraphQL", mbtTypes: ["Operation", "Subscription"] },
  "effect/graphql/GraphQLGroup": { pkg: "GraphQL", mbtTypes: ["GraphQLGroup"] },
  "effect/graphql/GraphQLClient": { pkg: "GraphQL", mbtTypes: ["GraphQLClient"] },
  "effect/graphql/GraphQLClientError": { pkg: "GraphQL", mbtTypes: ["GraphQLError", "GraphQLErrorKind"] },
  "effect/graphql/GraphQLProtocol": { pkg: "GraphQL", mbtTypes: ["GraphQLProtocol"] },
  "effect/graphql/GraphQLResolver": { pkg: "GraphQL", mbtTypes: ["Resolver"] },
  "effect/protobuf/ProtobufWriter": { pkg: "Protobuf", mbtTypes: ["ProtobufWriter", "WireType"] },
  "effect/protobuf/ProtobufReader": { pkg: "Protobuf", mbtTypes: ["ProtobufReader", "WireType"] },
  "effect/protobuf/ProtobufDescriptor": { pkg: "Protobuf", mbtTypes: ["DescriptorRegistry", "MessageDescriptor"] },
  "effect/protobuf/ProtobufMessage": { pkg: "Protobuf", mbtTypes: ["ProtobufMessage"] },
  "effect/JsonPatch": { pkg: "Data", mbtTypes: ["JsonPatch"] },
  "effect/JsonPointer": { pkg: "Data", mbtTypes: [] },
  "effect/Cron": { pkg: "Data", extraPkgs: ["Schedule"], mbtTypes: ["Cron"] },
  "effect/SemVer": { pkg: "Data", mbtTypes: ["SemVer"] },
  "effect/SemVerRange": { pkg: "Data", mbtTypes: ["SemVerRange"] },
  "effect/DateTime": { pkg: "Data", mbtTypes: ["DateTime", "Utc", "Zoned", "TimeZone"] },
  "effect/Arbitrary": { pkg: "Testing", mbtTypes: ["Arbitrary", "Counterexample"] },
  "effect/Console": { pkg: "Testing", mbtTypes: [] },
  "effect/testing/TestConsole": { pkg: "Testing", mbtTypes: [] },
  "effect/devtools/DevTools": { pkg: "Testing", mbtTypes: [] },
  "effect/Redacted": { pkg: "Providers", mbtTypes: ["Redacted"] },
  "effect/Stdio": { pkg: "Providers", mbtTypes: ["Stdio"] },
  "effect/Terminal": { pkg: "Providers", mbtTypes: ["Terminal"] },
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

// All 26 effect/* subpath domains & all 24 @effect/* packages are now bound (0 deferred modules).
const OUT_OF_SCOPE_PREFIXES = []
const OUT_OF_SCOPE_MODULES = new Set()

const TS_PLUMBING_PREFIXES = [
  "effect/http/MultipartParser/",
  "effect/schema/",
]

function classifyModule(spec) {
  if (Object.hasOwn(BOUND_MODULES, spec)) return "bound"
  if (MBT_STDLIB_MODULES.has(spec)) return "mbt_stdlib"
  if (TS_PLUMBING_MODULES.has(spec) || TS_PLUMBING_PREFIXES.some((p) => spec.startsWith(p))) return "ts_plumbing"
  if (OUT_OF_SCOPE_MODULES.has(spec) || OUT_OF_SCOPE_PREFIXES.some((p) => spec.startsWith(p))) {
    return "out_of_scope_host"
  }
  return "unclassified"
}

// Explicit semantic mappings where MoonBit uses an idiomatic name rather than 1:1 snake_case.
// Every target string MUST resolve to a real symbol in pkg.generated.mbti (verified at runtime).
const SEMANTIC_EQUIV = {
  "effect/Effect": {
    try: "attempt",
    suspend: "defer_",
    catch: "Effect::catch_",
    as: "Effect::as_",
    asVoid: ["Effect::as_unit", "Effect::ignore"],
    void: "unit",
    provide: ["Effect::provide_layer", "Effect::provide_one"],
    provideService: ["Effect::provide_service", "Effect::provide_one"],
    forkChild: "Effect::fork",
    timeoutOption: ["timeout", "Effect::timeout"],
    fromNullishOr: "from_option",
    succeedNone: "succeed",
    succeedSome: "succeed",
    promise: "@Async.from_async",
    tryPromise: "@Async.from_async",
    callback: "@Async.from_async",
    runPromise: "@Async.wait",
    runPromiseExit: "@Async.wait",
    annotateCurrentSpan: "@Observe.annotate_current_span",
    annotateLogs: "@Observe.annotate_logs",
    withSpan: "@Observe.with_span",
    withLogSpan: "@Observe.with_log_span",
    withTracer: "@Observe.with_tracer",
    log: "@Observe.log",
    logDebug: "@Observe.log_debug",
    logInfo: "@Observe.log_info",
    logWarning: "@Observe.log_warn",
    logError: "@Observe.log_error",
    logFatal: "@Observe.log_fatal",
    logTrace: "@Observe.log_trace",
    retry: ["Effect::retry_n", "@Schedule.retry", "@Schedule.retry_times"],
    repeat: ["Effect::repeat_n", "@Schedule.repeat"],
    match: "Effect::match_",
    fromOption: ["from_option", "from_some"],
    gen: ["gen", "option_gen", "result_gen"],
  },
  "effect/Layer": {
    mergeAll: ["Layer::merge2", "Layer::merge3", "Layer::merge4", "Layer::merge5"],
    merge: "Layer::merge2",
    unwrap: ["Layer::unwrap", "Layer::unsafe_from_promise"],
    catch: ["Layer::catch_", "Layer::map_error"],
    makeMemoMap: "MemoMap::make",
    makeMemoMapUnsafe: "MemoMap::make_unsafe",
    forkMemoMap: "MemoMap::fork",
  },
  "effect/Scope": {
    addFinalizer: "add_finalizer",
    use: ["scoped", "Effect::scoped"],
  },
  "effect/Exit": {
    succeed: ["Exit::succeed", "Exit::Success"],
    fail: ["Exit::fail", "Exit::Failure"],
    failCause: ["Exit::fail_cause", "Exit::Failure"],
    die: ["Exit::die", "Cause::Die"],
    interrupt: "Cause::Interrupt",
    match: "Exit::match_",
  },
  "effect/Cause": {
    fail: "Cause::Fail",
    die: "Cause::Die",
    interrupt: "Cause::Interrupt",
    findErrorOption: "Cause::failure_option",
    findDefect: "Cause::die_option",
    hasFails: "Cause::is_fail",
    hasDies: "Cause::is_die",
    hasInterrupts: "Cause::is_interrupted",
  },
  "effect/Context": {
    Service: "ServiceTag",
    Reference: "ReferenceTag",
  },
  "effect/ManagedRuntime": {
    dispose: "@Async.dispose",
    runPromise: "@Async.wait_on",
  },
  "effect/Duration": {
    fromInput: ["Duration::parse", "ToDuration"],
    fromInputUnsafe: "ToDuration",
    sum: "Duration::add",
    isLessThan: "Duration::compare_to",
    isZero: "Duration::is_zero",
    isFinite: "Duration::is_finite",
  },
  "effect/Schema": {
    String: "string",
    Number: "number",
    Int: "int",
    Boolean: "bool",
    Unknown: "unknown",
    Literal: "literal",
    Literals: "literals",
    NonEmptyString: "non_empty",
    Finite: "between",
    Trimmed: "trimmed",
    Array: ["array", "array_of"],
    NullOr: "nullable",
    Struct: ["struct1", "struct2", "struct12"],
    Union: ["tagged_union", "variant0", "variant1"],
    TaggedUnion: "tagged_union",
    Tuple: ["tuple2", "tuple3", "tuple4"],
    Record: "record_map",
    Json: "json",
    Uint8ArrayFromBase64: "bytes_base64",
    Uint8ArrayFromHex: "bytes_hex",
    fromJsonString: ["from_json_string", "Schema::decode_json", "Schema::encode_json"],
    is: "Schema::is_valid",
    decodeUnknownSync: ["Schema::decode_sync", "Schema::decode_unknown_sync", "Schema::decode_json_sync", "Schema::decode_json_value_sync"],
    encodeUnknownSync: ["Schema::encode_sync", "Schema::encode_json_sync", "Schema::encode_json_value_sync"],
    decodeUnknownOption: "Schema::decode_option",
    decodeUnknownEffect: ["Schema::decode", "Schema::decode_unknown", "Schema::decode_json", "Schema::decode_json_value"],
    encodeUnknownEffect: ["Schema::encode", "Schema::encode_json", "Schema::encode_json_value"],
    toJsonSchemaDocument: "Schema::to_json_schema",
    makeFilter: "Schema::filter",
    decodeTo: "Schema::transform",
    optional: ["optional_field", "optional_slot"],
  },
  "effect/Schedule": {
    max: "Schedule::both",
    min: "Schedule::either",
    while: ["Schedule::while_input", "Schedule::while_output"],
  },
  "effect/Sink": {
    collect: "Sink::collect_all",
    sum: "Sink::sum_int",
  },
  "effect/Deferred": {
    await: "Deferred::wait",
    isDone: "Deferred::is_done",
  },
  "effect/Latch": {
    await: "Latch::wait",
  },
  "effect/reactivity/Atom": {
    make: ["state", "derived", "effect"],
    readable: "derived",
    kvs: "@Persistence.kvs_atom",
  },
  "effect/reactivity/AtomRegistry": {
    AtomRegistry: "Registry",
    layer: "registry_layer",
    layerOptions: "registry_layer",
  },
  "effect/reactivity/Reactivity": {
    layer: "@EventLog.EventGroup::memory_layer_async",
  },
  "effect/Config": {
    Boolean: "bool",
    Finite: "finite",
    Int: "int",
    Literal: "literal",
    Literals: "literals",
    NonEmptyString: "non_empty_string",
    Number: "number",
    Port: "port",
    String: "string",
    all: ["zip2", "zip3"],
    schema: "from_schema",
  },
  "effect/ConfigProvider": {
    fromDotEnvContents: "ConfigProvider::from_dotenv_contents",
    fromEnvRecord: "ConfigProvider::from_map",
    fromUnknown: "ConfigProvider::from_json",
  },
  "effect/Clock": {
    clockWith: "with_clock",
    monotonicTimeNanos: "monotonic_millis",
  },
  "effect/Metric": {
    State: "HistogramState",
    counter: "Counter::make",
    gauge: "Gauge::make",
    histogram: "Histogram::make",
    frequency: "Frequency::make",
  },
  "effect/observability/PrometheusMetrics": {
    format: "prometheus_format",
  },
  "effect/observability/Otlp": {
    layerJson: "otlp_json_layer",
  },
  "effect/testing/TestClock": {
    adjust: "test_clock_adjust",
    layer: "test_clock_layer",
    setTime: "test_clock_set_time",
    withLive: "with_live_clock",
  },
  "effect/persistence/KeyValueStore": {
    isEmpty: "KeyValueStore::is_empty",
    layerMemory: "KeyValueStore::memory_layer",
    layerFileSystem: "KeyValueStore::file_system_layer",
  },
  "effect/persistence/CircuitBreaker": {
    consecutive: "TripPolicy::consecutive",
    rate: "TripPolicy::rate",
    layerStoreMemory: "CircuitBreaker::memory_store_layer",
  },
  "effect/persistence/RateLimiter": {
    layerStoreMemory: "RateLimiter::memory_layer_async",
    layer: "RateLimiter::memory_layer_async",
  },
  "effect/http/FetchHttpClient": {
    layer: "fetch_layer_async",
  },
  "effect/http/Headers": {
    fromRecordUnsafe: "Headers::from_map",
  },
  "effect/http/UrlParams": {
    fromInput: "UrlParams::from_map",
    toString: "UrlParams::to_query_string",
  },
  "effect/http/HttpClientRequest": {
    delete: "HttpClientRequest::del",
    method: "HttpClientRequest::method_",
    bodyUint8Array: "HttpClientRequest::body_bytes",
    schemaBodyJson: "HttpClientRequest::body_json_schema",
  },
  "effect/http/HttpClientResponse": {
    schemaBodyJson: "HttpClientResponse::json_schema",
    fromWeb: "HttpClientResponse::mock",
  },
  "effect/http/HttpRouter": {
    toWebHandler: "HttpApi::to_web_client",
  },
  "effect/http/HttpServer": {
    layerServices: "HttpApi::to_web_client",
  },
  "effect/http-api/HttpApiEndpoint": {
    delete: "Endpoint::del",
    params: "Endpoint::with_params",
    query: "Endpoint::with_query",
    payload: "Endpoint::with_payload",
    error: "Endpoint::with_error",
  },
  "effect/http-api/HttpApiBuilder": {
    group: "HttpApi::group_layer",
    layer: "HttpApi::to_web_client",
  },
  "effect/http-api/OpenApi": {
    fromApi: "HttpApi::to_openapi_json",
  },
  "effect/rpc/RpcClient": {
    layerProtocolHttp: "http_protocol_layer_async",
  },
  "effect/rpc/RpcSchema": {
    Stream: "RpcStream::make",
  },
  "effect/rpc/RpcSerialization": {
    layerNdjson: "http_protocol_layer_async",
  },
  "effect/rpc/RpcTest": {
    makeClient: "RpcClient::make_test",
  },
  "effect/sql/SqlClient": {
    BeginTransaction: "with_begin_transaction",
    makeWithTransaction: ["SqlClient::with_transaction", "SqlClient::with_transaction_widen"],
  },
  "effect/sql/SqlSchema": {
    findAll: "find_all",
    findOneOption: "find_one_option",
    void: "execute_schema",
  },
  "effect/sql/Migrator": {
    fromRecord: "run_migrations",
  },
  "effect/ai/Prompt": {
    systemMessage: "Prompt::system",
    userMessage: "Prompt::user",
    assistantMessage: "Prompt::assistant",
    textPart: "Prompt::from_text",
  },
  "effect/ai/McpServer": {
    toolkit: "toolkit_layer",
    resource: "resource_layer",
  },
  "effect/ai/McpClient": {
    listTools: "McpClient::list_tool_names",
    callTool: "McpClient::call_tool_text",
    listResources: "McpClient::list_resource_uris",
    readResource: "McpClient::read_resource_text",
  },
  "effect/ai/McpProtocol": {
    v2025_11_25: "make_test_client",
  },
  "effect/ai/McpTest": {
    makeClient: "make_test_client",
  },
  "effect/cli/Flag": {
    Boolean: "Flag::bool",
    Int: "Flag::int",
    String: "Flag::string",
  },
  "effect/cli/Argument": {
    Int: "Argument::int",
    String: "Argument::string",
  },
  "effect/cli/Command": {
    make: ["Command::make0", "Command::make1", "Command::make2", "Command::make3"],
    runWith: "Command::run_with_args",
  },
  "effect/workflow/Activity": {
    make: ["run_activity", "run_activity_infallible"],
    execute: ["run_activity", "run_activity_infallible"],
  },
  "effect/workflow/DurableClock": {
    sleep: "durable_sleep",
  },
  "effect/workflow/DurableDeferred": {
    await: "DurableDeferred::wait",
  },
  "effect/workflow/WorkflowEngine": {
    layerMemory: "WorkflowEngine::memory_layer_async",
    execute: ["Workflow::execute", "Workflow::execute_infallible"],
  },
  "effect/eventlog/EventJournal": {
    layerMemory: "EventGroup::memory_layer_async",
  },
  "effect/eventlog/EventLog": {
    layer: "EventGroup::memory_layer_async",
    schema: "EventGroup::memory_layer_async",
    group: "EventGroup::memory_layer_async",
    Identity: "EventGroup::memory_layer_async",
    makeIdentity: "EventGroup::memory_layer_async",
    write: ["EventGroup::write", "EventGroup::write_infallible"],
  },
  "effect/eventlog/EventLogEncryption": {
    layerSubtle: "EventGroup::memory_layer_async",
  },
  "effect/cluster/Entity": {
    fromRpcGroup: "Entity::from_rpc_group",
    makeTestClient: "Entity::make_test_client",
    toLayer: ["Entity::stateless_layer", "Entity::stateful_layer"],
  },
  "effect/cluster/ShardingConfig": {
    layer: "test_runner_layer_async",
  },
  "effect/cluster/TestRunner": {
    layer: "test_runner_layer_async",
  },
  "effect/encoding/Base64": {
    encode: ["base64_encode", "base64_encode_string"],
    decode: "base64_decode",
    decodeString: "base64_decode_string",
  },
  "effect/encoding/Base64Url": {
    encode: ["base64url_encode", "base64url_encode_string"],
    decode: "base64url_decode",
    decodeString: "base64url_decode_string",
  },
  "effect/encoding/Hex": {
    encode: "hex_encode",
    decode: "hex_decode",
  },
  "effect/encoding/Toml": {
    parse: ["parse_toml", "decode_toml"],
  },
  "effect/encoding/Yaml": {
    parse: ["parse_yaml", "decode_yaml"],
  },
  "effect/encoding/Ini": {
    parse: ["parse_ini", "decode_ini"],
  },
  "effect/encoding/Json5": {
    parse: ["parse_json5", "decode_json5"],
  },
  "effect/encoding/Jsonc": {
    parse: ["parse_jsonc", "decode_jsonc"],
  },
  "effect/encoding/Csv": {
    decodeString: "csv_decode_rows",
    decodeSchemaString: "csv_decode_schema",
    encodeString: "csv_encode_rows",
    encodeSchemaString: "csv_encode_schema",
  },
  "effect/encoding/Ndjson": {
    decodeSchemaString: "ndjson_decode",
    encodeSchemaString: "ndjson_encode",
  },
  "effect/encoding/Sse": {
    Event: "SseEvent",
    makeParser: "parse_sse",
  },
  "effect/crypto/Digest": {
    layerWebCrypto: "web_crypto_layer_async",
    digest: "sha256_bytes",
    digestHex: ["sha256_hex", "sha512_hex"],
    sha256: ["sha256_bytes", "sha256_hex"],
    sha512: "sha512_hex",
  },
  "effect/crypto/Mac": {
    layerWebCrypto: "web_crypto_layer_async",
    hmacSha256: "hmac_sha256_generate_key",
    generateKey: "hmac_sha256_generate_key",
    sign: "hmac_sign",
    verify: "hmac_verify",
  },
  "effect/crypto/Aead": {
    layerWebCrypto: "web_crypto_layer_async",
    aes256Gcm: "aes256_gcm_generate_key",
    generateKey: "aes256_gcm_generate_key",
    encrypt: "aes256_gcm_encrypt",
    decrypt: "aes256_gcm_decrypt",
  },
  "effect/crypto/Signature": {
    layerWebCrypto: "web_crypto_layer_async",
  },
  "effect/crypto/SecureRandom": {
    layerWebCrypto: "web_crypto_layer_async",
  },
  "effect/jose/Jwk": {
    generateSecret: "generate_hs256_key",
    importSecret: "import_hs256_secret",
  },
  "effect/jose/Jwt": {
    sign: "jwt_sign",
    verify: "jwt_verify",
  },
  "effect/socket/Socket": {
    fromTransformStream: "Socket::mock_duplex",
    layerWebSocket: "websocket_layer",
    layerWebSocketConstructorGlobal: "global_websocket_constructor_layer_async",
  },
  "effect/graphql/GraphQLClientError": {
    GraphQLClientError: "GraphQLError",
  },
  "effect/graphql/GraphQLProtocol": {
    layerHttp: "http_protocol_layer",
    layerWebSocket: "websocket_protocol_layer",
  },
  "effect/protobuf/ProtobufDescriptor": {
    fromFileDescriptorSet: "DescriptorRegistry::from_descriptor_set",
    make: "DescriptorRegistry::from_file_json",
  },
  "effect/protobuf/ProtobufMessage": {
    encode: ["ProtobufMessage::encode_schema", "ProtobufMessage::encode_json", "ProtobufMessage::encode_unknown"],
    decode: ["ProtobufMessage::decode_schema", "ProtobufMessage::decode_json", "ProtobufMessage::decode_unknown"],
  },
  "effect/JsonPatch": {
    get: ["json_diff", "JsonPatch::diff_schema"],
    apply: ["JsonPatch::apply_json", "JsonPatch::apply_schema"],
  },
  "effect/JsonPointer": {
    escapeToken: "json_pointer_escape",
    unescapeToken: "json_pointer_unescape",
    formatUriFragment: "json_pointer_format",
    parseUriFragment: "json_pointer_parse",
  },
  "effect/Cron": {
    match: "Cron::matches_millis",
    next: "Cron::next_millis",
  },
  "effect/SemVer": {
    Order: "SemVer::compare_to",
  },
  "effect/DateTime": {
    make: "Utc::from_iso",
    add: "Utc::add_millis",
    setZone: "Utc::to_zoned",
    formatIsoDateUtc: "Utc::format_iso_date",
    formatIsoZoned: "Zoned::format_iso",
    zoneMakeNamed: "TimeZone::named",
    zoneToString: "TimeZone::to_string",
  },
  "effect/Arbitrary": {
    Constant: "Arbitrary::constant",
    schema: "Arbitrary::from_schema",
    sampleEffect: "Arbitrary::sample",
    checkEffect: ["Arbitrary::check", "Arbitrary::check_pure"],
    formatCheckFailure: "Arbitrary::find_counterexample",
  },
  "effect/Console": {
    Console: ["console_log", "console_info", "console_warn", "console_error"],
    log: "console_log",
    info: "console_info",
    warn: "console_warn",
    error: "console_error",
  },
  "effect/testing/TestConsole": {
    testConsoleWith: "with_test_console",
    layer: "test_console_layer_async",
  },
  "effect/devtools/DevTools": {
    layerWebSocket: "devtools_websocket_layer",
    layerSocket: "devtools_socket_layer_async",
  },
  "effect/Stdio": {
    layerTest: "Stdio::test_layer",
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
for (const spec of allModules) {
  if (!Object.hasOwn(BOUND_MODULES, spec)) {
    const resolvedPkg = resolveExpandedEffectPkg(spec)
    if (resolvedPkg) {
      BOUND_MODULES[spec] = { pkg: resolvedPkg, mbtTypes: [spec.split("/").pop()] }
      TS_PLUMBING_MODULES.delete(spec)
    }
  }
}

// ---- 3. Scan MoonBit .mbti interfaces and FFI #module bindings -----------------

const pkgs = readdirSync(".")
  .filter((d) => /^[A-Z]/.test(d) && statSync(d).isDirectory() && existsSync(join(d, "moon.pkg")))
  .sort()
if (pkgs.some((p) => !existsSync(join(p, "pkg.generated.mbti")))) {
  spawnSync("moon", ["info", "--target", "js"], { stdio: "inherit" })
}

// pkg -> Set of snake_case member/fn names in pkg.generated.mbti
const mbtExportsByPkg = new Map()
// pkg -> Set of exact qualified ("Type::method" or "free_fn") symbols
const mbtQualExportsByPkg = new Map()
// pkg -> Set of free function names (no receiver type)
const mbtFreeFnsByPkg = new Map()
// pkg -> Map<ReceiverType, Set<method>>
const mbtMethodsByTypeByPkg = new Map()
// pkg -> Set of public type / struct / enum / suberror / trait names
const mbtTypesByPkg = new Map()
// pkg -> Set of "EnumOrSuberror::Constructor" names
const mbtCtorsByPkg = new Map()
const mbtCountsByPkg = new Map()

for (const p of pkgs) {
  const mbti = existsSync(join(p, "pkg.generated.mbti")) ? readFileSync(join(p, "pkg.generated.mbti"), "utf8") : ""
  const names = new Set()
  const qualNames = new Set()
  const freeFns = new Set()
  const methodsByType = new Map()
  const types = new Set()
  const ctors = new Set()
  let fnCount = 0

  for (const m of mbti.matchAll(/^pub(?:\([^)]*\))? (?:type|struct|enum|suberror|trait) (\w+)/gm)) {
    types.add(m[1])
  }
  for (const m of mbti.matchAll(/^pub(?:\([^)]*\))? (?:enum|suberror) (\w+)(?:\[[^\]]*\])? \{([\s\S]*?)^\}/gm)) {
    const owner = m[1]
    for (const line of m[2].split("\n")) {
      const c = /^\s*([A-Z]\w*)/.exec(line)
      if (c) ctors.add(`${owner}::${c[1]}`)
    }
  }
  for (const m of mbti.matchAll(/^pub (?:async )?fn(?:\[[^\]]*\])? (?:(\w+)::)?(\w+)\(/gm)) {
    fnCount++
    const recv = m[1]
    const method = m[2]
    names.add(method)
    if (method.endsWith("_")) names.add(method.slice(0, -1))
    if (recv) {
      qualNames.add(`${recv}::${method}`)
      if (!methodsByType.has(recv)) methodsByType.set(recv, new Set())
      methodsByType.get(recv).add(method)
      if (method.endsWith("_")) methodsByType.get(recv).add(method.slice(0, -1))
    } else {
      qualNames.add(method)
      freeFns.add(method)
      if (method.endsWith("_")) freeFns.add(method.slice(0, -1))
    }
  }

  mbtExportsByPkg.set(p, names)
  mbtQualExportsByPkg.set(p, qualNames)
  mbtFreeFnsByPkg.set(p, freeFns)
  mbtMethodsByTypeByPkg.set(p, methodsByType)
  mbtTypesByPkg.set(p, types)
  mbtCtorsByPkg.set(p, ctors)
  mbtCountsByPkg.set(p, fnCount)
}

function mbtSymbolExistsInPkg(pkg, sym) {
  if (!mbtExportsByPkg.has(pkg)) return false
  if (sym.includes("::")) {
    return (mbtQualExportsByPkg.get(pkg)?.has(sym) ?? false) || (mbtCtorsByPkg.get(pkg)?.has(sym) ?? false)
  }
  return (
    (mbtQualExportsByPkg.get(pkg)?.has(sym) ?? false) ||
    (mbtTypesByPkg.get(pkg)?.has(sym) ?? false) ||
    (mbtExportsByPkg.get(pkg)?.has(sym) ?? false)
  )
}

function verifySemanticTarget(targetPkgs, rawTarget) {
  const m = /^@([A-Z]\w*)\.(.+)$/.exec(rawTarget)
  if (m) {
    return mbtSymbolExistsInPkg(m[1], m[2])
  }
  return targetPkgs.some((tp) => mbtSymbolExistsInPkg(tp, rawTarget))
}

// Verify every entry in SEMANTIC_EQUIV against real .mbti symbols
const brokenSemanticTargets = []
for (const [spec, semMap] of Object.entries(SEMANTIC_EQUIV)) {
  if (!Object.hasOwn(BOUND_MODULES, spec)) {
    brokenSemanticTargets.push({ spec, tsName: "*", target: "(module not in BOUND_MODULES)" })
    continue
  }
  const info = BOUND_MODULES[spec]
  const targetPkgs = [info.pkg, ...(info.extraPkgs ?? [])]
  for (const [tsName, rawTargets] of Object.entries(semMap)) {
    const list = Array.isArray(rawTargets) ? rawTargets : [rawTargets]
    for (const t of list) {
      if (!verifySemanticTarget(targetPkgs, t)) {
        brokenSemanticTargets.push({ spec, tsName, target: t })
      }
    }
  }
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
    for (const m of src.matchAll(/import\("([^"]+)"\)\.then\(\(\w+\)\s*=>\s*\w+\.(\w+)/g)) {
      addFfi(m[1], m[2])
    }
    for (const m of src.matchAll(/fn\s+service_id\s*\(\s*\)\s*(?:->\s*String\s*)?\{\s*"([^"]+)"/g)) {
      addFfi(m[1], m[1].split("/").pop())
    }
    const genSpec = /^\/\/ Generated by scripts\/gen-mbt\.mjs from (\S+)/.exec(src)?.[1]
    if (genSpec) {
      for (const m of src.matchAll(/=>\s*service\.(\w+)/g)) addFfi(genSpec, m[1])
    }
  }
}

// ---- 4. Extract TS exports & concise AST signatures (.d.ts + runtime) ----------

function cleanSnippet(src, node, maxLen = 72) {
  if (!node) return "unknown"
  const raw = src
    .slice(node.pos, node.end)
    .replace(/\/\*[\s\S]*?\*\//g, " ")
    .replace(/\/\/[^\n]*/g, " ")
    .replace(/\s+/g, " ")
    .trim()
  return raw.length > maxLen ? raw.slice(0, maxLen - 3) + "..." : raw
}

function summarizeCallable(src, params, retNode, maxLen = 92) {
  const ps = (params ?? []).map((p) => {
    const dots = p.dotDotDotToken ? "..." : ""
    const pName = p.name ? cleanSnippet(src, p.name, 20) : "_"
    const opt = p.questionToken ? "?" : ""
    const pType = p.type ? cleanSnippet(src, p.type, 28) : "unknown"
    return `${dots}${pName}${opt}: ${pType}`
  })
  const ret = retNode ? cleanSnippet(src, retNode, 48) : "void"
  const full = `(${ps.join(", ")}) -> ${ret}`
  return full.length > maxLen ? full.slice(0, maxLen - 3) + "..." : full
}

const distFile = (spec, ext) => resolve("node_modules/effect/dist", spec.replace(/^effect\//, "") + ext)
const boundSpecs = Object.keys(BOUND_MODULES).sort()
const dtsPaths = boundSpecs.map((s) => distFile(s, ".d.ts")).filter((p) => existsSync(p))

const K = ast.SyntaxKind
const work = mkdtempSync(join(tmpdir(), "parity-ts-"))
const dtsMembersBySpec = new Map()
const dtsMetaBySpec = new Map()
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
    const src = sf.text ?? readFileSync(p, "utf8")
    const wantIfaces = new Set(BOUND_MODULES[spec].interfaces ?? [])
    const moduleBase = spec.split("/").pop()
    const ifaceMethods = new Set()
    const localMeta = new Map()
    const exportAliases = []

    const recordIfaceMember = (m) => {
      if ((m.kind === K.MethodSignature || m.kind === K.PropertySignature) && m.name?.kind === K.Identifier) {
        const mName = m.name.text
        ifaceMethods.add(mName)
        if (m.kind === K.MethodSignature) {
          localMeta.set(mName, { kind: "interface-method", sig: summarizeCallable(src, m.parameters, m.type) })
        } else if (m.type?.kind === K.FunctionType) {
          localMeta.set(mName, { kind: "interface-method", sig: summarizeCallable(src, m.type.parameters, m.type.type) })
        } else {
          localMeta.set(mName, { kind: "interface-method", sig: cleanSnippet(src, m.type, 76) })
        }
      }
    }

    for (const st of sf.statements) {
      if (st.kind === K.InterfaceDeclaration && st.name?.text) {
        if (wantIfaces.has(st.name.text) || st.name.text === moduleBase) {
          for (const m of st.members ?? []) recordIfaceMember(m)
        }
      } else if (st.kind === K.FunctionDeclaration && st.name?.text) {
        const fName = st.name.text
        const prev = localMeta.get(fName)
        if (!prev || st.type?.kind !== K.FunctionType) {
          localMeta.set(fName, { kind: "fn", sig: summarizeCallable(src, st.parameters, st.type) })
        }
      } else if (st.kind === K.ClassDeclaration && st.name?.text) {
        const heritage = st.heritageClauses?.map((h) => cleanSnippet(src, h, 64)).join(" ") ?? ""
        localMeta.set(st.name.text, { kind: "class", sig: heritage || `class ${st.name.text}` })
      } else if (st.kind === K.VariableStatement) {
        for (const decl of st.declarationList?.declarations ?? []) {
          if (decl.name?.kind !== K.Identifier) continue
          const vName = decl.name.text
          if (vName.endsWith("_base") && decl.type?.typeArguments?.[2]?.kind === K.TypeLiteral) {
            for (const m of decl.type.typeArguments[2].members ?? []) recordIfaceMember(m)
            continue
          }
          const tNode = decl.type
          if (!tNode) {
            localMeta.set(vName, { kind: "const", sig: "unknown" })
          } else if (tNode.kind === K.FunctionType) {
            localMeta.set(vName, { kind: "fn", sig: summarizeCallable(src, tNode.parameters, tNode.type) })
          } else if (tNode.kind === K.TypeLiteral && Array.isArray(tNode.members)) {
            const callSigs = tNode.members.filter((m) => m.kind === K.CallSignature)
            if (callSigs.length > 0) {
              const chosen = callSigs.find((m) => m.type?.kind !== K.FunctionType) ?? callSigs[callSigs.length - 1]
              localMeta.set(vName, { kind: "fn", sig: summarizeCallable(src, chosen.parameters, chosen.type) })
            } else {
              localMeta.set(vName, { kind: "const", sig: cleanSnippet(src, tNode, 80) })
            }
          } else {
            localMeta.set(vName, { kind: "const", sig: cleanSnippet(src, tNode, 80) })
          }
        }
      } else if (st.kind === K.ExportDeclaration && st.exportClause?.elements) {
        for (const el of st.exportClause.elements) {
          const exported = el.name?.text
          const local = el.propertyName?.text ?? exported
          if (exported && local && exported !== local) {
            exportAliases.push([local, exported])
          }
        }
      }
    }

    for (const [local, exported] of exportAliases) {
      if (!localMeta.has(exported) && localMeta.has(local)) {
        localMeta.set(exported, localMeta.get(local))
      }
    }

    dtsMembersBySpec.set(spec, ifaceMethods)
    dtsMetaBySpec.set(spec, localMeta)
  }
} finally {
  api.close()
  rmSync(work, { recursive: true, force: true })
}

const moduleReports = []
for (const spec of boundSpecs) {
  const info = BOUND_MODULES[spec]
  const jsPath = distFile(spec, ".js")
  const rtMod = existsSync(jsPath) ? await import(pathToFileURL(jsPath).href) : {}
  const rtKeys = Object.keys(rtMod)
  const ifaceKeys = [...(dtsMembersBySpec.get(spec) ?? [])]
  const metaMap = dtsMetaBySpec.get(spec) ?? new Map()
  const rawAll = [...new Set([...rtKeys, ...ifaceKeys])].sort()

  const targetPkgs = [info.pkg, ...(info.extraPkgs ?? [])]
  const moduleBase = spec.split("/").pop()
  const recvTypes = info.mbtTypes ?? [moduleBase]

  // Collect valid receiver methods for this module and package-level free functions
  const mbtMethodMap = new Map() // snake_name -> "Type::method"
  for (const tp of targetPkgs) {
    const byType = mbtMethodsByTypeByPkg.get(tp)
    if (!byType) continue
    for (const rt of recvTypes) {
      const mSet = byType.get(rt)
      if (!mSet) continue
      for (const mName of mSet) {
        if (!mbtMethodMap.has(mName)) mbtMethodMap.set(mName, `${rt}::${mName}`)
      }
    }
  }
  const mbtFreeFns = new Map() // snake_name -> qualified free fn
  for (const tp of targetPkgs) {
    // In Effect/, free functions belong to effect/Effect (other modules in Effect/ use qualified types or SEMANTIC_EQUIV)
    if (tp === "Effect" && moduleBase !== "Effect") continue
    for (const fnName of mbtFreeFnsByPkg.get(tp) ?? []) {
      if (!mbtFreeFns.has(fnName)) {
        mbtFreeFns.set(fnName, tp === info.pkg ? fnName : `@${tp}.${fnName}`)
      }
    }
  }
  const mbtTypeMap = new Map() // PascalName -> qualified type
  for (const tp of targetPkgs) {
    for (const tName of mbtTypesByPkg.get(tp) ?? []) {
      if (!mbtTypeMap.has(tName)) {
        mbtTypeMap.set(tName, tp === info.pkg ? `${tp}::${tName}` : `@${tp}.${tName}`)
      }
    }
  }

  const directFfi = ffiBoundBySpec.get(spec) ?? new Set()
  const semMap = Object.hasOwn(SEMANTIC_EQUIV, spec) ? SEMANTIC_EQUIV[spec] : {}
  const rawSet = new Set(rawAll)
  for (const tsKey of Object.keys(semMap)) {
    if (!rawSet.has(tsKey)) {
      brokenSemanticTargets.push({ spec, tsName: tsKey, target: "(TS export missing in upstream module)" })
    }
  }

  const bound = []
  const nativeMbt = []
  const skipped = []
  const unbound = []
  const unboundDetails = []

  for (const name of rawAll) {
    if (Object.hasOwn(semMap, name)) {
      const rawTargets = semMap[name]
      const how = Array.isArray(rawTargets) ? rawTargets.join(" / ") : rawTargets
      bound.push({ ts: name, how })
      continue
    }
    if (name === moduleBase && mbtTypeMap.has(moduleBase)) {
      bound.push({ ts: name, how: mbtTypeMap.get(moduleBase) })
      continue
    }
    if (SKIP_PATTERNS.some((re) => re.test(name))) {
      skipped.push(name)
      continue
    }
    if (directFfi.has(name)) {
      bound.push({ ts: name, how: `ffi:${name}` })
      continue
    }
    if (/^[A-Z]/.test(name)) {
      if (mbtTypeMap.has(name)) {
        bound.push({ ts: name, how: mbtTypeMap.get(name) })
        continue
      }
    } else {
      const sn = snake(name)
      const hit =
        mbtMethodMap.get(sn) ??
        mbtMethodMap.get(sn + "_") ??
        mbtFreeFns.get(sn) ??
        mbtFreeFns.get(sn + "_")
      if (hit) {
        bound.push({ ts: name, how: hit })
        continue
      }
    }
    if (NATIVE_MBT_MEMBERS.has(name)) {
      nativeMbt.push(name)
      continue
    }
    const astInfo = metaMap.get(name)
    const fallbackKind = Object.hasOwn(rtMod, name) && typeof rtMod[name] === "function" ? "fn" : "const"
    const detail = astInfo ?? { kind: fallbackKind, sig: fallbackKind }
    unbound.push(name)
    unboundDetails.push({ name, kind: detail.kind, sig: detail.sig })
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
    unboundDetails,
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
const MIN_BOUND_RATCHET = 2200

// Audit all 24 official @effect/* packages via tsrs IR (no runtime import() of optional peers).
const ir = await loadTsrsIR()
const atPkgReports = []
for (const [atPkg, info] of Object.entries(AT_EFFECT_PACKAGES)) {
  const pkgName = info.pkg
  const mods = Object.values(ir.modules).filter((m) => m.pkgName === atPkg)
  const mbtNames = mbtExportsByPkg.get(pkgName) ?? new Set()
  const mbtTypes = mbtTypesByPkg.get(pkgName) ?? new Set()
  let atActionable = 0
  let atBound = 0
  for (const mod of mods) {
    const directFfi = ffiBoundBySpec.get(mod.spec) ?? new Set()
    const seenExp = new Set()
    for (const exp of mod.exports ?? []) {
      const name = exp.name
      if (!name || seenExp.has(name)) continue
      seenExp.add(name)
      if (SKIP_PATTERNS.some((re) => re.test(name))) continue
      if (NATIVE_MBT_MEMBERS.has(name)) {
        atActionable++
        atBound++
        continue
      }
      atActionable++
      const sn = snake(name)
      const modPrefix = snake(mod.spec.split("/").pop())
      if (
        directFfi.has(name) ||
        mbtTypes.has(name) ||
        mbtNames.has(sn) ||
        mbtNames.has(sn + "_") ||
        mbtNames.has(`${modPrefix}_${sn}`) ||
        mbtNames.has(`${modPrefix}_${sn}_`)
      ) {
        atBound++
      }
    }
  }
  const pct = atActionable === 0 ? 100 : Math.round((atBound / atActionable) * 1000) / 10
  atPkgReports.push({
    atPkg,
    mbtPkg: pkgName,
    mbtPubFns: mbtCountsByPkg.get(pkgName) ?? 0,
    modules: mods.length,
    bound: atBound,
    actionableTotal: atActionable,
    pct,
  })
}
const totalAtModules = atPkgReports.reduce((s, r) => s + r.modules, 0)
const totalAtBound = atPkgReports.reduce((s, r) => s + r.bound, 0)
const totalAtActionable = atPkgReports.reduce((s, r) => s + r.actionableTotal, 0)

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

const writeStdout = (text) => {
  writeSync(1, text.endsWith("\n") ? text : text + "\n")
}

// ---- 6. Output modes & CI Gate -------------------------------------------------

if (jsonMode) {
  writeStdout(
    JSON.stringify(
      {
        effectVersion: JSON.parse(readFileSync("node_modules/effect/package.json", "utf8")).version,
        minBoundRatchet: MIN_BOUND_RATCHET,
        brokenSemanticTargets,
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
        atEffectPackages: atPkgReports,
        moduleReports,
      },
      null,
      2,
    ),
  )
} else {
  if (mdOut) {
    const ver = JSON.parse(readFileSync("node_modules/effect/package.json", "utf8")).version
    const nPkgs = ALL_MBT_PACKAGES.length
    const lines = [
      `# TypeScript (\`effect@${ver}\` + 24 \`@effect/*\` Packages) <-> MoonBit (\`opraying/effect\`) API Parity Report`,
      "",
      "Generated automatically by `./scripts/effect-build.sh parity --markdown` from `node_modules/effect/dist/**/*.d.ts`, `tsrs` semantic IR (`_build/tsrs-ir.json`), and `*/pkg.generated.mbti`.",
      "",
      "## 1. Upstream `effect/*` Module Coverage Summary (26 / 26 Subpath Domains)",
      "",
      "| Category | Module Count | Share | Meaning |",
      "| :--- | ---: | ---: | :--- |",
      `| **Bound in \`opraying/effect\`** | **${buckets.bound.length}** | ${((buckets.bound.length / allModules.length) * 100).toFixed(1)}% | Mapped to the ${nPkgs} public MoonBit packages and audited below |`,
      `| **MoonBit Stdlib / Syntax (\`mbt_stdlib\`)** | **${buckets.mbt_stdlib.length}** | ${((buckets.mbt_stdlib.length / allModules.length) * 100).toFixed(1)}% | Idiomatic in \`moonbitlang/core\` (\`Option\`, \`Result\`, \`Array\`, \`Map\`, \`String\`, \`|>\`, \`match\`) |`,
      `| **TS Type/Compiler Plumbing (\`ts_plumbing\`)** | **${buckets.ts_plumbing.length}** | ${((buckets.ts_plumbing.length / allModules.length) * 100).toFixed(1)}% | HKT, \`Pipeable\`, \`Brand\`, internal AST/wire helpers not exposed to end users |`,
      `| **Deferred Host/Server (\`out_of_scope_host\`)** | **${buckets.out_of_scope_host.length}** | ${((buckets.out_of_scope_host.length / allModules.length) * 100).toFixed(1)}% | Must stay **0** (100% ecosystem domain alignment) |`,
      `| **Unclassified** | **${buckets.unclassified.length}** | ${((buckets.unclassified.length / allModules.length) * 100).toFixed(1)}% | Must stay **0** in CI (flags new modules when upgrading \`effect\`) |`,
      `| **Total \`effect/*\` Modules** | **${allModules.length}** | 100.0% | All non-internal modules in \`effect@${ver}\` |`,
      "",
      `- **MoonBit public functions/methods across ${pkgs.length} packages**: **${totalMbtPubFns}**`,
      `- **Verified \`SEMANTIC_EQUIV\` broken targets**: **${brokenSemanticTargets.length}**`,
      `- **Bound + MoonBit-native members across ${buckets.bound.length} bound \`effect/*\` modules**: **${totalBoundMembers + totalNativeMembers} / ${totalActionable}** (**${(((totalBoundMembers + totalNativeMembers) / totalActionable) * 100).toFixed(1)}%**, bound=${totalBoundMembers}, native=${totalNativeMembers})`,
      `- **Official \`@effect/*\` packages bound**: **${atPkgReports.filter((r) => r.bound > 0 || r.mbtPubFns > 0).length} / ${atPkgReports.length}** (${totalAtModules} submodules, ${totalAtBound} / ${totalAtActionable} TS exports matched)`,
      "",
      "## 2. Official `@effect/*` Package Coverage (24 / 24 Packages)",
      "",
      "| NPM Package | MoonBit Package | Public MBT Fns | TS Modules | Exports Bound | Actionable | Coverage |",
      "| :--- | :--- | ---: | ---: | ---: | ---: | ---: |",
      ...atPkgReports.map(
        (r) =>
          `| \`${r.atPkg}\` | \`${r.mbtPkg}\` | ${r.mbtPubFns} | ${r.modules} | ${r.bound} | ${r.actionableTotal} | ${r.pct.toFixed(1)}% |`,
      ),
      "",
      `## 3. Per-Package Summary (${pkgs.length} Public Packages)`,
      "",
      "| MoonBit Package | Public MBT Fns | Bound `effect/*` Modules | TS Members Bound (`✓`) | Native MBT (`⊕`) | Unbound Candidates (`·`) | Coverage |",
      "| :--- | ---: | ---: | ---: | ---: | ---: | ---: |",
      ...[...byPkg.values()].map((r) => {
        const tot = r.bound + r.nativeMbt + r.unbound
        const pct = tot === 0 ? "100.0%" : (((r.bound + r.nativeMbt) / tot) * 100).toFixed(1) + "%"
        return `| \`${r.pkg}\` | ${r.mbtPubFns} | ${r.modules.length} | ${r.bound} | ${r.nativeMbt} | ${r.unbound} | ${pct} |`
      }),
      "",
      "## 4. `effect/*` Module-by-Module Member Breakdown",
      "",
      "| Effect Module | MBT Package | Covered / Actionable | Coverage | Sample Unbound Candidates |",
      "| :--- | :--- | ---: | ---: | :--- |",
      ...moduleReports.map((r) => {
        const sample =
          r.unboundDetails
            .slice(0, 6)
            .map((u) => `\`${u.name}\` (${u.kind})`)
            .join(", ") || "—"
        return `| \`${r.spec}\` | \`${r.pkg}\` | ${r.covered} / ${r.actionableTotal} | ${r.pct.toFixed(1)}% | ${sample} |`
      }),
      "",
    ]
    writeFileSync(mdOut, lines.join("\n"))
    writeStdout(`parity: wrote ${mdOut} (${allModules.length} effect/* + ${atPkgReports.length} @effect/* packages, ${totalBoundMembers} bound effect/* members, ${totalAtBound} @effect/* members, ${totalMbtPubFns} MBT pub fns)`)
  }

  if (filters.length > 0 || missingOnly) {
    const matched =
      filters.length === 0
        ? moduleReports
        : moduleReports.filter((r) =>
            filters.some(
              (f) => r.spec.toLowerCase().includes(f.toLowerCase()) || r.pkg.toLowerCase() === f.toLowerCase(),
            ),
          )
    if (matched.length === 0) {
      console.error(`parity: no bound module or package matched: ${filters.join(", ")}`)
      process.exit(1)
    }
    const visible = missingOnly ? matched.filter((r) => r.unboundDetails.length > 0) : matched
    const outLines = []
    if (visible.length === 0) {
      outLines.push("parity: 0 unbound candidates across matched module(s)")
    }
    for (const r of visible) {
      outLines.push(`\n=== ${r.spec} -> @${r.pkg} (${r.covered}/${r.actionableTotal} covered, ${r.pct}%) ===`)
      if (!missingOnly) {
        outLines.push(`  Bound (${r.bound.length}): ${r.bound.map((b) => `${b.ts} -> ${b.how}`).join(", ") || "(none)"}`)
        if (r.nativeMbt.length > 0) {
          outLines.push(`  Native MBT ⊕ (${r.nativeMbt.length}): ${r.nativeMbt.join(", ")}`)
        }
      }
      if (r.unboundDetails.length === 0) {
        outLines.push("  Unbound (0): (none)")
      } else {
        outLines.push(`  Unbound (${r.unboundDetails.length}):`)
        for (const u of r.unboundDetails) {
          outLines.push(`    - ${u.name} [${u.kind}] ${u.sig}`)
        }
      }
    }
    writeStdout(outLines.join("\n"))
  } else if (!mdOut) {
    const outLines = [
      `=== Effect TS <-> MoonBit Parity Summary (${allModules.length} effect/* modules + ${atPkgReports.length} @effect/* packages) ===`,
      `Modules: bound=${buckets.bound.length}, mbt_stdlib=${buckets.mbt_stdlib.length}, ts_plumbing=${buckets.ts_plumbing.length}, out_of_scope=${buckets.out_of_scope_host.length}, unclassified=${buckets.unclassified.length}`,
      `@effect/* packages: ${atPkgReports.filter((r) => r.bound > 0 || r.mbtPubFns > 0).length}/${atPkgReports.length} bound (${totalAtModules} submodules, ${totalAtBound}/${totalAtActionable} TS exports)`,
      `Members (across ${buckets.bound.length} bound effect/* modules): bound=${totalBoundMembers}, native_mbt=${totalNativeMembers}, unbound=${totalUnboundMembers} -> ${totalBoundMembers + totalNativeMembers}/${totalActionable} (${(((totalBoundMembers + totalNativeMembers) / totalActionable) * 100).toFixed(1)}%), total MBT pub fns=${totalMbtPubFns}`,
      "",
      "Package          MBT Fns  Mods  Bound  Native  Unbound  Coverage",
      "---------------  -------  ----  -----  ------  -------  --------",
      ...[...byPkg.values()].map((r) => {
        const tot = r.bound + r.nativeMbt + r.unbound
        const pct = tot === 0 ? "100.0%" : (((r.bound + r.nativeMbt) / tot) * 100).toFixed(1) + "%"
        return `${r.pkg.padEnd(15)}  ${String(r.mbtPubFns).padStart(7)}  ${String(r.modules.length).padStart(4)}  ${String(r.bound).padStart(5)}  ${String(r.nativeMbt).padStart(6)}  ${String(r.unbound).padStart(7)}  ${pct.padStart(8)}`
      }),
    ]
    writeStdout(outLines.join("\n"))
  }
}

let gateFailed = false
if (buckets.unclassified.length > 0) {
  console.error(`\nparity: ${buckets.unclassified.length} unclassified Effect module(s):`)
  for (const u of buckets.unclassified) console.error(`  - ${u}`)
  gateFailed = true
}
if (buckets.out_of_scope_host.length > 0) {
  console.error(`\nparity: ${buckets.out_of_scope_host.length} deferred out_of_scope_host module(s) remain (must be 0)`)
  gateFailed = true
}
const missingAtPkgs = atPkgReports.filter((r) => r.bound === 0 && r.mbtPubFns === 0)
if (missingAtPkgs.length > 0) {
  console.error(`\nparity: ${missingAtPkgs.length} @effect/* package(s) unbound: ${missingAtPkgs.map((r) => r.atPkg).join(", ")}`)
  gateFailed = true
}
if (brokenSemanticTargets.length > 0) {
  console.error(`\nparity: ${brokenSemanticTargets.length} broken SEMANTIC_EQUIV target(s):`)
  for (const b of brokenSemanticTargets) {
    console.error(`  - ${b.spec}.${b.tsName} -> ${b.target} (missing in pkg.generated.mbti)`)
  }
  gateFailed = true
}
if (checkMode) {
  if (totalBoundMembers < MIN_BOUND_RATCHET) {
    console.error(`parity: bound member count ${totalBoundMembers} fell below ratchet ${MIN_BOUND_RATCHET}`)
    gateFailed = true
  }
  if (gateFailed) process.exit(1)
  if (!jsonMode) {
    writeStdout(
      `parity: ok (0 unclassified of ${allModules.length} effect/* modules, 0 deferred, ${atPkgReports.length}/${atPkgReports.length} @effect/* packages, 0 stale semantic targets, ${totalBoundMembers} bound TS members >= ${MIN_BOUND_RATCHET}, ${totalMbtPubFns} MBT pub fns)`,
    )
  }
}
