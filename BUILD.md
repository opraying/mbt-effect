# Build, Generate & DX Guide (`opraying/effect`)

How to check, test, generate schemas/service bindings/TypeScript declarations, audit Effect v4 parity, and package consumer SDKs for `opraying/effect`.
Architecture invariants and "Do not" rules live in [`AGENTS.md`](AGENTS.md); the high-level package map lives in [`README.md`](README.md).

## 1. Prerequisites & Environment

- **MoonBit toolchain (`moon` / `moonc` v0.10.20)** and **Node.js (>= 22)**: provided reproducibly by `flake.nix`.
- **npm runtime & AST dependencies** (`effect@4.1.5`, `typescript@7.x`, `tsrs@7.1.0-beta.tsrs4`, `@effect/*@4.1.5`, `rolldown`): installed locally into `node_modules/`.
- **Hermes bytecode compiler (`hermesc`, optional)**: resolved in order from `$HERMESC`, `$HERMES_KIT_DIR/bin/hermesc`, or `PATH`. When absent, `./scripts/effect-build.sh hermes` still bundles and executes the bare-VM 4-global check (`console`, `setTimeout`, `TextEncoder`, `TextDecoder`) and skips only the `.hbc` emission step.

```bash
direnv allow                         # or: nix develop
./scripts/effect-build.sh setup      # npm install --no-audit --no-fund
```

`moon.mod` sets `preferred_target = "js"` and `supported_targets = "js"`; every script passes `--target js` explicitly so ambient `MOON_TARGET` settings cannot switch backends.

---

## 2. Unified CLI & Forced Recipes

All developer workflows go through `./scripts/effect-build.sh`. Never loop `moon check` package-by-package.

| Command | Role |
| :--- | :--- |
| `./scripts/effect-build.sh setup` | Install `effect`, `typescript`, and `rolldown` into `node_modules/`. |
| `./scripts/effect-build.sh check` | Run **one** whole-module `moon check --deny-warn --target js`. |
| `./scripts/effect-build.sh test [args...]` | Run `moon test --target js` on Node against `effect` (`-p opraying/effect/<Pkg>` for one package). |
| `./scripts/effect-build.sh test --release` | Run the test suite in release mode (verifies JS constructor/ABI layout relied upon by `@Interop.tagged`). |
| `./scripts/effect-build.sh inference [case...]` | Run the parallel `moonc check` type-inference matrix (`tests/inference/cases/*.mbt`). |
| `./scripts/effect-build.sh infer-env [flags] [path...]` | Auto-apply missing (`--structs`) or unused (`--prune`) `Has*` capability bounds from compiler diagnostics. |
| `./scripts/effect-build.sh check-infer-env [--update]` | Self-test `infer-env` on `tests/infer-env`. |
| `./scripts/effect-build.sh gen-schema <pkg-dir> [--check]` | Derive `<pkg-dir>/schemas.generated.mbt` from `/// @schema` structs and enums. |
| `./scripts/effect-build.sh gen-mbt <spec> <out> ...` | Generate MoonBit service bindings (`<stem>.generated.mbt` + `<stem>_ffi.generated.mbt`) from an `effect/*` `.d.ts`, `src/*.ts`, and `.js` module. |
| `./scripts/effect-build.sh inspect <filter...>` | Dump `tsrs`-resolved TypeScript IR (`A`, `E`, `R`, `Layer`, `Context.Service`) for matching `effect/*` / `@effect/*` modules. |
| `./scripts/effect-build.sh generated [--check]` | Regenerate (or verify up-to-date) all checked-in `*.generated.mbt` files (`gen-mbt` + `gen-effect` + `gen-schema`). |
| `./scripts/effect-build.sh dts <pkg-dir> <out.d.ts>` | Emit a zero-`any` `.d.ts` declaration file for a MoonBit package with `link.js.exports`. |
| `./scripts/effect-build.sh example` | Build and verify `examples/app` + `examples/workbench` on Node, and `examples/module` (`settings.js` + `settings.d.ts`) under `node` and `tsc`. |
| `./scripts/effect-build.sh hermes` | Bundle `examples/app` and `examples/workbench` with `rolldown`, run each in a bare 4-global `vm` context, and compile to Hermes bytecode v100 (`.hbc`). |
| `./scripts/effect-build.sh parity [flags] [filter...]` | 3-way audit across `effect@4.x` + `@effect/*` and all 61 MBT `*/pkg.generated.mbti` files (`--missing`, `--signatures`, `--markdown`, `--json`, `--check`). |
| `./scripts/effect-build.sh publish-check` | Verify `generated --check`, 0-warning `check`, and `.moonignore` archive contents (`moon package --list`). |
| `./scripts/effect-build.sh pack [--check]` | Stage consumer source SDK tarball `_release/effect-<version>.tar.gz` (optionally running `moon check` on the unpacked stage). |

### Forced Recipes

| # | Situation | Command (from repo root) |
| :--- | :--- | :--- |
| **R1** | Inner-loop type-check after any `.mbt` edit | `./scripts/effect-build.sh check` |
| **R2** | Runtime tests (debug, or release when JS object shape matters) | `./scripts/effect-build.sh test` / `./scripts/effect-build.sh test --release` |
| **R3** | Public signature or trait-inference change | `./scripts/effect-build.sh inference` |
| **R4** | Missing or superfluous `R : Has...` bounds in application code | `./scripts/effect-build.sh infer-env --prune --structs [pkg-dir]` |
| **R5** | Edited a `/// @schema` type, `gen-schema.mjs`, `gen-mbt.mjs`, or `effect` version | `./scripts/effect-build.sh generated` |
| **R6** | Edited `examples/*` or `scripts/gen-dts.mjs` | `./scripts/effect-build.sh example` |
| **R7** | Bundle/host-global or Hermes compatibility check | `HERMES_KIT_DIR=/path/to/hermes-kit ./scripts/effect-build.sh hermes` |
| **R8** | Auditing or upgrading upstream `effect` npm version | `./scripts/effect-build.sh parity --check` |
| **R9** | Full pre-PR / release gate (run once at the end) | `./scripts/ci.sh` |

---

## 3. Code Generation & Maintenance Workflows

No generator ever writes `.ts` or `.js` glue into the repository. Generators emit ordinary checked-in `.mbt` sources (plus ignored `dist/*.d.ts` outputs for TypeScript consumers).

### 3.1 Schema Derivation (`gen-schema`)

Annotate concrete `struct` or labelled-payload `enum` declarations with `/// @schema` (and optional `/// @schema.key "wireName"` field/variant overrides):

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

Run `./scripts/effect-build.sh gen-schema <pkg-dir>` (the target `moon.pkg` must import `"opraying/effect/Schema"`). It writes `<pkg-dir>/schemas.generated.mbt` with `task_record_schema()` and `task_event_schema()`.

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

### 3.2 Effect Service Binding Generator (`gen-mbt`)

`scripts/gen-mbt.mjs` reads an installed `effect/*` module's `.d.ts` AST (via `typescript/unstable/sync`) and its `.js` runtime `Context.Service` key string, then emits formatted MoonBit service bindings:

```bash
./scripts/effect-build.sh gen-mbt effect/persistence/KeyValueStore Persistence/kvs.generated.mbt \
  --service KeyValueStore \
  --error KeyValueStoreError=decode_kvs_error
```

What `gen-mbt` generates automatically:
- `#external pub type <S>` + `pub impl @Effect.ServiceTag for <S>` bound to the exact upstream runtime `key`.
- `pub(open) trait Has<S> { fn <s_cap>(Self) -> @Effect.Provided[<S>] }`.
- `pub impl Has<S> for @Effect.Provided[<S>]` so single-service layers and `Effect::provide_one` work directly with **zero** wrapper struct or `.prove(...)` boilerplate.
- Accessor `pub fn[E, R : Has<S>] <s>() -> @Effect.Effect[<S>, E, R]` and typed methods for `Effect`, `Stream`, `Sink`, `Option`, and synchronous returns (adding `R : @Effect.HasScope` automatically whenever the upstream method requires `Scope`).

Run `./scripts/effect-build.sh generated --check` in CI to ensure all split `gen-mbt` (`<stem>.generated.mbt` + `<stem>_ffi.generated.mbt`), `gen-effect` (`ffi.generated.mbt` + `types.generated.mbt` + source-ordered `<mod>.generated.mbt`), and `schemas.generated.mbt` files match their generators byte-for-byte.

Hand-written `pub fn` declarations across all 61 packages carry `/// - **Upstream**:` or `/// - **Extension**:` doc records (`node scripts/stamp-handwritten-docs.mjs`); `gen-effect.mjs` respects `- **Upstream**:` records when regenerating and never overwrites hand-written symbols.

### 3.3 TypeScript Declaration Generator (`gen-dts`)

When a MoonBit package exports functions to TypeScript via `link.js.exports` in `moon.pkg`:

```bash
moon build examples/module --target js --release
./scripts/effect-build.sh dts examples/module examples/module/dist/settings.d.ts
```

`gen-dts` parses `<pkg>/pkg.generated.mbti` + package sources and emits strict, zero-`any` TypeScript signatures:
- `@Effect.Effect[A, E, R]` -> `Effect.Effect<A, E, R>` (`@Effect.NoError` -> `never`, `@Effect.NoEnv` -> `never`).
- `@Interop.Tagged[MyError]` -> discriminated `{ readonly _tag: ... }` union matching `@Interop.tagged` runtime prototypes.
- `@Effect.Provided[S]` and multi-service structs -> exact TypeScript service union (`FileSystem.FileSystem | Scope.Scope | ...`).
- `@Effect.Layer`, `@Stream.Stream`, `@Schedule.Schedule`, `@Schema.Schema`, and `@Effect.ManagedRuntime` preserve all type parameters.

### 3.4 Upstream Effect Parity Auditor (`parity`)

When upgrading `effect` in `package.json` or planning new package coverage, use `scripts/check-parity.mjs`:

```bash
./scripts/effect-build.sh parity                         # Per-package & overall summary
./scripts/effect-build.sh parity effect/Effect Schema    # Drill down into specific modules or MBT packages
./scripts/effect-build.sh parity --missing Sql           # List only unbound candidates + concise TS AST signatures
./scripts/effect-build.sh parity --signatures            # Reverse .mbti provenance & TS/MBT signature audit
./scripts/effect-build.sh parity --markdown PARITY.md    # Write full Markdown report
./scripts/effect-build.sh parity --json                  # Machine-readable JSON output
./scripts/effect-build.sh parity --check                 # CI gate
```

`--check` enforces three invariants:
1. **0 unclassified `effect/*` modules** — any new module introduced by an `effect` npm upgrade fails the gate until explicitly classified in `BOUND_MODULES`, `MBT_STDLIB_MODULES`, `TS_PLUMBING_MODULES`, or `OUT_OF_SCOPE_MODULES`.
2. **0 broken `SEMANTIC_EQUIV` targets** — every idiomatic MoonBit mapping is verified against `*/pkg.generated.mbti` so renamed functions cannot leave stale claims.
3. **Bound member ratchet** — `totalBoundMembers >= MIN_BOUND_RATCHET`.

### 3.5 API Baseline Snapshots, Consumer Tarball & Local Registry

```bash
# Save or diff public .mbti interfaces (defaults to $API_BASELINE_DIR)
API_BASELINE_DIR=./_baseline ./scripts/api-snapshot.sh save
API_BASELINE_DIR=./_baseline ./scripts/api-snapshot.sh diff

# Verify .moonignore exclusions and 0-warning check
./scripts/effect-build.sh publish-check

# Build consumer source SDK tarball at _release/effect-<version>.tar.gz and type-check staged sources
./scripts/effect-build.sh pack --check
```

- **Consumer workspace (`moon.work`)**: unpack `_release/effect-<version>.tar.gz` alongside your app, list both members in `moon.work`, and install the matching `effect` npm package in the JS host root.
- **Self-hosted local registry**: verify `MOON_HOME/config.json` points exclusively to loopback (`127.0.0.1` / `localhost`) with `MOON_REGISTRY_API=1` and `MOONCAKES_REGISTRY` unset before running `moon publish`.

---

## 4. Idiomatic MoonBit <-> Effect DX Quick Reference

### 4.1 `ToDuration` Polymorphic Time Spans

Any function taking `D : @Effect.ToDuration` (`@Effect.sleep`, `Effect::delay`, `Effect::timeout`, `Effect::timeout_or_else`, `@Schedule.Schedule::{spaced, fixed, exponential}`, `@Stream.Stream::debounce`, `@Atom.Atom::debounce`) accepts:

| Input Form | Example | Meaning |
| :--- | :--- | :--- |
| `Int` (`Int32`) / `Int64` / `Double` | `@Effect.sleep(50)` | Milliseconds (`50ms`) |
| `@Effect.Duration` | `@Effect.sleep(@Effect.seconds(2))` | Explicit `Duration` (`millis`, `seconds`, `minutes`, `hours`, `days`) |
| `String` | `@Effect.sleep("250 millis")` | Effect human duration (`"100 millis"`, `"5 seconds"`, `"2 minutes"`) |

Use `@Effect.Duration::parse(s)` or `@Effect.Duration::from_iso(iso)` when parsing untrusted user strings into `Duration?`.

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

Inside `@Effect.gen(g => { ... })`, prefer the postfix `.bind*` family so long combinator chains read left-to-right and pair cleanly with native `catch`:
- `eff.bind(g)` (or prefix `g.bind(eff)`, or `eff[g]` / `eff.yield_(g)`, or `eff |> @Effect.yield_in(g)`) — suspend on `Effect[A, E, R]` with matching `E` and `R`.
- `eff.bind_other(g) catch { MyErr(x~) => ... }` — suspend on heterogeneous error `E2`, handled inline via exhaustive MoonBit pattern matching.
- `eff.bind_ok(g)` — bind infallible `Effect[A, NoError, R]` (`noraise` in any `Gen[E, R]`).
- `eff.bind_map(g, e => MyErr(e))` — adapt `E2 -> E` inline for closed `suberror` unions.
- `g.widen(eff)` — bind any `Effect[A, E2, R]` (`E2 : Error`) inside `Gen[Error, R]` without `fn(e) -> Error { e }`.
- `g.try_sync(() => parse(raw), e => BadInput(e))` — run synchronous `() -> A raise E2` inside `Gen[E, R]`.
- `g.try_widen(() => parse(raw))` — run synchronous `() -> A raise E2` inside `Gen[Error, R]`, widening `E2` to `Error` automatically.
- `g.unwrap_result(res)` / `g.unwrap_option(opt, () => NotFound)` — lift `Result[A, E]` or `A?` into the `gen` error channel.
- Outside `gen` (pipeline recovery): `eff.catch_all_succeed(e => "\{e.kind()}:...")` converts any `E` to pure `A` with field getters on `GraphQLError`, `AiError`, `HttpClientError`, `SqlError`, `PlatformError`, `KeyValueStoreError`, `PropertyFailure`, etc.

### 4.4 Single-Service `Provided[S]` vs Multi-Service Environments

- **Single service (zero struct, zero proof closure):**
  Every `gen-mbt` service (and built-in `Scope` / service packages with `impl HasS for @Effect.Provided[S]`) satisfies `R : HasS` directly via `@Effect.Provided[S]`:
  ```mbt nocheck
  fn[R : @FileSystem.HasFileSystem] read_cfg() -> @Effect.Effect[String, @FileSystem.PlatformError, R] {
    @FileSystem.file_system().flat_map(fs => fs.read_file_string("/app/config.json"))
  }

  let via_layer = read_cfg().provide_layer(@FileSystem.layer(@FileSystem.memory()))
  let via_value = read_cfg().provide_one(@FileSystem.memory())
  ```
- **Multiple services (`R : HasA + HasB`):**
  Declare an environment struct of `@Effect.Provided[...]` fields, compose layers with `@Effect.Layer::merge2`..`merge5`, and let `./scripts/effect-build.sh infer-env --prune --structs` maintain `fn[R : Has...]` bounds and struct `impl`s automatically.
