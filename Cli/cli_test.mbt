///|
async test "declarative CLI flags, aliases, optional flags, arguments, and subcommands" {
  let seen : Array[String] = []
  let target_flag = @Cli.Flag::string("target")
    .with_alias("t")
    .with_default("js")
    .with_description("Compilation target")
  let jobs_flag = @Cli.Flag::int("jobs").optional()
  let files_arg = @Cli.Argument::string("files").variadic()

  let build_cmd : @Cli.Command[@Effect.NoError, @Effect.NoEnv] = @Cli.Command::make3(
    "build",
    target_flag.param(),
    jobs_flag.param(),
    files_arg.param(),
    fn(target, jobs, files) {
      @Effect.sync(fn() {
        let j = match jobs {
          Some(n) => "\{n}"
          None => "auto"
        }
        let joined = files.join(",")
        seen.push("\{target}:\{j}:\{joined}")
      })
    },
  )
  let root : @Cli.Command[@Effect.NoError, @Effect.NoEnv] = @Cli.Command::make0(
    "holt",
    fn() { @Effect.succeed(()) },
  ).with_subcommands([build_cmd])

  root.run_with_args(version="0.1.0", [
    "build", "-t", "wasm", "--jobs", "4", "a.mbt", "b.mbt",
  ])
  |> @Async.wait
  assert_eq(seen, ["wasm:4:a.mbt,b.mbt"])
}

///|
enum CliOutFmt {
  Minimal
  Json
}

///|
async test "Cli Flag::choice, Argument::choice, Flag::with_schema, and Command::make5" {
  let out : Array[String] = []
  let mode_arg = @Cli.Argument::choice("mode", [("fast", 1), ("full", 2)]).with_default(
    1,
  )
  let fmt_flag = @Cli.Flag::choice("format", [
    ("minimal", Minimal),
    ("json", Json),
  ]).with_default(Minimal)
  let name_flag = @Cli.Flag::string("name")
    .with_schema(@Schema.non_empty(@Schema.string()))
    .with_default("demo")
  let dbg_flag = @Cli.Flag::bool("debug").with_default(false)
  let count_flag = @Cli.Flag::int("count").with_default(1)
  let cmd : @Cli.Command[@Effect.NoError, @Effect.NoEnv] = @Cli.Command::make5(
    "check",
    mode_arg.param(),
    fmt_flag.param(),
    name_flag.param(),
    dbg_flag.param(),
    count_flag.param(),
    fn(mode, fmt, name, dbg, count) {
      @Effect.sync(fn() {
        let f = match fmt {
          Minimal => "minimal"
          Json => "json"
        }
        out.push("\{mode}:\{f}:\{name}:\{dbg}:\{count}")
      })
    },
  )
  cmd.run_with_args(version="0.1.0", [
    "full", "--format", "json", "--name", "holt", "--debug", "--count", "3",
  ])
  |> @Async.wait
  assert_eq(out, ["2:json:holt:true:3"])

  let rejected = try {
    cmd.run_with_args(version="0.1.0", ["--format", "invalid"]) |> @Async.wait
    false
  } catch {
    _ => true
  }
  assert_true(rejected)

  // Verify Command::run_argv reads user args directly from @Providers.Stdio::args
  // without double-slicing (NodeStdio/BunStdio/Stdio::test_layer already strip argv[0..2]).
  let argv_seen : Array[String] = []
  let argv_cmd : @Cli.Command[
    @Effect.NoError,
    @Effect.Provided[@Providers.Stdio],
  ] = @Cli.Command::make1(
    "greet",
    @Cli.Flag::string("name").with_default("world").param(),
    fn(name) { @Effect.sync(fn() { argv_seen.push(name) }) },
  )
  let root_argv : @Cli.Command[
    @Effect.NoError,
    @Effect.Provided[@Providers.Stdio],
  ] = @Cli.Command::make0("app", fn() { @Effect.succeed(()) }).with_subcommands([
      argv_cmd,
    ],
  )
  root_argv
  .run_argv(version="0.1.0")
  .provide_layer(@Providers.Stdio::test_layer(args=["greet", "--name", "holt"]))
  |> @Async.wait
  assert_eq(argv_seen, ["holt"])

  // Verify Command::make10 for high-arity CLI commands
  let ten_seen : Array[String] = []
  let cmd10 : @Cli.Command[@Effect.NoError, @Effect.NoEnv] = @Cli.Command::make10(
    "wide",
    @Cli.Flag::string("a").with_default("1").param(),
    @Cli.Flag::string("b").with_default("2").param(),
    @Cli.Flag::string("c").with_default("3").param(),
    @Cli.Flag::string("d").with_default("4").param(),
    @Cli.Flag::string("e").with_default("5").param(),
    @Cli.Flag::string("f").with_default("6").param(),
    @Cli.Flag::string("g").with_default("7").param(),
    @Cli.Flag::string("h").with_default("8").param(),
    @Cli.Flag::string("i").with_default("9").param(),
    @Cli.Flag::bool("j").with_default(false).param(),
    fn(a, b, c, d, e, f, g, h, i, j) {
      @Effect.sync(fn() {
        ten_seen.push("\{a}\{b}\{c}\{d}\{e}\{f}\{g}\{h}\{i}:\{j}")
      })
    },
  )
  cmd10.run_with_args(version="0.1.0", ["--a", "x", "--i", "z", "--j"])
  |> @Async.wait
  assert_eq(ten_seen, ["x2345678z:true"])
}

///|
async test "Cli: typed float, redacted, key_value_pair, and int normalization" {
  let seen : Array[String] = []
  let cmd : @Cli.Command[@Effect.NoError, @Effect.NoEnv] = @Cli.Command::make5(
    "typed",
    @Cli.Flag::float("rate").param(),
    @Cli.Flag::redacted("token").param(),
    @Cli.Flag::key_value_pair("env").param(),
    @Cli.Argument::float("weight").param(),
    @Cli.Argument::redacted("pin").param(),
    fn(rate, token, env, weight, pin) {
      @Effect.sync(fn() {
        let a = env.get("A").unwrap_or("")
        let b = env.get("B").unwrap_or("")
        let t = @Providers.Redacted::value(token)
        let p = @Providers.Redacted::value(pin)
        seen.push("\{rate}:\{t}:\{a},\{b}:\{weight}:\{p}")
      })
    },
  )
  cmd.run_with_args(version="0.1.0", [
    "--rate", "2.5", "--token", "sec", "--env", "A=1", "--env", "B=2", "1.25", "9999",
  ])
  |> @Async.wait
  assert_eq(seen, ["2.5:sec:1,2:1.25:9999"])
}

///|
test "Cli: Command metadata accessors, CliConfig::defaults, and GlobalFlag constants" {
  let cmd : @Cli.Command[@Effect.NoError, @Effect.NoEnv] = @Cli.Command::make(
      "deploy",
    )
    .with_alias("d")
    .with_description("Deploy services")
  assert_eq(cmd.name(), "deploy")
  assert_eq(cmd.alias_(), Some("d"))
  assert_eq(cmd.description(), Some("Deploy services"))
  assert_eq(cmd.short_description(), None)

  let _cfg = @Cli.CliConfig::defaults()
  let _h = @Cli.global_flag_help()
  let _v = @Cli.global_flag_version()
  let _w = @Cli.global_flag_wizard()
  let _c = @Cli.global_flag_completions()
  let _b = @Cli.global_flag_built_ins()
}

///|
test "Cli: Flag::never, Argument::never, and Command::{subcommands_count, examples_count, annotations}" {
  let _fn : @Cli.Flag[String] = @Cli.Flag::never()
  let _an : @Cli.Argument[String] = @Cli.Argument::never()
  let sub : @Cli.Command[@Effect.NoError, @Effect.NoEnv] = @Cli.Command::make(
    "sub",
  )
  let root : @Cli.Command[@Effect.NoError, @Effect.NoEnv] = @Cli.Command::make(
    "root",
  ).with_subcommands([sub])
  assert_eq(root.subcommands_count(), 1)
  assert_eq(root.examples_count(), 0)
  let _ctx = root.annotations()
}
