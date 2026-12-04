///|
pub impl[R : HasChildProcessSpawner] HasChildProcessSpawner for @Effect.WithScope[
  R,
] with fn child_process_spawner_cap(self) {
  self.inner.child_process_spawner_cap()
}

///|
extern "js" fn ffi_proc_err_reason(error : @ffi.Js) -> String =
  #| (error) => (error && error.reason && typeof error.reason._tag === "string") ? error.reason._tag : (error && error._tag === "BadArgument") ? "BadArgument" : "Unknown"

///|
extern "js" fn ffi_proc_err_op(error : @ffi.Js) -> String =
  #| (error) => (error && error.reason && error.reason.module) ? error.reason.module + "." + error.reason.method : "ChildProcess"

///|
extern "js" fn ffi_proc_err_msg(error : @ffi.Js) -> String =
  #| (error) => (error && typeof error.message === "string") ? error.message : String(error)

///|
extern "js" fn ffi_proc_err_path(error : @ffi.Js) -> String? =
  #| (error) => {
  #|   const p = (error && error.reason && typeof error.reason.path === "string")
  #|     ? error.reason.path
  #|     : (error && error.reason && typeof error.reason.pathOrDescriptor === "string")
  #|     ? error.reason.pathOrDescriptor
  #|     : (error && typeof error.path === "string")
  #|     ? error.path
  #|     : undefined;
  #|   return (typeof p === "string" && p.length > 0) ? p : undefined;
  #| }

///|
fn decode_platform_error(error : @ffi.Js) -> @ffi.Js {
  if @ffi.ffi_is_mbt_error(error) {
    return error
  }
  @ffi.js(
    @FileSystem.PlatformError(
      reason=@FileSystem.Reason::from_name(ffi_proc_err_reason(error)),
      operation=ffi_proc_err_op(error),
      path=ffi_proc_err_path(error),
      message=ffi_proc_err_msg(error),
    ),
  )
}

// ---- Command --------------------------------------------------------------------

///|
#module("effect/process/ChildProcess")
extern "js" fn ffi_cmd_make(
  command : String,
  args : FixedArray[String],
  options : @ffi.Js,
) -> @ffi.Js = "make"

///|
#module("effect/process/ChildProcess")
extern "js" fn ffi_cmd_pipe_to(self_ : @ffi.Js, into : @ffi.Js) -> @ffi.Js = "pipeTo"

///|
#module("effect/process/ChildProcess")
extern "js" fn ffi_cmd_set_cwd(self_ : @ffi.Js, cwd : String) -> @ffi.Js = "setCwd"

///|
#module("effect/process/ChildProcess")
extern "js" fn ffi_cmd_set_env(self_ : @ffi.Js, env : @ffi.Js) -> @ffi.Js = "setEnv"

///|
extern "js" fn ffi_cmd_options(
  cwd : String?,
  env_pairs : FixedArray[@ffi.Js],
  has_env : Bool,
  shell : Bool,
) -> @ffi.Js =
  #| (cwd, envPairs, hasEnv, shell) => {
  #|   const opts = {};
  #|   if (cwd !== undefined) opts.cwd = cwd;
  #|   if (hasEnv) opts.env = Object.fromEntries(envPairs);
  #|   if (shell) opts.shell = true;
  #|   return opts;
  #| }

///|
extern "js" fn ffi_env_record(pairs : FixedArray[@ffi.Js]) -> @ffi.Js =
  #| (pairs) => Object.fromEntries(pairs)

///|
/// Build a `ChildProcess.Command` in array form (`ChildProcess.make(program, args, options)`).
///
/// - **Upstream**: `effect/process/ChildProcess.make`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/process/ChildProcess#make
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/process/ChildProcess.ts#L731
pub fn Command::make(
  program : String,
  args~ : ArrayView[String] = [],
  cwd? : String,
  env? : Map[String, String],
  shell~ : Bool = false,
) -> Command {
  let pairs : Array[@ffi.Js] = []
  let has_env = match env {
    Some(m) => {
      for k, v in m {
        pairs.push(@ffi.ffi_pair(@ffi.js(k), @ffi.js(v)))
      }
      true
    }
    None => false
  }
  ffi_cmd_make(
    program,
    FixedArray::makei(args.length(), fn(i) { args[i] }),
    ffi_cmd_options(cwd, FixedArray::from_array(pairs), has_env, shell),
  ).cast()
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Process`.
pub fn Command::program(self : Command) -> String {
  @ffi.ffi_get(@ffi.js(self), "command").cast()
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Process`.
pub fn Command::args(self : Command) -> Array[String] {
  let raw : FixedArray[String] = @ffi.ffi_get(@ffi.js(self), "args").cast()
  Array::from_fixed_array(raw)
}

///|
/// - **Upstream**: `effect/process/ChildProcess.pipeTo`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/process/ChildProcess#pipeTo
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/process/ChildProcess.ts#L1024
pub fn Command::pipe_to(self : Command, into : Command) -> Command {
  ffi_cmd_pipe_to(@ffi.js(self), @ffi.js(into)).cast()
}

///|
/// - **Upstream**: `effect/process/ChildProcess.setCwd`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/process/ChildProcess#setCwd
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/process/ChildProcess.ts#L1281
pub fn Command::set_cwd(self : Command, cwd : String) -> Command {
  ffi_cmd_set_cwd(@ffi.js(self), cwd).cast()
}

///|
/// - **Upstream**: `effect/process/ChildProcess.setEnv`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/process/ChildProcess#setEnv
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/process/ChildProcess.ts#L1365
pub fn Command::set_env(self : Command, env : Map[String, String]) -> Command {
  let pairs : Array[@ffi.Js] = []
  for k, v in env {
    pairs.push(@ffi.ffi_pair(@ffi.js(k), @ffi.js(v)))
  }
  ffi_cmd_set_env(@ffi.js(self), ffi_env_record(FixedArray::from_array(pairs))).cast()
}

// ---- ChildProcessHandle ---------------------------------------------------------

///|
/// Structured termination status of a child process (`ChildProcessSpawner.ExitStatus`):
/// either a normal exit code or the signal that terminated it.
///
/// - **Upstream**: `effect/process/ChildProcessSpawner.ExitStatus`
#derive(Eq, @debug.Debug)
pub(all) enum ExitStatus {
  Exited(Int32)
  Signaled(String)
}

///|
pub extend ExitStatus with Eq::{equal, not_equal}

///|
pub extend ExitStatus with @debug.Debug::{to_repr}

///|
pub impl Show for ExitStatus with fn output(self, logger) {
  match self {
    Exited(code) => logger.write_string("Exited(\{code})")
    Signaled(signal) => logger.write_string("Signaled(\{signal})")
  }
}

///|
pub extend ExitStatus with Show::{to_string, output}

///|
extern "js" fn ffi_handle_pid(h : @ffi.Js) -> Int32 =
  #| (h) => h.pid | 0

///|
extern "js" fn ffi_handle_exit_code(h : @ffi.Js) -> @ffi.Js =
  #| (h) => h.exitCode

///|
extern "js" fn ffi_handle_exit_status(h : @ffi.Js) -> @ffi.Js =
  #| (h) => h.exitStatus

///|
extern "js" fn ffi_exit_status_tag(s : @ffi.Js) -> String =
  #| (s) => (s && typeof s._tag === "string") ? s._tag : "Exited"

///|
extern "js" fn ffi_exit_status_code(s : @ffi.Js) -> @ffi.Js =
  #| (s) => (s && typeof s.code === "number") ? s.code : 0

///|
extern "js" fn ffi_exit_status_signal(s : @ffi.Js) -> String =
  #| (s) => (s && typeof s.signal === "string") ? s.signal : ""

///|
fn decode_exit_status(s : @ffi.Js) -> ExitStatus {
  match ffi_exit_status_tag(s) {
    "Signaled" => Signaled(ffi_exit_status_signal(s))
    _ => Exited(@ffi.ffi_to_int32(ffi_exit_status_code(s)))
  }
}

///|
extern "js" fn ffi_handle_is_running(h : @ffi.Js) -> @ffi.Js =
  #| (h) => h.isRunning

///|
extern "js" fn ffi_handle_kill(h : @ffi.Js, signal : String?) -> @ffi.Js =
  #| (h, signal) => signal === undefined ? h.kill() : h.kill({ killSignal: signal })

///|
extern "js" fn ffi_handle_stream(h : @ffi.Js, field : String) -> @ffi.Js =
  #| (h, field) => h[field]

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Process`.
pub fn ChildProcessHandle::pid(self : ChildProcessHandle) -> Int32 {
  ffi_handle_pid(@ffi.js(self))
}

///|
/// - **Upstream**: `effect/process/ChildProcessSpawner.ExitCode`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/process/ChildProcessSpawner#ExitCode
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/process/ChildProcessSpawner.ts#L31
pub fn[R] ChildProcessHandle::exit_code(
  self : ChildProcessHandle,
) -> @Effect.Effect[Int32, @FileSystem.PlatformError, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(
      @ffi.ffi_map_error(
        ffi_handle_exit_code(@ffi.js(self)),
        decode_platform_error,
      ),
      fn(code) {
        let n : Double = code.cast()
        @ffi.js(n.to_int())
      },
    ),
  )
}

///|
/// Waits for the child process to terminate and returns its structured `ExitStatus`.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Process`.
pub fn[R] ChildProcessHandle::exit_status(
  self : ChildProcessHandle,
) -> @Effect.Effect[ExitStatus, @FileSystem.PlatformError, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(
      @ffi.ffi_map_error(
        ffi_handle_exit_status(@ffi.js(self)),
        decode_platform_error,
      ),
      fn(status) { @ffi.js(decode_exit_status(status)) },
    ),
  )
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Process`.
pub fn[R] ChildProcessHandle::is_running(
  self : ChildProcessHandle,
) -> @Effect.Effect[Bool, @FileSystem.PlatformError, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map_error(
      ffi_handle_is_running(@ffi.js(self)),
      decode_platform_error,
    ),
  )
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Process`.
pub fn[R] ChildProcessHandle::kill(
  self : ChildProcessHandle,
  signal? : String,
) -> @Effect.Effect[Unit, @FileSystem.PlatformError, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(
      @ffi.ffi_map_error(
        ffi_handle_kill(@ffi.js(self), signal),
        decode_platform_error,
      ),
      fn(_) { @ffi.js(()) },
    ),
  )
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Process`.
pub fn[R] ChildProcessHandle::stdout(
  self : ChildProcessHandle,
) -> @Stream.Stream[Bytes, @FileSystem.PlatformError, R] {
  @Stream.unsafe_from_js(
    @ffi.ffi_stream_map_error(
      ffi_handle_stream(@ffi.js(self), "stdout"),
      decode_platform_error,
    ),
  )
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Process`.
pub fn[R] ChildProcessHandle::stderr(
  self : ChildProcessHandle,
) -> @Stream.Stream[Bytes, @FileSystem.PlatformError, R] {
  @Stream.unsafe_from_js(
    @ffi.ffi_stream_map_error(
      ffi_handle_stream(@ffi.js(self), "stderr"),
      decode_platform_error,
    ),
  )
}

///|
/// - **Upstream**: `effect/process/ChildProcessSpawner.make`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/process/ChildProcessSpawner#make
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/process/ChildProcessSpawner.ts#L237
pub fn[R] ChildProcessHandle::all(
  self : ChildProcessHandle,
) -> @Stream.Stream[Bytes, @FileSystem.PlatformError, R] {
  @Stream.unsafe_from_js(
    @ffi.ffi_stream_map_error(
      ffi_handle_stream(@ffi.js(self), "all"),
      decode_platform_error,
    ),
  )
}

// ---- Single-spawn structured CommandOutput --------------------------------------

///|
/// Captured exit code, stdout, and stderr from a single child process execution
/// (`ChildProcessSpawner::output`).
#derive(Eq, @debug.Debug)
pub(all) struct CommandOutput {
  exit_code : Int32
  stdout : String
  stderr : String
}

///|
pub extend CommandOutput with Eq::{equal, not_equal}

///|
pub extend CommandOutput with @debug.Debug::{to_repr}

///|
pub impl Show for CommandOutput with fn output(self, logger) {
  logger.write_string(
    "CommandOutput(exit_code=\{self.exit_code}, stdout=\{self.stdout.length()}B, stderr=\{self.stderr.length()}B)",
  )
}

///|
pub extend CommandOutput with Show::{to_string, output}

///|
/// True when the process exited with status `0`.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Process`.
pub fn CommandOutput::is_ok(self : CommandOutput) -> Bool {
  self.exit_code == 0
}

///|
/// Combine non-empty `stdout` and `stderr` with a newline separator for diagnostics.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Process`.
pub fn CommandOutput::combined(self : CommandOutput) -> String {
  match (self.stdout.length(), self.stderr.length()) {
    (0, _) => self.stderr
    (_, 0) => self.stdout
    _ => "\{self.stdout}\n\{self.stderr}"
  }
}

///|
fn decode_byte_chunks_utf8(chunks : Array[Bytes]) -> String {
  if chunks.length() == 0 {
    return ""
  }
  if chunks.length() == 1 {
    return @utf8.decode_lossy(chunks[0])
  }
  let buf : Array[Byte] = []
  for chunk in chunks {
    for b in chunk {
      buf.push(b)
    }
  }
  @utf8.decode_lossy(Bytes::from_array(buf))
}

///|
/// Spawn `command` once inside a local scope, drain `stdout`, `stderr`, and
/// `exit_code` concurrently (preventing pipe deadlocks), and return a structured
/// `CommandOutput`.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Process`.
pub fn[R] ChildProcessSpawner::output(
  self : ChildProcessSpawner,
  command : Command,
) -> @Effect.Effect[CommandOutput, @FileSystem.PlatformError, R] {
  let inner : @Effect.Effect[
    CommandOutput,
    @FileSystem.PlatformError,
    @Effect.ScopeOnly,
  ] = @Effect.gen(g => {
    let h = self.spawn(command).bind(g)
    let (code, out_chunks, err_chunks) = @Effect.all3(
      h.exit_code(),
      h.stdout().run_collect(),
      h.stderr().run_collect(),
      concurrency=3,
    ).bind(g)
    CommandOutput::{
      exit_code: code,
      stdout: decode_byte_chunks_utf8(out_chunks),
      stderr: decode_byte_chunks_utf8(err_chunks),
    }
  })
  inner.scoped()
}

// ---- Deterministic mock spawner (for tests & sandboxed hosts) -------------------

///|
pub(all) struct MockOutput {
  pid : Int32
  exit_code : Int32
  stdout : String
  stderr : String
}

///|
#module("effect/process/ChildProcessSpawner")
extern "js" fn ffi_spawner_make(spawn : (@ffi.Js) -> @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/process/ChildProcessSpawner")
extern "js" fn ffi_spawner_make_handle(params : @ffi.Js) -> @ffi.Js = "makeHandle"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_for_each(input : (@ffi.Js) -> @ffi.Js) -> @ffi.Js = "forEach"

///|
#module("effect/PlatformError")
extern "js" fn ffi_proc_system_error(options : @ffi.Js) -> @ffi.Js = "systemError"

///|
extern "js" fn ffi_proc_error_opts(
  reason : String,
  operation : String,
  path : String,
  description : String,
) -> @ffi.Js =
  #| (reason, operation, path, description) => ({ _tag: reason, module: "ChildProcess", method: operation, pathOrDescriptor: path, description })

///|
extern "js" fn ffi_exit_status_exited(code : Int32) -> @ffi.Js =
  #| (code) => ({ _tag: "Exited", code })

///|
extern "js" fn ffi_handle_params(
  pid : Int32,
  exit_code : @ffi.Js,
  exit_status : @ffi.Js,
  is_running : @ffi.Js,
  kill : () -> @ffi.Js,
  stdin : @ffi.Js,
  stdout : @ffi.Js,
  stderr : @ffi.Js,
  all : @ffi.Js,
  empty_stream : @ffi.Js,
  unref : @ffi.Js,
) -> @ffi.Js =
  #| (pid, exitCode, exitStatus, isRunning, kill, stdin, stdout, stderr, all, emptyStream, unref) => ({
  #|   pid,
  #|   exitCode,
  #|   exitStatus,
  #|   isRunning,
  #|   kill: () => kill(),
  #|   stdin,
  #|   stdout,
  #|   stderr,
  #|   all,
  #|   getInputFd: () => stdin,
  #|   getOutputFd: () => emptyStream,
  #|   unref,
  #| })

///|
/// Build an in-memory `ChildProcessSpawner` from a command handler. Derives
/// `string`, `lines`, `stream_string`, `stream_lines`, and `exit_code` through
/// Effect's `ChildProcessSpawner.make`.
///
/// - **Upstream**: `effect/Sink.forEach`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Sink#forEach
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Sink.ts#L2270
pub fn mock_spawner(
  handler : (Command) -> Result[MockOutput, @FileSystem.PlatformError],
) -> ChildProcessSpawner {
  let drain_sink = ffi_sink_for_each(fn(_) { @ffi.ffi_succeed(@ffi.js(())) })
  let empty_stream = @ffi.ffi_stream_from_array([])
  let noop_eff = @ffi.ffi_succeed(@ffi.js(()))
  let unref_eff = @ffi.ffi_succeed(noop_eff)
  ffi_spawner_make(fn(raw_cmd) {
    @ffi.ffi_suspend(fn() {
      match handler(raw_cmd.cast()) {
        Ok(out) => {
          let out_bytes = @utf8.encode(out.stdout)
          let err_bytes = @utf8.encode(out.stderr)
          let stdout = if out_bytes.length() == 0 {
            empty_stream
          } else {
            @ffi.ffi_stream_from_array([@ffi.js(out_bytes)])
          }
          let stderr = if err_bytes.length() == 0 {
            empty_stream
          } else {
            @ffi.ffi_stream_from_array([@ffi.js(err_bytes)])
          }
          let both : Array[@ffi.Js] = []
          if out_bytes.length() > 0 {
            both.push(@ffi.js(out_bytes))
          }
          if err_bytes.length() > 0 {
            both.push(@ffi.js(err_bytes))
          }
          let all = @ffi.ffi_stream_from_array(FixedArray::from_array(both))
          let handle = ffi_spawner_make_handle(
            ffi_handle_params(
              out.pid,
              @ffi.ffi_succeed(@ffi.js(out.exit_code)),
              @ffi.ffi_succeed(ffi_exit_status_exited(out.exit_code)),
              @ffi.ffi_succeed(@ffi.js(false)),
              fn() { noop_eff },
              drain_sink,
              stdout,
              stderr,
              all,
              empty_stream,
              unref_eff,
            ),
          )
          @ffi.ffi_succeed(handle)
        }
        Err(@FileSystem.PlatformError(reason~, operation~, path~, message~)) =>
          @ffi.ffi_fail(
            ffi_proc_system_error(
              ffi_proc_error_opts(
                reason.name(),
                operation,
                path.unwrap_or(""),
                message,
              ),
            ),
          )
      }
    })
  }).cast()
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Process`.
pub fn[E, RIn] spawner_layer(
  spawner : ChildProcessSpawner,
) -> @Effect.Layer[@Effect.Provided[ChildProcessSpawner], E, RIn] {
  @Effect.Layer::succeed(spawner)
}

///|
#module("effect/process/CommandLine")
extern "js" fn ffi_cmd_line_template_raw(parts : FixedArray[String]) -> @ffi.Js = "template"

///|
extern "js" fn ffi_cmd_line_template_unpack(res : @ffi.Js) -> @ffi.Js =
  #| (res) => res._tag === "Success" ? { ok: true, value: res.success } : { ok: false, error: res.failure }

///|
fn ffi_cmd_line_template(line : String) -> @ffi.Js {
  ffi_cmd_line_template_unpack(ffi_cmd_line_template_raw([line]))
}

///|
/// Parse a POSIX shell command-line template string into words (`CommandLine.template`).
///
/// - **Upstream**: `effect/process/CommandLine.template`
pub fn command_line_template(
  template : String,
) -> Result[Array[String], CommandLineError] {
  let res = ffi_cmd_line_template(template)
  let ok : Bool = @ffi.ffi_get(res, "ok").cast()
  if ok {
    let raw : FixedArray[String] = @ffi.ffi_get(res, "value").cast()
    Ok(Array::from_fixed_array(raw))
  } else {
    Err(@ffi.ffi_get(res, "error").cast())
  }
}
