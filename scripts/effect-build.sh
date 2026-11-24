#!/usr/bin/env bash
# Unified check, test, generator, example and Hermes CLI for mbt-effect.
#
# Usage:
#   ./scripts/effect-build.sh setup
#   ./scripts/effect-build.sh check
#   ./scripts/effect-build.sh test [moon test args...]
#   ./scripts/effect-build.sh inference [case ...]
#   ./scripts/effect-build.sh infer-env [--prune] [--structs] [--dry-run] [path ...]
#   ./scripts/effect-build.sh gen-schema <package-dir> [--check]
#   ./scripts/effect-build.sh gen-service <package-dir> [--check]
#   ./scripts/effect-build.sh gen-mbt <module-specifier> <out.generated.mbt> --service <Interface> [...]
#   ./scripts/effect-build.sh generated [--check]
#   ./scripts/effect-build.sh dts <package-dir> <out.d.ts>
#   ./scripts/effect-build.sh example
#   ./scripts/effect-build.sh hermes
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"
cd "${REPO_ROOT}"

usage() {
  cat <<'EOF'
Usage:
  ./scripts/effect-build.sh <command> [args...]

Commands:
  setup                    Install the npm side (effect, typescript, rolldown) into node_modules/.
  check                    Run ONE `moon check --deny-warn --target js` on the whole module.
  extern-abi [args...]     Lint all non-test `extern "js"` signatures against MoonBit JS ABI rules.
  ref-defaults [args...]   Verify generated `UpstreamReference` defaults against live `effect` runtime values.
  test [args...]           Run `moon test --target js` (on Node, against the effect package).
  inference [case ...]     Run the type-inference matrix (tests/inference/cases), all cases in parallel.
  infer-env [flags] [path] Write missing `fn[R : Has...]` bounds from compiler diagnostics.
                           --prune removes unused bounds, --structs extends environment structs.
  check-infer-env          Self-test of infer-env on tests/infer-env (--update rewrites expected.mbt).
  gen-schema <pkg> [...]   "/// @schema" structs and enums -> <pkg>/schemas.generated.mbt (MoonBit -> MoonBit).
  gen-service <pkg> [...]  "/// @service" and "/// @env" structs -> <pkg>/services.generated.mbt (MoonBit -> MoonBit).
  gen-mbt <spec> <out> ... An Effect module (.d.ts + .js) -> MoonBit bindings of one of its services.
  generated [--check]      Regenerate (or verify) every checked-in generated file.
  dts <pkg> <out>          A typed .d.ts for a package with link.js.exports (for TypeScript modules next to it).
  inspect <filter...>      Inspect tsrs-resolved TypeScript types, channels, and exports of Effect/@effect modules.
  example                  examples/app and examples/workbench on Node (output compared), examples/module
                           as .js + .d.ts used by a TypeScript consumer (run, then type-checked with tsc).
  hermes                   examples/app and examples/workbench -> IIFE (rolldown) -> bare-context run ->
                           Hermes bytecode (hermesc from $HERMESC, $HERMES_KIT_DIR/bin, or PATH).
  parity [args...]         Compare upstream TypeScript effect/* exports against MoonBit packages.
  publish-check            Verify .moonignore archive contents and 0-warning check.
  pack [--check]           Stage consumer SDK tarball under _release/.
EOF
}

need_npm() {
  if [[ ! -d node_modules/effect ]]; then
    echo "node_modules/effect is missing: run ./scripts/effect-build.sh setup" >&2
    exit 1
  fi
}

# hermesc: $HERMESC, then $HERMES_KIT_DIR/bin/hermesc, then PATH. Prints nothing if there is none.
find_hermesc() {
  local candidate="${HERMESC:-}"
  if [[ -z "${candidate}" ]]; then
    candidate="${HERMES_KIT_DIR:+${HERMES_KIT_DIR}/bin/hermesc}"
  fi
  if [[ -z "${candidate}" ]]; then
    candidate="$(command -v hermesc || true)"
  fi
  if [[ -n "${candidate}" && -x "${candidate}" ]]; then
    printf '%s\n' "${candidate}"
  elif [[ -n "${candidate}" ]]; then
    echo "hermes: ${candidate} is not an executable" >&2
    return 1
  fi
}

cmd="${1:-}"
[[ $# -gt 0 ]] && shift
case "${cmd}" in
  setup)
    bun install --ignore-scripts --legacy-peer-deps --no-audit --no-fund
    ;;
  check)
    moon check --deny-warn --target js
    ;;
  extern-abi)
    node scripts/check-extern-abi.mjs "$@"
    ;;
  ref-defaults)
    need_npm
    node scripts/check-ref-defaults.mjs "$@"
    ;;
  test)
    need_npm
    moon test --target js "$@"
    ;;
  inference)
    node scripts/check-inference.mjs "$@"
    ;;
  infer-env)
    node scripts/infer-env.mjs "$@"
    ;;
  check-infer-env)
    node scripts/check-infer-env.mjs "$@"
    ;;
  gen-schema)
    node scripts/gen-schema.mjs "$@"
    ;;
  gen-service)
    node scripts/gen-service.mjs "$@"
    ;;
  gen-mbt)
    need_npm
    node scripts/gen-mbt.mjs "$@"
    ;;
  generated)
    need_npm
    node scripts/gen-mbt.mjs effect/FileSystem FileSystem/file_system.generated.mbt \
      --service FileSystem --error PlatformError=decode_platform_error \
      --opaque File.Info=FileInfo --opaque WatchEvent=WatchEvent "$@"
    node scripts/gen-mbt.mjs effect/Path Path/path.generated.mbt \
      --service Path --error BadArgument:@FileSystem.PlatformError=decode_platform_error \
      --opaque Path.Parsed=ParsedPath --opaque URL=FileUrl "$@"
    node scripts/gen-mbt.mjs effect/process/ChildProcessSpawner Process/spawner.generated.mbt \
      --service ChildProcessSpawner --error PlatformError.PlatformError:@FileSystem.PlatformError=decode_platform_error \
      --opaque Command=Command --opaque ChildProcessHandle=ChildProcessHandle "$@"
    node scripts/gen-mbt.mjs effect/persistence/KeyValueStore Persistence/kvs.generated.mbt \
      --service KeyValueStore --error KeyValueStoreError=decode_kvs_error "$@"
    node scripts/gen-effect.mjs "$@"
    for pkg in tests/schema_derive examples/app examples/workbench examples/module; do
      node scripts/gen-schema.mjs "${pkg}" "$@"
    done
    for pkg in tests/service_derive examples/app examples/workbench; do
      node scripts/gen-service.mjs "${pkg}" "$@"
    done
    ;;
  dts)
    moon info --target js >/dev/null
    node scripts/gen-dts.mjs "$@"
    ;;
  inspect)
    need_npm
    node scripts/tsrs-ir.mjs "$@"
    ;;
  parity)
    need_npm
    node scripts/check-parity.mjs "$@"
    ;;
  example)
    need_npm
    moon build examples/app examples/workbench examples/module --target js --release
    out="_build/js/release/build/examples"
    # Pure MoonBit applications: their output on Node is the expected one.
    node "${out}/app/app.js" | diff -u examples/app/expected.txt -
    echo "example: examples/app prints examples/app/expected.txt"
    node "${out}/workbench/workbench.js" | diff -u examples/workbench/expected.txt -
    echo "example: examples/workbench prints examples/workbench/expected.txt"
    # A MoonBit module among TypeScript modules: .js + .d.ts, nothing else.
    moon info --target js >/dev/null
    mkdir -p examples/module/dist
    cp "${out}/module/module.js" examples/module/dist/settings.js
    node scripts/gen-dts.mjs examples/module examples/module/dist/settings.d.ts
    node examples/module/consumer.ts
    npx --no-install tsc -p .
    echo "example: consumer.ts type-checks against settings.d.ts"
    ;;
  hermes)
    need_npm
    moon build examples/app examples/workbench --target js --release
    for app_name in app workbench; do
      mkdir -p "examples/${app_name}/dist"
      bundle="examples/${app_name}/dist/${app_name}.bundle.js"
      node_modules/.bin/rolldown "_build/js/release/build/examples/${app_name}/${app_name}.js" \
        --format iife --platform neutral --minify --file "${bundle}" >/dev/null
      echo "hermes: ${bundle} ($(wc -c <"${bundle}" | tr -d ' ') bytes, one IIFE)"
      node scripts/check-bundle.mjs "${bundle}" "examples/${app_name}/expected.txt"
    done
    hermesc="$(find_hermesc)"
    if [[ -z "${hermesc}" ]]; then
      echo "hermes: SKIPPED the bytecode step: no hermesc (set HERMESC, or HERMES_KIT_DIR to a kit with bin/hermesc, or put hermesc on PATH)"
      exit 0
    fi
    for app_name in app workbench; do
      bundle="examples/${app_name}/dist/${app_name}.bundle.js"
      hbc="examples/${app_name}/dist/${app_name}.hbc"
      "${hermesc}" -O -emit-binary -out "${hbc}" "${bundle}"
      # A Hermes bytecode file starts with the magic c61fbc03c103191f, then the version (little endian).
      header="$(od -An -tx1 -N12 "${hbc}" | tr -d ' \n')"
      if [[ "${header:0:16}" != "c61fbc03c103191f" ]]; then
        echo "hermes: ${hbc} is not Hermes bytecode (header ${header})" >&2
        exit 1
      fi
      version=$((16#${header:22:2}${header:20:2}${header:18:2}${header:16:2}))
      if [[ "${version}" != "100" ]]; then
        echo "hermes: ${hbc} is bytecode version ${version}, expected 100" >&2
        exit 1
      fi
      echo "hermes: ${hbc} ($(wc -c <"${hbc}" | tr -d ' ') bytes) is Hermes bytecode version ${version}"
    done
    ;;
  publish-check)
    "$0" generated --check
    "$0" check
    list="$(moon package --list --target-dir _build/publish-check 2>&1)"
    if grep -E '^(examples|tests|node_modules|scripts)/|pkg\.generated\.mbti$' <<<"${list}" >&2; then
      echo "error: archive would ship excluded files (see .moonignore)" >&2
      exit 1
    fi
    n_gen="$(awk '/\.generated\.mbt$/{n++} END{print n+0}' <<<"${list}")"
    expected_gen="$(find . -maxdepth 2 -name '*.generated.mbt' ! -path './examples/*' ! -path './tests/*' ! -path './_build/*' | wc -l | tr -d ' ')"
    if [[ "${expected_gen}" -gt 0 && "${n_gen}" -ne "${expected_gen}" ]]; then
      echo "error: archive ships ${n_gen} of ${expected_gen} generated library files" >&2
      exit 1
    fi
    echo "publish-check: ok (${n_gen} generated files, $(awk '/^[A-Za-z_.\/-]+$/{n++} END{print n+0}' <<<"${list}") files in the archive)"
    ;;
  pack)
    ./scripts/pack-sdk.sh "$@"
    ;;
  -h | --help | help | "")
    usage
    ;;
  *)
    echo "unknown command: ${cmd}" >&2
    usage >&2
    exit 2
    ;;
esac
