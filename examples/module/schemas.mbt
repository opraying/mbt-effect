// Schemas for this example, written with the Schema combinators.

///|
/// The schema of `Editor` (settings.mbt): a record with the keys `tabWidth`, `wrap`.
pub fn editor_schema() -> @Schema.Schema[Editor, @Schema.Wire] {
  @Schema.struct2(
    fn(a0, a1) { Editor::{ tab_width: a0, wrap: a1, } },
    @Schema.field("tabWidth", @Schema.int(), fn(v : Editor) { v.tab_width }),
    @Schema.field("wrap", @Schema.bool(), fn(v : Editor) { v.wrap }),
  )
}

///|
/// The schema of `Settings` (settings.mbt): a record with the keys `theme`, `fontSize`, `recent`, `editor`.
pub fn settings_schema() -> @Schema.Schema[Settings, @Schema.Wire] {
  @Schema.struct4(
    fn(a0, a1, a2, a3) {
      Settings::{ theme: a0, font_size: a1, recent: a2, editor: a3, }
    },
    @Schema.field("theme", @Schema.string(), fn(v : Settings) { v.theme }),
    @Schema.field("fontSize", @Schema.int(), fn(v : Settings) { v.font_size }),
    @Schema.field("recent", @Schema.array(@Schema.string()), fn(v : Settings) {
      v.recent
    }),
    @Schema.field("editor", editor_schema(), fn(v : Settings) { v.editor }),
  )
}

///|
/// The schema of `BackupRequest` (settings.mbt): a record with the keys `backupId`, `theme`, `fontSize`.
fn backup_request_schema() -> @Schema.Schema[BackupRequest, @Schema.Wire] {
  @Schema.struct3(
    fn(a0, a1, a2) {
      BackupRequest::{ backup_id: a0, theme: a1, font_size: a2, }
    },
    @Schema.field("backupId", @Schema.string(), fn(v : BackupRequest) {
      v.backup_id
    }),
    @Schema.field("theme", @Schema.string(), fn(v : BackupRequest) { v.theme }),
    @Schema.field("fontSize", @Schema.int(), fn(v : BackupRequest) {
      v.font_size
    }),
  )
}
