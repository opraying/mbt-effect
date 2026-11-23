///|
suberror AppError {
  Invalid(Int32)
}

///|
test "ref: state as effects" {
  let e : @Effect.Effect[String, AppError, @Effect.NoEnv] = @Effect.gen(g => {
    let counter = @State.Ref::make(1).bind(g)
    counter.update(n => n + 1).bind(g)
    let before = counter.get_and_set(10).bind(g)
    let label = counter.modify(n => ("was \{n}", n * 2)).bind(g)
    let after = counter.update_and_get(n => n + 1).bind(g)
    counter.set(0).bind(g)
    "\{before} \{label} \{after} \{g.bind(counter.get())}"
  })
  assert_eq(e.run_sync(), "2 was 10 21 0")
}

///|
async test "deferred: set once, awaited by another fiber" {
  let e : @Effect.Effect[String, AppError, @Effect.NoEnv] = @Effect.gen(g => {
    let gate : @State.Deferred[Int32, AppError] = @State.Deferred::make().bind(
      g,
    )
    let waiter = gate.wait().map(n => n + 1).fork().bind(g)
    let pending = gate.is_done().bind(g)
    let first = gate.succeed(41).bind(g)
    let second = gate.succeed(0).bind(g)
    let value = waiter.join().bind(g)
    "\{pending} \{first} \{second} \{value}"
  })
  assert_eq(e |> @Async.wait, "false true false 42")
  let failing : @Effect.Effect[Int32, AppError, @Effect.NoEnv] = @Effect.gen(g => {
    let gate : @State.Deferred[Int32, AppError] = @State.Deferred::make().bind(
      g,
    )
    ignore(gate.fail(Invalid(5)).bind(g))
    gate.wait().bind(g)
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
    let queue : @State.Queue[Int32] = @State.Queue::bounded(2).bind(g)
    let produce : @Effect.Effect[Unit, AppError, @Effect.NoEnv] = @Effect.gen(p => {
      for n in 1..<=5 {
        ignore(queue.offer(n).bind(p))
      }
      queue.end().bind(p)
    })
    let producer = produce.fork().bind(g)
    let out = []
    while queue.take().bind(g) is Some(n) {
      out.push(n)
    }
    producer.join().bind(g)
    // After the end: still None, and offers are refused.
    guard queue.take().bind(g) is None else { raise Invalid(0) }
    guard !queue.offer(9).bind(g) else { raise Invalid(9) }
    out
  })
  assert_eq(e |> @Async.wait, [1, 2, 3, 4, 5])
}

///|
async test "synchronized ref: effectful updates do not interleave" {
  let e : @Effect.Effect[(Int32, Int32), AppError, @Effect.NoEnv] = @Effect.gen(g => {
      let cell = @State.SynchronizedRef::make(0).bind(g)
      // Each update sleeps between reading and writing; a plain Ref would lose updates.
      let bump = cell.update_effect(n => @Effect.sleep(2).map(_ => n + 1))
      ignore(@Effect.all([bump, bump, bump, bump], concurrency=4).bind(g))
      let old = cell
        .modify_effect(n => {
          if n > 100 {
            @Effect.fail(Invalid(n))
          } else {
            @Effect.succeed((n, n * 10))
          }
        })
        .bind(g)
      (old, cell.get().bind(g))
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
    let hub : @State.PubSub[Int32] = @State.PubSub::unbounded().bind(g)
    let s1 = hub.subscribe().bind(g)
    let s2 = hub.subscribe().bind(g)
    ignore(hub.publish_all([10, 20]).bind(g))
    hub.end().bind(g)
    let out1 : Array[Int32] = []
    let out2 : Array[Int32] = []
    while s1.take().bind(g) is Some(x) {
      out1.push(x)
    }
    while s2.take().bind(g) is Some(x) {
      out2.push(x)
    }

    // 2. Latch + Semaphore
    let latch = @State.Latch::make().bind(g)
    let waiter = latch.when_open(@Effect.succeed(7)).fork().bind(g)
    ignore(latch.open().bind(g))
    let sem = @State.Semaphore::make(2).bind(g)
    let gated = sem.with_permits(2, waiter.join()).bind(g)

    // 3. FiberSet & FiberMap
    let done_ref = @State.Ref::make(0).bind(g)
    let fset : @State.FiberSet[Unit, AppError] = @State.FiberSet::make().bind(g)
    fset.run(done_ref.update(n => n + 1)).bind(g)
    fset.await_empty().bind(g)
    let fmap : @State.FiberMap[String, Unit, AppError] = @State.FiberMap::make().bind(
      g,
    )
    fmap.run("worker", @Effect.sleep(500)).bind(g)
    let had_worker = fmap.has("worker").bind(g)
    fmap.remove("worker").bind(g)
    let after_remove = fmap.has("worker").bind(g)

    // 4. Cache deduplication + Pool scoped checkout + TxRef atomic tx
    let lookups = @State.Ref::make(0).bind(g)
    let cache : @State.Cache[String, Int32, AppError] = @State.Cache::make(
      capacity=8,
      fn(k : String) { lookups.update_and_get(n => n + k.length()) },
    ).bind(g)
    let c1 = cache.get("abc").bind(g)
    let c2 = cache.get("abc").bind(g)
    let look_count = if c1 == c2 { lookups.get().bind(g) } else { -1 }

    let pool : @State.Pool[Int32, AppError] = @State.Pool::make(
      size=2,
      @Effect.succeed(99),
    ).bind(g)
    let leased = pool.get().bind(g)

    let tx_a = @State.TxRef::make(10).bind(g)
    let tx_b = @State.TxRef::make(5).bind(g)
    let tx_step : @Effect.Effect[Int32, AppError, @Effect.ScopeOnly] = @Effect.gen(t => {
        let a = tx_a.get().bind(t)
        tx_a.set(a - 3).bind(t)
        tx_b.update(b => b + 3).bind(t)
        tx_a.get().bind(t) * 10 + tx_b.get().bind(t)
      },
    )
    let tx_out = tx_step.tx().bind(g)

    (out1, out2, gated, had_worker, after_remove, look_count, leased, tx_out)
  })
  assert_eq(
    prog |> @Effect.scoped |> @Async.wait,
    ([10, 20], [10, 20], 7, true, false, 3, 99, 78),
  )
}

///|
async test "Queue batch/status ops, Cache::make_with_ttl, and get_and_update on all Ref types" {
  // 1. Queue::{offer_all, take_up_to, take_all, is_empty, is_full, capacity}
  let q_prog : @Effect.Effect[
    (
      Int32?,
      Int32?,
      Bool,
      Bool,
      Bool,
      Array[Int32],
      Array[Int32],
      Array[Int32],
      Bool,
    ),
    AppError,
    @Effect.NoEnv,
  ] = @Effect.gen(g => {
    let bq : @State.Queue[Int32] = @State.Queue::bounded(3).bind(g)
    let uq : @State.Queue[Int32] = @State.Queue::unbounded().bind(g)
    let empty0 = bq.is_empty().bind(g)
    let accepted = bq.offer_all([10, 20, 30]).bind(g)
    let full1 = bq.is_full().bind(g)
    let first2 = bq.take_up_to(2).bind(g)
    ignore(bq.offer_all([40, 50]).bind(g))
    let rest = bq.take_all().bind(g)
    let after_drain = bq.take_all().bind(g)
    let empty_end = bq.is_empty().bind(g)
    (
      bq.capacity(),
      uq.capacity(),
      empty0,
      accepted,
      full1,
      first2,
      rest,
      after_drain,
      empty_end,
    )
  })
  assert_eq(
    q_prog |> @Async.wait,
    (Some(3), None, true, true, true, [10, 20], [30, 40, 50], [], true),
  )

  // 2. get_and_update on Ref, SubscriptionRef, SynchronizedRef, TxRef
  let refs_prog : @Effect.Effect[
    (Int32, Int32, Int32, Int32, Int32, Int32, Int32, Int32),
    AppError,
    @Effect.NoEnv,
  ] = @Effect.gen(g => {
    let r = @State.Ref::make(5).bind(g)
    let r_old = r.get_and_update(n => n + 10).bind(g)
    let r_new = r.get().bind(g)

    let sub = @State.SubscriptionRef::make(3).bind(g)
    let sub_old = sub.get_and_update(n => n * 4).bind(g)
    let sub_new = sub.get().bind(g)

    let sync_r = @State.SynchronizedRef::make(8).bind(g)
    let sync_old = sync_r.get_and_update(n => n - 2).bind(g)
    let sync_new = sync_r.get().bind(g)

    let tx_r = @State.TxRef::make(20).bind(g)
    let tx_step : @Effect.Effect[(Int32, Int32), AppError, @Effect.NoEnv] = @Effect.gen(t => {
        let prev = tx_r.get_and_update(n => n + 22).bind(t)
        (prev, tx_r.get().bind(t))
      },
    )
    let (tx_old, tx_new) = tx_step.tx().bind(g)
    (r_old, r_new, sub_old, sub_new, sync_old, sync_new, tx_old, tx_new)
  })
  assert_eq(refs_prog |> @Async.wait, (5, 15, 3, 12, 8, 6, 20, 42))

  // 3. Cache::make_with_ttl (ToDuration) + backward-compatible Cache::make(..., ttl_millis=...)
  let cache_prog : @Effect.Effect[
    (Int32, Int32, Int32),
    AppError,
    @Effect.NoEnv,
  ] = @Effect.gen(g => {
    let calls = @State.Ref::make(0).bind(g)
    let ttl_cache : @State.Cache[String, Int32, AppError] = @State.Cache::make_with_ttl(
      capacity=4,
      ttl="15 millis",
      fn(_k) { calls.update_and_get(n => n + 1) },
    ).bind(g)
    let v1 = ttl_cache.get("k").bind(g)
    let v2 = ttl_cache.get("k").bind(g)
    @Effect.sleep("25 millis").bind(g)
    let v3 = ttl_cache.get("k").bind(g)

    let legacy_cache : @State.Cache[String, Int32, AppError] = @State.Cache::make(
      capacity=4,
      fn(k : String) { @Effect.succeed(k.length()) },
      ttl_millis=1000,
    ).bind(g)
    let lv = legacy_cache.get("holt").bind(g)
    (v1 * 10 + v2, v3, lv)
  })
  assert_eq(cache_prog |> @Async.wait, (11, 2, 4))
}

///|
async test "State: Phase 8 generated Cache::get_option and Cache::get_success" {
  let prog : @Effect.Effect[
    (Int32?, Int32, Int32?),
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @Effect.gen(g => {
    let c : @State.Cache[String, Int32, @Effect.NoError] = @State.Cache::make(
      capacity=4,
      fn(k : String) { @Effect.succeed(k.length()) },
    ).bind(g)
    let before = c.get_option("alpha").bind(g)
    let hit = c.get("alpha").bind(g)
    let after = c.get_success("alpha").bind(g)
    (before, hit, after)
  })
  assert_eq(prog |> @Async.wait, (None, 5, Some(5)))
}
