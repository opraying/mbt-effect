///|
test "Config & ConfigProvider: map, nested, defaults, option, or_else, dotenv, schema" {
  let env = @Config.ConfigProvider::from_map({
    "APP_HOST": "0.0.0.0",
    "APP_PORT": "8080",
    "APP_DEBUG": "true",
    "APP_MODE": "production",
  })
  let fallback = @Config.ConfigProvider::from_dotenv_contents(
    "APP_TIMEOUT=30\n# comment\n",
  )
  let provider = env.or_else(fallback).nested("APP")

  let cfg = @Config.zip3(
    @Config.non_empty_string(name="HOST"),
    @Config.port(name="PORT"),
    @Config.zip3(
      @Config.bool(name="DEBUG"),
      @Config.int(name="TIMEOUT"),
      @Config.string(name="MISSING").option(),
    ),
  )
  let (host, port, (debug, timeout, missing)) = cfg.parse(provider).run_sync()
  assert_eq(host, "0.0.0.0")
  assert_eq(port, 8080)
  assert_eq(debug, true)
  assert_eq(timeout, 30)
  assert_eq(missing, None)

  // Fiber-scoped ConfigProvider via with_provider + Schema-backed config
  let mode_schema = @Schema.literals(["development", "production"])
  let mode_cfg = @Config.from_schema(mode_schema, path="MODE")
  let loaded : String = (mode_cfg.load() |> @Config.with_provider(provider)).run_sync()
  assert_eq(loaded, "production")

  // Invalid port fails with ConfigError
  let bad_env = @Config.ConfigProvider::from_map({ "PORT": "99999" })
  assert_true(
    @Config.port(name="PORT").parse(bad_env).run_sync_exit()
    is Failure(Fail(ConfigError(..))),
  )
}
