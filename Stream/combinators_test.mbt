///|
#derive(Eq)
suberror StreamCombErr {
  StreamFail(String)
}

///|
impl Show for StreamCombErr with fn output(self, logger) {
  let StreamFail(m) = self
  logger.write_string("StreamFail(\{m})")
}

///|
async test "WS-2 Stream: paginate, paginate_pages, unfold_pure, unfold_effect" {
  // paginate: single element + optional next cursor
  let s1 : @Stream.Stream[String, @Effect.NoError, @Effect.NoEnv] = @Stream.Stream::paginate(
    1,
    fn(page) {
      let next : Int32? = if page < 3 { Some(page + 1) } else { None }
      @Effect.succeed(("p\{page}", next))
    },
  )
  assert_eq(s1.run_collect() |> @Async.wait, ["p1", "p2", "p3"])

  // paginate_pages: multi-element pages including an empty middle page
  let s2 : @Stream.Stream[Int32, @Effect.NoError, @Effect.NoEnv] = @Stream.Stream::paginate_pages(
    0,
    fn(cursor) {
      match cursor {
        0 => @Effect.succeed(([1, 2], Some(1)))
        1 => @Effect.succeed(([], Some(2)))
        _ => @Effect.succeed(([3, 4], None))
      }
    },
  )
  assert_eq(s2.run_collect() |> @Async.wait, [1, 2, 3, 4])

  // unfold_pure
  let s3 : @Stream.Stream[Int32, @Effect.NoError, @Effect.NoEnv] = @Stream.Stream::unfold_pure(
    1,
    fn(n) { if n <= 4 { Some((n * 10, n + 1)) } else { None } },
  )
  assert_eq(s3.run_collect() |> @Async.wait, [10, 20, 30, 40])

  // unfold_effect
  let s4 : @Stream.Stream[Int32, StreamCombErr, @Effect.NoEnv] = @Stream.Stream::unfold_effect(
    1,
    fn(n) {
      if n <= 3 {
        @Effect.succeed(Some((n, n + 1)))
      } else {
        @Effect.succeed(None)
      }
    },
  )
  assert_eq(s4.run_collect() |> @Async.wait, [1, 2, 3])
}

///|
async test "WS-2 Stream: callback, callback_scoped, and typed CallbackQueue::fail / offer_all" {
  let push_stream : @Stream.Stream[Int32, StreamCombErr, @Effect.NoEnv] = @Stream.Stream::callback(
    fn(queue) {
      @Effect.gen(g => {
        ignore(queue.offer(10).bind(g))
        ignore(queue.offer_all([20, 30]).bind(g))
        queue.end().bind(g)
      })
    },
    buffer_size=8,
    strategy=@Effect.BackpressureStrategy::Suspend,
  )
  assert_eq(push_stream.run_collect() |> @Async.wait, [10, 20, 30])

  // callback_scoped runs finalizer when stream closes
  let finalized : Array[String] = []
  let scoped_stream : @Stream.Stream[Int32, @Effect.NoError, @Effect.NoEnv] = @Stream.Stream::callback_scoped(fn(
      queue,
    ) {
      @Effect.gen(g => {
        @Effect.add_finalizer(@Effect.sync(fn() { finalized.push("cleaned") })).bind(
          g,
        )
        ignore(queue.offer(1).bind(g))
        ignore(queue.offer(2).bind(g))
        queue.end().bind(g)
      })
    },
  )
  assert_eq(scoped_stream.run_collect() |> @Async.wait, [1, 2])
  assert_eq(finalized, ["cleaned"])

  // Failing via typed CallbackQueue::fail surfaces typed E
  let fail_stream : @Stream.Stream[Int32, StreamCombErr, @Effect.NoEnv] = @Stream.Stream::callback(fn(
      queue,
    ) {
      @Effect.gen(g => {
        ignore(queue.offer(1).bind(g))
        ignore(queue.fail(StreamFail("boom")).bind(g))
      })
    },
  )
  let fail_exit_eff : @Effect.Effect[
    @Effect.Exit[Array[Int32], StreamCombErr],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = fail_stream.run_collect().exit()
  assert_true(
    (fail_exit_eff |> @Async.wait) is Failure(Fail(StreamFail("boom"))),
  )
}

///|
async test "WS-2 Stream: switch_map, flat_map_with, map_effect_with, from_iterator_succeed, buffer, flatten" {
  // switch_map cancels slower prior inner stream
  let switched : @Stream.Stream[Int32, @Effect.NoError, @Effect.NoEnv] = @Stream.Stream::from_array([
      1, 2, 3,
    ],
  ).switch_map(fn(n) {
    if n < 3 {
      @Stream.Stream::from_effect(@Effect.sleep(200).map(fn(_) { n }))
    } else {
      @Stream.Stream::from_array([n * 100])
    }
  })
  assert_eq(switched.run_collect() |> @Async.wait, [300])

  // flat_map_with
  let flat : @Stream.Stream[Int32, @Effect.NoError, @Effect.NoEnv] = @Stream.Stream::from_array([
      1, 2, 3,
    ],
  ).flat_map_with(
    fn(n) { @Stream.Stream::from_array([n, n * 10]) },
    concurrency=@Effect.Concurrency::Bounded(1),
    buffer_size=4,
  )
  assert_eq(flat.run_collect() |> @Async.wait, [1, 10, 2, 20, 3, 30])

  // map_effect_with passes zero-based index and honors concurrency/unordered
  let indexed : @Stream.Stream[String, @Effect.NoError, @Effect.NoEnv] = @Stream.Stream::from_array([
      "a", "b", "c",
    ],
  ).map_effect_with(
    fn(s, i) { @Effect.succeed("\{i}:\{s}") },
    concurrency=@Effect.Concurrency::Bounded(2),
    unordered=false,
  )
  assert_eq(indexed.run_collect() |> @Async.wait, ["0:a", "1:b", "2:c"])

  // from_iterator_succeed is lazy (works on an infinite iterator with take)
  let mut produced = 0
  let lazy_iter = Iter(fn() {
    produced += 1
    Some(produced)
  })
  let taken : @Stream.Stream[Int32, @Effect.NoError, @Effect.NoEnv] = @Stream.Stream::from_iterator_succeed(
    lazy_iter,
    max_chunk_size=1,
  ).take(4)
  assert_eq(taken.run_collect() |> @Async.wait, [1, 2, 3, 4])
  assert_true(produced <= 6)

  // buffer + buffer_unbounded + flatten
  let buffered : @Stream.Stream[Int32, @Effect.NoError, @Effect.NoEnv] = @Stream.Stream::from_array([
        1, 2, 3, 4,
      ],
    )
    .buffer(2, strategy=@Effect.BackpressureStrategy::Suspend)
    .buffer_unbounded()
  assert_eq(buffered.run_collect() |> @Async.wait, [1, 2, 3, 4])

  let nested : @Stream.Stream[
    @Stream.Stream[Int32, @Effect.NoError, @Effect.NoEnv],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @Stream.Stream::from_array([
    @Stream.Stream::from_array([1, 2]),
    @Stream.Stream::from_array([3, 4]),
    @Stream.Stream::from_array([5]),
  ])
  assert_eq(
    nested.flatten(concurrency=@Effect.Concurrency::Bounded(1)).run_collect()
    |> @Async.wait,
    [1, 2, 3, 4, 5],
  )
}

///|
async test "Stream: Stage 9 chunk constants, Channel constructors, from_arrays, ignore, race_all, zip_latest_all, Sink::timed" {
  assert_eq(@Stream.default_chunk_size(), 4096)
  assert_eq(@Stream.channel_default_chunk_size(), 4096)
  let _empty_ch = @Stream.channel_empty()
  let _never_ch = @Stream.channel_never()
  let _never_sink : @Stream.Sink[Int32, Int32, @Effect.NoError, @Effect.NoEnv] = @Stream.Sink::never()

  let from_arrs : @Stream.Stream[Int32, @Effect.NoError, @Effect.NoEnv] = @Stream.Stream::from_arrays([
      [1, 2],
      [3],
    ],
  )
  assert_eq(from_arrs.run_collect() |> @Async.wait, [1, 2, 3])

  let failing : @Stream.Stream[Int32, String, @Effect.NoEnv] = @Stream.Stream::fail(
    "boom",
  )
  let ignored : @Stream.Stream[Int32, @Effect.NoError, @Effect.NoEnv] = failing.ignore()
  assert_eq(ignored.run_collect() |> @Async.wait, [])
  let ignored_cause : @Stream.Stream[Int32, @Effect.NoError, @Effect.NoEnv] = failing.ignore_cause()
  assert_eq(ignored_cause.run_collect() |> @Async.wait, [])

  let raced : @Stream.Stream[Int32, @Effect.NoError, @Effect.NoEnv] = @Stream.Stream::race_all([
      @Stream.Stream::from_array([10, 20]),
      @Stream.Stream::never(),
    ],
  )
  assert_eq(raced.run_collect() |> @Async.wait, [10, 20])

  let zipped : @Stream.Stream[Array[Int32], @Effect.NoError, @Effect.NoEnv] = @Stream.Stream::zip_latest_all([
      @Stream.Stream::from_array([1]),
      @Stream.Stream::from_array([2]),
    ],
  )
  assert_eq(zipped.run_collect() |> @Async.wait, [[1, 2]])

  let dur = (
      @Stream.Stream::from_array([1, 2, 3]) :
      @Stream.Stream[Int32, @Effect.NoError, @Effect.NoEnv]).run(
      @Stream.Sink::timed(),
    )
    |> @Async.wait
  assert_true(dur.to_millis() >= 0.0)
}

///|
async test "Stream: Channel::{ignore, ignore_cause, tap, on_first, map_effect, map_done_effect} and Stream::{channel, flatten_effect}" {
  let eff_s : @Stream.Stream[
    @Effect.Effect[Int32, @Effect.NoError, @Effect.NoEnv],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @Stream.Stream::from_array([@Effect.succeed(10), @Effect.succeed(20)])
  assert_eq(eff_s.flatten_effect().run_collect() |> @Async.wait, [10, 20])

  let ch = (
      @Stream.Stream::from_array([1, 2]) :
      @Stream.Stream[Int32, @Effect.NoError, @Effect.NoEnv])
    .channel()
    .ignore()
    .ignore_cause()
    .tap(fn(
      _chunk : FixedArray[Int32],
    ) -> @Effect.Effect[Unit, @Effect.NoError, @Effect.NoEnv] {
      @Effect.unit()
    })
    .on_first(fn(
      _chunk : FixedArray[Int32],
    ) -> @Effect.Effect[Unit, @Effect.NoError, @Effect.NoEnv] {
      @Effect.unit()
    })
    .map_effect(fn(
      chunk : FixedArray[Int32],
    ) -> @Effect.Effect[FixedArray[Int32], @Effect.NoError, @Effect.NoEnv] {
      @Effect.succeed(chunk)
    })
    .map_done_effect(fn(
      d : Unit,
    ) -> @Effect.Effect[Unit, @Effect.NoError, @Effect.NoEnv] {
      @Effect.succeed(d)
    })
  let _ = (
      ch.run_drain() :
      @Effect.Effect[
        @Stream.ChannelRunDrainResult,
        @Effect.NoError,
        @Effect.NoEnv,
      ])
    |> @Async.wait
}
