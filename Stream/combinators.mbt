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
  ffi_scomb_from_iterator_succeed(js_iter, scomb_opt_int_to_js(max_chunk_size)).cast()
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
