///|
/// The host's frame queue. The registry puts its deferred work here; the
/// host runs it once per frame (`flush`). On a device this is the UI loop.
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

///|
/// The state of one session: the atoms, and the registry that holds their values.
struct App {
  frames : Frames
  registry : @Atom.Registry
  notes : @Atom.Atom[Array[Note], Array[Note]]
  filter : @Atom.Atom[Filter, Filter]
  /// Derived: the notes the filter lets through.
  visible : @Atom.Atom[Array[Note], @Atom.ReadOnly]
  /// Derived from `notes`, `filter` and `visible`.
  summary : @Atom.Atom[String, @Atom.ReadOnly]
  /// What is on disk, read when first observed.
  saved : @Atom.Atom[@Atom.AsyncResult[Saved, AppError], @Atom.ReadOnly]
  /// Action: persist the current state. The value is the number of attempts.
  save : @Atom.Atom[@Atom.AsyncResult[Int32, AppError], Unit]
  /// Action: apply the journal, one change at a time. The value is their count.
  replay : @Atom.Atom[@Atom.AsyncResult[Int32, AppError], Unit]
  cleanup : Array[() -> Unit]
}

///|
/// Pull the stream in a plain loop on this fiber. `to_pull` keeps the
/// stream open in the surrounding Scope, hence `HasScope`.
fn[R : @Effect.HasScope] drain(
  changes : @Stream.Stream[Change, AppError, R],
  each : (Change) -> Unit,
) -> @Effect.Effect[Int32, AppError, R] {
  @Effect.gen(g => {
    let pull = g.bind(changes.to_pull())
    let mut count = 0
    while g.bind(pull) is Some(chunk) {
      for change in chunk {
        each(change)
        count += 1
      }
    }
    count
  })
}

///|
fn App::new(
  file_system : @FileSystem.FileSystem,
  busy~ : Int32,
  log : (String) -> Unit,
) -> App {
  let frames : Frames = { tasks: [], }
  let registry = @Atom.Registry::make(schedule_task=fn(task) {
    frames.tasks.push(task)
  })
  let notes : @Atom.Atom[Array[Note], Array[Note]] = @Atom.state([]).keep_alive()
  let filter = @Atom.state(Filter::All).keep_alive()
  let visible = @Atom.derived(get => {
    let filter = get.get(filter)
    get.get(notes).filter(n => filter.accepts(n))
  })
  let summary = @Atom.derived(get => {
    let all = get.get(notes)
    let done = all.filter(n => n.done).length()
    let shown = get.get(visible).map(n => n.title).join(", ")
    "\{done}/\{all.length()} done | \{get.get(filter).label()}: \{shown}"
  })
  // Effects that need services run on a runtime built from the layer: once
  // per registry, when the first of these atoms is observed.
  let runtime = @Atom.runtime(app_layer(file_system, busy, log))
  let saved = runtime.atom(_ => {
    @Effect.gen(g => {
      let store = g.bind(store())
      g.bind(store.load())
    })
  })
  let save = runtime.action(fn(_ : Unit, get) {
    let state = Saved::{
      version: 1,
      filter: get.get(filter),
      notes: get.get(notes),
    }
    @Effect.gen(g => {
      let store = g.bind(store())
      // Retry while the failure is `Busy`, at most three times, 2 ms apart.
      g.bind(
        store.save(state)
        |> @Schedule.retry(
          @Schedule.Schedule::recurs(3)
          .both(@Schedule.Schedule::spaced(2))
          .while_input(e => e is Busy),
        ),
      )
      store.attempts
    })
  })
  let replay = runtime.action(fn(_ : Unit, get) {
    let registry = get.registry()
    @Effect.gen(g => {
      let store = g.bind(store())
      let changes = g.bind(store.journal())
      // The changes arrive over time, like from a socket.
      let stream = @Stream.Stream::from_array(changes).map_effect(change => {
        @Effect.sleep(1).map(_ => change)
      })
      g.bind(
        drain(stream, fn(change) {
          @Atom.batch(fn() { registry.update(notes, all => apply(all, change)) })
        })
        |> @Effect.scoped,
      )
    })
  })
  // Actions and the disk atom stay mounted for the life of the session.
  let cleanup = [
    registry.mount(saved),
    registry.mount(save),
    registry.mount(replay),
    registry.subscribe(summary, line => log("  " + line)),
  ]
  {
    frames,
    registry,
    notes,
    filter,
    visible,
    summary,
    saved,
    save,
    replay,
    cleanup,
  }
}

///|
/// Write state. In a batch: `summary` reads `notes` directly and through
/// `visible`, and must see both new values at once.
fn App::write(self : App, change : (@Atom.Registry) -> Unit) -> Unit {
  @Atom.batch(fn() { change(self.registry) })
}

///|
/// Wait for an effect atom, running frames meanwhile.
fn[A, W, R] App::settle(
  self : App,
  atom : @Atom.Atom[@Atom.AsyncResult[A, AppError], W],
) -> @Effect.Effect[A, AppError, R] {
  @Effect.gen(g => {
    for _ in 0..<500 {
      self.frames.flush()
      let result = self.registry.get(atom)
      if !result.is_waiting() {
        match result.view() {
          Success(value) => return value
          Failure(Fail(e), ..) => raise e
          Failure(_, ..) => raise Storage("the effect of an atom died")
          Initial => ()
        }
      }
      g.bind(@Effect.sleep(1))
    }
    raise Storage("an atom did not settle")
  })
}

///|
/// End the session: the registry interrupts what runs and closes the scope
/// of the layer, which releases the lock.
fn[R] App::close(self : App) -> @Effect.Effect[Unit, AppError, R] {
  for stop in self.cleanup {
    stop()
  }
  self.registry.dispose()
  self.frames.flush()
  @Effect.sleep(5)
}
