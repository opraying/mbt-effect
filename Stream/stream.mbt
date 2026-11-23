///|
/// `Stream<A, E, R>` of Effect.
#external
pub type Stream[A, E, R]

///|
/// View a JavaScript value as a `Stream`. Unchecked: how a binding states the
/// type of a `Stream` produced by TypeScript code.
pub fn[V, A, E, R] unsafe_from_js(value : V) -> Stream[A, E, R] = "%identity"

///|
pub fn[A, E, R] Stream::empty() -> Stream[A, E, R] {
  @ffi.ffi_stream_from_array([]).cast()
}

///|
pub fn[A, E, R] Stream::fail(error : E) -> Stream[A, E, R] {
  @ffi.ffi_stream_fail(@ffi.js(error)).cast()
}

///|
pub fn[A, E, R] Stream::from_array(values : Array[A]) -> Stream[A, E, R] {
  let xs : FixedArray[@ffi.Js] = FixedArray::makei(values.length(), fn(i) {
    @ffi.js(values[i])
  })
  @ffi.ffi_stream_from_array(xs).cast()
}

///|
/// A stream of one element, the result of `effect`.
pub fn[A, E, R] Stream::from_effect(
  effect : @Effect.Effect[A, E, R],
) -> Stream[A, E, R] {
  @ffi.ffi_stream_from_effect(@ffi.js(effect)).cast()
}

///|
/// Unfold a state: `step` returns the next element and state, or `None` to
/// end the stream.
pub fn[S, A, E, R] Stream::unfold(
  init : S,
  step : (S) -> @Effect.Effect[(A, S)?, E, R],
) -> Stream[A, E, R] {
  @ffi.ffi_stream_unfold(@ffi.js(init), fn(s) {
    @ffi.ffi_map(@ffi.js(step(s.cast())), fn(next) {
      let next : (A, S)? = next.cast()
      match next {
        Some((a, s)) => @ffi.ffi_pair(@ffi.js(a), @ffi.js(s))
        None => @ffi.ffi_undefined()
      }
    })
  }).cast()
}

///|
/// The elements offered to `queue`, until the queue is ended.
pub fn[A, E, R] Stream::from_queue(queue : @State.Queue[A]) -> Stream[A, E, R] {
  @ffi.ffi_stream_from_queue(@ffi.js(queue)).cast()
}

///|
#module("effect/SubscriptionRef")
extern "js" fn ffi_subscription_ref_changes(ref_ : @ffi.Js) -> @ffi.Js = "changes"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_from_pubsub(pubsub : @ffi.Js) -> @ffi.Js = "fromPubSub"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_run_sink(stream : @ffi.Js, sink : @ffi.Js) -> @ffi.Js = "run"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_grouped(stream : @ffi.Js, size : Int32) -> @ffi.Js = "grouped"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_tap(
  stream : @ffi.Js,
  f : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "tap"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_merge(left : @ffi.Js, right : @ffi.Js) -> @ffi.Js = "merge"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_debounce(
  stream : @ffi.Js,
  duration : @ffi.Js,
) -> @ffi.Js = "debounce"

///|
/// The elements published to `pubsub` while the stream runs.
pub fn[A, E, R] Stream::from_pubsub(
  pubsub : @State.PubSub[A],
) -> Stream[A, E, R] {
  ffi_stream_from_pubsub(@ffi.js(pubsub)).cast()
}

///|
/// The current value of a SubscriptionRef, then every change.
pub fn[A, E, R] Stream::changes(
  ref_ : @State.SubscriptionRef[A],
) -> Stream[A, E, R] {
  ffi_subscription_ref_changes(@ffi.js(ref_)).cast()
}

///|
pub fn[A, B, E, R] Stream::map(
  self : Stream[A, E, R],
  f : (A) -> B,
) -> Stream[B, E, R] {
  @ffi.ffi_stream_map(@ffi.js(self), fn(a) { @ffi.js(f(a.cast())) }).cast()
}

///|
/// `concurrency=0` is unbounded; the default `1` is sequential.
pub fn[A, B, E, R] Stream::map_effect(
  self : Stream[A, E, R],
  f : (A) -> @Effect.Effect[B, E, R],
  concurrency~ : Int32 = 1,
) -> Stream[B, E, R] {
  @ffi.ffi_stream_map_effect(
    @ffi.js(self),
    fn(a) { @ffi.js(f(a.cast())) },
    @ffi.ffi_concurrency(concurrency),
  ).cast()
}

///|
pub fn[A, B, E, R] Stream::flat_map(
  self : Stream[A, E, R],
  f : (A) -> Stream[B, E, R],
) -> Stream[B, E, R] {
  @ffi.ffi_stream_flat_map(@ffi.js(self), fn(a) { @ffi.js(f(a.cast())) }).cast()
}

///|
pub fn[A, E, E2, R] Stream::map_error(
  self : Stream[A, E, R],
  f : (E) -> E2,
) -> Stream[A, E2, R] {
  @ffi.ffi_stream_map_error(@ffi.js(self), fn(e) { @ffi.js(f(e.cast())) }).cast()
}

///|
pub fn[A, E, R] Stream::filter(
  self : Stream[A, E, R],
  f : (A) -> Bool,
) -> Stream[A, E, R] {
  @ffi.ffi_stream_filter(@ffi.js(self), fn(a) { f(a.cast()) }).cast()
}

///|
pub fn[A, E, R] Stream::take(
  self : Stream[A, E, R],
  n : Int32,
) -> Stream[A, E, R] {
  @ffi.ffi_stream_take(@ffi.js(self), n).cast()
}

///|
pub fn[A, E, R] Stream::concat(
  self : Stream[A, E, R],
  that : Stream[A, E, R],
) -> Stream[A, E, R] {
  @ffi.ffi_stream_concat(@ffi.js(self), @ffi.js(that)).cast()
}

///|
/// Run `finalizer` when the stream ends: completion, failure or
/// interruption of its consumer.
pub fn[A, E, R] Stream::ensuring(
  self : Stream[A, E, R],
  finalizer : @Effect.Effect[Unit, @Effect.NoError, R],
) -> Stream[A, E, R] {
  @ffi.ffi_stream_ensuring(@ffi.js(self), @ffi.js(finalizer)).cast()
}

///|
pub fn[A, E, R] Stream::run_collect(
  self : Stream[A, E, R],
) -> @Effect.Effect[Array[A], E, R] {
  @ffi.ffi_map(@ffi.ffi_stream_run_collect(@ffi.js(self)), fn(out) {
    let out : FixedArray[A] = out.cast()
    @ffi.js(Array::from_fixed_array(out))
  }).cast()
}

///|
pub fn[A, E, R] Stream::run_for_each(
  self : Stream[A, E, R],
  f : (A) -> @Effect.Effect[Unit, E, R],
) -> @Effect.Effect[Unit, E, R] {
  @ffi.ffi_stream_run_for_each(@ffi.js(self), fn(a) { @ffi.js(f(a.cast())) }).cast()
}

///|
pub fn[A, Z, E, R] Stream::run_fold(
  self : Stream[A, E, R],
  init : Z,
  f : (Z, A) -> Z,
) -> @Effect.Effect[Z, E, R] {
  @ffi.ffi_stream_run_fold(@ffi.js(self), fn() { @ffi.js(init) }, fn(z, a) {
    @ffi.js(f(z.cast(), a.cast()))
  }).cast()
}

///|
pub fn[A, B, E, R] Stream::run(
  self : Stream[A, E, R],
  sink : Sink[B, A, E, R],
) -> @Effect.Effect[B, E, R] {
  ffi_stream_run_sink(@ffi.js(self), @ffi.js(sink)).cast()
}

///|
pub fn[A, E, R] Stream::grouped(
  self : Stream[A, E, R],
  size : Int32,
) -> Stream[Array[A], E, R] {
  @ffi.ffi_stream_map(ffi_stream_grouped(@ffi.js(self), size), fn(xs) {
    let arr : FixedArray[A] = xs.cast()
    @ffi.js(Array::from_fixed_array(arr))
  }).cast()
}

///|
pub fn[A, E, R] Stream::tap(
  self : Stream[A, E, R],
  f : (A) -> @Effect.Effect[Unit, E, R],
) -> Stream[A, E, R] {
  ffi_stream_tap(@ffi.js(self), fn(a) { @ffi.js(f(a.cast())) }).cast()
}

///|
pub fn[A, E, R] Stream::merge(
  self : Stream[A, E, R],
  that : Stream[A, E, R],
) -> Stream[A, E, R] {
  ffi_stream_merge(@ffi.js(self), @ffi.js(that)).cast()
}

///|
pub fn[A, E, R, D : @Effect.ToDuration] Stream::debounce(
  self : Stream[A, E, R],
  duration : D,
) -> Stream[A, E, R] {
  let d = duration.to_duration()
  ffi_stream_debounce(@ffi.js(self), @ffi.js(d)).cast()
}

///|
/// Single-element stream (`Stream.succeed`).
pub fn[A, E, R] Stream::succeed(value : A) -> Stream[A, E, R] {
  ffi_stream_succeed(@ffi.js(value)).cast()
}

///|
/// Construct a stream from `values` (`Stream.make`).
pub fn[A, E, R] Stream::make(values : Array[A]) -> Stream[A, E, R] {
  Stream::from_array(values)
}

///|
/// Single-element stream evaluated lazily on each run (`Stream.sync`).
pub fn[A, E, R] Stream::sync(f : () -> A) -> Stream[A, E, R] {
  ffi_stream_sync(fn() { @ffi.js(f()) }).cast()
}

///|
/// Construct a stream from a MoonBit `Iter[A]`.
pub fn[A, E, R] Stream::from_iter(iter : Iter[A]) -> Stream[A, E, R] {
  Stream::from_array(iter.collect())
}

///|
/// Inclusive integer range `[start, end]` (`Stream.range`). Empty if `start > end`.
pub fn[E, R] Stream::range(start : Int32, end : Int32) -> Stream[Int32, E, R] {
  ffi_stream_range(start, end).cast()
}

///|
/// Infinite stream `init, next(init), next(next(init)), ...` (`Stream.iterate`).
pub fn[A, E, R] Stream::iterate(init : A, next : (A) -> A) -> Stream[A, E, R] {
  ffi_stream_iterate(@ffi.js(init), fn(a) { @ffi.js(next(a.cast())) }).cast()
}

///|
/// Repeat `eff` indefinitely as a stream (`Stream.fromEffectRepeat`).
pub fn[A, E, R] Stream::repeat_effect(
  eff : @Effect.Effect[A, E, R],
) -> Stream[A, E, R] {
  ffi_stream_from_effect_repeat(@ffi.js(eff)).cast()
}

///|
/// Emit `()` immediately and then every `interval` (`Stream.tick`).
pub fn[E, R, D : @Effect.ToDuration] Stream::tick(
  interval : D,
) -> Stream[Unit, E, R] {
  let d = interval.to_duration()
  @ffi.ffi_stream_map(ffi_stream_tick(@ffi.js(d)), fn(_) { @ffi.js(()) }).cast()
}

///|
/// Skip the first `n` elements (`Stream.drop`).
pub fn[A, E, R] Stream::drop(
  self : Stream[A, E, R],
  n : Int32,
) -> Stream[A, E, R] {
  ffi_stream_drop(@ffi.js(self), n).cast()
}

///|
/// Emit elements while `pred` holds, then stop (`Stream.takeWhile`).
pub fn[A, E, R] Stream::take_while(
  self : Stream[A, E, R],
  pred : (A) -> Bool,
) -> Stream[A, E, R] {
  ffi_stream_take_while(@ffi.js(self), fn(a) { pred(a.cast()) }).cast()
}

///|
/// Drop leading elements satisfying `pred`, then emit the rest (`Stream.dropWhile`).
pub fn[A, E, R] Stream::drop_while(
  self : Stream[A, E, R],
  pred : (A) -> Bool,
) -> Stream[A, E, R] {
  ffi_stream_drop_while(@ffi.js(self), fn(a) { pred(a.cast()) }).cast()
}

///|
/// Filter and transform elements in one pass (`Stream.filterMap`).
pub fn[A, B, E, R] Stream::filter_map(
  self : Stream[A, E, R],
  f : (A) -> B?,
) -> Stream[B, E, R] {
  ffi_stream_filter_map(@ffi.js(self), fn(a) {
    match f(a.cast()) {
      Some(b) => ffi_filter_succeed(@ffi.js(b))
      None => ffi_filter_fail(@ffi.ffi_undefined())
    }
  }).cast()
}

///|
/// Running fold emitting `init` followed by every intermediate state (`Stream.scan`).
pub fn[A, S, E, R] Stream::scan(
  self : Stream[A, E, R],
  init : S,
  f : (S, A) -> S,
) -> Stream[S, E, R] {
  ffi_stream_scan(@ffi.js(self), fn() { @ffi.js(init) }, fn(s, a) {
    @ffi.js(f(s.cast(), a.cast()))
  }).cast()
}

///|
/// Point-wise zip of two streams, ending when either ends (`Stream.zip`).
pub fn[A, B, E, R] Stream::zip(
  self : Stream[A, E, R],
  other : Stream[B, E, R],
) -> Stream[(A, B), E, R] {
  @ffi.ffi_stream_map(ffi_stream_zip(@ffi.js(self), @ffi.js(other)), fn(pair) {
    let a : A = @ffi.ffi_tuple_at(pair, 0).cast()
    let b : B = @ffi.ffi_tuple_at(pair, 1).cast()
    @ffi.js((a, b))
  }).cast()
}

///|
/// Point-wise zip with a combiner `f`, ending when either stream ends (`Stream.zipWith`).
pub fn[A, B, C, E, R] Stream::zip_with(
  self : Stream[A, E, R],
  other : Stream[B, E, R],
  f : (A, B) -> C,
) -> Stream[C, E, R] {
  ffi_stream_zip_with(@ffi.js(self), @ffi.js(other), fn(a, b) {
    @ffi.js(f(a.cast(), b.cast()))
  }).cast()
}

///|
/// Emit `prefix` elements before `self` (`Stream.prepend`).
pub fn[A, E, R] Stream::prepend(
  self : Stream[A, E, R],
  prefix : Array[A],
) -> Stream[A, E, R] {
  let xs : FixedArray[@ffi.Js] = FixedArray::makei(prefix.length(), fn(i) {
    @ffi.js(prefix[i])
  })
  ffi_stream_prepend(@ffi.js(self), xs).cast()
}

///|
/// Insert `separator` between consecutive elements (`Stream.intersperse`).
pub fn[A, E, R] Stream::intersperse(
  self : Stream[A, E, R],
  separator : A,
) -> Stream[A, E, R] {
  ffi_stream_intersperse(@ffi.js(self), @ffi.js(separator)).cast()
}

///|
/// Batch elements into arrays of up to `max_size` or within `window` (`Stream.groupedWithin`).
pub fn[A, E, R, D : @Effect.ToDuration] Stream::grouped_within(
  self : Stream[A, E, R],
  max_size : Int32,
  window : D,
) -> Stream[Array[A], E, R] {
  let d = window.to_duration()
  @ffi.ffi_stream_map(
    ffi_stream_grouped_within(@ffi.js(self), max_size, @ffi.js(d)),
    fn(xs) {
      let arr : FixedArray[A] = xs.cast()
      @ffi.js(Array::from_fixed_array(arr))
    },
  ).cast()
}

///|
/// Recover from a typed failure by switching to `handler(err)` (`Stream.catch`).
pub fn[A, E, E2, R] Stream::catch_(
  self : Stream[A, E, R],
  handler : (E) -> Stream[A, E2, R],
) -> Stream[A, E2, R] {
  ffi_stream_catch(@ffi.js(self), fn(e) { @ffi.js(handler(e.cast())) }).cast()
}

///|
/// Switch to `fallback()` on any typed failure.
pub fn[A, E, E2, R] Stream::or_else(
  self : Stream[A, E, R],
  fallback : () -> Stream[A, E2, R],
) -> Stream[A, E2, R] {
  self.catch_(fn(_) { fallback() })
}

///|
/// Recover from any typed failure by emitting `fallback()` (`Stream.orElseSucceed`).
pub fn[A, E, E2, R] Stream::or_else_succeed(
  self : Stream[A, E, R],
  fallback : () -> A,
) -> Stream[A, E2, R] {
  ffi_stream_or_else_succeed(@ffi.js(self), fn(_) { @ffi.js(fallback()) }).cast()
}

///|
/// Observe typed failures without recovering (`Stream.tapError`).
pub fn[A, E, R] Stream::tap_error(
  self : Stream[A, E, R],
  f : (E) -> @Effect.Effect[Unit, E, R],
) -> Stream[A, E, R] {
  ffi_stream_tap_error(@ffi.js(self), fn(e) { @ffi.js(f(e.cast())) }).cast()
}

///|
/// Expose the underlying chunks of `self` as `Array[A]` elements (`Stream.chunks`).
pub fn[A, E, R] Stream::chunks(
  self : Stream[A, E, R],
) -> Stream[Array[A], E, R] {
  @ffi.ffi_stream_map(ffi_stream_chunks(@ffi.js(self)), fn(xs) {
    let arr : FixedArray[A] = xs.cast()
    @ffi.js(Array::from_fixed_array(arr))
  }).cast()
}

///|
/// Split an arbitrary string chunk stream on `\n` / `\r\n` boundaries (`Stream.splitLines`).
pub fn[E, R] Stream::split_lines(
  self : Stream[String, E, R],
) -> Stream[String, E, R] {
  ffi_stream_split_lines(@ffi.js(self)).cast()
}

///|
/// Concatenate all string chunks into a single `String` (`Stream.mkString`).
pub fn[E, R] Stream::mk_string(
  self : Stream[String, E, R],
) -> @Effect.Effect[String, E, R] {
  ffi_stream_mk_string(@ffi.js(self)).cast()
}

///|
/// Streaming UTF-8 decoder (`Stream.decodeText`), safe across multi-byte chunk boundaries.
pub fn[E, R] Stream::decode_utf8(
  self : Stream[Bytes, E, R],
) -> Stream[String, E, R] {
  ffi_stream_decode_text(@ffi.js(self)).cast()
}

///|
/// Streaming UTF-8 encoder (`Stream.encodeText`).
pub fn[E, R] Stream::encode_utf8(
  self : Stream[String, E, R],
) -> Stream[Bytes, E, R] {
  ffi_stream_encode_text(@ffi.js(self)).cast()
}

///|
/// Run `self` for its first element, or `None` if empty (`Stream.runHead`).
pub fn[A, E, R] Stream::run_head(
  self : Stream[A, E, R],
) -> @Effect.Effect[A?, E, R] {
  @ffi.ffi_map(ffi_stream_run_head(@ffi.js(self)), fn(o) {
    let out : A? = if @ffi.ffi_option_is_some(o) {
      Some(@ffi.ffi_option_value(o).cast())
    } else {
      None
    }
    @ffi.js(out)
  }).cast()
}

///|
/// Run `self` for its last element, or `None` if empty (`Stream.runLast`).
pub fn[A, E, R] Stream::run_last(
  self : Stream[A, E, R],
) -> @Effect.Effect[A?, E, R] {
  @ffi.ffi_map(ffi_stream_run_last(@ffi.js(self)), fn(o) {
    let out : A? = if @ffi.ffi_option_is_some(o) {
      Some(@ffi.ffi_option_value(o).cast())
    } else {
      None
    }
    @ffi.js(out)
  }).cast()
}

///|
/// Count all elements emitted by `self` (`Stream.runCount`).
pub fn[A, E, R] Stream::run_count(
  self : Stream[A, E, R],
) -> @Effect.Effect[Int32, E, R] {
  @ffi.ffi_map(ffi_stream_run_count(@ffi.js(self)), fn(n) {
    @ffi.js(ffi_to_int32(n))
  }).cast()
}

///|
/// Sum all `Int32` elements emitted by `self` (`Stream.runSum`).
pub fn[E, R] Stream::run_sum_int(
  self : Stream[Int32, E, R],
) -> @Effect.Effect[Int32, E, R] {
  @ffi.ffi_map(ffi_stream_run_sum(@ffi.js(self)), fn(n) {
    @ffi.js(ffi_to_int32(n))
  }).cast()
}

///|
/// Pipe every element of `self` into `queue` and end `queue` on completion (`Stream.runIntoQueue`).
pub fn[A, E, R] Stream::run_into_queue(
  self : Stream[A, E, R],
  queue : @State.Queue[A],
) -> @Effect.Effect[Unit, E, R] {
  @ffi.ffi_map(ffi_stream_run_into_queue(@ffi.js(self), @ffi.js(queue)), fn(_) {
    @ffi.js(())
  }).cast()
}

///|
pub fn[A, E, R] Stream::run_drain(
  self : Stream[A, E, R],
) -> @Effect.Effect[Unit, E, R] {
  @ffi.ffi_map(@ffi.ffi_stream_run_drain(@ffi.js(self)), fn(_) { @ffi.js(()) }).cast()
}

///|
/// Pull the stream by hand: the result is an effect that yields the next
/// chunk each time it runs, and `None` once the stream has ended.
///
/// ```mbt nocheck
/// @Effect.gen(g => {
///   let pull = g.bind(stream.to_pull())
///   while g.bind(pull) is Some(chunk) {
///     ...
///   }
/// }) |> @Effect.scoped
/// ```
///
/// The stream lives in the surrounding `Scope` (hence `@Effect.HasScope`): closing
/// it, also by interruption, finalizes the stream. Effect's own `Pull`
/// signals the end with a `Cause.Done` in the failure channel; it is
/// turned into `None` here, because typed as an `E` it would be mis-cast.
pub fn[A, E, R : @Effect.HasScope] Stream::to_pull(
  self : Stream[A, E, R],
) -> @Effect.Effect[@Effect.Effect[FixedArray[A]?, E, R], E, R] {
  let _cap : (R) -> @Effect.Provided[@Effect.Scope] = @Effect.HasScope::scope_cap
  @ffi.ffi_map(@ffi.ffi_stream_to_pull(@ffi.js(self)), fn(pull) {
    @ffi.ffi_catch_if(
      @ffi.ffi_map(pull, fn(chunk) {
        let some : FixedArray[A]? = Some(chunk.cast())
        @ffi.js(some)
      }),
      @ffi.ffi_is_done,
      fn(_) {
        let none : FixedArray[A]? = None
        @ffi.ffi_succeed(@ffi.js(none))
      },
    )
  }).cast()
}
