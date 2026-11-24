#!/usr/bin/env bash
# Build a consumer-facing source SDK tarball under _release/.
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."

DO_CHECK=0
while [[ $# -gt 0 ]]; do
  case "$1" in
    --check) DO_CHECK=1; shift ;;
    -h|--help)
      echo "usage: ./scripts/pack-sdk.sh [--check]"
      exit 0
      ;;
    *)
      echo "unknown arg: $1" >&2
      exit 1
      ;;
  esac
done

VERSION="$(sed -n 's/^version *= *"\([^"]*\)".*/\1/p' moon.mod | head -1)"
VERSION="${VERSION:-0.2.0}"
NAME="effect-${VERSION}"
OUT_ROOT="_release"
TARBALL="${OUT_ROOT}/${NAME}.tar.gz"
mkdir -p "${OUT_ROOT}"
TMP="$(mktemp -d "${OUT_ROOT}/.pack.XXXXXX")"
STAGE="${TMP}/${NAME}"
trap 'rm -rf "${TMP}"' EXIT

mkdir -p "${STAGE}"
rsync -a \
  --exclude '/examples/' \
  --exclude '/tests/' \
  --exclude '/scripts/' \
  --exclude '/node_modules/' \
  --exclude '/package.json' \
  --exclude '/package-lock.json' \
  --exclude '/tsconfig.json' \
  --exclude '.git/' \
  --exclude '.direnv/' \
  --exclude '_build/' \
  --exclude '_cache/' \
  --exclude '_release/' \
  --exclude 'scratchpad/' \
  --exclude '**/pkg.generated.mbti' \
  --exclude '.DS_Store' \
  ./ "${STAGE}/"

GZIP=-1 tar -C "${TMP}" -czf "${TARBALL}" "${NAME}"
echo "wrote ${TARBALL}"

if [[ "${DO_CHECK}" -eq 1 ]]; then
  (
    cd "${STAGE}"
    moon check --deny-warn --target js
  )
fi
