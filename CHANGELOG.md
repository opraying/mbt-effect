# Changelog

## [0.9.2] - 2026-12-12

_Changes since `ecb63a34106087fa16ae1e7a3817496d1fac57ac`_

### Bug Fixes

- fix(package): ship only packages and standard docs (#2) (`b299c28`)

## [0.9.1] - 2026-12-12

_Changes since `75fbf4d4921368df0ee70cef404b4d3078f77bef`_

### Features

- feat: upgrade effect to 4.2.0, add transcription models and TestTerminal (v0.9.0) (`f35036a`)

### Bug Fixes

- fix(mcp): keep generated McpTest.makeClient API; reuse its static binding (`719faae`)

### Performance & Refactors

- perf(ffi): replace core dynamic imports with static #module bindings (`3572526`)

### Other Changes

- build: moonfmt output is canonical for generated code (`63f9a7a`)
- docs: use public succeed/fail APIs in the README example (`6617401`)
- docs: unify AGENTS.md to standard mbt-* template (`f9f60bd`)
- docs: add Hand-written sources map to README (`104e590`)
- chore: manage generated bindings via mbt-generated submodule and tracked symlinks (`976819d`)
- docs: rewrite the README around scripts, design, and an example (`0da5fae`)

All notable changes to `opraying/effect` are documented in this file.

## v0.9.0 — 2026-12-03

### Changed
- **Breaking**: Upgraded `effect` and all 24 `@effect/*` packages to `4.2.0` (`b16fde22`) and regenerated all 61 packages:
  - `PlatformBrowser.key_value_store_layer_indexed_db` now fails with `@Persistence.KeyValueStoreError` instead of `E`, and `PlatformBrowser.persistence_layer_{backing_indexed_db,indexed_db}` now fail with `@Cluster.ClusterError` (upstream `PersistenceError`) instead of `E`.
  - `HttpApi.endpoint_head` and `HttpApi.endpoint_options` no longer accept `params?` (matching upstream `effect/http-api/HttpApiEndpoint`).
  - `Encoding.tar_encode` added optional `omit_end_of_archive? : Bool`, and `PlatformNode.redis_layer` added optional `metrics? : Json`.
  - `FileSystem.memory()` now fails with `Reason::DirectoryNotEmpty` (previously `Unknown`) when removing a non-empty directory without `recursive=true`.

### Added
- **`effect/ai/TranscriptionModel` (`Ai`, `AiOpenai`, `AiOpenrouter`)**: Generated `TranscriptionModel`, `HasTranscriptionModel`, `transcription_model`, `TranscriptionModel::{make,transcribe,transcribe_live}`, `transcription_model_{transcribe,transcribe_live,transcribe_live_buffered}`, typed builders `TranscribeOptions::{make,from_base64}`, `ProviderResponse::make`, and `TranscriptionModelOptionsHandle::buffered` (`Ai/transcription_model.mbt`), plus `@effect/ai-openai/OpenAiTranscriptionModel` and `@effect/ai-openrouter/OpenRouterTranscriptionModel` layers providing `@Effect.Provided[@Ai.TranscriptionModel]`.
- **`effect/testing/TestTerminal` (`Testing`)**: Generated `TestTerminal`, `TestTerminal::make`, `test_terminal_layer` (providing `@Effect.Provided[@Providers.Terminal]`), `test_terminal_input_text`, and `test_terminal_input_key`.
- **`FileSystem.Reason::DirectoryNotEmpty`**: Added `DirectoryNotEmpty` variant to `FileSystem.Reason`, `Reason::name`, and `Reason::from_name`.
- **`Process.ExitStatus` & `ChildProcessHandle::exit_status`**: Added `ExitStatus::{Exited(Int32), Signaled(String)}`, `ChildProcessHandle::exit_status`, and populated `exitStatus` in `mock_spawner` (`ChildProcessSpawner.makeHandle`).
- **New `effect@4.2.0` APIs**: `Effect.context_is_service_not_found_error`, `Http.{client_retry_after_at_most,current_baggage_override,middleware_rate_limit,trace_context_baggage_from_header}`, `Http.Baggage::baggage_to_header`, `Http.With::with_baggage`, `Http.HttpClient::as_with` / `Http.With::as_client`, `HttpApi.client_security_encode`, and `Persistence.persisted_queue_{migrations_sql,layer_migrations_sql,make_storage_sql,layer_storage_sql}`.

## v0.8.0 — 2026-12-01

### Changed
- **Breaking**: Upgraded `effect` and all 24 `@effect/*` packages to unified `Effect-TS/effect` snapshot `4641c9c7` (`https://pkg.pr.new/Effect-TS/effect/<pkg>@4641c9c7`) and regenerated all 61 packages:
  - `FileSystem::glob` now accepts `@FileSystem.Input` (`effect/PathFilter.Input`, constructed via `Input::from_pattern`, `Input::from_patterns`, `Input::from_filter`, `Input::from_rules`) with `root? : String`, matching upstream `effect/FileSystem` (`dot` moved to `path_filter_select`).
  - `Http.Cookies::cookies` now returns `Array[Cookie]` instead of `Map[String, Cookie]`.
  - Removed `@AtomSolid.hooks_use_atom_resource` and `ResourceReturn` (removed upstream in `@effect/atom-solid/Hooks`).
  - Updated optional parameters on `Effect.layer_fork_memo_map_unsafe`, `EventLog.layer` (`replay?`), `Observe.otlp_tracer_*` / `OtlpOptions::make` (`sampler?` / `tracer_sampler?`), and `Rpc.server_layer_protocol_stdio` (`on_stdin_end?`).
- Excluded `effect/ui/*` and `effect/ui/kit/*` subpaths in `scripts/tsrs-ir.mjs` and `scripts/check-parity.mjs` (all UI bindings are owned by `opraying/effect-ui`).

### Added
- **`effect/Supervisor` (`Effect`)**: Generated `Supervisor` (`UpstreamReference`), `supervisor_override`, `supervisor_combine`, `supervisor_layer`, and `Effect::with_supervisor`, plus typed `Supervisor::make` / `Supervisor::noop` and `BlockedOn` (`Effect/supervisor.mbt`).
- **`effect/PathFilter` & `effect/IgnoreFile` (`FileSystem`)**: Generated `PathFilter`, `ExcludeRule`, `IncludeRule`, `path_filter_*`, `ignore_file_gitignore`, and `ignore_file_dockerignore`, plus typed `Input::from_*`, `PathFilterRules::from_*`, `Rule::from_*`, and `PathFilter::empty` (`FileSystem/path_filter.mbt`).
- **New `Effect-TS/effect@4641c9c7` APIs & builders**: `HttpApi.client_from_group` (`HttpApiClient.fromGroup`), `Encoding.yaml_{parse_all,stringify,stringify_all}`, `Mcp.server_{register_tool_source,tool_source}` + `ToolSourceOptions::make`, `SqlPg.PgConnection::batch` + `BatchStatement::make`, `Sql*::batch`, `Rpc.server_make_protocol_stdio`, and `State.Semaphore::with_permits_traced`.

### Fixed
- **`Http/server.mbt` & `Rpc/rpc.mbt` overlay provenance**: Removed duplicate `#module("effect/http/HttpClientRequest") ... = "toWeb"` extern in `Http/server.mbt` (delegating to generated `ffi_http_client_request_to_web`) and tagged `RpcGroup::to_http_router_layer` as `**Extension**` so generated `HttpClientRequest::to_web` and `Rpc.server_layer_http` remain intact.

## v0.7.2 — 2026-11-30

### Added
- **Non-blocking workflow start (`Workflow/workflow.mbt`)**: Added `Workflow::execute_discard(payload, detached?) -> Effect[String, E, R]` wrapping `wf.execute(payload, { discard: true })`, returning the deterministic `execution_id` immediately for suspended / `DurableDeferred` workflows without manual `fork_detach`.
- **Safe URI component codecs (`Http/http_messages_and_server.mbt`)**: Added `@Http.encode_uri_component` and `@Http.decode_uri_component` (returning `None` on malformed percent sequences).

### Fixed
- **Edge/ESM-safe `HttpRouter` helpers (`HttpApi/ffi.mbt`, `HttpApi/http_api.mbt`)**: Removed Node-only `createRequire` from `HttpRouter::make`, `http_router_params`, and `http_router_to_web_client` in favor of lazy ESM `import("effect/http/HttpRouter")` and static `#module("effect/http/HttpRouter")` imports.

## v0.7.1 — 2026-11-30

### Added
- **ESM-safe `Http.RouterLayer` composition & Web handler (`Http/server.mbt`)**: Added `RouterLayer::merge`, `RouterLayer::to_web_handler`, `RouterLayer::to_web_client`, and `RouterWebHandler::{handle_promise, invoke, dispose}` backed by static `#module("effect/http/HttpRouter")` imports (zero `createRequire`, bundles cleanly for Cloudflare `workerd`, Bun, Deno, and Node).
- **`Rpc` HTTP router mounting (`Rpc/rpc.mbt`)**: Added `RpcServerOptionsHandle::http` and `RpcGroup::to_http_router_layer` so RPC groups mount directly onto `@Http.RouterLayer` and merge with `@HttpApi` routers.

### Fixed
- **`Rpc.RpcStream::make` Effect v4 signature (`Rpc/rpc.mbt`, `Rpc/ffi.mbt`)**: Passed positional `RpcSchema.Stream(item, error)` instead of the Effect v3 `{ success, error }` object bag, fixing live HTTP NDJSON streaming wire serialization (`Rpc.exitSchema` / `Schema.Union` crash). Added an end-to-end NDJSON wire regression test covering unary + streaming RPC through `to_http_router_layer` and `RouterLayer::to_web_client`.

## v0.7.0 — 2026-11-29

### Changed
- **Breaking**: Completed companion constructor unification (`*_make` -> `Xxx::make`) across remaining packages (`@Http.Router::make`, `@Http.Router::make_with_config`, `@Http.Parser::make`, `@PlatformNode.MultipartStream::make`, `@Observe.Resource::make`, `@State.PubSub::make`, `@State.Queue::make`, `@HttpApi.HttpRouter::make`, `@Persistence.RateLimiter::make`, `@PlatformBrowser.IndexedDbVersion::make`, `@EventLog.EventLogEncryption::make`, `@EventLog.EventLogServerUnencrypted::make`, `@Testing.Console::make`).

### Added
- **Source-level `Error`-channel soundness**: Added `@Effect.from_js_error` (`Effect[A, Error, R]`), `@Effect.Layer::decode_error_to_upstream`, `@Stream.from_js_error`, and `@Stream.Stream::decode_error_to_upstream`; normalized rejected JS promises in `@Async.from_async` (`Async/async.mbt`) and audited handwritten `Error`-channel wrappers (`HttpApi.builder_endpoint`, `HttpApi.ClientMiddlewareOptions::next`, `Mcp.make_test_client`, `Persistence.rate_limiter_make_with_rate_limiter`, and all 10 `Sql*/curated.mbt` `transform_writes` hooks), with full mid-pipeline regression coverage across `catch_`, `map_error`, `tap_error`, `result`, `exit`, `match_`, `sandbox`, and `flip`.

### Fixed
- **Cold-clone `scripts/ci.sh`**: Step 1 now runs `./scripts/effect-build.sh generate` before `./scripts/effect-build.sh extern-abi` / `check` (matching `mbt-ui`, `mbt-agent`, `mbt-alchemy`, `mbt-playwright`), while Step 10 (`publish-check`) continues enforcing `generate --check`.

## v0.6.0 — 2026-11-29

### Changed
- **Breaking**: Promoted module-level companion `*_make` constructors returning the module's primary type `Xxx` to static companion methods `Xxx::make(...)` across generated packages (`Context::make`, `FiberHandle::make`, `LayerMap::make`, `LayerRef::make`, `UrlParams::make`, `Terminal::make`, `TxDeferred::make`, `TxSemaphore::make`, `AiModel::make`, `Skill::make`, `ShardId::make`, `EntityAddress::make`, `RunnerAddress::make`, `EntityResource::make`, `Snowflake::make`, `OpenAiClient::make`, `OpenRouterClient::make`, etc.), and aligned handwritten companion constructors (`TypedRcMap::make`, `TypedRcMap::make_with`, `TypedLayerMap::make`, `AnthropicClient::make`, `AmazonBedrockClient::make`, `@AiOpenaiCompat.OpenAiClient::make`). Also moved `Effect.Layer::{layer_with_span -> with_span, layer_with_parent_span -> with_parent_span}` and `Workflow.DurableQueue::{durable_queue_worker -> worker}`, and removed `Net.DnsImpl`.

### Added
- **Typed `H::make(...)` builders on input-only opaque option handles (`scripts/gen-effect.mjs`)**: Input-only `*OptionsHandle` / parameter-bag handles now emit typed `H::make(...)` constructors alongside getters and helpers.
- **Unified option-bag IR & callback fallback (`scripts/tsrs-ir.mjs` IR v10)**: Unified required parameter-bag field cap with `OPTION_FIELDS_CAP` and enabled callback-option fallback inside required parameter bags.
- **Core `Error`-channel soundness (`UpstreamError` normalization)**: Added `@Effect.Effect::decode_error_to_upstream` and wrapped raw JS values at `unwrap_exit`, `Driver::next`, and `LayerMap::context_effect_option` boundaries so `.to_string()` and error pattern matching never crash on non-MoonBit JS errors.
- **Strict CI gate (`scripts/ci.sh`)**: Fail if `check-callability.mjs` is missing unless `SKIP_CALLABILITY=1`.

## v0.5.0 — 2026-11-29

### Changed
- **Breaking**: `HttpApi.get_endpoint_redacted_params` now returns `EndpointRedactedParams` (`{ names : Array[String], all : Bool }`) instead of `Array[String]`, preserving upstream `effect/http-api/HttpApi.getEndpointRedactedParams` catch-all `all: true` signaling when wire parameter names are dynamic or unknown.

### Added
- **`Cluster.MessageStorageOptionsHandle`**: Added typed option constructors `for_primary_key`, `for_address`, and `clear_replies` so all `MessageStorage` query/cleanup methods can be invoked cleanly from MoonBit without JS handles.

### Fixed
- **Arrow `=>` depth bug in `tsrs-ir.mjs` `splitUnionTop` & option fallback guard**: Fixed `splitUnionTop` decrementing `depth` on `>` inside callback `=>` types and tightened `gen-effect.mjs`'s optional unexpanded-handle fallback (`!candidateFields.some((f) => !f.optional)`). Restored dropped `resource?`, `headers?`, `export_interval?`, `shutdown_timeout?`, `http_client?`, and typed option/config fields across `Ai`, `AiAnthropic`, `AiBedrock`, `AiOpenai`, `AiOpenaiCompat`, `AiOpenrouter`, `Http`, `Jose`, `Observe` (`OtlpLogger`, `OtlpTracer`, `logger_console_pretty*`), `PlatformBun`, `PlatformNode`, `Rpc`, `Socket`, and `Stream` (plus added `requestsForAddress` to `Cluster.message_storage_noop()`).

## v0.4.4 — 2026-11-29

### Added
- **`effect/ai/Skill` (`Ai`)**: Bound `Skill`, `skill_make`, `Skill::to_files`, and `skill_from_files` in `opraying/effect/Ai`.

### Changed
- **Breaking**: Regenerated all 61 packages against `effect@4.1.7` and `@effect/*@4.1.7`; `Mcp.server_skill` and `Mcp.server_register_skill` now take `(skill : @Ai.Skill, uri~ : String, annotations? : @Effect.Context)` instead of `SkillOptions` (removed obsolete `SkillOptions::make`).

### Fixed
- **Nominal class preservation in option-bag expansion (`scripts/tsrs-ir.mjs`)**: Checked `objTy.getSymbol?.() ?? objTy.symbol` for `SymbolFlags.Class` in `serializeOptionFields` so class instances like `@Ai.Skill` stay nominal objects (`instanceof` safe) instead of plain records, and unwrapped `Readonly<Record<...>>` for `Skill` file maps.
- **`HttpApi.get_endpoint_redacted_params`**: Adapted FFI extraction to `effect@4.1.7`'s `{ names, all }` return shape.

## v0.4.3 — 2026-11-29

### Changed
- **Shared cached module export helper (`internal/ffi`)**: Added `@ffi.ffi_module_export(module_id, name)` and deduplicated 15 copy-pasted `ffi_*_module_prop` implementations across `Ai`, `AiAnthropic`, `AiBedrock`, `AiOpenai`, `AiOpenrouter`, `Schema`, `SqlLibsql`, `SqlMssql`, `SqlMysql2`, `SqlPg`, `SqlSqliteBun`, `SqlSqliteDo`, `SqlSqliteNode`, `SqlSqliteRn`, and `SqlSqliteWasm`.
- **`Effect` ergonomics**: Derived `Eq` and `@debug.Debug` on `Effect.NoEnv` and `Effect.NoError`.

## v0.4.2 — 2026-11-29

### Fixed
- **`EventLog` `Uint8Array` isolation**: Cloned `Uint8Array` returns via `.slice()` in `EventLog/ffi.mbt` (`ffi_redacted_value`, `ffi_entry_fields_payload`, `ffi_entry_payload`, `ffi_framed_message_data`).
- **`Mcp` & `Ai` typed service capabilities**: Implemented `ServiceTag`, `HasMcpClient`, `mcp_client()`, and `McpClientOptionsHandle::stdio(...)` in `Mcp/mcp.mbt`; `Mcp.client_layer_stdio` and `Mcp.client_layer_http` now return `Layer[Provided[McpClient], ...]`; `Mcp.server_register_toolkit`/`resource`/`prompt` now require `HasMcpServer`; `Ai.chat_layer_persisted` now returns `Layer[Provided[AiPersistence], ...]`.
- **Generator soundness & uncurrying**:
  - Fixed `AiOpenai.OpenAiClientGenerated::create_conversation_items` `payload` mis-mapping from `Double` to `Json` by guarding the `number | { ... }` union rule against JSON unions (`string | number | boolean | ...`).
  - Fixed `Stream::aggregate` / `Stream::aggregate_within` sink input type from opaque `StreamSink` to `A` (`Sink[B, A, E, R]`).
  - Snapshot and restore `opaqueTypes` and `generatedEnums` in `snapshotFfiState`/`restoreFfiState`.
  - Extended `uncurryInner` to support `layer` return shapes.
- **CI Gates**: Added `unguarded_json_stringify` check to `scripts/check-extern-abi.mjs` for `-> String` externs.

## v0.4.1 — 2026-11-29

### Fixed
- **P0 FFI/ABI**: Guarded `JSON.stringify` returns with `?? "null"` (`HttpApi`, `DevTools`, `Protobuf`, `Ai`, `GraphQL`), added 32-bit range guard and `Authentication`/`Authorization` variants on `SqlError`, `.slice()` cloning on `Uint8Array`/`ArrayBuffer` returns (`Http`, `Persistence`, `Jose`, `Socket`), `Number.isFinite` / nullish / `Boolean(...)` / `typeof === "string"` guards (`internal/ffi`, `Effect`, `Atom`, `OpenTelemetry`).
- **P0 Generator Soundness**: Preserved actual mapped error type vars (`E2`) and promoted multi-var error unions in `classifyTsError`, fixed `makeTypeVarCtx` (`outerErrVars`, `Exclude<RV, ...>`, `TxChunk::modify` `R` collision), preserved `resolveLayerMeta` bound `ROut`/`RIn` vars, fixed `Schedule` container regex, scoped `CookiePriority` to `Http`/`HttpApi`, and suppressed unsound `Layer.merge` & `Effect.repeatOrElse`.
- **P1 Capabilities & Ergonomics**: Re-layered `PKG_LAYER` (`Config`, `Crypto`, `EventLog`, `Workflow`, `Cluster`) restoring 23 cross-package `Has*` bounds and 5 `SqlError` decoders in `EventLog`; uncurried single-stage closures returning `Effect`, `Stream`, or non-opaque values; mapped cross-package `Context.Key` → `@Effect.Key` and `MigrationError` → `@Sql.SqlError`; generalized `Record<string, unknown>` → `Map[String, Json]`; added `Effect::ignore_` and `Effect::fork_detach`; converged 12 `createRequire` sites to `#module(...)` / `@ffi`.
- **CI Gates**: Added `unsoundFreeValueVar` gate, tightened `unsoundFreeE`, and restricted `BOUNDED_INT_RETURN_ALLOWLIST` on callback params.

## v0.4.0 — 2026-11-28

### Changed
- **Breaking**: the async runtime is the standard library's `moonbitlang/core/async` (bundled with moonc v0.10.22) instead of the separate `moonbitlang/async@0.22.10` module, which is dropped from `moon.mod`. The API is the same. Consumers import `moonbitlang/core/async` (and acknowledge it with `options("allow-experimental-packages": [ "moonbitlang/core/async" ])`) where they use `async fn main` / `async test` with `@Async.wait`; they no longer list `moonbitlang/async` in `moon.mod`.
- **Breaking**: regenerated bindings and reworked curated overlays change public signatures in `Ai`, `AiAnthropic`, `AiBedrock`, `AiOpenai`, `AiOpenaiCompat`, `AiOpenrouter`, `Atom`, `AtomReact`, `AtomSolid`, `Chat`, `Cli`, `Cluster`, `Config`, `Crypto`, `Data`, `DevTools`, `Effect`, `Encoding`, `EventLog`, `FileSystem`, `GraphQL`, `Http`, `HttpApi`, `Interop`, `Jose`, `Mcp`, `Net`, `Observe`, `OpenTelemetry`, `Persistence`, `PlatformBrowser`, `PlatformBun`, `PlatformNode`, `Process`, `Protobuf`, `Providers`, `Rpc`, `Schema`, `Socket`, `Sql`, `SqlClickhouse`, `SqlD`, `SqlLibsql`, `SqlMssql`, `SqlMysql`, `SqlPg`, `SqlSqliteBun`, `SqlSqliteDo`, `SqlSqliteNode`, `SqlSqliteRn`, `SqlSqliteWasm`, `State`, `Stream`, `Vitest`, `Workers`, `Workflow` (see `./scripts/api-snapshot.sh diff` against the 0.3.13 baseline). `Cli/prompt_builders.mbt` is folded into the generated bindings.
- `check-tree.sh` rejects non-test imports of `moonbitlang/core/async` (and the legacy `moonbitlang/async`) outside `Async/`.

## v0.3.13 — 2026-11-26

### Added
- **Typed `Schema` Kernel (`Schema/`)**:
  - Typed `Filter[T]` (sealed `HasLength` for `String` & `FixedArray[T]`, opaque `RawFilter` for object/size/unknown filters), `Schema::check`, `Filter::{and_, abort, annotate, for_int}`, `make_filter`, `make_filter_group`, `is_pattern`, and auto-generated typed `Filter[...]` return types across all Effect v4 built-in `is_*` checks (including `is_int`, `is_int32`, `is_finite`, `is_non_empty`, `is_min_length`, `is_max_length`, `is_trimmed`, `is_between`, `is_greater_than`, `is_greater_than_or_equal_to`, `is_uuid`, `is_between_date`, `is_greater_than_big_int`, etc., with `BigInt.asIntN(64, x)` and `Date(ms)` boundary adapters).
  - Zero-arity-limit struct builder `object(fn(o) { ... })` (`Obj[T]::{req, opt, opt_nullable, with_default, tag}` with optional `title?`, `description?`, `identifier?`), `optional_key_field` (`Schema.optionalKey` with true key omission on `None` and clean JSON Schema), and `trait HasSchema` (`schema_of()`, `decode_json_as{,_sync}`, `encode_json_as{,_sync}`, `decode_json_value_as_sync`, `encode_json_value_as_sync`).
  - Single-pass fallible & bidirectional codecs: `transform_try`, `transform_decode_try`, `decode_to`, `decode_to_with`, `encode_to`, `flip`, `to_type`, `to_encoded`, `as_wire`, `with_services`, `transform_effect`, `decode_to_effect`, `SchemaWith::{decode_in, decode_json_in, encode_json_in, check, flip, to_json_schema, middleware_decoding, middleware_encoding}`.
  - Recovery, defaults, recursion, collections, unions & derived codecs: `catch_decoding{,_effect}`, `catch_encoding{,_effect}`, `with_decoding_default{,_key,_type,_type_key}`, `suspend`, `recursive`, `non_empty_array`, `unique_array`, `array_ensure`, `undefined_or`, `nullish_or`, `union` (`UnionMode::{AnyOf, OneOf}`, `UnionMember[T]`), `to_codec_json`, `to_codec_go_json`, `equals`, `format`.
  - Built-in primitives & string codecs: `int32`, `finite`, `natural`, `non_empty_string`, `trimmed_string`, `trim`, `null_`, `undefined_`, `void_`, `never_`, `number_from_string`, `finite_from_string`, `int_from_string`, `boolean_from_bit`, `string_from_base64`, `string_from_base64_url`, `string_from_hex`, `string_from_uri_component`, `bytes_base64_url`, `date_from_string`, `date_from_millis`, `url_from_string`, `char`, `uint8_array`, `json_object`, `big_int_from_string`, `unknown_from_json_string`, and `from_json_codec[T : @json.FromJson + ToJson]()`.
  - Low-level primitives, type-safety hardening, service-ful structs & AST/Representation layer (`Schema/primitives.mbt`, `Schema/ast.mbt`): `declare_type`, phantom-tagged `WireOf[T]` (`Schema::typed_wire`), encoding-safe `transform_guarded` / `transform_try_guarded` / `union` / `union_guarded` (`UnionMember[T]`), first-class `Getter[T, E, R]` and `Transformation[T, E, RD, RE]` (including `transform_optional`, `compose`, `flip`, `Schema::decode_via{,_with}`, `Schema::apply_transformation`), `ObjWith[T, RD, RE]` (`object_with`) + `SchemaWith::{array_of, nullable, decode_to}`, optional `description?` / `message_missing_key?` on `Obj` builders, and `Schema::ast` / `SchemaAst::{tag, annotations}` / `from_ast` / `Schema::to_representation -> Json raise SchemaError` / strict `from_representation` (with 30+ standard filter revivers) / `from_json_schema_document`.
  - Structured parsing & JSON Schema metadata: `ParseErrors`, `ExcessProperty`, `EncodingStrategy`, optional `ParseOptions` parameters on decode/encode methods, `Schema::decode_issues -> Array[IssueEntry]`, `Schema::{annotate, annotate_encoded, annotate_key}`, and `Schema::to_json_schema_document -> Json`.
- **Stage 1 `effect/*` Core & Service-ful Modules (`Effect/`, `HttpApi/`, `Rpc/`, `Ai/`, `Mcp/`, `Sql/`, `Cluster/`, `EventLog/`, `Workflow/`)**:
  - **`Effect`**: Typed `ExecutionPlan` (`Plan[Provides, In, PlanE, PlanR]`, `PlanStep`, `PlanMetadata`, `PlanEvent[E]`, `Effect::run_with_plan{,_some}`, `Plan::{merge, capture_requirements}`, `current_plan_metadata`), `yield_now`, `never`, `interrupt`, `fiber_id`, `current_span{,_option}`, `Effect::filter_or_else`, `Fiber::{id, poll_unsafe, interrupt_unsafe, await_exit, add_observer}`, `Layer::{suspend, flat_map}`, `ManagedRuntime::{run_sync_exit, run_fork, run_callback}`, `Runtime::run_callback`, `IllegalArgumentError`, `ExceededCapacityError`, `UnknownError`.
  - **`HttpApi`**: Service-ful `Endpoint::handle_in`, `ApiGroup::add_authed`, `AuthedEndpoint::{endpoint, handle_in}` (zero placeholder services in `deps`), `HttpApi::{group_layer_in, to_web_client_with, middleware}`, `AuthMiddleware::{bearer, api_key, layer}`, `RequestMiddleware::{make, infallible, before}`, `ApiClient::call_result` (`ApiFailure[Err]`), response annotations (`with_status`, `empty_response`, `no_content`, `created`, `as_text`), `Endpoint::{with_headers_schema, prefix, auth, auth_error, middleware, middleware_infallible}`, `ApiGroup::{prefix, middleware}`, `EndpointRequest::header`.
  - **`Rpc`**: Service-ful `Rpc::handler_in`, `RpcStream::handler_in`, `ProvidedRpc` / `ProvidedRpcStream` (zero placeholder services in `deps`), `RpcMiddleware::{make, infallible, before}`, `RpcProvideMiddleware::{make, infallible, layer}`, `RpcGroup::{add_provided, add_provided_stream, merge, middleware, to_layer_in}`, `RpcDomainError`, `RpcClient::{call_stream_typed}` and `headers?` on `call` / `call_result` / `call_stream`.
  - **`Ai` & `Mcp`**: Service-ful `Tool::handler_in`, `Toolkit::{merge, to_layer_in}` (with missing-handler validation), `DetailedTextResponse` (`Usage`, `ToolCallDetail`, `ToolResultDetail` using schema-encoded `encodedResult`), `generate_text_detailed`, `generate_text_with_tools_detailed`, `stream_text_with_tools`, `Chat::{generate_text_with_tools, generate_text_with_tools_detailed, stream_text_with_tools}`; `McpServer::{to_layer_in, register_resource_in, register_prompt_in}`, `McpTool::handler_in`, `McpToolHandler::lift`.
  - **`Sql`, `Cluster`, `EventLog`, `Workflow`**: `Sql::{find_one, SqlResolver::{ordered, find_by_id, execute}}`; `Cluster::{entity_handler_in, Entity::{stateless_layer_in, stateful_layer_in}, EntityClient::call_result}` (with deferred per-entity `stateful_layer{,_in}`); `EventLog::{EventDef::handler_in, EventGroup::{memory_layer_in_async, write_result}}` (`EventLogFailure[E]`); `Workflow::{compensate, compensate_with_cause, Workflow::{execution_id, interrupt}, DurableDeferred::fail_with}`.
- **Stage 2 `@effect/*` Scoped Packages (all 24 official packages)**:
  - **`Http` + `PlatformNode` + `PlatformBun`**: Added `@Http.HttpServer` (`HasHttpServer`, `http_server`, `HttpServer::{address_formatted, address_port}`, `serve_effect`, `serve_effect_layer`, `serve_router_layer`) and typed server/client layers in `PlatformNode` & `PlatformBun` (`http_server_layer_port`, `http_server_test_layer` with `NodeHttpTestEnv` / `BunHttpTestEnv`, `socket_server_layer_port`, `redis_service_layer` providing `Provided[NodeRedis]` / `Provided[BunRedis]`).
  - **`PlatformBrowser`**: Added `PlatformBrowser/curated.mbt` (`BrowserAppServices`, `app_services_layer`, `http_client_layer`, `crypto_services_layer`, and typed `clipboard_service_layer`, `geolocation_service_layer`, `permissions_service_layer`, `indexed_db_service_layer` providing real `Provided[*]` capabilities instead of `NoEnv`).
  - **All 11 `Sql*` Drivers (`SqlPg`, `SqlMysql2`, `SqlMssql`, `SqlClickhouse`, `SqlLibsql`, `SqlD1`, `SqlSqliteNode`, `SqlSqliteBun`, `SqlSqliteWasm`, `SqlSqliteDo`, `SqlSqliteRn`)**: Fixed P0 ABI bug where driver `layer_*` builders cast raw JS `SqlError` directly into `@Sql.SqlError` without decoding; all 11 drivers now decode errors via `@Sql.SqlError::from_raw`.
  - **`AiOpenai` & `AiOpenrouter`**: Fixed unsound free `E` on `OpenAiClient::{create_response, create_response_stream, create_embedding, create_decisions}` and `OpenRouterClient::{create_decisions, create_chat_completion, create_chat_completion_stream}` (now decoded into `Error`), and added typed `decision_model_layer` & one-liner `decision_layer` providing `@Effect.Provided[@Ai.DecisionModel]`.
  - **`OpenTelemetry`**: Added `OpenTelemetry/curated.mbt` with pure-MoonBit `sdk_config`, zero-dependency `in_memory_span_processor` (`RecordedSpan`), and typed `resource_service_layer` / `node_sdk_service_layer` / `web_sdk_service_layer` providing `@Effect.Provided[Resource]`.
  - **`Vitest` & `AtomReact` / `AtomSolid` / `AtomVue`**: Added `curated.mbt` across all four optional-peer packages with lazy module loaders (`load_vitest`, `load_hooks`) returning synchronous, properly typed handles (`VitestApi` / `LayerSuite[R]`, `ReactHooks`, `SolidHooks`, `VueHooks` / `VueRef[A]`) without wrapping render hooks/suites in `Effect` or colliding on `R`.
- **Stage 3 Remaining `effect/*` Domains & Adversarial Soundness Hardening (`GraphQL`, `Workers`, `DevTools`, `Protobuf`, `Chat`, `Jose`, `Persistence`, `Socket`, `Crypto`, `Observe`, `Testing`, `Providers`, `Atom`, `Encoding`)**:
  - **`GraphQL` & `Protobuf` & `Encoding`**: Added typed `GraphQLClient` (`query`, `mutation`, `subscription`, `layer_test_in`), `GraphQLProtocol::scripted_layer_in`, `GraphQLResolver::{ordered, find_by_id}`, full 64-bit `ProtobufWriter`/`ProtobufReader` & `DescriptorRegistry` / `ProtobufMessage` JSON + schema + extension codecs (with `BigInt` JSON replacer in `decode_json`), and `Tar`/`Zip`/`Xml`/`JsonArray`/`Sse`/`SchemaBinary` streaming codecs (`json_array_decode` wraps invalid RFC 6901 pointers in `EncodingError`).
  - **`Workers` & `DevTools` & `Socket`**: Added typed `Worker::{make, run_in}`, `WorkerRunner::{make, run_in}` (preserving custom MoonBit `suberror`s), `SharedMemory::{make_uint8, make_int32, schema_uint8, schema_int32}`, `Collector`; `DevToolsClient`, `DevToolsEvent`, `server_run_with`, `Client::take_request_json` (handling `Queue.shutdown` cleanly + circular JSON `[Circular]` guard), `make_in_memory_socket_pair`; Queue-backed non-deadlocking `Socket::make_duplex` with peer `Close` propagation + `Write`-after-close failure, and identity-preserving `WebSocket::{add_event_listener, remove_event_listener}`.
  - **`Chat`, `Jose`, `Persistence`, `Crypto`, `Observe`, `Testing`, `Providers`, `Atom`**: Added `Chat::{chat_layer, chat_test_layer, adapter_layer_in, handler_layer_in, ChatTest, post_markdown}` (`HasChatService` registered, `Unknown` retry=`"uncertain"`, non-Chat `ChatMarkdownError` cause tags preserved); `Jose::{jwt_verify, jwt_verify_public, jwt_verify_with_jwks, jwt_decrypt}` (`audience?` support + `Jws.{sign, verify}` suppression); nullish/type-safe `Persistence::{CircuitBreakerError, RateLimiterError}::from_raw`; `Crypto::{Kdf::derive_bytes, KeyWrap::{generate_wrap_key, wrap_aead_key, unwrap_aead_key, wrap_hmac_key, unwrap_hmac_key}, secure_random_uuid_v4_unsafe, secure_random_uuid_v7_unsafe, secure_random_uuid_v4_bytes_unsafe, secure_random_uuid_v7_bytes_unsafe}`; `Observe::{native_tracer (singleton), with_fresh_metrics (per-run suspended), Logger::batched, metric_summary, otlp_proxy_router_layer, prometheus_metrics_router_layer}`; `Testing` (`TestClock`, `Console`, `Arbitrary::one_of`); `Providers::Terminal::make_layer_with` (per-build line cursor); `Atom` (`Atom::{set, update, modify}`, `fn_sync`, `Dequeue::take_value`, `HasReactivity` on all `Reactivity` APIs).
  - **Shared Runtime & Error Decoder Guards (`internal/ffi`, `FileSystem`, `HttpApi`, `Rpc`, `Cluster`, `EventLog`)**: Guarded `ffi_error_message` and all per-package `String(...)` fallbacks against circular / `BigInt`-containing `Object.create(null)`, guarded `ffi_same_proto` against `null` prototypes, guarded `FileSystem.PlatformError::from_raw` with `ffi_same_proto`, and added round-trip `ffi_schema_matches_value` to prevent all-optional `Schema.object` error schemas from matching primitive values.
  - **Stage 4 Remaining Packages & FFI Hardening (`AiAnthropic`, `AiBedrock`, `AiOpenaiCompat`, `Config`, `Cli`, `Data`, `Net`, `Process`, `Path`, `FileSystem`, `Interop`, `Async`, `State`, `Stream`, `Schedule`)**:
    - **`AiAnthropic`, `AiBedrock`, `AiOpenaiCompat`**: Replaced generated service stubs with capability-bounded `anthropic_*`, `amazon_bedrock_*`, and `open_ai_*` client/language/embedding model constructors and layers requiring `@Http.HasHttpClient` / `@Crypto.HasDigest` / `@Crypto.HasMac` / client capabilities, added typed JSON accessors (`body_json`, `response`, `from_json`, `to_json`), defaulted omitted options to `{}` to avoid `undefined` property reads, and aligned `scripts/infer-env.mjs` with `moonfmt`.
    - **`Config` & `Cli`**: Replaced `Config::{array, record}` opaque stubs with schema-backed `Config[Array[A]]` and `Config[Map[String, V]]`, hardened `ConfigError::from_raw` nested error decoding; replaced `Cli` `flag_{finite,redacted,key_value_pair}` and `argument_{finite,redacted}` stubs with typed `Flag::{float, redacted, key_value_pair}` and `Argument::{float, redacted}`, normalized `Flag::int`/`Argument::int` via `@ffi.ffi_to_int32`, and guarded `Prompt` option builders against nullish options.
    - **`Data` & `Net`**: Guarded `Data` JSON stringify/error/URI-fragment parsing (`JsonPointer` catches malformed `%` sequences as `DataError`), added `Net.DnsError` (`tag`, `hostname`, `code`, `message`, `from_raw`), and updated `NetAddressError::from_raw` to inspect `reason._tag`.
    - **`Process`, `Path`, `FileSystem`, `Interop`**: Preserved `PlatformError.path` across `Process.mock_spawner` and `decode_platform_error`, guarded `Path` field readers and `from_file_url` against malformed percent escapes (`BadArgument`), added `FileSystem.File::{read_alloc, read_bytes}` negative size and safe-integer position checks, fixed `FileSystem.memory` stream overflow guard, and added `Interop.JsError::{get_string, get_int}`.
    - **`State`, `Stream`, `Schedule`**: Added typed `Queue::{dropping, sliding, shutdown, is_shutdown}` and `@ffi.ffi_to_int32`-normalized `Queue`/`PubSub`/`FiberSet`/`FiberMap::size`, typed `Stream::{interleave, or_else_if_empty, zip_with_previous_and_next}` & `Sink::take_while` with `<= 0` group/chunk clamping, and typed `Schedule::{duration, during, fibonacci, windowed}` plus `try/catch`-guarded optional-timezone `Schedule::cron`.
  - **Stage 5 Core Package Additions (`Workflow`, `Mcp`, `EventLog`, `Rpc`, `Cluster`, `Chat`, `Ai`, `Schema`)**:
    - **`Workflow` & `Mcp`**: Added `Workflow::{name, idempotency_key, payload_schema, success_schema, error_schema, resume_, poll}` (decoding `Workflow.Complete.exit`), `DurableDeferred::{name, success_schema, error_schema, with_activity_attempt}`, and `McpClient::{protocol_version, instructions, capabilities_json, server_info_json, list_prompts_json, get_prompt_json}`.
    - **`EventLog` & `Rpc`**: Added `EventLog::destroy`, `EventJournal::{entries, destroy}`, `EventLogEncryption::generate_identity`, `Rpc::{key, payload_schema, success_schema, error_schema}`, `RpcGroup::{request_tags, omit}`, `Protocol::{supports_ack, supports_transferables}`, and `RpcSerialization::{content_type, includes_framing}`.
    - **`Cluster` & `Chat`**: Added `Entity::{entity_type, protocol, get_shard_group, get_shard_id}`, `Sharding::{active_entity_count, get_shard_id, has_shard_id, poll_storage, get_snowflake}`, and `ChatTest::{platform, self_id, calls_json}`.
    - **`Ai` & `Schema`**: Added `Prompt::{empty, to_json}`, `Tool::{id, description, failure_mode, needs_approval, parameters_schema, success_schema, failure_schema}`, `Chat::{history_prompt, export_value}`, and pure-MoonBit `Schema::{any, port, true_literals, false_literals, boolean_literals, duration_from_millis}`.
  - **Stage 6 Domain Package Additions (`GraphQL`, `Workers`, `HttpApi`, `Crypto`, `Observe`, `Atom`, `Persistence`, `Sql`)**:
    - **`GraphQL` & `Workers`**: Added `GraphQLGroup::middleware_keys`, `GraphQLProtocol::execute_json`, `WorkerRunner::send_unsafe`, and aligned upstream provenance on `GraphQLGroup::operation_names` and `Collector::{read, clear}`.
    - **`HttpApi` & `Crypto`**: Added `Endpoint::{http_method, path}`, `ApiGroup::{key, top_level, endpoint_names}`, `HttpApi::{group_names, add_http_api}`, `Signature::public_key_of`, `SecureRandom::{int_between, ulid, shuffle}`, and aligned upstream provenance on `HttpApi::add_group`, `Signature::{sign_bytes, verify_bytes}`, and `SecureRandom::{uuid_v4_bytes, uuid_v7_bytes}`.
    - **`Observe` & `Atom`**: Added `Clock::{current_time_millis_unsafe, sleep}`, `metric_dump`, `metric_snapshot_json`, `Atom::{is_lazy, idle_ttl_millis, equals_value}`, and `Registry::node_count`.
    - **`Persistence` & `Sql`**: Added `UserDirectories::home`, `Redis::send_strings`, and `SqlClient::{compile, query_unprepared, query_without_transform, query_raw_json, query_values, query_values_unprepared}` (plus `executeValuesUnprepared` in `SqlClient::mock_layer_async`).
  - **Stage 7 Package Additions**:
    - **`Providers` & `Encoding`**: Added `Redacted::label` and `Stdio::read_stdin_bytes` in `Providers` (plus `Stdio::{write_stdout, write_stderr}` upstream references), and `schema_binary_to_codec_direct`, `schema_binary_to_codec_strict`, `schema_binary_encode_unknown_sync`, and `schema_binary_encode_many_unknown_sync` in `Encoding`.
    - **`Jose` & `Testing`**: Added `jws_parse_payload`, `jws_sign`, and `jws_verify` in `Jose`, and `console_clear`, `console_assert`, `console_dirxml`, and `console_time_log` in `Testing`.
    - **`Http` & `Socket`**: Added `HttpClientRequest::{empty, hash, body}`, `HttpClientResponse::{cookies, request}`, `HttpServerRequest::{original_url, protocol, peer_address}`, and `http_server_log_address` in `Http`, plus `Socket::from_web_socket` (and updated `SocketWriter::close` upstream reference) in `Socket`.
    - **`DevTools` & `Protobuf`**: Added `DevToolsEvent::{ping, pong, metrics_request, metrics_snapshot_empty, to_json}` in `DevTools`, and `ProtobufMessage::unknown_fields_symbol_key` in `Protobuf`.
  - **Stage 8 Foundation Package Additions**:
    - **`Config`, `Process` & `Schedule`**: Added `ConfigProvider::load` in `Config`, `command_line_template` in `Process`, and `Schedule::{concat, concat_result, modify_delay}` in `Schedule` (bringing all three packages plus `Net` to 100.0% module parity).
    - **`FileSystem` & `Net`**: Added `ByteSize::zero` and `PlatformError::{bad_argument, system_error}` in `FileSystem`, plus `dns_record_types`, `address_ipv4_loopback`, `address_ipv6_loopback`, `address_loopback_addresses`, `address_ipv4_unspecified`, `address_ipv6_unspecified`, and `address_ipv4_broadcast` in `Net`.
    - **`Cli` & `Data`**: Added `CliConfig::defaults`, `Command::{name, description, short_description, alias_}`, and `global_flag_{help, version, wizard, completions, built_ins}` in `Cli`, plus `Cron::{seconds, minutes, hours, days, months, weekdays, tz}`, `SemVer::{prerelease, build, compare_core, same_core}`, `SemVerRange::any`, and `json_pointer_{decode_uri_fragment, format_uri_fragment_token}` in `Data`.
  - **Stage 9 Core & Ecosystem Package Additions**:
    - **`Effect`**: Added `Exit::void_`, `Duration::negative_infinity`, `Plan::step_count`, `BatchResolver::{never, delay_effect}`, `Context::merge_all`, `abort_signal`, `current_scope`, and `unit_undefined`.
    - **`Stream` & `State`**: Added `default_chunk_size`, `channel_default_chunk_size`, `channel_empty`, `channel_never`, `Stream::{never, ignore, ignore_cause, from_arrays, race_all, zip_latest_all}`, and `Sink::{never, timed}` in `Stream`, plus `Cache::max_capacity`, `TypedScopedCache::max_capacity`, `Deferred::make_unsafe`, `tx_hash_map_make_empty`, and `tx_hash_set_make_empty` in `State`.
    - **`OpenTelemetry`, `AtomVue` & `PlatformBrowser`**: Added `otel_logger_make` and `otel_tracer_current_otel_span` in `OpenTelemetry`, `VueHooks::{registry_key, default_registry}` (`RegistryInjectionKey`) in `AtomVue`, and `indexed_db_version_make` (`IndexedDbVersion`) in `PlatformBrowser`.
  - **Stage 10 Foundation, Core Engine & Wire Schema Additions**:
    - **`Providers`, `Testing`, `Cli` & `Data`**: Completed 100% parity for `Providers` (`Terminal::read_input`, `TerminalKey`, `UserInput`), `Testing` (`Console::{group_collapsed, group_end, time_end}`, `test_console_make`), and `Cli` (`Flag::never`, `Argument::never`, `Command::{subcommands_count, examples_count, annotations}`), plus added `DateTime::{now_as_date_epoch_millis, now_in_zone}` and `Cron::on_dst_overlap` in `Data`.
    - **`Effect`, `Stream` & `State`**: Added `Context::{get_service_option, has_same_cache}`, `current_parent_span`, `tracer`, `RcMap::{capacity, is_closed}`, and `Scope::{strategy, state_tag}` in `Effect`; `Channel::{ignore, ignore_cause, tap, tap_error, on_first, map_effect, map_done_effect}` and `Stream::{channel, flatten_effect}` in `Stream`; plus `SubscriptionRef::value_now`, `SynchronizedRef::backing`, `Deferred::resolved_effect`, `FiberMap::is_closed`, `FiberSet::is_closed`, and `Pool::is_shutting_down` in `State`.
    - **`Protobuf` & `DevTools`**: Added `FileDescriptor`, `descriptor_file`, 14 `google.protobuf.*` descriptor accessors, and `{edition_code, field_label_code, field_type_code}` in `Protobuf`; completed 100% parity for `DevTools` with all 16 `DevToolsSchema` wire schema accessors (`{span, span_event, span_status, span_status_started, span_status_ended, external_span, parent_span, metric, metric_label, counter, gauge, histogram, summary, frequency, request, response}_schema`).
  - **Stage 11 Complete Parity Across 8 Foundation, Security, Transport & Data Packages**:
    - **`FileSystem`, `Jose` & `Encoding`**: Reached 100% parity on all three packages — added `ByteSize::{combine_max, combine_min, reduce_sum}` in `FileSystem`; added all 9 `Jwe`, `Jwk`, `Jwks`, `Jws`, and `Jwt` schema accessors in `Jose`; and added `EncodingError::{csv, json_array, ndjson, tar, xml, zip, sse, sse_event_too_large}`, `SseEvent::encode_wire`, `sse_encode_retry`, `sse_event_encoded_schema`, `sse_transform_event`, and `schema_binary_{int32, uint32, int64, uint64}` in `Encoding`.
    - **`Crypto`, `Socket` & `Workers`**: Reached 100% parity on all three packages — added remaining 32 `Digest`, `Kdf`, `Signature`, `KeyWrap`, `Aead`, `Mac`, and `KeyAgreement` algorithm descriptors/metadata in `Crypto`; added all 12 typed error constructors across `SocketError`, `SocketServerError`, and `DatagramSocketError` in `Socket`; and added `WorkerError::{spawn, send, receive, unknown}`, `Collector::make`, `transferable_{uint8_array, message_port, image_data}_schema`, and `WorkerRunner::has_disconnects` in `Workers`.
    - **`GraphQL` & `Sql`**: Reached 100% parity on both packages — added `GraphQLError::{transport, encode, decode, pagination}`, `GraphQLGroup::with_middleware`, `execution_result_schema`, `GraphQLProtocol::{subscribe_json, has_url_resolver}`, `GraphQLClient::has_default_subscription_retry`, and `Resolver::supports_aliased_batching` in `GraphQL`; and added all 13 `SqlError` constructors, `SqlClient::query_stream`, and `migrator_from_glob_empty` in `Sql`.
  - **Stage 12 Complete Parity Across 8 Runtime, Reactivity, Persistence, RPC, MCP, Workflow & Chat Packages**:
    - **`Protobuf` & `Observe`**: Reached 100% parity on both packages — added remaining 22 `ProtobufDescriptor` message descriptors, 18 enum-code lookup helpers, and `ProtobufError::{descriptor, message_error, reader_error}` in `Protobuf`; and added `Clock::*nanos*`, `log_level_values`, 9 `Logger` presets/formatters, 11 `Metric` keys/runtime accessors/updaters, 5 `Tracer` keys/`NativeSpan`/`Tracer::{span, context}`, and `otlp_proxy_router_layer_from_config` in `Observe`.
    - **`Atom` & `Persistence`**: Reached 100% parity on both packages — added `Atom::{fn_, reset, interrupt, initial_value_target, label, optimistic, read}`, `window_focus_signal`, `AtomRef::prop`, 12 `AtomRegistry` phase/state/node/callback/serializable/scheduler helpers, and `Reactivity::make` in `Atom`; and completed all `CircuitBreaker`, `PersistedCache`, `PersistedQueue`, `RateLimiter`, and `Redis` error reasons/constructors/stores/scripts in `Persistence`.
    - **`Mcp` & `Rpc`**: Reached 100% parity on both packages — added `McpClient` skills/resource directories, all 4 `McpProtocol` version constants, and all 15 `McpServer` handler/registry/capability helpers in `Mcp`; and added `Rpc::ServerClient`/annotations/schema mutators, `ConnectionHooks`, `RpcGroup` builders/handlers, `RpcMiddleware::layer_client`, `schema_get_stream_schemas`, `RpcSerialization` builtins/errors, and all `ServerProtocol`/`RpcServer` transport helpers in `Rpc`.
    - **`Workflow` & `Chat`**: Reached 100% parity on both packages — added `Activity` schemas/annotations/`execute_encoded`, `DurableClock::deferred`, `TokenParsed`/`exit_schema`/`durable_deferred_into`, `DurableQueue` accessors, `Workflow::{Complete, Suspended, ResultEncoded}`/annotations/`workflow_scope`/`suspended_retry_schedule`, and `WorkflowEngine`/`WorkflowInstance` runtime APIs in `Workflow`; and completed all 60 `ChatAdapter`, `ChatError`, `ChatEvent`, `ChatHandler`, `ChatInteraction`, `ChatMarkdown`, `ChatMessage`, `ChatTest`, `ChatThread`, and `ChatUi` exports in `Chat`.
  - **Stage 13 Complete Parity Across 7 Core Runtime, Schema, Stream, State, Data, EventLog & HttpApi Packages**:
    - **`Data`, `State` & `Effect`**: Reached 100% parity on all three foundation packages — added `CronParseError` and `sem_ver_{invalid, parse_component, prerelease_identifier, try_parse}` in `Data`; completed all 35 `Cache`, `Deferred`, `FiberMap`, `FiberSet`, `Pool`, `PubSub`, `Ref`, `ScopedCache`, `SubscriptionRef`, `SynchronizedRef`, and `Tx*` runtime/strategy/backing accessors in `State`; and completed all 53 `Cause`, `Context`, `Duration`, `Effect`, `Fiber`, `FiberHandle`, `Layer`, `LayerMap`, `LayerRef`, `ManagedRuntime`, `RcMap`, `Request`, `RequestResolver`, `Resource`, `Runtime`, `Scope`, and `ScopedRef` APIs in `Effect`.
    - **`Stream` & `HttpApi`**: Reached 100% parity on both packages — added all 14 `Channel` input/filter/scan/pull/failure combinators, `Sink::transform`, `Stream::{catch_cause_filter, catch_filter, catch_if, partition_effect, tap_error_tag, transform_pull}`, and `take_to_pull` in `Stream`; and completed all 49 `HttpApi`, `HttpApiBuilder`, `HttpApiClient`, `HttpApiEndpoint`, `HttpApiGroup`, `HttpApiMiddleware`, `HttpApiSchema`, `HttpApiSecurity`, and `HttpRouter` APIs in `HttpApi`.
    - **`EventLog` & `Schema`**: Reached 100% parity on both packages — completed all 68 `EventGroup`, `EventJournal`, `EventLog`, `EventLogEncryption`, `EventLogRemote`, `EventLogServer`, `EventLogServerEncrypted`, `EventLogServerUnencrypted`, and `EventLogSessionAuth` APIs in `EventLog`; and bound all 125 `effect/Schema` built-in schemas/helpers plus all 13 `effect/schema/Model` field and timestamp schemas in `Schema`.
  - **Stage 14 Complete 100.0% Repository Parity Across `Http`, `Cluster` & `Ai` (`5185/5185`, 0 Unbound)**:
    - **`Http`**: Reached 100% parity (431 bound + 1 native across 30 modules) — added all remaining `Cookies`, `Headers`, `HttpBody`, `HttpClientError`, and `HttpServerError` error/reason constructors & schemas, `HttpIncomingMessage` / `HttpClientResponse` / `HttpServerRequest` body & upgrade helpers, `HttpMethod`, `HttpMiddleware`, `HttpPlatform`, `HttpServer::{address, make_test_client, layer_test_client, with_log_address}`, `HttpServerResponse::html*`, `HttpEffect::effect_to_web_handler`, `Template`, `ProblemDetails`, `FindMyWay::strict_config`, `UrlParams::params`, and `HttpClient::filter_or_else`.
    - **`Cluster`**: Reached 100% parity (285 bound across 40 modules) — added all 7 `ClusterError` variants/codecs, 9 `ClusterMetrics` gauges/histograms, `ClusterCron`, `ClusterWorkflowEngine::make`, `DeliverAt`, `Entity` annotations/RPCS/`to_layer_queue`, `EntityId`/`EntityType`/`MachineId`/`SingletonAddress` schemas, `EntityResource`, `Envelope`/`Message`/`Reply` framing, `HttpRunner::{to_http_effect, to_http_effect_websocket}`, `K8sHttpClient::PodStatus`/pod helpers, `MessageStorage`/`RunnerStorage`/`RunnerHealth`/`Runners`, `Sharding` client/messaging/registration helpers, all 27 `ShardingConfig` getters/configs, and `Snowflake` generators/converters.
    - **`Ai`**: Reached 100% parity (226 bound across 15 modules) — bound all 58 `AgUiSchema` schemas, all 10 `AgUiServer.RunInput` accessors, `ChatNotFoundError`, `DecisionUsage`, `EmbeddingModel` response/request/resolver types, `default_id_generator`, `LanguageModel::{get_object_name, supports_system_messages_in_history}` and response structs, `Model::{make, provider, capture_requirements}`, `Prompt` schemas/message helpers, `Tool` builders/`NameMapper`, and `Toolkit::{of, tools, to_handlers, stringify_tool_arguments}`.
  - **Stage 15 Complete 100.0% Parity Across 21 `@effect/*` Scoped Packages & 100.0% Non-`Generated` Parity Across `AiOpenai`, `AiAnthropic`, and `AiOpenrouter`**:
    - **Platform, Telemetry, Atom & Vitest (`PlatformNode`, `PlatformBun`, `PlatformBrowser`, `OpenTelemetry`, `AtomReact`, `AtomSolid`, `AtomVue`, `Vitest`)**: Reached 100% parity across all 8 packages (100 newly bound exports) — `OtelTracer.make`; `BunStream.MaxBytesError` & `BunSink.pullIntoWritable`; all 12 browser `Clipboard`, `Geolocation`, `IndexedDb*`, and `Permissions` error/key exports; all 49 `PlatformNode` exports including `NodeHttpClient`, `NodeHttpPlatform`, `NodeHttpIncomingMessage`, `NodeMultipartParser`, `NodeSink`, `NodeStream`, `NodeWS`, and all 39 `Undici` exports; `AtomReact`/`AtomSolid` `RegistryContext` & `HydrationBoundary`; all 6 `AtomVue` re-exports; and all 27 `Vitest` & `@effect/vitest/utils` assertion/runner exports.
    - **All 11 SQL Drivers + `AiOpenaiCompat` & `AiBedrock` (`SqlPg`, `SqlMysql2`, `SqlMssql`, `SqlClickhouse`, `SqlLibsql`, `SqlD1`, `SqlSqliteNode`, `SqlSqliteBun`, `SqlSqliteWasm`, `SqlSqliteDo`, `SqlSqliteRn`, `AiOpenaiCompat`, `AiBedrock`)**: Reached 100% parity across all 13 packages — completed all driver client/migrator/config/types exports across PostgreSQL (`82/82`), MySQL2 (`13/13`), MSSQL (`20/20`), ClickHouse (`16/16`), libSQL (`12/12`), Cloudflare D1 (`4/4`), and all 5 SQLite drivers (`Node`/`Bun`/`Wasm`/`Do`/`Rn`), plus `AiOpenaiCompat` (`17/17`) and `AiBedrock` (`49/49`).
    - **`AiOpenai`, `AiAnthropic` & `AiOpenrouter` (100.0% Non-`Generated` Parity)**: Completed all remaining non-`Generated` exports across all three provider packages (79 newly bound exports) — `OpenAiLanguageModel.Config` (`OpenAiLanguageModelConfig` service) and all 23 `OpenAiSchema.*` schemas in `AiOpenai`; all 47 `AnthropicTool.*` schemas in `AiAnthropic`; and `OpenRouterLanguageModel.Config` (`OpenRouterLanguageModelConfig` service) plus all 7 `OpenRouterSchema.*` schemas in `AiOpenrouter`.

### Changed / **Breaking** (from `v0.3.12`)
- **Breaking**: `@Schema.Filter` is now parameterized as `@Schema.Filter[T]`, so all generated `is_*` filter functions return typed `Filter[String]` / `Filter[Double]` / `Filter[Int64]` / `Filter[BigDecimal]` / `Filter[T : HasLength]` / `Filter[FixedArray[T]]` (or opaque `RawFilter` for object/size/unknown shapes) instead of an untyped opaque `Filter`.
- **Breaking**: Replaced dead-end generated `Schema*Out` opaque stubs (`annotate`, `annotate_encoded`, `annotate_key`, `flip`, `decode_to`, `encode_to`, `catch_decoding*`, `catch_encoding*`, `middleware_*`, `with_decoding_default*`, `to_codec_json`, `to_codec_go_json`, `suspend`, `to_type`, `to_equivalence`, `to_formatter`, `optional_key`, `make_filter_group`, `unique_array`, `array_ensure`, `undefined_or`, `nullish_or`) with typed `Schema` / `SchemaWith` APIs; fixed ABI mis-unwrapping of generated `option` / `result` / `chunk` / `non_empty_array` stubs (and removed the erroneous `opraying/effect/State` dependency from `Schema`).
- **Breaking (ABI/type-soundness hardening)**: `Ai.Tool::make_fallible`, `Cluster.EntityClient::call`, and `EventLog.EventGroup::write` now constrain `Err : Error` so non-`suberror` MoonBit enums can never leak into `Error` (use `EntityClient::call_result` / `EventGroup::write_result` for arbitrary schema-decoded domain errors, and `call_infallible` / `write_infallible` never unwrap raw values via `ffi_is_mbt_error`); `HttpApi.Endpoint::with_error` now requires `NoError` so `Err` cannot be overwritten after attaching fallible middleware; `ApiFailure`, `RpcFailure`, and `EventLogFailure` add `Unexpected(String)` backed by runtime `Schema.is` validation; `Workflow::{compensate, compensate_with_cause}` now require `R : HasWorkflowInstance` (supplied via `Workflow::to_layer_with_instance`); replaced untyped generated stubs (`Sql.resolver_request`, `Workflow.with_compensation`, `Workflow.DurableDeferred::fail`, `Effect.execution_plan_make` / `with_execution_plan`, `HttpApi.status` / `as_text` / `empty` / `no_content` / `created`, `Rpc.middleware` / `group_merge`, `Ai.toolkit_merge`) with the typed hand-written APIs above.
- **Breaking (Stage 4 typed stub replacements)**: Replaced untyped generated stubs with typed hand-written APIs across `AiAnthropic`/`AiBedrock`/`AiOpenaiCompat` (`*Client`/`*LanguageModel`/`*EmbeddingModel` makers and layers now return typed services and constrain capabilities), `Config` (`array` / `record`), `Cli` (`flag_{finite,redacted,key_value_pair}` / `argument_{finite,redacted}` -> `Flag::{float, redacted, key_value_pair}` / `Argument::{float, redacted}`), `State` (`queue_dropping` / `queue_sliding` -> `Queue::{dropping, sliding}`), `Stream` (`Stream::{interleave, or_else_if_empty, zip_with_previous_and_next}`, `sink_take_while` -> `Sink::take_while`), and `Schedule` (`Schedule::{duration, during, fibonacci, windowed}` replacing `Schedule*Out` stubs).

## v0.3.12 — 2026-11-26

### Added
- **Decisions from MoonBit** (`Ai/decision.mbt`): `@Ai.Decision` (`Classify` / `Rate` / `Probability`), `DecisionSpec[In]::new(input~, decisions)` over upstream `Decision.make`, and `DecisionSpec::decide(input) -> Effect[DecisionResult, AiError, R : HasDecisionModel]`. Answers decode into `DecisionAnswer` (`Label` / `Rating` / `Chance` / `Raw`) with per-label probabilities. Previously `Definition` / `DecideOptions` were opaque handles with no constructors.
- **`@Effect.TimeoutError`** (`Cause.TimeoutError`), registered as an error decoder: `Effect::timeout_or_fail` now fails with `TimeoutError(message~)` instead of an `UpstreamError` tagged `"TimeoutError"`. The signature is unchanged (`Error`); code that matched `UpstreamError` for timeouts should match `@Effect.TimeoutError`.

## v0.3.11 — 2026-11-26

### Added
- **`effect/ai/DecisionModel` in `@Ai`**: `DecisionModel` service (`"effect/ai/DecisionModel"`), `HasDecisionModel`, `decision_model()`, `decision_model_decide` / `decision_model_decide_settled` (`R : HasDecisionModel`), `DecisionModel::decide` / `decide_settled`, `decision_model_make`.

### Fixed
- `AiOpenai.open_ai_decision_model_{layer,model}` and `AiOpenrouter.open_router_decision_model_{layer,model}` were typed `Layer[NoEnv, …]` although they provide the decision model at run time. They are now `Layer[Provided[@Ai.DecisionModel], …]`, so they satisfy `HasDecisionModel`. `*_make` returns `@Ai.DecisionModel`. The package-local `AiOpenai.DecisionModel` / `AiOpenrouter.DecisionModel` remain as deprecated aliases of `@Ai.DecisionModel`. Code that annotated these layers as `Layer[NoEnv, …]` must drop or fix the annotation. That annotation only described the old, wrong type.

## v0.3.0 — 2026-11-24

### Added
- **Auto-generated plain-data-record getters (`returnFields`)**: 393 typed field getters across 150 `#external` handle types (`State.Stats`, `Effect.DurationPartsOut`, `Data.PartsWithWeekday`, `Persistence.AdaptiveConsumeResult`, `Observe.ExternalSpan`, `Http.ExternalSpan`, `Cluster.{RunnerAddress, ShardId, Parts}`, `HttpApi.{ApiKey, HttpApiHttp, ResponseEncoding}`, `Sql.Identifier`, `Ai.*Part`, etc.), with 42 curated `Int32` integer-contract getters (`INT32_RETURN_FIELD_TABLE`) and multi-owner declaration safety (`ambiguous-getter-owner = 0` CI gate).
- **Auto-generated callback option fields**: 18 optional MoonBit closure parameters in expanded option bags (`SqlPg::pg_client_make_client` `transform_result_names?`/`transform_query_names?`, `Observe::prometheus_metrics_{format_unsafe,layer_http}` `metric_name_mapper?`, `Effect::layer_{span,with_span}` `on_end?`, `Net::address_resolver_{make,layer}` `scope_id?`, `AtomReact`/`AtomSolid` `schedule_task?`, `PlatformBun`/`PlatformNode` `*datagram_socket_*` `on_error?`, alongside `FileSystem::watch(on_ready?)`).
- **Typed `FileSystem` handle & directory APIs**: `FileSystem.File` (`read_bytes`, `read_alloc`, `write`, `write_all`, `seek`, `sync`, `stat`, `truncate`), `SeekMode`, and `FileSystem::read_directory_entries` returning `DirectoryEntry` (`name`, `kind : Type`, `is_file`, `is_directory`, `is_symlink`).
- **Typed `Ai.PreliminaryBuffer` enum** (`Unbounded` / `Bounded(Int32)` + `PreliminaryBuffer::bounded(n) -> PreliminaryBuffer?`) implementing `UpstreamReference`, backed by `Effect.RawRefValue::{from_int32, to_int32}`.
- **Typed `Data.DateTime` zero-cost upcasts**: `Utc::to_date_time`, `Zoned::to_date_time`, `DateTime::from_utc`, `DateTime::from_zoned` unlocking all `DateTime::*` methods from pure MoonBit.
- **Typed hand-written builders & helpers**: `State::cache_make_with_ttl`, `State::scoped_cache_make_with_ttl`, `State.Pool::make_with_ttl` (`PoolTtlStrategy`), `Effect::rc_map_make_with` (`TypedRcMap`), `Effect.Span` helpers, `Effect.LayerMapOptions` / `LayerMap::unsafe_get` / `LayerRef::unsafe_get`, `Http.HttpBody::{tag, content_type, content_length}`, `Cli` prompt validator builders, and free function `Effect::timeout_or_fail`.
- **Combinator cookbook (`examples/combinators`)**: 8-stage pure-MoonBit showcase exercising Effect, Stream, Schedule, Http, Cli, RequestResolver, State (`Cache`/`Pool`), Data/Duration getters, `Ai.PreliminaryBuffer`, and `FileSystem.File` handles.

### Changed / Breaking Migration Notes (from `v0.2.0`)
- **`Effect` scoped helpers**: `scoped_1` -> `scoped_one`, `scoped_gen_1` -> `scoped_gen_one`; `Effect::race(self_)` parameter renamed to `effect` (`self_` eliminated repo-wide).
- **`Effect.BatchResolver`**: type parameter `Err` normalized to `E`.
- **`Persistence.KeyValueStore` byte methods**: `KeyValueStore::get_uint8_array` -> `KeyValueStore::get_bytes`, `KeyValueStore::modify_uint8_array` -> `KeyValueStore::modify_bytes` (aligning with `set_bytes`).
- **`Encoding` NDJSON helpers**: `ndjson_encode_channel` -> `ndjson_encode_bytes`, `ndjson_decode_channel` -> `ndjson_decode_bytes`.
- **`Process` exit codes**: `ChildProcessSpawner::exit_code` and `ChildProcessHandle::exit_code` now return `Int32` (was `Double`).
- **`Ai.PreliminaryBuffer`**: replaced generated opaque handle with `pub(all) enum PreliminaryBuffer { Unbounded; Bounded(Int32) }`.
- **`FileSystem.DirectoryEntry` & `File`**: `DirectoryEntry::kind()` returns `FileSystem.Type` enum; `File::truncate(length? : Int64)` accepts 64-bit lengths; `File::read_bytes(size < 0)` fails with `PlatformError(BadArgument)`.
- **`Effect.LayerMap` / `LayerRef`**: unchecked accessors named `LayerMap::unsafe_get` and `LayerRef::unsafe_get`.
- **Generated enum-out fallback**: auto-generated string enums with an `Unknown` variant (such as `FileSystem.Type`) now fall back to `Unknown` on unrecognized upstream strings instead of the first alphabetical variant.
- **Soundness fixes**: `Jose.{PrivateKey,PublicKey}::key` removed (upstream field type is `Signature.{PrivateKey,PublicKey}`, not `Jwk.{PrivateKey,PublicKey}`); `Http.Headers::redact` no longer narrows `string | Redacted<string>` on output; `PlatformNode.Cookie::expires` (`Date | number`) and `Ai.FilePart::data` (`string | Uint8Array | URL`) no longer narrow union outputs.

## v0.2.0 — 2026-11-24

- Full Phase 9–10 ABI & type-soundness overhaul across all **61** public packages covering 26/26 `effect@4.1.5` domains and 24/24 `@effect/*@4.1.5` packages.
- Zero `@ffi.Js` in public `*.mbti` interfaces, zero `check-extern-abi` violations, full nested typed error-channel decoding (`unsound-free-E = 0`, `undecoded-nested-E = 0`), idempotent domain & `UpstreamError` decoders, `ArrayView[T]` parameter ergonomics, and verified Hermes bytecode v100 bundling (`examples/app`, `examples/workbench`).
- Added full `Effect` / `Stream` / `Schedule` / `Http` / `Cli` / `RequestResolver` combinator families and 95 type-inference regression tests.

## v0.1.0

- Initial `opraying/effect` release providing typed `Effect[A, E, R]` direct-style `gen` blocks, capability traits (`Has*`), `Layer` proof closures, `Schema`, `Stream`, `Atom`, `Http`, `Sql`, and `gen-schema` / `gen-service` / `gen-dts` tooling.

