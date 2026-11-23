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

  root.run_with_args(
    version="0.1.0",
    ["build", "-t", "wasm", "--jobs", "4", "a.mbt", "b.mbt"],
  )
  |> @Async.wait
  assert_eq(seen, ["wasm:4:a.mbt,b.mbt"])
}
