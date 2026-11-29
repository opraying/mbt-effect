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

///|
test "Stream: typed interleave, or_else_if_empty, zip_with_previous_and_next, grouped clamp, and Sink::take_while" {
  let a : @Stream.Stream[Int32, @Effect.NoError, @Effect.NoEnv] = @Stream.Stream::from_array([
      1, 3,
    ],
  )
  let b : @Stream.Stream[Int32, @Effect.NoError, @Effect.NoEnv] = @Stream.Stream::from_array([
      2, 4,
    ],
  )
  let interleaved = a.interleave(b).run_collect().run_sync()
  assert_eq(interleaved.length(), 4)
  assert_true(
    interleaved.contains(1) &&
    interleaved.contains(2) &&
    interleaved.contains(3) &&
    interleaved.contains(4),
  )

  let fallback : @Stream.Stream[Int32, @Effect.NoError, @Effect.NoEnv] = @Stream.Stream::empty().or_else_if_empty(fn() {
      @Stream.Stream::from_array([7, 8])
    },
  )
  assert_eq(fallback.run_collect().run_sync(), [7, 8])

  let src10 : @Stream.Stream[Int32, @Effect.NoError, @Effect.NoEnv] = @Stream.Stream::from_array([
      10, 20, 30,
    ],
  )
  let triples : Array[(Int32?, Int32, Int32?)] = src10
    .zip_with_previous_and_next()
    .run_collect()
    .run_sync()
  assert_eq(triples, [
    (None, 10, Some(20)),
    (Some(10), 20, Some(30)),
    (Some(20), 30, None),
  ])

  let src12 : @Stream.Stream[Int32, @Effect.NoError, @Effect.NoEnv] = @Stream.Stream::from_array([
      1, 2,
    ],
  )
  let grouped_clamped : Array[Array[Int32]] = src12
    .grouped(0)
    .run_collect()
    .run_sync()
  assert_eq(grouped_clamped, [[1], [2]])

  let src_take : @Stream.Stream[Int32, @Effect.NoError, @Effect.NoEnv] = @Stream.Stream::from_array([
      1, 2, 5, 3,
    ],
  )
  let taken = src_take.run(@Stream.Sink::take_while(fn(x) { x < 4 })).run_sync()
  assert_eq(taken, [1, 2])
}

///|
#derive(Eq)
priv suberror StreamParErr {
  ParFail(String)
}

///|
async test "Stream: Channel::filter_array_effect" {
  let plain_arr = @Stream.channel_from_array([1, 2, 3, 4])
  let plain_fold : @Effect.Effect[Array[Int32], @Effect.NoError, @Effect.NoEnv] = plain_arr.run_fold(
    fn() { [] },
    fn(acc : Array[Int32], x : Int32) {
      acc.push(x)
      acc
    },
  )
  assert_eq(plain_fold |> @Async.wait, [1, 2, 3, 4])

  let src_stream : @Stream.Stream[Int32, @Effect.NoError, @Effect.NoEnv] = @Stream.Stream::from_array([
      1, 2, 3, 4,
    ],
  )
  let seen_fa : Array[(Int32, Int32)] = []
  let arr_ch = src_stream
    .channel()
    .filter_array_effect(fn(
      x : Int32,
      idx : Int32,
    ) -> @Effect.Effect[Bool, @Effect.NoError, @Effect.NoEnv] {
      seen_fa.push((x, idx))
      @Effect.succeed(x % 2 == 0)
    })
  assert_eq(@Stream.channel_is_channel(arr_ch), true)
  let arr_fold : @Effect.Effect[Array[Int32], @Effect.NoError, @Effect.NoEnv] = arr_ch.run_fold(
    fn() { [] },
    fn(acc : Array[Int32], chunk : FixedArray[Int32]) {
      for x in chunk {
        acc.push(x)
      }
      acc
    },
  )
  let arr_collected = arr_fold |> @Async.wait
  assert_eq(
    (seen_fa, arr_collected),
    ([(1, 0), (2, 1), (3, 2), (4, 3)], [2, 4]),
  )
}

///|
async test "Stream: Channel::filter_effect" {
  let filt_fold : @Effect.Effect[Array[Int32], @Effect.NoError, @Effect.NoEnv] = @Stream.channel_from_iterable([
        1, 2, 3, 4,
      ],
    )
    .filter_effect(fn(
      x : Int32,
    ) -> @Effect.Effect[Bool, @Effect.NoError, @Effect.NoEnv] {
      @Effect.succeed(x > 2)
    })
    .run_fold(fn() { [] }, fn(acc : Array[Int32], x : Int32) {
      acc.push(x)
      acc
    })
  assert_eq(filt_fold |> @Async.wait, [3, 4])
}

///|
async test "Stream: Channel::scan_effect" {
  let scan_fold : @Effect.Effect[Array[Int32], @Effect.NoError, @Effect.NoEnv] = @Stream.channel_from_iterable([
        1, 2, 3, 4,
      ],
    )
    .scan_effect(0, fn(
      s : Int32,
      x : Int32,
    ) -> @Effect.Effect[Int32, @Effect.NoError, @Effect.NoEnv] {
      @Effect.succeed(s + x)
    })
    .run_fold(fn() { [] }, fn(acc : Array[Int32], x : Int32) {
      acc.push(x)
      acc
    })
  assert_eq(scan_fold |> @Async.wait, [0, 1, 3, 6, 10])
}

///|
async test "Stream: Channel::{map_input, map_input_error, from_transform, transform_pull, embed_input}" {
  // 3. map_input
  let map_in_fold : @Effect.Effect[Array[Int32], @Effect.NoError, @Effect.NoEnv] = @Stream.channel_from_iterable([
        1, 2,
      ],
    )
    .pipe_to(
      @Stream.channel_identity().map_input(fn(
        x : Int32,
      ) -> @Effect.Effect[Int32, @Effect.NoError, @Effect.NoEnv] {
        @Effect.succeed(x * 10)
      }),
    )
    .run_fold(fn() { [] }, fn(acc : Array[Int32], x : Int32) {
      acc.push(x)
      acc
    })
  assert_eq(map_in_fold |> @Async.wait, [10, 20])

  // 4. map_input_error
  let fail_in_ch : @Stream.Channel = @Stream.channel_fail(ParFail("in_err"))
  let mie_drain : @Effect.Effect[
    @Stream.ChannelRunDrainResult,
    StreamParErr,
    @Effect.NoEnv,
  ] = fail_in_ch
    .pipe_to(
      @Stream.channel_identity().map_input_error(fn(
        e : StreamParErr,
      ) -> @Effect.Effect[StreamParErr, StreamParErr, @Effect.NoEnv] {
        match e {
          ParFail(m) => @Effect.succeed(ParFail(m + "!"))
        }
      }),
    )
    .run_drain()
  let mie_exit_eff : @Effect.Effect[
    @Effect.Exit[@Stream.ChannelRunDrainResult, StreamParErr],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = mie_drain.exit()
  let err_exit = mie_exit_eff |> @Async.wait
  assert_true(err_exit is Failure(Fail(ParFail("in_err!"))))

  // 5. channel_from_transform & Channel::transform_pull
  let pass_ch = @Stream.channel_from_transform(fn(
    upstream,
    _scope,
  ) -> @Effect.Effect[@Stream.Pull, @Effect.NoError, @Effect.NoEnv] {
    @Effect.succeed(upstream)
  })
  let tr_fold : @Effect.Effect[Array[Int32], @Effect.NoError, @Effect.NoEnv] = @Stream.channel_from_iterable([
        5, 6,
      ],
    )
    .pipe_to(pass_ch)
    .transform_pull(fn(
      upstream,
      _scope,
    ) -> @Effect.Effect[@Stream.Pull, @Effect.NoError, @Effect.NoEnv] {
      @Effect.succeed(upstream)
    })
    .run_fold(fn() { [] }, fn(acc : Array[Int32], x : Int32) {
      acc.push(x)
      acc
    })
  assert_eq(tr_fold |> @Async.wait, [5, 6])

  // 6. Channel::embed_input
  let embedded_reads : Array[Int32] = []
  let emb_called = Ref(false)
  let emb_branch = Ref("")
  let slow_self_eff : @Effect.Effect[Int32, @Effect.NoError, @Effect.NoEnv] = @Effect.sleep(
    15,
  ).map(fn(_) { 99 })
  let emb_ch = @Stream.channel_from_effect(slow_self_eff).embed_input(fn(
    pull,
  ) -> @Effect.Effect[Unit, @Effect.NoError, @Effect.NoEnv] {
    emb_called.val = true
    let matched : @Effect.Effect[
      @Stream.PullMatchEffectResult,
      @Effect.NoError,
      @Effect.NoEnv,
    ] = pull.match_effect(
      on_success=fn(
        v : Int32,
      ) -> @Effect.Effect[Unit, @Effect.NoError, @Effect.NoEnv] {
        emb_branch.val = "success"
        embedded_reads.push(v)
        @Effect.succeed(())
      },
      on_failure=fn(_) -> @Effect.Effect[Unit, @Effect.NoError, @Effect.NoEnv] {
        emb_branch.val = "failure"
        @Effect.succeed(())
      },
      on_done=fn(
        _ : Unit,
      ) -> @Effect.Effect[Unit, @Effect.NoError, @Effect.NoEnv] {
        emb_branch.val = "done"
        @Effect.succeed(())
      },
    )
    matched.map(fn(_) { () })
  })
  let emb_fold : @Effect.Effect[Array[Int32], @Effect.NoError, @Effect.NoEnv] = @Stream.channel_from_iterable([
        42, 43,
      ],
    )
    .pipe_to(emb_ch)
    .run_fold(fn() { [] }, fn(acc : Array[Int32], x : Int32) {
      acc.push(x)
      acc
    })
  let emb_out = emb_fold |> @Async.wait
  assert_eq(
    (emb_called.val, emb_branch.val, embedded_reads, emb_out),
    (true, "success", [42], [99]),
  )
}

///|
async test "Stream: Sink::transform, End::value, Channel::tap_cause, upstream failure helpers" {
  let has_up = Ref(false)
  let uw_has = Ref(true)
  let sink_res = Ref(0)
  let up_prog : @Effect.Effect[
    @Effect.Exit[Unit, StreamParErr],
    StreamParErr,
    @Effect.ScopeOnly,
  ] = @Effect.gen(g => {
    let sum_sink : @Stream.Sink[Int32, Int32, @Effect.NoError, @Effect.NoEnv] = @Stream.Sink::sum_int()
    let sum_ch = @Stream.channel_from_transform(fn(
      upstream,
      scope,
    ) -> @Effect.Effect[@Stream.Pull, @Effect.NoError, @Effect.NoEnv] {
      sum_sink
      .transform(upstream, scope)
      .map(fn(end_val) {
        sink_res.val = end_val.value()
        upstream
      })
    })
    let src_arr : @Stream.Stream[Int32, @Effect.NoError, @Effect.NoEnv] = @Stream.Stream::from_array([
        4, 5, 6,
      ],
    )
    let drained_eff : @Effect.Effect[
      @Stream.ChannelRunDrainResult,
      StreamParErr,
      @Effect.ScopeOnly,
    ] = src_arr.channel().pipe_to(sum_ch).run_drain()
    let _ = drained_eff.bind(g)

    let fail_ch1 : @Stream.Channel = @Stream.channel_fail(ParFail("up_boom"))
    let fail_pull_eff : @Effect.Effect[
      @Stream.Pull,
      StreamParErr,
      @Effect.ScopeOnly,
    ] = fail_ch1.to_pull()
    let fail_pull = fail_pull_eff.bind(g)
    let defect_pull = @Stream.channel_upstream_failure_to_defect(fail_pull)
    let tap_pull_eff : @Effect.Effect[
      @Stream.Pull,
      @Effect.NoError,
      @Effect.NoEnv,
    ] = @Effect.succeed(defect_pull)
    let tapped_ch = @Stream.channel_from_pull(tap_pull_eff).tap_cause(fn(
      c,
    ) -> @Effect.Effect[Unit, @Effect.NoError, @Effect.NoEnv] {
      has_up.val = @Stream.channel_has_upstream_failure(c)
      let uw = @Stream.channel_unwrap_upstream_failure(c)
      uw_has.val = @Stream.channel_has_upstream_failure(uw)
      @Effect.succeed(())
    })
    let tapped_drain : @Effect.Effect[
      @Stream.ChannelRunDrainResult,
      StreamParErr,
      @Effect.NoEnv,
    ] = tapped_ch.run_drain()
    let _tap_exit = tapped_drain.exit().relax().bind(g)

    let fail_ch2 : @Stream.Channel = @Stream.channel_fail(ParFail("up_boom"))
    let fail_pull2_eff : @Effect.Effect[
      @Stream.Pull,
      StreamParErr,
      @Effect.ScopeOnly,
    ] = fail_ch2.to_pull()
    let fail_pull2 = fail_pull2_eff.bind(g)
    let defect_eff : @Effect.Effect[Unit, StreamParErr, @Effect.NoEnv] = @Stream.channel_upstream_failure_to_defect(
      fail_pull2,
    ).to_effect()
    @Stream.channel_restore_upstream_failure(defect_eff).exit().relax().bind(g)
  })
  let restored = up_prog.scoped() |> @Async.wait
  assert_eq(sink_res.val, 15)
  assert_true(restored is Failure(Fail(ParFail("up_boom"))))
  assert_eq(has_up.val, true)
  assert_eq(uw_has.val, false)
}

///|
async test "Stream: channel_pull_into_writable_stream, Take::{of_array, end, to_pull}, Pull::to_effect" {
  let written : Array[Int32] = []
  let done_hit = Ref(false)
  let ws_branch_out = Ref("")
  let ws_prog : @Effect.Effect[Unit, StreamParErr, @Effect.ScopeOnly] = @Effect.gen(g => {
      let ws = @Stream.WritableStream::make(fn(x : Int32) { written.push(x) })
      let src_s : @Stream.Stream[Int32, StreamParErr, @Effect.ScopeOnly] = @Stream.Stream::from_array([
          10, 20, 30,
        ],
      )
      let src_ch = src_s.channel()
      let pull_eff : @Effect.Effect[
        @Stream.Pull,
        StreamParErr,
        @Effect.ScopeOnly,
      ] = src_ch.to_pull()
      let pull = pull_eff.bind(g)
      let ws_pull = @Stream.channel_pull_into_writable_stream(
        writable=ws,
        pull~,
        on_error=fn(_e) { ParFail("ws") },
        close_on_done=true,
      )
      let matched : @Effect.Effect[
        @Stream.PullMatchEffectResult,
        StreamParErr,
        @Effect.NoEnv,
      ] = ws_pull.match_effect(
        on_success=fn(
          _ : Int32,
        ) -> @Effect.Effect[Unit, StreamParErr, @Effect.NoEnv] {
          ws_branch_out.val = "success"
          @Effect.succeed(())
        },
        on_failure=fn(c) -> @Effect.Effect[Unit, StreamParErr, @Effect.NoEnv] {
          ws_branch_out.val = "failure"
          let fail_eff : @Effect.Effect[
            @Stream.ChannelRunDrainResult,
            StreamParErr,
            @Effect.NoEnv,
          ] = @Stream.channel_fail_cause(c).run_drain()
          fail_eff.map(fn(_) { () })
        },
        on_done=fn(
          _ : Unit,
        ) -> @Effect.Effect[Unit, StreamParErr, @Effect.NoEnv] {
          ws_branch_out.val = "done"
          done_hit.val = true
          @Effect.succeed(())
        },
      )
      let _ = matched.relax().bind(g)
      let ok_eff : @Effect.Effect[Unit, StreamParErr, @Effect.ScopeOnly] = @Effect.succeed(
        (),
      )
      ok_eff.bind(g)
    },
  )
  ws_prog.scoped() |> @Async.wait
  assert_eq(
    (ws_branch_out.val, done_hit.val, written),
    ("done", true, [10, 20, 30]),
  )

  let one_pull = @Stream.take_to_pull(@Stream.Take::of_array([7, 8]))
  let pulled_eff : @Effect.Effect[
    FixedArray[Int32],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = one_pull.to_effect()
  let pulled = pulled_eff |> @Async.wait
  assert_eq(Array::from_fixed_array(pulled), [7, 8])

  let end_done = Ref(false)
  let end_matched : @Effect.Effect[
    @Stream.PullMatchEffectResult,
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @Stream.take_to_pull(@Stream.Take::end()).match_effect(
    on_success=fn(
      _ : Int32,
    ) -> @Effect.Effect[Unit, @Effect.NoError, @Effect.NoEnv] {
      @Effect.succeed(())
    },
    on_failure=fn(_) -> @Effect.Effect[Unit, @Effect.NoError, @Effect.NoEnv] {
      @Effect.succeed(())
    },
    on_done=fn(
      _ : Unit,
    ) -> @Effect.Effect[Unit, @Effect.NoError, @Effect.NoEnv] {
      end_done.val = true
      @Effect.succeed(())
    },
  )
  let _ = end_matched |> @Async.wait
  assert_eq(end_done.val, true)
}

///|
async test "Stream: catch_cause_filter, catch_filter, catch_if, partition_effect, tap_error_tag, transform_pull" {
  // 1. tap_error_tag + fail_tagged
  let tapped_other = Ref(false)
  let tapped_val = Ref(false)
  let tagged_s : @Stream.Stream[Int32, @Effect.RawError, @Effect.NoEnv] = @Stream.Stream::fail_tagged(
    "ValidationError", "bad",
  )
  let tagged_exit_eff : @Effect.Effect[
    @Effect.Exit[Array[Int32], @Effect.RawError],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = tagged_s
    .tap_error_tag("Other", fn(
      _,
    ) -> @Effect.Effect[Unit, @Effect.NoError, @Effect.NoEnv] {
      tapped_other.val = true
      @Effect.succeed(())
    })
    .tap_error_tag("ValidationError", fn(
      _,
    ) -> @Effect.Effect[Unit, @Effect.NoError, @Effect.NoEnv] {
      tapped_val.val = true
      @Effect.succeed(())
    })
    .run_collect()
    .exit()
  let tagged_exit = tagged_exit_eff |> @Async.wait
  assert_true(tagged_exit is Failure(_))
  assert_eq(tapped_other.val, false)
  assert_eq(tapped_val.val, true)

  // 2. catch_if (match, non-match with or_else, non-match preserving error)
  let s_if_match : @Stream.Stream[Int32, StreamParErr, @Effect.NoEnv] = @Stream.Stream::fail(
    ParFail("e1"),
  ).catch_if(fn(e) { e == ParFail("e1") }, fn(_) {
    @Stream.Stream::from_array([10])
  })
  assert_eq(s_if_match.run_collect() |> @Async.wait, [10])

  let s_if_else : @Stream.Stream[Int32, StreamParErr, @Effect.NoEnv] = @Stream.Stream::fail(
    ParFail("e2"),
  ).catch_if(
    fn(e) { e == ParFail("e1") },
    fn(_) { @Stream.Stream::from_array([10]) },
    or_else=fn(e) {
      @Stream.Stream::from_array([if e == ParFail("e2") { 20 } else { 0 }])
    },
  )
  assert_eq(s_if_else.run_collect() |> @Async.wait, [20])

  let s_if_miss_eff : @Effect.Effect[
    @Effect.Exit[Array[Int32], StreamParErr],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = (
      @Stream.Stream::fail(ParFail("e2")) :
      @Stream.Stream[Int32, StreamParErr, @Effect.NoEnv])
    .catch_if(fn(e) { e == ParFail("e1") }, fn(_) {
      @Stream.Stream::from_array([10])
    })
    .run_collect()
    .exit()
  assert_true((s_if_miss_eff |> @Async.wait) is Failure(Fail(ParFail("e2"))))

  // 3. catch_filter (match, None + or_else, None preserving error)
  let s_flt_match : @Stream.Stream[Int32, StreamParErr, @Effect.NoEnv] = @Stream.Stream::fail(
    ParFail("k:42"),
  ).catch_filter(
    fn(e) {
      match e {
        ParFail(m) => if m == "k:42" { Some(42) } else { None }
      }
    },
    fn(n) { @Stream.Stream::from_array([n]) },
  )
  assert_eq(s_flt_match.run_collect() |> @Async.wait, [42])

  let s_flt_else : @Stream.Stream[Int32, StreamParErr, @Effect.NoEnv] = @Stream.Stream::fail(
    ParFail("other"),
  ).catch_filter(
    fn(e) {
      match e {
        ParFail(m) => if m == "k:42" { Some(42) } else { None }
      }
    },
    fn(n) { @Stream.Stream::from_array([n]) },
    or_else=fn(_) { @Stream.Stream::from_array([99]) },
  )
  assert_eq(s_flt_else.run_collect() |> @Async.wait, [99])

  let s_flt_miss_eff : @Effect.Effect[
    @Effect.Exit[Array[Int32], StreamParErr],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = (
      @Stream.Stream::fail(ParFail("other")) :
      @Stream.Stream[Int32, StreamParErr, @Effect.NoEnv])
    .catch_filter(
      fn(e) {
        match e {
          ParFail(m) => if m == "k:42" { Some(42) } else { None }
        }
      },
      fn(n) { @Stream.Stream::from_array([n]) },
    )
    .run_collect()
    .exit()
  assert_true(
    (s_flt_miss_eff |> @Async.wait) is Failure(Fail(ParFail("other"))),
  )

  // 4. catch_cause_filter
  let s_cf_match : @Stream.Stream[String, StreamParErr, @Effect.NoEnv] = @Stream.Stream::fail(
    ParFail("boom"),
  ).catch_cause_filter(fn(_c) { Some("handled") }, fn(tag, _c) {
    @Stream.Stream::from_array([tag])
  })
  assert_eq(s_cf_match.run_collect() |> @Async.wait, ["handled"])

  let s_cf_miss_eff : @Effect.Effect[
    @Effect.Exit[Array[String], StreamParErr],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = (
      @Stream.Stream::fail(ParFail("boom")) :
      @Stream.Stream[String, StreamParErr, @Effect.NoEnv])
    .catch_cause_filter(fn(_c) -> String? { None }, fn(tag, _c) {
      @Stream.Stream::from_array([tag])
    })
    .run_collect()
    .exit()
  assert_true((s_cf_miss_eff |> @Async.wait) is Failure(Fail(ParFail("boom"))))

  // 5. partition_effect
  let part_prog : @Effect.Effect[
    (Array[Int32], Array[Int32]),
    @Effect.NoError,
    @Effect.ScopeOnly,
  ] = @Effect.gen(g => {
    let src : @Stream.Stream[Int32, @Effect.NoError, @Effect.ScopeOnly] = @Stream.Stream::from_array([
        1, 2, 3, 4,
      ],
    )
    let (evens, odds) = src
      .partition_effect(fn(x : Int32) {
        @Effect.succeed(if x % 2 == 0 { Ok(x * 10) } else { Err(x) })
      })
      .bind(g)
    let ev = evens.run_collect().relax().bind(g)
    let od = odds.run_collect().relax().bind(g)
    (ev, od)
  })
  assert_eq(part_prog.scoped() |> @Async.wait, ([20, 40], [1, 3]))

  // 6. Stream::transform_pull
  let tr_src : @Stream.Stream[Int32, @Effect.NoError, @Effect.NoEnv] = @Stream.Stream::from_array([
      3, 4, 5,
    ],
  )
  let tr_out : @Stream.Stream[Int32, @Effect.NoError, @Effect.NoEnv] = tr_src.transform_pull(fn(
      pull,
      _scope,
    ) {
      @Effect.succeed(pull)
    },
  )
  assert_eq(tr_out.run_collect() |> @Async.wait, [3, 4, 5])
}

///|
#module("effect/Stream")
extern "js" fn ffi_raw_stream_fail(e : @ffi.Js) -> @ffi.Js = "fail"

///|
extern "js" fn ffi_stream_make_type_error(msg : String) -> @ffi.Js =
  #| (msg) => new TypeError(msg)

///|
async test "Error-channel soundness: Stream::from_js_error normalizes raw JS failures" {
  let s : @Stream.Stream[Int32, Error, @Effect.NoEnv] = @Stream.from_js_error(
    ffi_raw_stream_fail(ffi_stream_make_type_error("stream js boom")),
  )
  let msg = s
    .run_collect()
    .map(fn(xs) { xs.length().to_string() })
    .catch_(fn(
      e : Error,
    ) -> @Effect.Effect[String, @Effect.NoError, @Effect.NoEnv] {
      @Effect.succeed("stream:" + e.to_string())
    })
    |> @Async.wait
  assert_true(msg.contains("stream:") && msg.contains("stream js boom"))
}
