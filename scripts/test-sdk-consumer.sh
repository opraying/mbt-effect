#!/usr/bin/env bash
# Unpack a packed SDK tarball into a temporary workspace and verify a consumer
# app via moon.work (without examples/, tests/, scripts/, or lockfiles).
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."

ROOT="$(pwd)"
if [[ ! -d "${ROOT}/node_modules/effect" ]]; then
  echo "error: node_modules/effect is missing: run ./scripts/effect-build.sh setup" >&2
  exit 1
fi

VERSION="$(sed -n 's/^version *= *"\([^"]*\)".*/\1/p' moon.mod | head -1)"
if [[ -z "${VERSION}" ]]; then
  echo "error: could not parse version from moon.mod" >&2
  exit 1
fi

WORK="$(mktemp -d "${TMPDIR:-/tmp}/effect-sdk-consumer.XXXXXX")"
trap 'rm -rf "${WORK}"' EXIT

mkdir -p _release
TARBALL="${ROOT}/_release/effect-${VERSION}.tar.gz"

if [[ "${EFFECT_SDK_REUSE:-0}" != 1 || ! -f "${TARBALL}" ]]; then
  echo "==> packing SDK (${VERSION})"
  ./scripts/pack-sdk.sh
fi

SDK="effect-${VERSION}"
tar -xzf "${TARBALL}" -C "${WORK}"

for excluded in examples tests scripts node_modules bun.lock flake.nix flake.lock .zed .envrc .mooncakes package.json package-lock.json tsconfig.json; do
  if [[ -e "${WORK}/${SDK}/${excluded}" ]]; then
    echo "error: packed SDK contains excluded path '${excluded}' (see .moonignore / pack-sdk.sh)" >&2
    exit 1
  fi
done

DEMO="${WORK}/hello-app"
mkdir -p "${DEMO}"

ln -s "${ROOT}/node_modules" "${WORK}/node_modules"
ln -s "${ROOT}/node_modules" "${DEMO}/node_modules"
cat > "${WORK}/package.json" <<'EOF'
{ "type": "module" }
EOF
cat > "${DEMO}/package.json" <<'EOF'
{ "type": "module" }
EOF

cat > "${WORK}/moon.work" <<EOF
members = [
  "${SDK}",
  "hello-app",
]
EOF

cat > "${DEMO}/moon.mod" <<EOF
name = "demo/hello-app"
version = "0.1.0"
import {
  "opraying/effect@${VERSION}",
}
preferred_target = "js"
supported_targets = "js"
EOF

cat > "${DEMO}/moon.pkg" <<'EOF'
import {
  "opraying/effect/Effect",
  "opraying/effect/Schema",
  "opraying/effect/Encoding",
  "opraying/effect/FileSystem",
}

pkgtype(kind: "executable")

supported_targets = "js"
EOF

cat > "${DEMO}/main.mbt" <<'EOF'
///|
suberror ConsumerErr {
  Even(Int)
}

///|
fn main {
  let fs = @FileSystem.memory(files={ "/app/greeting.txt": "sdk-ok" })
  let fs_layer : @Effect.Layer[
    @Effect.Provided[@FileSystem.FileSystem],
    @FileSystem.PlatformError,
    @Effect.NoEnv,
  ] = @FileSystem.layer(fs)
  let log_layer : @Effect.Layer[@Effect.NoEnv, Error, @Effect.NoEnv] = @Effect.Layer::upstream_reference(
    @Effect.MinimumLogLevel(@Effect.LogLevel::Warn),
  )

  let program : @Effect.Effect[String, Error, @Effect.NoEnv] = @Effect.gen(g => {
    // ToDuration + Int32 DurationPartsOut getters
    let d = @Effect.Duration::millis(125_450)
    let d_eq = d.equals("125450 millis")
    let parts = d.parts()
    @Effect.sleep("1 millis").from_infallible().bind(g)

    // Effect.partition
    let (passes, fails) = @Effect.partition([1, 2, 3, 4], fn(n, _i) {
        if n % 2 == 0 {
          @Effect.fail(Even(n))
        } else {
          @Effect.succeed(n * 10)
        }
      })
      .from_infallible()
      .bind(g)

    // Schema tuple2
    let schema = @Schema.from_json_string(
      @Schema.tuple2(@Schema.string(), @Schema.int()),
    )
    let (host, port) = schema.decode("[\"holt\",8080]").bind_other(g)
    let b64 = @Encoding.base64_encode_string("\{host}:\{port}")

    // Layer::upstream_reference
    let log_level = @Effect.minimum_log_level()
      .provide_layer(log_layer)
      .bind(g)

    // FileSystem.memory
    let read_eff : @Effect.Effect[
      String,
      @FileSystem.PlatformError,
      @Effect.Provided[@FileSystem.FileSystem],
    ] = @Effect.gen(fg => {
      let f = @FileSystem.file_system().bind(fg)
      f.read_file_string("/app/greeting.txt").bind(fg)
    })
    let greeting = read_eff.provide_layer(fs_layer).bind_other(g)

    "effect sdk consumer: ok (dur=\{parts.minutes()}m\{parts.seconds()}s\{parts.millis()}ms/eq=\{d_eq} part=\{passes.length()}/\{fails.length()} b64=\{b64} log=\{log_level.0} fs=\{greeting})"
  })

  let done : @Effect.Effect[Unit, @Effect.NoError, @Effect.NoEnv] = program
    .exit()
    .map(fn(exit) {
      match exit {
        Success(line) => println(line)
        Failure(Fail(e)) => abort("consumer failed: " + e.to_string())
        Failure(_) => abort("consumer died")
      }
    })
  ignore(done.run_fork())
}
EOF

echo "==> tarball $(ls -lh "${TARBALL}" | awk '{print $5,$9}')"
du -sh "${WORK}/${SDK}"

echo "==> moon check + release build + node run via workspace"
(
  cd "${DEMO}"
  moon check . --target js --deny-warn
  moon build . --target js --release
)

OUT_JS=""
for cand in \
  "${WORK}/_build/js/release/build/hello-app/hello-app.js" \
  "${WORK}/_build/js/release/build/demo/hello-app/hello-app.js" \
  "${DEMO}/_build/js/release/build/hello-app.js"; do
  if [[ -f "${cand}" ]]; then
    OUT_JS="${cand}"
    break
  fi
done
if [[ -z "${OUT_JS}" ]]; then
  OUT_JS="$(find "${WORK}" -path '*/release/build/*' -name '*.js' | head -1)"
fi
if [[ -z "${OUT_JS}" || ! -f "${OUT_JS}" ]]; then
  echo "error: built JS artifact not found under ${WORK}" >&2
  exit 1
fi

ACTUAL="$("${MOON_NODE_OVERRIDE:-node}" "${OUT_JS}")"
EXPECTED="effect sdk consumer: ok (dur=2m5s450ms/eq=true part=2/2 b64=aG9sdDo4MDgw log=Warn fs=sdk-ok)"
echo "${ACTUAL}"
if [[ "${ACTUAL}" != "${EXPECTED}" ]]; then
  echo "error: output mismatch" >&2
  echo "  expected: ${EXPECTED}" >&2
  echo "  actual:   ${ACTUAL}" >&2
  exit 1
fi
echo "test-sdk-consumer: ok"
