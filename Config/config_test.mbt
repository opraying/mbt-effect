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

  // duration, array_of, zip4, validate, map_or_fail, fail, and from_json_value
  let json_prov = @Config.ConfigProvider::from_json_value({
    "TIMEOUT": "5 seconds",
    "PORTS": [8080, 8081],
    "WORKERS": 4,
    "RATIO": "25",
  })
  let env_csv_prov = @Config.ConfigProvider::from_map({
    "TAGS": "alpha,beta,gamma",
  })
  assert_eq(
    @Config.array_of(@Config.string(), name="TAGS")
    .parse(env_csv_prov)
    .run_sync(),
    ["alpha", "beta", "gamma"],
  )
  assert_eq(
    @Config.array_of(@Config.int(), name="MISSING")
    .with_default([1])
    .parse(env_csv_prov)
    .run_sync(),
    [1],
  )

  let quad = @Config.Config::zip4(
    @Config.duration(name="TIMEOUT"),
    @Config.array_of(@Config.port(), name="PORTS"),
    @Config.int(name="WORKERS").validate(message="even workers required", fn(
      n,
    ) {
      n % 2 == 0
    }),
    @Config.int(name="RATIO").map_or_fail(fn(n) {
      if n >= 0 && n <= 100 {
        Ok(n.to_double() / 100.0)
      } else {
        Err("ratio out of bounds")
      }
    }),
  )
  let (dur, ports, workers, ratio) = quad.parse(json_prov).run_sync()
  assert_eq(dur, @Effect.seconds(5))
  assert_eq(ports, [8080, 8081])
  assert_eq(workers, 4)
  assert_eq(ratio, 0.25)

  let fail_err = match
    (@Config.fail("explicit error") : @Config.Config[Int32])
    .parse(json_prov)
    .run_sync_exit() {
    Failure(Fail(err)) => Some(err)
    _ => None
  }
  assert_eq(fail_err, Some(@Config.ConfigError(message="explicit error")))

  let val_err = match
    @Config.int(name="WORKERS")
    .validate(message="must exceed 10", fn(n) { n > 10 })
    .parse(json_prov)
    .run_sync_exit() {
    Failure(Fail(err)) => Some(err)
    _ => None
  }
  assert_eq(val_err, Some(@Config.ConfigError(message="must exceed 10")))
}

///|
test "Config: typed array and record constructors decode env and json sources" {
  let env_prov = @Config.ConfigProvider::from_map({
    "PORTS": "8080;9090",
    "LIMITS": "cpu=2,mem=4",
  })
  assert_eq(
    @Config.array(@Schema.int(), name="PORTS", separator=";")
    .parse(env_prov)
    .run_sync(),
    [8080, 9090],
  )
  assert_eq(
    @Config.record(@Schema.string(), @Schema.int(), name="LIMITS")
    .parse(env_prov)
    .run_sync(),
    { "cpu": 2, "mem": 4 },
  )

  let json_prov = @Config.ConfigProvider::from_json_value({
    "PORTS": [3000, 3001],
    "LIMITS": { "workers": 8 },
  })
  assert_eq(
    @Config.array(@Schema.int(), name="PORTS").parse(json_prov).run_sync(),
    [3000, 3001],
  )
  assert_eq(
    @Config.record(@Schema.string(), @Schema.int(), name="LIMITS")
    .parse(json_prov)
    .run_sync(),
    { "workers": 8 },
  )

  let bad_arr = @Config.array(@Schema.int(), name="PORTS", separator=";")
    .parse(@Config.ConfigProvider::from_map({ "PORTS": "8080;not_int" }))
    .run_sync_exit()
  assert_true(
    match bad_arr {
      Failure(Fail(err)) => err.message().length() > 0
      _ => false
    },
  )
}

///|
test "Config: ConfigProvider::load reads present and missing paths" {
  let prov = @Config.ConfigProvider::from_map({ "A_B": "hello" })
  let present : @Config.Node? = (
    prov.load(["A_B"]) :
    @Effect.Effect[@Config.Node?, @Config.ConfigError, @Effect.NoEnv]).run_sync()
  let missing : @Config.Node? = (
    prov.load(["MISSING"]) :
    @Effect.Effect[@Config.Node?, @Config.ConfigError, @Effect.NoEnv]).run_sync()
  assert_true(present is Some(_))
  assert_true(missing is None)
}
