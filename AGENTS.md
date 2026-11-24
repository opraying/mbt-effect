# effect (`mbt-effect`)

Effect (TypeScript, v4) for MoonBit: `opraying/effect`. MoonBit compiles **to JS**; an `Effect[A, E, R]` is the JavaScript Effect object itself with phantom type parameters. There is no MoonBit effect runtime in this repo and there must not be one.

The purpose: MoonBit and TypeScript are both first-party languages of one application. MoonBit code must own Effect **by itself**. The build is `mbt -> js + d.ts`; the JavaScript goes to Node, or through a bundler into Hermes bytecode.

Sibling conventions (flake, one unified script, forced recipes, 0-warning check, consumer SDK tarball) follow `mbt-js` / `mbt-objc2`. The design record, measurements, and cross-repo coordination docs live in the coordinator workspace (`mbt-platforms/mbt-effect/`), not here.

## Layout

| Path | Role |
| --- | --- |
| `internal/ffi/ffi.mbt` | Shared `extern "js"` declarations (`pub`, visible inside this module only) and the `Js` type. `#module("effect/Effect")` imports are tree-shakable named ESM imports |
| `Effect/` | `effect.mbt` (`delay`, `race`, `zip`, `tx`, `tx_retry`, `relax`, `timeout_or_fail`), `combinators.mbt`, `gen.mbt` (`gen`, `Gen::bind*`), `exit.mbt`, `error.mbt` (`UpstreamError`, `RawError`), `env.mbt` (`ServiceTag`, `ReferenceTag`, `UpstreamReference`, `RawRefValue`, `Provided[S]`), `layer.mbt` (`merge2..5`, `provide_merge`), `span_helpers.mbt` (`Span`, `LayerMap::unsafe_get`, `LayerRef::unsafe_get`), `rc_map_helpers.mbt` (`TypedRcMap`), `request_resolver.mbt`, `scope.mbt`, `runtime.mbt`. **No import of `moonbitlang/async` outside test files** |
| `Schema/` | `schema.mbt` (`Schema[T, Enc]`, `SchemaWith`, primitives, refinements, `transform`, `tuple2..4`, `record_map`, decode / encode, sync codecs), `records.mbt` (`field`, `slot`, `struct1..12`, `variant0..6`, `tagged_union`), `ffi.mbt` |
| `Schedule/`, `State/`, `Stream/` | `Schedule` (`cron`, `retry`, `repeat`, `retry_or_else`); `Ref`, `Deferred`, `Queue`, `SubscriptionRef`, `SynchronizedRef`, `PubSub`, `Latch`, `Semaphore`, `FiberSet`, `FiberMap`, `Cache` (`cache_make_with_ttl`), `ScopedCache` (`TypedScopedCache`), `Pool` (`make_with_ttl`, `PoolTtlStrategy`, `Stats`), `TxRef`; `Stream` + `Sink` + `Channel` + `CallbackQueue` + `to_pull` |
| `Atom/` | `atom.mbt` (`Atom[A, W]`, `state`, `derived`, `effect`, `family`, `debounce`, `AtomRef`, `AsyncResult`, `AtomRuntime`), `registry.mbt` (`Registry`, `batch`, `HasRegistry`), `ffi.mbt` |
| `Config/`, `Observe/` | `Config[T]` + `ConfigProvider`; `Clock`, `Logger`, `LogLevel`, `Tracer` (`ExternalSpan`), `Metric` (`Counter`, `Gauge`, `Histogram`, `Frequency`), `prometheus_format`, `otlp_json_layer` |
| `FileSystem/`, `Path/`, `Process/` | `file_system.generated.mbt` (30 generated members incl. `open_`, `stream`, `sink`, `watch`, `utimes`), `file.mbt` + `file_ffi.mbt` (`File`, `DirectoryEntry`, `SeekMode`), `byte_size.mbt` (`ToByteSize`), `memory.mbt`; `path.generated.mbt` + portable POSIX `Path`; `child_process_spawner.generated.mbt` (`ChildProcessSpawner`, `exit_code -> Int32`, `Command`, `mock_spawner`) |
| `Persistence/` | `key_value_store.generated.mbt` (`KeyValueStore::{get_bytes, set_bytes, modify_bytes}`, `SchemaStore[T]`, `kvs_atom`, `memory_layer`, `file_system_layer`), `CircuitBreaker`, `RateLimiter` |
| `Http/`, `Rpc/`, `HttpApi/` | `HttpClient`, `HttpClientRequest`, `HttpClientResponse`, `HttpServerResponse`, `HttpBody` (`body_helpers.mbt`), `Headers`, `UrlParams`, `Cookies`; schema-typed `Rpc` / `RpcStream` / `RpcGroup` / `RpcClient`; fluent `Endpoint`, `ApiGroup`, `HttpApi` (`to_openapi_json`, `to_web_client`), `ApiClient` |
| `Sql/`, `Ai/`, `Mcp/` | `SqlClient` (`query`, `execute`, `stream`, `with_transaction`, `mock_layer_async`), `SqlSchema`, `Migrator`; `LanguageModel`, multi-turn `Chat`, `EmbeddingModel`, `Prompt`, `Tool`, `Toolkit`, `preliminary_buffer.mbt` (`PreliminaryBuffer` enum), `ToolHandlers`; `McpServer`, `McpClient` |
| `Workflow/`, `EventLog/`, `Cluster/` | `Workflow`, `Activity`, `DurableClock`, `DurableDeferred`, `WorkflowEngine`; `EventDef`, `EventGroup`, `EventJournal`, `EventLog`; virtual actor `Entity`, `Sharding`, `RunnerAddress`, `ShardId`, `test_runner_layer_async` |
| `Cli/`, `Encoding/`, `Crypto/`, `Jose/`, `Socket/` | `Flag`, `Argument`, `Command`, `prompt_builders.mbt`; `Base64`, `Base64Url`, `Hex`, `Toml`, `Yaml`, `Ini`, `Json5`, `Jsonc`, `Csv`, streaming `Ndjson` (`ndjson_{encode,decode}_bytes`), `Sse`; WebCrypto `Digest`/`Mac`/`Aead`/`Signature`/`SecureRandom`; separate `Jose/` (`Jwt`, `Jwk`, `Jwks`, `Jws`, `Jwe`); duplex `Socket`, `SocketError`, `DatagramSocketError` |
| `GraphQL/`, `Protobuf/`, `Data/`, `Testing/`, `DevTools/` | Schema-typed GraphQL `Operation`/`Subscription`/`GraphQLGroup`/`GraphQLClient`/`GraphQLProtocol`/`Resolver`; binary `ProtobufWriter`/`ProtobufReader`/`DescriptorRegistry`/`ProtobufMessage`; `JsonPatch`, `JsonPointer`, `Cron`, `SemVer`/`SemVerRange`, `DateTime` (`Utc`, `Zoned`, `TimeZone`, `ToDateTimeInput`, `PartsWithWeekday`); schema-driven `Arbitrary`, `TestConsole`, `TestClock`; `DevTools/` |
| `Providers/` | `Redacted[T]`, `Stdio`, `Terminal`, `PlatformServices` |
| `Chat/`, `Net/`, `Workers/` | Expanded `effect/*` subpath domains (`effect/chat/*`, `effect/net/*`, `effect/workers/*`) completing 26/26 `effect@4.1.5` domain coverage |
| `Platform*/`, `OpenTelemetry/`, `Vitest/`, `Atom{React,Solid,Vue}/`, `Sql*/`, `Ai*/` | All 24 official `@effect/*@4.1.5` ecosystem packages generated via `tsrs` semantic IR (`gen-effect.mjs`): static `#module("@effect/...")` on 148 peer-free modules + lazy dynamic `import()` strictly on peer-dep modules & constant `Layer` exports, plus curated typed config/layer builders |
| `Async/` | `wait`, `wait_on`, `from_async`, `ready`, `dispose`: the only library package that imports `moonbitlang/async` |
| `Interop/` | `TaggedError`, `tagged` / `tagged_plain`, `JsError`, `decode_error` / `encode_error`: only for MoonBit modules called from TypeScript |
| `examples/app/`, `examples/workbench/`, `examples/combinators/` | 100% MoonBit applications (`app`: notes; `workbench`: 16-package Holt rehearsal; `combinators`: 8-stage combinator cookbook); `expected.txt` is their verified output |
| `examples/module/` | MoonBit module -> `dist/settings.js` + `dist/settings.d.ts` (12 multi-service exports); `consumer.ts` is the only hand-written TypeScript in the repo |
| `tests/inference/` | `prelude.mbt` + 95 `cases/*.mbt`, each with an `// expect:` header |
| `tests/schema_derive/`, `tests/service_derive/`, `tests/infer-env/`, `tests/phase9_verify/` | Fixtures for `gen-schema`, `gen-service`, `infer-env`, and end-to-end Phase 9–11 runtime/ABI verification |
| `scripts/` | `effect-build.sh`, `ci.sh`, `check-tree.sh`, `pack-sdk.sh`, `test-sdk-consumer.sh`, `new-app.sh`, `api-snapshot.sh`, `abi.mjs`, `check-extern-abi.mjs`, `check-ref-defaults.mjs`, `tsrs-ir.mjs`, `gen-effect.mjs`, `effect-manifest.mjs`, `stamp-handwritten-docs.mjs`, `gen-schema.mjs`, `gen-service.mjs`, `gen-dts.mjs`, `infer-env.mjs`, `check-inference.mjs`, `check-infer-env.mjs`, `check-bundle.mjs`, `check-parity.mjs`, `TRANSLATOR.md` |

## Invariants

- **No generated TypeScript or JavaScript, ever.** No glue module, no `package.json` `"imports"` alias, no contract written in TypeScript first. Generators write `.mbt` (and `gen-dts` a `.d.ts` into an ignored `dist/`). `check-tree.sh` and `ci.sh` fail on any `.ts` / `.js` / `.mts` / `.cjs` source other than `examples/module/consumer.ts`.
- **`#module` binds a named export as a function call, nothing else.** For a value that is not a function use, in this order: (1) a function export that gives the same thing; (2) for a service key, its string id through `ServiceTag`; (3) derivation (`SchemaRepresentation.fromRepresentation` for schema primitives, `layerOptions({})` for `AtomRegistry.layer`); (4) `Layer::unsafe_from_promise` with a literal `import()` in an inline extern. **Do not** inject text into the import clause through the export name of `#module`, although moonc pastes it verbatim.
- **Handles are `#external` types**; casts are `%identity`. `@ffi.Js` never appears in a public signature (`*.mbti`) of a library package.
- **Externs:** shared ones in `internal/ffi`, package-specific ones in that package's `ffi.mbt` (or `ffi.generated.mbt`), all named `ffi_*`. Application code (`examples/*`) never contains `extern "js"` (enforced by `scripts/check-tree.sh`).
- **A method can only be defined in the package of its type** (error 4059). An operation of package `P` on `@Effect.Effect` is a function whose first parameter is the effect, written for a pipeline: `effect |> @P.f(args)`. Keep the effect first.
- **Services are keyless.** The id of a service is `S::service_id()` of its `ServiceTag` impl; one impl per type is what makes a proof `Provided[S]` mean one slot of the context. A service of Effect or of TypeScript is an `#external` type with the id of its key. Do not add a public function that takes a key value. Same-shape services are one-field tuple structs.
- **There is no MoonBit-side environment value.** `Provided[S]` has no constructor and no value; proof functions are type-checked and never called (`ignore(proof)`). The one honest use of a bound is `let _cap : (R) -> Provided[S] = HasS::s_cap`.
- **An environment is a struct whose fields are all `@Effect.Provided[S]`**, with one `impl HasS` per field (derivable via `/// @env` + `gen-service`). Mark one that no proof constructs with `#warnings("-struct_never_constructed")`.
- **An effect that needs nothing is polymorphic in `R`; one that cannot fail is polymorphic in `E`.** `NoEnv` / `NoError` are for the places that need a concrete "nothing". A `NoEnv` value held in a `let` fits elsewhere through `relax`.
- **Type parameters that nothing constrains default to `Unit` with a warning.** A public function must not leave a parameter free in its *arguments* (that is why `Schema` has two parameters and `SchemaWith` is a separate type).
- **`let`-bound handles are monomorphic.** A layer, a schedule or a schema used at more than one type is a function. Atoms are the exception by nature: they are identities, define each once.
- **`gen` needs an expected type or a first bind with a concrete `E`.** Chain after a `gen` block with `|>`; a method chain and an un-annotated `let` do not infer. `e |> @Async.wait catch { … }` is ambiguous (warning 0051): write `@Async.wait(e) catch { … }`.
- **`gen` body: only `eff.bind*` / `g.bind*` may suspend.** Prefer postfix style (`eff.bind(g)` / `eff.bind_other(g) catch { ... }` / `eff.bind_ok(g)` / `eff.bind_map(g, f)`). A body is abandoned on interruption like a JS generator: resources go through `acquire_release` + `scoped`.
- **Never type a raw `Pull` or an endable `Queue.take` as `Effect[A, E, R]`** (the end is a `Cause.Done` in the failure channel): `Stream::to_pull` and `Queue::take` return options built in MoonBit.
- **JS ABI rules live in `scripts/abi.mjs` and `scripts/TRANSLATOR.md`, enforced by `scripts/check-extern-abi.mjs` (`./scripts/effect-build.sh extern-abi`).** NEVER place `Bool?`, `Unit?`, `Char?`, `Byte?`, `Int16?`, `UInt16?` (sentinel `None` is `-1` or `65536`, NOT `undefined`!), `Double?`, `Float?`, `#external?`, `T??` (boxed `{ $tag, _0 }`, throws on `undefined`), `Array[`, `ArrayView[`, `StringView`, `BytesView`, `Map[`, tuples, `Result[`, or `Json` in an `extern "js"` signature. Unboxed `String?` / `Int32?` / `Bytes?` / `FixedArray[T]?` cross as value-or-`undefined` (JS `null` decodes as `Some(null)`, so nullable outputs must check `@ffi.ffi_is_nullish`). Normalize `Int64` inputs with `@ffi.ffi_i64_out` (`BigInt.asIntN(64, x)`), `UInt` inputs with `@ffi.ffi_u32_out` (`>>> 0`), and untruncated JS numeric `Int32` returns with `@ffi.ffi_to_int32` (`| 0`).
- **Per-link `$tag` bundle boundary rule:** MoonBit assigns `suberror` `$tag` numbers globally per linked bundle. Never pass raw MoonBit `suberror` objects across independently linked JS bundles — always encode to tagged JS objects (`@Interop.tagged` / `encode_error`) at `pub` export boundaries and decode on entry.
- **Error decoder contract (`ffi_is_mbt_error`):** Error types flowing through Effect/Stream/Layer decoders (`decode_upstream`, `decode_error_raw`, `decode_error_or_upstream_raw`, etc.) MUST be MoonBit `suberror`s. `ffi_is_mbt_error` checks `Object.hasOwn(Object.getPrototypeOf(e), "$tag") && typeof p.$tag === "number" && !Object.hasOwn(e, "_tag")`.
- **Static `#module` + lazy `import()` duality on `@effect/*`:** 148 peer-free `@effect/*` modules use static `#module("@effect/...")` imports for callable functions; dynamic `import()` is reserved strictly for peer-dep modules and non-callable constant `Layer` exports (`0 unjustified` in `check-parity.mjs`).
- **Hermes & runtime verification scope:** Compiled to Hermes bytecode v100 and validated; executed on Node in a bare 4-global VM. `BigInt` (`BigInt.asIntN`), `WeakMap`-keyed causes, `Object.hasOwn`, and optional `catch` binding have not been executed on a Hermes VM (`hermes-kit` ships `hermesc`/`shermes` without runtime link libraries).
- **Compound `Cause[E]` WeakMap identity:** Multi-reason JS causes attach the original JS `Cause` via a GC-safe `WeakMap` keyed by `Cause[E]` object identity. Use `Cause::reasons` / `Cause::map` rather than reconstructing `Fail(e)`/`Die(d)`.
- **A record schema is `Struct` + `decodeTo(declare(guard), transform)`.** Keep the nullish check in `record` so Effect's `declare` guard handles `null` / `undefined` cleanly.
- **Atoms: write through `@Atom.batch`** when a derived atom reaches the written atom along two paths; an unobserved atom is dropped by the registry (`keep_alive()` or `mount`).
- **String order in MoonBit is by length first** (`String::compare`): sort paths with an explicit code-unit comparison.
- **`@Interop.tagged` decorates the JavaScript prototype of a constructor once**; the release-mode test run guards the "one class per constructor" assumption. Field names in `/^(_\d+|\$tag|_tag|toJSON|constructor|__proto__|then|toString|valueOf)$/` are refused by `gen-dts` and at run time.
- **Effect v4 names** (`catch`, `callback`, `forkChild`, `Context.Service`, `Layer.effect`; no `Layer.mapError`, no `Schedule.intersect`; `effect/reactivity/Atom`). Check `node_modules/effect/dist/*.d.ts` before binding anything new.
- **TypeScript is 7.x**: no `import ts from "typescript"`. The syntax tree is `typescript/unstable/ast`, programs come from `typescript/unstable/sync`.
- **MoonBit 0.10 details**: `resume`, `local`, `declare` and `is` cannot be parameter names; a first parameter named `self` makes an `extern` a method; FFI functions cannot be generic; `pub impl` and `#derive` on a `pub` type need `pub extend T with Trait::{m}` (warning 0079); `moon fmt` rewrites `Int` to `Int32`.
- **The host contract of a bundle** is measured by `check-bundle.mjs`: `console`, `setTimeout` (`clearTimeout`), `TextEncoder`, `TextDecoder`.

## Forced recipes (pick the closest row; do not invent moon loops)

| # | Situation | Command (run from repo root) | Forbidden substitutes |
| --- | --- | --- | --- |
| R1 | Inner loop: regenerate one package after a generator/manifest edit | `./scripts/effect-build.sh generate <Pkg> --with-deps` then `./scripts/effect-build.sh check` | `for p in …; generate $p`; `ci.sh` |
| R2 | Regenerate all checked-in generated files (`gen-effect` + `gen-schema` + `gen-service`) | `./scripts/effect-build.sh generate` then `./scripts/effect-build.sh check` | per-package generate loops; deleting `_build/tsrs-ir.json` first |
| R3 | Whole-module 0-warning check after any `.mbt` edit (no generate) | `./scripts/effect-build.sh check` | per-package `moon check` loop; whole `ci.sh` |
| R4 | Runtime tests (debug, or `--release` when JS object shape matters) | `./scripts/effect-build.sh test` / `./scripts/effect-build.sh test --release` | — |
| R5 | Tree, ABI, ref-default, inference & parity invariants | `./scripts/check-tree.sh` + `./scripts/effect-build.sh extern-abi` + `ref-defaults` + `inference` + `parity --signatures --check` | skipping `--check` after generator/ABI edits |
| R6 | PR / release gate (**once**, at the end) | `./scripts/ci.sh` (with `HERMESC` or `HERMES_KIT_DIR` set) | `ci.sh` after every file save |
| R7 | Consumer SDK tarball & unpacked consumer verification | `./scripts/effect-build.sh pack --check` and `./scripts/test-sdk-consumer.sh` | packing without `--check` before release |
| R8 | Missing / superfluous `R` bounds in application code | `./scripts/effect-build.sh infer-env --prune --structs [path]` | hand-editing dozens of `Has*` bounds |
| R9 | Anything under `examples/`, or `gen-dts.mjs` | `./scripts/effect-build.sh example` | skipping `consumer.ts` `tsc` check |
| R10 | Bundle host-global contract & Hermes bytecode v100 | `./scripts/effect-build.sh hermes` | claiming `.hbc` was executed on Hermes VM |
| R11 | Public API diff vs baseline (`0.3.0`) | `./scripts/api-snapshot.sh diff` (after `moon info --target js`) | — |
| R14 | Force regeneration bypassing IR cache (`_build/tsrs-ir.json`) | `./scripts/effect-build.sh generate --force` | `rm -rf _build` as the first move |
| R15 | Refresh `/// @schema` or `/// @service`/`/// @env` derived files only | `./scripts/effect-build.sh gen-schema <dir>` / `./scripts/effect-build.sh gen-service <dir>` | a full `gen-effect` regeneration |

## Do not

- Do **not** loop `for p in …; moon check "$p"` or `for p in …; generate "$p"`. `effect-build.sh check` is ONE `moon check --deny-warn --target js` process.
- Do **not** judge several failing packages with one `moon check`: it stops scheduling packages after the first failures. `check-inference.mjs` takes the plan from `moon check --dry-run` and runs each `moonc check` itself.
- Do **not** make any library package other than `Async` import `moonbitlang/async` or `Async` outside test files, and do not add `extern "js"` under `examples/`.
- Do **not** hand-edit `*.generated.mbt`, `examples/*/dist/`, or `pkg.generated.mbti`. Hand-written `pub fn` declarations must keep `- **Upstream**:` or `- **Extension**:` provenance tags (enforced by `check-parity.mjs --check`).
- Do **not** claim the Hermes bytecode was executed: the kit has a compiler, not a VM. The gate validates the header and runs the same bundle in a bare `vm` context.
- Do **not** keep machine-local paths or credentials in this repo: tools are found through `PATH` and environment variables (`HERMESC`, `HERMES_KIT_DIR`, `API_BASELINE_DIR`).

## Emitter & performance guardrails (ongoing development)

- **Write-if-changed**: `gen-effect.mjs`, `gen-schema.mjs`, and `gen-service.mjs` only write `*.generated.mbt` (and `moon.pkg`) when formatted content actually differs, preserving mtimes so warm `moon check` stays incremental.
- **IR cache & determinism**: `tsrs-ir.mjs` caches IR v8 at `_build/tsrs-ir.json` keyed on schema version and lockfile/package state; pass `--force` (R14) rather than deleting `_build/`.
- **Single-process `check`**: `effect-build.sh check` runs one `moon check --deny-warn --target js` invocation (never a shell loop).
- **Regression check**: After editing `scripts/{effect-build,ci,pack-sdk,check-tree,test-sdk-consumer,new-app}.sh` or `scripts/{tsrs-ir,gen-effect,gen-schema,gen-service,abi}.mjs`, run `../../mbt-platforms/verify-script-ux.sh` and `../../mbt-platforms/bench-platforms.py --only effect --compare ../../mbt-platforms/.bench/after-opt.json`.
- **Translator contract**: Every emitter or ABI rule change must stay synchronized with [`scripts/TRANSLATOR.md`](scripts/TRANSLATOR.md).
