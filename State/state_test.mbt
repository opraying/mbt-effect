///|
suberror AppError {
  Invalid(Int32)
}

///|
test "ref: state as effects" {
  let e : @Effect.Effect[String, AppError, @Effect.NoEnv] = @Effect.gen(g => {
    let counter = g.bind(@State.Ref::make(1))
    g.bind(counter.update(n => n + 1))
    let before = g.bind(counter.get_and_set(10))
    let label = g.bind(counter.modify(n => ("was \{n}", n * 2)))
    let after = g.bind(counter.update_and_get(n => n + 1))
    g.bind(counter.set(0))
    "\{before} \{label} \{after} \{g.bind(counter.get())}"
  })
  assert_eq(e.run_sync(), "2 was 10 21 0")
}

///|
async test "deferred: set once, awaited by another fiber" {
  let e : @Effect.Effect[String, AppError, @Effect.NoEnv] = @Effect.gen(g => {
    let gate : @State.Deferred[Int32, AppError] = g.bind(
      @State.Deferred::make(),
    )
    let waiter = g.bind(gate.wait().map(n => n + 1).fork())
    let pending = g.bind(gate.is_done())
    let first = g.bind(gate.succeed(41))
    let second = g.bind(gate.succeed(0))
    let value = g.bind(waiter.join())
    "\{pending} \{first} \{second} \{value}"
  })
  assert_eq(e |> @Async.wait, "false true false 42")
  let failing : @Effect.Effect[Int32, AppError, @Effect.NoEnv] = @Effect.gen(g => {
    let gate : @State.Deferred[Int32, AppError] = g.bind(
      @State.Deferred::make(),
    )
    ignore(g.bind(gate.fail(Invalid(5))))
    g.bind(gate.wait())
  })
  let r = @Async.wait(failing) catch {
    Invalid(n) => n
    _ => -1
  }
  assert_eq(r, 5)
}

///|
async test "queue: producer and consumer fibers; end is None, never an error" {
  let e : @Effect.Effect[Array[Int32], AppError, @Effect.NoEnv] = @Effect.gen(g => {
    let queue : @State.Queue[Int32] = g.bind(@State.Queue::bounded(2))
    let produce : @Effect.Effect[Unit, AppError, @Effect.NoEnv] = @Effect.gen(p => {
      for n in 1..<=5 {
        ignore(p.bind(queue.offer(n)))
      }
      p.bind(queue.end())
    })
    let producer = g.bind(produce.fork())
    let out = []
    while g.bind(queue.take()) is Some(n) {
      out.push(n)
    }
    g.bind(producer.join())
    // After the end: still None, and offers are refused.
    guard g.bind(queue.take()) is None else { raise Invalid(0) }
    guard !g.bind(queue.offer(9)) else { raise Invalid(9) }
    out
  })
  assert_eq(e |> @Async.wait, [1, 2, 3, 4, 5])
}

///|
async test "synchronized ref: effectful updates do not interleave" {
  let e : @Effect.Effect[(Int32, Int32), AppError, @Effect.NoEnv] = @Effect.gen(g => {
      let cell = g.bind(@State.SynchronizedRef::make(0))
      // Each update sleeps between reading and writing; a plain Ref would lose updates.
      let bump = cell.update_effect(n => @Effect.sleep(2).map(_ => n + 1))
      ignore(g.bind(@Effect.all([bump, bump, bump, bump], concurrency=4)))
      let old = g.bind(
        cell.modify_effect(n => {
          if n > 100 {
            @Effect.fail(Invalid(n))
          } else {
            @Effect.succeed((n, n * 10))
          }
        }),
      )
      (old, g.bind(cell.get()))
    },
  )
  assert_eq(e |> @Async.wait, (4, 40))
}

///|
async test "pubsub, latch, semaphore, fiber_set, fiber_map, cache, pool, and tx_ref" {
  let prog : @Effect.Effect[
    (Array[Int32], Array[Int32], Int32, Bool, Bool, Int32, Int32, Int32),
    AppError,
    @Effect.ScopeOnly,
  ] = @Effect.gen(g => {
    // 1. PubSub broadcast to two independent subscribers
    let hub : @State.PubSub[Int32] = g.bind(@State.PubSub::unbounded())
    let s1 = g.bind(hub.subscribe())
    let s2 = g.bind(hub.subscribe())
    ignore(g.bind(hub.publish_all([10, 20])))
    g.bind(hub.end())
    let out1 : Array[Int32] = []
    let out2 : Array[Int32] = []
    while g.bind(s1.take()) is Some(x) {
      out1.push(x)
    }
    while g.bind(s2.take()) is Some(x) {
      out2.push(x)
    }

    // 2. Latch + Semaphore
    let latch = g.bind(@State.Latch::make())
    let waiter = g.bind(latch.when_open(@Effect.succeed(7)).fork())
    ignore(g.bind(latch.open()))
    let sem = g.bind(@State.Semaphore::make(2))
    let gated = g.bind(sem.with_permits(2, waiter.join()))

    // 3. FiberSet & FiberMap
    let done_ref = g.bind(@State.Ref::make(0))
    let fset : @State.FiberSet[Unit, AppError] = g.bind(@State.FiberSet::make())
    g.bind(fset.run(done_ref.update(n => n + 1)))
    g.bind(fset.await_empty())
    let fmap : @State.FiberMap[String, Unit, AppError] = g.bind(
      @State.FiberMap::make(),
    )
    g.bind(fmap.run("worker", @Effect.sleep(500)))
    let had_worker = g.bind(fmap.has("worker"))
    g.bind(fmap.remove("worker"))
    let after_remove = g.bind(fmap.has("worker"))

    // 4. Cache deduplication + Pool scoped checkout + TxRef atomic tx
    let lookups = g.bind(@State.Ref::make(0))
    let cache : @State.Cache[String, Int32, AppError] = g.bind(
      @State.Cache::make(capacity=8, fn(k) {
        lookups.update_and_get(n => n + k.length())
      }),
    )
    let c1 = g.bind(cache.get("abc"))
    let c2 = g.bind(cache.get("abc"))
    let look_count = if c1 == c2 { g.bind(lookups.get()) } else { -1 }

    let pool : @State.Pool[Int32, AppError] = g.bind(
      @State.Pool::make(size=2, @Effect.succeed(99)),
    )
    let leased = g.bind(pool.get())

    let tx_a = g.bind(@State.TxRef::make(10))
    let tx_b = g.bind(@State.TxRef::make(5))
    let tx_step : @Effect.Effect[Int32, AppError, @Effect.ScopeOnly] = @Effect.gen(t => {
        let a = t.bind(tx_a.get())
        t.bind(tx_a.set(a - 3))
        t.bind(tx_b.update(b => b + 3))
        t.bind(tx_a.get()) * 10 + t.bind(tx_b.get())
      },
    )
    let tx_out = g.bind(tx_step.tx())

    (
      out1, out2, gated, had_worker, after_remove, look_count, leased, tx_out,
    )
  })
  assert_eq(
    prog |> @Effect.scoped |> @Async.wait,
    ([10, 20], [10, 20], 7, true, false, 3, 99, 78),
  )
}
