// ---- Redacted -------------------------------------------------------------------

///|
/// A secret value hidden from accidental stringification/logging (`effect/Redacted`).
#external
pub type Redacted[T]

///|
pub fn[T] Redacted::make(value : T) -> Redacted[T] {
  ffi_redacted_make(@ffi.js(value)).cast()
}

///|
pub fn[T] Redacted::value(self : Redacted[T]) -> T {
  ffi_redacted_value(@ffi.js(self)).cast()
}

///|
/// Return `"…"` or `"…" + last 4 code units` for UI display without leaking the full key.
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
pub fn[E, R : HasStdio] stdio() -> @Effect.Effect[Stdio, E, R] {
  @Effect.service(HasStdio::stdio_cap)
}

///|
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
pub fn[E, R : HasTerminal] terminal() -> @Effect.Effect[Terminal, E, R] {
  @Effect.service(HasTerminal::terminal_cap)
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

// ---- @effect/platform-node & @effect/platform-bun -------------------------------

///|
/// `@effect/platform-node/NodeServices.layer`.
pub fn[E, RIn] node_services_layer() -> @Effect.Layer[PlatformServices, E, RIn] {
  @Effect.Layer::unsafe_from_promise(ffi_import_node_services)
}

///|
/// `@effect/platform-node/NodeFileSystem.layer`.
pub fn[E, RIn] node_file_system_layer() -> @Effect.Layer[
  @Effect.Provided[@FileSystem.FileSystem],
  E,
  RIn,
] {
  @Effect.Layer::unsafe_from_promise(ffi_import_node_fs)
}

///|
/// `@effect/platform-node/NodePath.layer`.
pub fn[E, RIn] node_path_layer() -> @Effect.Layer[
  @Effect.Provided[@Path.Path],
  E,
  RIn,
] {
  @Effect.Layer::unsafe_from_promise(ffi_import_node_path)
}

///|
/// `@effect/platform-node/NodeChildProcessSpawner.layer`.
pub fn[E, RIn] node_spawner_layer() -> @Effect.Layer[
  @Effect.Provided[@Process.ChildProcessSpawner],
  E,
  RIn,
] {
  @Effect.Layer::unsafe_from_promise(ffi_import_node_spawner)
}

///|
/// `@effect/platform-node/NodeHttpClient.layerFetch`.
pub fn[E, RIn] node_http_client_layer() -> @Effect.Layer[
  @Effect.Provided[@Http.HttpClient],
  E,
  RIn,
] {
  @Effect.Layer::unsafe_from_promise(ffi_import_node_http)
}

///|
/// `@effect/platform-bun/BunServices.layer`.
pub fn[E, RIn] bun_services_layer() -> @Effect.Layer[PlatformServices, E, RIn] {
  @Effect.Layer::unsafe_from_promise(ffi_import_bun_services)
}

///|
/// `@effect/platform-bun/BunFileSystem.layer`.
pub fn[E, RIn] bun_file_system_layer() -> @Effect.Layer[
  @Effect.Provided[@FileSystem.FileSystem],
  E,
  RIn,
] {
  @Effect.Layer::unsafe_from_promise(ffi_import_bun_fs)
}

///|
/// `@effect/platform-bun/BunHttpClient.layer`.
pub fn[E, RIn] bun_http_client_layer() -> @Effect.Layer[
  @Effect.Provided[@Http.HttpClient],
  E,
  RIn,
] {
  @Effect.Layer::unsafe_from_promise(ffi_import_bun_http)
}

// ---- @effect/sql-sqlite-* -------------------------------------------------------

///|
/// `@effect/sql-sqlite-bun/SqliteClient.layer`.
pub fn[RIn] sqlite_bun_layer(
  filename : String,
  create~ : Bool = true,
  read_only~ : Bool = false,
) -> @Effect.Layer[@Effect.Provided[@Sql.SqlClient], @Sql.SqlError, RIn] {
  @Effect.Layer::unsafe_from_promise(
    ffi_import_sqlite_bun(filename, create, read_only),
  )
}

///|
/// `@effect/sql-sqlite-node/SqliteClient.layer`.
pub fn[RIn] sqlite_node_layer(
  filename : String,
  read_only~ : Bool = false,
) -> @Effect.Layer[@Effect.Provided[@Sql.SqlClient], @Sql.SqlError, RIn] {
  @Effect.Layer::unsafe_from_promise(
    ffi_import_sqlite_node(filename, read_only),
  )
}

// ---- @effect/ai-* Model Providers -----------------------------------------------

///|
fn[T] opt_redacted_js(v : Redacted[T]?) -> @ffi.Js {
  match v {
    Some(r) => @ffi.js(r)
    None => @ffi.ffi_undefined()
  }
}

///|
/// `@effect/ai-openai` `LanguageModel` layer backed by `@Http.HttpClient` in `RIn`.
pub fn[E, RIn : @Http.HasHttpClient] openai_layer(
  model~ : String,
  api_key? : Redacted[String],
  api_url? : String,
  organization_id? : Redacted[String],
) -> @Effect.Layer[@Effect.Provided[@Ai.LanguageModel], E, RIn] {
  let _h : (RIn) -> @Effect.Provided[@Http.HttpClient] = @Http.HasHttpClient::http_client_cap
  @Effect.Layer::unsafe_from_promise(
    ffi_import_openai(
      @ffi.ffi_layer_provide,
      model,
      opt_redacted_js(api_key),
      api_url,
      opt_redacted_js(organization_id),
    ),
  )
}

///|
/// `@effect/ai-openai-compat` `LanguageModel` layer backed by `@Http.HttpClient` in `RIn`.
pub fn[E, RIn : @Http.HasHttpClient] openai_compat_layer(
  model~ : String,
  api_url~ : String,
  api_key? : Redacted[String],
) -> @Effect.Layer[@Effect.Provided[@Ai.LanguageModel], E, RIn] {
  let _h : (RIn) -> @Effect.Provided[@Http.HttpClient] = @Http.HasHttpClient::http_client_cap
  @Effect.Layer::unsafe_from_promise(
    ffi_import_openai_compat(
      @ffi.ffi_layer_provide,
      model,
      api_url,
      opt_redacted_js(api_key),
    ),
  )
}

///|
/// `@effect/ai-anthropic` `LanguageModel` layer backed by `@Http.HttpClient` in `RIn`.
pub fn[E, RIn : @Http.HasHttpClient] anthropic_layer(
  model~ : String,
  api_key? : Redacted[String],
  api_url? : String,
) -> @Effect.Layer[@Effect.Provided[@Ai.LanguageModel], E, RIn] {
  let _h : (RIn) -> @Effect.Provided[@Http.HttpClient] = @Http.HasHttpClient::http_client_cap
  @Effect.Layer::unsafe_from_promise(
    ffi_import_anthropic(
      @ffi.ffi_layer_provide,
      model,
      opt_redacted_js(api_key),
      api_url,
    ),
  )
}

// ---- Observability OTLP JSON Layer ----------------------------------------------

///|
/// Combined OTLP HTTP/JSON telemetry exporter layer for logs, metrics, and traces
/// (`effect/observability/Otlp.layerJson`), requiring `@Http.HasHttpClient` in `RIn`.
pub fn[E, RIn : @Http.HasHttpClient] otlp_json_layer(
  base_url~ : String,
  service_name? : String,
  service_version? : String,
  headers? : Map[String, String],
) -> @Effect.Layer[@Effect.NoEnv, E, RIn] {
  let _h : (RIn) -> @Effect.Provided[@Http.HttpClient] = @Http.HasHttpClient::http_client_cap
  let pairs : Array[@ffi.Js] = []
  let has_headers = match headers {
    Some(m) => {
      for k, v in m {
        pairs.push(@ffi.ffi_pair(@ffi.js(k), @ffi.js(v)))
      }
      true
    }
    None => false
  }
  @Effect.unsafe_layer_from_js(
    ffi_otlp_layer_json(
      ffi_otlp_opts(
        base_url,
        service_name,
        service_version,
        FixedArray::from_array(pairs),
        has_headers,
      ),
    ),
  )
}
