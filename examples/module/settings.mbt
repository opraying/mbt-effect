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
