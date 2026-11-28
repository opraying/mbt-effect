// Hand-written typed Stream combinators (Phase 10 WS-2 #10-#16).

///|
fn scomb_concurrency_to_js(concurrency : @Effect.Concurrency?) -> @ffi.Js {
  match concurrency {
    Some(@Effect.Concurrency::Bounded(n)) => @ffi.js(n)
    Some(@Effect.Concurrency::Unbounded) => @ffi.js("unbounded")
    Some(@Effect.Concurrency::Inherit) => @ffi.js("inherit")
    None => @ffi.ffi_undefined()
  }
}

///|
fn scomb_strategy_to_js(strategy : @Effect.BackpressureStrategy?) -> @ffi.Js {
  match strategy {
    Some(@Effect.BackpressureStrategy::Dropping) => @ffi.js("dropping")
    Some(@Effect.BackpressureStrategy::Sliding) => @ffi.js("sliding")
    Some(@Effect.BackpressureStrategy::Suspend) => @ffi.js("suspend")
    None => @ffi.ffi_undefined()
  }
}

///|
fn scomb_opt_int_to_js(n : Int32?) -> @ffi.Js {
  match n {
    Some(v) => @ffi.js(v)
    None => @ffi.ffi_undefined()
  }
}

///|
fn scomb_opt_bool_to_js(b : Bool?) -> @ffi.Js {
  match b {
    Some(v) => @ffi.js(v)
    None => @ffi.ffi_undefined()
  }
}

///|
/// Unfold a stream by paginating state `init`: each step returns `(element, next_state?)`
/// (`Stream.paginate`). Stops after emitting `element` when `next_state` is `None`.
///
/// - **Upstream**: `effect/Stream.paginate`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Stream#paginate
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Stream.ts
pub fn[S, A, E, R] Stream::paginate(
  init : S,
  f : (S) -> @Effect.Effect[(A, S?), E, R],
) -> Stream[A, E, R] {
  ffi_scomb_paginate(@ffi.js(init), fn(s) {
    @ffi.js(
      f(s.cast()).map(fn(pair) {
        let (a, next) = pair
        let next_opt = match next {
          Some(ns) => @ffi.ffi_option_some(@ffi.js(ns))
          None => @ffi.ffi_option_none()
        }
        @ffi.ffi_pair(ffi_scomb_singleton(@ffi.js(a)), next_opt)
      }),
    )
  }).cast()
}

///|
/// Paginate a stream emitting a full page `Array[A]` per step alongside `next_state?`
/// (`Stream.paginate`). Empty pages advance automatically without ending the stream.
///
/// - **Upstream**: `effect/Stream.paginate`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Stream#paginate
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Stream.ts
pub fn[S, A, E, R] Stream::paginate_pages(
  init : S,
  f : (S) -> @Effect.Effect[(Array[A], S?), E, R],
) -> Stream[A, E, R] {
  ffi_scomb_paginate(@ffi.js(init), fn(s) {
    @ffi.js(
      f(s.cast()).map(fn(pair) {
        let (page, next) = pair
        let page_js = FixedArray::makei(page.length(), fn(i) {
          @ffi.js(page[i])
        })
        let next_opt = match next {
          Some(ns) => @ffi.ffi_option_some(@ffi.js(ns))
          None => @ffi.ffi_option_none()
        }
        @ffi.ffi_pair(@ffi.js(page_js), next_opt)
      }),
    )
  }).cast()
}

///|
/// Pure synchronous state unfold: `step` returns `Some((element, next_state))`
/// or `None` to end the stream (`Stream.unfold`).
///
/// - **Upstream**: `effect/Stream.unfold`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Stream#unfold
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Stream.ts
pub fn[S, A, E, R] Stream::unfold_pure(
  init : S,
  step : (S) -> (A, S)?,
) -> Stream[A, E, R] {
  @ffi.ffi_stream_unfold(@ffi.js(init), fn(s) {
    @ffi.ffi_sync(fn() {
      match step(s.cast()) {
        Some((a, next)) => @ffi.ffi_pair(@ffi.js(a), @ffi.js(next))
        None => @ffi.ffi_undefined()
      }
    })
  }).cast()
}

///|
/// Effectful state unfold (`Stream.unfold`), explicitly converting `(A, S)?`
/// into Effect's `[A, S] | undefined` pair without raw casts on callback values.
///
/// - **Upstream**: `effect/Stream.unfold`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Stream#unfold
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Stream.ts
pub fn[S, A, E, R] Stream::unfold_effect(
  init : S,
  step : (S) -> @Effect.Effect[(A, S)?, E, R],
) -> Stream[A, E, R] {
  @ffi.ffi_stream_unfold(@ffi.js(init), fn(s) {
    @ffi.js(
      step(s.cast()).map(fn(next) {
        match next {
          Some((a, ns)) => @ffi.ffi_pair(@ffi.js(a), @ffi.js(ns))
          None => @ffi.ffi_undefined()
        }
      }),
    )
  }).cast()
}

///|
/// Typed push queue passed to `Stream::callback` and `Stream::callback_scoped`
/// (`effect/Queue.Queue<A, E | Cause.Done>`).
///
/// Tracks the stream's error channel `E` so `CallbackQueue::fail` is statically
/// checked against the stream's error type.
#external
pub type CallbackQueue[A, E]

///|
/// Synchronously offer a single element into this callback queue (`Queue.offerUnsafe`).
/// Ideal for synchronous JS event callbacks (e.g. `fs.watch`, sockets, DOM listeners).
///
/// - **Extension**: Typed `Queue.offerUnsafe` method on `CallbackQueue[A, E]` in `opraying/effect/Stream`.
pub fn[A, E] CallbackQueue::offer_unsafe(
  self : CallbackQueue[A, E],
  value : A,
) -> Bool {
  ffi_scomb_queue_offer_unsafe(@ffi.js(self), @ffi.js(value))
}

///|
/// Offer a single element into this callback queue (`Queue.offer`).
/// Returns `false` if the queue has already ended or failed.
///
/// - **Extension**: Typed `Queue.offer` method on `CallbackQueue[A, E]` in `opraying/effect/Stream`.
pub fn[A, E, E2, R] CallbackQueue::offer(
  self : CallbackQueue[A, E],
  value : A,
) -> @Effect.Effect[Bool, E2, R] {
  @ffi.ffi_queue_offer(@ffi.js(self), @ffi.js(value)).cast()
}

///|
/// Offer a batch of elements into this callback queue (`Queue.offerAll`).
/// Returns `true` when every element was accepted, or `false` if the queue
/// ended or failed before accepting all elements.
///
/// - **Extension**: Typed `Queue.offerAll` method on `CallbackQueue[A, E]` in `opraying/effect/Stream`.
pub fn[A, E, E2, R] CallbackQueue::offer_all(
  self : CallbackQueue[A, E],
  values : ArrayView[A],
) -> @Effect.Effect[Bool, E2, R] {
  let xs : FixedArray[@ffi.Js] = FixedArray::makei(values.length(), fn(i) {
    @ffi.js(values[i])
  })
  @ffi.ffi_map(ffi_scomb_queue_offer_all(@ffi.js(self), xs), fn(rem) {
    @ffi.js(ffi_scomb_js_array_empty(rem))
  }).cast()
}

///|
/// Signal clean completion of this callback queue (`Queue.end`): downstream
/// consumers drain any buffered items and then complete.
///
/// - **Extension**: Typed `Queue.end` method on `CallbackQueue[A, E]` in `opraying/effect/Stream`.
pub fn[A, E, E2, R] CallbackQueue::end(
  self : CallbackQueue[A, E],
) -> @Effect.Effect[Unit, E2, R] {
  @ffi.ffi_map(@ffi.ffi_queue_end(@ffi.js(self)), fn(_) { @ffi.js(()) }).cast()
}

///|
/// Fail this callback queue with a typed error `E` matching the stream's error
/// channel (`Queue.fail`). Returns `false` if the queue was already ended/failed.
///
/// - **Extension**: Typed `Queue.fail` method on `CallbackQueue[A, E]` in `opraying/effect/Stream`.
pub fn[A, E, E2, R] CallbackQueue::fail(
  self : CallbackQueue[A, E],
  error : E,
) -> @Effect.Effect[Bool, E2, R] {
  ffi_scomb_queue_fail(@ffi.js(self), @ffi.js(error)).cast()
}

///|
/// Build a push-based `Stream` backed by a typed `CallbackQueue[A, E]` (`Stream.callback`).
///
/// Offer elements via `queue.offer(a)` / `queue.offer_all(xs)`, end cleanly via
/// `queue.end()`, or fail the stream with a type-checked `E` via `queue.fail(err)`.
///
/// - **Upstream**: `effect/Stream.callback`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Stream#callback
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Stream.ts
pub fn[A, E, R] Stream::callback(
  f : (CallbackQueue[A, E]) -> @Effect.Effect[Unit, E, R],
  buffer_size? : Int32,
  strategy? : @Effect.BackpressureStrategy,
) -> Stream[A, E, R] {
  let opts = ffi_scomb_callback_opts(
    scomb_opt_int_to_js(buffer_size),
    scomb_strategy_to_js(strategy),
  )
  ffi_scomb_callback(fn(q) { @ffi.js(f(q.cast())) }, opts).cast()
}

///|
/// Build a push-based `Stream` whose callback receives a typed
/// `CallbackQueue[A, E]` and has access to the stream's internal `Scope` (e.g.
/// for `@Effect.add_finalizer` cleanup of event listeners) (`Stream.callback`).
///
/// - **Upstream**: `effect/Stream.callback`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Stream#callback
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Stream.ts
pub fn[A, E, R0] Stream::callback_scoped(
  f : (CallbackQueue[A, E]) -> @Effect.Effect[
    Unit,
    E,
    @Effect.Provided[@Effect.Scope],
  ],
  buffer_size? : Int32,
  strategy? : @Effect.BackpressureStrategy,
) -> Stream[A, E, R0] {
  let opts = ffi_scomb_callback_opts(
    scomb_opt_int_to_js(buffer_size),
    scomb_strategy_to_js(strategy),
  )
  ffi_scomb_callback(fn(q) { @ffi.js(f(q.cast())) }, opts).cast()
}

///|
/// Build a push-based `Stream` whose callback receives a typed
/// `CallbackQueue[A, E]` and has access to both the stream's `Scope` and
/// ambient services `R` via `@Effect.WithScope[R]` (`Stream.callback`).
///
/// - **Upstream**: `effect/Stream.callback`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Stream#callback
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Stream.ts
pub fn[A, E, R] Stream::callback_scoped_with(
  f : (CallbackQueue[A, E]) -> @Effect.Effect[Unit, E, @Effect.WithScope[R]],
  buffer_size? : Int32,
  strategy? : @Effect.BackpressureStrategy,
) -> Stream[A, E, R] {
  let opts = ffi_scomb_callback_opts(
    scomb_opt_int_to_js(buffer_size),
    scomb_strategy_to_js(strategy),
  )
  ffi_scomb_callback(fn(q) { @ffi.js(f(q.cast())) }, opts).cast()
}

///|
/// Map each element to an inner stream, interrupting the previous inner stream
/// whenever a new outer element arrives (`Stream.switchMap`).
///
/// - **Upstream**: `effect/Stream.switchMap`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Stream#switchMap
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Stream.ts
pub fn[A, B, E, R] Stream::switch_map(
  self : Stream[A, E, R],
  f : (A) -> Stream[B, E, R],
  concurrency? : @Effect.Concurrency,
  buffer_size? : Int32,
) -> Stream[B, E, R] {
  let opts = ffi_scomb_conc_buf_opts(
    scomb_concurrency_to_js(concurrency),
    scomb_opt_int_to_js(buffer_size),
  )
  ffi_scomb_switch_map(@ffi.js(self), fn(a) { @ffi.js(f(a.cast())) }, opts).cast()
}

///|
/// Map each element to an inner stream and flatten with optional `concurrency`
/// and `buffer_size` controls (`Stream.flatMap`).
///
/// - **Upstream**: `effect/Stream.flatMap`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Stream#flatMap
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Stream.ts
pub fn[A, B, E, R] Stream::flat_map_with(
  self : Stream[A, E, R],
  f : (A) -> Stream[B, E, R],
  concurrency? : @Effect.Concurrency,
  buffer_size? : Int32,
) -> Stream[B, E, R] {
  let opts = ffi_scomb_conc_buf_opts(
    scomb_concurrency_to_js(concurrency),
    scomb_opt_int_to_js(buffer_size),
  )
  ffi_scomb_flat_map_opts(@ffi.js(self), fn(a) { @ffi.js(f(a.cast())) }, opts).cast()
}

///|
/// Transform each stream element effectfully with its zero-based index and
/// optional `concurrency` / `unordered` controls (`Stream.mapEffect`).
///
/// - **Upstream**: `effect/Stream.mapEffect`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Stream#mapEffect
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Stream.ts
pub fn[A, B, E, R] Stream::map_effect_with(
  self : Stream[A, E, R],
  f : (A, Int32) -> @Effect.Effect[B, E, R],
  concurrency? : @Effect.Concurrency,
  unordered? : Bool,
) -> Stream[B, E, R] {
  let opts = ffi_scomb_map_effect_options(
    scomb_concurrency_to_js(concurrency),
    scomb_opt_bool_to_js(unordered),
  )
  ffi_scomb_map_effect_opts(
    @ffi.js(self),
    fn(a, i) { @ffi.js(f(a.cast(), @ffi.ffi_to_int32(i))) },
    opts,
  ).cast()
}

///|
/// Create a lazy `Stream` directly from a MoonBit `Iter[A]` without eagerly
/// collecting all elements (`Stream.fromIteratorSucceed`). Safe for infinite
/// iterators when combined with `take`.
///
/// **Single-use**: `Iter[A]` holds mutable iteration state, so running the
/// returned `Stream` consumes the iterator once and re-running the same stream
/// yields empty. Construct a fresh `Iter[A]` per run (e.g. via `Stream::suspend`)
/// if the stream needs to be re-runnable.
///
/// - **Upstream**: `effect/Stream.fromIteratorSucceed`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Stream#fromIteratorSucceed
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Stream.ts
pub fn[A, E, R] Stream::from_iterator_succeed(
  iter : Iter[A],
  max_chunk_size? : Int32,
) -> Stream[A, E, R] {
  let js_iter = ffi_scomb_make_js_iter(fn() {
    match iter.next() {
      Some(v) => ffi_scomb_iter_yield(@ffi.js(v))
      None => ffi_scomb_iter_done()
    }
  })
  let clamped_chunk = match max_chunk_size {
    Some(n) => Some(if n <= 0 { 1 } else { n })
    None => None
  }
  ffi_scomb_from_iterator_succeed(js_iter, scomb_opt_int_to_js(clamped_chunk)).cast()
}

///|
/// Buffer up to `capacity` elements with optional backpressure `strategy`
/// (`Dropping`, `Sliding`, or `Suspend`, default `Suspend`) (`Stream.buffer`).
///
/// - **Upstream**: `effect/Stream.buffer`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Stream#buffer
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Stream.ts
pub fn[A, E, R] Stream::buffer(
  self : Stream[A, E, R],
  capacity : Int32,
  strategy? : @Effect.BackpressureStrategy,
) -> Stream[A, E, R] {
  let opts = ffi_scomb_buffer_opts(capacity, scomb_strategy_to_js(strategy))
  ffi_scomb_buffer(@ffi.js(self), opts).cast()
}

///|
/// Buffer elements with an unbounded queue (`Stream.buffer({ capacity: "unbounded" })`).
///
/// - **Extension**: MoonBit typed helper for unbounded `effect/Stream.buffer`.
pub fn[A, E, R] Stream::buffer_unbounded(
  self : Stream[A, E, R],
) -> Stream[A, E, R] {
  ffi_scomb_buffer(@ffi.js(self), ffi_scomb_buffer_unbounded_opts()).cast()
}

///|
/// Flatten a stream of streams into a single stream, optionally controlling
/// `concurrency` and `buffer_size` (`Stream.flatten`).
///
/// - **Upstream**: `effect/Stream.flatten`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Stream#flatten
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Stream.ts
pub fn[A, E, R] Stream::flatten(
  self : Stream[Stream[A, E, R], E, R],
  concurrency? : @Effect.Concurrency,
  buffer_size? : Int32,
) -> Stream[A, E, R] {
  let opts = ffi_scomb_conc_buf_opts(
    scomb_concurrency_to_js(concurrency),
    scomb_opt_int_to_js(buffer_size),
  )
  ffi_scomb_flatten(@ffi.js(self), opts).cast()
}

///|
/// Interleave elements from `self` and `that` into a single stream (`Stream.interleave`).
///
/// - **Upstream**: `effect/Stream.interleave`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Stream#interleave
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Stream.ts#L17207
pub fn[A, E, R] Stream::interleave(
  self : Stream[A, E, R],
  that : Stream[A, E, R],
) -> Stream[A, E, R] {
  ffi_curated_stream_interleave(@ffi.js(self), @ffi.js(that)).cast()
}

///|
/// Fall back to `or_else()` when `self` completes without emitting any elements (`Stream.orElseIfEmpty`).
///
/// - **Upstream**: `effect/Stream.orElseIfEmpty`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Stream#orElseIfEmpty
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Stream.ts#L10097
pub fn[A, E, R] Stream::or_else_if_empty(
  self : Stream[A, E, R],
  or_else : () -> Stream[A, E, R],
) -> Stream[A, E, R] {
  ffi_curated_stream_or_else_if_empty(@ffi.js(self), fn() { @ffi.js(or_else()) }).cast()
}

///|
/// Pair every element with its optional predecessor and successor as `(prev, curr, next)` (`Stream.zipWithPreviousAndNext`).
///
/// - **Upstream**: `effect/Stream.zipWithPreviousAndNext`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Stream#zipWithPreviousAndNext
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Stream.ts#L5806
pub fn[A, E, R] Stream::zip_with_previous_and_next(
  self : Stream[A, E, R],
) -> Stream[(A?, A, A?), E, R] {
  @ffi.ffi_stream_map(ffi_curated_stream_zip_with_prev_next(@ffi.js(self)), fn(
    t,
  ) {
    let prev_raw = @ffi.ffi_tuple_at(t, 0)
    let curr : A = @ffi.ffi_tuple_at(t, 1).cast()
    let next_raw = @ffi.ffi_tuple_at(t, 2)
    let prev : A? = if @ffi.ffi_option_is_some(prev_raw) {
      Some(@ffi.ffi_option_value(prev_raw).cast())
    } else {
      None
    }
    let next : A? = if @ffi.ffi_option_is_some(next_raw) {
      Some(@ffi.ffi_option_value(next_raw).cast())
    } else {
      None
    }
    @ffi.js((prev, curr, next))
  }).cast()
}

///|
/// Default chunk size (`4096`) used by upstream `effect/Stream` constructors.
///
/// - **Upstream**: `effect/Stream.DefaultChunkSize`
pub fn default_chunk_size() -> Int32 {
  4096
}

///|
/// A stream that never emits elements and never completes (`Stream.never`).
///
/// - **Upstream**: `effect/Stream.never`
pub fn[A, E, R] Stream::never() -> Stream[A, E, R] {
  ffi_curated_stream_const("never").cast()
}

///|
/// Suppress typed errors and defects emitted by `self`, completing cleanly if `self` fails (`Stream.ignore`).
///
/// - **Upstream**: `effect/Stream.ignore`
pub fn[A, E, R] Stream::ignore(
  self : Stream[A, E, R],
) -> Stream[A, @Effect.NoError, R] {
  ffi_curated_stream_ignore(@ffi.js(self)).cast()
}

///|
/// Suppress full error causes (including interruptions/defects) on `self` (`Stream.ignoreCause`).
///
/// - **Upstream**: `effect/Stream.ignoreCause`
pub fn[A, E, R] Stream::ignore_cause(
  self : Stream[A, E, R],
) -> Stream[A, @Effect.NoError, R] {
  ffi_curated_stream_ignore_cause(@ffi.js(self)).cast()
}

///|
/// Create a `Stream` from multiple in-memory chunk arrays (`Stream.fromArrays`).
///
/// - **Upstream**: `effect/Stream.fromArrays`
pub fn[A, E, R] Stream::from_arrays(
  chunks : ArrayView[Array[A]],
) -> Stream[A, E, R] {
  let arr = FixedArray::makei(chunks.length(), fn(i) {
    @ffi.js(FixedArray::from_array(chunks[i]))
  })
  ffi_curated_stream_from_arrays(arr).cast()
}

///|
/// Race multiple streams concurrently and continue emitting from whichever emits first (`Stream.raceAll`).
///
/// - **Upstream**: `effect/Stream.raceAll`
pub fn[A, E, R] Stream::race_all(
  streams : ArrayView[Stream[A, E, R]],
) -> Stream[A, E, R] {
  let arr = FixedArray::makei(streams.length(), fn(i) { @ffi.js(streams[i]) })
  ffi_curated_stream_race_all(arr).cast()
}

///|
/// Zip the latest emitted element from each stream in `streams` whenever any updates (`Stream.zipLatestAll`).
///
/// - **Upstream**: `effect/Stream.zipLatestAll`
pub fn[A, E, R] Stream::zip_latest_all(
  streams : ArrayView[Stream[A, E, R]],
) -> Stream[Array[A], E, R] {
  let arr = FixedArray::makei(streams.length(), fn(i) { @ffi.js(streams[i]) })
  @ffi.ffi_stream_map(ffi_curated_stream_zip_latest_all(arr), fn(tuple_js) {
    let fixed : FixedArray[A] = tuple_js.cast()
    @ffi.js(Array::from_fixed_array(fixed))
  }).cast()
}

///|
/// Default chunk size (`4096`) used by upstream `effect/Channel` constructors.
///
/// - **Upstream**: `effect/Channel.DefaultChunkSize`
pub fn channel_default_chunk_size() -> Int32 {
  4096
}

///|
/// The empty `Channel` that completes immediately with no outputs (`Channel.empty`).
///
/// - **Upstream**: `effect/Channel.empty`
pub fn channel_empty() -> Channel {
  ffi_curated_channel_const("empty").cast()
}

///|
/// A `Channel` that hangs indefinitely without completing (`Channel.never`).
///
/// - **Upstream**: `effect/Channel.never`
pub fn channel_never() -> Channel {
  ffi_curated_channel_const("never").cast()
}

///|
/// Ignore all failures emitted by `self` (`Channel.ignore`).
///
/// - **Upstream**: `effect/Channel.ignore`
pub fn Channel::ignore(self : Channel) -> Channel {
  ffi_curated_channel_unary("ignore", @ffi.js(self)).cast()
}

///|
/// Ignore all failure causes emitted by `self` (`Channel.ignoreCause`).
///
/// - **Upstream**: `effect/Channel.ignoreCause`
pub fn Channel::ignore_cause(self : Channel) -> Channel {
  ffi_curated_channel_unary("ignoreCause", @ffi.js(self)).cast()
}

///|
/// Run an effectful observation `f` on each output element of `self` (`Channel.tap`).
///
/// - **Upstream**: `effect/Channel.tap`
pub fn[A, X, E, R] Channel::tap(
  self : Channel,
  f : (A) -> @Effect.Effect[X, E, R],
) -> Channel {
  ffi_curated_channel_cb("tap", @ffi.js(self), fn(a) { @ffi.js(f(a.cast())) }).cast()
}

///|
/// Run an effectful observation `f` when `self` fails (`Channel.tapError`).
///
/// - **Upstream**: `effect/Channel.tapError`
pub fn[Err, X, E, R] Channel::tap_error(
  self : Channel,
  f : (Err) -> @Effect.Effect[X, E, R],
) -> Channel {
  ffi_curated_channel_cb("tapError", @ffi.js(self), fn(e) {
    @ffi.js(f(e.cast()))
  }).cast()
}

///|
/// Run an effectful observation `f` only on the first output emitted by `self` (`Channel.onFirst`).
///
/// - **Upstream**: `effect/Channel.onFirst`
pub fn[A, X, E, R] Channel::on_first(
  self : Channel,
  f : (A) -> @Effect.Effect[X, E, R],
) -> Channel {
  ffi_curated_channel_cb("onFirst", @ffi.js(self), fn(a) {
    @ffi.js(f(a.cast()))
  }).cast()
}

///|
/// Effectfully transform each output element of `self` (`Channel.mapEffect`).
///
/// - **Upstream**: `effect/Channel.mapEffect`
pub fn[A, B, E, R] Channel::map_effect(
  self : Channel,
  f : (A) -> @Effect.Effect[B, E, R],
) -> Channel {
  ffi_curated_channel_cb("mapEffect", @ffi.js(self), fn(a) {
    @ffi.js(f(a.cast()))
  }).cast()
}

///|
/// Effectfully transform the terminal done value of `self` (`Channel.mapDoneEffect`).
///
/// - **Upstream**: `effect/Channel.mapDoneEffect`
pub fn[Done, Done2, E, R] Channel::map_done_effect(
  self : Channel,
  f : (Done) -> @Effect.Effect[Done2, E, R],
) -> Channel {
  ffi_curated_channel_cb("mapDoneEffect", @ffi.js(self), fn(d) {
    @ffi.js(f(d.cast()))
  }).cast()
}

///|
/// Extract the underlying `Channel` backing `self` (`Stream.channel`).
///
/// - **Upstream**: `effect/Stream.Stream.channel`
pub fn[A, E, R] Stream::channel(self : Stream[A, E, R]) -> Channel {
  ffi_curated_stream_channel(@ffi.js(self)).cast()
}

///|
/// Evaluate each inner `Effect` emitted by `self` in order (`Stream.flattenEffect`).
///
/// - **Upstream**: `effect/Stream.flattenEffect`
pub fn[A, E, R] Stream::flatten_effect(
  self : Stream[@Effect.Effect[A, E, R], E, R],
) -> Stream[A, E, R] {
  ffi_curated_stream_flatten_effect(@ffi.js(self)).cast()
}

///|
/// Web `WritableStream` handle used by `channel_pull_into_writable_stream`.
///
/// - **Extension**: Opaque Web `WritableStream` handle in `opraying/effect/Stream`.
#external
pub type WritableStream

///|
/// Create a Web `WritableStream` whose `write` callback runs synchronously on each chunk.
///
/// - **Extension**: Helper constructor for `WritableStream` in `opraying/effect/Stream`.
pub fn[A] WritableStream::make(write : (A) -> Unit) -> WritableStream {
  ffi_make_writable_stream(fn(x) { write(x.cast()) })
}

///|
/// Construct a `Take` emitting a non-empty array of elements.
///
/// - **Extension**: Helper constructor for `Take` in `opraying/effect/Stream`.
pub fn[A] Take::of_array(values : ArrayView[A]) -> Take {
  let arr = FixedArray::makei(values.length(), fn(i) { @ffi.js(values[i]) })
  ffi_take_of_array(arr)
}

///|
/// Construct an empty terminal `Take` (`Exit.void`).
///
/// - **Extension**: Helper constructor for `Take` in `opraying/effect/Stream`.
pub fn Take::end() -> Take {
  ffi_take_end()
}

///|
/// Read the summary value from a `Sink` `End` tuple.
///
/// - **Extension**: Accessor on `End` in `opraying/effect/Stream`.
pub fn[A] End::value(self : End) -> A {
  ffi_end_value(self).cast()
}

///|
/// Convert a `Pull` handle into a typed `@Effect.Effect[A, E, R]` for low-level pull composition.
///
/// - **Extension**: Typed `Pull` to `Effect` conversion helper in `opraying/effect/Stream`.
pub fn[A, E, R] Pull::to_effect(self : Pull) -> @Effect.Effect[A, E, R] {
  @Effect.unsafe_from_js(self)
}

///|
/// Construct a tagged failure `Stream` (`{ _tag, message }`) for testing tag-based error combinators.
///
/// - **Extension**: Tagged error stream helper in `opraying/effect/Stream`.
pub fn[A, R] Stream::fail_tagged(
  tag : String,
  message : String,
) -> Stream[A, @Effect.RawError, R] {
  @ffi.ffi_stream_fail(ffi_tagged_error_make(tag, message)).cast()
}

///|
/// Run an input handler against the upstream `Pull` while `self` executes with an already-ended input
/// (`Channel.embedInput`).
///
/// - **Upstream**: `effect/Channel.embedInput`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Channel#embedInput
pub fn[E, R] Channel::embed_input(
  self : Channel,
  input : (Pull) -> @Effect.Effect[Unit, E, R],
) -> Channel {
  ffi_channel_embed_input(self, fn(pull) { @ffi.js(input(pull)) })
}

///|
/// Filter each element inside emitted non-empty arrays using an effectful predicate
/// `(element, index) -> Effect[Bool, E, R]` (`Channel.filterArrayEffect`).
///
/// - **Upstream**: `effect/Channel.filterArrayEffect`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Channel#filterArrayEffect
pub fn[A, E, R] Channel::filter_array_effect(
  self : Channel,
  predicate : (A, Int32) -> @Effect.Effect[Bool, E, R],
) -> Channel {
  ffi_channel_filter_array_effect(self, fn(a, i) {
    @ffi.js(predicate(a.cast(), @ffi.ffi_to_int32(i)))
  })
}

///|
/// Filter output elements of `self` with an effectful predicate (`Channel.filterEffect`).
///
/// - **Upstream**: `effect/Channel.filterEffect`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Channel#filterEffect
pub fn[A, E, R] Channel::filter_effect(
  self : Channel,
  predicate : (A) -> @Effect.Effect[Bool, E, R],
) -> Channel {
  ffi_channel_filter_effect(self, fn(a) { @ffi.js(predicate(a.cast())) })
}

///|
/// Create a `Channel` from a low-level pull transformation `(upstream, scope) -> Effect[Pull, E, R]`
/// (`Channel.fromTransform`).
///
/// - **Upstream**: `effect/Channel.fromTransform`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Channel#fromTransform
pub fn[E, R] channel_from_transform(
  transform : (Pull, @Effect.Scope) -> @Effect.Effect[Pull, E, R],
) -> Channel {
  ffi_channel_from_transform(fn(upstream, scope) {
    @ffi.js(transform(upstream, scope.cast()))
  })
}

///|
/// Return `true` when `cause` carries a wrapped upstream failure marker (`Channel.hasUpstreamFailure`).
///
/// - **Upstream**: `effect/Channel.hasUpstreamFailure`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Channel#hasUpstreamFailure
pub fn channel_has_upstream_failure(cause : @Effect.CauseRaw) -> Bool {
  ffi_channel_has_upstream_failure(@ffi.js(cause))
}

///|
/// Transform incoming input elements fed into `self` effectfully (`Channel.mapInput`).
///
/// - **Upstream**: `effect/Channel.mapInput`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Channel#mapInput
pub fn[In2, In1, E, R] Channel::map_input(
  self : Channel,
  f : (In2) -> @Effect.Effect[In1, E, R],
) -> Channel {
  ffi_channel_map_input(self, fn(i) { @ffi.js(f(i.cast())) })
}

///|
/// Transform incoming input error values fed into `self` effectfully (`Channel.mapInputError`).
///
/// - **Upstream**: `effect/Channel.mapInputError`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Channel#mapInputError
pub fn[E2, E1, R] Channel::map_input_error(
  self : Channel,
  f : (E2) -> @Effect.Effect[E1, E1, R],
) -> Channel {
  ffi_channel_map_input_error(self, fn(i) { @ffi.js(f(i.cast())) })
}

///|
/// Pull elements from `pull` into a Web `WritableStream`, converting write errors via `on_error`
/// (`Channel.pullIntoWritableStream`).
///
/// - **Upstream**: `effect/Channel.pullIntoWritableStream`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Channel#pullIntoWritableStream
pub fn[E] channel_pull_into_writable_stream(
  writable~ : WritableStream,
  pull~ : Pull,
  on_error~ : (@Effect.RawError) -> E,
  close_on_done? : Bool,
  on_abort? : (@Effect.CauseRaw) -> Unit,
) -> Pull {
  let abort_js = match on_abort {
    Some(cb) => @ffi.js(fn(c : @ffi.Js) { cb(c.cast()) })
    None => @ffi.ffi_undefined()
  }
  ffi_channel_pull_into_writable_stream(
    ffi_pull_into_ws_opts(
      writable,
      pull,
      fn(e) { @ffi.js(on_error(e.cast())) },
      scomb_opt_bool_to_js(close_on_done),
      abort_js,
    ),
  )
}

///|
/// Unwrap any upstream failure defect inside `effect` back into its original failure cause
/// (`Channel.restoreUpstreamFailure`).
///
/// - **Upstream**: `effect/Channel.restoreUpstreamFailure`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Channel#restoreUpstreamFailure
pub fn[A, E, R] channel_restore_upstream_failure(
  effect : @Effect.Effect[A, E, R],
) -> @Effect.Effect[A, E, R] {
  @Effect.unsafe_from_js(ffi_channel_restore_upstream_failure(@ffi.js(effect)))
}

///|
/// Statefully scan over output elements of `self` with an effectful accumulator (`Channel.scanEffect`).
///
/// - **Upstream**: `effect/Channel.scanEffect`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Channel#scanEffect
pub fn[S, A, E, R] Channel::scan_effect(
  self : Channel,
  initial : S,
  f : (S, A) -> @Effect.Effect[S, E, R],
) -> Channel {
  ffi_channel_scan_effect(self, @ffi.js(initial), fn(s, a) {
    @ffi.js(f(s.cast(), a.cast()))
  })
}

///|
/// Observe the full failure `Cause` of `self` effectfully without swallowing it (`Channel.tapCause`).
///
/// - **Upstream**: `effect/Channel.tapCause`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Channel#tapCause
pub fn[A, E, R] Channel::tap_cause(
  self : Channel,
  f : (@Effect.CauseRaw) -> @Effect.Effect[A, E, R],
) -> Channel {
  ffi_channel_tap_cause(self, fn(c) { @ffi.js(f(c.cast())) })
}

///|
/// Transform a `Channel` by applying `f` to its underlying `Pull` and `Scope` (`Channel.transformPull`).
///
/// - **Upstream**: `effect/Channel.transformPull`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Channel#transformPull
pub fn[E, R] Channel::transform_pull(
  self : Channel,
  f : (Pull, @Effect.Scope) -> @Effect.Effect[Pull, E, R],
) -> Channel {
  ffi_channel_transform_pull(self, fn(pull, scope) {
    @ffi.js(f(pull, scope.cast()))
  })
}

///|
/// Extract wrapped upstream failures from `cause` (`Channel.unwrapUpstreamFailure`).
///
/// - **Upstream**: `effect/Channel.unwrapUpstreamFailure`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Channel#unwrapUpstreamFailure
pub fn channel_unwrap_upstream_failure(
  cause : @Effect.CauseRaw,
) -> @Effect.CauseRaw {
  ffi_channel_unwrap_upstream_failure(@ffi.js(cause)).cast()
}

///|
/// Convert non-done failures in an upstream `Pull` into defects wrapping the original cause
/// (`Channel.upstreamFailureToDefect`).
///
/// - **Upstream**: `effect/Channel.upstreamFailureToDefect`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Channel#upstreamFailureToDefect
pub fn channel_upstream_failure_to_defect(pull : Pull) -> Pull {
  ffi_channel_upstream_failure_to_defect(pull)
}

///|
/// Recover from failures whose full `Cause` matches `filter`, preserving non-matching causes
/// (`Stream.catchCauseFilter`).
///
/// - **Upstream**: `effect/Stream.catchCauseFilter`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Stream#catchCauseFilter
pub fn[A, EB, E, R] Stream::catch_cause_filter(
  self : Stream[A, E, R],
  filter : (@Effect.CauseRaw) -> EB?,
  f : (EB, @Effect.CauseRaw) -> Stream[A, E, R],
) -> Stream[A, E, R] {
  ffi_stream_catch_cause_filter(
    @ffi.js(self),
    fn(c) {
      match filter(c.cast()) {
        Some(eb) => ffi_scomb_result_succeed(@ffi.js(eb))
        None => ffi_scomb_result_fail(c)
      }
    },
    fn(eb, c) { @ffi.js(f(eb.cast(), c.cast())) },
  ).cast()
}

///|
/// Recover from typed failures matched and narrowed by `filter`, optionally handling non-matching
/// failures with `or_else` (`Stream.catchFilter`).
///
/// - **Upstream**: `effect/Stream.catchFilter`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Stream#catchFilter
pub fn[A, EB, E, R] Stream::catch_filter(
  self : Stream[A, E, R],
  filter : (E) -> EB?,
  f : (EB) -> Stream[A, E, R],
  or_else? : (E) -> Stream[A, E, R],
) -> Stream[A, E, R] {
  let oe_js = match or_else {
    Some(oe) => @ffi.js(fn(e : @ffi.Js) { @ffi.js(oe(e.cast())) })
    None => @ffi.ffi_undefined()
  }
  ffi_stream_catch_filter(
    @ffi.js(self),
    fn(e) {
      match filter(e.cast()) {
        Some(eb) => ffi_scomb_result_succeed(@ffi.js(eb))
        None => ffi_scomb_result_fail(e)
      }
    },
    fn(eb) { @ffi.js(f(eb.cast())) },
    oe_js,
  ).cast()
}

///|
/// Recover from typed failures satisfying `refinement`, optionally handling non-matching failures
/// with `or_else` (`Stream.catchIf`).
///
/// - **Upstream**: `effect/Stream.catchIf`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Stream#catchIf
pub fn[A, E, R] Stream::catch_if(
  self : Stream[A, E, R],
  refinement : (E) -> Bool,
  f : (E) -> Stream[A, E, R],
  or_else? : (E) -> Stream[A, E, R],
) -> Stream[A, E, R] {
  let oe_js = match or_else {
    Some(oe) => @ffi.js(fn(e : @ffi.Js) { @ffi.js(oe(e.cast())) })
    None => @ffi.ffi_undefined()
  }
  ffi_stream_catch_if(
    @ffi.js(self),
    fn(e) { refinement(e.cast()) },
    fn(e) { @ffi.js(f(e.cast())) },
    oe_js,
  ).cast()
}

///|
/// Split `self` into scoped `(passes, fails)` streams using an effectful `Result` classifier
/// (`Stream.partitionEffect`).
///
/// - **Upstream**: `effect/Stream.partitionEffect`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Stream#partitionEffect
pub fn[A, Pass, Fail, E, R : @Effect.HasScope] Stream::partition_effect(
  self : Stream[A, E, R],
  filter : (A) -> @Effect.Effect[Result[Pass, Fail], E, R],
  capacity? : Int32,
  concurrency? : @Effect.Concurrency,
) -> @Effect.Effect[
  (Stream[Pass, E, @Effect.NoEnv], Stream[Fail, E, @Effect.NoEnv]),
  @Effect.NoError,
  R,
] {
  let _cap_scope : (R) -> @Effect.Provided[@Effect.Scope] = @Effect.HasScope::scope_cap
  ignore(_cap_scope)
  let opts = ffi_stream_partition_opts(
    scomb_opt_int_to_js(capacity),
    scomb_concurrency_to_js(concurrency),
  )
  @Effect.unsafe_from_js(
    @ffi.ffi_map(
      ffi_stream_partition_effect(
        @ffi.js(self),
        fn(a) {
          @ffi.js(
            filter(a.cast()).map(fn(res) {
              match res {
                Ok(p) => ffi_scomb_result_succeed(@ffi.js(p))
                Err(fl) => ffi_scomb_result_fail(@ffi.js(fl))
              }
            }),
          )
        },
        opts,
      ),
      fn(pair) {
        let out : (
          Stream[Pass, E, @Effect.NoEnv],
          Stream[Fail, E, @Effect.NoEnv],
        ) = (
          @ffi.ffi_tuple_at(pair, 0).cast(),
          @ffi.ffi_tuple_at(pair, 1).cast(),
        )
        @ffi.js(out)
      },
    ),
  )
}

///|
/// Observe typed errors whose `_tag` matches `tag` effectfully without altering stream output
/// (`Stream.tapErrorTag`).
///
/// - **Upstream**: `effect/Stream.tapErrorTag`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Stream#tapErrorTag
pub fn[A, Err, X, E, R] Stream::tap_error_tag(
  self : Stream[A, Err, R],
  tag : String,
  f : (Err) -> @Effect.Effect[X, E, R],
) -> Stream[A, Err, R] {
  ffi_stream_tap_error_tag(@ffi.js(self), tag, fn(e) { @ffi.js(f(e.cast())) }).cast()
}

///|
/// Transform `self` by applying `f` to its underlying chunk `Pull` and `Scope` (`Stream.transformPull`).
///
/// - **Upstream**: `effect/Stream.transformPull`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Stream#transformPull
pub fn[A, B, E, R] Stream::transform_pull(
  self : Stream[A, E, R],
  f : (Pull, @Effect.Scope) -> @Effect.Effect[Pull, E, R],
) -> Stream[B, E, R] {
  ffi_stream_transform_pull(@ffi.js(self), fn(pull, scope) {
    @ffi.js(f(pull, scope.cast()))
  }).cast()
}

///|
/// Convert a `Take` value into a `Pull` (`Take.toPull`).
///
/// - **Upstream**: `effect/Take.toPull`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Take#toPull
pub fn take_to_pull(take : Take) -> Pull {
  ffi_take_to_pull(take)
}
