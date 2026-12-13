# effect (`mbt-effect`)

Effect v4 for MoonBit (`opraying/effect`, `js` target). An `Effect[A, E, R]` is the JavaScript Effect object itself with phantom type parameters; there is no second runtime and no generated `.ts`/`.js` glue. UI subpaths (`effect/ui/*`) belong to `opraying/effect-ui`.

## Layout

| Path | Role |
| --- | --- |
| `internal/ffi/ffi.mbt` | Shared module-private `extern "js"` helpers and `Js` type |
| `Async/`, `Interop/`, `Protobuf/` | Pure hand-written packages (`Async` is the **only** library package importing `moonbitlang/core/async`) |
| `Effect/`, `Schema/`, `Http/`, `Stream/`, `State/`, `FileSystem/`, `Ai/`, `Cli/`, `Observe/`, `Schedule/`, `Atom/`, `Data/`, ... | Generated `effect/*` and `@effect/*` packages (`<Pkg>/*.generated.mbt` symlinks + hand-written overlays) |
| `generated/` | `opraying/mbt-generated` submodule (branch `effect`); `<Pkg>/*.generated.mbt` are tracked relative symlinks |
| `examples/`, `tests/` | `examples/{app,workbench,combinators,module}` (`examples/module/consumer.ts` is the only hand-written TS); `tests/{inference,infer-env,phase9_verify}` |
| `scripts/` | `effect-build.sh`, `ci.sh`, `check-tree.sh`, `gen-effect.mjs`, `effect-manifest.mjs`, `tsrs-ir.mjs`, `abi.mjs`, `check-extern-abi.mjs`, `gen-dts.mjs`, `infer-env.mjs`, `check-*.mjs`, `pack-sdk.sh`, `TRANSLATOR.md` |
| `BUILD.md`, `README.md` | Build/generate cookbook and human introduction |

## Invariants

- **Generated bindings**: Stubs live in the `generated/` submodule (`opraying/mbt-generated`, branch `effect`) and are linked as tracked `<Pkg>/*.generated.mbt` symlinks. Never hand-edit `*.generated.mbt`, `examples/*/dist/`, or `pkg.generated.mbti`; after regenerating, commit inside `generated/` and bump the submodule pointer. Hand-written `pub fn`s keep `- **Upstream**:` / `- **Extension**:` tags (`check-parity.mjs --check`).
- **No generated TypeScript or JavaScript, ever**: `check-tree.sh` and `ci.sh` fail on any `.ts`/`.js`/`.mts`/`.cjs` outside `examples/module/consumer.ts`. Application code (`examples/*`) never contains `extern "js"`.
- **Handles, `#module`, services & environments**: Handles are `#external` (`@ffi.Js` never in public `*.mbti`); `#module` is only for callable functions (peer-dep modules and constant `Layer` exports use lazy `import()`). Services are keyless (`ServiceTag::service_id()`); environments are structs of `@Effect.Provided[S]` fields with zero runtime value; polymorphic `R`/`E` for effects needing/failing with nothing (`NoEnv`/`NoError` when concrete).
- **ESM import & bundler hygiene (bundled + direct Node/Bun)**: Bind callable functions from required core `effect/*` subpaths with static `#module("<subpath>")` named imports so both bundlers (Rolldown/Vite/esbuild tree-shaking) and direct unbundled Node/Bun avoid namespace pinning and async overhead; never pull `effect/Effect`, `effect/Layer`, `effect/Option`, `effect/Result`, `effect/Exit`, or `effect/Cause` via `import()` solely for callable helpers. Reserve dynamic `import()` strictly for optional peer deps (`@effect/vitest`, `@effect/ai-*`, etc.) and non-callable constant/`new Class()` exports. In shared `internal/ffi` modules, keep top-level caches lazy (`Ref[T?] = { val: None }`) with zero eager `extern "js"` / `#module` calls or `Map([])` allocations.
- **`gen` & error/cause contracts**: Inside `gen`, only `eff.bind*`/`g.bind*` suspend; chain after `gen` with `|>`. Never type raw `Pull` or endable `Queue.take` as `Effect[A, E, R]` (return MoonBit options). Error types flowing through decoders must be MoonBit `suberror`s; cross-bundle errors encode via `@Interop.tagged`. Compound `Cause[E]` preserves JS `Cause` via `WeakMap`.
- **JS ABI rules (`scripts/abi.mjs`, `check-extern-abi.mjs`)**: Never pass `Bool?`, `Unit?`, `Char?`, `Byte?`, `Int16?`, `UInt16?`, `Double?`, `Float?`, `#external?`, `T??`, `Array`, `ArrayView`, `StringView`, `BytesView`, `Map`, tuples, `Result`, or `Json` across `extern "js"`. Normalize `Int64`/`UInt`/`Int32` with `ffi_i64_out`/`ffi_u32_out`/`ffi_to_int32`.
- **Hermes verification scope & TS 7.x**: Hermes kit compiles bytecode v100 without a VM — never claim `.hbc` was executed on Hermes VM. TypeScript is 7.x (`typescript/unstable/ast`, no `import ts from "typescript"`).
- **Single-process checking & loop bans**: Always run `./scripts/effect-build.sh check` (one `moon check --deny-warn --target js`). Never loop `for p in ...; moon check "$p"` or `generate "$p"`, never `rm -rf _build` first, and never run `ci.sh` per file save.
- **No machine-local paths or credentials**: Resolve tools via `PATH`, `HERMESC`, `HERMES_KIT_DIR`, and `API_BASELINE_DIR`.

## Forced Recipes

| # | Situation | Command (from repo root) | Forbidden substitutes |
| --- | --- | --- | --- |
| R1 | Inner loop: regenerate one package after generator/manifest edit | `./scripts/effect-build.sh generate <Pkg> --with-deps` then `./scripts/effect-build.sh check` | `for p in ...; generate $p`; `ci.sh` |
| R2 | Regenerate all generated files (`gen-effect`) | `./scripts/effect-build.sh generate` then `./scripts/effect-build.sh check` | per-package loops; deleting `_build/tsrs-ir.json` |
| R3 | Whole-module 0-warning check after `.mbt` edit | `./scripts/effect-build.sh check` | per-package `moon check` loop; `ci.sh` |
| R4 | Runtime tests (debug and release) | `./scripts/effect-build.sh test` / `./scripts/effect-build.sh test --release` | — |
| R5 | Tree, ABI, ref-default, inference & parity invariants | `./scripts/check-tree.sh` + `./scripts/effect-build.sh extern-abi` + `ref-defaults` + `inference` + `parity --signatures --check` | skipping `--check` |
| R6 | PR / release gate (**once** at end) | `./scripts/ci.sh` (with `HERMESC` or `HERMES_KIT_DIR`) | `ci.sh` per save |
| R7 | Consumer SDK tarball & unpacked consumer check | `./scripts/effect-build.sh pack --check` and `./scripts/test-sdk-consumer.sh` | packing without `--check` |
| R8 | Missing / superfluous `R` bounds in app code | `./scripts/effect-build.sh infer-env --prune --structs [path]` | hand-editing dozens of `Has*` bounds |
| R9 | Examples & `gen-dts.mjs` | `./scripts/effect-build.sh example` | skipping `consumer.ts` `tsc` check |
| R10 | Bundle host-global contract & Hermes bytecode v100 | `./scripts/effect-build.sh hermes` | claiming `.hbc` ran on Hermes VM |
| R11 | Public API diff vs baseline | `./scripts/api-snapshot.sh diff` (after `moon info --target js`) | — |
| R14 | Force regeneration bypassing `_build/tsrs-ir.json` | `./scripts/effect-build.sh generate --force` | `rm -rf _build` |
| R15 | Refresh one upstream package | `./scripts/effect-build.sh generate <Pkg>` | full `gen-effect` run |

## Guardrails

- **Write-if-changed**: `gen-effect.mjs` writes `generated/<Pkg>/*.generated.mbt` only when formatted content differs and preserves symlinks so warm `moon check` stays incremental.
- **moonfmt is canonical**: `effect-build.sh generate` ends with `scripts/check-fmt.sh write`, so `generated/**/*.generated.mbt` and every `moon.pkg` it rewrites are moonfmt output; `check-fmt.sh` (CI step 1c2) checks them too.
- **IR cache & translator contract**: `tsrs-ir.mjs` caches IR at `_build/tsrs-ir.json`; pass `--force` (`R14`) instead of deleting `_build/`. Keep emitter/ABI changes synced with [`scripts/TRANSLATOR.md`](scripts/TRANSLATOR.md).
- **Regression check**: After editing `scripts/`, run `../../mbt-platforms/verify-script-ux.sh` and `../../mbt-platforms/bench-platforms.py --only effect --compare ../../mbt-platforms/.bench/after-opt.json`.

## Workspace, Temp Artifacts & Release

- **Shared external workspace (`mbt-workspace`)**: Develop, check, and test this repo as a member of the shared external workspace (`source "$HOME/.cache/mbt/workspaces/core/env.sh"`, initialized via `mbt-workspace ws init`) so all 32 `opraying/*` modules and consumers share one external `_build/` + `ccache`. Do not create or commit in-repo `_build/`, `.mooncakes/`, or `moon.work` (`mbt-workspace ws hygiene` enforces zero in-repo build artifacts); committed `moon.mod` keeps registry version pins only (never `path =` or machine-local paths).
- **Project-local temp & verification artifacts (`scratchpad/`)**: Place all agent-generated temporary files, verification logs, screenshots, recordings, and one-off scripts inside this repo's gitignored & `.moonignore`d `scratchpad/` directory — **never** write to `/tmp`, `$TMPDIR`, or `$HOME`. Never import from or commit `scratchpad/`.
- **Zero-bump daily dev & milestone releases**: Do **not** manually bump `version` in `moon.mod`, edit `pub fn version()`, tag `v*`, or run `moon publish` after edits. Use Conventional Commits (`feat:`, `fix:`, `feat!:` / `BREAKING CHANGE:` for public API removals or signature changes, `docs:`/`test:`/`chore:` for non-release commits) and keep `pkg.generated.mbti` synced (`moon info`). Versioning (`0.x`: breaking → minor, feat/fix → patch), `CHANGELOG.md`, downstream `moon work sync` pins, isolated `MOON_WORK=off` registry gate + `ci package-audit`, consumer acceptance (`holt`, `verx-studio`, `design-studio`), and publishing are automated at milestones via `mbt-workspace` (`milestone plan` → `milestone run` → `milestone remote`; see `mbt-workspace/RELEASE_FLOW.md`).
