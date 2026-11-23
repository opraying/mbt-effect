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
