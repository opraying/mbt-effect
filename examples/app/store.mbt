///|
/// The service that owns the files of the app.
struct Store {
  dir : String
  /// Fault injection for the demo: the first `busy` saves fail with `Busy`.
  mut busy : Int32
  mut attempts : Int32
}

///|
impl @Effect.ServiceTag for Store with fn service_id() {
  "app/Store"
}

///|
trait HasStore {
  fn store_cap(Self) -> @Effect.Provided[Store]
}

///|
fn[E, R : HasStore] store() -> @Effect.Effect[Store, E, R] {
  @Effect.service(HasStore::store_cap)
}

///|
fn storage(e : @FileSystem.PlatformError) -> AppError {
  Storage(e.to_string())
}

///|
/// Open the session: make the directory and take the lock. The lock is
/// released when the scope of the layer closes (the registry is disposed),
/// also if the app is interrupted.
fn[R : @FileSystem.HasFileSystem + @Effect.HasScope] open_store(
  dir : String,
  busy : Int32,
  log : (String) -> Unit,
) -> @Effect.Effect[Store, AppError, R] {
  @Effect.gen(g => {
    let fs = g.bind(@FileSystem.file_system())
    let lock = dir + "/session.lock"
    g.bind(
      @Effect.acquire_release(
        fs
        .make_directory(dir, recursive=true)
        .flat_map(_ => fs.write_file_string(lock, "open"))
        .map_error(storage)
        .map(_ => {
          log("session: opened, lock taken")
          Store::{ dir, busy, attempts: 0, }
        }),
        fn(_) {
          fs
          .remove(lock, force=true)
          .catch_(fn(_) { @Effect.succeed(()) })
          .map(_ => log("session: closed, lock released"))
        },
      ),
    )
  })
}

///|
fn[R : @FileSystem.HasFileSystem] Store::load(
  self : Store,
) -> @Effect.Effect[Saved, AppError, R] {
  let path = self.dir + "/notes.json"
  @Effect.gen(g => {
    let fs = g.bind(@FileSystem.file_system())
    if !g.bind_map(fs.exists(path), storage) {
      return Saved::{ version: 1, filter: All, notes: [], }
    }
    let text = g.bind_map(fs.read_file_string(path), storage)
    g.bind_map(@Schema.from_json_string(saved_schema()).decode(text), e => {
      Corrupt(e.to_string())
    })
  })
}

///|
/// Write to a temporary file, then rename: a reader never sees half a file.
fn[R : @FileSystem.HasFileSystem] Store::save(
  self : Store,
  saved : Saved,
) -> @Effect.Effect[Unit, AppError, R] {
  let path = self.dir + "/notes.json"
  @Effect.gen(g => {
    self.attempts += 1
    if self.busy > 0 {
      self.busy -= 1
      raise Busy
    }
    let fs = g.bind(@FileSystem.file_system())
    let text = g.bind_map(
      @Schema.from_json_string(saved_schema()).encode(saved),
      e => Corrupt(e.to_string()),
    )
    g.bind_map(fs.write_file_string(path + ".tmp", text), storage)
    g.bind_map(fs.rename(path + ".tmp", path), storage)
  })
}

///|
fn[R : @FileSystem.HasFileSystem] Store::journal(
  self : Store,
) -> @Effect.Effect[Array[Change], AppError, R] {
  @Effect.gen(g => {
    let fs = g.bind(@FileSystem.file_system())
    let text = g.bind_map(
      fs.read_file_string(self.dir + "/journal.json"),
      storage,
    )
    g.bind_map(
      @Schema.from_json_string(@Schema.array_of(change_schema())).decode(text),
      e => Corrupt(e.to_string()),
    )
  })
}

// ---- the environment of the app ------------------------------------------------

///|
/// What the effects of the app may use.
struct Deps {
  fs : @Effect.Provided[@FileSystem.FileSystem]
  store : @Effect.Provided[Store]
}

///|
impl @FileSystem.HasFileSystem for Deps with fn file_system_cap(self) {
  self.fs
}

///|
impl HasStore for Deps with fn store_cap(self) {
  self.store
}

///|
/// What opening the store needs: the file system, and the scope of the layer.
struct Opening {
  fs : @Effect.Provided[@FileSystem.FileSystem]
  scope : @Effect.Provided[@Effect.Scope]
}

///|
impl @FileSystem.HasFileSystem for Opening with fn file_system_cap(self) {
  self.fs
}

///|
impl @Effect.HasScope for Opening with fn scope_cap(self) {
  self.scope
}

///|
/// The file system is given by the host; the store is built on it.
fn app_layer(
  file_system : @FileSystem.FileSystem,
  busy : Int32,
  log : (String) -> Unit,
) -> @Effect.Layer[Deps, AppError, @Effect.NoEnv] {
  let files : @Effect.Layer[
    @Effect.Provided[@FileSystem.FileSystem],
    AppError,
    @Effect.NoEnv,
  ] = @FileSystem.layer(file_system)
  let store = @Effect.Layer::scoped(open_store("/app", busy, log), fn(
    fs : @Effect.Provided[@FileSystem.FileSystem],
    scope,
  ) {
    Opening::{ fs, scope, }
  }).provide(files)
  @Effect.Layer::merge2(files, store, fn(fs, store) { Deps::{ fs, store, } })
}
