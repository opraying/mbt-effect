# opraying/effect

Effect (TypeScript, v4) for MoonBit. MoonBit compiles to JavaScript, and an `@Effect.Effect[A, E, R]` **is** an Effect v4 object with statically checked value (`A`), error (`E`), and capability requirements (`R`). There is no second runtime.

It is built for applications where MoonBit and TypeScript are both first-party languages: MoonBit code owns the entire `effect@4.1.5` and `@effect/*@4.1.5` ecosystem without a line of glue TypeScript, and the build is `mbt -> js + d.ts`.

## Platform requirements

- **MoonBit (`moon` / `moonc` v0.10.20)** with the JS backend (`supported_targets = "js"`)
- **Node.js 22+** or **Bun** to run compiled JS and install npm `effect@4.1.5` / `@effect/*` packages
- **Hermes bytecode compiler (`hermesc`, optional)**: via `$HERMESC`, `$HERMES_KIT_DIR/bin/hermesc`, or `PATH` for `.hbc` v100 emission

## Quick Start

### Using `opraying/effect` as a consumer

Add `opraying/effect` in `moon.mod` (or resolve an unpacked SDK tarball via `moon.work`), and ensure `effect` (`4.1.5`) is installed in your JS host `node_modules/`:

```
// moon.mod
import {
  "opraying/effect@0.3.0",
}
```

```
// moon.pkg
import {
  "opraying/effect/Effect",
  "opraying/effect/FileSystem",
  "opraying/effect/Schema",
}
pkgtype(kind: "executable")
supported_targets = "js"
```

Run an included example or scaffold a new runnable app under `examples/`:

```bash
moon run examples/app --target js
moon run examples/combinators --target js
./scripts/new-app.sh my-app
```

### Contributing to this repository

```bash
direnv allow                        # or: nix develop
./scripts/effect-build.sh setup     # bun install --frozen-lockfile (npm fallback)
./scripts/effect-build.sh generate  # gen-effect + gen-schema + gen-service
./scripts/effect-build.sh check     # one 0-warning moon check --deny-warn --target js
./scripts/effect-build.sh test      # debug runtime test suite (add --release for release ABI)
./scripts/effect-build.sh example   # app, workbench, combinators, module + tsc
./scripts/test-sdk-consumer.sh      # unpack _release/effect-0.3.0.tar.gz and verify consumer build
./scripts/ci.sh                     # full pre-PR / release gate
```

## Habits

Idiomatic MoonBit patterns across the `opraying/effect` ecosystem (exercised live in [`examples/combinators`](examples/combinators/main.mbt) and [`examples/app`](examples/app/main.mbt)):

```mbt nocheck
// 1. Derive schemas (`gen-schema`) and services/environments (`gen-service`)
/// @schema
pub(all) struct Note { id : Int; title : String; done : Bool; tags : Array[String] }

/// @service
pub struct Store { load : (String) -> @Effect.Effect[Array[Note], AppError, @Effect.NoEnv] }

/// @env
pub struct AppEnv { fs : @Effect.Provided[@FileSystem.FileSystem]; store : @Effect.Provided[Store] }

suberror AppError { Busy; Storage(String); Corrupt(String) }

// 2. Direct-style `@Effect.gen` with postfix `.bind*` and polymorphic `ToDuration` / `ToDateTimeInput` / `ToByteSize`
fn[R : @FileSystem.HasFileSystem] load_notes(path : String) -> @Effect.Effect[Array[Note], AppError, R] {
  @Effect.gen(g => {
    let fs = @FileSystem.file_system().bind(g)
    let text = fs.read_file_string(path).bind_map(g, e => Storage(e.to_string()))
    @Schema.from_json_string(@Schema.array_of(note_schema()))
      .decode(text)
      .bind_map(g, e => Corrupt(e.to_string()))
  })
}

// 3. Retry with `@Schedule.Schedule`, polymorphic durations, and `Int32` data-record getters
let retried = load_notes("/data/notes.json")
  |> @Schedule.retry(@Schedule.Schedule::recurs(3).spaced("250 millis").while_input(e => e is Busy))

let dur = @Effect.Duration::millis(125_450).parts()             // Int32 getters: minutes=2, seconds=5, millis=450
let utc = @Data.DateTime::from_utc(@Data.Utc::from_epoch_millis(1736944200000.0)).to_parts_utc() // year=2025, month=1, day=15

// 4. Scoped `FileSystem.File` handles & typed `DirectoryEntry`
fn[R : @FileSystem.HasFileSystem + @Effect.HasScope] write_and_stat(
  path : String,
) -> @Effect.Effect[(@FileSystem.Type, Int64), @FileSystem.PlatformError, R] {
  @Effect.gen(g => {
    let fs = @FileSystem.file_system().bind(g)
    let f = fs.open_(path, flag="w+").bind(g)
    f.write_all(b"effect-v4").bind(g)
    let info = f.stat().bind(g)
    (info.type_(), info.size().to_int64())
  })
}

// 5. Stream callback bridge & TypeScript interop (`gen-dts` emits zero-`any` `.d.ts`)
let stream : @Stream.Stream[String, @Effect.NoError, @Effect.NoEnv] =
  @Stream.Stream::callback(fn(q) { q.offer_single("hello"); q.end() })
```

## What is typed, and how

| | TypeScript | MoonBit |
| --- | --- | --- |
| `A`, single `E` | inferred | inferred in bodies; declared in the return type of a top-level function |
| `E1 \| E2` | inferred union | one `suberror` (`bind_map`, `map_error`) or the open `Error` |
| `R1 \| R2` | inferred union | `fn[R : HasDb + HasLog]`; missing and unused bounds are compiler diagnostics, `infer-env` applies them |
| providing | `Exclude<R, S>` | `Layer` with a proof closure (or zero-boilerplate `@Effect.Provided[S]` for single services); `NoEnv` is the only `R` that runs |
| schema & service | runtime combinators | derived by `gen-schema` / `gen-service` from `/// @schema`, `/// @service`, `/// @env` and checked by `moonc` |

## Packages

61 public packages covering all **26/26** `effect@4.1.5` subpath domains and all **24/24** official `@effect/*@4.1.5` packages:

| Package | What |
| --- | --- |
| `Effect` | `Effect[A, E, R]`, `gen` (`bind*`, `widen`, `try_sync`), `tx`, `Exit`, `Cause`, `Duration` (`ToDuration`, `DurationPartsOut`), services & `UpstreamReference` (`ServiceTag`, `ReferenceTag`, `Provided[S]`, `RawRefValue`), `Layer` (`merge2..5`, `provide_merge`, `LayerMap`/`LayerRef`), `Span`, `TypedRcMap`, `RequestResolver`, `Scope`, `ManagedRuntime`. Zero dependency on `moonbitlang/core/async` |
| `Schema` | `Schema[T, Enc]` (`SchemaWith`, primitives, `int64`, `bytes_base64`/`hex`, refinements, `transform`, `array`, `nullable`, `tuple2..4`, `record_map`, `struct1..12`, `tagged_union`, `from_json_string`, sync codecs, JSON Schema) |
| `Schedule` | `Schedule[Out, In, E, R]` (`recurs`, `spaced`, `fixed`, `exponential`, `cron`, `while_input`, `tap`, `min`/`max`); `retry`, `retry_times`, `repeat`, `retry_or_else` |
| `State` | `Ref`, `Deferred`, `Queue`, `SubscriptionRef`, `SynchronizedRef`, `PubSub`, `Latch`, `Semaphore`, `FiberSet`, `FiberMap`, `Cache` (`cache_make_with_ttl`), `ScopedCache` (`TypedScopedCache`), `Pool` (`make_with_ttl`, `PoolTtlStrategy`, `Stats`), `TxRef` |
| `Stream` | `Stream[A, E, R]` (`grouped`, `tap`, `merge`, `debounce`, `paginate`, `unfold`, `callback`/`CallbackQueue`, `switch_map`, `from_pubsub`), `Sink[A, In, E, R]`, `Channel`, `to_pull` |
| `Atom` | Reactive state: `state`, `derived`, `family` (`Eq + Hash`), `debounce`, `AtomRef`, `Registry`, `runtime(layer)`, effect atoms and actions, `batch` |
| `Config` | `Config[T]`, `from_schema`, `ConfigProvider` (`from_map`, `from_json`, `from_dotenv_contents`, `from_env`, `nested`, `constant_case`) |
| `Observe` | `Clock`, `TestClock`, `Logger` & `LogLevel`, `Tracer` (`ExternalSpan`), `Metric` (`Counter`, `Gauge`, `Histogram`, `Frequency`), `prometheus_format` (`metric_name_mapper?`), `otlp_json_layer` |
| `FileSystem` | `FileSystem` service (30 generated methods incl. `open_`, `stream`, `sink`, `watch(on_ready?)`, `utimes`), `File` handle (`read_bytes`, `read_alloc`, `write`, `write_all`, `seek`, `sync`, `stat`, `truncate`), `DirectoryEntry` (`Type`), `SeekMode`, `ToByteSize`, `PlatformError`, in-memory `memory` layer |
| `Path` | `Path` service (14 generated methods + `format`), portable POSIX implementation |
| `Process` | `ChildProcessSpawner` (`exit_code -> Int32`), `Command`, `ChildProcessHandle`, `mock_spawner` |
| `Persistence` | `KeyValueStore` (`get_bytes`, `set_bytes`, `modify_bytes`) + `SchemaStore[T]` + `kvs_atom`, `CircuitBreaker`, `RateLimiter` (`AdaptiveConsumeResult`) |
| `Http` | `HttpClient`, `HttpClientRequest`, `HttpClientResponse`, `HttpServerResponse` (`status : Int32`), `HttpBody` (`tag`, `content_type`, `content_length`), `Headers`, `UrlParams`, `Cookies` (`SameSite`, `CookiePriority`) |
| `Rpc` | Schema-typed `Rpc[Req, Res, Err]` & `RpcStream`, `RpcGroup`, `RpcHandlers`, `RpcClient` |
| `HttpApi` | Fluent `Endpoint`, `ApiGroup`, `HttpApi` (`to_openapi_json`, `to_web_client`), `ApiClient`, `HttpApiSecurity` |
| `Sql` | `SqlClient` (`query`, `execute`, `stream`, `with_transaction`, SQLite statement compiler mock), `SqlSchema`, `Migrator`, `Identifier` |
| `Ai` | `LanguageModel`, stateful multi-turn `Chat`, `EmbeddingModel`, `Prompt`, `Tool`, `Toolkit` (`PreliminaryBuffer` enum), `ToolHandlers`, typed `*Part` getters |
| `Mcp` | `McpServer` (`toolkit_layer`, `resource_layer`) & JSON-RPC `McpClient` (`make_test_client`, `call_tool_text`, `read_resource_text`) |
| `Workflow` | Durable `Workflow[Payload, Ok, Err]`, journaled `run_activity*`, `durable_sleep`, `DurableDeferred`, `WorkflowEngine` |
| `EventLog` | Schema-backed `EventDef`, `EventGroup`, `EventJournal`, and `EventLog` projections |
| `Cluster` | Virtual actor `Entity` over `@Rpc.RpcGroup`, `Sharding`, `RunnerAddress` (`port : Int32`), `ShardId` (`id : Int32`), `test_runner_layer_async` |
| `Cli` | Typed `Flag`, `Argument`, `Command` (`make0..3`, `with_subcommands`, `run_with_args`), `Prompt` validators |
| `Encoding` | `Base64`, `Base64Url`, `Hex`, `Toml`, `Yaml`, `Ini`, `Json5`, `Jsonc`, `Csv`, streaming `Ndjson` (`ndjson_{encode,decode}_bytes`), and `Sse` |
| `Crypto` | WebCrypto `Digest`, `Mac` (HMAC), `Aead` (AES-256-GCM), `Signature`, `SecureRandom`, `Kdf` |
| `Jose` | Schema-typed JOSE `Jwt` / `Jwk` (`JwtSecretKey`, `generate_hs256_key`, `import_hs256_secret`, `jwt_sign`, `jwt_verify`), `Jwks`, `Jws`, `Jwe` (`effect/jose/*`) |
| `Socket` | Scoped `Socket` (`reader`, `writer`, `mock_duplex`), `SocketError`, `DatagramSocketError`, and `WebSocketConstructor` layers |
| `GraphQL` | Schema-typed `query`, `mutation`, `subscription`, `GraphQLGroup`, `GraphQLClient`, `GraphQLProtocol`, batched `Resolver` |
| `Protobuf` | Binary `ProtobufWriter`, `ProtobufReader`, `DescriptorRegistry`, `MessageDescriptor`, and `ProtobufMessage` (`encode_schema`, `decode_schema`) |
| `Data` | RFC 6902 `JsonPatch` & RFC 6901 `JsonPointer`, `Cron`, `SemVer` & `SemVerRange`, `DateTime` (`Utc`, `Zoned`, `TimeZone`, `ToDateTimeInput`, `PartsWithWeekday` `Int32` getters) |
| `Testing` | Schema-driven property testing `Arbitrary[A]` (`from_schema`, `sample`, `check`), `TestConsole` (`with_test_console`, `log_lines`), `TestClock` |
| `DevTools` | `devtools_websocket_layer` and `devtools_socket_layer_async` (`effect/devtools/*`) |
| `Providers` | `Redacted[T]`, `Stdio`, `Terminal`, `PlatformServices` |
| `Chat`, `Net`, `Workers` | `effect/chat/*`, `effect/net/*` (`IpAddress`, `IpNetwork`, `HostPort`, `DomainName`, `Dns`, `AddressResolver`), `effect/workers/*` |
| `PlatformNode`, `PlatformBun`, `PlatformBrowser`, `OpenTelemetry`, `Vitest`, `AtomReact`, `AtomSolid`, `AtomVue` | Dedicated MoonBit packages for `@effect/platform-*`, `@effect/opentelemetry`, `@effect/vitest`, and `@effect/atom-{react,solid,vue}` |
| `SqlPg`, `SqlMysql2`, `SqlMssql`, `SqlClickhouse`, `SqlLibsql`, `SqlD1`, `SqlSqliteNode`, `SqlSqliteBun`, `SqlSqliteWasm`, `SqlSqliteDo`, `SqlSqliteRn` | Dedicated `@effect/sql-*` driver packages with typed `@Providers.Redacted[String]` config & `Layer[@Effect.Provided[@Sql.SqlClient], @Sql.SqlError, RIn]` builders |
| `AiOpenai`, `AiOpenaiCompat`, `AiAnthropic`, `AiOpenrouter`, `AiBedrock` | Dedicated `@effect/ai-*` provider packages with typed `client_layer`, `model_layer` (`@Ai.LanguageModel`), and `embedding_layer` |
| `Async` | Bridge to `moonbitlang/core/async`: `effect |> @Async.wait`, `from_async` |
| `Interop` | For MoonBit modules called from TypeScript: `_tag` errors (`tagged`), `JsError` |

Operations that live in another package than `Effect` are pipeline functions: `effect |> @Schedule.retry(policy)`, `effect |> @Async.wait`, `effect |> @Interop.tagged`.

## Examples

- [`examples/app`](examples/app) — pure-MoonBit application: schemas, files, atoms, a stream, a retried save, and a scoped session (runs on Node and bare 4-global Hermes VM)
- [`examples/workbench`](examples/workbench) — 16-package pure-MoonBit Holt rehearsal app (Config, TOML/NDJSON, KVS + CircuitBreaker, SQL, TxRef/Cache/PubSub, RPC, AI + MCP, Atom, Observe) bundled to Hermes bytecode v100
- [`examples/combinators`](examples/combinators) — 8-stage pure-MoonBit combinator cookbook (Effect, Stream, Schedule, Http, Cli, RequestResolver, Cache/Pool/Stats, Duration/DateTime `Int32` getters, `Ai.PreliminaryBuffer`, Node `FileSystem.File`)
- [`examples/module`](examples/module) — MoonBit module called from TypeScript: `dist/settings.js` + zero-`any` `dist/settings.d.ts` (12 multi-service exports) verified with `consumer.ts` under `tsc`

No TypeScript and no JavaScript is generated into the repository; `examples/module/consumer.ts` is the one hand-written TypeScript file, and CI checks that.

## Documentation

- [`BUILD.md`](BUILD.md) — unified CLI, forced recipes, schema/service/DTS codegen, DX reference, and SDK packaging
- [`AGENTS.md`](AGENTS.md) — repository layout, JS ABI & runtime invariants, forced recipes, and contributor rules
- [`scripts/TRANSLATOR.md`](scripts/TRANSLATOR.md) — authoritative generator contract (`tsrs-ir.mjs` v8, `gen-effect.mjs`, `gen-schema.mjs`, `gen-service.mjs`, `gen-dts.mjs`)
- [`CHANGELOG.md`](CHANGELOG.md) — release history and migration notes

## Status

`v0.3.0` — 61 public packages covering all 26 `effect@4.1.5` domains and all 24 official `@effect/*@4.1.5` packages via a single semantic generator (`scripts/gen-effect.mjs` + `scripts/tsrs-ir.mjs`), ABI-linted (`scripts/check-extern-abi.mjs`) with zero warnings on `moonc v0.10.20` and zero `@ffi.Js` leaks across public `.mbti` interfaces (393 auto-generated data-record getters across 150 handle types, 18 callback option fields, `ambiguous-getter-owner = 0`). The gate passes 256+ runtime tests in debug and `--release`, 95 type-inference cases, `infer-env`, all 4 examples (`app`, `workbench`, `combinators`, `module` + TypeScript `tsc`), consumer SDK tarball verification (`scripts/test-sdk-consumer.sh`), and bundles `examples/app` and `examples/workbench` into neutral IIFEs that run in a bare host (`console`, `setTimeout`, `TextEncoder`, `TextDecoder`) and compile to Hermes bytecode version 100 (validated, not executed).

## License

[Apache-2.0](LICENSE)
