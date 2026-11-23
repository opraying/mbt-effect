///|
/// Workspace manifest decoded from `holt.toml`, exercising tuple `(Int32, Int32)`
/// and `Map[String, String]` schema derivation.
/// @schema
struct WorkspaceManifest {
  name : String
  /// @schema.key "gridDims"
  dims : (Int32, Int32)
  labels : Map[String, String]
}

///|
/// A local-first agent task persisted in SQL and FileSystem-backed KeyValueStore.
/// @schema
struct TaskItem {
  id : Int32
  title : String
  span : (Int32, Int32)
  meta : Map[String, String]
  done : Bool
}

///|
/// Tagged union of domain events streamed as NDJSON to `/holt/events.ndjson`.
/// @schema
enum WorkspaceEvent {
  Booted(workspace~ : String, panes~ : (Int32, Int32))
  TaskIndexed(task~ : TaskItem)
  ToolInvoked(tool~ : String, hits~ : Int32)
  Checkpoint(cursor~ : String)
}

///|
/// User preferences persisted reactively through `@Persistence.kvs_atom`.
/// @schema
struct WorkspacePrefs {
  /// @schema.key "activeModel"
  active_model : String
  /// @schema.key "maxTokens"
  max_tokens : Int32
}

///|
/// Parameters of the `search_tasks` tool exposed to both `@Ai.LanguageModel` and `@Mcp`.
/// @schema
struct SearchQuery {
  query : String
  limit : Int32
}

///|
/// SQL projection row decoded by `@Sql.find_all` and encoded by `@Sql.execute_schema`.
/// @schema
struct TaskRow {
  id : Int32
  title : String
  done : Bool
}

///|
/// Structural key for `@Atom.family`: equal MoonBit struct values share one Atom.
#derive(Eq, Hash)
struct PaneKey {
  workspace : String
  pane : Int32
}

///|
/// Transient connector fault retried by `@Schedule.retry` or tripped by `CircuitBreaker`.
suberror ConnectorFault {
  TransientBusy
  UpstreamDown(String)
}

///|
fn WorkspaceEvent::summary(self : WorkspaceEvent) -> String {
  match self {
    Booted(workspace~, panes~) => "Booted(\{workspace},\{panes.0}x\{panes.1})"
    TaskIndexed(task~) =>
      "TaskIndexed(#\{task.id}:\{task.title}@\{task.span.0}-\{task.span.1})"
    ToolInvoked(tool~, hits~) => "ToolInvoked(\{tool},hits=\{hits})"
    Checkpoint(cursor~) => "Checkpoint(\{cursor})"
  }
}

///|
/// Deterministic host frame queue driving `@Atom.Registry`.
struct Frames {
  tasks : Array[() -> Unit]
}

///|
fn Frames::flush(self : Frames) -> Unit {
  while self.tasks.length() > 0 {
    let batch = self.tasks.copy()
    self.tasks.clear()
    for task in batch {
      task()
    }
  }
}
