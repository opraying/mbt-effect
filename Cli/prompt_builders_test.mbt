///|
test "Phase 11: Cli TextOptions/IntOptions/NumberOptions::with_validate preserve JSON fields and run callbacks" {
  // 1. TextOptions
  let base_text = @Cli.TextOptions::from_json(
    Json::object({
      "message": Json::string("Enter username"),
      "default": Json::string("guest"),
    }),
  )
  let text_opts = base_text.with_validate(fn(s) {
    if s.length() >= 3 {
      @Effect.succeed(s)
    } else {
      @Effect.fail("username too short")
    }
  })
  assert_eq(text_opts.message(), "Enter username")
  // Original options remain unmutated (no validator attached)
  assert_true(base_text.validate_input("a").run_sync_exit() is Success("a"))
  assert_true(
    text_opts.validate_input("alice").run_sync_exit() is Success("alice"),
  )
  assert_true(
    text_opts.validate_input("ab").run_sync_exit()
    is Failure(Fail("username too short")),
  )
  // Verify direct type compatibility with prompt_string
  let _p_str : @Effect.Effect[String, @Effect.UpstreamError, @Effect.NoEnv] = @Cli.prompt_string(
    text_opts,
  )

  // 2. IntOptions
  let int_opts = @Cli.IntOptions::from_json(
    Json::object({
      "message": Json::string("Port number"),
      "min": Json::number(1.0),
      "max": Json::number(65535.0),
    }),
  ).with_validate(fn(n) {
    if n >= 1024 {
      @Effect.succeed(n)
    } else {
      @Effect.fail("privileged port")
    }
  })
  assert_eq(int_opts.message(), "Port number")
  assert_true(int_opts.validate_input(8080).run_sync_exit() is Success(8080))
  assert_true(
    int_opts.validate_input(80).run_sync_exit()
    is Failure(Fail("privileged port")),
  )
  let _p_int : @Effect.Effect[Double, @Effect.UpstreamError, @Effect.NoEnv] = @Cli.prompt_int(
    int_opts,
  )

  // 3. NumberOptions
  let num_opts = @Cli.NumberOptions::from_json(
    Json::object({
      "message": Json::string("Sample rate"),
      "precision": Json::number(2.0),
    }),
  ).with_validate(fn(x) {
    if x >= 0.0 && x <= 1.0 {
      @Effect.succeed(x)
    } else {
      @Effect.fail("must be in [0, 1]")
    }
  })
  assert_eq(num_opts.message(), "Sample rate")
  assert_true(num_opts.validate_input(0.5).run_sync_exit() is Success(0.5))
  assert_true(
    num_opts.validate_input(1.5).run_sync_exit()
    is Failure(Fail("must be in [0, 1]")),
  )
  let _p_num : @Effect.Effect[Double, @Effect.UpstreamError, @Effect.NoEnv] = @Cli.prompt_number(
    num_opts,
  )
}
