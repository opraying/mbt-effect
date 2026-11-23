///|
/// @schema
struct Note {
  id : Int32
  title : String
  done : Bool
  tags : Array[String]
}

///|
/// Which notes the list shows.
/// @schema
enum Filter {
  All
  Open
  Tagged(tag~ : String)
}

///|
/// One line of the journal: an edit made elsewhere, replayed at startup.
/// @schema
enum Change {
  Added(note~ : Note)
  Toggled(id~ : Int32)
  Retitled(id~ : Int32, title~ : String)
  Removed(id~ : Int32)
}

///|
/// The file the app saves: `/app/notes.json`.
/// @schema
struct Saved {
  version : Int32
  filter : Filter
  notes : Array[Note]
}

///|
suberror AppError {
  /// The disk is busy: worth another try.
  Busy
  Storage(String)
  Corrupt(String)
}

///|
fn AppError::describe(self : AppError) -> String {
  match self {
    Busy => "the disk is busy"
    Storage(what) => "storage: " + what
    Corrupt(what) => "corrupt file: " + what
  }
}

///|
fn Filter::label(self : Filter) -> String {
  match self {
    All => "all"
    Open => "open"
    Tagged(tag~) => "#" + tag
  }
}

///|
fn Filter::accepts(self : Filter, note : Note) -> Bool {
  match self {
    All => true
    Open => !note.done
    Tagged(tag~) => note.tags.contains(tag)
  }
}

///|
fn apply(notes : Array[Note], change : Change) -> Array[Note] {
  match change {
    Added(note~) => [..notes, note]
    Toggled(id~) =>
      notes.map(n => if n.id == id { { ..n, done: !n.done, } } else { n })
    Retitled(id~, title~) =>
      notes.map(n => if n.id == id { { ..n, title, } } else { n })
    Removed(id~) => notes.filter(n => n.id != id)
  }
}
