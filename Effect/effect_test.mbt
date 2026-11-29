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
    log("find \{id}").bind(g)
    guard id > 0 else { raise Invalid(id) }
    let db = db().bind(g)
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
    let a = find_user(1).bind(g)
    let b = find_user(404).bind(g) catch {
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
    let n = other.bind_other(g) catch { Other => 5 }
    guard n == 5 else { raise Invalid(n) }
    n + @Effect.succeed(1).bind(g)
  })
  assert_eq(e.run_sync(), 6)
}

///|
test "gen: a block with error type Error is the union of what it binds" {
  let other : @Effect.Effect[Int32, OtherError, AppDeps] = @Effect.fail(Other)
  let e : @Effect.Effect[String, Error, AppDeps] = @Effect.gen(g => {
    let name = find_user(2).widen().bind(g)
    let n = other.widen().bind(g)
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
      sum += @Effect.succeed(i % 3).bind(g)
    }
    sum
  })
  assert_eq(e.run_sync(), 99999)
}

///|
async test "wait: await an effect from a moonbitlang/core/async task" {
  let e : @Effect.Effect[Int32, AppError, @Effect.NoEnv] = @Effect.gen(g => {
    @Effect.sleep(10).bind(g)
    let xs = @Effect.all(
      [
        @Effect.succeed(1),
        @Effect.sleep(5).map(fn(_) { 2 }),
        @Effect.succeed(3),
      ],
      concurrency=0,
    ).bind(g)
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
async test "from_async: a moonbitlang/core/async task as an effect" {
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
    let fiber = @Effect.sleep(5).map(fn(_) { 40 }).fork().bind(g)
    let two = @Effect.succeed(2).bind(g)
    fiber.join().bind(g) + two
  })
  assert_eq(e |> @Async.wait, 42)
}

///|
async test "Duration, ToDuration, provide_one, scoped_one, combinators, and Gen DX" {
  // 1. Duration & ToDuration
  let d1 = @Effect.millis(500) + @Effect.seconds(1)
  assert_eq(d1, @Effect.millis(1500))
  assert_eq(@Effect.Duration::parse("1500 millis"), Some(d1))
  assert_eq(@Effect.Duration::parse("not a duration"), None)
  assert_eq(@Effect.Duration::from_iso("PT2S"), Some(@Effect.seconds(2)))
  // ToDuration polymorphic calls: Int, Duration, String
  let sleep_ok : @Effect.Effect[Int32, AppError, @Effect.NoEnv] = @Effect.gen(g => {
    @Effect.sleep(1).bind(g)
    @Effect.sleep(@Effect.millis(1)).bind(g)
    @Effect.sleep("1 millis").bind(g)
    7
  })
  assert_eq(sleep_ok |> @Async.wait, 7)

  // 2. provide_one & scoped_one
  let read_one : @Effect.Effect[String, AppError, @Effect.Provided[Db]] = @Effect.service(fn(
      p : @Effect.Provided[Db],
    ) {
      p
    },
  ).map(fn(d) { d.users.get(2).unwrap_or("?") })
  assert_eq(read_one.provide_one(sample_db()).run_sync(), "grace")

  let lifecycle : Array[String] = []
  let scoped1 : @Effect.Effect[Int32, AppError, @Effect.Provided[@Effect.Scope]] = @Effect.gen(g => {
      @Effect.add_finalizer(
        @Effect.sync(fn() { lifecycle.push("scope-closed") }),
      ).bind(g)
      lifecycle.push("in-scope")
      10
    },
  )
  assert_eq(scoped1.scoped_one().run_sync(), 10)
  assert_eq(lifecycle, ["in-scope", "scope-closed"])

  // 3. for_each, all2, all3, result, option, catch_if, or_else_succeed
  let doubled : @Effect.Effect[Array[Int32], AppError, @Effect.NoEnv] = @Effect.for_each(
    [1, 2, 3, 4],
    fn(x) { @Effect.succeed(x * 2) },
  )
  assert_eq(doubled.run_sync(), [2, 4, 6, 8])

  let tup2 : @Effect.Effect[(Int32, String), AppError, @Effect.NoEnv] = @Effect.all2(
    @Effect.succeed(42),
    @Effect.succeed("ok"),
  )
  assert_eq(tup2.run_sync(), (42, "ok"))

  let tup3 : @Effect.Effect[(Int32, String, Bool), AppError, @Effect.NoEnv] = @Effect.all3(
    @Effect.succeed(1),
    @Effect.succeed("two"),
    @Effect.succeed(true),
  )
  assert_eq(tup3.run_sync(), (1, "two", true))

  let failing : @Effect.Effect[Int32, AppError, @Effect.NoEnv] = @Effect.fail(
    Invalid(9),
  )
  let as_res : @Effect.Effect[Result[Int32, AppError], AppError, @Effect.NoEnv] = failing.result()
  assert_true(as_res.run_sync() is Err(Invalid(9)))
  let as_opt : @Effect.Effect[Int32?, AppError, @Effect.NoEnv] = failing.option()
  assert_eq(as_opt.run_sync(), None)
  let ok_opt : @Effect.Effect[Int32?, AppError, @Effect.NoEnv] = (
    @Effect.succeed(5) : @Effect.Effect[Int32, AppError, @Effect.NoEnv]).option()
  assert_eq(ok_opt.run_sync(), Some(5))

  let caught_if = failing.catch_if(fn(e) { e is Invalid(n) && n == 9 }, fn(_) {
    @Effect.succeed(99)
  })
  assert_eq(caught_if.run_sync(), 99)
  let fallback_val : @Effect.Effect[Int32, @Effect.NoError, @Effect.NoEnv] = failing.or_else_succeed(fn() {
      123
    },
  )
  assert_eq(fallback_val.run_sync(), 123)

  // 4. Gen::{widen, try_widen, unwrap_option}
  fn check_even(n : Int32) -> Int32 raise OtherError {
    if n % 2 == 0 {
      n
    } else {
      raise Other
    }
  }

  let widened : @Effect.Effect[Int32, Error, @Effect.NoEnv] = @Effect.gen(g => {
    let a = (
      @Effect.succeed(20) : @Effect.Effect[Int32, AppError, @Effect.NoEnv]).bind_other(
      g,
    )
    let b = g.try_widen(() => check_even(12))
    let c = g.unwrap_option(Some(10), fn() -> Error { NotFound("opt") })
    a + b + c
  })
  let widened_val = try widened.run_sync() catch {
    _ => -1
  } noraise {
    v => v
  }
  assert_eq(widened_val, 42)

  let none_fail : @Effect.Effect[Int32, AppError, @Effect.NoEnv] = @Effect.gen(g => {
    g.unwrap_option((None : Int32?), fn() { NotFound("empty") })
  })
  assert_true(none_fail.run_sync_exit() is Failure(Fail(NotFound("empty"))))
}

///|
test "Phase 6: match_, match_effect, match_cause, match_cause_effect, catch_cause, catch_defect, Exit & Cause" {
  // 1. Effect::match_ & Effect::match_effect
  let ok_eff : @Effect.Effect[Int32, AppError, @Effect.NoEnv] = @Effect.succeed(
    21,
  )
  let err_eff : @Effect.Effect[Int32, AppError, @Effect.NoEnv] = @Effect.fail(
    NotFound("k"),
  )
  let m1 : @Effect.Effect[String, @Effect.NoError, @Effect.NoEnv] = ok_eff.match_(
    on_failure=_ => "err",
    on_success=v => "ok:\{v * 2}",
  )
  let m2 : @Effect.Effect[String, @Effect.NoError, @Effect.NoEnv] = err_eff.match_(
    on_failure=e => {
      match e {
        NotFound(k) => "missing:\{k}"
        Invalid(n) => "invalid:\{n}"
      }
    },
    on_success=v => "ok:\{v}",
  )
  assert_eq(m1.run_sync(), "ok:42")
  assert_eq(m2.run_sync(), "missing:k")

  let me : @Effect.Effect[Int32, AppError, @Effect.NoEnv] = err_eff.match_effect(
    on_failure=_ => @Effect.succeed(99),
    on_success=v => @Effect.succeed(v),
  )
  assert_eq(me.run_sync(), 99)

  // 2. match_cause, match_cause_effect, catch_cause, catch_defect, tap_cause, tap_defect
  let die_eff : @Effect.Effect[Int32, AppError, @Effect.NoEnv] = @Effect.die(
    "kaboom",
  )
  let mc : @Effect.Effect[String, @Effect.NoError, @Effect.NoEnv] = die_eff.match_cause(
    on_failure=c => {
      c.match_(on_fail=_ => "fail", on_die=d => "die:" + d.message(), on_interrupt=() => {
        "interrupt"
      })
    },
    on_success=v => "ok:\{v}",
  )
  assert_eq(mc.run_sync(), "die:kaboom")

  let tapped_causes : Array[String] = []
  let mut tapped_defect = ""
  let rec : @Effect.Effect[Int32, AppError, @Effect.NoEnv] = die_eff
    .tap_cause(c => {
      @Effect.sync(fn() {
        tapped_causes.push(c.die_option().unwrap().message())
      })
    })
    .tap_defect(d => @Effect.sync(fn() { tapped_defect = d.message() }))
    .catch_defect(d => @Effect.succeed(d.message().length()))
  assert_eq(rec.run_sync(), 6)
  assert_eq(tapped_causes, ["kaboom"])
  assert_eq(tapped_defect, "kaboom")

  let cc : @Effect.Effect[Int32, AppError, @Effect.NoEnv] = @Effect.fail_cause(
    Fail(Invalid(7)),
  ).catch_cause(c => {
    match c {
      Fail(Invalid(n)) => @Effect.succeed(n * 10)
      _ => @Effect.succeed(-1)
    }
  })
  assert_eq(cc.run_sync(), 70)

  let mce : @Effect.Effect[Int32, AppError, @Effect.NoEnv] = die_eff.match_cause_effect(
    on_failure=c => {
      if c.is_die() {
        @Effect.succeed(7)
      } else {
        @Effect.succeed(0)
      }
    },
    on_success=v => @Effect.succeed(v),
  )
  assert_eq(mce.run_sync(), 7)

  // 3. Exit & Cause helpers
  let s : @Effect.Exit[Int32, AppError] = @Effect.Exit::succeed(10)
  assert_true(s.is_success())
  assert_false(s.is_failure())
  assert_eq(s.to_option(), Some(10))
  assert_eq(s.map(x => x + 5).to_option(), Some(15))
  assert_eq(s.match_(on_failure=_ => -1, on_success=x => x + 1), 11)
  let f : @Effect.Exit[Int32, AppError] = @Effect.Exit::fail(Invalid(3))
  assert_true(f.is_failure())
  assert_eq(f.to_option(), None)
  assert_true(f.cause_option() is Some(Fail(Invalid(3))))
  assert_true(f.to_result() is Err(Fail(Invalid(3))))
}

///|
test "Phase 6: option_gen, result_gen, and Option/Result/Exit inside @Effect.gen" {
  // option_gen: happy path & short-circuit
  let o1 = @Effect.option_gen(g => {
    let a = Some(20) |> @Effect.bind_opt(g)
    let b = g[Some(22)]
    a + b
  })
  assert_eq(o1, Some(42))

  let o2 = @Effect.option_gen(g => {
    let a = g[Some(1)]
    let b : Int32 = g[(None : Int32?)]
    a + b
  })
  assert_eq(o2, None)

  // result_gen: happy path, error adaptation, and short-circuit
  let r1 : Result[Int32, AppError] = @Effect.result_gen(g => {
    let a : Int32 = (Ok(10) : Result[Int32, AppError]) |> @Effect.bind_res(g)
    let b : Int32 = (Ok(32) : Result[Int32, OtherError])
      |> @Effect.bind_res_map(g, _ => NotFound("other"))
    a + b
  })
  assert_true(r1 is Ok(42))

  let r2 : Result[Int32, AppError] = @Effect.result_gen(g => {
    let a = g[(Ok(10) : Result[Int32, AppError])]
    let b = (Err(Other) : Result[Int32, OtherError])
      |> @Effect.bind_res_map(g, _ => Invalid(99))
    a + b
  })
  assert_true(r2 is Err(Invalid(99)))

  // Yielding Result, Option, Exit inside @Effect.gen
  let eff : @Effect.Effect[Int32, AppError, @Effect.NoEnv] = @Effect.gen(g => {
    let a = (Ok(20) : Result[Int32, AppError]) |> @Effect.bind_result(g)
    let b = Some(12) |> @Effect.bind_option(g, fn() { NotFound("b") })
    let c = @Effect.Exit::succeed(10) |> @Effect.bind_exit(g)
    a + b + c
  })
  assert_eq(eff.run_sync(), 42)

  let no_elem : @Effect.Effect[Int32?, @Effect.NoError, @Effect.NoEnv] = @Effect.gen(g => {
      (None : Int32?) |> @Effect.bind_some(g)
    },
  ).catch_no_such_element()
  assert_eq(no_elem.run_sync(), None)
}

///|
impl HasDb for @Effect.Provided[Db] with fn db_cap(self) {
  self
}

///|
struct MockSvc {
  ok : () -> @Effect.Effect[Int32, AppError, @Effect.NoEnv]
  unimpl : () -> @Effect.Effect[Int32, AppError, @Effect.NoEnv]
}

///|
impl @Effect.ServiceTag for MockSvc with fn service_id() {
  "test/MockSvc"
}

///|
trait HasMockSvc {
  fn mock_svc_cap(Self) -> @Effect.Provided[MockSvc]
}

///|
impl HasMockSvc for @Effect.Provided[MockSvc] with fn mock_svc_cap(self) {
  self
}

///|
#warnings("-unused_field")
struct MockPartial {
  ok : () -> @Effect.Effect[Int32, AppError, @Effect.NoEnv]
}

///|
async test "Phase 6: Layer::{sync, gen, scoped_gen_one, unwrap, fresh, tap, catch_, launch, mock} & MemoMap" {
  let mut builds = 0
  let mut tapped_n = 0
  let base_layer : @Effect.Layer[@Effect.Provided[Db], AppError, @Effect.NoEnv] = @Effect.Layer::gen(g => {
      let n = @Effect.sync(fn() {
        builds += 1
        builds
      }).bind(g)
      { users: { 1: "build-\{n}" }, }
    },
  )
  let counter_layer = base_layer.tap(d => {
    @Effect.sync(fn() { tapped_n = d.users.length() })
  })

  // Shared memoization within a build vs Layer::fresh
  let memo = @Effect.MemoMap::make_unsafe()
  let first_ctx : @Effect.Effect[
    (String, String),
    AppError,
    @Effect.Provided[@Effect.Scope],
  ] = @Effect.gen(g => {
    let a = counter_layer.build_with_memo_map(memo).bind(g)
    let b = counter_layer.build_with_memo_map(memo).bind(g)
    let fresh_memo : @Effect.MemoMap = @Effect.MemoMap::make().bind(g)
    let child_memo : @Effect.MemoMap = fresh_memo.fork().bind(g)
    ignore(child_memo)
    (a.users.get(1).unwrap_or(""), b.users.get(1).unwrap_or(""))
  })
  assert_eq(first_ctx.scoped_one().run_sync(), ("build-1", "build-1"))
  assert_eq(builds, 1)
  assert_eq(tapped_n, 1)

  let fresh_db : @Effect.Effect[String, AppError, @Effect.NoEnv] = db()
    .map(d => d.users.get(1).unwrap_or(""))
    .provide_layer(counter_layer.fresh())
  assert_eq(fresh_db.run_sync(), "build-2")

  // Layer::catch_ and Layer::unwrap
  let mut err_seen = false
  let recovered_layer : @Effect.Layer[
    @Effect.Provided[Db],
    AppError,
    @Effect.NoEnv,
  ] = @Effect.Layer::unwrap(
      @Effect.succeed(@Effect.Layer::fail(Invalid(1))).map(l => l),
    )
    .tap_error(_ => @Effect.sync(fn() { err_seen = true }))
    .catch_(_ => @Effect.Layer::succeed({ users: { 1: "fallback" }, }))

  let got = db()
    .map(d => d.users.get(1).unwrap_or(""))
    .provide_layer(recovered_layer)
    .run_sync()
  assert_eq(got, "fallback")
  assert_true(err_seen)

  // Layer::scoped_gen_one + Layer::launch + interruption cleanup
  let mut daemon_started = false
  let mut daemon_cleaned = false
  let daemon_layer : @Effect.Layer[
    @Effect.Provided[Log],
    AppError,
    @Effect.NoEnv,
  ] = @Effect.Layer::scoped_gen_one(g => {
    daemon_started = true
    @Effect.add_finalizer(@Effect.sync(fn() { daemon_cleaned = true })).bind(g)
    { lines: [], }
  })
  let launched_test : @Effect.Effect[Unit, AppError, @Effect.NoEnv] = @Effect.gen(g => {
      let fiber : @Effect.Fiber[Unit, AppError] = daemon_layer
        .launch()
        .fork()
        .bind(g)
      @Effect.sleep(10).bind(g)
      fiber.interrupt().bind(g)
    },
  )
  launched_test |> @Async.wait
  assert_true(daemon_started)
  assert_true(daemon_cleaned)

  // Layer::mock: implemented method succeeds, unimplemented method dies
  let mock_partial : MockPartial = { ok: fn() { @Effect.succeed(42) }, }
  let mock_layer : @Effect.Layer[
    @Effect.Provided[MockSvc],
    AppError,
    @Effect.NoEnv,
  ] = @Effect.Layer::mock(mock_partial)
  let mock_ok : @Effect.Effect[Int32, AppError, @Effect.Provided[MockSvc]] = @Effect.service(
    HasMockSvc::mock_svc_cap,
  ).flat_map(s => (s.ok)().relax())
  assert_eq(mock_ok.provide_layer(mock_layer).run_sync(), 42)

  let mock_missing : @Effect.Effect[Int32, AppError, @Effect.Provided[MockSvc]] = @Effect.service(
    HasMockSvc::mock_svc_cap,
  ).flat_map(s => (s.unimpl)().relax())
  assert_true(
    mock_missing.provide_layer(mock_layer).run_sync_exit() is Failure(Die(_)),
  )
}

///|
test "Effect: Phase 8 generated Duration methods and nanosecond constructors" {
  let d = @Effect.Duration::nanos(5_000_000L)
  assert_true(d.is_positive())
  assert_eq(d.is_negative(), false)
  let neg = d.negate()
  assert_true(neg.is_negative())
  assert_true(neg.abs() == d)
  assert_eq(@Effect.duration_to_nanos_unsafe(d), 5_000_000L)
  let us = @Effect.Duration::micros(2500L)
  assert_eq(@Effect.duration_to_nanos_unsafe(us), 2_500_000L)
}

///|
async test "Effect: typed Effect::fork_scoped interrupts background fiber on Scope exit" {
  let mut started = false
  let mut interrupted = false
  let scoped_prog : @Effect.Effect[Unit, @Effect.NoError, @Effect.ScopeOnly] = @Effect.gen(g => {
      let bg : @Effect.Effect[Unit, @Effect.NoError, @Effect.ScopeOnly] = @Effect.sync(fn() {
            started = true
          },
        )
        .flat_map(fn(_) { @Effect.sleep(@Effect.Duration::seconds(30)) })
        .on_interrupt(@Effect.sync(fn() { interrupted = true }))
      ignore(bg.fork_scoped().bind(g))
      @Effect.sleep(@Effect.Duration::millis(20)).bind(g)
    },
  )
  scoped_prog.scoped() |> @Async.wait
  assert_true(started)
  assert_true(interrupted)
}

///|
async test "Effect::gen zero-box Driver handles 0-step, multi-step loop, heterogeneous catch, nested gen, and concurrent replay" {
  // 0-step gen (no bind calls)
  let zero_step : @Effect.Effect[Int32, AppError, @Effect.NoEnv] = @Effect.gen(_g => {
    99
  })
  assert_eq(zero_step.run_sync(), 99)

  // Multi-step loop + heterogeneous error recovery + Unit bind + nested gen
  let multi : @Effect.Effect[Int32, AppError, @Effect.NoEnv] = @Effect.gen(g => {
    let mut sum : Int32 = 0
    for i in 1..<=50 {
      sum = sum + @Effect.succeed(i).bind(g)
    }
    @Effect.unit().bind(g)
    let recovered : Int32 = g.bind_other(@Effect.fail(NotFound("x"))) catch {
      NotFound(_) => 100
      _ => -1
    }
    let nested_eff : @Effect.Effect[Int32, AppError, @Effect.NoEnv] = @Effect.gen(g2 => {
        let a = @Effect.succeed(7).bind(g2)
        let b = @Effect.sleep(1).map(fn(_) { 8 }).bind(g2)
        a + b
      },
    )
    let nested = nested_eff.bind(g)
    sum + recovered + nested
  })
  // 1..50 = 1275, + 100 + 15 = 1390
  assert_eq(multi |> @Async.wait, 1390)

  // Concurrent replay of the same Effect instance across parallel fibers
  let parallel = @Effect.all([multi, multi, multi], concurrency=3)
    |> @Async.wait
  assert_eq(parallel, [1390, 1390, 1390])
}

///|
async test "Effect::fork_detach and Effect::ignore_ work with typed channels" {
  let failing : @Effect.Effect[Int32, AppError, @Effect.NoEnv] = @Effect.fail(
    NotFound("missing"),
  )
  let ignored : @Effect.Effect[Unit, @Effect.NoError, @Effect.NoEnv] = failing.ignore_()
  ignored.run_sync()

  let detached_prog : @Effect.Effect[Int32, @Effect.NoError, @Effect.NoEnv] = @Effect.gen(g => {
      let fib = @Effect.succeed(42).fork_detach(start_immediately=true).bind(g)
      fib.join().bind(g)
    },
  )
  assert_eq(detached_prog |> @Async.wait, 42)
}

///|
#module("effect/Effect")
extern "js" fn ffi_raw_js_fail_effect(e : @ffi.Js) -> @ffi.Js = "fail"

///|
extern "js" fn ffi_make_type_error(msg : String) -> @ffi.Js =
  #| (msg) => new TypeError(msg)

///|
extern "js" fn ffi_make_plain_obj() -> @ffi.Js =
  #| () => ({ customCode: 42, message: "plain js boom" })

///|
async test "Error-channel soundness: raw JS failures are normalized to UpstreamError cleanly" {
  let raw_err_eff : @Effect.Effect[Unit, Error, @Effect.NoEnv] = @Effect.unsafe_from_js(
    ffi_raw_js_fail_effect(ffi_make_type_error("raw js boom")),
  )
  let plain_obj_eff : @Effect.Effect[Unit, Error, @Effect.NoEnv] = @Effect.unsafe_from_js(
    ffi_raw_js_fail_effect(ffi_make_plain_obj()),
  )
  let wait_msg = try {
    raw_err_eff |> @Async.wait
    "unexpected ok"
  } catch {
    e => e.to_string()
  }
  assert_true(wait_msg.contains("raw js boom"))

  let gen_eff : @Effect.Effect[String, @Effect.NoError, @Effect.NoEnv] = @Effect.gen(g => {
      try {
        plain_obj_eff.bind_other(g)
        "ok"
      } catch {
        e => e.to_string()
      }
    },
  )
  let gen_msg = gen_eff.run_sync()
  assert_true(gen_msg.contains("plain js boom"))

  let catch_msg = raw_err_eff
    .decode_error_to_upstream()
    .map(fn(_) { "ok" })
    .catch_(fn(
      e : Error,
    ) -> @Effect.Effect[String, @Effect.NoError, @Effect.NoEnv] {
      @Effect.succeed(e.to_string())
    })
    .run_sync()
  assert_true(catch_msg.contains("raw js boom"))
}

///|
fn ffi_cast_error(e : @ffi.Js) -> Error = "%identity"

///|
async test "Error-channel soundness: from_js_error, Async.from_async, and Layer::decode_error_to_upstream across all combinators" {
  let eff : @Effect.Effect[Int32, Error, @Effect.NoEnv] = @Effect.from_js_error(
    ffi_raw_js_fail_effect(ffi_make_type_error("mid-pipeline js boom")),
  )
  // 1. catch_
  let catch_s = eff
    .map(fn(x) { x.to_string() })
    .catch_(fn(
      e : Error,
    ) -> @Effect.Effect[String, @Effect.NoError, @Effect.NoEnv] {
      @Effect.succeed(e.to_string())
    })
    .run_sync()
  assert_true(catch_s.contains("mid-pipeline js boom"))

  // 2. map_error + tap_error
  let tapped : Array[String] = []
  let me_s = eff
    .map(fn(x) { x.to_string() })
    .tap_error(fn(e : Error) -> @Effect.Effect[Unit, Error, @Effect.NoEnv] {
      tapped.push(e.to_string())
      @Effect.succeed(())
    })
    .map_error(fn(e : Error) -> String { "mapped:" + e.to_string() })
    .catch_(fn(
      s : String,
    ) -> @Effect.Effect[String, @Effect.NoError, @Effect.NoEnv] {
      @Effect.succeed(s)
    })
    .run_sync()
  assert_true(me_s.contains("mapped:") && me_s.contains("mid-pipeline js boom"))
  assert_true(
    tapped.length() == 1 && tapped[0].contains("mid-pipeline js boom"),
  )

  // 3. result & exit & match_
  let res_eff : @Effect.Effect[
    Result[Int32, Error],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = eff.result()
  let res_s = match res_eff.run_sync() {
    Ok(_) => "unexpected ok"
    Err(e) => e.to_string()
  }
  assert_true(res_s.contains("mid-pipeline js boom"))

  let exit_eff : @Effect.Effect[
    @Effect.Exit[Int32, Error],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = eff.exit()
  let exit_s = match exit_eff.run_sync() {
    Failure(Fail(e)) => e.to_string()
    _ => "unexpected"
  }
  assert_true(exit_s.contains("mid-pipeline js boom"))

  let match_s : String = (
    eff.match_(on_failure=fn(e : Error) { "match:" + e.to_string() }, on_success=fn(
      v,
    ) {
      v.to_string()
    }) : @Effect.Effect[String, @Effect.NoError, @Effect.NoEnv]).run_sync()
  assert_true(
    match_s.contains("match:") && match_s.contains("mid-pipeline js boom"),
  )

  // 4. sandbox & flip
  let sb_s : String = eff
    .sandbox()
    .map(fn(v) { v.to_string() })
    .catch_(fn(
      c : @Effect.Cause[Error],
    ) -> @Effect.Effect[String, @Effect.NoError, @Effect.NoEnv] {
      match c {
        Fail(e) => @Effect.succeed("sandbox:" + e.to_string())
        _ => @Effect.succeed("other")
      }
    })
    .run_sync()
  assert_true(
    sb_s.contains("sandbox:") && sb_s.contains("mid-pipeline js boom"),
  )

  let flip_msg = match eff.flip().run_sync_exit() {
    Success(e) => e.to_string()
    Failure(_) => "unexpected failure"
  }
  assert_true(flip_msg.contains("mid-pipeline js boom"))

  // 5. Async.from_async rejecting with raw JS Error wrapped into Error
  let async_raw : @Effect.Effect[Int32, Error, @Effect.NoEnv] = @Async.from_async(async fn() {
      @async.sleep(0)
      raise ffi_cast_error(ffi_make_plain_obj())
    },
  )
  let waited_async_msg = async_raw
    .map(fn(x) { x.to_string() })
    .catch_(fn(
      e : Error,
    ) -> @Effect.Effect[String, @Effect.NoError, @Effect.NoEnv] {
      @Effect.succeed("async:" + e.to_string())
    })
    |> @Async.wait
  assert_true(
    waited_async_msg.contains("async:") &&
    waited_async_msg.contains("plain js boom"),
  )

  // 6. Layer::decode_error_to_upstream
  let raw_fail_layer : @Effect.Layer[@Effect.NoEnv, @ffi.Js, @Effect.NoEnv] = @Effect.Layer::fail(
    ffi_make_type_error("layer js boom"),
  )
  let raw_layer : @Effect.Layer[@Effect.NoEnv, Error, @Effect.NoEnv] = @Effect.unsafe_layer_from_js(
    raw_fail_layer,
  ).decode_error_to_upstream()
  let layer_msg = @Effect.succeed("ok")
    .provide_layer(raw_layer)
    .catch_(fn(
      e : Error,
    ) -> @Effect.Effect[String, @Effect.NoError, @Effect.NoEnv] {
      @Effect.succeed("layer:" + e.to_string())
    })
    .run_sync()
  assert_true(
    layer_msg.contains("layer:") && layer_msg.contains("layer js boom"),
  )
}
