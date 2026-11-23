///|
/// `Sink<A, In, L, E, R>` of Effect (`L` omitted on the MoonBit side): consumes
/// elements of type `In` from a `Stream` and produces a summary of type `A`.
#external
pub type Sink[A, In, E, R]

///|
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
pub fn[In, E, R] Sink::collect_all() -> Sink[Array[In], In, E, R] {
  @ffi.ffi_sink_map(ffi_sink_collect(), fn(xs) {
    let arr : FixedArray[In] = xs.cast()
    @ffi.js(Array::from_fixed_array(arr))
  }).cast()
}

///|
pub fn[In, E, R] Sink::drain() -> Sink[Unit, In, E, R] {
  ffi_sink_reduce(fn() { @ffi.js(()) }, fn(u, _) { u }).cast()
}

///|
pub fn[In, E, R] Sink::count() -> Sink[Int32, In, E, R] {
  ffi_sink_reduce(fn() { @ffi.js(0) }, fn(n, _) {
    let c : Int32 = n.cast()
    @ffi.js(c + 1)
  }).cast()
}

///|
pub fn[E, R] Sink::sum_int() -> Sink[Int32, Int32, E, R] {
  ffi_sink_reduce(fn() { @ffi.js(0) }, fn(acc, x) {
    let a : Int32 = acc.cast()
    let b : Int32 = x.cast()
    @ffi.js(a + b)
  }).cast()
}

///|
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
pub fn[In, E, R] Sink::take(n : Int32) -> Sink[Array[In], In, E, R] {
  @ffi.ffi_sink_map(ffi_sink_take(n), fn(xs) {
    let arr : FixedArray[In] = xs.cast()
    @ffi.js(Array::from_fixed_array(arr))
  }).cast()
}

///|
pub fn[Z, In, E, R] Sink::fold(
  init : Z,
  f : (Z, In) -> Z,
) -> Sink[Z, In, E, R] {
  ffi_sink_reduce(fn() { @ffi.js(init) }, fn(z, x) {
    @ffi.js(f(z.cast(), x.cast()))
  }).cast()
}

///|
pub fn[In, E, R] Sink::for_each(
  f : (In) -> @Effect.Effect[Unit, E, R],
) -> Sink[Unit, In, E, R] {
  @ffi.ffi_sink_map(
    ffi_sink_for_each(fn(x) { @ffi.js(f(x.cast())) }),
    fn(_) { @ffi.js(()) },
  ).cast()
}

///|
pub fn[A, B, In, E, R] Sink::map(
  self : Sink[A, In, E, R],
  f : (A) -> B,
) -> Sink[B, In, E, R] {
  @ffi.ffi_sink_map(@ffi.js(self), fn(a) { @ffi.js(f(a.cast())) }).cast()
}

///|
pub fn[A, In, E, E2, R] Sink::map_error(
  self : Sink[A, In, E, R],
  f : (E) -> E2,
) -> Sink[A, In, E2, R] {
  @ffi.ffi_sink_map_error(@ffi.js(self), fn(e) { @ffi.js(f(e.cast())) }).cast()
}
