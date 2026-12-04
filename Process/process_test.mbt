///|
struct ProcEnv {
  spawner : @Effect.Provided[@Process.ChildProcessSpawner]
  scope : @Effect.Provided[@Effect.Scope]
}

///|
impl @Process.HasChildProcessSpawner for ProcEnv with fn child_process_spawner_cap(
  self,
) {
  self.spawner
}

///|
impl @Effect.HasScope for ProcEnv with fn scope_cap(self) {
  self.scope
}

///|
struct SpawnerOnly {
  spawner : @Effect.Provided[@Process.ChildProcessSpawner]
}

///|
impl @Process.HasChildProcessSpawner for SpawnerOnly with fn child_process_spawner_cap(
  self,
) {
  self.spawner
}

///|
async test "Process: Command builder and generated ChildProcessSpawner methods" {
  let spawner = @Process.mock_spawner(fn(cmd) {
    match cmd.program() {
      "echo" =>
        Ok({
          pid: 101,
          exit_code: 0,
          stdout: cmd.args().join(" ") + "\nline2\n",
          stderr: "warn\n",
        })
      other =>
        Err(
          @FileSystem.PlatformError(
            reason=@FileSystem.NotFound,
            operation="spawn",
            path=Some(other),
            message="command not found: " + other,
          ),
        )
    }
  })
  let layer = @Process.spawner_layer(spawner).prove(fn(spawner) {
    SpawnerOnly::{ spawner, }
  })
  let cmd = @Process.Command::make("echo", args=["hello", "effect"], cwd="/tmp")
  let run_lines : @Effect.Effect[
    Array[String],
    @FileSystem.PlatformError,
    SpawnerOnly,
  ] = @Effect.gen(g => {
    let s = @Process.child_process_spawner().bind(g)
    let lines = s.lines(cmd).bind(g)
    let streamed = s
      .stream_lines(cmd, include_stderr=true)
      .run_collect()
      .bind(g)
    let code : Int32 = s.exit_code(cmd).bind(g)
    [lines.join("|"), streamed.join("|"), code.to_string()]
  })
  assert_eq(run_lines.provide_layer(layer) |> @Async.wait, [
    "hello effect|line2", "hello effect|line2|warn", "0",
  ])

  // Scoped spawn handle
  let scoped_spawn : @Effect.Effect[String, @FileSystem.PlatformError, ProcEnv] = @Effect.gen(g => {
      let s = @Process.child_process_spawner().bind(g)
      let h = s.spawn(cmd).bind(g)
      let code = h.exit_code().bind(g)
      let status = h.exit_status().bind(g)
      "\{h.pid()}:\{code}:\{status}"
    },
  )
  let run_handle : @Effect.Effect[
    String,
    @FileSystem.PlatformError,
    SpawnerOnly,
  ] = scoped_spawn.scoped_some(fn(rest : SpawnerOnly, scope) -> ProcEnv {
    { spawner: rest.spawner, scope, }
  })
  assert_eq(run_handle.provide_layer(layer) |> @Async.wait, "101:0:Exited(0)")

  // Missing command -> typed PlatformError(reason=NotFound)
  let bad : @Effect.Effect[String, @FileSystem.PlatformError, SpawnerOnly] = @Effect.gen(g => {
      let s = @Process.child_process_spawner().bind(g)
      s.string(@Process.Command::make("nope")).bind(g)
    },
  )
  let failed = try {
    let _ = @Async.wait(bad.provide_layer(layer))
    false
  } catch {
    @FileSystem.PlatformError(reason=NotFound, ..) => true
    _ => false
  }
  assert_true(failed)

  // Single-spawn structured CommandOutput (captures exit_code + stdout + stderr together)
  let out_eff : @Effect.Effect[
    @Process.CommandOutput,
    @FileSystem.PlatformError,
    SpawnerOnly,
  ] = @Effect.gen(g => {
    let s = @Process.child_process_spawner().bind(g)
    s.output(cmd).bind(g)
  })
  let out = out_eff.provide_layer(layer) |> @Async.wait
  assert_true(out.is_ok())
  assert_eq(out.exit_code, 0)
  assert_eq(out.stdout, "hello effect\nline2\n")
  assert_eq(out.stderr, "warn\n")
  assert_true(out.combined().contains("warn"))
}

///|
async test "Process: error decoding preserves PlatformError path and reason" {
  let spawner = @Process.mock_spawner(fn(cmd) {
    Err(
      @FileSystem.PlatformError(
        reason=@FileSystem.PermissionDenied,
        operation="spawn",
        path=Some(cmd.program()),
        message="permission denied",
      ),
    )
  })
  let layer : @Effect.Layer[
    SpawnerOnly,
    @FileSystem.PlatformError,
    @Effect.NoEnv,
  ] = @Process.spawner_layer(spawner).prove(fn(spawner) {
    SpawnerOnly::{ spawner, }
  })
  let bad : @Effect.Effect[String, @FileSystem.PlatformError, SpawnerOnly] = @Effect.gen(g => {
      let s = @Process.child_process_spawner().bind(g)
      s.string(@Process.Command::make("/usr/local/bin/denied")).bind(g)
    },
  )
  let caught = try {
    let _ = @Async.wait(bad.provide_layer(layer))
    ("", "", None, "")
  } catch {
    @FileSystem.PlatformError(
      reason=@FileSystem.PermissionDenied,
      operation~,
      path~,
      message~,
    ) => ("PermissionDenied", operation, path, message)
    _ => ("other", "", None, "")
  }
  assert_eq(
    caught,
    (
      "PermissionDenied",
      "ChildProcess.spawn",
      Some("/usr/local/bin/denied"),
      "PermissionDenied: ChildProcess.spawn (/usr/local/bin/denied): permission denied",
    ),
  )
}

///|
test "Process: command_line_template parses POSIX arguments and rejects unterminated quotes" {
  let ok = @Process.command_line_template("git commit -m \"hello world\"")
  assert_true(
    match ok {
      Ok(parts) => parts == ["git", "commit", "-m", "hello world"]
      Err(_) => false
    },
  )
  let bad = @Process.command_line_template("git \"unterminated")
  assert_true(bad is Err(_))
}

///|
extern "js" fn ffi_make_signaled_handle(
  exit_status_eff : @ffi.Js,
) -> @Process.ChildProcessHandle =
  #| (exitStatus) => ({ pid: 99, exitStatus })

///|
extern "js" fn ffi_signaled_status(signal : String) -> @ffi.Js =
  #| (signal) => ({ _tag: "Signaled", signal })

///|
async test "Process: ChildProcessHandle::exit_status decodes Signaled status" {
  let h = ffi_make_signaled_handle(
    @ffi.ffi_succeed(ffi_signaled_status("SIGTERM")),
  )
  let eff : @Effect.Effect[
    @Process.ExitStatus,
    @FileSystem.PlatformError,
    @Effect.NoEnv,
  ] = h.exit_status()
  let status = eff |> @Async.wait
  assert_eq(status, @Process.Signaled("SIGTERM"))
  assert_eq("\{status}", "Signaled(SIGTERM)")
}
