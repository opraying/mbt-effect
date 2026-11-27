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
    let users = @Effect.service(HasUsers::users_cap).bind(g)
    users.calls += 1
    @Effect.sleep(1).bind(g)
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
      let users = @Effect.service(HasUsers::users_cap).bind(g)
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
    let registry = @Atom.registry().bind(g)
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
      let reg = @Atom.registry().bind(g)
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

///|
extern "js" fn ffi_test_serializable_opts_int(
  key : String,
  schema : @Schema.Schema[Int32, Int32],
) -> @Atom.AtomOptionsHandle =
  #| (key, schema) => ({ key, schema })

///|
extern "js" fn ffi_test_cast_atom(
  ser : @Atom.AtomSerializableOut,
) -> @Atom.Atom[Int32, Int32] =
  #| (a) => a

///|
async test "Atom: modify/set/update, fn_sync, with_equality, map_result, stream, Reactivity, and Hydration" {
  // 1. Atom::set, Atom::update, Atom::modify in Effect with HasRegistry
  let count = @Atom.state(10).keep_alive()
  let mut_prog : @Effect.Effect[
    (Int32, Int32),
    @Effect.NoError,
    @Effect.Provided[@Atom.Registry],
  ] = @Effect.gen(g => {
    count.set(20).bind(g)
    count.update(fn(n) { n + 5 }).bind(g)
    let prev = count.modify(fn(n) { (n, n * 2) }).bind(g)
    let curr = count.get().bind(g)
    (prev, curr)
  })
  assert_eq(mut_prog.provide_layer(@Atom.registry_layer()).run_sync(), (25, 50))

  // 2. fn_sync: None before call -> Some(val) after write, reading another atom via FnContext
  let factor = @Atom.state(3).keep_alive()
  let multiply : @Atom.Atom[Int32?, Int32] = @Atom.fn_sync(fn(x, ctx) {
    x * ctx.get(factor)
  })
  let reg = @Atom.Registry::make()
  let unmount_fn = reg.mount(multiply)
  assert_eq(reg.get(multiply), None)
  reg.set(multiply, 14)
  assert_eq(reg.get(multiply), Some(42))
  unmount_fn()

  // 3. Atom::with_equality skips notification when predicate says equal
  let parity = @Atom.state(2)
    .keep_alive()
    .with_equality(fn(a, b) { a % 2 == b % 2 })
  let mut parity_hits = 0
  let stop_p = reg.subscribe(parity, fn(_) { parity_hits += 1 })
  reg.set(parity, 4) // same parity -> skipped
  assert_eq(parity_hits, 0)
  reg.set(parity, 5) // different parity -> fires
  assert_eq(parity_hits, 1)
  stop_p()

  // 4. Atom::stream + Atom::map_result
  let stream_atom : @Atom.Atom[
    @Atom.AsyncResult[Int32, @Effect.NoError],
    @Atom.ReadOnly,
  ] = @Atom.Atom::stream(fn(_) { @Stream.Stream::from_array([10, 20, 21]) })
  let mapped_res = stream_atom.map_result(fn(n) { n * 2 })
  let unmount_st = reg.mount(mapped_res)
  @async.sleep(10)
  assert_eq(reg.get(mapped_res).value(), Some(42))
  unmount_st()
  reg.dispose()

  // 5. Reactivity: reactivity_layer, reactivity_query + Dequeue::take_value, reactivity_mutation, reactivity_invalidate
  let mut version = 1
  let react_prog : @Effect.Effect[
    (Bool, Int32, Int32, Int32),
    @Effect.NoError,
    @Effect.Provided[@Atom.Reactivity],
  ] = @Effect.gen(g => {
    let mut invalidations = 0
    let scoped_q : @Effect.Effect[
      (Bool, Int32, Int32),
      @Effect.NoError,
      @Effect.WithScope[@Effect.Provided[@Atom.Reactivity]],
    ] = @Effect.gen(gs => {
      let q = @Atom.reactivity_query(@Effect.sync(fn() { version }), ["items"]).bind(
        gs,
      )
      let has_cap = q.capacity() > 0.0
      let v1 : Int32 = q.take_value().bind(gs)
      let r = @Atom.reactivity().bind(gs)
      let _unsub = r.register_unsafe(["items"], fn() { invalidations += 1 })
      let _ = @Atom.reactivity_mutation(
        @Effect.sync(fn() {
          version = 2
          version
        }),
        ["items"],
      ).bind(gs)
      let v2 : Int32 = q.take_value().bind(gs)
      @Atom.reactivity_invalidate(["items"]).bind(gs)
      (has_cap, v1, v2)
    })
    let (has_cap, v1, v2) = scoped_q.scoped_with_env().bind(g)
    (has_cap, v1, v2, invalidations)
  })
  assert_eq(
    react_prog.provide_layer(@Atom.reactivity_layer()) |> @Async.wait,
    (true, 1, 2, 2),
  )

  // 6. Hydration round-trip across two registries
  let ser_atom = ffi_test_cast_atom(
    @Atom.serializable(
      @Atom.state(0).keep_alive(),
      ffi_test_serializable_opts_int("counter-k1", @Schema.int()),
    ),
  )
  let src_reg = @Atom.Registry::make()
  src_reg.set(ser_atom, 77)
  let dehydrated = @Atom.hydration_dehydrate(src_reg)
  let vals = @Atom.hydration_to_values(dehydrated)
  assert_eq(vals.length(), 1)
  assert_eq(vals[0].key(), "counter-k1")
  let dst_reg = @Atom.Registry::make()
  @Atom.hydration_hydrate(dst_reg, dehydrated)
  assert_eq(dst_reg.get(ser_atom), 77)
  src_reg.dispose()
  dst_reg.dispose()
}

///|
test "Atom: is_lazy, idle_ttl_millis, equals_value, and Registry::node_count" {
  let s = @Atom.state(10)
  let lazy_atom = @Atom.set_lazy(s, true)
  assert_true(lazy_atom.is_lazy())
  assert_true(@Atom.set_lazy(s, false).is_lazy() == false)

  let ttl_atom = @Atom.set_idle_ttl(s, @Effect.Duration::millis(500))
  assert_eq(ttl_atom.idle_ttl_millis(), Some(500.0))

  let parity_atom = s.with_equality(fn(a, b) { a % 2 == b % 2 })
  assert_true(parity_atom.equals_value(2, 4))
  assert_false(parity_atom.equals_value(2, 3))

  let reg = @Atom.Registry::make()
  assert_eq(reg.get(s), 10)
  assert_true(reg.node_count() >= 1)
  reg.dispose()
}

///|
#external
priv type TestPropHost

///|
extern "js" fn ffi_test_prop_host(count : Int32) -> TestPropHost =
  #| (count) => ({ count })

///|
test "Atom: fn_, reset, interrupt, initial_value_target, label, optimistic, read, window_focus_signal, prop, Reactivity::make" {
  let frames : Frames = { tasks: [], }
  let reg = registry_on(frames)

  let action : @Atom.Atom[
    @Atom.AsyncResult[Int32, @Effect.NoError],
    @Atom.FnArg[Int32],
  ] = @Atom.fn_(
    fn(
      n : Int32,
      _ctx,
    ) -> @Effect.Effect[Int32, @Effect.NoError, @Effect.NoEnv] {
      @Effect.succeed(n * 2)
    },
    initial_value=5,
    concurrent=false,
  )
  assert_eq(reg.get(action).value(), Some(5))
  reg.set(action, @Atom.FnArg::Call(7))
  assert_eq(reg.get(action).value(), Some(14))
  reg.set(action, @Atom.reset())
  assert_eq(reg.get(action).value(), Some(5))
  let pending_action : @Atom.Atom[
    @Atom.AsyncResult[Int32, @Effect.NoError],
    @Atom.FnArg[Int32],
  ] = @Atom.fn_(fn(
    _n : Int32,
    _ctx,
  ) -> @Effect.Effect[Int32, @Effect.NoError, @Effect.NoEnv] {
    @Effect.never()
  })
  reg.set(pending_action, @Atom.FnArg::Call(1))
  reg.set(pending_action, @Atom.interrupt())
  assert_true(reg.get(pending_action).is_failure())

  let base = @Atom.state(21)
  assert_true(base.initial_value_target() is None)
  assert_true(base.label() is None)
  let labeled = base.with_label("counter")
  match labeled.label() {
    Some((name, _stack)) => assert_eq(name, "counter")
    None => fail("expected atom label")
  }

  let opt : @Atom.Atom[
    Int32,
    @Atom.Atom[@Atom.AsyncResult[Int32, @Effect.NoError], @Atom.ReadOnly],
  ] = base.optimistic()
  assert_eq(reg.get(opt), 21)
  let tr : @Atom.Atom[@Atom.AsyncResult[Int32, @Effect.NoError], @Atom.ReadOnly] = @Atom.effect(fn(
      _g,
    ) {
      @Effect.succeed(99)
    },
  )
  reg.set(opt, tr)
  assert_eq(reg.get(opt), 21)

  let read_via = @Atom.derived(fn(get) { base.read(get) + 1 })
  assert_eq(reg.get(read_via), 22)

  let focus = @Atom.window_focus_signal()
  assert_true(reg.get(focus) >= 0)

  let host_ref = @Atom.AtomRef::make(ffi_test_prop_host(3))
  let prop_ref : @Atom.AtomRef[Int32] = host_ref.prop("count")
  assert_eq(prop_ref.get(), 3)
  prop_ref.set(8)
  assert_eq(prop_ref.get(), 8)

  let reactivity : @Atom.Reactivity = (
    @Atom.Reactivity::make() :
    @Effect.Effect[@Atom.Reactivity, @Effect.NoError, @Effect.NoEnv]).run_sync()
  let _ : Unit = (
    reactivity.invalidate(["item"]) :
    @Effect.Effect[Unit, @Effect.NoError, @Effect.NoEnv]).run_sync()

  reg.dispose()
}

///|
test "AtomRegistry: BatchPhase, batch_state, consume_skip_initial_run, nodes, modify, callbacks, serializable, schedulers" {
  assert_eq(@Atom.BatchPhase::Disabled.to_int32(), 0)
  assert_eq(@Atom.BatchPhase::Collect.to_int32(), 1)
  assert_eq(@Atom.BatchPhase::Commit.to_int32(), 2)
  let mut inside_phase : @Atom.BatchPhase = @Atom.BatchPhase::Disabled
  let mut inside_depth : Int32 = 0
  let mut inside_stale : Int32 = -1
  let mut inside_notify : Int32 = -1
  @Atom.batch(fn() {
    let st = @Atom.batch_state()
    inside_phase = st.phase
    inside_depth = st.depth
    inside_stale = st.stale_count
    inside_notify = st.notify_count
  })
  assert_true(inside_stale >= 0)
  assert_true(inside_notify >= 0)
  assert_eq(inside_phase, @Atom.BatchPhase::Collect)
  assert_true(inside_depth >= 1)

  let frames : Frames = { tasks: [], }
  let reg = registry_on(frames)
  let mut added_count : Int32 = 0
  let mut removed_count : Int32 = 0
  assert_true(reg.on_node_added() is None)
  assert_true(reg.on_node_removed() is None)
  reg.set_on_node_added(Some(fn(_node) { added_count += 1 }))
  reg.set_on_node_removed(Some(fn(_node) { removed_count += 1 }))
  assert_true(reg.on_node_added() is Some(_))
  assert_true(reg.on_node_removed() is Some(_))

  let s = @Atom.state(10)
  let node = reg.ensure_node(s)
  assert_true(added_count >= 1)
  assert_eq(node.value(), 10)
  assert_true(node.current_state().length() > 0)

  let skip_derived = @Atom.derived(fn(get) {
    let _ = @Atom.consume_skip_initial_run(get)
    get.get(s) + 5
  })
  assert_eq(reg.get(skip_derived), 15)

  let old_plus = reg.modify(s, fn(cur) { (cur + 100, cur * 2) })
  assert_eq(old_plus, 110)
  assert_eq(reg.get(s), 20)

  let payload = Json::object({ "enabled": Json::boolean(true) })
  reg.set_serializable("cfg", payload)
  assert_eq(reg.preloaded_serializable().get("cfg"), Some(payload))

  let _sched : @Effect.Scheduler = reg.scheduler()
  let _sched_async : @Effect.Scheduler = reg.scheduler_async()

  reg.schedule_node_removal(node)
  let _ = frames.flush()
  reg.set_on_node_added(None)
  reg.set_on_node_removed(None)
  assert_true(reg.on_node_added() is None)
  assert_true(reg.on_node_removed() is None)
  assert_true(removed_count >= 0)
  reg.dispose()
}
