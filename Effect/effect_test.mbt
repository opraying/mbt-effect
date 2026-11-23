///|
suberror AppError {
  NotFound(String)
  Invalid(Int32)
}

///|
suberror OtherError {
  Other
}

///|
struct Db {
  users : Map[Int32, String]
}

///|
struct Log {
  lines : Array[String]
}

///|
/// The ids of the two services in the Effect context. TypeScript reaches
/// the same services with `Context.Service<Db>("test/Db")`.
impl @Effect.ServiceTag for Db with fn service_id() {
  "test/Db"
}

///|
impl @Effect.ServiceTag for Log with fn service_id() {
  "test/Log"
}

///|
/// Requirements: one trait per service; the method extracts the proof.
trait HasDb {
  fn db_cap(Self) -> @Effect.Provided[Db]
}

///|
trait HasLog {
  fn log_cap(Self) -> @Effect.Provided[Log]
}

///|
fn[R : HasDb, E] db() -> @Effect.Effect[Db, E, R] {
  @Effect.service(HasDb::db_cap)
}

///|
fn[R : HasLog, E] log(line : String) -> @Effect.Effect[Unit, E, R] {
  @Effect.service(HasLog::log_cap).map(l => l.lines.push(line))
}

///|
/// Needs both services, fails with `AppError`: `Effect<string, AppError, Db | Log>`.
fn[R : HasDb + HasLog] find_user(
  id : Int32,
) -> @Effect.Effect[String, AppError, R] {
  @Effect.gen(g => {
    g.bind(log("find \{id}"))
    guard id > 0 else { raise Invalid(id) }
    let db = g.bind(db())
    match db.users.get(id) {
      Some(name) => name
      None => raise NotFound("user \{id}")
    }
  })
}

///|
/// The environment `Db | Log`: a bundle of proofs, never constructed at run
/// time.
struct AppDeps {
  db : @Effect.Provided[Db]
  log : @Effect.Provided[Log]
}

///|
impl HasDb for AppDeps with fn db_cap(self) {
  self.db
}

///|
impl HasLog for AppDeps with fn log_cap(self) {
  self.log
}

///|
fn sample_db() -> Db {
  { users: { 1: "ada", 2: "grace" }, }
}

///|
fn[E, R0] app_layer(db : Db, log : Log) -> @Effect.Layer[AppDeps, E, R0] {
  @Effect.Layer::merge2(
    @Effect.Layer::succeed(db),
    @Effect.Layer::succeed(log),
    fn(db, log) -> AppDeps { { db, log, } },
  )
}

///|
test "succeed / map / flat_map" {
  let e : @Effect.Effect[Int32, AppError, @Effect.NoEnv] = @Effect.succeed(20)
    .map(fn(x) { x + 1 })
    .flat_map(fn(x) { @Effect.succeed(x * 2) })
  assert_eq(e.run_sync(), 42)
}

///|
test "typed failure is raised as itself" {
  let e : @Effect.Effect[Int32, AppError, @Effect.NoEnv] = @Effect.fail(
    NotFound("x"),
  )
  let r = try e.run_sync() catch {
    NotFound(m) => "not found: " + m
    _ => "other"
  } noraise {
    _ => "ok"
  }
  assert_eq(r, "not found: x")
  assert_true(e.run_sync_exit() is Failure(Fail(NotFound("x"))))
}

///|
test "attempt turns raise into the error channel" {
  fn parse(s : String) -> Int32 raise AppError {
    if s == "7" {
      7
    } else {
      raise Invalid(0)
    }
  }

  let ok : @Effect.Effect[Int32, AppError, @Effect.NoEnv] = @Effect.attempt(() => {
    parse("7")
  })
  let bad : @Effect.Effect[Int32, AppError, @Effect.NoEnv] = @Effect.attempt(() => {
    parse("x")
  })
  assert_eq(ok.run_sync(), 7)
  assert_true(bad.run_sync_exit() is Failure(Fail(Invalid(0))))
}

///|
test "catch_ and map_error change E" {
  let e : @Effect.Effect[Int32, AppError, @Effect.NoEnv] = @Effect.fail(
    Invalid(3),
  )
  let recovered : @Effect.Effect[Int32, OtherError, @Effect.NoEnv] = e.catch_(fn(
    err,
  ) {
    match err {
      Invalid(n) => @Effect.succeed(n)
      NotFound(_) => @Effect.fail(Other)
    }
  })
  assert_eq(recovered.run_sync(), 3)
  let mapped : @Effect.Effect[Int32, OtherError, @Effect.NoEnv] = e.map_error(fn(
    _,
  ) {
    Other
  })
  assert_true(mapped.run_sync_exit() is Failure(Fail(Other)))
}

///|
test "defect is not a typed failure" {
  let e : @Effect.Effect[Int32, AppError, @Effect.NoEnv] = @Effect.die("boom")
  assert_true(e.run_sync_exit() is Failure(Die(_)))
  let r = try e.run_sync() catch {
    @Effect.Died(_) => "died"
    _ => "other"
  } noraise {
    _ => "ok"
  }
  assert_eq(r, "died")
}

///|
test "gen: services from the context, typed errors" {
  let log : Log = { lines: [], }
  let layer = app_layer(sample_db(), log)
  assert_eq(find_user(1).provide_layer(layer).run_sync(), "ada")
  assert_true(
    find_user(9).provide_layer(layer).run_sync_exit()
    is Failure(Fail(NotFound("user 9"))),
  )
  assert_true(
    find_user(-1).provide_layer(layer).run_sync_exit()
    is Failure(Fail(Invalid(-1))),
  )
  assert_eq(log.lines, ["find 1", "find 9", "find -1"])
}

///|
test "gen: try / catch around bind, block is re-runnable" {
  let mut runs = 0
  let e : @Effect.Effect[String, AppError, AppDeps] = @Effect.gen(g => {
    runs += 1
    let a = g.bind(find_user(1))
    let b = g.bind(find_user(404)) catch {
      NotFound(_) => "nobody"
      e => raise e
    }
    a + "+" + b
  })
  let run : @Effect.Effect[String, AppError, @Effect.NoEnv] = e.provide_layer(
    app_layer(sample_db(), { lines: [], }),
  )
  assert_eq(run.run_sync(), "ada+nobody")
  assert_eq(run.run_sync(), "ada+nobody")
  assert_eq(runs, 2)
}

///|
test "gen: bind_other handles a different error type locally" {
  let other : @Effect.Effect[Int32, OtherError, @Effect.NoEnv] = @Effect.fail(
    Other,
  )
  let e : @Effect.Effect[Int32, AppError, @Effect.NoEnv] = @Effect.gen(g => {
    let n = g.bind_other(other) catch { Other => 5 }
    guard n == 5 else { raise Invalid(n) }
    n + g.bind(@Effect.succeed(1))
  })
  assert_eq(e.run_sync(), 6)
}

///|
test "gen: a block with error type Error is the union of what it binds" {
  let other : @Effect.Effect[Int32, OtherError, AppDeps] = @Effect.fail(Other)
  let e : @Effect.Effect[String, Error, AppDeps] = @Effect.gen(g => {
    let name = g.bind(find_user(2).widen())
    let n = g.bind(other.widen())
    name + n.to_string()
  })
  let run : @Effect.Effect[String, Error, @Effect.NoEnv] = e.provide_layer(
    app_layer(sample_db(), { lines: [], }),
  )
  // The open Error type is matched like a tagged union (catchTag).
  let r = run.run_sync() catch {
    Other => "other"
    NotFound(_) => "not found"
    _ => "?"
  }
  assert_eq(r, "other")
}

///|
test "gen: 100k binds are stack safe" {
  let e : @Effect.Effect[Int32, AppError, @Effect.NoEnv] = @Effect.gen(g => {
    let mut sum = 0
    for i in 0..<100000 {
      sum += g.bind(@Effect.succeed(i % 3))
    }
    sum
  })
  assert_eq(e.run_sync(), 99999)
}

///|
async test "wait: await an effect from a moonbitlang/async task" {
  let e : @Effect.Effect[Int32, AppError, @Effect.NoEnv] = @Effect.gen(g => {
    g.bind(@Effect.sleep(10))
    let xs = g.bind(
      @Effect.all(
        [
          @Effect.succeed(1),
          @Effect.sleep(5).map(fn(_) { 2 }),
          @Effect.succeed(3),
        ],
        concurrency=0,
      ),
    )
    xs.fold(init=0, fn(a, b) { a + b })
  })
  assert_eq(e |> @Async.wait, 6)
  let failing : @Effect.Effect[Int32, AppError, @Effect.NoEnv] = @Effect.sleep(
    1,
  ).flat_map(fn(_) { @Effect.fail(Invalid(1)) })
  let r = @Async.wait(failing) catch {
    Invalid(n) => n
    _ => -1
  }
  assert_eq(r, 1)
}

///|
async test "from_async: a moonbitlang/async task as an effect" {
  let e : @Effect.Effect[Int32, Error, @Effect.NoEnv] = @Async.from_async(async fn() {
    @async.sleep(10)
    7
  })
  assert_eq(e.map(fn(x) { x * 6 }) |> @Async.wait, 42)
  let failing : @Effect.Effect[Int32, Error, @Effect.NoEnv] = @Async.from_async(async fn() {
      @async.sleep(1)
      raise NotFound("task")
    },
  )
  let r = try @Async.wait(failing) catch {
    NotFound(m) => m
    _ => "?"
  } noraise {
    _ => "ok"
  }
  assert_eq(r, "task")
}

///|
async test "interruption cancels the MoonBit task (defer runs)" {
  let mut cleaned = false
  let mut finished = false
  let slow : @Effect.Effect[Int32, Error, @Effect.NoEnv] = @Async.from_async(async fn() {
    defer {
      cleaned = true
    }
    @async.sleep(5000)
    finished = true
    1
  })
  let r = slow.timeout(20) |> @Async.wait
  assert_true(r is None)
  @async.sleep(5)
  assert_true(cleaned)
  assert_false(finished)
}

///|
async test "cancelling the MoonBit task interrupts the fiber" {
  let mut interrupted = false
  let never : @Effect.Effect[Int32, AppError, @Effect.NoEnv] = @Effect.sleep(
      5000,
    )
    .map(fn(_) { 1 })
    .on_interrupt(@Effect.sync(fn() { interrupted = true }))
  let r = @async.with_timeout_opt(20, async fn() { never |> @Async.wait })
  assert_true(r is None)
  @async.sleep(5)
  assert_true(interrupted)
}

///|
async test "fork / join" {
  let e : @Effect.Effect[Int32, AppError, @Effect.NoEnv] = @Effect.gen(g => {
    let fiber = g.bind(@Effect.sleep(5).map(fn(_) { 40 }).fork())
    let two = g.bind(@Effect.succeed(2))
    g.bind(fiber.join()) + two
  })
  assert_eq(e |> @Async.wait, 42)
}
