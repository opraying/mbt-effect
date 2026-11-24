# effect (`mbt-effect`)

Effect for MoonBit: `opraying/effect`. MoonBit compiles to JavaScript, and an `@Effect.Effect[A, E, R]` **is** an Effect (TypeScript, v4) value with checked `A`, `E` and `R`. There is no second runtime.

It is for applications where MoonBit and TypeScript are both first-party languages: MoonBit code gets the whole of Effect without a line of TypeScript, and the build is `mbt -> js + d.ts`.

```mbt nocheck
/// @schema
struct Note { id : Int; title : String; done : Bool; tags : Array[String] }

suberror AppError { Busy; Storage(String); Corrupt(String) }

fn[R : @FileSystem.HasFileSystem] load(path : String) -> @Effect.Effect[Array[Note], AppError, R] {
  @Effect.gen(g => {
    let fs = @FileSystem.file_system().bind(g)
    let text = fs.read_file_string(path).bind_map(g, e => Storage(e.to_string()))
    @Schema.from_json_string(@Schema.array_of(note_schema()))
    .decode(text)
    .bind_map(g, e => Corrupt(e.to_string()))
  })
}

// Retry while the disk is busy; a pipeline carries the types.
save(notes) |> @Schedule.retry(@Schedule.Schedule::recurs(3).while_input(e => e is Busy))
```

`note_schema()` is written by `scripts/gen-schema.mjs` from the `/// @schema` line; `FileSystem` is the Effect service, its methods generated from `effect/FileSystem`; `R : HasFileSystem` is checked by the compiler and can be written for you by `infer-env`.

## Packages

| Package | What |
| --- | --- |
| `Effect` | `Effect[A, E, R]`, `gen` (direct style on `async fn`), `tx`, `Exit`, services & references (`ServiceTag`, `ReferenceTag`, `Provided[S]`), `Layer` (`merge`..`merge5`, `provide_merge`), `Scope`, `ManagedRuntime`. No dependency on `moonbitlang/async` |
| `Schema` | `Schema[T, Enc]` built in MoonBit: primitives, refinements (`non_empty`, `min_length`, `max_length`, `pattern`, `between`, `filter`), `transform`, `array`, `nullable`, `tuple2`/`tuple3`, `record_map`, `struct1..12`, `tagged_union`, `from_json_string`, JSON Schema |
| `Schedule` | `Schedule[Out, In, E, R]` (`recurs`, `spaced`, `exponential`, `cron`); `retry`, `retry_times`, `repeat` |
| `State` | `Ref`, `Deferred`, `Queue`, `SubscriptionRef`, `SynchronizedRef`, `PubSub`, `Latch`, `Semaphore`, `FiberSet`, `FiberMap`, `Cache`, `Pool`, `TxRef` |
| `Stream` | `Stream[A, E, R]` (`grouped`, `tap`, `merge`, `debounce`, `from_pubsub`), `Sink[A, In, E, R]`, `to_pull` |
| `Atom` | reactive state: `state`, `derived`, `family` (`Eq + Hash`), `debounce`, `AtomRef`, `Registry`, `runtime(layer)`, effect atoms and actions, `batch` |
| `Config` | `Config[T]`, `from_schema`, `ConfigProvider` (`from_map`, `from_json`, `from_dotenv_contents`, `from_env`, `nested`, `constant_case`) |
| `Observe` | `Clock`, `TestClock`, `Logger` & `LogLevel`, `Tracer` spans, `Metric` (`Counter`, `Gauge`, `Histogram`, `Frequency`), `prometheus_format` |
| `FileSystem` | the Effect FileSystem service (30 generated methods incl. `stream`, `sink`, `watch`, `utimes`), `PlatformError`, an in-memory implementation |
| `Path` | the Effect Path service (14 generated methods + `format`), portable POSIX implementation |
| `Process` | `ChildProcessSpawner` (generated), `Command`, `ChildProcessHandle`, `mock_spawner` |
| `Persistence` | `KeyValueStore` (generated) + `SchemaStore[T]` + `kvs_atom`, `CircuitBreaker`, `RateLimiter` |
| `Http` | `HttpClient`, `HttpClientRequest`, `HttpClientResponse`, `Headers`, `UrlParams`, schema-decoded JSON bodies |
| `Rpc` | schema-typed `Rpc[Req, Res, Err]` & `RpcStream`, `RpcGroup`, `RpcHandlers`, `RpcClient` |
| `HttpApi` | fluent `Endpoint`, `ApiGroup`, `HttpApi` (`to_openapi_json`, `to_web_client`), `ApiClient` |
| `Sql` | `SqlClient` (`query`, `execute`, `stream`, `with_transaction`, SQLite statement compiler mock), `SqlSchema`, `Migrator` |
| `Ai` | `LanguageModel`, stateful multi-turn `Chat`, `EmbeddingModel`, `Prompt`, `Tool`, `Toolkit`, `ToolHandlers` |
| `Mcp` | `McpServer` (`toolkit_layer`, `resource_layer`) & JSON-RPC `McpClient` (`make_test_client`, `call_tool_text`, `read_resource_text`) |
| `Workflow` | durable `Workflow[Payload, Ok, Err]`, journaled `run_activity*`, `durable_sleep`, `DurableDeferred`, `WorkflowEngine` |
| `EventLog` | schema-backed `EventDef`, `EventGroup`, `EventJournal`, and `EventLog` projections |
| `Cluster` | virtual actor `Entity` over `@Rpc.RpcGroup`, `Sharding`, `test_runner_layer_async` |
| `Cli` | typed `Flag`, `Argument`, `Command` (`make0..3`, `with_subcommands`, `run_with_args`) |
| `Encoding` | `Base64`, `Base64Url`, `Hex`, `Toml`, `Yaml`, `Ini`, `Json5`, `Jsonc`, `Csv`, streaming `Ndjson`, and `Sse` |
| `Observe` | structured `Clock`, `Logger`, `LogLevel`, `Tracer`, `Metric` (`Counter`, `Gauge`, `Histogram`, `Frequency`), `prometheus_format`, `otlp_json_layer` |
| `Crypto` | WebCrypto `Digest`, `Mac` (HMAC), `Aead` (AES-256-GCM), `Signature`, `SecureRandom` |
| `Jose` | schema-typed JOSE `Jwt` / `Jwk` (`JwtSecretKey`, `generate_hs256_key`, `import_hs256_secret`, `jwt_sign`, `jwt_verify`), `Jwks`, `Jws`, `Jwe` (`effect/jose/*`) |
| `Socket` | scoped `Socket` (`reader`, `writer`, `mock_duplex`) and `WebSocketConstructor` layers |
| `GraphQL` | schema-typed `query`, `mutation`, `subscription`, `GraphQLGroup`, `GraphQLClient` (`make`, `make_test`, `layer_test`, `execute`, `subscribe`), `GraphQLProtocol`, batched `Resolver` |
| `Protobuf` | binary `ProtobufWriter`, `ProtobufReader`, `DescriptorRegistry`, `MessageDescriptor`, and `ProtobufMessage` (`encode_schema`, `decode_schema`) |
| `Data` | RFC 6902 `JsonPatch` & RFC 6901 `JsonPointer`, `Cron`, `SemVer` & `SemVerRange`, `DateTime` (`Utc`, `Zoned`, `TimeZone`) |
| `Testing` | schema-driven property testing `Arbitrary[A]` (`from_schema`, `sample`, `check`), `TestConsole` (`with_test_console`, `log_lines`), `TestClock` |
| `DevTools` | `devtools_websocket_layer` and `devtools_socket_layer_async` (`effect/devtools/*`) |
| `Providers` | `Redacted[T]`, `Stdio`, `Terminal`, `PlatformServices` |
| `Chat`, `Net`, `Workers` | `effect/chat/*`, `effect/net/*` (`IpAddress`, `DomainName`, `Dns`), `effect/workers/*` (`Worker`, `WorkerRunner`, `Transferable`) |
| `PlatformNode`, `PlatformBun`, `PlatformBrowser`, `OpenTelemetry`, `Vitest`, `AtomReact`, `AtomSolid`, `AtomVue` | Dedicated MoonBit packages for `@effect/platform-*`, `@effect/opentelemetry`, `@effect/vitest`, and `@effect/atom-{react,solid,vue}` |
| `SqlPg`, `SqlMysql2`, `SqlMssql`, `SqlClickhouse`, `SqlLibsql`, `SqlD1`, `SqlSqliteNode`, `SqlSqliteBun`, `SqlSqliteWasm`, `SqlSqliteDo`, `SqlSqliteRn` | Dedicated `@effect/sql-*` driver packages with typed `@Providers.Redacted[String]` config & `Layer[@Effect.Provided[@Sql.SqlClient], @Sql.SqlError, RIn]` builders |
| `AiOpenai`, `AiOpenaiCompat`, `AiAnthropic`, `AiOpenrouter`, `AiBedrock` | Dedicated `@effect/ai-*` provider packages with typed `client_layer`, `model_layer` (`@Ai.LanguageModel`), and `embedding_layer` |
| `Async` | bridge to `moonbitlang/async`: `effect |> @Async.wait`, `from_async` |
| `Interop` | for MoonBit modules called from TypeScript: `_tag` errors (`tagged`), `JsError` |

Operations that live in another package than `Effect` are pipeline functions: `effect |> @Schedule.retry(policy)`, `effect |> @Async.wait`, `effect |> @Interop.tagged`.

## What is typed, and how

| | TypeScript | MoonBit |
| --- | --- | --- |
| `A`, single `E` | inferred | inferred in bodies; declared in the return type of a top-level function |
| `E1 \| E2` | inferred union | one `suberror` (`bind_map`, `map_error`) or the open `Error` |
| `R1 \| R2` | inferred union | `fn[R : HasDb + HasLog]`; missing and unused bounds are compiler diagnostics, `infer-env` applies them |
| providing | `Exclude<R, S>` | `Layer` with a proof closure; `NoEnv` is the only `R` that runs |
| schema of a type | computed from combinators | generated from the type, checked against it by the compiler |

## Layout

| Path | Role |
| --- | --- |
| `Effect/`..`AtomVue/`, `Async/`, `Interop/` | all **61** public packages covering 26/26 `effect@4.1.5` domains and 24/24 `@effect/*@4.1.5` packages (`internal/ffi` holds shared externs); generated code is split per package into `ffi.generated.mbt`, `types.generated.mbt`, and source-ordered `<mod>.generated.mbt` |
| `examples/app` | an application in MoonBit only: schemas, files, atoms, a stream, a retried save, a scoped session |
| `examples/workbench` | a 16-package pure-MoonBit Holt rehearsal app (Config, TOML/NDJSON, KVS + CircuitBreaker, SQL, TxRef/Cache/PubSub, RPC, AI + MCP, Atom, Observe) bundled to Hermes bytecode |
| `examples/combinators` | an 8-stage pure-MoonBit combinator cookbook (Effect, Stream, Schedule, Http, Cli, RequestResolver, Cache/Pool/Stats, Duration/DateTime getters, `Ai.PreliminaryBuffer`, Node `FileSystem.File`) |
| `examples/module` | a MoonBit module used from TypeScript: `settings.js` + `settings.d.ts` (12 multi-service exports), and `consumer.ts` |
| `tests/inference` | 95 cases of what type inference does and does not do, each with its expected outcome |
| `tests/schema_derive`, `tests/infer-env` | fixtures of `gen-schema` (`struct`, `enum`, `suberror`) and of the infer-env self-test |
| `scripts/` | `effect-build.sh` (one CLI), `ci.sh`, `tsrs-ir.mjs`, `gen-effect.mjs`, `stamp-handwritten-docs.mjs`, `check-parity.mjs`, and the generators |
| `BUILD.md` | build, codegen, TypeScript parity audit, and MoonBit DX / type-conversion guide |

## Quick start

```bash
direnv allow                       # or: nix develop
./scripts/effect-build.sh setup    # npm install: effect, typescript, rolldown
./scripts/effect-build.sh check    # one 0-warning moon check
./scripts/effect-build.sh test
./scripts/effect-build.sh example  # the app on Node; the module from TypeScript
./scripts/effect-build.sh hermes   # one IIFE -> bare-context run -> Hermes bytecode
./scripts/ci.sh                    # everything
```

The Hermes bytecode step needs `hermesc`: set `HERMESC=<path>` or `HERMES_KIT_DIR=<kit with bin/hermesc>`, or have it on `PATH`. Without one that step is skipped and says so.

Generators:

```bash
./scripts/effect-build.sh gen-schema <package-dir>              # /// @schema types -> schemas.generated.mbt
./scripts/effect-build.sh gen-service <package-dir>             # /// @service & /// @env -> services.generated.mbt
./scripts/effect-build.sh inspect <filter...>                   # tsrs-resolved TS IR for effect / @effect/*
./scripts/effect-build.sh dts <package-dir> <out.d.ts>          # a typed .d.ts for a module used from TypeScript
./scripts/effect-build.sh infer-env [--prune] [--structs] [path]
./scripts/effect-build.sh generated [--check]                   # every checked-in generated file (gen-effect + gen-schema + gen-service)
./scripts/effect-build.sh parity [--missing] [filter...]        # compare TypeScript effect/* & @effect/* vs 61 MoonBit packages
```

No TypeScript and no JavaScript is generated into the repository; `examples/module/consumer.ts` is the one hand-written TypeScript file, and CI checks that.

## Status

`v0.3.0` — 61 public packages covering all 26 `effect@4.1.5` domains and all 24 official `@effect/*@4.1.5` packages via a single semantic generator (`scripts/gen-effect.mjs` + `scripts/tsrs-ir.mjs`), ABI-linted (`scripts/check-extern-abi.mjs`) with zero warnings on `moonc v0.10.20` and zero `@ffi.Js` leaks across public `.mbti` interfaces (393 auto-generated data-record getters across 150 handle types, 18 callback option fields, `ambiguous-getter-owner = 0`). The gate passes 256 runtime tests in debug and `--release`, 95 type-inference cases, `infer-env`, all examples (`app`, `workbench`, `combinators`, `module` + TypeScript `tsc`), and bundles `examples/app` and `examples/workbench` into neutral IIFEs that run in a bare host (`console`, `setTimeout`, `TextEncoder`, `TextDecoder`) and compile to Hermes bytecode version 100 (validated, not executed). See `CHANGELOG.md` for release notes and migration guides; `AGENTS.md` has the invariants.
