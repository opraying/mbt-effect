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
      let pull = source.to_pull().bind(g)
      let mut sum = 0
      while pull.bind(g) is Some(chunk) {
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
      let pull = endless.to_pull().bind(g)
      let mut count = 0
      while pull.bind(g) is Some(chunk) {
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
    let queue : @State.Queue[Int32] = @State.Queue::unbounded().bind(g)
    let produce : @Effect.Effect[Unit, AppError, @Effect.NoEnv] = @Effect.gen(p => {
      for n in 1..<=3 {
        @Effect.sleep(1).bind(p)
        ignore(queue.offer(n).bind(p))
      }
      queue.end().bind(p)
    })
    let _ = produce.fork().bind(g)
    @Stream.Stream::from_queue(queue).map(n => "#\{n}").run_collect().bind(g)
  })
  assert_eq(e |> @Async.wait, ["#1", "#2", "#3"])
}

///|
async test "subscription ref: changes is the current value, then every set" {
  let e : @Effect.Effect[Array[Int32], AppError, @Effect.NoEnv] = @Effect.gen(g => {
    let cell = @State.SubscriptionRef::make(1).bind(g)
    let seen = @Stream.Stream::changes(cell)
      .take(4)
      .run_collect()
      .fork()
      .bind(g)
    @Effect.sleep(1).bind(g)
    cell.set(2).bind(g)
    cell.update(n => n + 1).bind(g)
    let old = cell.modify(n => (n, n * 2)).bind(g)
    let all = seen.join().bind(g)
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

///|
async test "stream: expanded constructors, transforms, error recovery, text/utf8, runners, and sinks" {
  // 1. Constructors: succeed, make, sync, from_iter, range, iterate, repeat_effect
  let single : @Stream.Stream[Int32, AppError, @Effect.NoEnv] = @Stream.Stream::succeed(
    7,
  )
  assert_eq(single.run_collect().run_sync(), [7])

  let made : @Stream.Stream[Int32, AppError, @Effect.NoEnv] = @Stream.Stream::make([
      10, 20, 30,
    ],
  )
  assert_eq(made.run_collect().run_sync(), [10, 20, 30])

  let mut lazy_calls = 0
  let synced : @Stream.Stream[Int32, AppError, @Effect.NoEnv] = @Stream.Stream::sync(fn() {
      lazy_calls += 1
      lazy_calls * 5
    },
  )
  assert_eq(synced.run_collect().run_sync(), [5])
  assert_eq(synced.run_collect().run_sync(), [10])

  let from_it : @Stream.Stream[Int32, AppError, @Effect.NoEnv] = @Stream.Stream::from_iter(
    [2, 4, 6].iter(),
  )
  assert_eq(from_it.run_collect().run_sync(), [2, 4, 6])

  let rng : @Stream.Stream[Int32, AppError, @Effect.NoEnv] = @Stream.Stream::range(
    1, 5,
  )
  assert_eq(rng.run_collect().run_sync(), [1, 2, 3, 4, 5])

  let powers : @Stream.Stream[Int32, AppError, @Effect.NoEnv] = @Stream.Stream::iterate(
    1,
    n => n * 2,
  ).take(4)
  assert_eq(powers.run_collect().run_sync(), [1, 2, 4, 8])

  let mut rep = 0
  let repeated : @Stream.Stream[Int32, AppError, @Effect.NoEnv] = @Stream.Stream::repeat_effect(
    @Effect.sync(fn() {
      rep += 1
      rep
    }),
  ).take(3)
  assert_eq(repeated.run_collect().run_sync(), [1, 2, 3])

  // 2. Transforms: drop, take_while, drop_while, filter_map, scan, zip, zip_with, prepend, intersperse, chunks
  assert_eq(rng.drop(2).run_collect().run_sync(), [3, 4, 5])
  assert_eq(rng.take_while(n => n < 4).run_collect().run_sync(), [1, 2, 3])
  assert_eq(rng.drop_while(n => n < 3).run_collect().run_sync(), [3, 4, 5])
  assert_eq(
    rng
    .filter_map(n => if n % 2 == 1 { Some(n * 10) } else { None })
    .run_collect()
    .run_sync(),
    [10, 30, 50],
  )
  assert_eq(
    rng.take(3).scan(0, fn(acc, x) { acc + x }).run_collect().run_sync(),
    [0, 1, 3, 6],
  )

  let left : @Stream.Stream[Int32, AppError, @Effect.NoEnv] = @Stream.Stream::make([
      1, 2, 3,
    ],
  )
  let right : @Stream.Stream[String, AppError, @Effect.NoEnv] = @Stream.Stream::make([
      "a", "b",
    ],
  )
  assert_eq(left.zip(right).run_collect().run_sync(), [(1, "a"), (2, "b")])
  assert_eq(
    left.zip_with(right, fn(n, s) { "\{s}\{n}" }).run_collect().run_sync(),
    ["a1", "b2"],
  )
  let tail34 : @Stream.Stream[Int32, AppError, @Effect.NoEnv] = @Stream.Stream::make([
      3, 4,
    ],
  )
  assert_eq(tail34.prepend([1, 2]).run_collect().run_sync(), [1, 2, 3, 4])
  let abc : @Stream.Stream[String, AppError, @Effect.NoEnv] = @Stream.Stream::make([
      "a", "b", "c",
    ],
  )
  assert_eq(abc.intersperse("-").mk_string().run_sync(), "a-b-c")

  let two_chunks : @Stream.Stream[Int32, AppError, @Effect.NoEnv] = @Stream.Stream::make([
      1, 2,
    ],
  ).concat(@Stream.Stream::make([3]))
  assert_eq(two_chunks.chunks().run_collect().run_sync(), [[1, 2], [3]])

  // 3. tick, debounce (ToDuration), grouped_within (ToDuration)
  let ticks = (
      @Stream.Stream::tick("2 millis") :
      @Stream.Stream[Unit, AppError, @Effect.NoEnv])
    .take(3)
    .run_count()
    |> @Async.wait
  assert_eq(ticks, 3)

  let debounced = (
      @Stream.Stream::make([1, 2, 3]) :
      @Stream.Stream[Int32, AppError, @Effect.NoEnv])
    .debounce("5 millis")
    .run_collect()
    |> @Async.wait
  assert_eq(debounced, [3])

  let batched = (
      @Stream.Stream::make([1, 2, 3, 4, 5]) :
      @Stream.Stream[Int32, AppError, @Effect.NoEnv])
    .grouped_within(2, "50 millis")
    .run_collect()
    |> @Async.wait
  assert_eq(batched, [[1, 2], [3, 4], [5]])

  // 4. Error handling: catch_, or_else, or_else_succeed, tap_error
  let tapped_errs : Array[Int32] = []
  let err_stream : @Stream.Stream[Int32, AppError, @Effect.NoEnv] = @Stream.Stream::make([
        1,
      ],
    )
    .concat(@Stream.Stream::fail(Invalid(404)))
    .tap_error(fn(e) {
      @Effect.sync(fn() {
        let Invalid(code) = e
        tapped_errs.push(code)
      })
    })
  let caught : @Stream.Stream[Int32, @Effect.NoError, @Effect.NoEnv] = err_stream.catch_(fn(
      e,
    ) {
      let Invalid(code) = e
      @Stream.Stream::succeed(code)
    },
  )
  assert_eq(caught.run_collect().run_sync(), [1, 404])
  assert_eq(tapped_errs, [404])

  let or_elsed : @Stream.Stream[Int32, @Effect.NoError, @Effect.NoEnv] = err_stream.or_else(fn() {
      @Stream.Stream::make([9, 10])
    },
  )
  assert_eq(or_elsed.run_collect().run_sync(), [1, 9, 10])

  let or_succeeded : @Stream.Stream[Int32, @Effect.NoError, @Effect.NoEnv] = err_stream.or_else_succeed(fn() {
      77
    },
  )
  assert_eq(or_succeeded.run_collect().run_sync(), [1, 77])

  // 5. split_lines, mk_string, encode_utf8, decode_utf8 (across multi-byte chunk boundary)
  let lines : @Stream.Stream[String, AppError, @Effect.NoEnv] = @Stream.Stream::make([
      "alpha\nbe", "ta\r\ngamma",
    ],
  ).split_lines()
  assert_eq(lines.run_collect().run_sync(), ["alpha", "beta", "gamma"])

  let split_emoji : @Stream.Stream[Bytes, AppError, @Effect.NoEnv] = @Stream.Stream::make([
      b"hi \xf0\x9f", b"\x9a\x80!",
    ],
  )
  let decoded_text = split_emoji.decode_utf8().mk_string().run_sync()
  assert_eq(decoded_text, "hi 🚀!")
  let hi_rocket : @Stream.Stream[String, AppError, @Effect.NoEnv] = @Stream.Stream::make([
      "hi ", "🚀!",
    ],
  )
  let reencoded = hi_rocket.encode_utf8().decode_utf8().mk_string()
  assert_eq(reencoded.run_sync(), "hi 🚀!")

  // 6. Runners: run_head, run_last, run_count, run_sum_int, run_into_queue
  let empty_s : @Stream.Stream[Int32, AppError, @Effect.NoEnv] = @Stream.Stream::empty()
  assert_eq(rng.run_head().run_sync(), Some(1))
  assert_eq(rng.run_last().run_sync(), Some(5))
  assert_eq(empty_s.run_head().run_sync(), None)
  assert_eq(empty_s.run_last().run_sync(), None)
  assert_eq(rng.run_count().run_sync(), 5)
  assert_eq(rng.run_sum_int().run_sync(), 15)

  let via_queue : @Effect.Effect[Array[Int32], AppError, @Effect.NoEnv] = @Effect.gen(g => {
      let q : @State.Queue[Int32] = @State.Queue::unbounded().bind(g)
      @Stream.Stream::make([5, 6, 7]).run_into_queue(q).bind(g)
      @Stream.Stream::from_queue(q).run_collect().bind(g)
    },
  )
  assert_eq(via_queue |> @Async.wait, [5, 6, 7])

  // 7. Sinks: succeed, fail, fold_effect, some, every, find, mk_string
  assert_eq(rng.run(@Stream.Sink::succeed("const")).run_sync(), "const")
  let sink_err : @Effect.Effect[Int32, AppError, @Effect.NoEnv] = rng.run(
    @Stream.Sink::fail(Invalid(11)),
  )
  assert_true(sink_err.run_sync_exit() is Failure(Fail(Invalid(11))))
  assert_eq(
    rng
    .run(
      @Stream.Sink::fold_effect(0, cont=s => s < 6, fn(acc, x) {
        @Effect.succeed(acc + x)
      }),
    )
    .run_sync(),
    6,
  )
  assert_eq(rng.run(@Stream.Sink::some(x => x == 4)).run_sync(), true)
  assert_eq(rng.run(@Stream.Sink::some(x => x == 9)).run_sync(), false)
  assert_eq(rng.run(@Stream.Sink::every(x => x <= 5)).run_sync(), true)
  assert_eq(rng.run(@Stream.Sink::every(x => x < 5)).run_sync(), false)
  assert_eq(rng.run(@Stream.Sink::find(x => x > 3)).run_sync(), Some(4))
  assert_eq(rng.run(@Stream.Sink::find(x => x > 9)).run_sync(), None)
  let words : @Stream.Stream[String, AppError, @Effect.NoEnv] = @Stream.Stream::make([
      "moon", "-", "effect",
    ],
  )
  assert_eq(words.run(@Stream.Sink::mk_string()).run_sync(), "moon-effect")
}

///|
test "Stream: Phase 8 generated generic combinators and drain" {
  let xs : @Stream.Stream[Int32, @Effect.NoError, @Effect.NoEnv] = @Stream.Stream::make([
      1, 2, 3, 4, 5,
    ],
  )
  assert_eq(xs.take_right(2).run_collect().run_sync(), [4, 5])
  let mut drained = false
  let d : @Stream.Stream[Unit, @Effect.NoError, @Effect.NoEnv] = @Stream.from_effect_drain(
    @Effect.sync(fn() { drained = true }),
  )
  let items = d.run_collect().run_sync()
  assert_true(drained)
  assert_eq(items.length(), 0)
}
