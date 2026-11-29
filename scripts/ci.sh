#!/usr/bin/env bash
# Main gate. Run once at the end of a change, not in a save loop.
#
# The Hermes bytecode step needs hermesc: HERMESC=<path>, or HERMES_KIT_DIR=<kit with bin/hermesc>,
# or hermesc on PATH. Without one that step is skipped (and says so).
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."

echo "==> 0. npm side (effect, typescript, rolldown)"
[[ -d node_modules/effect && -x node_modules/.bin/rolldown ]] || ./scripts/effect-build.sh setup

echo "==> 1. generate (write-if-changed; recreates untracked bindings on a cold checkout)"
./scripts/effect-build.sh generate

echo "==> 1b. extern \"js\" ABI lint (scripts/check-extern-abi.mjs)"
./scripts/effect-build.sh extern-abi

echo "==> 1c. MoonBit idiom & overlay ratchet (scripts/check-mbt-idioms.mjs)"
node scripts/check-mbt-idioms.mjs

echo "==> 1c2. moonfmt (tracked MoonBit sources)"
./scripts/check-fmt.sh

echo "==> 1d. UpstreamReference default drift check (scripts/check-ref-defaults.mjs)"
./scripts/effect-build.sh ref-defaults

echo "==> 1d. tree integrity (scripts/check-tree.sh)"
./scripts/check-tree.sh

echo "==> 2. whole-module 0-warning check (one moon process)"
./scripts/effect-build.sh check

echo "==> 3. package tests (on Node against the effect package)"
./scripts/effect-build.sh test

echo "==> 4. the same tests in release mode (the JS ABI the bindings rely on)"
./scripts/effect-build.sh test --release

echo "==> 5. type-inference matrix"
./scripts/effect-build.sh inference

echo "==> 6. infer-env self-test"
./scripts/effect-build.sh check-infer-env

echo "==> 7. examples: pure MoonBit apps on Node; MoonBit module used from TypeScript"
./scripts/effect-build.sh example

echo "==> 8. no TypeScript or JavaScript is generated into the repository"
# (files on disk that git does not ignore; examples/module/consumer.ts is the hand-written TypeScript side)
stray="$(git ls-files --cached --others --exclude-standard -- '*.ts' '*.js' '*.mts' '*.cjs' | while read -r f; do [[ -e "$f" ]] && echo "$f"; done | grep -v '^examples/module/consumer\.ts$' || true)"
if [[ -n "${stray}" ]]; then
  echo "unexpected TypeScript / JavaScript sources:" >&2
  echo "${stray}" >&2
  exit 1
fi

echo "==> 9. one IIFE bundle, run in a bare context, compiled to Hermes bytecode"
./scripts/effect-build.sh hermes

echo "==> 10. .moonignore packaging check"
./scripts/effect-build.sh publish-check

echo "==> 11. TypeScript <-> MoonBit API parity & module classification gate"
./scripts/effect-build.sh parity --check

VERSION="$(sed -n 's/^version *= *"\([^"]*\)".*/\1/p' moon.mod | head -1)"
if [[ -n "${API_BASELINE_DIR:-}" ]]; then
  echo "==> 12. public API diff vs ${API_BASELINE_DIR}"
  ./scripts/api-snapshot.sh diff "${API_BASELINE_DIR}"
else
  # Baselines live beside the sibling repos (mbt-platforms/api-baselines/effect/<version>).
  base_root="$(cd ../.. && pwd)/mbt-platforms/api-baselines/effect"
  if [[ ! -d "$base_root" ]]; then
    common_dir="$(git rev-parse --path-format=absolute --git-common-dir 2>/dev/null || true)"
    primary_root="${common_dir%/.git}"
    [[ -n "$primary_root" && -d "$primary_root/../../mbt-platforms/api-baselines/effect" ]] &&
      base_root="$(cd "$primary_root/../.." && pwd)/mbt-platforms/api-baselines/effect"
  fi
  if [[ -d "$base_root/$VERSION" ]]; then
    echo "==> 12. public API diff vs $base_root/$VERSION"
    ./scripts/api-snapshot.sh diff "$base_root/$VERSION"
  elif [[ -d "$base_root" ]]; then
    # Unreleased version: diff against the newest earlier release. Removals need a **Breaking**
    # note in the top CHANGELOG entry, so a hand-written overlay cannot silently take over (and
    # drop) a generated function.
    prev="$( (ls "$base_root"; echo "$VERSION") | sort -V | awk -v v="$VERSION" '$0 == v { print last; exit } { last = $0 }')"
    if [[ -n "$prev" ]]; then
      echo "==> 12. public API diff vs previous release $prev (no baseline for $VERSION yet)"
      top_entry="$(awk '/^## /{n++} n==1' CHANGELOG.md)"
      if ! ./scripts/api-snapshot.sh diff "$base_root/$prev"; then
        if grep -q '\*\*Breaking' <<<"$top_entry"; then
          echo "api diff: removals declared in CHANGELOG ($VERSION)"
        else
          echo "FAIL: public API removed vs $prev without a **Breaking** CHANGELOG entry for $VERSION" >&2
          exit 1
        fi
      fi
    else
      echo "==> 12. public API diff skipped (no earlier baseline in $base_root)"
    fi
  else
    echo "==> 12. public API diff skipped (no baselines found; set API_BASELINE_DIR)"
  fi
fi

cc_script="$(cd ../.. && pwd)/mbt-platforms/scripts/check-callability.mjs"
if [[ "${SKIP_CALLABILITY:-0}" != 1 ]]; then
  [[ -f "$cc_script" ]] || { echo "FAIL: missing callability gate script $cc_script (set SKIP_CALLABILITY=1 to bypass)" >&2; exit 1; }
  echo "==> 13. .mbti API callability ratchet ($cc_script)"
  node "$cc_script" --repo mbt-effect
fi

echo "ci: ok"