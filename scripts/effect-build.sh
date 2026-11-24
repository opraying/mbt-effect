#!/usr/bin/env bash
# Unified generate, check, test, build, run, example, hermes, publish-check, and pack CLI for mbt-effect.
#
# Usage:
#   ./scripts/effect-build.sh setup
#   ./scripts/effect-build.sh generate [Pkg ...] [--with-deps] [-j N|--jobs N] [--force] [--check]
#   ./scripts/effect-build.sh check [Pkg ...]
#   ./scripts/effect-build.sh test [moon test args...]
#   ./scripts/effect-build.sh build <path> [args...]
#   ./scripts/effect-build.sh run <path> [-- args...]
#   ./scripts/effect-build.sh pack [--generate] [--check] [-j N]
#   ./scripts/effect-build.sh publish-check
#   ./scripts/effect-build.sh example
#   ./scripts/effect-build.sh hermes
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"
cd "${REPO_ROOT}"

TARGET="${MOON_TARGET:-js}"

usage() {
  cat <<'EOF'
Usage:
  ./scripts/effect-build.sh <command> [args...]

Core commands:
  generate [Pkg ...] [--with-deps] [-j N|--jobs N] [--force] [--check]
                           Run gen-effect, gen-schema, and gen-service (all or named packages).
  check [Pkg ...]          Run ONE `moon check --deny-warn --target js` (whole module or named Pkg ...).
  test [args...]           Run `moon test --target js` (on Node, against the effect package).
  build <path> [args...]   Run `moon build <path> --target js`.
  run <path> [-- args...]  Run `moon run <path> --target js`.
  pack [--generate] [--check] [-j N]
                           Stage consumer SDK tarball under _release/.

Effect & quality commands:
  setup                    Install the npm side (effect, typescript, rolldown) into node_modules/.
  generated [--check]      Alias for `generate [--check]`.
  extern-abi [args...]     Lint all non-test `extern "js"` signatures against MoonBit JS ABI rules.
  ref-defaults [args...]   Verify generated `UpstreamReference` defaults against live `effect` runtime values.
  inference [case ...]     Run the type-inference matrix (tests/inference/cases), all cases in parallel.
  infer-env [flags] [path] Write missing `fn[R : Has...]` bounds from compiler diagnostics.
                           --prune removes unused bounds, --structs extends environment structs.
  check-infer-env          Self-test of infer-env on tests/infer-env (--update rewrites expected.mbt).
  gen-schema <pkg> [...]   "/// @schema" structs and enums -> <pkg>/schemas.generated.mbt (MoonBit -> MoonBit).
  gen-service <pkg> [...]  "/// @service" and "/// @env" structs -> <pkg>/services.generated.mbt (MoonBit -> MoonBit).
  dts <pkg> <out>          A typed .d.ts for a package with link.js.exports (for TypeScript modules next to it).
  inspect <filter...>      Inspect tsrs-resolved TypeScript types, channels, and exports of Effect/@effect modules.
  example                  Run examples/{app,workbench,combinators} on Node (output compared), and examples/module
                           as .js + .d.ts consumed & type-checked by TypeScript (tsc).
  hermes                   examples/app and examples/workbench -> IIFE (rolldown) -> bare-context run ->
                           Hermes bytecode (hermesc from $HERMESC, $HERMES_KIT_DIR/bin, or PATH).
  parity [args...]         Compare upstream TypeScript effect/* exports against MoonBit packages.
  publish-check            Verify tree, extern ABI, generated freshness, 0-warning check, and .moonignore archive.
EOF
}

need_npm() {
  if [[ ! -d node_modules/effect ]]; then
    echo "node_modules/effect is missing: run ./scripts/effect-build.sh setup" >&2
    exit 1
  fi
}

strip_pkg_prefix() {
  local p="$1"
  p="${p#opraying/effect/}"
  p="${p#effect/}"
  printf '%s\n' "${p}"
}

# hermesc: $HERMESC, then $HERMES_KIT_DIR/bin/hermesc, then PATH. Prints nothing if there is none.
find_hermesc() {
  local candidate="${HERMESC:-}"
  if [[ -z "${candidate}" && -n "${HERMES_KIT_DIR:-}" ]]; then
    candidate="${HERMES_KIT_DIR}/bin/hermesc"
  fi
  if [[ -z "${candidate}" ]] && command -v hermesc >/dev/null 2>&1; then
    candidate="$(command -v hermesc)"
  fi
  if [[ -n "${candidate}" && -x "${candidate}" ]]; then
    printf '%s\n' "${candidate}"
  elif [[ -n "${candidate}" ]]; then
    echo "hermes: ${candidate} is not an executable" >&2
    return 1
  fi
}

SCHEMA_PKGS=(tests/schema_derive examples/app examples/workbench examples/module)
SERVICE_PKGS=(tests/service_derive examples/app examples/workbench examples/combinators)

run_generate() {
  need_npm
  local check_flag=()
  local pkgs=()
  local do_force=0
  while [[ $# -gt 0 ]]; do
    case "$1" in
      --check)
        check_flag=(--check)
        shift
        ;;
      --with-deps)
        # Accepted for cross-platform CLI parity; gen-effect resolves package graph in one pass.
        shift
        ;;
      --force)
        do_force=1
        shift
        ;;
      -j|--jobs)
        if [[ $# -lt 2 || ! "$2" =~ ^[1-9][0-9]*$ ]]; then
          echo "error: $1 requires a positive integer" >&2
          exit 1
        fi
        # Accepted for cross-platform CLI parity; gen-effect runs in a single fast Node process.
        shift 2
        ;;
      -j*)
        local jval="${1#-j}"
        if [[ ! "${jval}" =~ ^[1-9][0-9]*$ ]]; then
          echo "error: -j requires a positive integer" >&2
          exit 1
        fi
        shift
        ;;
      --jobs=*)
        local jval="${1#--jobs=}"
        if [[ ! "${jval}" =~ ^[1-9][0-9]*$ ]]; then
          echo "error: --jobs requires a positive integer" >&2
          exit 1
        fi
        shift
        ;;
      -h|--help)
        usage
        exit 0
        ;;
      --*)
        echo "error: unknown flag for generate: $1" >&2
        exit 1
        ;;
      *)
        pkgs+=("$(strip_pkg_prefix "$1")")
        shift
        ;;
    esac
  done

  if [[ "${do_force}" -eq 1 && ${#check_flag[@]} -eq 0 ]]; then
    node scripts/tsrs-ir.mjs
  fi

  if [[ ${#pkgs[@]} -eq 0 ]]; then
    node scripts/gen-effect.mjs ${check_flag[@]+"${check_flag[@]}"}
    local pkg
    for pkg in "${SCHEMA_PKGS[@]}"; do
      node scripts/gen-schema.mjs "${pkg}" ${check_flag[@]+"${check_flag[@]}"}
    done
    for pkg in "${SERVICE_PKGS[@]}"; do
      node scripts/gen-service.mjs "${pkg}" ${check_flag[@]+"${check_flag[@]}"}
    done
  else
    local effect_pkg_args=()
    local schema_targets=()
    local service_targets=()
    local p sp matched
    for p in "${pkgs[@]}"; do
      matched=0
      for sp in "${SCHEMA_PKGS[@]}"; do
        if [[ "${p}" == "${sp}" ]]; then
          schema_targets+=("${p}")
          matched=1
        fi
      done
      for sp in "${SERVICE_PKGS[@]}"; do
        if [[ "${p}" == "${sp}" ]]; then
          service_targets+=("${p}")
          matched=1
        fi
      done
      if [[ "${matched}" -eq 0 ]]; then
        effect_pkg_args+=(--pkg "${p}")
      fi
    done
    if [[ ${#effect_pkg_args[@]} -gt 0 ]]; then
      node scripts/gen-effect.mjs "${effect_pkg_args[@]}" ${check_flag[@]+"${check_flag[@]}"}
    fi
    for p in ${schema_targets[@]+"${schema_targets[@]}"}; do
      node scripts/gen-schema.mjs "${p}" ${check_flag[@]+"${check_flag[@]}"}
    done
    for p in ${service_targets[@]+"${service_targets[@]}"}; do
      node scripts/gen-service.mjs "${p}" ${check_flag[@]+"${check_flag[@]}"}
    done
  fi
}

cmd="${1:-}"
[[ $# -gt 0 ]] && shift
case "${cmd}" in
  setup)
    if command -v bun >/dev/null 2>&1; then
      bun install --frozen-lockfile --ignore-scripts
    elif command -v npm >/dev/null 2>&1; then
      npm install --ignore-scripts --legacy-peer-deps --no-audit --no-fund
    else
      echo "error: neither bun nor npm is on PATH" >&2
      exit 1
    fi
    ;;
  generate|generated)
    run_generate "$@"
    ;;
  check)
    PKGS=()
    for a in "$@"; do
      case "$a" in
        -h|--help) usage; exit 0 ;;
        *) PKGS+=("$(strip_pkg_prefix "$a")") ;;
      esac
    done
    if [[ ${#PKGS[@]} -eq 0 ]]; then
      moon check --deny-warn --target "${TARGET}"
    else
      moon check --deny-warn --target "${TARGET}" "${PKGS[@]}"
    fi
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
    moon test --target "${TARGET}" "$@"
    ;;
  build)
    if [[ $# -eq 0 ]]; then
      echo "error: build requires <path>" >&2
      exit 1
    fi
    if [[ "$1" == "-h" || "$1" == "--help" ]]; then
      usage
      exit 0
    fi
    moon build "$@" --target "${TARGET}"
    ;;
  run)
    if [[ $# -eq 0 ]]; then
      echo "error: run requires <path>" >&2
      exit 1
    fi
    if [[ "$1" == "-h" || "$1" == "--help" ]]; then
      usage
      exit 0
    fi
    moon run "$@" --target "${TARGET}"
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
  dts)
    moon info --target "${TARGET}" >/dev/null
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
    moon build examples/app examples/workbench examples/combinators examples/module --target "${TARGET}" --release
    out="_build/js/release/build/examples"
    # Pure MoonBit applications: their output on Node is the expected one.
    node "${out}/app/app.js" | diff -u examples/app/expected.txt -
    echo "example: examples/app prints examples/app/expected.txt"
    node "${out}/workbench/workbench.js" | diff -u examples/workbench/expected.txt -
    echo "example: examples/workbench prints examples/workbench/expected.txt"
    node "${out}/combinators/combinators.js" | diff -u examples/combinators/expected.txt -
    echo "example: examples/combinators prints examples/combinators/expected.txt"
    # A MoonBit module among TypeScript modules: .js + .d.ts, nothing else.
    moon info --target "${TARGET}" >/dev/null
    mkdir -p examples/module/dist
    cp "${out}/module/module.js" examples/module/dist/settings.js
    node scripts/gen-dts.mjs examples/module examples/module/dist/settings.d.ts
    node examples/module/consumer.ts
    npx --no-install tsc -p .
    echo "example: consumer.ts type-checks against settings.d.ts"
    ;;
  hermes)
    need_npm
    moon build examples/app examples/workbench --target "${TARGET}" --release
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
    ./scripts/check-tree.sh
    "$0" extern-abi
    "$0" generate --check
    "$0" check
    list="$(moon package --list --target-dir _build/publish-check 2>&1)"
    if grep -E '^(examples|tests|node_modules|scripts|\.zed|\.direnv|\.mooncakes|_build|_cache|_release|scratchpad)/|(^|/)pkg\.generated\.mbti$|(^|/)\.DS_Store$|^(bun\.lock|package\.json|package-lock\.json|tsconfig\.json|flake\.nix|flake\.lock|\.envrc)$' <<<"${list}" >&2; then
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
