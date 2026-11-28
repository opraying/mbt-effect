///|
/// `Sink<A, In, L, E, R>` of Effect (`L` omitted on the MoonBit side): consumes
/// elements of type `In` from a `Stream` and produces a summary of type `A`.
#external
pub type Sink[A, In, E, R]

///|
/// - **Upstream**: `effect/Sink.collect`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Sink#collect
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Sink.ts#L1960
pub fn[V, A, In, E, R] unsafe_sink_from_js(value : V) -> Sink[A, In, E, R] = "%identity"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_collect() -> @ffi.Js = "collect"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_head() -> @ffi.Js = "head"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_last() -> @ffi.Js = "last"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_take(n : Int32) -> @ffi.Js = "take"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_reduce(
  init : () -> @ffi.Js,
  f : (@ffi.Js, @ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "reduce"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_for_each(f : (@ffi.Js) -> @ffi.Js) -> @ffi.Js = "forEach"

///|
/// - **Upstream**: `effect/Sink.collect`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Sink#collect
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Sink.ts#L1960
pub fn[In, E, R] Sink::collect_all() -> Sink[Array[In], In, E, R] {
  @ffi.ffi_sink_map(ffi_sink_collect(), fn(xs) {
    let arr : FixedArray[In] = xs.cast()
    @ffi.js(Array::from_fixed_array(arr))
  }).cast()
}

///|
/// - **Upstream**: `effect/Sink.drain`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Sink#drain
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Sink.ts#L755
pub fn[In, E, R] Sink::drain() -> Sink[Unit, In, E, R] {
  ffi_sink_reduce(fn() { @ffi.js(()) }, fn(u, _) { u }).cast()
}

///|
/// - **Upstream**: `effect/Sink.count`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Sink#count
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Sink.ts#L1945
pub fn[In, E, R] Sink::count() -> Sink[Int32, In, E, R] {
  ffi_sink_reduce(fn() { @ffi.js(0) }, fn(n, _) {
    let c : Int32 = n.cast()
    @ffi.js(c + 1)
  }).cast()
}

///|
/// - **Upstream**: `effect/Sink.sum`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Sink#sum
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Sink.ts#L1927
pub fn[E, R] Sink::sum_int() -> Sink[Int32, Int32, E, R] {
  ffi_sink_reduce(fn() { @ffi.js(0) }, fn(acc, x) {
    let a : Int32 = acc.cast()
    let b : Int32 = x.cast()
    @ffi.js(a + b)
  }).cast()
}

///|
/// - **Upstream**: `effect/Sink.head`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Sink#head
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Sink.ts#L1788
pub fn[In, E, R] Sink::head() -> Sink[In?, In, E, R] {
  @ffi.ffi_sink_map(ffi_sink_head(), fn(o) {
    let out : In? = if @ffi.ffi_option_is_some(o) {
      Some(@ffi.ffi_option_value(o).cast())
    } else {
      None
    }
    @ffi.js(out)
  }).cast()
}

///|
/// - **Upstream**: `effect/Sink.last`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Sink#last
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Sink.ts#L1816
pub fn[In, E, R] Sink::last() -> Sink[In?, In, E, R] {
  @ffi.ffi_sink_map(ffi_sink_last(), fn(o) {
    let out : In? = if @ffi.ffi_option_is_some(o) {
      Some(@ffi.ffi_option_value(o).cast())
    } else {
      None
    }
    @ffi.js(out)
  }).cast()
}

///|
/// - **Upstream**: `effect/Sink.take`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Sink#take
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Sink.ts#L1439
pub fn[In, E, R] Sink::take(n : Int32) -> Sink[Array[In], In, E, R] {
  @ffi.ffi_sink_map(ffi_sink_take(n), fn(xs) {
    let arr : FixedArray[In] = xs.cast()
    @ffi.js(Array::from_fixed_array(arr))
  }).cast()
}

///|
/// - **Upstream**: `effect/Sink.fold`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Sink#fold
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Sink.ts#L785
pub fn[Z, In, E, R] Sink::fold(init : Z, f : (Z, In) -> Z) -> Sink[Z, In, E, R] {
  ffi_sink_reduce(fn() { @ffi.js(init) }, fn(z, x) {
    @ffi.js(f(z.cast(), x.cast()))
  }).cast()
}

///|
/// - **Upstream**: `effect/Sink.forEach`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Sink#forEach
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Sink.ts#L2270
pub fn[In, E, R] Sink::for_each(
  f : (In) -> @Effect.Effect[Unit, E, R],
) -> Sink[Unit, In, E, R] {
  @ffi.ffi_sink_map(ffi_sink_for_each(fn(x) { @ffi.js(f(x.cast())) }), fn(_) {
    @ffi.js(())
  }).cast()
}

///|
/// - **Upstream**: `effect/Sink.map`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Sink#map
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Sink.ts#L945
pub fn[A, B, In, E, R] Sink::map(
  self : Sink[A, In, E, R],
  f : (A) -> B,
) -> Sink[B, In, E, R] {
  @ffi.ffi_sink_map(@ffi.js(self), fn(a) { @ffi.js(f(a.cast())) }).cast()
}

///|
/// - **Upstream**: `effect/Sink.mapError`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Sink#mapError
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Sink.ts#L1374
pub fn[A, In, E, E2, R] Sink::map_error(
  self : Sink[A, In, E, R],
  f : (E) -> E2,
) -> Sink[A, In, E2, R] {
  @ffi.ffi_sink_map_error(@ffi.js(self), fn(e) { @ffi.js(f(e.cast())) }).cast()
}

///|
/// Sink that immediately completes with `value` without consuming input (`Sink.succeed`).
///
/// - **Upstream**: `effect/Sink.succeed`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Sink#succeed
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Sink.ts#L580
pub fn[A, In, E, R] Sink::succeed(value : A) -> Sink[A, In, E, R] {
  ffi_sink_succeed(@ffi.js(value)).cast()
}

///|
/// Sink that immediately fails with `err` (`Sink.fail`).
///
/// - **Upstream**: `effect/Sink.fail`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Sink#fail
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Sink.ts#L622
pub fn[A, In, E, R] Sink::fail(err : E) -> Sink[A, In, E, R] {
  ffi_sink_fail(@ffi.js(err)).cast()
}

///|
/// Effectful fold over stream elements while `cont(state)` holds (`Sink.reduceWhileEffect`).
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Stream`.
pub fn[Z, In, E, R] Sink::fold_effect(
  init : Z,
  cont~ : (Z) -> Bool = fn(_) { true },
  step : (Z, In) -> @Effect.Effect[Z, E, R],
) -> Sink[Z, In, E, R] {
  ffi_sink_reduce_while_effect(
    fn() { @ffi.js(init) },
    fn(z) { cont(z.cast()) },
    fn(z, x) { @ffi.js(step(z.cast(), x.cast())) },
  ).cast()
}

///|
/// True as soon as any element satisfies `pred` (`Sink.some`).
///
/// - **Upstream**: `effect/Sink.some`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Sink#some
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Sink.ts#L917
pub fn[In, E, R] Sink::some(pred : (In) -> Bool) -> Sink[Bool, In, E, R] {
  ffi_sink_some(fn(x) { pred(x.cast()) }).cast()
}

///|
/// True if every element satisfies `pred` (`Sink.every`).
///
/// - **Upstream**: `effect/Sink.every`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Sink#every
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Sink.ts#L896
pub fn[In, E, R] Sink::every(pred : (In) -> Bool) -> Sink[Bool, In, E, R] {
  ffi_sink_every(fn(x) { pred(x.cast()) }).cast()
}

///|
/// First element satisfying `pred`, or `None` (`Sink.find`).
///
/// - **Upstream**: `effect/Sink.find`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Sink#find
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Sink.ts#L1839
pub fn[In, E, R] Sink::find(pred : (In) -> Bool) -> Sink[In?, In, E, R] {
  @ffi.ffi_sink_map(ffi_sink_find(fn(x) { pred(x.cast()) }), fn(o) {
    let out : In? = if @ffi.ffi_option_is_some(o) {
      Some(@ffi.ffi_option_value(o).cast())
    } else {
      None
    }
    @ffi.js(out)
  }).cast()
}

///|
/// Concatenate consumed `String` chunks into a single `String`.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Stream`.
pub fn[E, R] Sink::mk_string() -> Sink[String, String, E, R] {
  let reduced : Sink[StringBuilder, String, E, R] = ffi_sink_reduce(
    fn() { @ffi.js(StringBuilder()) },
    fn(acc, s) {
      let sb : StringBuilder = acc.cast()
      sb.write_string(s.cast())
      @ffi.js(sb)
    },
  ).cast()
  reduced.map(fn(sb) { sb.to_string() })
}

///|
/// Consume leading elements while `predicate` holds and return them in an `Array` (`Sink.takeWhile`).
///
/// - **Upstream**: `effect/Sink.takeWhile`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Sink#takeWhile
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Sink.ts#L1981
pub fn[In, E, R] Sink::take_while(
  predicate : (In) -> Bool,
) -> Sink[Array[In], In, E, R] {
  @ffi.ffi_sink_map(
    ffi_curated_sink_take_while(fn(x) { predicate(x.cast()) }),
    fn(arr) {
      let fixed : FixedArray[In] = arr.cast()
      @ffi.js(Array::from_fixed_array(fixed))
    },
  ).cast()
}

///|
/// A `Sink` that awaits indefinitely without completing (`Sink.never`).
///
/// - **Upstream**: `effect/Sink.never`
pub fn[Out, In, E, R] Sink::never() -> Sink[Out, In, E, R] {
  unsafe_sink_from_js(ffi_curated_sink_const("never"))
}

///|
/// Measure the total execution `Duration` taken to drain the upstream `Stream` (`Sink.timed`).
///
/// - **Upstream**: `effect/Sink.timed`
pub fn[In, E, R] Sink::timed() -> Sink[@Effect.Duration, In, E, R] {
  unsafe_sink_from_js(ffi_curated_sink_const("timed"))
}

///|
/// Drive `self` directly with an upstream chunk `Pull` and `Scope`, producing its terminal `End`
/// (`Sink.Sink.transform`).
///
/// - **Upstream**: `effect/Sink.Sink.transform`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Sink#Sink
pub fn[A, In, E, R] Sink::transform(
  self : Sink[A, In, E, R],
  upstream : Pull,
  scope : @Effect.Scope,
) -> @Effect.Effect[End, E, R] {
  @Effect.unsafe_from_js(
    ffi_sink_transform(@ffi.js(self), upstream, @ffi.js(scope)),
  )
}
