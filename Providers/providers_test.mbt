///|
struct StdioEnv {
  stdio : @Effect.Provided[@Providers.Stdio]
}

///|
impl @Providers.HasStdio for StdioEnv with fn stdio_cap(self) {
  self.stdio
}

///|
struct HttpOnly {
  http : @Effect.Provided[@Http.HttpClient]
}

///|
impl @Http.HasHttpClient for HttpOnly with fn http_client_cap(self) {
  self.http
}

///|
test "Providers: Redacted secrets, Stdio test layer, and PlatformServices bundle" {
  let key = @Providers.Redacted::make("sk-live-9876")
  assert_eq(key.key_hint(), "…9876")
  assert_eq(key.value(), "sk-live-9876")
  assert_eq(@Providers.Redacted::make("abc").key_hint(), "…")

  let read_args : @Effect.Effect[
    Array[String],
    @Effect.NoError,
    StdioEnv,
  ] = @Effect.gen(g => {
    let io = g.bind(@Providers.stdio())
    g.bind(io.args())
  })
  let layer = @Providers.Stdio::test_layer(args=["--port", "8080"]).prove(fn(
    stdio,
  ) {
    StdioEnv::{ stdio, }
  })
  assert_eq(read_args.provide_layer(layer).run_sync(), ["--port", "8080"])
}

///|
async test "Providers: Otlp JSON telemetry exporter layer builds over MoonBit HttpClient" {
  let requests : Array[String] = []
  let http = @Http.HttpClient::make(fn(req) {
    requests.push(req.url())
    Ok(@Http.HttpClientResponse::mock(req, status=200, body="{}"))
  })
  let http_layer : @Effect.Layer[HttpOnly, @Effect.NoError, @Effect.NoEnv] = @Http.layer(
    http,
  ).prove(fn(h) { HttpOnly::{ http: h } })
  let otlp : @Effect.Layer[@Effect.NoEnv, @Effect.NoError, @Effect.NoEnv] = @Providers.otlp_json_layer(
    base_url="https://otel.example.test",
    service_name="mbt-effect",
    service_version="0.1.0",
  ).provide(http_layer)

  let traced : @Effect.Effect[String, @Effect.NoError, @Effect.NoEnv] = @Observe.log_info(
      "booted",
    ).map(fn(_) { "ok" })
    |> @Observe.with_span("startup")
  // Disposing the OTLP layer flushes buffered traces/logs through our mock HttpClient!
  assert_eq(traced.provide_layer(otlp) |> @Async.wait, "ok")
  assert_true(requests.length() > 0)
}
