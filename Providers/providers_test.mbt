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
}
