///|
test "Phase 11: Cli prompt_string/prompt_int/prompt_number accept labelled options and validate callbacks directly" {
  let _p_str : @Effect.Effect[String, @Providers.QuitError, @Effect.NoEnv] = @Cli.prompt_string(
    message="Enter username",
    default_="guest",
    validate=fn(s) {
      if s.length() >= 3 {
        @Effect.succeed(s)
      } else {
        @Effect.fail("username too short")
      }
    },
  )
  let _p_int : @Effect.Effect[Double, @Providers.QuitError, @Effect.NoEnv] = @Cli.prompt_int(
    message="Port number",
    min=1.0,
    max=65535.0,
    validate=fn(n) {
      if n >= 1024.0 {
        @Effect.succeed(n)
      } else {
        @Effect.fail("privileged port")
      }
    },
  )
  let _p_num : @Effect.Effect[Double, @Providers.QuitError, @Effect.NoEnv] = @Cli.prompt_number(
    message="Sample rate",
    precision=2.0,
    validate=fn(x) {
      if x >= 0.0 && x <= 1.0 {
        @Effect.succeed(x)
      } else {
        @Effect.fail("must be in [0, 1]")
      }
    },
  )
}
