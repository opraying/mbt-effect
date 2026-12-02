# opraying/effect

Effect for MoonBit. MoonBit compiles to JavaScript, and an `Effect` value is the Effect object itself. The value, the error, and the environment are MoonBit types. There is no second runtime and no glue TypeScript: a program declares its data, derives schemas, defines services and layers, and the build emits JavaScript and `.d.ts`.

UI subpaths (`effect/ui`, the HTML host, and the kit) belong to `opraying/effect-ui`.

## Scripts

`./scripts/effect-build.sh` is the entry point: `setup`, `generate`, `check`, and `test`. `./scripts/ci.sh` is the full gate. `./scripts/new-app.sh` scaffolds an example. Commands and invariants are in `AGENTS.md`.

## Design

The binding follows the TypeScript [Effect](https://github.com/Effect-TS/effect) library. Generated bindings cover the `effect` package and the official `@effect/*` packages. Hand-written overlays add the MoonBit shape: direct-style `gen` blocks, typed errors, and services keyed the way Effect keys them. The upstream pin lives in the repository `package.json`.

## Example

`examples/combinators` is a short program of services, retries, and the file system. A service lookup looks like this:

```moonbit
fn[R : HasUserDirectory] lookup(id : Int) -> @Effect.Effect[String, Error, R] {
  @Effect.gen(g => {
    let name = UserDirectory::lookup_(id).bind_other(g)
    name
  })
}
```

`examples/app` is a longer notes application: a journal, a schema, and two sessions over an in-memory file system. Run either with `moon run` on the `js` target.

## What is included

`Effect`, `Layer`, `Schema`, `Stream`, `Schedule`, `Atom`, and the platform, SQL, AI, and OpenTelemetry packages. Errors from JavaScript decode into MoonBit error types. A requirement that has no MoonBit capability is documented as unchecked instead of being invented.

## Hand-written sources

Package `*.generated.mbt` files are generated bindings linked from the [`generated/`](generated/) submodule (`opraying/mbt-generated`, branch `effect`). Focus edits on the hand-written core, overlays, and generator:

- Pure hand-written packages: [Async/](Async/), [Interop/](Interop/), [Protobuf/](Protobuf/).
- Primary hand-written overlays (non-`*.generated.mbt` files): [Effect/](Effect/), [Http/](Http/), [Schema/](Schema/), [FileSystem/](FileSystem/), [Ai/](Ai/), [State/](State/), [Stream/](Stream/), [Cli/](Cli/), [Observe/](Observe/), [Schedule/](Schedule/), [Atom/](Atom/), [Data/](Data/).
- Generator & ABI scripts: [`scripts/gen-effect.mjs`](scripts/gen-effect.mjs), [`scripts/effect-manifest.mjs`](scripts/effect-manifest.mjs), [`scripts/abi.mjs`](scripts/abi.mjs), [`scripts/tsrs-ir.mjs`](scripts/tsrs-ir.mjs), [`scripts/gen-dts.mjs`](scripts/gen-dts.mjs), [`scripts/TRANSLATOR.md`](scripts/TRANSLATOR.md).
- Build/CI scripts: [`scripts/effect-build.sh`](scripts/effect-build.sh), [`scripts/ci.sh`](scripts/ci.sh), [`package.json`](package.json).

## License

Apache-2.0. Copyright the opraying contributors.

Effect is MIT, copyright the Effect authors.
