///|
/// `Stream<A, E, R>` of Effect.
#external
pub type Stream[A, E, R]

///|
/// View a JavaScript value as a `Stream`. Unchecked: how a binding states the
/// type of a `Stream` produced by TypeScript code.
///
/// For open-`Error` channels (`Stream[A, Error, R]`), prefer `from_js_error` so
/// raw JavaScript failures are wrapped into `@Effect.UpstreamError` at the source.
///
/// - **Extension**: MoonBit JS FFI / `ServiceTag` capability bridge.
pub fn[V, A, E, R] unsafe_from_js(value : V) -> Stream[A, E, R] = "%identity"

///|
/// View a raw JavaScript `Stream<A, unknown, R>` value as a sound
/// `Stream[A, Error, R]`, normalizing non-MoonBit JS errors into
/// `@Effect.UpstreamError` at the source while passing compiled MoonBit
/// `suberror` values through unchanged.
///
/// - **Extension**: MoonBit JS FFI open-`Error` source adapter in `opraying/effect/Stream`.
pub fn[V, A, R] from_js_error(value : V) -> Stream[A, Error, R] {
  unsafe_from_js(value).decode_error_to_upstream()
}

///|
/// - **Upstream**: `effect/Stream.empty`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Stream#empty
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Stream.ts#L748
pub fn[A, E, R] Stream::empty() -> Stream[A, E, R] {
  @ffi.ffi_stream_from_array([]).cast()
}

///|
/// - **Upstream**: `effect/Stream.fail`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Stream#fail
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Stream.ts#L849
pub fn[A, E, R] Stream::fail(error : E) -> Stream[A, E, R] {
  @ffi.ffi_stream_fail(@ffi.js(error)).cast()
}

///|
/// - **Upstream**: `effect/Stream.fromArray`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Stream#fromArray
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Stream.ts#L1100
pub fn[A, E, R] Stream::from_array(values : ArrayView[A]) -> Stream[A, E, R] {
  let xs : FixedArray[@ffi.Js] = FixedArray::makei(values.length(), fn(i) {
    @ffi.js(values[i])
  })
  @ffi.ffi_stream_from_array(xs).cast()
}

///|
/// A stream of one element, the result of `effect`.
///
/// - **Upstream**: `effect/Stream.fromEffect`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Stream#fromEffect
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Stream.ts#L358
pub fn[A, E, R] Stream::from_effect(
  effect : @Effect.Effect[A, E, R],
) -> Stream[A, E, R] {
  @ffi.ffi_stream_from_effect(@ffi.js(effect)).cast()
}

///|
/// Unfold a state: `step` returns the next element and state, or `None` to
/// end the stream.
///
/// - **Upstream**: `effect/Stream.unfold`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Stream#unfold
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Stream.ts#L1527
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
///
/// - **Upstream**: `effect/SubscriptionRef.changes`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/SubscriptionRef#changes
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/SubscriptionRef.ts#L166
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
///
/// - **Upstream**: `effect/Stream.fromPubSub`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Stream#fromPubSub
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Stream.ts#L1225
pub fn[A, E, R] Stream::from_pubsub(
  pubsub : @State.PubSub[A],
) -> Stream[A, E, R] {
  ffi_stream_from_pubsub(@ffi.js(pubsub)).cast()
}

///|
/// The current value of a SubscriptionRef, then every change.
///
/// - **Upstream**: `effect/SubscriptionRef.changes`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/SubscriptionRef#changes
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/SubscriptionRef.ts#L166
pub fn[A, E, R] Stream::changes(
  ref_ : @State.SubscriptionRef[A],
) -> Stream[A, E, R] {
  ffi_subscription_ref_changes(@ffi.js(ref_)).cast()
}

///|
/// - **Upstream**: `effect/Stream.map`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Stream#map
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Stream.ts#L1769
pub fn[A, B, E, R] Stream::map(
  self : Stream[A, E, R],
  f : (A) -> B,
) -> Stream[B, E, R] {
  @ffi.ffi_stream_map(@ffi.js(self), fn(a) { @ffi.js(f(a.cast())) }).cast()
}

///|
/// `concurrency=0` is unbounded; the default `1` is sequential.
///
/// - **Upstream**: `effect/Stream.mapEffect`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Stream#mapEffect
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Stream.ts#L2153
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
/// - **Upstream**: `effect/Stream.flatMap`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Stream#flatMap
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Stream.ts#L2879
pub fn[A, B, E, R] Stream::flat_map(
  self : Stream[A, E, R],
  f : (A) -> Stream[B, E, R],
) -> Stream[B, E, R] {
  @ffi.ffi_stream_flat_map(@ffi.js(self), fn(a) { @ffi.js(f(a.cast())) }).cast()
}

///|
/// - **Upstream**: `effect/Stream.mapError`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Stream#mapError
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Stream.ts#L9802
pub fn[A, E, E2, R] Stream::map_error(
  self : Stream[A, E, R],
  f : (E) -> E2,
) -> Stream[A, E2, R] {
  @ffi.ffi_stream_map_error(@ffi.js(self), fn(e) { @ffi.js(f(e.cast())) }).cast()
}

///|
/// Normalize raw JavaScript errors in the open `Error` failure channel of `self`
/// into `@Effect.UpstreamError`, passing any compiled MoonBit `suberror` through
/// unchanged.
///
/// - **Extension**: MoonBit JS FFI open `Error` boundary guard in `opraying/effect/Stream`.
pub fn[A, R] Stream::decode_error_to_upstream(
  self : Stream[A, Error, R],
) -> Stream[A, Error, R] {
  @ffi.ffi_stream_map_error(@ffi.js(self), fn(e) {
    if @ffi.ffi_is_mbt_error(e) {
      e
    } else {
      @ffi.js(@Effect.upstream_error_from_js(e))
    }
  }).cast()
}

///|
/// - **Upstream**: `effect/Stream.filter`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Stream#filter
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Stream.ts#L6346
pub fn[A, E, R] Stream::filter(
  self : Stream[A, E, R],
  f : (A) -> Bool,
) -> Stream[A, E, R] {
  @ffi.ffi_stream_filter(@ffi.js(self), fn(a) { f(a.cast()) }).cast()
}

///|
/// - **Upstream**: `effect/Stream.take`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Stream#take
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Stream.ts#L10881
pub fn[A, E, R] Stream::take(
  self : Stream[A, E, R],
  n : Int32,
) -> Stream[A, E, R] {
  @ffi.ffi_stream_take(@ffi.js(self), n).cast()
}

///|
/// - **Upstream**: `effect/Stream.concat`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Stream#concat
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Stream.ts#L3941
pub fn[A, E, R] Stream::concat(
  self : Stream[A, E, R],
  that : Stream[A, E, R],
) -> Stream[A, E, R] {
  @ffi.ffi_stream_concat(@ffi.js(self), @ffi.js(that)).cast()
}

///|
/// Run `finalizer` when the stream ends: completion, failure or
/// interruption of its consumer.
///
/// - **Upstream**: `effect/Stream.ensuring`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Stream#ensuring
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Stream.ts#L18147
pub fn[A, E, R] Stream::ensuring(
  self : Stream[A, E, R],
  finalizer : @Effect.Effect[Unit, @Effect.NoError, R],
) -> Stream[A, E, R] {
  @ffi.ffi_stream_ensuring(@ffi.js(self), @ffi.js(finalizer)).cast()
}

///|
/// - **Upstream**: `effect/Stream.runCollect`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Stream#runCollect
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Stream.ts#L19430
pub fn[A, E, R] Stream::run_collect(
  self : Stream[A, E, R],
) -> @Effect.Effect[Array[A], E, R] {
  @ffi.ffi_map(@ffi.ffi_stream_run_collect(@ffi.js(self)), fn(out) {
    let out : FixedArray[A] = out.cast()
    @ffi.js(Array::from_fixed_array(out))
  }).cast()
}

///|
/// - **Upstream**: `effect/Stream.runForEach`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Stream#runForEach
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Stream.ts#L19775
pub fn[A, E, R] Stream::run_for_each(
  self : Stream[A, E, R],
  f : (A) -> @Effect.Effect[Unit, E, R],
) -> @Effect.Effect[Unit, E, R] {
  @ffi.ffi_stream_run_for_each(@ffi.js(self), fn(a) { @ffi.js(f(a.cast())) }).cast()
}

///|
/// - **Upstream**: `effect/Stream.runFold`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Stream#runFold
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Stream.ts#L19519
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
/// - **Upstream**: `effect/Stream.run`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Stream#run
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Stream.ts#L19343
pub fn[A, B, E, R] Stream::run(
  self : Stream[A, E, R],
  sink : Sink[B, A, E, R],
) -> @Effect.Effect[B, E, R] {
  ffi_stream_run_sink(@ffi.js(self), @ffi.js(sink)).cast()
}

///|
/// - **Upstream**: `effect/Stream.grouped`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Stream#grouped
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Stream.ts#L14681
pub fn[A, E, R] Stream::grouped(
  self : Stream[A, E, R],
  size : Int32,
) -> Stream[Array[A], E, R] {
  let safe_size = if size <= 0 { 1 } else { size }
  @ffi.ffi_stream_map(ffi_stream_grouped(@ffi.js(self), safe_size), fn(xs) {
    let arr : FixedArray[A] = xs.cast()
    @ffi.js(Array::from_fixed_array(arr))
  }).cast()
}

///|
/// - **Upstream**: `effect/Stream.tap`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Stream#tap
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Stream.ts#L2486
pub fn[A, E, R] Stream::tap(
  self : Stream[A, E, R],
  f : (A) -> @Effect.Effect[Unit, E, R],
) -> Stream[A, E, R] {
  ffi_stream_tap(@ffi.js(self), fn(a) { @ffi.js(f(a.cast())) }).cast()
}

///|
/// - **Upstream**: `effect/Stream.merge`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Stream#merge
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Stream.ts#L4136
pub fn[A, E, R] Stream::merge(
  self : Stream[A, E, R],
  that : Stream[A, E, R],
) -> Stream[A, E, R] {
  ffi_stream_merge(@ffi.js(self), @ffi.js(that)).cast()
}

///|
/// - **Upstream**: `effect/Stream.debounce`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Stream#debounce
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Stream.ts#L14116
pub fn[A, E, R, D : @Effect.ToDuration] Stream::debounce(
  self : Stream[A, E, R],
  duration : D,
) -> Stream[A, E, R] {
  let d = duration.to_duration()
  ffi_stream_debounce(@ffi.js(self), @ffi.js(d)).cast()
}

///|
/// Single-element stream (`Stream.succeed`).
///
/// - **Upstream**: `effect/Stream.succeed`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Stream#succeed
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Stream.ts#L765
pub fn[A, E, R] Stream::succeed(value : A) -> Stream[A, E, R] {
  ffi_stream_succeed(@ffi.js(value)).cast()
}

///|
/// Construct a stream from `values` (`Stream.make`).
///
/// - **Upstream**: `effect/Stream.make`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Stream#make
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Stream.ts#L784
pub fn[A, E, R] Stream::make(values : ArrayView[A]) -> Stream[A, E, R] {
  Stream::from_array(values)
}

///|
/// Single-element stream evaluated lazily on each run (`Stream.sync`).
///
/// - **Upstream**: `effect/Stream.sync`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Stream#sync
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Stream.ts#L805
pub fn[A, E, R] Stream::sync(f : () -> A) -> Stream[A, E, R] {
  ffi_stream_sync(fn() { @ffi.js(f()) }).cast()
}

///|
/// Construct a stream from a MoonBit `Iter[A]`.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Stream`.
pub fn[A, E, R] Stream::from_iter(iter : Iter[A]) -> Stream[A, E, R] {
  Stream::from_array(iter.collect())
}

///|
/// Inclusive integer range `[start, end]` (`Stream.range`). Empty if `start > end`.
///
/// - **Upstream**: `effect/Stream.range`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Stream#range
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Stream.ts#L1647
pub fn[E, R] Stream::range(start : Int32, end : Int32) -> Stream[Int32, E, R] {
  ffi_stream_range(start, end).cast()
}

///|
/// Infinite stream `init, next(init), next(next(init)), ...` (`Stream.iterate`).
///
/// - **Upstream**: `effect/Stream.iterate`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Stream#iterate
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Stream.ts#L1618
pub fn[A, E, R] Stream::iterate(init : A, next : (A) -> A) -> Stream[A, E, R] {
  ffi_stream_iterate(@ffi.js(init), fn(a) { @ffi.js(next(a.cast())) }).cast()
}

///|
/// Repeat `eff` indefinitely as a stream (`Stream.fromEffectRepeat`).
///
/// - **Upstream**: `effect/Stream.fromEffectRepeat`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Stream#fromEffectRepeat
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Stream.ts#L478
pub fn[A, E, R] Stream::repeat_effect(
  eff : @Effect.Effect[A, E, R],
) -> Stream[A, E, R] {
  ffi_stream_from_effect_repeat(@ffi.js(eff)).cast()
}

///|
/// Emit `()` immediately and then every `interval` (`Stream.tick`).
///
/// - **Upstream**: `effect/Stream.tick`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Stream#tick
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Stream.ts#L538
pub fn[E, R, D : @Effect.ToDuration] Stream::tick(
  interval : D,
) -> Stream[Unit, E, R] {
  let d = interval.to_duration()
  @ffi.ffi_stream_map(ffi_stream_tick(@ffi.js(d)), fn(_) { @ffi.js(()) }).cast()
}

///|
/// Skip the first `n` elements (`Stream.drop`).
///
/// - **Upstream**: `effect/Stream.drop`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Stream#drop
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Stream.ts#L11798
pub fn[A, E, R] Stream::drop(
  self : Stream[A, E, R],
  n : Int32,
) -> Stream[A, E, R] {
  ffi_stream_drop(@ffi.js(self), n).cast()
}

///|
/// Emit elements while `pred` holds, then stop (`Stream.takeWhile`).
///
/// - **Upstream**: `effect/Stream.takeWhile`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Stream#takeWhile
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Stream.ts#L11447
pub fn[A, E, R] Stream::take_while(
  self : Stream[A, E, R],
  pred : (A) -> Bool,
) -> Stream[A, E, R] {
  ffi_stream_take_while(@ffi.js(self), fn(a) { pred(a.cast()) }).cast()
}

///|
/// Drop leading elements satisfying `pred`, then emit the rest (`Stream.dropWhile`).
///
/// - **Upstream**: `effect/Stream.dropWhile`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Stream#dropWhile
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Stream.ts#L12085
pub fn[A, E, R] Stream::drop_while(
  self : Stream[A, E, R],
  pred : (A) -> Bool,
) -> Stream[A, E, R] {
  ffi_stream_drop_while(@ffi.js(self), fn(a) { pred(a.cast()) }).cast()
}

///|
/// Filter and transform elements in one pass (`Stream.filterMap`).
///
/// - **Upstream**: `effect/Stream.filterMap`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Stream#filterMap
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Stream.ts#L6471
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
///
/// - **Upstream**: `effect/Stream.scan`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Stream#scan
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Stream.ts#L13939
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
///
/// - **Upstream**: `effect/Stream.zip`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Stream#zip
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Stream.ts#L5339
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
///
/// - **Upstream**: `effect/Stream.zipWith`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Stream#zipWith
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Stream.ts#L5062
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
///
/// - **Upstream**: `effect/Stream.prepend`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Stream#prepend
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Stream.ts#L4052
pub fn[A, E, R] Stream::prepend(
  self : Stream[A, E, R],
  prefix : ArrayView[A],
) -> Stream[A, E, R] {
  let xs : FixedArray[@ffi.Js] = FixedArray::makei(prefix.length(), fn(i) {
    @ffi.js(prefix[i])
  })
  ffi_stream_prepend(@ffi.js(self), xs).cast()
}

///|
/// Insert `separator` between consecutive elements (`Stream.intersperse`).
///
/// - **Upstream**: `effect/Stream.intersperse`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Stream#intersperse
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Stream.ts#L17022
pub fn[A, E, R] Stream::intersperse(
  self : Stream[A, E, R],
  separator : A,
) -> Stream[A, E, R] {
  ffi_stream_intersperse(@ffi.js(self), @ffi.js(separator)).cast()
}

///|
/// Batch elements into arrays of up to `max_size` or within `window` (`Stream.groupedWithin`).
///
/// - **Upstream**: `effect/Stream.groupedWithin`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Stream#groupedWithin
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Stream.ts#L14777
pub fn[A, E, R, D : @Effect.ToDuration] Stream::grouped_within(
  self : Stream[A, E, R],
  max_size : Int32,
  window : D,
) -> Stream[Array[A], E, R] {
  let d = window.to_duration()
  let safe_max = if max_size <= 0 { 1 } else { max_size }
  @ffi.ffi_stream_map(
    ffi_stream_grouped_within(@ffi.js(self), safe_max, @ffi.js(d)),
    fn(xs) {
      let arr : FixedArray[A] = xs.cast()
      @ffi.js(Array::from_fixed_array(arr))
    },
  ).cast()
}

///|
/// Recover from a typed failure by switching to `handler(err)` (`Stream.catch`).
///
/// - **Upstream**: `effect/Stream.catch`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Stream#catch
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Stream.ts
pub fn[A, E, E2, R] Stream::catch_(
  self : Stream[A, E, R],
  handler : (E) -> Stream[A, E2, R],
) -> Stream[A, E2, R] {
  ffi_stream_catch(@ffi.js(self), fn(e) { @ffi.js(handler(e.cast())) }).cast()
}

///|
/// Switch to `fallback()` on any typed failure.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Stream`.
pub fn[A, E, E2, R] Stream::or_else(
  self : Stream[A, E, R],
  fallback : () -> Stream[A, E2, R],
) -> Stream[A, E2, R] {
  self.catch_(fn(_) { fallback() })
}

///|
/// Recover from any typed failure by emitting `fallback()` (`Stream.orElseSucceed`).
///
/// - **Upstream**: `effect/Stream.orElseSucceed`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Stream#orElseSucceed
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Stream.ts#L10185
pub fn[A, E, E2, R] Stream::or_else_succeed(
  self : Stream[A, E, R],
  fallback : () -> A,
) -> Stream[A, E2, R] {
  ffi_stream_or_else_succeed(@ffi.js(self), fn(_) { @ffi.js(fallback()) }).cast()
}

///|
/// Observe typed failures without recovering (`Stream.tapError`).
///
/// - **Upstream**: `effect/Stream.tapError`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Stream#tapError
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Stream.ts#L7969
pub fn[A, E, R] Stream::tap_error(
  self : Stream[A, E, R],
  f : (E) -> @Effect.Effect[Unit, E, R],
) -> Stream[A, E, R] {
  ffi_stream_tap_error(@ffi.js(self), fn(e) { @ffi.js(f(e.cast())) }).cast()
}

///|
/// Expose the underlying chunks of `self` as `Array[A]` elements (`Stream.chunks`).
///
/// - **Upstream**: `effect/Stream.chunks`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Stream#chunks
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Stream.ts#L12473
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
///
/// - **Upstream**: `effect/Stream.splitLines`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Stream#splitLines
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Stream.ts#L16995
pub fn[E, R] Stream::split_lines(
  self : Stream[String, E, R],
) -> Stream[String, E, R] {
  ffi_stream_split_lines(@ffi.js(self)).cast()
}

///|
/// Concatenate all string chunks into a single `String` (`Stream.mkString`).
///
/// - **Upstream**: `effect/Stream.mkString`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Stream#mkString
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Stream.ts#L20115
pub fn[E, R] Stream::mk_string(
  self : Stream[String, E, R],
) -> @Effect.Effect[String, E, R] {
  ffi_stream_mk_string(@ffi.js(self)).cast()
}

///|
/// Streaming UTF-8 decoder (`Stream.decodeText`), safe across multi-byte chunk boundaries.
///
/// - **Upstream**: `effect/Stream.decodeText`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Stream#decodeText
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Stream.ts#L16923
pub fn[E, R] Stream::decode_utf8(
  self : Stream[Bytes, E, R],
) -> Stream[String, E, R] {
  ffi_stream_decode_text(@ffi.js(self)).cast()
}

///|
/// Streaming UTF-8 encoder (`Stream.encodeText`).
///
/// - **Upstream**: `effect/Stream.encodeText`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Stream#encodeText
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Stream.ts#L16969
pub fn[E, R] Stream::encode_utf8(
  self : Stream[String, E, R],
) -> Stream[Bytes, E, R] {
  ffi_stream_encode_text(@ffi.js(self)).cast()
}

///|
/// Run `self` for its first element, or `None` if empty (`Stream.runHead`).
///
/// - **Upstream**: `effect/Stream.runHead`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Stream#runHead
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Stream.ts#L19721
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
///
/// - **Upstream**: `effect/Stream.runLast`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Stream#runLast
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Stream.ts#L19749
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
///
/// - **Upstream**: `effect/Stream.runCount`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Stream#runCount
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Stream.ts#L19464
pub fn[A, E, R] Stream::run_count(
  self : Stream[A, E, R],
) -> @Effect.Effect[Int32, E, R] {
  @ffi.ffi_map(ffi_stream_run_count(@ffi.js(self)), fn(n) {
    @ffi.js(ffi_to_int32(n))
  }).cast()
}

///|
/// Sum all `Int32` elements emitted by `self` (`Stream.runSum`).
///
/// - **Upstream**: `effect/Stream.runSum`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Stream#runSum
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Stream.ts#L19487
pub fn[E, R] Stream::run_sum_int(
  self : Stream[Int32, E, R],
) -> @Effect.Effect[Int32, E, R] {
  @ffi.ffi_map(ffi_stream_run_sum(@ffi.js(self)), fn(n) {
    @ffi.js(ffi_to_int32(n))
  }).cast()
}

///|
/// Pipe every element of `self` into `queue` and end `queue` on completion (`Stream.runIntoQueue`).
///
/// - **Upstream**: `effect/Stream.runIntoQueue`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Stream#runIntoQueue
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Stream.ts#L21277
pub fn[A, E, R] Stream::run_into_queue(
  self : Stream[A, E, R],
  queue : @State.Queue[A],
) -> @Effect.Effect[Unit, E, R] {
  @ffi.ffi_map(ffi_stream_run_into_queue(@ffi.js(self), @ffi.js(queue)), fn(_) {
    @ffi.js(())
  }).cast()
}

///|
/// - **Upstream**: `effect/Stream.runDrain`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Stream#runDrain
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Stream.ts#L20058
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
///
/// - **Upstream**: `effect/Stream.toPull`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Stream#toPull
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Stream.ts#L20090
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
