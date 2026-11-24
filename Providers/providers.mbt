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
/// Deterministic test `Stdio` layer (`Stdio.layerTest`).
///
/// - **Upstream**: `effect/Stdio.layerTest`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Stdio#layerTest
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Stdio.ts#L166
pub fn[E, RIn] Stdio::test_layer(
  args~ : Array[String] = [],
) -> @Effect.Layer[@Effect.Provided[Stdio], E, RIn] {
  @Effect.unsafe_layer_from_js(
    ffi_stdio_layer_test(
      ffi_stdio_test_opts(FixedArray::from_array(args), @ffi.ffi_succeed),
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
fn decode_terminal_error(error : @ffi.Js) -> @ffi.Js {
  @ffi.js(
    @FileSystem.PlatformError(
      reason=@FileSystem.Reason::Unknown,
      operation="Terminal.display",
      path=None,
      message=ffi_term_err_msg(error),
    ),
  )
}

///|
/// Write `text` to the terminal's standard output (`Terminal.display`).
///
/// - **Upstream**: `effect/Terminal.Terminal.display`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Terminal#Terminal
pub fn[R] Terminal::display(
  self : Terminal,
  text : String,
) -> @Effect.Effect[Unit, @FileSystem.PlatformError, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(
      @ffi.ffi_map_error(
        ffi_terminal_display(@ffi.js(self), text),
        decode_terminal_error,
      ),
      fn(_) { @ffi.js(()) },
    ),
  )
}

///|
/// Read the current terminal column count (`Terminal.columns`).
///
/// - **Upstream**: `effect/Terminal.Terminal.columns`
pub fn[E, R] Terminal::columns(
  self : Terminal,
) -> @Effect.Effect[Int32, E, R] {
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
/// Deterministic in-memory `Terminal` layer capturing displayed text (ideal for CLI tests).
///
/// - **Extension**: MoonBit idiomatic test layer helper in `opraying/effect/Providers`.
pub fn[E, RIn] Terminal::make_layer(
  display~ : (String) -> Unit,
  columns? : Int32 = 80,
  rows? : Int32 = 24,
) -> @Effect.Layer[@Effect.Provided[Terminal], E, RIn] {
  let term : Terminal = ffi_terminal_make_mock(
    display,
    columns,
    rows,
    @ffi.ffi_succeed,
    @ffi.ffi_sync,
  ).cast()
  @Effect.Layer::succeed(term)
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
    fn(fs, path) { FsPathEnv::{ fs, path } },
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
    FsPathEnv::{ fs, path }
  })
}
