# Build, Generate & DX Guide (`opraying/effect`)

How to check, test, generate bindings/schemas/services/TypeScript declarations, audit Effect v4 parity, and package consumer SDKs for `opraying/effect`.
Architecture invariants and "Do not" rules live in [`AGENTS.md`](AGENTS.md); the authoritative generator contract lives in [`scripts/TRANSLATOR.md`](scripts/TRANSLATOR.md); the high-level package map lives in [`README.md`](README.md).

## 1. Prerequisites & Environment

- **MoonBit toolchain (`moon` / `moonc` v0.10.20)** and **Node.js (>= 22)** / **Bun**: provided reproducibly by `flake.nix`.
- **JS runtime & AST dependencies** (`effect@4.1.5`, `typescript@7.x`, `tsrs@7.1.0-beta.tsrs4`, `@effect/*@4.1.5`, `rolldown`): pinned via `bun.lock` and installed into `node_modules/`.
- **Hermes bytecode compiler (`hermesc`, optional)**: resolved in order from `$HERMESC`, `$HERMES_KIT_DIR/bin/hermesc`, or `PATH`. When absent, `./scripts/effect-build.sh hermes` still bundles and executes the bare-VM 4-global check (`console`, `setTimeout`, `TextEncoder`, `TextDecoder`) and skips only `.hbc` emission.

```bash
direnv allow                         # or: nix develop
./scripts/effect-build.sh setup      # bun install --frozen-lockfile --ignore-scripts (npm fallback)
```

`moon.mod` sets `preferred_target = "js"` and `supported_targets = "js"`; every script passes `--target js` explicitly so ambient `MOON_TARGET` settings cannot switch backends.

---

## 2. Unified CLI & Forced Recipes

All developer workflows go through `./scripts/effect-build.sh` (aligned with the 6 standard `opraying/*` platform verbs `generate`, `check`, `test`, `build`, `run`, `pack`). Never loop `moon check` package-by-package.

| Command | Role |
| :--- | :--- |
| `./scripts/effect-build.sh setup` | Install `effect`, `@effect/*`, `typescript`, `tsrs`, and `rolldown` into `node_modules/` via `bun install --frozen-lockfile --ignore-scripts` (npm fallback). |
| `./scripts/effect-build.sh generate [Pkg ...] [--with-deps] [-j N] [--force] [--check]` | Regenerate (or `--check`) all `*.generated.mbt` files (`gen-effect` + `gen-schema` + `gen-service`). Alias: `generated [--check]`. |
| `./scripts/effect-build.sh check [Pkg ...]` | Run **one** `moon check --deny-warn --target js` process (whole module or named packages). |
| `./scripts/effect-build.sh test [args...]` | Run `moon test --target js` on Node (`--release` verifies JS object/constructor layout; `-p opraying/effect/<Pkg>` filters one package). |
| `./scripts/effect-build.sh build <path> [args...]` | Run `moon build <path> --target js` (fails cleanly if `<path>` is omitted). |
| `./scripts/effect-build.sh run <path> [-- args...]` | Run `moon run <path> --target js` (fails cleanly if `<path>` is omitted). |
| `./scripts/effect-build.sh pack [--generate] [--check]` | Stage consumer source SDK tarball `_release/effect-<version>.tar.gz` via `scripts/pack-sdk.sh` (`--check` runs `moon check --deny-warn --target js` on unpacked stage). |
| `./scripts/effect-build.sh extern-abi` | Lint every `extern "js"` declaration across all packages against `moonc v0.10.20` JS ABI rules (`scripts/check-extern-abi.mjs`). |
| `./scripts/effect-build.sh ref-defaults` | Verify every `UpstreamReference::default_value()` matches upstream JS defaults (`scripts/check-ref-defaults.mjs`). |
| `./scripts/effect-build.sh inference [case...]` | Run the parallel `moonc check` 95-case type-inference matrix (`tests/inference/cases/*.mbt`). |
| `./scripts/effect-build.sh infer-env [flags] [path...]` | Auto-apply missing (`--structs`) or unused (`--prune`) `Has*` capability bounds from compiler diagnostics. |
| `./scripts/effect-build.sh check-infer-env [--update]` | Self-test `infer-env` on `tests/infer-env`. |
| `./scripts/effect-build.sh gen-schema <pkg-dir> [--check]` | Derive `<pkg-dir>/schemas.generated.mbt` from `/// @schema` structs, enums, and suberrors. |
| `./scripts/effect-build.sh gen-service <pkg-dir> [--check]` | Derive `<pkg-dir>/services.generated.mbt` from `/// @service` and `/// @env` structs. |
| `./scripts/effect-build.sh inspect <filter...>` | Dump `tsrs` v8 semantic IR (`A`, `E`, `R`, `Layer`, `Context.Service`, `returnFields`) for matching `effect/*` / `@effect/*` modules. |
| `./scripts/effect-build.sh dts <pkg-dir> <out.d.ts>` | Emit a zero-`any` `.d.ts` declaration file for a MoonBit package with `link.js.exports`. |
| `./scripts/effect-build.sh example` | Build and verify `examples/app`, `examples/workbench`, `examples/combinators` (diff vs `expected.txt`), and `examples/module` (`settings.js` + `settings.d.ts` + `consumer.ts` `tsc`). |
| `./scripts/effect-build.sh hermes` | Bundle `examples/app` and `examples/workbench` with `rolldown`, run each in a bare 4-global `vm` context, and compile to Hermes bytecode v100 (`.hbc`). |
| `./scripts/effect-build.sh parity [flags] [filter...]` | Full TypeScript <-> MoonBit parity & soundness audit across all 61 packages (`--missing`, `--signatures`, `--markdown`, `--json`, `--check`). |
| `./scripts/effect-build.sh publish-check` | Verify `generated --check`, `check-tree.sh`, `extern-abi`, 0-warning `check`, and clean `.moonignore` archive contents (`moon package --list`). |
| `./scripts/check-tree.sh` | Verify hand-written `@Pkg.` imports match `moon.pkg`, zero `extern "js"` in `examples/`, zero `moonbitlang/async` outside `Async/`, zero stray `.ts`/`.js` files. |
| `./scripts/test-sdk-consumer.sh` | Unpack `_release/effect-<version>.tar.gz` into a clean temp `moon.work` consumer and run `moon check --deny-warn`, `moon build --release`, and `node`. |
| `./scripts/new-app.sh <name>` | Scaffold a minimal runnable MoonBit Effect app under `examples/<name>/`. |

### Forced Recipes

| # | Situation | Command (from repo root) |
| :--- | :--- | :--- |
| **R1** | Inner loop: regenerate one package after a generator/manifest edit | `./scripts/effect-build.sh generate <Pkg> --with-deps` then `./scripts/effect-build.sh check` |
| **R2** | Regenerate all checked-in generated files (`gen-effect` + `gen-schema` + `gen-service`) | `./scripts/effect-build.sh generate` then `./scripts/effect-build.sh check` |
| **R3** | Inner-loop whole-module 0-warning check after any `.mbt` edit | `./scripts/effect-build.sh check` |
| **R4** | Runtime tests (debug, or `--release` when JS object shape matters) | `./scripts/effect-build.sh test` / `./scripts/effect-build.sh test --release` |
| **R5** | Tree, ABI, ref-defaults, inference & parity invariants | `./scripts/check-tree.sh` + `./scripts/effect-build.sh extern-abi` + `ref-defaults` + `inference` + `parity --signatures --check` |
| **R6** | Full pre-PR / release gate (run **once** at the end) | `./scripts/ci.sh` |
| **R7** | Consumer SDK tarball & unpacked consumer smoke | `./scripts/effect-build.sh pack --check` and `./scripts/test-sdk-consumer.sh` |
| **R8** | Missing or superfluous `R : Has...` bounds in application code | `./scripts/effect-build.sh infer-env --prune --structs [pkg-dir]` |
| **R9** | Edited `examples/*` or `scripts/gen-dts.mjs` | `./scripts/effect-build.sh example` |
| **R10** | Bundle/host-global or Hermes compatibility check | `HERMES_KIT_DIR=/path/to/hermes-kit ./scripts/effect-build.sh hermes` |
| **R11** | Public API diff against the `0.3.0` baseline | `./scripts/api-snapshot.sh diff` |
| **R14** | Force regeneration bypassing `_build/tsrs-ir.json` cache | `./scripts/effect-build.sh generate --force` |
| **R15** | Refresh `/// @schema` or `/// @service` / `/// @env` derived files only | `./scripts/effect-build.sh gen-schema <dir>` / `./scripts/effect-build.sh gen-service <dir>` |

---

## 3. Code Generation & Maintenance Workflows

No generator ever writes `.ts` or `.js` glue into the repository. All three `.mbt` emitters (`gen-effect.mjs`, `gen-schema.mjs`, `gen-service.mjs`) are **write-if-changed** so warm `moon check` stays incremental. See [`scripts/TRANSLATOR.md`](scripts/TRANSLATOR.md) for the complete ABI and emission contract.

### 3.1 Schema Derivation (`gen-schema`)

Annotate concrete `struct`, `enum`, or `suberror` declarations with `/// @schema` (and optional `/// @schema.key "wireName"` field/variant overrides):

```mbt nocheck
/// @schema
pub(all) struct TaskRecord {
  id : Int64
  /// @schema.key "displayTitle"
  title : String
  span : (Int, Int)
  payload : Bytes
  meta : Map[String, String]
  extra : Json?
}

/// @schema
pub(all) enum TaskEvent {
  Created(task~ : TaskRecord)
  Closed(id~ : Int64, reason~ : String?)
  Heartbeat
}
```

Run `./scripts/effect-build.sh gen-schema <pkg-dir>` (target `moon.pkg` must import `"opraying/effect/Schema"`). It writes `<pkg-dir>/schemas.generated.mbt`.

**Supported `/// @schema` field & payload types:**

| MoonBit Type | Generated `@Schema` Combinator | JSON / Wire Representation |
| :--- | :--- | :--- |
| `Int` / `Int32` | `@Schema.int()` | 32-bit integer `number` |
| `Int64` | `@Schema.int64()` | Lossless decimal `string` (`"-9223372036854775808"`..`"9223372036854775807"`) |
| `Double` | `@Schema.number()` | Finite IEEE-754 `number` |
| `String`, `Bool` | `@Schema.string()`, `@Schema.bool()` | `string`, `boolean` |
| `Bytes` | `@Schema.bytes_base64()` | Standard Base64 `string` |
| `Json` | `@Schema.json()` | Arbitrary JSON value (`Null`, `Bool`, `Number`, `String`, `Array`, `Object`) |
| `@Schema.Unknown` | `@Schema.unknown()` | Unvalidated pass-through value |
| `T?` | `@Schema.nullable(...)` | `T \| null` (`None` <-> `null`) |
| `FixedArray[T]` / `Array[T]` | `@Schema.array(...)` / `@Schema.array_of(...)` | JSON `Array` |
| `Map[String, V]` | `@Schema.record_map(...)` | JSON object `{ [key: string]: EV }` |
| `(A, B)` .. `(A, B, C, D)` | `@Schema.tuple2` .. `@Schema.tuple4` | Fixed-length 2..4 element tuple `[EA, ...]` |
| Other `/// @schema` type `Foo` | `foo_schema()` | Nested struct or `_tag` discriminated union |

### 3.2 Service & Environment Derivation (`gen-service`)

Annotate service records with `/// @service` (generating `ServiceTag`, `Has<S>`, `impl Has<S> for Provided[<S>]`, accessor, and typed method forwarders) and multi-service environment structs with `/// @env` (generating `impl Has<S> for Env` for every `@Effect.Provided[S]` field):

```mbt nocheck
/// @service
pub struct Clock { now : () -> @Effect.Effect[Int64, @Effect.NoError, @Effect.NoEnv] }

/// @env
pub struct AppEnv {
  clock : @Effect.Provided[Clock]
  fs : @Effect.Provided[@FileSystem.FileSystem]
}
```

Run `./scripts/effect-build.sh gen-service <pkg-dir>` to emit `<pkg-dir>/services.generated.mbt`.

### 3.3 Effect Ecosystem Binding Generator (`gen-effect`)

`scripts/gen-effect.mjs` reads `tsrs` semantic IR v8 (`_build/tsrs-ir.json`) extracted from `effect@4.1.5` and all 24 `@effect/*` packages, then emits formatted MoonBit bindings per package (`ffi.generated.mbt`, `types.generated.mbt`, and source-ordered `<mod>.generated.mbt`):

- `#external pub type <S>`, `ServiceTag`, `Has<S>`, `impl Has<S> for @Effect.Provided[<S>]`, and typed methods (`Effect`, `Stream`, `Sink`, `Option`, sync) with automatic `R : @Effect.HasScope` propagation.
- **393 auto-generated data-record getters** across 150 `#external` handle types from IR v8 `returnFields` (with 42 curated `Int32` integer-contract getters in `INT32_RETURN_FIELD_TABLE` and strict multi-owner declaration checking enforced by `ambiguous-getter-owner = 0`).
- **18 auto-generated callback option fields** (Bucket C) as optional MoonBit closure labelled parameters.
- **113 plain-object `from_json` constructors** admitted strictly by IR `isJsonObject = true`.
- Hand-written `pub fn` declarations across all 61 packages carry `/// - **Upstream**:` or `/// - **Extension**:` provenance tags; `gen-effect.mjs` respects hand-written overlays and never overwrites them.

### 3.4 TypeScript Declaration Generator (`gen-dts`)

When a MoonBit package exports functions to TypeScript via `link.js.exports` in `moon.pkg`:

```bash
./scripts/effect-build.sh build examples/module --release
./scripts/effect-build.sh dts examples/module examples/module/dist/settings.d.ts
```

`gen-dts` parses `<pkg>/pkg.generated.mbti` + package sources and emits strict, zero-`any` TypeScript signatures (`Effect`, `Layer`, `Stream`, `Schedule`, `Schema`, `ManagedRuntime`, `@Interop.Tagged[E]` unions, and multi-service `R` unions).

### 3.5 Upstream Effect Parity Auditor (`parity`)

```bash
./scripts/effect-build.sh parity                         # Per-package & overall summary
./scripts/effect-build.sh parity effect/Effect Schema    # Drill down into specific modules or MBT packages
./scripts/effect-build.sh parity --missing Sql           # List only unbound candidates + TS signatures
./scripts/effect-build.sh parity --signatures            # Reverse .mbti provenance & TS/MBT signature audit
./scripts/effect-build.sh parity --markdown API_PARITY.md
./scripts/effect-build.sh parity --check                 # CI gate
```

`--check` enforces: `0` unclassified modules of 435, `0` deferred, `24/24` `@effect/*` packages, `0` broken `SEMANTIC_EQUIV`, `0` undocumented `pub fn`s, `0` stale `- **Upstream**:` refs, `0` `unsound-free-E`, `0` `undecoded-nested-E`, `0` `ambiguous-getter-owner`, `0` machine-local path leaks, `0` unjustified lazy `import()`s, consume-only & bound-member ratchets.

### 3.6 API Baseline Snapshots, Consumer Tarball & Local Registry

```bash
# Save or diff public .mbti interfaces (defaults to $API_BASELINE_DIR)
API_BASELINE_DIR=./_baseline ./scripts/api-snapshot.sh save
API_BASELINE_DIR=./_baseline ./scripts/api-snapshot.sh diff

# Verify tree, extern ABI, .moonignore archive contents, and 0-warning check
./scripts/effect-build.sh publish-check

# Stage consumer source SDK tarball at _release/effect-<version>.tar.gz and check stage
./scripts/effect-build.sh pack --check

# Unpack tarball into a clean temp moon.work consumer and run end-to-end
./scripts/test-sdk-consumer.sh
```

- **Consumer workspace (`moon.work`)**: unpack `_release/effect-<version>.tar.gz` alongside your app, list both members in `moon.work`, and install the matching `effect` npm package in the JS host root.
- **Self-hosted local registry**: verify `MOON_HOME/config.json` points exclusively to loopback (`127.0.0.1` / `localhost`) with `MOON_REGISTRY_API=1` and `MOONCAKES_REGISTRY` unset before running `moon publish`.

---

## 4. Idiomatic MoonBit <-> Effect DX Quick Reference

### 4.1 Polymorphic Input Traits (`ToDuration`, `ToDateTimeInput`, `ToByteSize`)

- **`ToDuration`**: accepted by `@Effect.sleep`, `Effect::delay`, `Effect::timeout`, `@Schedule.Schedule::{spaced, fixed, exponential}`, `@Stream.Stream::debounce`, `@Atom.Atom::debounce`, and all cache/pool/rc-map TTL builders:
  - `Int32` / `Int64` / `Double` (milliseconds), `@Effect.Duration` (`millis`, `seconds`, `minutes`, `hours`, `days`), or `String` (`"250 millis"`, `"5 seconds"`).
  - Read integer duration components via `dur.parts()` -> `DurationPartsOut::{days, hours, minutes, seconds, millis, nanos}` (all `Int32`).
- **`ToDateTimeInput`** (`@Data.DateTimeInput::from(...)`): accepts `@Data.Utc`, `@Data.Zoned`, `@Data.DateTimeParts`, `Double` / `Int64` epoch ms, or ISO `String`.
  - Zero-cost upcasts `utc.to_date_time()` / `zoned.to_date_time()` unlock all `@Data.DateTime::*` methods (`to_parts_utc()` returns `PartsWithWeekday` with `Int32` `year`/`month`/`day`/`hour`/`minute`/`second`/`millisecond`/`week_day` getters).
- **`ToByteSize`** (`@FileSystem.ByteSizeInput::from(...)`): accepts `Int32`, `Int64`, `Double`, or `@FileSystem.ByteSize`.

### 4.2 `Json` <-> `Schema` & Synchronous Codecs

| Goal | Idiomatic API |
| :--- | :--- |
| Validate arbitrary `Json` field/payload | `@Schema.json()` (`Schema[Json, Unknown]`) |
| 64-bit integer or binary `Bytes` on JSON wire | `@Schema.int64()`, `@Schema.bytes_base64()`, `@Schema.bytes_hex()` |
| Effectful JSON string decode / encode | `schema.decode_json(text)` / `schema.encode_json(value)` |
| Synchronous JSON string decode / encode | `schema.decode_json_sync(text)` / `schema.encode_json_sync(value, indent=2)` (`raise SchemaError`) |
| Decode / encode MoonBit `Json` AST values | `schema.decode_json_value(j)` / `schema.decode_json_value_sync(j)` / `schema.encode_json_value(v)` / `schema.encode_json_value_sync(v)` |
| Non-throwing option / boolean check | `schema.decode_option(raw)` (`T?`), `schema.is_valid(raw)` (`Bool`) |

### 4.3 Direct-Style `@Effect.gen` Helpers

Inside `@Effect.gen(g => { ... })`, prefer the postfix `.bind*` family so chains read left-to-right and pair cleanly with native `catch`:
- `eff.bind(g)` (or `g.bind(eff)`, `eff[g]`, `eff.yield_(g)`) — suspend on `Effect[A, E, R]` with matching `E` and `R`.
- `eff.bind_other(g) catch { MyErr(x~) => ... }` — suspend on heterogeneous error `E2`, handled inline via exhaustive MoonBit pattern matching.
- `eff.bind_ok(g)` — bind infallible `Effect[A, NoError, R]` (`noraise` in any `Gen[E, R]`).
- `eff.bind_map(g, e => MyErr(e))` — adapt `E2 -> E` inline for closed `suberror` unions.
- `g.widen(eff)` / `g.try_sync(...)` / `g.try_widen(...)` / `g.unwrap_result(res)` / `g.unwrap_option(opt, () => NotFound)`.
- Outside `gen`: `eff.catch_all_succeed(e => ...)` recovers any `E` with typed getters on `PlatformError`, `HttpClientError`, `SqlError`, `GraphQLError`, `AiError`, `KeyValueStoreError`, `SocketError`, `NetAddressError`, `JoseError`, `UpstreamError`, etc.

### 4.4 Single-Service `Provided[S]` vs Multi-Service Environments

- **Single service (zero struct, zero proof closure):** every generated service implements `Has<S>` for `@Effect.Provided[<S>]`, so `eff.provide_layer(layer)` and `eff.provide_one(svc)` work directly.
- **Multiple services (`R : HasA + HasB`):** annotate an environment struct with `/// @env` (derived by `gen-service`) or use `./scripts/effect-build.sh infer-env --prune --structs`, and compose layers with `@Effect.Layer::merge2`..`merge5`.
