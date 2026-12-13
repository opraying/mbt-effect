# opraying/effect

Typed MoonBit bindings for Effect v4 (`js` target). An `Effect[A, E, R]` wraps the JavaScript Effect object directly with phantom MoonBit types for success (`A`), error (`E`), and environment requirements (`R`), with no second runtime and no generated glue TypeScript or JavaScript.

## Packages

| Group | Packages |
| --- | --- |
| Core & Composition | `Effect` (`Effect[A, E, R]`, `Gen`, `Layer`, `Context`, `ServiceTag`, `Provided`, `NoEnv`, `NoError`, `Scope`, `Runtime`, `ManagedRuntime`), `Async` (`wait`, `wait_on`, `from_async`, `ready`, `dispose`), `Interop` (`JsError`, `TaggedError`, `tagged`, `untag`, `decode_error`), `Schedule`, `Stream`, `State`, `Data`, `Config`, `Schema`, `Encoding`, `Protobuf` |
| Platform, CLI & Network | `PlatformNode`, `PlatformBun`, `PlatformBrowser`, `FileSystem`, `Path`, `Process`, `Http`, `HttpApi`, `Net`, `Socket`, `Rpc`, `GraphQL`, `Cli`, `Mcp`, `Workers`, `Workflow`, `Cluster`, `EventLog`, `Persistence` |
| Observability, Security & Atoms | `Observe`, `OpenTelemetry`, `DevTools`, `Crypto`, `Jose`, `Atom`, `AtomReact`, `AtomSolid`, `AtomVue`, `Testing`, `Vitest` |
| SQL Drivers | `Sql`, `SqlPg`, `SqlClickhouse`, `SqlD1`, `SqlLibsql`, `SqlMssql`, `SqlMysql2`, `SqlSqliteBun`, `SqlSqliteDo`, `SqlSqliteNode`, `SqlSqliteRn`, `SqlSqliteWasm` |
| AI SDK & Providers | `Ai`, `Providers`, `AiAnthropic`, `AiBedrock`, `AiOpenai`, `AiOpenaiCompat`, `AiOpenrouter`, `Chat` |

## Usage

Add `"opraying/effect"` to your `moon.mod`, ensure the `effect` npm package (`4.2.0`, plus any `@effect/*` peer packages you use) is installed in your JS project, and import `opraying/effect/Effect` on `--target js`:

```moonbit
suberror NegError {
  Neg(Int32)
}

fn double_positive(n : Int32) -> @Effect.Effect[Int32, NegError, @Effect.NoEnv] {
  @Effect.gen(g => {
    if n < 0 {
      raise Neg(n)
    }
    @Effect.succeed(n * 2).bind(g)
  })
}

fn main {
  let done = double_positive(21)
    .exit()
    .map(exit => match exit {
      Success(v) => println("ok=\{v}")
      Failure(_) => println("failed")
    })
  ignore(done.run_fork())
}
```

## Runtime Notes

- **Target `js` + npm `effect`**: Packages compile to `--target js` and bind directly to the `effect` (`4.2.0`) npm package. Optional peer modules (`@effect/platform-node`, `@effect/sql-*`, `@effect/ai-*`, `@effect/atom-*`, `@effect/vitest`) are loaded only by the corresponding packages.
- **Direct-style `gen` & services**: Use `@Effect.gen(g => ...)` with `.bind(g)` / `.bind_ok(g)` / `.bind_other(g)` for sequential effects, `ServiceTag` + `Provided[S]` traits for typed dependency injection, and `@Effect.NoEnv` / `@Effect.NoError` when concrete empty bounds are needed.
- **`Async` bridge**: `opraying/effect/Async` is the only package importing `moonbitlang/core/async`; use `@Async.wait` / `@Async.from_async` when bridging MoonBit `async fn` code with Effect fibers.

## Changelog & License

See [`CHANGELOG.md`](CHANGELOG.md) for release notes. Licensed under Apache-2.0 (see [`LICENSE`](LICENSE)). Effect is MIT, copyright the Effect authors.
