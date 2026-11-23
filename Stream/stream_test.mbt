///|
suberror AppError {
  Invalid(Int32)
}

///|
test "stream: combinators" {
  let s : @Stream.Stream[Int32, AppError, @Effect.NoEnv] = @Stream.Stream::from_array([
      1, 2, 3, 4, 5, 6,
    ],
  )
  let out = s
    .map(n => n * 10)
    .filter(n => n != 30)
    .concat(@Stream.Stream::from_effect(@Effect.succeed(70)))
    .take(5)
    .run_collect()
  assert_eq(out.run_sync(), [10, 20, 40, 50, 60])
  let nested = s
    .take(2)
    .flat_map(n => @Stream.Stream::from_array([n, n]))
    .map_effect(n => @Effect.succeed(n + 1))
    .run_fold(0, fn(acc, n) { acc + n })
  assert_eq(nested.run_sync(), 10)
  let countdown : @Stream.Stream[Int32, AppError, @Effect.NoEnv] = @Stream.Stream::unfold(
    3,
    n => @Effect.succeed(if n == 0 { None } else { Some((n, n - 1)) }),
  )
  assert_eq(countdown.run_collect().run_sync(), [3, 2, 1])
  let failing = s.map_effect(n => {
    if n == 3 {
      @Effect.fail(Invalid(n))
    } else {
      @Effect.succeed(n)
    }
  })
  assert_true(failing.run_drain().run_sync_exit() is Failure(Fail(Invalid(3))))
  let seen = []
  s.take(2).run_for_each(n => @Effect.sync(fn() { seen.push(n) })).run_sync()
  assert_eq(seen, [1, 2])
}

///|
test "stream: to_pull, a while loop on the same fiber" {
  let events : Array[String] = []
  let source : @Stream.Stream[Int32, AppError, @Effect.ScopeOnly] = @Stream.Stream::from_array([
        1, 2, 3, 4, 5,
      ],
    )
    .map_effect(n => {
      if n == 99 {
        @Effect.fail(Invalid(n))
      } else {
        @Effect.succeed(n)
      }
    })
    .ensuring(@Effect.sync(fn() { events.push("finalized") }))
  let total : @Effect.Effect[Int32, AppError, @Effect.NoEnv] = @Effect.gen(g => {
      let pull = g.bind(source.to_pull())
      let mut sum = 0
      while g.bind(pull) is Some(chunk) {
        for n in chunk {
          sum += n
        }
        events.push("chunk")
      }
      events.push("end")
      sum
    })
    |> @Effect.scoped
  assert_eq(total.run_sync(), 15)
  // The stream is finalized when it ends (the pull that returns None), before
  // the loop goes on; an early exit would finalize it when the scope closes.
  assert_true(events.length() >= 3)
  assert_eq(events[events.length() - 2], "finalized")
  assert_eq(events[events.length() - 1], "end")
}

///|
async test "stream: interrupting the consumer of a pull finalizes the stream" {
  let events : Array[String] = []
  let endless : @Stream.Stream[Int32, AppError, @Effect.ScopeOnly] = @Stream.Stream::unfold(
    0,
    n => @Effect.sleep(5).map(_ => Some((n, n + 1))),
  ).ensuring(@Effect.sync(fn() { events.push("finalized") }))
  let consumer : @Effect.Effect[Int32, AppError, @Effect.ScopeOnly] = @Effect.gen(g => {
      let pull = g.bind(endless.to_pull())
      let mut count = 0
      while g.bind(pull) is Some(chunk) {
        count += chunk.length()
      }
      count
    },
  )
  let r = consumer |> @Effect.scoped |> @Effect.timeout(40) |> @Async.wait
  assert_true(r is None)
  assert_eq(events, ["finalized"])
}

///|
async test "queue: a MoonBit producer feeds a Stream" {
  let e : @Effect.Effect[Array[String], AppError, @Effect.NoEnv] = @Effect.gen(g => {
    let queue : @State.Queue[Int32] = g.bind(@State.Queue::unbounded())
    let produce : @Effect.Effect[Unit, AppError, @Effect.NoEnv] = @Effect.gen(p => {
      for n in 1..<=3 {
        p.bind(@Effect.sleep(1))
        ignore(p.bind(queue.offer(n)))
      }
      p.bind(queue.end())
    })
    let _ = g.bind(produce.fork())
    g.bind(@Stream.Stream::from_queue(queue).map(n => "#\{n}").run_collect())
  })
  assert_eq(e |> @Async.wait, ["#1", "#2", "#3"])
}

///|
async test "subscription ref: changes is the current value, then every set" {
  let e : @Effect.Effect[Array[Int32], AppError, @Effect.NoEnv] = @Effect.gen(g => {
    let cell = g.bind(@State.SubscriptionRef::make(1))
    let seen = g.bind(
      @Stream.Stream::changes(cell).take(4).run_collect().fork(),
    )
    g.bind(@Effect.sleep(1))
    g.bind(cell.set(2))
    g.bind(cell.update(n => n + 1))
    let old = g.bind(cell.modify(n => (n, n * 2)))
    let all = g.bind(seen.join())
    all.push(old)
    all
  })
  assert_eq(e |> @Async.wait, [1, 2, 3, 6, 3])
}

///|
async test "sink: run, head, last, count, sum_int, fold, take, grouped, tap, merge" {
  let tapped : Array[Int32] = []
  let s : @Stream.Stream[Int32, AppError, @Effect.NoEnv] = @Stream.Stream::from_array([
      1, 2, 3, 4, 5,
    ],
  ).tap(fn(n) { @Effect.sync(fn() { tapped.push(n) }) })
  assert_eq(s.run(@Stream.Sink::sum_int()).run_sync(), 15)
  assert_eq(tapped, [1, 2, 3, 4, 5])
  assert_eq(s.run(@Stream.Sink::count()).run_sync(), 5)
  assert_eq(s.run(@Stream.Sink::head()).run_sync(), Some(1))
  assert_eq(s.run(@Stream.Sink::last()).run_sync(), Some(5))
  assert_eq(s.run(@Stream.Sink::take(3)).run_sync(), [1, 2, 3])
  assert_eq(
    s
    .run(@Stream.Sink::fold(1, fn(acc, x) { acc * x }).map(n => n + 1))
    .run_sync(),
    121,
  )
  assert_eq(s.grouped(2).run_collect().run_sync(), [[1, 2], [3, 4], [5]])
  let merged : @Stream.Stream[Int32, AppError, @Effect.NoEnv] = @Stream.Stream::from_array([
      10, 20,
    ],
  ).merge(@Stream.Stream::from_array([30]))
  let m_sum = merged.run(@Stream.Sink::sum_int()) |> @Async.wait
  assert_eq(m_sum, 60)
}
