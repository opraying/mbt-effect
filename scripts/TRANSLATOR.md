# Translator & Generator Contract (`scripts/`)

`scripts/gen-effect.mjs` (backed by `scripts/tsrs-ir.mjs`, `scripts/effect-manifest.mjs`, and `scripts/abi.mjs`) is the single binding generator for all 61 `opraying/effect` packages, complemented by three focused user-code derivers: `scripts/gen-schema.mjs`, `scripts/gen-service.mjs`, and `scripts/gen-dts.mjs`.

Packages never invent private emitters or hand-edit `*.generated.mbt`. If an upstream `effect@4.x` / `@effect/*` API needs a shape listed under **Not yet**, extend `tsrs-ir.mjs` / `gen-effect.mjs` (with a runtime test in `tests/phase9_verify/` and a parity check) and regenerate.

MoonBit compiles **to JavaScript**. Generated code calls `effect@4.1.5` and `@effect/*@4.1.5` directly through `#module("...")` ESM imports and inline `extern "js"` helpers; there is no second runtime and no generated `.ts`/`.js` glue.

## Source of truth

| Concern | File / Input |
| --- | --- |
| Upstream Effect v4 & `@effect/*` types | `node_modules/effect/dist/**/*.d.ts` + `node_modules/@effect/*/dist/**/*.d.ts` (pinned by `package.json` & `bun.lock`) |
| Semantic IR extractor (schemaVersion 8) | `scripts/tsrs-ir.mjs` (`tsrs@7.1.0-beta.tsrs4` / `typescript@7.x` type checker) -> cached at `_build/tsrs-ir.json` |
| Ecosystem package map & registries | `scripts/effect-manifest.mjs` (`EFFECT_MODULE_MAP`, `AT_EFFECT_PACKAGES`, `KNOWN_MBT_SERVICES`, `KNOWN_MBT_TYPES`, `ERROR_DECODER_REGISTRY`, `INT32_PARAM_TABLE`, `INT32_RETURN_FIELD_TABLE`, `CURATED_ENUM_UNIONS`, `SUPPRESSED_UPSTREAM`, `RENAMED_UPSTREAM`) |
| Shared JS ABI marshaling & lint rules | `scripts/abi.mjs` + `internal/ffi/ffi.mbt` + `scripts/check-extern-abi.mjs` |
| Main ecosystem binding emitter | `scripts/gen-effect.mjs` -> `<Pkg>/{ffi,types,<mod>}.generated.mbt` |
| User schema derivation | `scripts/gen-schema.mjs` (`/// @schema` + `/// @schema.key`) -> `<dir>/schemas.generated.mbt` |
| User service & env derivation | `scripts/gen-service.mjs` (`/// @service` + `/// @env`) -> `<dir>/services.generated.mbt` |
| TypeScript `.d.ts` exporter | `scripts/gen-dts.mjs` (`<pkg>/pkg.generated.mbti` + `moon.pkg` `link.js.exports`) -> `dist/*.d.ts` |
| Parity, provenance & soundness CI gate | `scripts/check-parity.mjs` + `scripts/check-ref-defaults.mjs` |

## Can / Cannot / Not yet

| Bucket | Status | Details |
| --- | --- | --- |
| **`effect/*` (26/26 domains) & `@effect/*` (24/24 pkgs)** | Can | Full semantic IR extraction (`435` `effect/*` modules classified; `24/24` `@effect/*` packages bound across 61 public MoonBit packages) |
| **Services (`Context.Service`) & `Context.Reference`** | Can | `#external pub type`, `ServiceTag`, `Has<S>`, `impl Has<S> for @Effect.Provided[<S>]`, accessor, methods; `UpstreamReference` + verified defaults (`check-ref-defaults.mjs`); value services as zero-cost newtype structs with 0 prototype methods |
| **Hand-written overlay precedence** | Can | Scans every non-generated `.mbt` file per package; skips any symbol whose `- **Upstream**:` ref or MoonBit symbol name is hand-written |
| **Option-bag expansion (incl. Bucket C callbacks)** | Can | Optional bags (<= 32 fields) & required/inline bags (<= 12 fields) flattened into MoonBit labelled params; 18 simple non-generic callback fields (`isCallback`) marshaled as optional MoonBit closures (`undefined` when omitted) |
| **Plain-object `from_json` constructors** | Can | Admitted strictly when 100% of IR sites report `isJsonObject === true` (zero non-JSON/method/class/opaque sites); 113 admitted, 428 disqualified |
| **Plain-data-record getters (`returnFields`)** | Can | 393 typed getters across 150 `#external` handle types from IR v8 `returnFields` / `returnShape.aReturnFields`, with multi-owner intersection safety (`ambiguous-getter-owner = 0`) and 42 curated `Int32` integer-contract getters |
| **Error & nested-error decoding** | Can | Concrete single domain errors -> `suberror`; unknown concrete errors -> `@Effect.UpstreamError`; TS unions -> `Error` with idempotent union decoder; nested `Effect`/`Stream`/`Sink`/`Layer` channels decoded everywhere (`unsound-free-E = 0`, `undecoded-nested-E = 0`) |
| **Curated & named-alias string-literal enums** | Can | Shared enums (`Concurrency`, `LogLevel`, `BackpressureStrategy`, `SameSite`, `CookiePriority`) + package-local named TS literal unions (preferring `Unknown` fallback when present); anonymous inline unions stay `String` with doc hints |
| **`/// @schema`, `/// @service`, `/// @env`, `gen-dts`** | Can | Concrete structs/enums/suberrors (`gen-schema`), service/env traits & forwarders (`gen-service`), zero-`any` `.d.ts` exports (`gen-dts`) |
| **Generated `.ts`/`.js` glue modules** | Cannot | Strictly banned; generators write `.mbt` only (plus gitignored `dist/*.d.ts` from `gen-dts`) |
| **Raw `@ffi.Js` in public `*.mbti`** | Cannot | Strictly banned across all 61 public packages (0 leaks verified in CI) |
| **Generic higher-order callbacks inside option bags** | Not yet | Complex generic/polymorphic option callbacks (e.g. `Schema` codec hooks) remain opaque or hand-written until needed |
| **Cross-module distinct handles for colliding short names** | Not yet | When two upstream modules declare distinct interfaces with the same short name inside one package (e.g. `Jwe.Decrypted` vs `Jwt.Decrypted`), only their identical-field intersection is emitted; fields whose `typeDeclModule` disagrees with the target handle's owner (e.g. `Jwk.PrivateKey.key: Signature.PrivateKey`) are suppressed |

## Verified `moonc v0.10.20` JS ABI rules (`scripts/abi.mjs`)

Every `extern "js"` declaration across all 61 packages is audited by `scripts/check-extern-abi.mjs` (0 violations required in CI):

| JS / TS Type | MoonBit Public Type | `extern "js"` Boundary | Notes |
| --- | --- | --- | --- |
| `string` | `String` | `String` | Direct zero-cost |
| `boolean` | `Bool` | `Bool` (in) / `@ffi.Js` -> `@ffi.ffi_to_bool` (property/untrusted out) | **Never** `Bool?` in `extern "js"` (MoonBit encodes `None` as `-1`, not `undefined`!) |
| `number` (default) | `Double` | `Double` | Symmetric `Double` default; **never** `Double?` in `extern "js"` (boxed `{ $tag, _0 }`) |
| `number` (curated int) | `Int32` | `Int32` (in) / `@ffi.Js` -> `@ffi.ffi_to_int32` (out) | Only via `INT32_PARAM_TABLE`, `INT32_RETURN_FIELD_TABLE`, `INT32_RETURN_INDEX_FNS`, or integer-literal unions |
| `number` (unsigned 32-bit) | `UInt` | `@ffi.ffi_u32_out` (in) / `@ffi.ffi_to_u32` (out) | Normalizes signed JS bit patterns via `>>> 0` |
| `bigint` | `Int64` | `@ffi.ffi_i64_out` (in) / `Int64` (out) | `BigInt.asIntN(64, x)` required on ALL `Int64` inputs (MoonBit passes negative `Int64` as unsigned BigInt) |
| `Uint8Array` | `Bytes` | `Bytes` | Identity on JS backend |
| `Date` | `@Data.Utc` | `@ffi.ffi_date_from_utc` / `@ffi.ffi_utc_from_date` | Never raw cast |
| `URL` | `String` | `@ffi.ffi_url_from_string` / `@ffi.ffi_url_to_string` | `string \| URL` input passes `String` directly |
| `T \| undefined` / `T \| null` | `T?` | `@ffi.Js` (`@ffi.ffi_undefined()` / `@ffi.ffi_null()` in; `@ffi.ffi_is_nullish` out) | **Never** `#external?`, `Double?`, `Bool?`, `Int64?`, `T??` in `extern "js"`; nullable `String?`/`Int32?`/`Bytes?` outputs still check `ffi_is_nullish` because JS `null` would decode as `Some(null)` |
| `Option<T>` / `Result<A, E>` | `T?` / `Result[A, E]` | `@ffi.Js` (`ffi_option_*` / `ffi_result_*`) | Converts Effect runtime tagged `Option`/`Result` objects |
| `ReadonlyArray<T>` / `T[]` | `ArrayView[T]` (outer param) / `Array[T]` (elsewhere) | `@ffi.Js` (`FixedArray::from_array` / `FixedArray::makei` in; `Array::from_fixed_array` out) | **Never** `Array[T]` or `ArrayView[T]` in `extern "js"` (MoonBit `Array[T]` is `{ buf, len }`, not a raw JS Array) |
| `Record<string, V>` | `Map[String, V]` | `@ffi.Js` (`ffi_map_to_record` / `ffi_record_to_map`) | **Never** `Map` in `extern "js"` |
| `[A, B]` (2-tuple) | `(A, B)` | `@ffi.Js` (`ffi_tuple2` / `ffi_tuple2_0` / `ffi_tuple2_1`) | **Never** MoonBit tuples in `extern "js"` |
| `Duration.Input` / `DateTime.Input` / `ByteSize.Input` | `D : ToDuration` / `DateTimeInput` / `ByteSizeInput` | `@ffi.Js` | Symbol-accurate via IR v4/v6 flags (`isDurationInput`, `isDateTimeInput`, `isByteSizeInput`); never matched by bare name `"Input"` |
| Opaque object | `#external pub type T` | `T` (non-optional) / `@ffi.Js` (optional) | Never zero-field `struct T {}` (ZST returns `undefined`) |
| Lazy `@effect/*` `Stream` / `Sink` | `@Stream.Stream` / `@Stream.Sink` | `@ffi.ffi_stream_unwrap(@ffi.ffi_promise(...))` / `@ffi.ffi_sink_unwrap(@ffi.ffi_promise(...))` | Never `ffi_flat_map` or raw `ffi_promise` |

**Union-narrowing soundness rule**: Narrowing TS unions like `Uint8Array | string -> String`, `Date | number -> Double`, `Redacted<string> | string -> Redacted[String]`, or `string | URL -> String` is strictly gated on `pos === "in"`. On `pos === "out"`, union outputs never cast a narrower branch unsafely (preventing bugs like `Ai.FilePart::data`, `PlatformNode.Cookie::expires`, and `Http.Headers::redact`).

## Error & nested-error decoding

1. `E` is `never` or an unconstrained TS type variable -> polymorphic `E` in MoonBit (`unsound-free-E = 0` verifies TS `E` is genuinely `never` or a pure type variable).
2. `E` is a single known domain error in `ERROR_DECODER_REGISTRY` (in the current or lower DAG package) -> concrete MoonBit `suberror` decoded via `decode_error_raw(..., <Err>::from_raw)`.
3. `E` is another single concrete TS error -> `@Effect.UpstreamError` via `.decode_upstream()`.
4. `E` is a TS union of concrete errors -> open `Error` via `.decode_error_or_upstream_raw(...)` (listing union members in doc comments).
5. **Nested typed channels**: `Effect`, `Stream`, `Sink`, and `Layer` values nested inside outer `Effect`/`Option`/`Result`/`Array`/`Map`/tuple returns decode their inner `E` channel via `@ffi.ffi_map_error` / `@ffi.ffi_stream_map_error` / `@ffi.ffi_sink_map_error` / `@ffi.ffi_layer_map_error` (`undecoded-nested-E = 0`).
6. **Idempotence**: Every raw decoder checks `@ffi.ffi_is_mbt_error(e)` first so MoonBit `suberror` values pass through untouched without being re-wrapped as `UpstreamError`.

## Getter ownership & curated `Int32` return fields

- `recordOpaqueReturnFields` tracks `(typeDeclModule, typeDeclName)` ownership for every `#external` handle populated from IR v8 `returnFields` / `returnShape.aReturnFields`.
- If multiple distinct upstream declarations map to the same package-local handle name (e.g., `effect/jose/Jwe.Decrypted` and `effect/jose/Jwt.Decrypted` -> `Jose.Decrypted`), the handle is marked `multiOwner = true`, retains **only** the strict intersection of fields with identical normalized `typeStr`, optionality, and field declaration, and emits `- **Extension**:` provenance instead of a misleading single-owner `- **Upstream**:` tag.
- In the getter loop, any direct (`T` or `T?`) field whose own `(typeDeclModule, typeDeclName)` disagrees with the target handle's recorded owner is skipped (preventing `Jose.PrivateKey::key` / `Jose.PublicKey::key` from returning `Signature.{PrivateKey,PublicKey}` under `Jose.{PrivateKey,PublicKey}`).
- `scripts/check-parity.mjs` independently audits all `*/types.generated.mbt` getters and fails CI if `ambiguous-getter-owner > 0`.
- `INT32_RETURN_FIELD_TABLE` (in `scripts/effect-manifest.mjs`, keyed by `<Pkg>.<Handle>.<tsField>`) maps 42 strictly-integer contract fields (`State.Stats::*`, `Effect.DurationPartsOut::*`, `Data.PartsWithWeekday::*`, `Net.HostPort::port`, `Cluster.{RunnerAddress::port, ShardId::id}`, `Http.HttpServerResponse::status`, `FileSystem.FileInfo::mode`, `SqlPg.SqlPgResult::row_count`, etc.) to `Int32` / `Int32?` via `@ffi.ffi_to_int32`. Unbounded or non-integral fields (`Dequeue::capacity`, timestamps, file sizes, unsigned OIDs) stay `Double`.

## Static `#module` vs lazy `import()` duality

- Core `effect/*` modules and **148 peer-free `@effect/*` modules** use static `#module("...")` ESM imports for callable functions (tree-shakable, zero Promise overhead).
- Dynamic `import("...")` is permitted **only** when:
  1. The upstream module has non-empty `importedPeerDeps` in IR (e.g., `pg`, `mysql2`, `better-sqlite3`, `react`, `solid-js`, `vue`, `@opentelemetry/*`), preventing import-time crashes when optional peer packages are not installed, OR
  2. The export is a non-callable constant `Layer` wrapped in `Layer::unsafe_from_promise`.
- `scripts/check-parity.mjs` enforces `0 unjustified` lazy `import()` externs across all 61 packages.

## Caching, write-if-changed & determinism

- **IR cache**: `scripts/tsrs-ir.mjs` writes `_build/tsrs-ir.json` (gitignored, currently `schemaVersion: 8`). Reused automatically across `gen-effect.mjs` and `check-parity.mjs` runs; pass `--force` (`./scripts/effect-build.sh generate --force`) to rebuild.
- **Write-if-changed**: `gen-effect.mjs`, `gen-schema.mjs`, and `gen-service.mjs` compare formatted output against the existing file on disk and skip `writeFileSync` when identical, preserving mtimes so warm `moon check` stays incremental.
- **Deduplicated FFI helpers**: `gen-effect.mjs` hashes JS option-bag builder bodies per package so identical `ffi_opts_*` shapes emit once.
- **Deterministic output**: Sorted package/type/enum order, source-ordered `<mod>.generated.mbt` exports, formatted through `moonfmt`, zero machine-local paths (`machine-local-paths = 0`), and every generated `pub fn` carries valid `/// - **Upstream**:` or `/// - **Extension**:` provenance (`undocumented = 0`, `stale-upstream = 0`).
