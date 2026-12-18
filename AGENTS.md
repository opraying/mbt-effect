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

## Workspace & Temporary Files

- **Shared workspace**: Build/test via `source "$HOME/.cache/mbt/workspaces/core/env.sh"` (one shared `_build/` + `ccache`). Never leave in-repo `_build/`, `.mooncakes/`, or `moon.work` (`mbt-workspace ws hygiene --clean`), and keep registry pins only in `moon.mod`.
- **Temp files (`scratchpad/`)**: Put all agent temp files, logs, screenshots, and probes in `scratchpad/` (gitignored & `.moonignore`d) — never `/tmp`, `$TMPDIR`, or `$HOME`. Never commit or import it.
- **Ephemeral workspaces (exception, must expire)**: A non-core workspace is allowed ONLY for an isolated branch override, a custom member subset absent from core, or parallel-session isolation. It MUST be named with task + date (`$HOME/.cache/mbt/workspaces/<task>-<MMDD>` or `scratchpad/<task>-ws-<MMDD>`) and MUST be deleted at task end. Backstop collector: `mbt-workspace ws gc --clean` (default expiry 48h; `core` and `proofs/` are never collected). Unnamed or undated workspaces are garbage by definition.
- **Task-end cleanup contract (proof-only retention)**: A task is NOT done until cleanup runs. Delete every build workspace/directory you created (cache workspaces, trial `*-ws` dirs, in-repo `_build/`, introduced `node_modules/`/`target/`), then run `mbt-workspace ws hygiene --clean`. Retain ONLY acceptance/handoff proof under `scratchpad/proofs/<MMDD>-<task>/`: screenshots of finished pages, trimmed logs for failures/blockers, and a short report — enough for a human to verify the result and continue the work. Limits per proof dir: at most 20 files and 100 MB total (one representative screenshot per page; tail logs and redact secrets). Everything else left in `scratchpad/` becomes garbage. The final reply MUST carry a cleanup line — `Cleanup: deleted <dirs>; proofs retained at <path> (<n> files, <size>)` — no cleanup line means the task is incomplete.
- **Recovery**: Missing/moved repo → re-run `mbt-workspace ws init ...`; isolated branch build → `mbt-workspace ws init --workspace-dir "$HOME/.cache/mbt/workspaces/<branch>" --override <mod>=<dir>`.

## Development & Release Workflow

- **Daily loop**: Load workspace env → edit across repos → run checks/tests → sync `pkg.generated.mbti` (`moon info`) → commit with Conventional Commits (`feat:`, `fix:`, `feat!:`/`BREAKING CHANGE:` for public API changes, `docs:`/`test:`/`chore:` for non-release changes).
- **No manual versioning**: Never bump `moon.mod` `version`, tag `v*`, or run `moon publish` manually; keep `.moonignore` / `.mbtx` prebuilds clean (`mbt-workspace ci package-audit`).
- **Milestones**: Versioning, `CHANGELOG.md`, `moon work sync` pins, `MOON_WORK=off` gating, consumer acceptance, and publishing are automated in `mbt-workspace` (`milestone plan` → `run` → `remote`; see `mbt-workspace/RELEASE_FLOW.md`).
