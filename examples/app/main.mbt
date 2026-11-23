///|
/// What another device wrote while this one was closed.
let journal : String =
  #|[{"_tag":"Added","note":{"id":3,"title":"Ship the bundle","done":false,"tags":["hermes"]}},
  #| {"_tag":"Toggled","id":1},
  #| {"_tag":"Retitled","id":2,"title":"Derive the schemas"},
  #| {"_tag":"Removed","id":1}]

///|
fn[R] first_session(
  file_system : @FileSystem.FileSystem,
) -> @Effect.Effect[Unit, AppError, R] {
  @Effect.gen(g => {
    println("first session")
    // The disk is busy for the first two saves.
    let app = App::new(file_system, busy=2, println)
    let saved = app.settle(app.saved).bind(g)
    println("loaded \{saved.notes.length()} notes")
    app.write(registry => {
      registry.set(app.notes, [
        { id: 1, title: "Write the store", done: false, tags: ["effect"], },
        { id: 2, title: "Derive schemas", done: true, tags: ["schema"], },
      ])
    })
    app.registry.set(app.replay, ())
    let replayed = app.settle(app.replay).bind(g)
    println("replayed \{replayed} changes from the journal")
    app.write(registry => registry.set(app.filter, Tagged(tag="hermes")))
    app.write(registry => registry.set(app.filter, Open))
    app.registry.set(app.save, ())
    let attempts = app.settle(app.save).bind(g)
    println("saved after \{attempts} attempts")
    app.close().bind(g)
  })
}

///|
fn[R] second_session(
  file_system : @FileSystem.FileSystem,
) -> @Effect.Effect[Unit, AppError, R] {
  @Effect.gen(g => {
    println("second session")
    let app = App::new(file_system, busy=0, println)
    let saved = app.settle(app.saved).bind(g)
    app.write(registry => {
      registry.set(app.filter, saved.filter)
      registry.set(app.notes, saved.notes)
    })
    let titles = app.registry.get(app.visible).map(n => "#\{n.id} \{n.title}")
    println("restored: " + titles.join(", "))
    println("summary: " + app.registry.get(app.summary))
    app.close().bind(g)
  })
}

///|
struct Host {
  fs : @Effect.Provided[@FileSystem.FileSystem]
}

///|
impl @FileSystem.HasFileSystem for Host with fn file_system_cap(self) {
  self.fs
}

///|
/// What is left on disk, read through the same service.
fn[R : @FileSystem.HasFileSystem] report() -> @Effect.Effect[Unit, AppError, R] {
  @Effect.gen(g => {
    let fs = @FileSystem.file_system().bind(g)
    let names = fs.read_directory("/app").bind_map(g, storage)
    println("on disk: " + Array::from_fixed_array(names).join(", "))
    println(fs.read_file_string("/app/notes.json").bind_map(g, storage))
  })
}

///|
fn main {
  // The host gives the file system. Here it is the in-memory one, so the same
  // program runs on Node and inside a Hermes bundle; a device passes its own.
  let file_system = @FileSystem.memory(files={ "/app/journal.json": journal })
  let host : @Effect.Layer[Host, AppError, @Effect.NoEnv] = @FileSystem.layer(
    file_system,
  ).prove(fn(fs) { Host::{ fs, } })
  let program : @Effect.Effect[Unit, AppError, @Effect.NoEnv] = @Effect.gen(g => {
    first_session(file_system).bind(g)
    second_session(file_system).bind(g)
    report().provide_layer(host).bind(g)
  })
  let done : @Effect.Effect[Unit, @Effect.NoError, @Effect.NoEnv] = program
    .exit()
    .map(exit => {
      match exit {
        Success(_) => println("app: ok")
        Failure(Fail(e)) => println("app: failed: " + e.describe())
        Failure(_) => println("app: died")
      }
    })
  ignore(done.run_fork())
}
