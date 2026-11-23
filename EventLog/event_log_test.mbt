///|
#derive(Eq, Debug)
struct NoteAdded {
  id : String
  title : String
}

///|
fn note_added_schema() -> @Schema.Schema[NoteAdded, @Schema.Wire] {
  @Schema.struct2(
    fn(id, title) { NoteAdded::{ id, title } },
    @Schema.field("id", @Schema.string(), fn(n) { n.id }),
    @Schema.field("title", @Schema.string(), fn(n) { n.title }),
  )
}

///|
struct LogOnly {
  log : @Effect.Provided[@EventLog.EventLog]
}

///|
impl @EventLog.HasEventLog for LogOnly with fn event_log_cap(self) {
  self.log
}

///|
async test "EventGroup + EventLog writes, projects handlers, and records journal entries" {
  let seen : Array[String] = []
  let note_added = @EventLog.EventDef::infallible(
    "NoteAdded",
    payload=note_added_schema(),
    success=@Schema.int(),
    primary_key=fn(n) { n.id },
  )
  let group = @EventLog.EventGroup::empty().add(note_added)
  let log_layer : @Effect.Layer[LogOnly, Error, @Effect.NoEnv] = group
    .memory_layer_async([
      note_added.handler(fn(n) {
        @Effect.sync(fn() {
          seen.push("\{n.id}:\{n.title}")
          seen.length()
        })
      }),
    ])
    .prove(fn(log) { LogOnly::{ log, } })
  let prog : @Effect.Effect[
    (Int32, Int32, Array[@EventLog.JournalEntry]),
    Error,
    LogOnly,
  ] = @Effect.gen(g => {
    let c1 = g.bind(
      group.write_infallible(
        note_added,
        NoteAdded::{ id: "n1", title: "First" },
      ),
    )
    let c2 = g.bind(
      group.write_infallible(
        note_added,
        NoteAdded::{ id: "n2", title: "Second" },
      ),
    )
    let log = g.bind(@EventLog.event_log())
    let entries = g.bind(log.entries())
    (c1, c2, entries)
  })
  assert_eq(
    prog.provide_layer(log_layer) |> @Async.wait,
    (
      1,
      2,
      [
        @EventLog.JournalEntry::{ event: "NoteAdded", primary_key: "n1" },
        @EventLog.JournalEntry::{ event: "NoteAdded", primary_key: "n2" },
      ],
    ),
  )
  assert_eq(seen, ["n1:First", "n2:Second"])
}
