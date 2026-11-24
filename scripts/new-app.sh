#!/usr/bin/env bash
# Scaffold a minimal idiomatic MoonBit + Effect app under examples/<name>/.
# Usage: ./scripts/new-app.sh <name>
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."

if [[ $# -ne 1 ]]; then
  echo "Usage: ./scripts/new-app.sh <name>" >&2
  exit 1
fi

NAME="$1"
if [[ ! "${NAME}" =~ ^[a-zA-Z0-9_-]+$ ]]; then
  echo "error: app name must match ^[a-zA-Z0-9_-]+$ (got '${NAME}')" >&2
  exit 1
fi

DIR="examples/${NAME}"
if [[ -e "${DIR}" ]]; then
  echo "error: ${DIR} already exists" >&2
  exit 1
fi

mkdir -p "${DIR}"

cat > "${DIR}/moon.pkg" <<'EOF'
import {
  "opraying/effect/Effect",
  "opraying/effect/Schema",
  "opraying/effect/Schedule",
  "opraying/effect/FileSystem",
}

pkgtype(kind: "executable")

supported_targets = "js"
EOF

cat > "${DIR}/main.mbt" <<'EOF'
///|
suberror AppErr {
  Transient(Int)
}

///|
fn main {
  let fs = @FileSystem.memory(files={
    "/config.json": "[\"effect-app\",8080]",
  })
  let fs_layer : @Effect.Layer[
    @Effect.Provided[@FileSystem.FileSystem],
    @FileSystem.PlatformError,
    @Effect.NoEnv,
  ] = @FileSystem.layer(fs)

  let program : @Effect.Effect[Unit, Error, @Effect.NoEnv] = @Effect.gen(g => {
    // 1. Read config through the in-memory FileSystem service
    let read_cfg : @Effect.Effect[
      String,
      @FileSystem.PlatformError,
      @Effect.Provided[@FileSystem.FileSystem],
    ] = @Effect.gen(fg => {
      let f = @FileSystem.file_system().bind(fg)
      f.read_file_string("/config.json").bind(fg)
    })
    let raw = read_cfg.provide_layer(fs_layer).bind_other(g)

    // 2. Decode JSON with Schema
    let cfg_schema = @Schema.from_json_string(
      @Schema.tuple2(@Schema.string(), @Schema.int()),
    )
    let (app_name, port) = cfg_schema.decode(raw).bind_other(g)

    // 3. Retry a transient failure with Schedule + ToDuration
    let mut attempts = 0
    let flaky : @Effect.Effect[String, AppErr, @Effect.NoEnv] = @Effect.defer_(
      fn() {
        attempts += 1
        if attempts < 2 {
          @Effect.fail(Transient(attempts))
        } else {
          @Effect.succeed("ready")
        }
      },
    )
    let status = (flaky |> @Schedule.retry(@Schedule.Schedule::recurs(2))).bind_other(
      g,
    )
    @Effect.sleep("1 millis").from_infallible().bind(g)
    let dur = @Effect.Duration::millis(1_500).parts()

    println(
      "\{app_name}@\{port}: \{status} (attempts=\{attempts}, window=\{dur.seconds()}s\{dur.millis()}ms)",
    )
  })

  let done : @Effect.Effect[Unit, @Effect.NoError, @Effect.NoEnv] = program
    .exit()
    .map(fn(exit) {
      match exit {
        Success(_) => ()
        Failure(Fail(e)) => abort("app failed: " + e.to_string())
        Failure(_) => abort("app died")
      }
    })
  ignore(done.run_fork())
}
EOF

echo "Created ${DIR}/ (run with: ./scripts/effect-build.sh run ${DIR})"
