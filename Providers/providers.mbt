// ---- Redacted -------------------------------------------------------------------

///|
/// A secret value hidden from accidental stringification/logging (`effect/Redacted`).
#external
pub type Redacted[T]

///|
/// - **Upstream**: `effect/Redacted.make`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Redacted#make
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Redacted.ts#L192
pub fn[T] Redacted::make(value : T) -> Redacted[T] {
  ffi_redacted_make(@ffi.js(value)).cast()
}

///|
/// - **Upstream**: `effect/Redacted.value`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Redacted#value
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Redacted.ts#L251
pub fn[T] Redacted::value(self : Redacted[T]) -> T {
  ffi_redacted_value(@ffi.js(self)).cast()
}

///|
/// Return `"…"` or `"…" + last 4 code units` for UI display without leaking the full key.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Providers`.
pub fn Redacted::key_hint(self : Redacted[String]) -> String {
  let raw = self.value()
  let n = raw.length()
  if n <= 4 {
    "…"
  } else {
    "…" + raw.unsafe_substring(start=n - 4, end=n)
  }
}

// ---- Stdio & Terminal & PlatformServices ----------------------------------------

///|
#external
pub type Stdio

///|
pub impl @Effect.ServiceTag for Stdio with fn service_id() {
  "~effect/Stdio"
}

///|
pub extend Stdio with @Effect.ServiceTag::{service_id}

///|
pub(open) trait HasStdio {
  fn stdio_cap(Self) -> @Effect.Provided[Stdio]
}

///|
pub impl HasStdio for @Effect.Provided[Stdio] with fn stdio_cap(self) {
  self
}

///|
/// - **Upstream**: `effect/Stdio.Stdio`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Stdio#Stdio
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Stdio.ts#L67
pub fn[E, R : HasStdio] stdio() -> @Effect.Effect[Stdio, E, R] {
  @Effect.service(HasStdio::stdio_cap)
}

///|
/// - **Upstream**: `effect/Stdio.Stdio.args`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Stdio#Stdio
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Stdio.ts#L69
pub fn[E, R] Stdio::args(self : Stdio) -> @Effect.Effect[Array[String], E, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(@ffi.ffi_get(@ffi.js(self), "args"), fn(xs) {
      let fixed : FixedArray[String] = xs.cast()
      @ffi.js(Array::from_fixed_array(fixed))
    }),
  )
}

///|
/// Whether standard input is attached to a terminal (`Stdio.stdinIsTerminal`).
///
/// - **Upstream**: `effect/Stdio.Stdio.stdinIsTerminal`
pub fn[E, R] Stdio::stdin_is_terminal(
  self : Stdio,
) -> @Effect.Effect[Bool, E, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(ffi_stdio_stdin_is_terminal(@ffi.js(self)), fn(v) {
      @ffi.js(@ffi.ffi_to_bool(v))
    }),
  )
}

///|
/// Whether standard output is attached to a terminal (`Stdio.stdoutIsTerminal`).
///
/// - **Upstream**: `effect/Stdio.Stdio.stdoutIsTerminal`
pub fn[E, R] Stdio::stdout_is_terminal(
  self : Stdio,
) -> @Effect.Effect[Bool, E, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(ffi_stdio_stdout_is_terminal(@ffi.js(self)), fn(v) {
      @ffi.js(@ffi.ffi_to_bool(v))
    }),
  )
}

///|
/// Whether standard error is attached to a terminal (`Stdio.stderrIsTerminal`).
///
/// - **Upstream**: `effect/Stdio.Stdio.stderrIsTerminal`
pub fn[E, R] Stdio::stderr_is_terminal(
  self : Stdio,
) -> @Effect.Effect[Bool, E, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(ffi_stdio_stderr_is_terminal(@ffi.js(self)), fn(v) {
      @ffi.js(@ffi.ffi_to_bool(v))
    }),
  )
}

///|
/// Write `text` to standard output through `Stdio.stdout()`.
///
/// - **Upstream**: `effect/Stdio.Stdio.stdout`
pub fn[R] Stdio::write_stdout(
  self : Stdio,
  text : String,
) -> @Effect.Effect[Unit, @FileSystem.PlatformError, R] {
  @Effect.Effect::decode_error_raw(
    @Effect.unsafe_from_js(
      @ffi.ffi_map(
        ffi_stream_run(
          ffi_stream_make_str(text),
          ffi_stdio_stdout_sink(@ffi.js(self)),
        ),
        fn(_) { @ffi.js(()) },
      ),
    ),
    @FileSystem.PlatformError::from_raw,
  )
}

///|
/// Write `text` to standard error through `Stdio.stderr()`.
///
/// - **Upstream**: `effect/Stdio.Stdio.stderr`
pub fn[R] Stdio::write_stderr(
  self : Stdio,
  text : String,
) -> @Effect.Effect[Unit, @FileSystem.PlatformError, R] {
  @Effect.Effect::decode_error_raw(
    @Effect.unsafe_from_js(
      @ffi.ffi_map(
        ffi_stream_run(
          ffi_stream_make_str(text),
          ffi_stdio_stderr_sink(@ffi.js(self)),
        ),
        fn(_) { @ffi.js(()) },
      ),
    ),
    @FileSystem.PlatformError::from_raw,
  )
}

///|
/// Deterministic test `Stdio` layer (`Stdio.layerTest`) with optional
/// stdout/stderr capture callbacks and terminal-detection flags.
///
/// - **Upstream**: `effect/Stdio.layerTest`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Stdio#layerTest
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Stdio.ts#L166
pub fn[E, RIn] Stdio::test_layer(
  args~ : ArrayView[String] = [],
  on_stdout? : (String) -> Unit,
  on_stderr? : (String) -> Unit,
  stdin_is_terminal~ : Bool = false,
  stdout_is_terminal~ : Bool = false,
  stderr_is_terminal~ : Bool = false,
) -> @Effect.Layer[@Effect.Provided[Stdio], E, RIn] {
  let (has_out, out_cb) = match on_stdout {
    Some(f) => (true, f)
    None => (false, fn(_) { () })
  }
  let (has_err, err_cb) = match on_stderr {
    Some(f) => (true, f)
    None => (false, fn(_) { () })
  }
  @Effect.unsafe_layer_from_js(
    ffi_stdio_layer_test(
      ffi_stdio_test_opts(
        FixedArray::makei(args.length(), fn(i) { args[i] }),
        stdin_is_terminal,
        stdout_is_terminal,
        stderr_is_terminal,
        has_out,
        out_cb,
        has_err,
        err_cb,
        @ffi.ffi_succeed,
        @ffi.ffi_sync,
        ffi_sink_foreach,
      ),
    ),
  )
}

///|
#external
pub type Terminal

///|
pub impl @Effect.ServiceTag for Terminal with fn service_id() {
  "~effect/Terminal"
}

///|
pub extend Terminal with @Effect.ServiceTag::{service_id}

///|
pub(open) trait HasTerminal {
  fn terminal_cap(Self) -> @Effect.Provided[Terminal]
}

///|
pub impl HasTerminal for @Effect.Provided[Terminal] with fn terminal_cap(self) {
  self
}

///|
/// - **Upstream**: `effect/Terminal.Terminal`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Terminal#Terminal
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Terminal.ts#L33
pub fn[E, R : HasTerminal] terminal() -> @Effect.Effect[Terminal, E, R] {
  @Effect.service(HasTerminal::terminal_cap)
}

///|
/// Error raised by `Terminal::read_line` when the user cancels input (Ctrl+C / EOF).
#derive(Eq, Debug)
pub(all) suberror QuitError {
  QuitError(message~ : String)
}

///|
pub extend QuitError with Eq::{equal, not_equal}

///|
pub extend QuitError with Debug::{to_repr}

///|
pub impl Show for QuitError with fn output(self, logger) {
  let QuitError(message~) = self
  logger.write_string(message)
}

///|
pub extend QuitError with Show::{to_string, output}

///|
/// - **Extension**: MoonBit `suberror` / standard trait accessor helper.
pub fn QuitError::message(self : QuitError) -> String {
  let QuitError(message~) = self
  message
}

///|
let sample_quit_error : QuitError = QuitError(message="")

///|
/// Decode a raw upstream `Terminal.QuitError` into MoonBit `QuitError`.
///
/// - **Extension**: MoonBit `suberror` raw error decoder in `opraying/effect/Providers`.
pub fn QuitError::from_raw(raw : @Effect.RawError) -> QuitError {
  let e = @ffi.js(raw)
  if @ffi.ffi_same_proto(e, @ffi.js(sample_quit_error)) {
    e.cast()
  } else {
    QuitError(message=@ffi.ffi_error_message(e))
  }
}

///|
/// Terminal dimensions in character cells (`effect/Terminal.Size`).
#derive(Eq, Debug)
pub(all) struct TerminalSize {
  columns : Int32
  rows : Int32
}

///|
pub extend TerminalSize with Eq::{equal, not_equal}

///|
pub extend TerminalSize with Debug::{to_repr}

///|
/// Write `text` to the terminal's standard output (`Terminal.display`).
///
/// - **Upstream**: `effect/Terminal.Terminal.display`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Terminal#Terminal
pub fn[R] Terminal::display(
  self : Terminal,
  text : String,
) -> @Effect.Effect[Unit, @FileSystem.PlatformError, R] {
  @Effect.Effect::decode_error_raw(
    @Effect.unsafe_from_js(
      @ffi.ffi_map(ffi_terminal_display(@ffi.js(self), text), fn(_) {
        @ffi.js(())
      }),
    ),
    @FileSystem.PlatformError::from_raw,
  )
}

///|
/// Read a single line from the terminal (`Terminal.readLine`), failing with `QuitError` on EOF/cancel.
///
/// - **Upstream**: `effect/Terminal.Terminal.readLine`
pub fn[R] Terminal::read_line(
  self : Terminal,
) -> @Effect.Effect[String, QuitError, R] {
  @Effect.Effect::decode_error_raw(
    @Effect.unsafe_from_js(ffi_terminal_read_line(@ffi.js(self))),
    QuitError::from_raw,
  )
}

///|
/// Read the current terminal dimensions from `Terminal.size` (acquiring and releasing
/// the underlying size subscription scope automatically).
///
/// - **Upstream**: `effect/Terminal.Terminal.size`
pub fn[E, R] Terminal::size(
  self : Terminal,
) -> @Effect.Effect[TerminalSize, E, R] {
  let raw = ffi_effect_scoped(
    @ffi.ffi_flat_map(ffi_terminal_size_effect(@ffi.js(self)), fn(q) {
      ffi_queue_take(q)
    }),
  )
  @Effect.unsafe_from_js(
    @ffi.ffi_map(raw, fn(sz) {
      let out : TerminalSize = {
        columns: @ffi.ffi_to_int32(@ffi.ffi_get(sz, "columns")),
        rows: @ffi.ffi_to_int32(@ffi.ffi_get(sz, "rows")),
      }
      @ffi.js(out)
    }),
  )
}

///|
/// Read the current terminal column count (`Terminal.columns`).
///
/// - **Upstream**: `effect/Terminal.Terminal.columns`
pub fn[E, R] Terminal::columns(self : Terminal) -> @Effect.Effect[Int32, E, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(ffi_terminal_columns(@ffi.js(self)), fn(v) {
      let n : Double = v.cast()
      @ffi.js(n.to_int())
    }),
  )
}

///|
/// Read the current terminal row count (`Terminal.rows`).
///
/// - **Upstream**: `effect/Terminal.Terminal.rows`
pub fn[E, R] Terminal::rows(self : Terminal) -> @Effect.Effect[Int32, E, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(ffi_terminal_rows(@ffi.js(self)), fn(v) {
      let n : Double = v.cast()
      @ffi.js(n.to_int())
    }),
  )
}

///|
/// Deterministic in-memory `Terminal` layer with scripted input lines and an output sink.
///
/// - **Extension**: MoonBit idiomatic test layer helper in `opraying/effect/Providers`.
pub fn[E, RIn] Terminal::make_layer_with(
  display~ : (String) -> Unit,
  lines~ : ArrayView[String] = [],
  columns~ : Int32 = 80,
  rows~ : Int32 = 24,
) -> @Effect.Layer[@Effect.Provided[Terminal], E, RIn] {
  let lines_arr = FixedArray::makei(lines.length(), fn(i) { lines[i] })
  @Effect.Layer::effect(
    @Effect.sync(fn() {
      let term : Terminal = ffi_terminal_make_mock(
        display,
        lines_arr,
        columns,
        rows,
        @ffi.ffi_succeed,
        @ffi.ffi_sync,
        @ffi.ffi_suspend,
        @ffi.ffi_fail,
        @ffi.ffi_flat_map,
        @ffi.ffi_map,
        fn(n) { ffi_queue_bounded(@ffi.ffi_to_int32(n)) },
        ffi_queue_offer,
      ).cast()
      term
    }),
  )
}

///|
/// Deterministic in-memory `Terminal` layer capturing displayed text (ideal for CLI tests).
///
/// - **Extension**: MoonBit idiomatic test layer helper in `opraying/effect/Providers`.
pub fn[E, RIn] Terminal::make_layer(
  display~ : (String) -> Unit,
  columns~ : Int32 = 80,
  rows~ : Int32 = 24,
) -> @Effect.Layer[@Effect.Provided[Terminal], E, RIn] {
  Terminal::make_layer_with(display~, lines=[], columns~, rows~)
}

///|
/// Deterministic in-memory `Terminal` layer seeded with scripted input `lines`
/// and a discarding output sink.
///
/// - **Extension**: MoonBit idiomatic test layer helper in `opraying/effect/Providers`.
pub fn[E, RIn] Terminal::make_layer_in(
  lines~ : ArrayView[String],
  columns~ : Int32 = 80,
  rows~ : Int32 = 24,
) -> @Effect.Layer[@Effect.Provided[Terminal], E, RIn] {
  Terminal::make_layer_with(display=fn(_) { () }, lines~, columns~, rows~)
}

///|
/// Capability bundle matching `NodeServices` and `BunServices`:
/// `FileSystem | Path | ChildProcessSpawner | Stdio | Terminal`.
pub(all) struct PlatformServices {
  fs : @Effect.Provided[@FileSystem.FileSystem]
  path : @Effect.Provided[@Path.Path]
  spawner : @Effect.Provided[@Process.ChildProcessSpawner]
  stdio : @Effect.Provided[Stdio]
  terminal : @Effect.Provided[Terminal]
}

///|
pub impl @FileSystem.HasFileSystem for PlatformServices with fn file_system_cap(
  self,
) {
  self.fs
}

///|
pub extend PlatformServices with @FileSystem.HasFileSystem::{file_system_cap}

///|
pub impl @Path.HasPath for PlatformServices with fn path_cap(self) {
  self.path
}

///|
pub extend PlatformServices with @Path.HasPath::{path_cap}

///|
pub impl @Process.HasChildProcessSpawner for PlatformServices with fn child_process_spawner_cap(
  self,
) {
  self.spawner
}

///|
pub extend PlatformServices with @Process.HasChildProcessSpawner::{
  child_process_spawner_cap,
}

///|
pub impl HasStdio for PlatformServices with fn stdio_cap(self) {
  self.stdio
}

///|
pub extend PlatformServices with HasStdio::{stdio_cap}

///|
pub impl HasTerminal for PlatformServices with fn terminal_cap(self) {
  self.terminal
}

///|
pub extend PlatformServices with HasTerminal::{terminal_cap}

///|
pub impl[R : HasStdio] HasStdio for @Effect.WithScope[R] with fn stdio_cap(self) {
  self.inner.stdio_cap()
}

///|
pub impl[R : HasTerminal] HasTerminal for @Effect.WithScope[R] with fn terminal_cap(
  self,
) {
  self.inner.terminal_cap()
}

///|
/// Portable `FileSystem` + `Path` capability bundle usable across Node, Bun,
/// and in-memory test suites without custom per-module Env structs.
///
/// - **Extension**: MoonBit idiomatic capability bundle in `opraying/effect/Providers`.
pub(all) struct FsPathEnv {
  fs : @Effect.Provided[@FileSystem.FileSystem]
  path : @Effect.Provided[@Path.Path]
}

///|
pub impl @FileSystem.HasFileSystem for FsPathEnv with fn file_system_cap(self) {
  self.fs
}

///|
pub extend FsPathEnv with @FileSystem.HasFileSystem::{file_system_cap}

///|
pub impl @Path.HasPath for FsPathEnv with fn path_cap(self) {
  self.path
}

///|
pub extend FsPathEnv with @Path.HasPath::{path_cap}

///|
/// Pure in-memory `FileSystem` + synchronous POSIX `Path` layer for zero-disk tests.
///
/// - **Extension**: MoonBit idiomatic test layer helper in `opraying/effect/Providers`.
pub fn[E, RIn] fs_path_memory_layer(
  files~ : Map[String, String] = {},
  bytes~ : Map[String, Bytes] = {},
) -> @Effect.Layer[FsPathEnv, E, RIn] {
  @FileSystem.layer(@FileSystem.memory(files~, bytes~)).merge2(
    @Path.posix_layer(),
    fn(fs, path) { FsPathEnv::{ fs, path, } },
  )
}

///|
/// Wrap an existing `FileSystem` handle with synchronous POSIX `Path` into an `FsPathEnv` layer.
///
/// - **Extension**: MoonBit idiomatic layer helper in `opraying/effect/Providers`.
pub fn[E, RIn] fs_path_layer_with(
  fs : @FileSystem.FileSystem,
) -> @Effect.Layer[FsPathEnv, E, RIn] {
  @FileSystem.layer(fs).merge2(@Path.posix_layer(), fn(fs, path) {
    FsPathEnv::{ fs, path, }
  })
}

///|
/// Return the optional label attached to this `Redacted` secret (`Redacted.label`).
///
/// - **Extension**: Optional label accessor for `Redacted[T]` (`Redacted.label`) in `opraying/effect/Providers`.
pub fn[T] Redacted::label(self : Redacted[T]) -> String? {
  let raw = ffi_redacted_label(@ffi.js(self))
  if @ffi.ffi_is_undefined(raw) {
    None
  } else {
    Some(raw.cast())
  }
}

///|
/// Collect all available byte chunks from standard input (`Stdio.stdin`).
///
/// - **Upstream**: `effect/Stdio.Stdio.stdin`
pub fn[R] Stdio::read_stdin_bytes(
  self : Stdio,
) -> @Effect.Effect[Array[Bytes], @FileSystem.PlatformError, R] {
  @Effect.Effect::decode_error_raw(
    @Effect.unsafe_from_js(
      @ffi.ffi_map(
        @ffi.ffi_stream_run_collect(ffi_stdio_stdin(@ffi.js(self))),
        fn(raw) {
          let arr : FixedArray[Bytes] = raw.cast()
          @ffi.js(Array::from_fixed_array(arr))
        },
      ),
    ),
    @FileSystem.PlatformError::from_raw,
  )
}

///|
/// Terminal key press metadata (`effect/Terminal.Key`).
#derive(Eq, Debug)
pub(all) struct TerminalKey {
  name : String
  ctrl : Bool
  meta : Bool
  shift : Bool
}

///|
pub extend TerminalKey with Eq::{equal, not_equal}

///|
pub extend TerminalKey with Debug::{to_repr}

///|
/// Terminal user input event (`effect/Terminal.UserInput`).
#derive(Eq, Debug)
pub(all) struct UserInput {
  input : String?
  key : TerminalKey
}

///|
pub extend UserInput with Eq::{equal, not_equal}

///|
pub extend UserInput with Debug::{to_repr}

///|
/// Read a single `UserInput` event from `Terminal.readInput` (acquiring and releasing
/// the underlying input subscription scope automatically), failing with `QuitError` on EOF.
///
/// - **Upstream**: `effect/Terminal.Terminal.readInput`
pub fn[R] Terminal::read_input(
  self : Terminal,
) -> @Effect.Effect[UserInput, QuitError, R] {
  let raw = ffi_effect_scoped(
    @ffi.ffi_flat_map(ffi_terminal_read_input_effect(@ffi.js(self)), fn(q) {
      ffi_queue_take(q)
    }),
  )
  @Effect.Effect::decode_error_raw(
    @Effect.unsafe_from_js(
      @ffi.ffi_map(raw, fn(ev) {
        let key : TerminalKey = {
          name: ffi_user_input_key_name(ev),
          ctrl: ffi_user_input_key_ctrl(ev),
          meta: ffi_user_input_key_meta(ev),
          shift: ffi_user_input_key_shift(ev),
        }
        let out : UserInput = { input: ffi_user_input_text(ev), key, }
        @ffi.js(out)
      }),
    ),
    QuitError::from_raw,
  )
}
