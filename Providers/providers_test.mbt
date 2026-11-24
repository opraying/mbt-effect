///|
struct StdioEnv {
  stdio : @Effect.Provided[@Providers.Stdio]
}

///|
impl @Providers.HasStdio for StdioEnv with fn stdio_cap(self) {
  self.stdio
}

///|
test "Providers: Redacted secrets, Stdio test layer, and PlatformServices bundle" {
  let key = @Providers.Redacted::make("sk-live-9876")
  assert_eq(key.key_hint(), "…9876")
  assert_eq(key.value(), "sk-live-9876")
  assert_eq(@Providers.Redacted::make("abc").key_hint(), "…")

  let read_args : @Effect.Effect[Array[String], @Effect.NoError, StdioEnv] = @Effect.gen(g => {
      let io = @Providers.stdio().bind(g)
      io.args().bind(g)
    },
  )
  let layer = @Providers.Stdio::test_layer(args=["--port", "8080"]).prove(fn(
    stdio,
  ) {
    StdioEnv::{ stdio, }
  })
  assert_eq(read_args.provide_layer(layer).run_sync(), ["--port", "8080"])

  // Verify Terminal::display / columns / rows via Terminal::make_layer
  let displayed : Array[String] = []
  let term_eff : @Effect.Effect[
    (Int32, Int32),
    @FileSystem.PlatformError,
    @Effect.Provided[@Providers.Terminal],
  ] = @Effect.gen(g => {
    let t = @Providers.terminal().bind(g)
    t.display("hello holt\n").bind(g)
    let cols = t.columns().bind(g)
    let rows = t.rows().bind(g)
    (cols, rows)
  })
  let dims = term_eff
    .provide_layer(
      @Providers.Terminal::make_layer(
        display=fn(s) { displayed.push(s) },
        columns=120,
        rows=40,
      ),
    )
    .run_sync()
  assert_eq(dims, (120, 40))
  assert_eq(displayed, ["hello holt\n"])
}
