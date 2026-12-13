# opraying/effect — Consumer Guide

Typed MoonBit bindings to the Effect v4 JavaScript runtime (`js` target, backed by npm `effect` 4.2.0).

## Architecture

`Effect` provides the zero-overhead `#external` `Effect[A, E, R]` type, direct-style `Gen` blocks, `Layer[ROut, E, RIn]`, `ServiceTag` / `Provided[S]` environment proofs, `Scope`, `Runtime`, and `ManagedRuntime` without importing `moonbitlang/core/async`. `Async` bridges Effect fibers and `moonbitlang/core/async` (`wait`, `from_async`, `ready`, `dispose`). `Interop` handles cross-bundle tagged errors and `JsError` decoding. Domain packages (`Schema`, `Stream`, `Http`, `FileSystem`, `Sql*`, `Ai*`, `Atom*`) layer over `Effect`.

## Packages

- **Core**: `Effect`, `Async`, `Interop`, `Data`, `Config`, `Schema`, `Schedule`, `Stream`, `State`, `Encoding`, `Protobuf`.
- **Platform & Net**: `PlatformNode`, `PlatformBun`, `PlatformBrowser`, `FileSystem`, `Path`, `Process`, `Http`, `HttpApi`, `Net`, `Socket`, `Rpc`, `GraphQL`, `Cli`, `Mcp`, `Persistence`, `Workers`, `Workflow`, `Cluster`, `EventLog`.
- **SQL, AI, Observe, Atoms**: `Sql`, `SqlPg`, `SqlSqliteNode`/`Bun`/`Do`/`Rn`/`Wasm`, `SqlD1`/`Libsql`/`Clickhouse`/`Mssql`/`Mysql2`, `Ai`, `Providers`, `AiAnthropic`/`Openai`/`Bedrock`/`OpenaiCompat`/`Openrouter`, `Chat`, `Observe`, `OpenTelemetry`, `DevTools`, `Crypto`, `Jose`, `Atom`, `AtomReact`/`Solid`/`Vue`, `Testing`, `Vitest`.

## Common Usage Patterns

```moonbit
// Compose typed effects and provide a Layer before running
fn program(fs : @FileSystem.FileSystem) -> @Effect.Effect[String, @FileSystem.PlatformError, @Effect.NoEnv] {
  let eff : @Effect.Effect[String, @FileSystem.PlatformError, @Effect.Provided[@FileSystem.FileSystem]] =
    @Effect.gen(g => {
      let service = @FileSystem.file_system().bind(g)
      service.read_file_string("/app/config.json").bind(g)
    })
  eff.provide_layer(@FileSystem.layer(fs))
}

// Bridge into MoonBit async fn via opraying/effect/Async
async fn fetch_config(fs : @FileSystem.FileSystem) -> String raise {
  @Async.wait(program(fs))
}
```

## Consumer Invariants & Pitfalls

- **`js` target & npm peer dependencies**: All packages target `--target js` and require `effect` (`4.2.0`) at runtime; SQL, AI, Atom, and platform packages dynamically import their corresponding `@effect/*` npm peer packages when used.
- **Suspending inside `@Effect.gen`**: Only `.bind(g)`, `.bind_ok(g)`, `.bind_other(g)`, `.bind_map(g, f)`, or `bind_option` / `bind_result` suspend inside `@Effect.gen(g => ...)`; apply combinators like `.exit()`, `.provide_layer(...)`, `.catch_(...)`, or `.scoped()` outside or on the resulting `Effect`.
- **Errors must be `suberror`s**: Error types used with `Effect::bind` / `gen` must satisfy MoonBit's `Error` trait (`suberror`); use `@Effect.NoError` for infallible effects and `@Interop.tagged` / `decode_error` across JS boundaries.
- **Environments use traits + `Provided[S]`**: Polymorphic `R` bounds (e.g. `R : @FileSystem.HasFileSystem`) compose multiple services; collapse to `@Effect.NoEnv` via `provide_layer`, `provide_one`, or `Layer::merge*` before calling `run_fork()`, `run_sync()`, `run_promise(...)`, or `@Async.wait(...)`.
- **`Async` package isolation**: Only `opraying/effect/Async` pulls in `moonbitlang/core/async`; keep library code on `opraying/effect/Effect` unless interoperating with MoonBit `async fn`.
