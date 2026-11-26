// Schemas for this example, written with the Schema combinators.

///|
/// The schema of `Note` (model.mbt): a record with the keys `id`, `title`, `done`, `tags`.
fn note_schema() -> @Schema.Schema[Note, @Schema.Wire] {
  @Schema.struct4(
    fn(a0, a1, a2, a3) { Note::{ id: a0, title: a1, done: a2, tags: a3, } },
    @Schema.field("id", @Schema.int(), fn(v : Note) { v.id }),
    @Schema.field("title", @Schema.string(), fn(v : Note) { v.title }),
    @Schema.field("done", @Schema.bool(), fn(v : Note) { v.done }),
    @Schema.field("tags", @Schema.array_of(@Schema.string()), fn(v : Note) {
      v.tags
    }),
  )
}

///|
/// The schema of `Filter` (model.mbt): a tagged union with the tags `All`, `Open`, `Tagged`.
fn filter_schema() -> @Schema.Schema[Filter, @Schema.Wire] {
  @Schema.tagged_union([
    @Schema.variant0("All", Filter::All, fn(v : Filter) { v is Filter::All }),
    @Schema.variant0("Open", Filter::Open, fn(v : Filter) { v is Filter::Open }),
    @Schema.variant1(
      "Tagged",
      fn(a0) { Filter::Tagged(tag=a0) },
      fn(v : Filter) {
        match v {
          Filter::Tagged(tag~) => Some(tag)
          _ => None
        }
      },
      @Schema.slot("tag", @Schema.string()),
    ),
  ])
}

///|
/// The schema of `Change` (model.mbt): a tagged union with the tags `Added`, `Toggled`, `Retitled`, `Removed`.
fn change_schema() -> @Schema.Schema[Change, @Schema.Wire] {
  @Schema.tagged_union([
    @Schema.variant1(
      "Added",
      fn(a0) { Change::Added(note=a0) },
      fn(v : Change) {
        match v {
          Change::Added(note~) => Some(note)
          _ => None
        }
      },
      @Schema.slot("note", note_schema()),
    ),
    @Schema.variant1(
      "Toggled",
      fn(a0) { Change::Toggled(id=a0) },
      fn(v : Change) {
        match v {
          Change::Toggled(id~) => Some(id)
          _ => None
        }
      },
      @Schema.slot("id", @Schema.int()),
    ),
    @Schema.variant2(
      "Retitled",
      fn(a0, a1) { Change::Retitled(id=a0, title=a1) },
      fn(v : Change) {
        match v {
          Change::Retitled(id~, title~) => Some((id, title))
          _ => None
        }
      },
      @Schema.slot("id", @Schema.int()),
      @Schema.slot("title", @Schema.string()),
    ),
    @Schema.variant1(
      "Removed",
      fn(a0) { Change::Removed(id=a0) },
      fn(v : Change) {
        match v {
          Change::Removed(id~) => Some(id)
          _ => None
        }
      },
      @Schema.slot("id", @Schema.int()),
    ),
  ])
}

///|
/// The schema of `Saved` (model.mbt): a record with the keys `version`, `filter`, `notes`.
fn saved_schema() -> @Schema.Schema[Saved, @Schema.Wire] {
  @Schema.struct3(
    fn(a0, a1, a2) { Saved::{ version: a0, filter: a1, notes: a2, } },
    @Schema.field("version", @Schema.int(), fn(v : Saved) { v.version }),
    @Schema.field("filter", filter_schema(), fn(v : Saved) { v.filter }),
    @Schema.field("notes", @Schema.array_of(note_schema()), fn(v : Saved) {
      v.notes
    }),
  )
}
