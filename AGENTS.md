# effect (`mbt-effect`)

Effect (TypeScript, v4) for MoonBit: `opraying/effect`. MoonBit compiles **to JS**; an `Effect[A, E, R]` is the JavaScript Effect object itself with phantom type parameters. There is no MoonBit effect runtime in this repo and there must not be one.

The purpose (round 3): MoonBit and TypeScript are both first-party languages of one application. MoonBit code must own Effect **by itself**. The build is `mbt -> js + d.ts`; the JavaScript goes to Node, or through a bundler into Hermes bytecode.

Sibling conventions (flake, one unified script, forced recipes, 0-warning check) follow `mbt-js` / `mbt-objc2`. The design record, the measurements and the round documents live in the coordinator workspace (`mbt-platforms/mbt-effect/`: `DESIGN.md`, `ROUND3_*.md`, …), not here.

## Layout

| Path | Role |
| --- | --- |
| `internal/ffi/ffi.mbt` | The shared `extern "js"` declarations (`pub`, visible inside this module only) and the `Js` type. `#module("effect/Effect")` imports are tree-shakable named ESM imports |
| `Effect/` | `effect.mbt` (constructors, combinators, `delay`, `race`, `zip`, `tx`, `tx_retry`, `relax`), `gen.mbt` (`gen`, `Gen::bind*`), `exit.mbt`, `env.mbt` (`ServiceTag`, `ReferenceTag`, `Provided[S]`, `service`, `reference`, `provide_service*`, `provide_reference`), `layer.mbt` (`merge`..`merge5`, `provide_merge`), `scope.mbt`, `runtime.mbt`. **No import of `moonbitlang/async` outside its test files** |
| `Schema/` | `schema.mbt` (`Schema[T, Enc]`, `SchemaWith`, primitives, refinements `non_empty`/`min_length`/`max_length`/`pattern`/`between`/`int_between`/`positive`/`filter`, `transform`, `tuple2`/`tuple3`, `record_map`, decode / encode), `records.mbt` (`field`, `slot`, `struct1..12`, `variant0..6`, `tagged_union`), `ffi.mbt` |
| `Schedule/`, `State/`, `Stream/` | `Schedule` (`cron`, `retry` / `repeat`); `Ref`, `Deferred`, `Queue`, `SubscriptionRef`, `SynchronizedRef`, `PubSub`, `Latch`, `Semaphore`, `FiberSet`, `FiberMap`, `Cache`, `Pool`, `TxRef`; `Stream` + `Sink` + `to_pull` |
| `Atom/` | `atom.mbt` (`Atom[A, W]`, `state`, `derived`, `effect`, `family`, `debounce`, `AtomRef`, `AsyncResult`, `AtomRuntime`), `registry.mbt` (`Registry`, `batch`, `HasRegistry`), `ffi.mbt` |
| `Config/`, `Observe/` | `Config[T]` + `ConfigProvider` (`from_map`, `from_json`, `from_dotenv_contents`, `from_env`); `Clock`, `Logger`, `LogLevel`, `Tracer`, `Metric` (`Counter`, `Gauge`, `Histogram`, `Frequency`), `prometheus_format`, `otlp_json_layer` |
| `FileSystem/`, `Path/`, `Process/` | `file_system.generated.mbt` (30 generated members incl. `stream`, `sink`, `watch`, `utimes`), `memory.mbt`; `path.generated.mbt` + portable POSIX `Path`; `spawner.generated.mbt` (`ChildProcessSpawner`, `Command`, `mock_spawner`) |
| `Persistence/` | `kvs.generated.mbt` (`KeyValueStore`, `SchemaStore[T]`, `kvs_atom`, `memory_layer`, `file_system_layer`), `CircuitBreaker`, `RateLimiter` |
| `Http/`, `Rpc/`, `HttpApi/` | `HttpClient`, `HttpClientRequest`, `HttpClientResponse`, `Headers`, `UrlParams`; schema-typed `Rpc` / `RpcStream` / `RpcGroup` / `RpcClient`; fluent `Endpoint`, `ApiGroup`, `HttpApi` (`to_openapi_json`, `to_web_client`), `ApiClient` |
| `Sql/`, `Ai/`, `Mcp/` | `SqlClient` (`query`, `execute`, `stream`, `with_transaction`, `mock_layer_async`), `SqlSchema`, `Migrator`; `LanguageModel`, multi-turn `Chat`, `EmbeddingModel`, `Prompt`, `Tool`, `Toolkit`, `ToolHandlers`; `McpServer`, `McpClient` (`toolkit_layer`, `resource_layer`, `make_test_client`) |
| `Workflow/`, `EventLog/`, `Cluster/` | `Workflow`, `Activity`, `DurableClock`, `DurableDeferred`, `WorkflowEngine`; `EventDef`, `EventGroup`, `EventJournal`, `EventLog`; virtual actor `Entity`, `Sharding`, `test_runner_layer_async` |
| `Cli/`, `Encoding/`, `Crypto/`, `Jose/`, `Socket/` | `Flag`, `Argument`, `Command`; `Base64`, `Base64Url`, `Hex`, `Toml`, `Yaml`, `Ini`, `Json5`, `Jsonc`, `Csv`, streaming `Ndjson`, `Sse`; WebCrypto `Digest`/`Mac`/`Aead`/`Signature`/`SecureRandom`; separate `Jose/` (`Jwt`, `Jwk`, `Jwks`, `Jws`, `Jwe`); duplex `Socket` & `WebSocketConstructor` |
| `GraphQL/`, `Protobuf/`, `Data/`, `Testing/`, `DevTools/` | Schema-typed GraphQL `Operation`/`Subscription`/`GraphQLGroup`/`GraphQLClient`/`GraphQLProtocol`/`Resolver`; binary `ProtobufWriter`/`ProtobufReader`/`DescriptorRegistry`/`ProtobufMessage`; RFC 6902 `JsonPatch`, RFC 6901 `JsonPointer`, `Cron`, `SemVer`/`SemVerRange`, `DateTime` (`Utc`, `Zoned`, `TimeZone`); schema-driven `Arbitrary`, `TestConsole`, `TestClock`; separate `DevTools/` |
| `Providers/` | `Redacted[T]`, `Stdio`, `Terminal`, `PlatformServices` |
| `Chat/`, `Net/`, `Workers/` | Expanded `effect/*` subpath domains (`effect/chat/*`, `effect/net/*`, `effect/workers/*`) completing 26/26 `effect@4.1.5` domain coverage |
| `Platform*/`, `OpenTelemetry/`, `Vitest/`, `Atom{React,Solid,Vue}/`, `Sql*/`, `Ai*/` | All 24 official `@effect/*@4.1.5` ecosystem packages generated via `tsrs` semantic IR (`gen-effect.mjs`, lazy dynamic `import()`) + curated typed config/layer builders |
| `Async/` | `wait`, `wait_on`, `from_async`, `ready`, `dispose`: the only package that imports `moonbitlang/async` |
| `Interop/` | `TaggedError`, `tagged` / `tagged_plain`, `JsError`, `decode_error` / `encode_error`: only for MoonBit modules called from TypeScript |
| `examples/app/`, `examples/workbench/` | 100% MoonBit applications (`app`: notes; `workbench`: 16-package Holt full-stack rehearsal); `expected.txt` is their verified output on Node and bare 4-global Hermes VM |
| `examples/module/` | MoonBit module → `dist/settings.js` + `dist/settings.d.ts` (12 multi-service exports); `consumer.ts` is the only hand-written TypeScript in the repo |
| `tests/inference/` | `prelude.mbt` + `cases/*.mbt`, each with an `// expect:` header |
| `tests/schema_derive/`, `tests/infer-env/` | fixtures of `gen-schema` and of the infer-env self-test |
| `scripts/` | `effect-build.sh`, `ci.sh`, `abi.mjs`, `check-extern-abi.mjs`, `check-ref-defaults.mjs`, `tsrs-ir.mjs`, `gen-effect.mjs`, `effect-manifest.mjs`, `stamp-handwritten-docs.mjs`, `gen-schema.mjs`, `gen-service.mjs`, `gen-dts.mjs`, `infer-env.mjs`, `check-inference.mjs`, `check-infer-env.mjs`, `check-bundle.mjs`, `check-parity.mjs` |

## Invariants

- **No generated TypeScript or JavaScript, ever.** No glue module, no `package.json` `"imports"` alias, no contract written in TypeScript first. Generators write `.mbt` (and `gen-dts` a `.d.ts` into an ignored `dist/`). CI step 8 fails on any `.ts` / `.js` source other than `examples/module/consumer.ts`.
- **`#module` binds a named export as a function call, nothing else.** For a value that is not a function use, in this order: (1) a function export that gives the same thing; (2) for a service key, its string id through `ServiceTag`; (3) derivation (`SchemaRepresentation.fromRepresentation` for schema primitives, `layerOptions({})` for `AtomRegistry.layer`); (4) `Layer::unsafe_from_promise` with a literal `import()` in an inline extern. **Do not** inject text into the import clause through the export name of `#module`, although moonc pastes it verbatim.
- **Handles are `#external` types**; casts are `%identity`. `@ffi.Js` never appears in a public signature of a library package.
- **Externs:** shared ones in `internal/ffi`, package-specific ones in that package's `ffi.mbt` (or next to their single use), all named `ffi_*`. Application code does not need externs (`examples/app` has none).
- **A method can only be defined in the package of its type** (error 4059). An operation of package `P` on `@Effect.Effect` is a function whose first parameter is the effect, written for a pipeline: `effect |> @P.f(args)`. Keep the effect first.
- **Services are keyless.** The id of a service is `S::service_id()` of its `ServiceTag` impl; one impl per type is what makes a proof `Provided[S]` mean one slot of the context. A service of Effect or of TypeScript is an `#external` type with the id of its key. Do not add a public function that takes a key value. Same-shape services are one-field tuple structs.
- **There is no MoonBit-side environment value.** `Provided[S]` has no constructor and no value; proof functions are type-checked and never called (`ignore(proof)`). The one honest use of a bound is `let _cap : (R) -> Provided[S] = HasS::s_cap`.
- **An environment is a struct whose fields are all `@Effect.Provided[S]`**, with one `impl HasS` per field. Mark one that no proof constructs with `#warnings("-struct_never_constructed")`.
- **An effect that needs nothing is polymorphic in `R`; one that cannot fail is polymorphic in `E`.** `NoEnv` / `NoError` are for the places that need a concrete "nothing". A `NoEnv` value held in a `let` fits elsewhere through `relax`.
- **Type parameters that nothing constrains default to `Unit` with a warning.** A public function must not leave a parameter free in its *arguments* (that is why `Schema` has two parameters and `SchemaWith` is a separate type).
- **`let`-bound handles are monomorphic.** A layer, a schedule or a schema used at more than one type is a function. Atoms are the exception by nature: they are identities, define each once.
- **`gen` needs an expected type or a first bind with a concrete `E`.** Chain after a `gen` block with `|>`; a method chain and an un-annotated `let` do not infer. `e |> @Async.wait catch { … }` is ambiguous (warning 0051): write `@Async.wait(e) catch { … }`.
- **`gen` body: only `eff.bind*` / `g.bind*` may suspend.** Prefer postfix style (`eff.bind(g)` / `eff.bind_other(g) catch { ... }` / `eff.bind_ok(g)` / `eff.bind_map(g, f)`). A body is abandoned on interruption like a JS generator: resources go through `acquire_release` + `scoped`.
- **Never type a raw `Pull` or an endable `Queue.take` as `Effect[A, E, R]`** (the end is a `Cause.Done` in the failure channel): `Stream::to_pull` and `Queue::take` return options built in MoonBit.
- **JS ABI rules live in `scripts/abi.mjs` and are enforced by `scripts/check-extern-abi.mjs` (`./scripts/effect-build.sh extern-abi`).** NEVER place `Bool?`, `Unit?`, `Char?`, `Byte?`, `Int16?`, `UInt16?` (sentinel `None` is `-1` or `65536`, NOT `undefined`!), `Double?`, `Float?`, `#external?`, `T??` (boxed `{ $tag, _0 }`, throws on `undefined`), `Array[`, `ArrayView[`, `StringView`, `BytesView`, `Map[`, tuples, `Result[`, or `Json` in an `extern "js"` signature. Unboxed `String?` / `Int32?` / `Bytes?` / `FixedArray[T]?` cross as value-or-`undefined` (NOTE: JS `null` decodes as `Some(null)`, so nullable outputs must check `@ffi.ffi_is_nullish`). Normalize `Int64` inputs with `@ffi.ffi_i64_out` (`BigInt.asIntN(64, x)` — MoonBit passes negatives in unsigned form), `UInt` inputs with `@ffi.ffi_u32_out` (`>>> 0`), and untruncated JS numeric `Int32` returns with `@ffi.ffi_to_int32` (`| 0`).
- **Per-link `$tag` bundle boundary rule:** MoonBit assigns `suberror` `$tag` numbers globally per linked bundle. Never pass raw MoonBit `suberror` objects across independently linked JS bundles — always encode to tagged JS objects (`@Interop.tagged` / `encode_error`) at `pub` export boundaries and decode on entry.
- **Error decoder contract (`ffi_is_mbt_error`):** Error types flowing through Effect/Stream/Layer decoders (`decode_upstream`, `decode_error_raw`, `decode_error_or_upstream_raw`, etc.) MUST be MoonBit `suberror`s — plain structs/primitives carry no prototype `$tag` and will be decoded as `UpstreamError` (with `JSON.stringify` fallback message). `ffi_is_mbt_error` checks `Object.hasOwn(Object.getPrototypeOf(e), "$tag") && typeof p.$tag === "number" && !Object.hasOwn(e, "_tag")` (preserving `@Interop.tagged` prototype `_tag` while rejecting plain JS objects carrying an own `$tag`).
- **Static `#module` + lazy `import()` duality on `@effect/*`:** 46 `@effect/*` modules are bound both statically (callable functions via `#module`) and lazily (non-callable constant `Layer` exports via dynamic `import()` under `Layer::unsafe_from_promise`). ESM module caching ensures both paths resolve to the same module instance.
- **Hermes & runtime verification scope:** Compiled to Hermes bytecode v100 and validated; executed only on Node in a bare 4-global VM. `BigInt` (including `BigInt.asIntN` on every `Int64` input), `WeakMap`-keyed causes, `Object.hasOwn`, and optional `catch` binding have not been executed on a Hermes VM (`hermes-kit` ships `hermesc`/`shermes` without runtime link libraries).
- **Compound `Cause[E]` WeakMap identity:** Multi-reason JS causes (`ensuring(fail, die)`, `[Interrupt, Die]`) attach the original JS `Cause` via a GC-safe `WeakMap` keyed by the `Cause[E]` object's identity (documented on `Cause` in `Effect/exit.mbt`). Use `Cause::reasons` / `Cause::map` rather than reconstructing `Fail(e)`/`Die(d)` via pattern matching, which drops attached compound reasons.
- **A record schema is `Struct` + `decodeTo(declare(guard), transform)`.** In a union the `declare` guard of each member is what lets Effect pick the member when encoding, and it is also asked about `null` / `undefined`: keep the nullish check in `record`.
- **Atoms: write through `@Atom.batch`** when a derived atom reaches the written atom along two paths; outside a batch dependents recompute one by one. An unobserved atom is dropped by the registry: `keep_alive()` or `mount`.
- **String order in MoonBit is by length first** (`String::compare`): sort paths with an explicit code-unit comparison.
- **`@Interop.tagged` decorates the JavaScript prototype of a constructor once**; the own keys stay `_0.._n`. It relies on "one class per constructor", which the release-mode test run guards. Field names in `/^(_\d+|\$tag|_tag|toJSON|constructor|__proto__|then|toString|valueOf)$/` are refused by `gen-dts` and at run time.
- **Effect v4 names** (`catch`, `callback`, `forkChild`, `Context.Service`, `Layer.effect`; no `Layer.mapError`, no `Schedule.intersect`; `effect/reactivity/Atom`). Check `node_modules/effect/dist/*.d.ts` before binding anything new.
- **TypeScript is 7.x**: no `import ts from "typescript"`. The syntax tree is `typescript/unstable/ast`, programs come from `typescript/unstable/sync`. The `?` of a property signature is `postfixToken`, of a parameter `questionToken`.
- **MoonBit 0.10 details that bite**: `resume`, `local`, `declare` and `is` cannot be parameter names; a first parameter named `self` makes an `extern` a method; FFI functions cannot be generic; `pub impl` and `#derive` on a `pub` type need a `pub extend T with Trait::{m}` (warning 0079), a plain `impl` does not; in some test packages the package's own names must be qualified (warning 0025); `moon fmt` rewrites `Int` to `Int32`.
- **The host contract of a bundle** is measured by `check-bundle.mjs`: `console`, `setTimeout` (`clearTimeout`), `TextEncoder`, `TextDecoder`. If a change makes the bundle need another global, that script fails: decide on purpose.

## Forced recipes

| # | Situation | Command (repo root) |
| --- | --- | --- |
| R1 | After any MoonBit edit | `./scripts/effect-build.sh check` (ONE `moon check --deny-warn`) |
| R2 | Runtime behaviour | `./scripts/effect-build.sh test` (`test --release` when the JS shape of values matters) |
| R3 | A change to public signatures | `./scripts/effect-build.sh inference`; a changed outcome means editing the case **and** DESIGN.md |
| R4 | Missing / superfluous `R` bounds in app code | `./scripts/effect-build.sh infer-env [--prune] [--structs] [path]` |
| R5 | A `/// @schema` / `/// @service` type, `gen-schema.mjs`, `gen-service.mjs`, `gen-effect.mjs` or the `effect` version changed | `./scripts/effect-build.sh generated` (CI runs it with `--check`) |
| R6 | Anything under `examples/`, or `gen-dts.mjs` | `./scripts/effect-build.sh example`; if the app's output changed on purpose, update `examples/app/expected.txt` from a reviewed run |
| R7 | Anything that reaches `examples/app` (most library code) | `./scripts/effect-build.sh hermes` |
| R8 | `scripts/infer-env.mjs` changed | `./scripts/effect-build.sh check-infer-env` (`--update` after reviewing the diff) |
| R9 | `effect` upgraded or checking TypeScript surface parity | `./scripts/effect-build.sh parity [--missing] [filter...]` (`--check` in CI) |
| R10 | Gate, once at the end | `./scripts/ci.sh` (with `HERMESC` or `HERMES_KIT_DIR` set for the bytecode step) |

## Do not

- Do not judge several failing packages with one `moon check`: it stops scheduling packages after the first failures. `check-inference.mjs` takes the plan from `moon check --dry-run` and runs each `moonc check` itself.
- Do not make any library package other than `Async` import `moonbitlang/async` or `Async` outside test files, and do not make `examples/app` import `Async` or `Interop`.
- Do not hand-edit `*.generated.mbt`, `examples/*/dist/` or `pkg.generated.mbti`. Generated files are split into `ffi.generated.mbt` / `*_ffi.generated.mbt`, `types.generated.mbt`, and source-ordered `<mod>.generated.mbt`; hand-written `pub fn` declarations must keep `- **Upstream**:` or `- **Extension**:` provenance records (enforced by `check-parity.mjs --check`).
- Do not claim the Hermes bytecode was executed: the kit has a compiler, not a VM. The gate validates the header and runs the same bundle in a bare `vm` context.
- Do not depend on `opraying/js` yet: it is not on a registry this repo can resolve.
- Do not keep machine-local paths or credentials in this repo: tools are found through `PATH` and environment variables (`HERMESC`, `HERMES_KIT_DIR`).
