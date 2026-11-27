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

///|
async test "State: Queue::dropping, sliding, shutdown, is_shutdown, and size" {
  let prog : @Effect.Effect[
    (Bool, Int32, Array[Int32], Bool, Int32, Array[Int32], Bool, Bool, Bool),
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @Effect.gen(g => {
    let dq : @State.Queue[Int32] = @State.Queue::dropping(2).bind(g)
    let _ = dq.offer(1).bind(g)
    let _ = dq.offer(2).bind(g)
    let drop_3 = dq.offer(3).bind(g)
    let dq_size = dq.size().bind(g)
    let dq_items = dq.take_all().bind(g)

    let sq : @State.Queue[Int32] = @State.Queue::sliding(2).bind(g)
    let _ = sq.offer(10).bind(g)
    let _ = sq.offer(20).bind(g)
    let slide_30 = sq.offer(30).bind(g)
    let sq_size = sq.size().bind(g)
    let sq_items = sq.take_all().bind(g)

    let before_sd = sq.is_shutdown().bind(g)
    let did_sd = sq.shutdown().bind(g)
    let after_sd = sq.is_shutdown().bind(g)
    (
      drop_3, dq_size, dq_items, slide_30, sq_size, sq_items, before_sd, did_sd,
      after_sd,
    )
  })
  assert_eq(
    prog |> @Async.wait,
    (false, 2, [1, 2], true, 2, [20, 30], false, true, true),
  )
}

///|
async test "State: Cache::max_capacity, TypedScopedCache::max_capacity, Deferred::make_unsafe, and TxHashMap/TxHashSet" {
  let d : @State.Deferred[String, @Effect.NoError] = @State.Deferred::make_unsafe()
  let prog : @Effect.Effect[
    (Int32, Int32, String, Double, Double),
    @Effect.NoError,
    @Effect.ScopeOnly,
  ] = @Effect.gen(g => {
    let c : @State.Cache[String, Int32, @Effect.NoError] = @State.Cache::make(
      capacity=7,
      fn(_k : String) { @Effect.succeed(1) },
    ).bind(g)
    let sc : @State.TypedScopedCache[String, Int32, @Effect.NoError] = @State.scoped_cache_make_with_ttl(
      capacity=5,
      lookup=fn(_k : String) { @Effect.succeed(2) },
      time_to_live=fn(_exit, _k) { "1 second" },
    ).bind(g)
    let _ = d.succeed("fast").bind(g)
    let dv = d.wait().bind(g)
    let tm = @State.tx_hash_map_make_empty().bind(g)
    let ts = @State.tx_hash_set_make_empty().bind(g)
    let tm_sz = tm.size().bind(g)
    let ts_sz = ts.size().bind(g)
    (c.max_capacity(), sc.max_capacity(), dv, tm_sz, ts_sz)
  })
  assert_eq(prog |> @Effect.scoped |> @Async.wait, (7, 5, "fast", 0.0, 0.0))
}

///|
test "State: SubscriptionRef::value_now, SynchronizedRef::backing, and Deferred::resolved_effect" {
  let d : @State.Deferred[Int32, @Effect.NoError] = @State.Deferred::make_unsafe()
  assert_true(d.resolved_effect() is None)
  let _ = (d.succeed(99) : @Effect.Effect[Bool, @Effect.NoError, @Effect.NoEnv]).run_sync()
  assert_true(d.resolved_effect() is Some(_))

  let sr = (
    @State.SubscriptionRef::make("live") :
    @Effect.Effect[
      @State.SubscriptionRef[String],
      @Effect.NoError,
      @Effect.NoEnv,
    ]).run_sync()
  assert_eq(sr.value_now(), "live")

  let sync_r = (
    @State.SynchronizedRef::make(77) :
    @Effect.Effect[
      @State.SynchronizedRef[Int32],
      @Effect.NoError,
      @Effect.NoEnv,
    ]).run_sync()
  assert_eq(sync_r.backing().get_unsafe(), 77)
}

///|
async test "State: internal refs, strategies, cache/pool/deferred/fiber/tx interface fields" {
  let mut held_cache : @State.TypedScopedCache[String, Int32, @Effect.NoError]? = None
  let prog : @Effect.Effect[
    (
      Int32,
      Bool,
      Int32,
      Bool,
      Bool,
      Bool,
      Bool,
      Int32,
      Bool,
      Bool,
      Bool,
      Bool,
      Int32,
      Double,
      Int32,
      Bool,
      Bool,
      Double,
      Double,
    ),
    @Effect.NoError,
    @Effect.Provided[@Effect.Scope],
  ] = @Effect.gen(g => {
    // Ref.ref, SubscriptionRef.{pubsub, semaphore}, SynchronizedRef.semaphore
    let r = @State.Ref::make(42).bind(g)
    let r_val = r.ref_().get()
    let sr = @State.SubscriptionRef::make("hi").bind(g)
    let sr_sem_ok = sr.semaphore().with_permit(@Effect.succeed(true)).bind(g)
    let sr_sub = sr.pubsub().subscribe().bind(g)
    let sr_first = sr_sub.take().bind(g)
    let sr_has_sub = sr_first == Some("hi") &&
      sr.pubsub().subscribers().size() == 0
    let sy = @State.SynchronizedRef::make(1).bind(g)
    let sy_sem_ok = sy.semaphore().with_permit(@Effect.succeed(true)).bind(g)

    // Cache.{lookup, map, timeToLive}
    let cache : @State.Cache[String, Int32, @Effect.NoError] = @State.cache_make_with_ttl(
      capacity=4,
      lookup=fn(k : String) { @Effect.succeed(k.length()) },
      time_to_live=fn(_exit, _k) { @Effect.millis(50) },
    ).bind(g)
    let _ = cache.get("abc").bind(g)
    let cache_lookup_v = cache.lookup("hello").bind(g)
    let cache_map = cache.map()
    let cache_map_ok = cache_map.size() == 1 && cache_map.has("abc")
    let _cache_ttl = cache.time_to_live_for_value(3, "abc")

    // ScopedCache.{lookup, state, timeToLive}
    let sc = @State.scoped_cache_make_with_ttl(
      capacity=4,
      lookup=fn(k : String) { @Effect.succeed(k.length() * 2) },
      time_to_live=fn(_exit, _k) { @Effect.millis(50) },
    ).bind(g)
    held_cache = Some(sc)
    let sc_open = sc.state().is_open()
    let sc_lookup_v = sc.lookup("abcd").bind(g)
    let _sc_ttl = sc.time_to_live_for_value(8, "abcd")

    // Deferred.resumes
    let d : @State.Deferred[Int32, @Effect.NoError] = @State.Deferred::make().bind(
      g,
    )
    let res_before = d.resumes() is None
    let waiter = d.wait().fork().bind(g)
    @Effect.yield_now().bind(g)
    let res_count = match d.resumes() {
      Some(rs) => rs.length()
      None => 0
    }
    let _ = d.succeed(123).bind(g)
    let _ = waiter.join().bind(g)

    // FiberMap.deferred & FiberSet.deferred
    let fm : @State.FiberMap[String, Unit, @Effect.NoError] = @State.FiberMap::make().bind(
      g,
    )
    let fs : @State.FiberSet[Unit, @Effect.NoError] = @State.FiberSet::make().bind(
      g,
    )
    let fm_def_done = fm.deferred().is_done().bind(g)
    let fs_def_done = fs.deferred().is_done().bind(g)

    // Pool.config
    let pool : @State.Pool[Int32, @Effect.NoError] = @State.Pool::make(
      size=2,
      @Effect.succeed(7),
    ).bind(g)
    let cfg = pool.config()
    let pool_cfg_ok = cfg.min_size() == 2 &&
      cfg.max_size() == 2 &&
      cfg.concurrency() == 1 &&
      cfg.is_fixed() &&
      cfg.target_utilization() == 1.0
    let pool_acq_v = cfg.acquire().bind(g)

    // PubSub strategies & internal fields
    let ps_bp : @State.PubSub[Int32] = @State.PubSub::bounded(2).bind(g)
    let ps_dr : @State.PubSub[Int32] = @State.PubSub::dropping(2).bind(g)
    let ps_sl : @State.PubSub[Int32] = @State.PubSub::sliding(2).bind(g)
    let strat_bp : @State.PubSubStrategy[Int32] = @State.BackPressureStrategy::make().as_strategy()
    let strat_dr : @State.PubSubStrategy[Int32] = @State.DroppingStrategy::make().as_strategy()
    let strat_sl : @State.PubSubStrategy[Int32] = @State.SlidingStrategy::make().as_strategy()
    let custom_ps = @State.pub_sub_make(
      @State.pub_sub_options(
        atomic_pub_sub=fn() { @State.pub_sub_make_atomic_bounded(capacity=2.0) },
        strategy=fn() {
          let s : @State.BackPressureStrategy[@State.PubSubMakeResult] = @State.BackPressureStrategy::make()
          s.as_strategy()
        },
      ),
    ).bind(g)
    let ps_flag_before = ps_bp.shutdown_flag().get()
    ps_bp.shutdown().bind(g)
    let ps_flag_after = ps_bp.shutdown_flag().get()
    ps_bp.shutdown_hook().wait().bind(g)
    let ps_hook_ok = ps_bp
      .shutdown_hook()
      .when_open(@Effect.succeed(true))
      .bind(g)
    let ps_ok = res_count == 1 &&
      ps_bp.strategy().is_back_pressure() &&
      ps_dr.strategy().is_dropping() &&
      ps_sl.strategy().is_sliding() &&
      strat_bp.is_back_pressure() &&
      strat_dr.is_dropping() &&
      strat_sl.is_sliding() &&
      custom_ps.pubsub().capacity() == 2.0 &&
      ps_bp.ended().get().to_option() is None &&
      !ps_flag_before &&
      ps_flag_after &&
      ps_hook_ok &&
      ps_bp.scope().state_tag() != ""

    // Tx* internal fields
    let tr = @State.TxRef::make(10).bind(g)
    let tr_ver0 = tr.version()
    let tr_pending0 = tr.pending().size()
    let _ = tr.set(25).tx().bind(g)
    let tr_val = tr.value()

    let tc = @State.tx_chunk_empty().bind(g)
    let _ = tc.ref_().get().tx().bind(g)

    let td = @State.tx_deferred_make().bind(g)
    let td_before = td.ref_().get().tx().bind(g).is_completed()
    let _ = td.succeed(1).tx().bind(g)
    let td_after = td.ref_().get().tx().bind(g).is_completed()

    let thm = @State.tx_hash_map_empty().bind(g)
    let _ = thm.ref_().get().tx().bind(g)

    let ths = @State.tx_hash_set_empty().bind(g)
    let _ = ths.ref_().get().tx().bind(g)

    let ord = @State.Order::from_compare(fn(a : Int32, b : Int32) {
      a.compare(b)
    })
    let tpq = @State.tx_priority_queue_empty(ord).bind(g)
    let _ = tpq.ord()
    let _ = tpq.ref_().get().tx().bind(g)

    let tps_s = @State.tx_pub_sub_sliding(3).bind(g)
    let tps_b = @State.tx_pub_sub_bounded(3).bind(g)
    let tps_d = @State.tx_pub_sub_dropping(3).bind(g)
    let tps_u = @State.tx_pub_sub_unbounded().bind(g)
    let tps_ok = tps_s.strategy() == @State.TxPubSubStrategy::Sliding &&
      tps_b.strategy() == @State.TxPubSubStrategy::Bounded &&
      tps_d.strategy() == @State.TxPubSubStrategy::Dropping &&
      tps_u.strategy() == @State.TxPubSubStrategy::Unbounded

    let tsem = @State.tx_semaphore_make(4).bind(g)
    let tsem_permits = tsem.permits_ref().value()

    (
      r_val,
      sr_sem_ok,
      cache_lookup_v,
      cache_map_ok,
      sr_has_sub,
      sy_sem_ok,
      sc_open,
      sc_lookup_v,
      res_before,
      fm_def_done,
      fs_def_done,
      pool_cfg_ok,
      pool_acq_v,
      tr_ver0,
      tr_pending0,
      !td_before && td_after,
      ps_ok && tps_ok,
      tr_val.to_double(),
      tsem_permits,
    )
  })
  let out = prog.scoped_one() |> @Async.wait
  let sc_status = match held_cache {
    Some(sc) =>
      if sc.state().is_closed() {
        "Closed"
      } else if sc.state().is_open() {
        "Open"
      } else {
        "Other"
      }
    None => "None"
  }
  assert_eq(out.0, 42)
  assert_eq(out.1, true)
  assert_eq(out.2, 5)
  assert_eq(out.3, true)
  assert_eq(out.4, true)
  assert_eq(out.5, true)
  assert_eq(out.6, true)
  assert_eq(out.7, 8)
  assert_eq(out.8, true)
  assert_eq(out.9, false)
  assert_eq(out.10, false)
  assert_eq(out.11, true)
  assert_eq(out.12, 7)
  assert_eq(out.13, 0.0)
  assert_eq(out.14, 0)
  assert_eq(out.15, true)
  assert_eq(out.16, true)
  assert_eq(out.17, 25.0)
  assert_eq(out.18, 4.0)
  assert_eq(sc_status, "Closed")
}
