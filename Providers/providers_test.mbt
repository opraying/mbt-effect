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

///|
#module("effect/Effect")
extern "js" fn ffi_test_effect_fail(
  err : @Providers.TerminalImpl,
) -> @Providers.TerminalImpl = "fail"

///|
extern "js" fn ffi_make_failing_terminal_impl(
  fail_fn : (@Providers.TerminalImpl) -> @Providers.TerminalImpl,
) -> @Providers.TerminalImpl =
  #| (failFn) => {
  #|   const err = {
  #|     _tag: "PlatformError",
  #|     message: "tty permission denied",
  #|     reason: {
  #|       _tag: "PermissionDenied",
  #|       module: "Terminal",
  #|       method: "display",
  #|       pathOrDescriptor: "/dev/tty",
  #|       description: "tty permission denied",
  #|     },
  #|   };
  #|   const failEff = failFn(err);
  #|   return {
  #|     columns: failEff,
  #|     rows: failEff,
  #|     size: failEff,
  #|     readInput: failEff,
  #|     readLine: failEff,
  #|     display: () => failEff,
  #|   };
  #| }

///|
test "Providers: Terminal read_line/size/QuitError, Stdio capture, and PlatformError decoding" {
  // 1. Terminal::make_layer_with: display + read_line + QuitError on EOF + size
  let out : Array[String] = []
  let term_prog : @Effect.Effect[
    (String, String, Bool, @Providers.TerminalSize),
    @Effect.NoError,
    @Effect.Provided[@Providers.Terminal],
  ] = @Effect.gen(g => {
    let t = @Providers.terminal().bind(g)
    let _ = t.display("prompt> ").catch_(fn(_) { @Effect.succeed(()) }).bind(g)
    let l1 = t.read_line().catch_(fn(_) { @Effect.succeed("") }).bind(g)
    let l2 = t.read_line().catch_(fn(_) { @Effect.succeed("") }).bind(g)
    let hit_quit = t
      .read_line()
      .map(fn(_) { false })
      .catch_(fn(e) {
        let @Providers.QuitError(message~) = e
        @Effect.succeed(message.length() > 0)
      })
      .bind(g)
    let sz = t.size().bind(g)
    (l1, l2, hit_quit, sz)
  })
  let (l1, l2, hit_quit, sz) = term_prog
    .provide_layer(
      @Providers.Terminal::make_layer_with(
        display=fn(s) { out.push(s) },
        lines=["first", "second"],
        columns=100,
        rows=30,
      ),
    )
    .run_sync()
  assert_eq((l1, l2, hit_quit), ("first", "second", true))
  assert_eq(sz, @Providers.TerminalSize::{ columns: 100, rows: 30, })
  assert_eq(out, ["prompt> "])

  // 2. Terminal::make_layer_in
  let in_prog : @Effect.Effect[
    String,
    @Providers.QuitError,
    @Effect.Provided[@Providers.Terminal],
  ] = @Effect.gen(g => {
    let t = @Providers.terminal().bind(g)
    t.read_line().bind(g)
  })
  assert_eq(
    in_prog
    .provide_layer(@Providers.Terminal::make_layer_in(lines=["only-line"]))
    .run_sync(),
    "only-line",
  )

  // 3. Stdio::test_layer capture + terminal flags
  let stdout_buf : Array[String] = []
  let stderr_buf : Array[String] = []
  let io_prog : @Effect.Effect[
    (Bool, Bool, Bool),
    @FileSystem.PlatformError,
    @Effect.Provided[@Providers.Stdio],
  ] = @Effect.gen(g => {
    let io = @Providers.stdio().bind(g)
    io.write_stdout("hello out").bind(g)
    io.write_stderr("hello err").bind(g)
    let a = io.stdin_is_terminal().bind(g)
    let b = io.stdout_is_terminal().bind(g)
    let c = io.stderr_is_terminal().bind(g)
    (a, b, c)
  })
  let flags = io_prog
    .provide_layer(
      @Providers.Stdio::test_layer(
        on_stdout=fn(s) { stdout_buf.push(s) },
        on_stderr=fn(s) { stderr_buf.push(s) },
        stdin_is_terminal=true,
        stdout_is_terminal=false,
        stderr_is_terminal=true,
      ),
    )
    .run_sync()
  assert_eq(flags, (true, false, true))
  assert_eq(stdout_buf, ["hello out"])
  assert_eq(stderr_buf, ["hello err"])

  // 4. Terminal::display preserves full PlatformError via PlatformError::from_raw
  let bad_term = @Providers.terminal_make(
    ffi_make_failing_terminal_impl(ffi_test_effect_fail),
  )
  let err_res : @Effect.Effect[
    (@FileSystem.Reason, String, String?),
    @Effect.NoError,
    @Effect.NoEnv,
  ] = bad_term
    .display("boom")
    .map(fn(_) { (@FileSystem.Reason::Unknown, "", None) })
    .catch_(fn(pe) { @Effect.succeed((pe.reason(), pe.operation(), pe.path())) })
  let (reason, op, path) = err_res.run_sync()
  assert_true(reason is @FileSystem.Reason::PermissionDenied)
  assert_eq((op, path), ("Terminal.display", Some("/dev/tty")))
}

///|
suberror ForeignProviderBoom {
  ForeignProviderBoom(String)
}

///|
extern "js" fn ffi_test_providers_foreign_err(
  e : ForeignProviderBoom,
) -> @Effect.RawError =
  #| (e) => e

///|
extern "js" fn ffi_test_providers_circ_null_proto() -> @Effect.RawError =
  #| () => {
  #|   const o = Object.create(null);
  #|   o.self = o;
  #|   return o;
  #| }

///|
test "Providers: Terminal::make_layer_with resets line cursor per run and from_raw guards foreign/circular errors" {
  // 1. Reusing Terminal::make_layer_with across two runs reads "line-1" both times
  let layer : @Effect.Layer[
    @Effect.Provided[@Providers.Terminal],
    @Providers.QuitError,
    @Effect.NoEnv,
  ] = @Providers.Terminal::make_layer_with(display=fn(_) { () }, lines=[
    "line-1",
  ])
  let read_one : @Effect.Effect[
    String,
    @Providers.QuitError,
    @Effect.Provided[@Providers.Terminal],
  ] = @Effect.gen(g => {
    let t = @Providers.terminal().bind(g)
    t.read_line().bind(g)
  })
  assert_eq(read_one.provide_layer(layer).run_sync(), "line-1")
  assert_eq(read_one.provide_layer(layer).run_sync(), "line-1")

  // 2. PlatformError::from_raw and QuitError::from_raw guard foreign suberrors & circular null-proto
  let foreign = ffi_test_providers_foreign_err(ForeignProviderBoom("oops"))
  let circ = ffi_test_providers_circ_null_proto()
  for raw in [foreign, circ] {
    let pe = @FileSystem.PlatformError::from_raw(raw)
    assert_true(pe.reason() is @FileSystem.Reason::Unknown)
    assert_eq(pe.operation(), "")
    assert_true(pe.message().length() > 0)

    let qe = @Providers.QuitError::from_raw(raw)
    assert_true(qe.message().length() > 0)
  }
}

///|
test "Providers: Redacted::label and Stdio::read_stdin_bytes" {
  let secret = @Providers.Redacted::make("top-secret")
  assert_eq(secret.label(), None)

  let io_layer : @Effect.Layer[
    @Effect.Provided[@Providers.Stdio],
    @FileSystem.PlatformError,
    @Effect.NoEnv,
  ] = @Providers.Stdio::test_layer()
  let prog : @Effect.Effect[
    Int32,
    @FileSystem.PlatformError,
    @Effect.Provided[@Providers.Stdio],
  ] = @Effect.gen(g => {
    let io = @Providers.stdio().bind(g)
    let chunks = io.read_stdin_bytes().bind(g)
    chunks.length()
  })
  assert_eq(prog.provide_layer(io_layer).run_sync(), 0)
}

///|
test "Providers: Terminal::read_input reads scripted UserInput and fails with QuitError on EOF" {
  let layer : @Effect.Layer[
    @Effect.Provided[@Providers.Terminal],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @Providers.Terminal::make_layer_in(lines=["enter"])
  let prog : @Effect.Effect[
    (@Providers.UserInput, Result[@Providers.UserInput, @Providers.QuitError]),
    @Effect.NoError,
    @Effect.Provided[@Providers.Terminal],
  ] = @Effect.gen(g => {
    let t = @Providers.terminal().bind(g)
    let first = t.read_input().or_die().bind(g)
    let second = t.read_input().result().bind(g)
    (first, second)
  })
  let (ev, eof_res) = prog.provide_layer(layer).run_sync()
  assert_eq(ev.input, Some("enter"))
  assert_eq(ev.key.name, "enter")
  assert_eq(ev.key.ctrl, false)
  assert_true(eof_res is Err(_))
}
