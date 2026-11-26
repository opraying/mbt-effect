# Changelog

All notable changes to `opraying/effect` are documented in this file.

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