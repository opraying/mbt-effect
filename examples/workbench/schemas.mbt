// Schemas for this example, written with the Schema combinators.

///|
/// The schema of `WorkspaceManifest` (model.mbt): a record with the keys `name`, `gridDims`, `labels`.
fn workspace_manifest_schema() -> @Schema.Schema[
  WorkspaceManifest,
  @Schema.Wire,
] {
  @Schema.struct3(
    fn(a0, a1, a2) { WorkspaceManifest::{ name: a0, dims: a1, labels: a2, } },
    @Schema.field("name", @Schema.string(), fn(v : WorkspaceManifest) { v.name }),
    @Schema.field("gridDims", @Schema.tuple2(@Schema.int(), @Schema.int()), fn(
      v : WorkspaceManifest,
    ) {
      v.dims
    }),
    @Schema.field("labels", @Schema.record_map(@Schema.string()), fn(
      v : WorkspaceManifest,
    ) {
      v.labels
    }),
  )
}

///|
/// The schema of `TaskItem` (model.mbt): a record with the keys `id`, `title`, `span`, `meta`, `done`.
fn task_item_schema() -> @Schema.Schema[TaskItem, @Schema.Wire] {
  @Schema.struct5(
    fn(a0, a1, a2, a3, a4) {
      TaskItem::{ id: a0, title: a1, span: a2, meta: a3, done: a4, }
    },
    @Schema.field("id", @Schema.int(), fn(v : TaskItem) { v.id }),
    @Schema.field("title", @Schema.string(), fn(v : TaskItem) { v.title }),
    @Schema.field("span", @Schema.tuple2(@Schema.int(), @Schema.int()), fn(
      v : TaskItem,
    ) {
      v.span
    }),
    @Schema.field("meta", @Schema.record_map(@Schema.string()), fn(
      v : TaskItem,
    ) {
      v.meta
    }),
    @Schema.field("done", @Schema.bool(), fn(v : TaskItem) { v.done }),
  )
}

///|
/// The schema of `WorkspaceEvent` (model.mbt): a tagged union with the tags `Booted`, `TaskIndexed`, `ToolInvoked`, `Checkpoint`.
fn workspace_event_schema() -> @Schema.Schema[WorkspaceEvent, @Schema.Wire] {
  @Schema.tagged_union([
    @Schema.variant2(
      "Booted",
      fn(a0, a1) { WorkspaceEvent::Booted(workspace=a0, panes=a1) },
      fn(v : WorkspaceEvent) {
        match v {
          WorkspaceEvent::Booted(workspace~, panes~) => Some((workspace, panes))
          _ => None
        }
      },
      @Schema.slot("workspace", @Schema.string()),
      @Schema.slot("panes", @Schema.tuple2(@Schema.int(), @Schema.int())),
    ),
    @Schema.variant1(
      "TaskIndexed",
      fn(a0) { WorkspaceEvent::TaskIndexed(task=a0) },
      fn(v : WorkspaceEvent) {
        match v {
          WorkspaceEvent::TaskIndexed(task~) => Some(task)
          _ => None
        }
      },
      @Schema.slot("task", task_item_schema()),
    ),
    @Schema.variant2(
      "ToolInvoked",
      fn(a0, a1) { WorkspaceEvent::ToolInvoked(tool=a0, hits=a1) },
      fn(v : WorkspaceEvent) {
        match v {
          WorkspaceEvent::ToolInvoked(tool~, hits~) => Some((tool, hits))
          _ => None
        }
      },
      @Schema.slot("tool", @Schema.string()),
      @Schema.slot("hits", @Schema.int()),
    ),
    @Schema.variant1(
      "Checkpoint",
      fn(a0) { WorkspaceEvent::Checkpoint(cursor=a0) },
      fn(v : WorkspaceEvent) {
        match v {
          WorkspaceEvent::Checkpoint(cursor~) => Some(cursor)
          _ => None
        }
      },
      @Schema.slot("cursor", @Schema.string()),
    ),
  ])
}

///|
/// The schema of `WorkspacePrefs` (model.mbt): a record with the keys `activeModel`, `maxTokens`.
fn workspace_prefs_schema() -> @Schema.Schema[WorkspacePrefs, @Schema.Wire] {
  @Schema.struct2(
    fn(a0, a1) { WorkspacePrefs::{ active_model: a0, max_tokens: a1, } },
    @Schema.field("activeModel", @Schema.string(), fn(v : WorkspacePrefs) {
      v.active_model
    }),
    @Schema.field("maxTokens", @Schema.int(), fn(v : WorkspacePrefs) {
      v.max_tokens
    }),
  )
}

///|
/// The schema of `SearchQuery` (model.mbt): a record with the keys `query`, `limit`.
fn search_query_schema() -> @Schema.Schema[SearchQuery, @Schema.Wire] {
  @Schema.struct2(
    fn(a0, a1) { SearchQuery::{ query: a0, limit: a1, } },
    @Schema.field("query", @Schema.string(), fn(v : SearchQuery) { v.query }),
    @Schema.field("limit", @Schema.int(), fn(v : SearchQuery) { v.limit }),
  )
}

///|
/// The schema of `TaskRow` (model.mbt): a record with the keys `id`, `title`, `done`.
fn task_row_schema() -> @Schema.Schema[TaskRow, @Schema.Wire] {
  @Schema.struct3(
    fn(a0, a1, a2) { TaskRow::{ id: a0, title: a1, done: a2, } },
    @Schema.field("id", @Schema.int(), fn(v : TaskRow) { v.id }),
    @Schema.field("title", @Schema.string(), fn(v : TaskRow) { v.title }),
    @Schema.field("done", @Schema.bool(), fn(v : TaskRow) { v.done }),
  )
}
