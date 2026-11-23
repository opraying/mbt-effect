///|
suberror AppError {
  Missing(String)
}

///|
/// The host's task queue: tasks run when the test (the frame loop) says so.
struct Frames {
  tasks : Array[() -> Unit]
}

///|
fn Frames::flush(self : Frames) -> Int32 {
  let mut ran = 0
  while self.tasks.length() > 0 {
    let batch = self.tasks.copy()
    self.tasks.clear()
    for task in batch {
      task()
      ran += 1
    }
  }
  ran
}

///|
fn registry_on(frames : Frames) -> @Atom.Registry {
  @Atom.Registry::make(schedule_task=fn(task) { frames.tasks.push(task) })
}

///|
test "state, derived, subscribe" {
  let count = @Atom.state(1)
  let label = @Atom.state("n")
  let mut computed = 0
  let text = @Atom.derived(get => {
    computed += 1
    "\{get.get(label)}=\{get.get(count) * 2}"
  })
  let frames : Frames = { tasks: [], }
  let registry = registry_on(frames)
  let seen : Array[String] = []
  let stop = registry.subscribe(text, s => seen.push(s), immediate=true)
  assert_eq(seen, ["n=2"])
  registry.set(count, 5)
  registry.update(count, n => n + 1)
  registry.set(label, "k")
  assert_eq(seen, ["n=2", "n=10", "n=12", "k=12"])
  assert_eq(registry.get(text), "k=12")
  // Setting an equal value does not recompute.
  let before = computed
  registry.set(count, 6)
  assert_eq(computed, before)
  stop()
  registry.set(count, 7)
  assert_eq(seen.length(), 4)
  registry.dispose()
}

///|
test "an unobserved atom is dropped on the host's task queue; keep_alive keeps it" {
  let plain = @Atom.state(0)
  let kept = @Atom.state(0).keep_alive()
  let frames : Frames = { tasks: [], }
  let registry = registry_on(frames)
  registry.set(plain, 1)
  registry.set(kept, 1)
  assert_eq(registry.get(plain), 1)
  // Nothing ran yet: the registry asked the host for a task.
  assert_true(frames.tasks.length() > 0)
  assert_true(frames.flush() > 0)
  assert_eq(registry.get(plain), 0)
  assert_eq(registry.get(kept), 1)
  // Mounted, the plain one stays too.
  let unmount = registry.mount(plain)
  registry.set(plain, 2)
  ignore(frames.flush())
  assert_eq(registry.get(plain), 2)
  unmount()
  registry.dispose()
}

///|
test "batch: writes are seen together, a diamond is computed once" {
  let notes = @Atom.state([1, 2, 3]).keep_alive()
  let even = @Atom.derived(get => get.get(notes).filter(n => n % 2 == 0))
  // Reads `notes` directly, then through `even`.
  let summary = @Atom.derived(get => {
    let all = get.get(notes).length()
    "\{get.get(even).length()} of \{all}"
  })
  let registry = @Atom.Registry::make()
  let seen : Array[String] = []
  let stop = registry.subscribe(summary, s => seen.push(s), immediate=true)
  // Outside a batch dependents are recomputed one by one: `summary` runs
  // first with the old `even`, then again.
  registry.set(notes, [1, 2, 3, 4])
  assert_eq(seen, ["1 of 3", "1 of 4", "2 of 4"])
  seen.clear()
  @Atom.batch(fn() { registry.set(notes, [2, 4, 6]) })
  assert_eq(seen, ["3 of 3"])
  seen.clear()
  @Atom.batch(fn() {
    registry.set(notes, [])
    registry.update(notes, all => [..all, 8])
  })
  assert_eq(seen, ["1 of 1"])
  stop()
  registry.dispose()
}

///|
test "writable: a lens over another atom" {
  let celsius = @Atom.state(100.0).keep_alive()
  let fahrenheit : @Atom.Atom[Double, Double] = @Atom.writable(
    get => get.get(celsius) * 9.0 / 5.0 + 32.0,
    fn(ctx, f) { ctx.set(celsius, (f - 32.0) * 5.0 / 9.0) },
  )
  let registry = @Atom.Registry::make()
  assert_eq(registry.get(fahrenheit), 212.0)
  registry.set(fahrenheit, 32.0)
  assert_eq(registry.get(celsius), 0.0)
  registry.dispose()
}

///|
struct Users {
  names : Map[Int32, String]
  mut calls : Int32
}

///|
impl @Effect.ServiceTag for Users with fn service_id() {
  "test/atom/Users"
}

///|
trait HasUsers {
  fn users_cap(Self) -> @Effect.Provided[Users]
}

///|
struct Deps {
  users : @Effect.Provided[Users]
}

///|
impl HasUsers for Deps with fn users_cap(self) {
  self.users
}

///|
fn[R : HasUsers] find(id : Int32) -> @Effect.Effect[String, AppError, R] {
  @Effect.gen(g => {
    let users = g.bind(@Effect.service(HasUsers::users_cap))
    users.calls += 1
    g.bind(@Effect.sleep(1))
    match users.names.get(id) {
      Some(name) => name
      None => raise Missing("user \{id}")
    }
  })
}

///|
async test "runtime: effect atoms and actions run in the services of a layer" {
  let users : Users = { names: { 1: "ada", 2: "grace" }, calls: 0, }
  let layer : @Effect.Layer[Deps, AppError, @Effect.NoEnv] = @Effect.Layer::succeed(
    users,
  ).prove(fn(p) { Deps::{ users: p, } })
  let rt = @Atom.runtime(layer)
  let selected = @Atom.state(1)
  let name = rt.atom(get => find(get.get(selected)))
  let rename = rt.action(fn(arg : (Int32, String), _get) {
    @Effect.gen(g => {
      let users = g.bind(@Effect.service(HasUsers::users_cap))
      users.names[arg.0] = arg.1
      arg.1.length()
    })
  })
  let frames : Frames = { tasks: [], }
  let registry = registry_on(frames)
  let states : Array[String] = []
  let stop = registry.subscribe(
    name,
    fn(r) {
      states.push(
        match r.view() {
          Initial => "initial"
          Success(n) => if r.is_waiting() { "\{n}..." } else { n }
          Failure(Fail(Missing(what)), previous~) =>
            "missing \{what} (was \{previous.unwrap_or("-")})"
          Failure(_, ..) => "defect"
        },
      )
    },
    immediate=true,
  )
  let settle = async fn() {
    for _ in 0..<20 {
      @async.sleep(2)
      ignore(frames.flush())
    }
  }
  settle()
  registry.set(selected, 2)
  settle()
  registry.set(selected, 9)
  settle()
  assert_eq(states, [
    "initial", "ada", "ada...", "grace", "grace...", "missing user 9 (was grace)",
  ])
  // An action: write the argument, read the state of the run.
  let unmount = registry.mount(rename)
  registry.set(rename, (9, "lin"))
  settle()
  assert_true(registry.get(rename).value() is Some(3))
  registry.refresh(name)
  settle()
  assert_eq(states[states.length() - 1], "lin")
  assert_eq(registry.get(name).value(), Some("lin"))
  unmount()
  stop()
  registry.dispose()
}

///|
struct WithRegistry {
  registry : @Effect.Provided[@Atom.Registry]
}

///|
impl @Atom.HasRegistry for WithRegistry with fn registry_cap(self) {
  self.registry
}

///|
test "the registry is a service, found by its id" {
  let count = @Atom.state(41).keep_alive()
  let bump : @Effect.Effect[Int32, AppError, WithRegistry] = @Effect.gen(g => {
    let registry = g.bind(@Atom.registry())
    registry.update(count, n => n + 1)
    registry.get(count)
  })
  let layer : @Effect.Layer[WithRegistry, AppError, @Effect.NoEnv] = @Atom.registry_layer().prove(fn(
      p,
    ) {
      WithRegistry::{ registry: p, }
    },
  )
  assert_eq(bump.provide_layer(layer).run_sync(), 42)
}

///|
async test "effect atom without services; get.result chains atoms" {
  let base : @Atom.Atom[@Atom.AsyncResult[Int32, AppError], @Atom.ReadOnly] = @Atom.effect(_ => {
      @Effect.sleep(1).map(_ => 20)
    },
  )
  let doubled : @Atom.Atom[@Atom.AsyncResult[Int32, AppError], @Atom.ReadOnly] = @Atom.effect(get => {
      get.result(base).map(n => n * 2 + 2)
    },
  )
  let registry = @Atom.Registry::make()
  let unmount = registry.mount(doubled)
  assert_true(registry.get(doubled).view() is Initial)
  @async.sleep(20)
  assert_true(registry.get(doubled).view() is Success(42))
  unmount()
  registry.dispose()
}

///|
#derive(Eq, Hash)
struct CellKey {
  row : Int32
  col : Int32
}

///|
test "family memoizes by MoonBit Eq + Hash; Atom::map and AtomRef local reactivity" {
  let cells = @Atom.family(fn(k : CellKey) {
    @Atom.state(k.row * 10 + k.col).keep_alive()
  })
  let registry = @Atom.Registry::make()
  registry.set(cells({ row: 1, col: 2, }), 99)
  // Fresh struct literal with same fields resolves to the exact same Atom!
  assert_eq(registry.get(cells({ row: 1, col: 2, })), 99)
  let mapped = cells({ row: 1, col: 2, }).map(n => "#\{n}")
  assert_eq(registry.get(mapped), "#99")
  registry.dispose()

  let local_ref = @Atom.AtomRef::make(10)
  let doubled_ref = local_ref.map(n => n * 2)
  let observed : Array[Int32] = []
  let unsub = doubled_ref.subscribe(v => observed.push(v))
  local_ref.set(15)
  local_ref.update(n => n + 6)
  unsub()
  local_ref.set(0)
  assert_eq(observed, [30, 42])
  assert_eq(local_ref.get(), 0)
}

///|
async test "Atom::debounce accepts ToDuration and Provided[Registry] satisfies HasRegistry" {
  // 1. Direct Provided[Registry] satisfies HasRegistry without wrapper struct
  let counter = @Atom.state(10).keep_alive()
  let direct : @Effect.Effect[Int32, AppError, @Effect.Provided[@Atom.Registry]] = @Effect.gen(g => {
      let reg = g.bind(@Atom.registry())
      reg.update(counter, n => n + 32)
      reg.get(counter)
    },
  )
  assert_eq(direct.provide_layer(@Atom.registry_layer()).run_sync(), 42)

  // 2. Atom::debounce with ToDuration ("15 millis" and Duration)
  let input = @Atom.state("a").keep_alive()
  let debounced = input.debounce("15 millis")
  let debounced_dur = input.debounce(@Effect.millis(15))
  let registry = @Atom.Registry::make()
  let seen : Array[String] = []
  let stop1 = registry.subscribe(debounced, v => seen.push(v), immediate=true)
  let stop2 = registry.mount(debounced_dur)
  registry.set(input, "ab")
  registry.set(input, "abc")
  @async.sleep(35)
  assert_eq(registry.get(debounced), "abc")
  assert_eq(registry.get(debounced_dur), "abc")
  assert_eq(seen, ["a", "abc"])
  stop2()
  stop1()
  registry.dispose()
}
