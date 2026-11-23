///|
struct DbOnly {
  db : @Effect.Provided[Db]
}

///|
impl HasDb for DbOnly with fn db_cap(self) {
  self.db
}

///|
test "provide_service: the only requirement" {
  let e : @Effect.Effect[Int32, AppError, DbOnly] = db().map(d => {
    d.users.length()
  })
  let run : @Effect.Effect[Int32, AppError, @Effect.NoEnv] = e.provide_service(
    sample_db(),
    fn(db) -> DbOnly { { db, } },
  )
  assert_eq(run.run_sync(), 2)
}

///|
/// Needs Db + Log; the Log is provided here, the Db is left to the caller.
fn[R2 : HasDb] find_user_logged(
  id : Int32,
  log : Log,
) -> @Effect.Effect[String, AppError, R2] {
  find_user(id).provide_service_some(log, fn(rest : R2, log) -> AppDeps {
    { db: rest.db_cap(), log, }
  })
}

///|
test "provide_service_some: partial provision keeps the rest" {
  let log : Log = { lines: [], }
  let run : @Effect.Effect[String, AppError, @Effect.NoEnv] = find_user_logged(
    2, log,
  ).provide_service(sample_db(), fn(db) -> DbOnly { { db, } })
  assert_eq(run.run_sync(), "grace")
  assert_eq(log.lines, ["find 2"])
}

///|
/// Another type with the id of `Db`: what a TypeScript module does when it
/// declares `Context.Service<Db>("test/Db")` and provides a plain object.
#warnings("-unused_constructor")
struct ForeignDb(Db)

///|
impl @Effect.ServiceTag for ForeignDb with fn service_id() {
  "test/Db"
}

///|
#warnings("-unused_field")
struct ForeignOnly {
  db : @Effect.Provided[ForeignDb]
}

///|
fn[A, E, R, R2] unsafe_retype(
  e : @Effect.Effect[A, E, R],
) -> @Effect.Effect[A, E, R2] = "%identity"

///|
test "the context is shared by id: what is provided under the id is the service" {
  let needs_db : @Effect.Effect[Int32, AppError, DbOnly] = db().map(d => {
    d.users.length()
  })
  // The proof is about ForeignDb, so the requirement on Db is discharged by
  // hand: this is the cross-language case, where the other side provides.
  let run : @Effect.Effect[Int32, AppError, @Effect.NoEnv] = unsafe_retype(
    needs_db,
  ).provide_service(ForeignDb({ users: { 7: "x" }, }), fn(db) -> ForeignOnly {
    { db, }
  })
  assert_eq(run.run_sync(), 1)
}

///|
/// Two services of one shape: newtypes, each with its own id.
struct PrimaryDb(Db)

///|
struct ReplicaDb(Db)

///|
impl @Effect.ServiceTag for PrimaryDb with fn service_id() {
  "test/PrimaryDb"
}

///|
impl @Effect.ServiceTag for ReplicaDb with fn service_id() {
  "test/ReplicaDb"
}

///|
struct TwoDbs {
  primary : @Effect.Provided[PrimaryDb]
  replica : @Effect.Provided[ReplicaDb]
}

///|
test "newtypes: two services of the same shape do not mix" {
  let both : @Effect.Effect[String, AppError, TwoDbs] = @Effect.gen(g => {
    let p = g.bind(@Effect.service(fn(r : TwoDbs) { r.primary }))
    let r = g.bind(@Effect.service(fn(r : TwoDbs) { r.replica }))
    "\{p.0.users.length()}/\{r.0.users.length()}"
  })
  let layer : @Effect.Layer[TwoDbs, AppError, @Effect.NoEnv] = @Effect.Layer::merge2(
    @Effect.Layer::succeed(PrimaryDb(sample_db())),
    @Effect.Layer::succeed(ReplicaDb({ users: {}, })),
    fn(primary, replica) -> TwoDbs { { primary, replica, } },
  )
  assert_eq(both.provide_layer(layer).run_sync(), "2/0")
}

///|
test "layer: built once per provide, shared by every use" {
  let mut builds = 0
  let log : Log = { lines: [], }
  let log_layer = @Effect.Layer::effect(
    @Effect.sync(fn() {
      builds += 1
      log
    }),
  )
  let layer = @Effect.Layer::merge2(
    @Effect.Layer::succeed(sample_db()),
    log_layer,
    fn(db, log) -> AppDeps { { db, log, } },
  )
  let e : @Effect.Effect[String, AppError, AppDeps] = @Effect.gen(g => {
    g.bind(find_user(1)) + g.bind(find_user(2))
  })
  let run : @Effect.Effect[String, AppError, @Effect.NoEnv] = e.provide_layer(
    layer,
  )
  assert_eq(run.run_sync(), "adagrace")
  assert_eq(builds, 1)
  assert_eq(log.lines, ["find 1", "find 2"])
}

///|
/// A Log layer whose construction needs the Db.
fn[R : HasDb, E] log_layer_from_db() -> @Effect.Layer[
  @Effect.Provided[Log],
  E,
  R,
] {
  @Effect.Layer::effect(
    db().map(d => { lines: ["users: \{d.users.length()}"], }),
  )
}

///|
/// A function, not a `let`: a let-bound layer is monomorphic, and this one
/// is used at two different `RIn`.
fn[E, R0] db_layer() -> @Effect.Layer[DbOnly, E, R0] {
  @Effect.Layer::succeed(sample_db()).prove(fn(db) -> DbOnly { { db, } })
}

///|
test "Layer::provide feeds a dependency; provide_layer_some keeps the rest" {
  let e : @Effect.Effect[Array[String], AppError, AppDeps] = @Effect.gen(g => {
    g.bind(log("hello"))
    g.bind(@Effect.service(HasLog::log_cap)).lines
  })
  // Log comes from the layer (built from the Db), the Db stays required...
  let partial : @Effect.Effect[Array[String], AppError, DbOnly] = e.provide_layer_some(
    log_layer_from_db().provide(db_layer()),
    fn(rest : DbOnly, log) -> AppDeps { { db: rest.db, log, } },
  )
  // ... and is provided last.
  let run : @Effect.Effect[Array[String], AppError, @Effect.NoEnv] = partial.provide_layer(
    db_layer(),
  )
  assert_eq(run.run_sync(), ["users: 2", "hello"])
}

///|
test "acquire_release: released when the scope closes, in reverse order" {
  let events : Array[String] = []
  fn resource(
    name : String,
  ) -> @Effect.Effect[String, AppError, @Effect.ScopeOnly] {
    @Effect.acquire_release(
      @Effect.sync(fn() {
        events.push("acquire " + name)
        name
      }),
      fn(n) { @Effect.sync(fn() { events.push("release " + n) }) },
    )
  }

  let ok : @Effect.Effect[String, AppError, @Effect.NoEnv] = @Effect.gen(g => {
    let a = g.bind(resource("a"))
    let b = g.bind(resource("b"))
    g.bind(
      @Effect.add_finalizer(@Effect.sync(fn() { events.push("finalizer") })),
    )
    events.push("use")
    a + b
  }).scoped()
  assert_eq(ok.run_sync(), "ab")
  assert_eq(events, [
    "acquire a", "acquire b", "use", "finalizer", "release b", "release a",
  ])
  events.clear()
  let failing : @Effect.Effect[String, AppError, @Effect.NoEnv] = @Effect.gen(g => {
    let a = g.bind(resource("a"))
    guard a == "never" else { raise Invalid(1) }
    a
  }).scoped()
  assert_true(failing.run_sync_exit() is Failure(Fail(Invalid(1))))
  assert_eq(events, ["acquire a", "release a"])
}

///|
async test "interrupting a gen block runs the finalizers of its scope" {
  let events : Array[String] = []
  let block : @Effect.Effect[Int32, AppError, @Effect.ScopeOnly] = @Effect.gen(g => {
    let _ = g.bind(
      @Effect.acquire_release(@Effect.sync(fn() { events.push("acquire") }), fn(
        _,
      ) {
        @Effect.sync(fn() { events.push("release") })
      }),
    )
    events.push("waiting")
    // The fiber is interrupted here: the body is never resumed ...
    g.bind(@Effect.sleep(5000))
    events.push("unreachable")
    1
  })
  let r = block.scoped().timeout(20) |> @Async.wait
  assert_true(r is None)
  // ... but what it acquired is released.
  assert_eq(events, ["acquire", "waiting", "release"])
}

///|
struct LogScope {
  log : @Effect.Provided[Log]
  scope : @Effect.Provided[@Effect.Scope]
}

///|
impl HasLog for LogScope with fn log_cap(self) {
  self.log
}

///|
impl @Effect.HasScope for LogScope with fn scope_cap(self) {
  self.scope
}

///|
/// Needs a Scope and the Log; `scoped_some` closes the scope and keeps the
/// Log requirement.
fn[R2 : HasLog] logged_resource() -> @Effect.Effect[Int32, AppError, R2] {
  let inner : @Effect.Effect[Int32, AppError, LogScope] = @Effect.acquire_release(
    log("acquire").map(_ => 42),
    fn(_) { log("release") },
  )
  inner.scoped_some(fn(rest : R2, scope) -> LogScope {
    { log: rest.log_cap(), scope, }
  })
}

///|
struct LogOnly {
  log : @Effect.Provided[Log]
}

///|
impl HasLog for LogOnly with fn log_cap(self) {
  self.log
}

///|
test "scoped_some: the scope is discharged, the other services stay" {
  let log : Log = { lines: [], }
  let run : @Effect.Effect[Int32, AppError, @Effect.NoEnv] = logged_resource().provide_service(
    log,
    fn(log) -> LogOnly { { log, } },
  )
  assert_eq(run.run_sync(), 42)
  assert_eq(log.lines, ["acquire", "release"])
}

///|
test "layer_scoped: the layer owns the resource until the provide ends" {
  let events : Array[String] = []
  let build : @Effect.Effect[Log, AppError, @Effect.ScopeOnly] = @Effect.acquire_release(
    @Effect.sync(fn() -> Log {
      events.push("open")
      { lines: [], }
    }),
    fn(_) { @Effect.sync(fn() { events.push("close") }) },
  )
  let layer : @Effect.Layer[LogOnly, AppError, @Effect.NoEnv] = @Effect.Layer::scoped(
    build,
    fn(_rest : @Effect.NoEnv, scope) { @Effect.ScopeOnly::new(scope) },
  ).prove(fn(log) -> LogOnly { { log, } })
  let e : @Effect.Effect[Unit, AppError, LogOnly] = log("line").map(_ => {
    events.push("use")
  })
  e.provide_layer(layer).run_sync()
  assert_eq(events, ["open", "use", "close"])
}

///|
test "from_infallible / bind_ok: effects that cannot fail, in a failing block" {
  let count : @Effect.Effect[Int32, @Effect.NoError, @Effect.NoEnv] = @Effect.succeed(
    3,
  )
  let e : @Effect.Effect[Int32, AppError, @Effect.NoEnv] = @Effect.gen(g => {
    let a = g.bind(count.from_infallible())
    let b = g.bind_ok(count)
    guard a == b else { raise Invalid(a) }
    a + b
  })
  assert_eq(e.run_sync(), 6)
}

///|
suberror BootError {
  BootError(String)
}

///|
test "Layer::map_error / widen: layers that fail differently" {
  let failing : @Effect.Layer[@Effect.Provided[Log], OtherError, @Effect.NoEnv] = @Effect.Layer::effect(
    @Effect.fail(Other),
  )
  let mapped : @Effect.Layer[LogOnly, AppError, @Effect.NoEnv] = failing
    .map_error(fn(_) { Invalid(7) })
    .prove(fn(log) -> LogOnly { { log, } })
  let e : @Effect.Effect[Unit, AppError, LogOnly] = log("x")
  assert_true(
    e.provide_layer(mapped).run_sync_exit() is Failure(Fail(Invalid(7))),
  )
  // Two layers with different error types meet at the open Error type.
  let boot : @Effect.Layer[@Effect.Provided[Db], BootError, @Effect.NoEnv] = @Effect.Layer::effect(
    @Effect.fail(BootError("db")),
  )
  let merged : @Effect.Layer[AppDeps, Error, @Effect.NoEnv] = @Effect.Layer::merge2(
    boot.widen(),
    failing.widen(),
    fn(db, log) -> AppDeps { { db, log, } },
  )
  let r = find_user(1).widen().provide_layer(merged).run_sync() catch {
      BootError(what) => "boot: " + what
      Other => "other"
      _ => "?"
    }
  assert_true(r == "boot: db" || r == "other")
}

///|
async test "pipeline: gen |> scoped |> timeout infers without annotations" {
  let events : Array[String] = []
  let r : Int32? = @Effect.gen(g => {
      // An E-polymorphic first bind: a method chain after gen would not infer.
      let _ = g.bind(
        @Effect.acquire_release(@Effect.sync(fn() { events.push("open") }), fn(
          _,
        ) {
          @Effect.sync(fn() { events.push("close") })
        }),
      )
      g.bind(@Effect.sleep(5000))
      guard events.length() > 5 else { raise Invalid(0) }
      1
    })
    |> @Effect.scoped
    |> @Effect.timeout(20)
    |> @Async.wait
  assert_true(r is None)
  assert_eq(events, ["open", "close"])
}

///|
async test "runtime: build once, run many, dispose" {
  let events : Array[String] = []
  let log : Log = { lines: [], }
  let log_layer : @Effect.Layer[@Effect.Provided[Log], AppError, @Effect.NoEnv] = @Effect.Layer::scoped(
    @Effect.acquire_release(
      @Effect.sync(fn() {
        events.push("build")
        log
      }),
      fn(_) { @Effect.sync(fn() { events.push("dispose") }) },
    ),
    fn(_rest : @Effect.NoEnv, scope) { @Effect.ScopeOnly::new(scope) },
  )
  let layer : @Effect.Layer[AppDeps, AppError, @Effect.NoEnv] = @Effect.Layer::merge2(
    @Effect.Layer::succeed(sample_db()),
    log_layer,
    fn(db, log) -> AppDeps { { db, log, } },
  )
  let managed = @Effect.ManagedRuntime::make(layer)
  assert_eq(events, [])
  // Running on the managed runtime builds the layer on demand.
  assert_eq(managed.run_sync(find_user(1)), "ada")
  // ready(): the layer is built; from here only the effect's error remains.
  let runtime = @Async.ready(managed)
  assert_eq(runtime.run_sync(find_user(2)), "grace")
  assert_true(
    runtime.run_sync_exit(find_user(9)) is Failure(Fail(NotFound("user 9"))),
  )
  let slow : @Effect.Effect[String, AppError, AppDeps] = @Effect.sleep(2).flat_map(_ => {
      find_user(1)
    },
  )
  assert_eq(slow |> @Async.wait_on(runtime), "ada")
  let fiber = runtime.run_fork(slow)
  let joined : @Effect.Effect[String, AppError, @Effect.NoEnv] = fiber.join()
  assert_eq(joined |> @Async.wait, "ada")
  assert_eq(events, ["build"])
  assert_eq(log.lines.length(), 5)
  @Async.dispose(managed)
  assert_eq(events, ["build", "dispose"])
}

///|
async test "runtime: a failing layer is raised by ready, once" {
  let failing : @Effect.Layer[@Effect.Provided[Db], BootError, @Effect.NoEnv] = @Effect.Layer::effect(
    @Effect.fail(BootError("no database")),
  )
  let managed = @Effect.ManagedRuntime::make(
    failing.prove(fn(db) -> DbOnly { { db, } }),
  )
  let r = try {
    ignore(@Async.ready(managed))
    "ready"
  } catch {
    BootError(what) => what
    _ => "?"
  }
  assert_eq(r, "no database")
  // Without ready(), the layer's failure and the effect's share one channel.
  let e : @Effect.Effect[String, AppError, DbOnly] = db().map(d => {
    "users: \{d.users.length()}"
  })
  let mixed = managed.run_sync(e) catch {
    BootError(what) => "layer: " + what
    NotFound(_) | Invalid(_) => "effect"
    _ => "?"
  }
  assert_eq(mixed, "layer: no database")
}

///|
test "relax: what needs nothing fits any environment" {
  // A let-bound layer is monomorphic; relax lets its NoEnv instance serve a
  // block whose environment is a Scope.
  let layer : @Effect.Layer[AppDeps, AppError, @Effect.NoEnv] = app_layer(
    sample_db(),
    { lines: [], },
  )
  let ready : @Effect.Effect[Int32, AppError, @Effect.NoEnv] = @Effect.succeed(
    1,
  )
  let scoped : @Effect.Effect[String, AppError, @Effect.ScopeOnly] = @Effect.gen(g => {
      let n = g.bind(ready.relax())
      g.bind(find_user(n).provide_layer(layer.relax()))
    },
  )
  assert_eq(scoped.scoped().run_sync(), "ada")
}

///|
#external
type Loaded

///|
/// `AtomRegistry.layer` is a constant of its module: a dynamic import reads it.
extern "js" fn import_registry_layer() -> Loaded =
  #| () => import("effect/reactivity/AtomRegistry").then((m) => m.layer)

///|
#external
type Reg

///|
impl @Effect.ServiceTag for Reg with fn service_id() {
  "~effect/reactivity/AtomRegistry"
}

///|
extern "js" fn is_registry(value : Reg) -> Bool =
  #| (value) => typeof value.get === "function" && typeof value.subscribe === "function"

///|
struct RegEnv {
  reg : @Effect.Provided[Reg]
}

///|
async test "a layer that is a module constant: loaded by a dynamic import" {
  let layer : @Effect.Layer[@Effect.Provided[Reg], AppError, @Effect.NoEnv] = @Effect.Layer::unsafe_from_promise(
    import_registry_layer,
  )
  let found : @Effect.Effect[Bool, AppError, RegEnv] = @Effect.service(fn(
    env : RegEnv,
  ) {
    env.reg
  }).map(is_registry)
  let provided = found.provide_layer(layer.prove(fn(p) { RegEnv::{ reg: p, } }))
  assert_true(provided |> @Async.wait)
}

///|
struct RequestId(String)

///|
impl @Effect.ReferenceTag for RequestId with fn reference_id() {
  "test/RequestId"
}

///|
impl @Effect.ReferenceTag for RequestId with fn default_value() {
  RequestId("anonymous")
}

///|
test "ReferenceTag: default value without env proof, scoped override" {
  let read_id : @Effect.Effect[String, AppError, @Effect.NoEnv] = @Effect.reference().map(fn(
      id : RequestId,
    ) {
      id.0
    },
  )
  let program : @Effect.Effect[Array[String], AppError, @Effect.NoEnv] = @Effect.gen(g => {
      let a = g.bind(read_id)
      let b = g.bind(read_id.provide_reference(RequestId("req-42")))
      let c = g.bind(read_id)
      [a, b, c]
    },
  )
  assert_eq(program.run_sync(), ["anonymous", "req-42", "anonymous"])
}
