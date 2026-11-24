///|
struct CliLogger {
  entries : Array[String]
}

///|
impl @Effect.ServiceTag for CliLogger with service_id() {
  "test/ws2/CliLogger"
}

///|
trait HasCliLogger {
  cli_logger_cap(Self) -> @Effect.Provided[CliLogger]
}

///|
impl HasCliLogger for @Effect.Provided[CliLogger] with cli_logger_cap(self) {
  self
}

///|
async test "WS-2 Cli: CommandSpec::with_handler, Command::with_handler, with_alias, and with_subcommands" {
  let logger = CliLogger::{ entries: [] }
  let name_flag = @Cli.Flag::string("name").with_default("world")
  let times_flag = @Cli.Flag::int("times").with_default(1)

  // CommandSpec builds typed config first, attaches handler separately via with_handler
  let greet_cmd : @Cli.Command[@Effect.NoError, @Effect.Provided[CliLogger]] = @Cli.CommandSpec::make2(
      "greet",
      name_flag.param(),
      times_flag.param(),
    )
    .with_description("Greet someone")
    .with_alias("hi")
    .with_handler(fn(cfg) {
      let (name, times) = cfg
      @Effect.service(HasCliLogger::cli_logger_cap).map(fn(log) {
        log.entries.push("greet:\{name}x\{times}")
      })
    })

  // Command::make + Command::with_handler + Command::with_subcommands_view
  let status_cmd : @Cli.Command[@Effect.NoError, @Effect.Provided[CliLogger]] = @Cli.Command::make(
      "status",
    )
    .with_alias("st")
    .with_handler(fn() {
      @Effect.service(HasCliLogger::cli_logger_cap).map(fn(log) {
        log.entries.push("status:ok")
      })
    })

  let root : @Cli.Command[@Effect.NoError, @Effect.Provided[CliLogger]] = @Cli.Command::make(
      "tasks",
    )
    .with_description("Task runner")
    .with_subcommands_view([greet_cmd, status_cmd])

  let layer : @Effect.Layer[
    @Effect.Provided[CliLogger],
    Error,
    @Effect.NoEnv,
  ] = @Effect.Layer::succeed(logger)

  root
  .run_with_args(version="1.0.0", ["hi", "--name", "Alice", "--times", "2"])
  .provide_layer(layer)
  |> @Async.wait

  root
  .run_with_args(version="1.0.0", ["st"])
  .provide_layer(layer)
  |> @Async.wait

  assert_eq(logger.entries, ["greet:Alicex2", "status:ok"])
}
