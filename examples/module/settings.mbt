///|
/// @schema
pub(all) struct Editor {
  /// @schema.key "tabWidth"
  tab_width : Int32
  wrap : Bool
}

///|
/// The settings file. Its schema (keys, types, JSON Schema) is derived from
/// this declaration by scripts/gen-schema.mjs.
/// @schema
pub(all) struct Settings {
  theme : String
  /// @schema.key "fontSize"
  font_size : Int32
  recent : FixedArray[String]
  editor : Editor
}

///|
/// Internal payload of the durable backup workflow.
/// @schema
priv struct BackupRequest {
  /// @schema.key "backupId"
  backup_id : String
  theme : String
  /// @schema.key "fontSize"
  font_size : Int32
}

///|
/// What TypeScript sees as `{ _tag: "Invalid", message } | { _tag: "Unreadable", path, reason }`.
pub(all) suberror SettingsError {
  Invalid(message~ : String)
  Unreadable(path~ : String, reason~ : String)
}

///|
impl @Interop.TaggedError for SettingsError with fn error_tag(self) {
  match self {
    Invalid(message=_) => @Interop.ErrorTag::new("Invalid", fields=["message"])
    Unreadable(path=_, reason=_) =>
      @Interop.ErrorTag::new("Unreadable", fields=["path", "reason"])
  }
}

///|
/// The environment of the effects that touch files: the FileSystem service
/// of Effect, provided by the application (in TypeScript or in MoonBit).
#warnings("-struct_never_constructed")
pub struct Files {
  fs : @Effect.Provided[@FileSystem.FileSystem]
}

///|
impl @FileSystem.HasFileSystem for Files with fn file_system_cap(self) {
  self.fs
}

///|
/// Multi-service workspace environment combining FileSystem, HttpClient,
/// SqlClient, and LanguageModel across the MoonBit <-> TypeScript boundary.
#warnings("-struct_never_constructed")
pub struct WorkspaceServices {
  fs : @Effect.Provided[@FileSystem.FileSystem]
  http : @Effect.Provided[@Http.HttpClient]
  sql : @Effect.Provided[@Sql.SqlClient]
  ai : @Effect.Provided[@Ai.LanguageModel]
}

///|
impl @FileSystem.HasFileSystem for WorkspaceServices with fn file_system_cap(
  self,
) {
  self.fs
}

///|
impl @Http.HasHttpClient for WorkspaceServices with fn http_client_cap(self) {
  self.http
}

///|
impl @Sql.HasSqlClient for WorkspaceServices with fn sql_client_cap(self) {
  self.sql
}

///|
impl @Ai.HasLanguageModel for WorkspaceServices with fn language_model_cap(self) {
  self.ai
}

///|
/// Host environment providing WorkflowEngine for registering durable workflows.
#warnings("-struct_never_constructed")
pub struct WorkflowHost {
  engine : @Effect.Provided[@Workflow.WorkflowEngine]
}

///|
impl @Workflow.HasWorkflowEngine for WorkflowHost with fn workflow_engine_cap(
  self,
) {
  self.engine
}

///|
/// Durable environment combining WorkflowEngine and KeyValueStore.
#warnings("-struct_never_constructed")
pub struct DurableServices {
  engine : @Effect.Provided[@Workflow.WorkflowEngine]
  kvs : @Effect.Provided[@Persistence.KeyValueStore]
}

///|
impl @Workflow.HasWorkflowEngine for DurableServices with fn workflow_engine_cap(
  self,
) {
  self.engine
}

///|
impl @Persistence.HasKeyValueStore for DurableServices with fn key_value_store_cap(
  self,
) {
  self.kvs
}

///|
pub fn default_settings() -> Settings {
  {
    theme: "dark",
    font_size: 14,
    recent: [],
    editor: { tab_width: 2, wrap: true, },
  }
}

///|
/// Most recent first, no duplicates, at most five.
pub fn with_recent(settings : Settings, path : String) -> Settings {
  let recent = [path]
  for p in settings.recent {
    if p != path && recent.length() < 5 {
      recent.push(p)
    }
  }
  { ..settings, recent: FixedArray::from_array(recent), }
}

///|
fn text_schema() -> @Schema.Schema[Settings, String] {
  @Schema.from_json_string(settings_schema())
}

// The logic is written once, polymorphic in the environment; the exports
// below fix the types TypeScript sees.

///|
fn[R] parse_in(text : String) -> @Effect.Effect[Settings, SettingsError, R] {
  text_schema().decode(text).map_error(e => Invalid(message=e.to_string()))
}

///|
fn[R] stringify_in(
  settings : Settings,
) -> @Effect.Effect[String, SettingsError, R] {
  text_schema().encode(settings).map_error(e => Invalid(message=e.to_string()))
}

///|
fn unreadable(path : String, e : @FileSystem.PlatformError) -> SettingsError {
  let PlatformError(reason~, ..) = e
  Unreadable(path~, reason=reason.name())
}

///|
/// A missing file is not an error: the defaults apply.
fn[R : @FileSystem.HasFileSystem] load_in(
  path : String,
) -> @Effect.Effect[Settings, SettingsError, R] {
  @Effect.gen(g => {
    let fs = g.bind(@FileSystem.file_system())
    if !g.bind_map(fs.exists(path), e => unreadable(path, e)) {
      return default_settings()
    }
    let text = g.bind_map(fs.read_file_string(path), e => unreadable(path, e))
    g.bind(parse_in(text))
  })
}

///|
fn[R : @FileSystem.HasFileSystem] save_in(
  path : String,
  settings : Settings,
) -> @Effect.Effect[Unit, SettingsError, R] {
  @Effect.gen(g => {
    let fs = g.bind(@FileSystem.file_system())
    let text = g.bind(stringify_in(settings))
    g.bind_map(fs.write_file_string(path, text), e => unreadable(path, e))
  })
}

///|
pub fn parse(
  text : String,
) -> @Effect.Effect[Settings, @Interop.Tagged[SettingsError], @Effect.NoEnv] {
  parse_in(text) |> @Interop.tagged
}

///|
pub fn stringify(
  settings : Settings,
) -> @Effect.Effect[String, @Interop.Tagged[SettingsError], @Effect.NoEnv] {
  stringify_in(settings) |> @Interop.tagged
}

///|
pub fn load(
  path : String,
) -> @Effect.Effect[Settings, @Interop.Tagged[SettingsError], Files] {
  load_in(path) |> @Interop.tagged
}

///|
pub fn save(
  path : String,
  settings : Settings,
) -> @Effect.Effect[Unit, @Interop.Tagged[SettingsError], Files] {
  save_in(path, settings) |> @Interop.tagged
}

///|
/// The JSON Schema of the settings file (for editors, for a settings UI).
pub fn json_schema() -> String {
  settings_schema().to_json_schema()
}

///|
fn[
  R : @FileSystem.HasFileSystem + @Http.HasHttpClient + @Sql.HasSqlClient + @Ai.HasLanguageModel,
] sync_workspace_in(
  path : String,
  endpoint : String,
) -> @Effect.Effect[String, SettingsError, R] {
  @Effect.gen(g => {
    let settings = g.bind(load_in(path))
    let http = g.bind(@Http.http_client())
    let res = g.bind_map(http.get(endpoint), e => Invalid(message=e.to_string()))
    let remote = g.bind_map(res.text(), e => Invalid(message=e.to_string()))
    let sql = g.bind(@Sql.sql_client())
    let rows = g.bind_map(
      sql.query("SELECT profile FROM workspace_profiles WHERE theme = ?", params=[
        @Sql.Text(settings.theme),
      ]),
      e => Invalid(message=e.to_string()),
    )
    let profile = match rows.get(0) {
      Some(row) => row.string("profile")
      None => "default"
    }
    let reply = g.bind_map(
      @Ai.generate_text(
        @Ai.Prompt::from_text(
          "theme=\{settings.theme};profile=\{profile};remote=\{remote}",
        ),
      ),
      e => Invalid(message=e.to_string()),
    )
    reply.text
  })
}

///|
/// Read settings from disk, fetch remote status over HTTP, look up the SQL
/// profile, and summarize through LanguageModel.
pub fn sync_workspace(
  path : String,
  endpoint : String,
) -> @Effect.Effect[String, @Interop.Tagged[SettingsError], WorkspaceServices] {
  sync_workspace_in(path, endpoint) |> @Interop.tagged
}

///|
let shared_settings_atom : @Atom.Atom[Settings, Settings] = @Atom.state(
  default_settings(),
).keep_alive()

///|
/// Shared writable reactive settings atom (`Atom.Writable<Settings, Settings>`).
pub fn settings_atom() -> @Atom.Atom[Settings, Settings] {
  shared_settings_atom
}

///|
/// Rotate a redacted API key without exposing the underlying secret in logs.
pub fn rotate_api_key(
  api_key : @Providers.Redacted[String],
  suffix : String,
) -> @Providers.Redacted[String] {
  @Providers.Redacted::make(api_key.value() + ":" + suffix)
}

///|
let backup_activity_runs : Ref[Int32] = { val: 0, }

///|
fn backup_workflow() -> @Workflow.Workflow[
  BackupRequest,
  String,
  @Effect.NoError,
] {
  @Workflow.Workflow::infallible(
    "SettingsBackup",
    payload=backup_request_schema(),
    success=@Schema.string(),
    idempotency_key=fn(req) { req.backup_id },
  )
}

///|
/// Layer registering the durable `SettingsBackup` workflow on `WorkflowEngine`.
pub fn backup_workflow_layer() -> @Effect.Layer[
  @Effect.NoEnv,
  @Effect.NoError,
  WorkflowHost,
] {
  backup_workflow().to_layer_in(
    fn(req) {
      @Effect.gen(g => {
        let n = g.bind(
          @Workflow.run_activity_infallible(
            name="snapshot-settings",
            success=@Schema.int(),
            @Effect.sync(fn() {
              backup_activity_runs.val += 1
              backup_activity_runs.val
            }),
          ),
        )
        "backup#\{n}:\{req.backup_id}:\{req.theme}@\{req.font_size}"
      })
    },
    fn(env, _scope) { env },
  )
}

///|
fn[R : @Workflow.HasWorkflowEngine + @Persistence.HasKeyValueStore] run_settings_backup_in(
  backup_id : String,
  settings : Settings,
) -> @Effect.Effect[String, SettingsError, R] {
  @Effect.gen(g => {
    let receipt = g.bind(
      backup_workflow().execute_infallible(BackupRequest::{
        backup_id,
        theme: settings.theme,
        font_size: settings.font_size,
      }),
    )
    let kvs = g.bind(@Persistence.key_value_store())
    g.bind_map(kvs.set("backup:" + backup_id, receipt), e => {
      Invalid(message=e.to_string())
    })
    receipt
  })
}

///|
/// Execute an idempotent settings backup workflow and record its receipt in KeyValueStore.
pub fn run_settings_backup(
  backup_id : String,
  settings : Settings,
) -> @Effect.Effect[String, @Interop.Tagged[SettingsError], DurableServices] {
  run_settings_backup_in(backup_id, settings) |> @Interop.tagged
}
