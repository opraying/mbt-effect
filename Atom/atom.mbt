///|
/// An atom: a reactive value of type `A` that accepts writes of type `W`.
/// A read-only atom is an `Atom[A, ReadOnly]`; a piece of state is an
/// `Atom[A, A]`; an action is an `Atom[AsyncResult[B, E], Arg]`.
///
/// Atoms are descriptions: the values live in a `Registry`. Define each
/// atom once (a top-level `let`, or a field of a struct made at startup).
#external
pub type Atom[A, W]

///|
/// The write type of an atom that cannot be written: it has no values.
#external
pub type ReadOnly

///|
/// What the `read` function of an atom gets: reading another atom through
/// it makes this atom depend on that one.
#external
pub type Get

///|
/// What the `write` function of a writable atom gets.
#external
pub type Setter

///|
/// A piece of state.
///
/// - **Upstream**: `effect/reactivity/Atom.make`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/reactivity/Atom#make
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/reactivity/Atom.ts#L452
pub fn[A] state(initial : A) -> Atom[A, A] {
  let initial = @ffi.js(initial)
  ffi_writable(fn(_) { initial }, ffi_ctx_set_self).cast()
}

///|
/// A value computed from other atoms; recomputed when one of them changes.
///
/// - **Upstream**: `effect/reactivity/Atom.readable`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/reactivity/Atom#readable
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/reactivity/Atom.ts#L404
pub fn[A] derived(read : (Get) -> A) -> Atom[A, ReadOnly] {
  ffi_readable(fn(get) { @ffi.js(read(get.cast())) }).cast()
}

///|
/// A computed value that also accepts writes (a lens over other atoms).
///
/// - **Upstream**: `effect/reactivity/Atom.writable`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/reactivity/Atom#writable
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/reactivity/Atom.ts#L423
pub fn[A, W] writable(
  read : (Get) -> A,
  write : (Setter, W) -> Unit,
) -> Atom[A, W] {
  ffi_writable(fn(get) { @ffi.js(read(get.cast())) }, fn(ctx, value) {
    write(ctx.cast(), value.cast())
  }).cast()
}

///|
/// An atom whose value is the result of an effect that needs no services.
/// The effect runs when the atom is first read and again when an atom it
/// read changes; the previous run is interrupted.
///
/// - **Upstream**: `effect/reactivity/Atom.make`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/reactivity/Atom#make
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/reactivity/Atom.ts#L452
pub fn[A, E] effect(
  make : (Get) -> @Effect.Effect[A, E, @Effect.NoEnv],
) -> Atom[AsyncResult[A, E], ReadOnly] {
  ffi_make(fn(get) { @ffi.js(make(get.cast())) }).cast()
}

///|
/// Keep the value while nothing observes the atom. Without it a registry
/// drops the value of an atom that is neither mounted nor subscribed to.
///
/// - **Upstream**: `effect/reactivity/Atom.keepAlive`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/reactivity/Atom#keepAlive
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/reactivity/Atom.ts#L1750
pub fn[A, W] Atom::keep_alive(self : Atom[A, W]) -> Atom[A, W] {
  ffi_keep_alive(@ffi.js(self)).cast()
}

///|
/// A name for debugging.
///
/// - **Upstream**: `effect/reactivity/Atom.withLabel`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/reactivity/Atom#withLabel
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/reactivity/Atom.ts#L1926
pub fn[A, W] Atom::with_label(self : Atom[A, W], name : String) -> Atom[A, W] {
  ffi_with_label(@ffi.js(self), name).cast()
}

///|
/// Forget that an atom can be written.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Atom`.
pub fn[A, W] Atom::read_only(self : Atom[A, W]) -> Atom[A, ReadOnly] = "%identity"

///|
/// Map a reactive atom into a derived read-only atom (`Atom.map`).
///
/// - **Upstream**: `effect/reactivity/Atom.map`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/reactivity/Atom#map
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/reactivity/Atom.ts#L2199
pub fn[A, B, W] Atom::map(self : Atom[A, W], f : (A) -> B) -> Atom[B, ReadOnly] {
  ffi_atom_map(@ffi.js(self), fn(a) { @ffi.js(f(a.cast())) }).cast()
}

///|
/// Publish changes only after `self` has stopped changing for `duration` (`Atom.debounce`).
///
/// - **Upstream**: `effect/reactivity/Atom.debounce`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/reactivity/Atom#debounce
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/reactivity/Atom.ts#L2296
pub fn[A, W, D : @Effect.ToDuration] Atom::debounce(
  self : Atom[A, W],
  duration : D,
) -> Atom[A, ReadOnly] {
  let d = duration.to_duration()
  ffi_atom_debounce(@ffi.js(self), @ffi.js(d)).cast()
}

///|
/// Memoized atom factory keyed by MoonBit structural `Eq + Hash` (`Atom.family`),
/// so equal MoonBit keys (including structs, enums and tuples) return the same atom.
///
/// - **Upstream**: `effect/reactivity/Atom.family`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/reactivity/Atom#family
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/reactivity/Atom.ts#L1611
pub fn[K : Eq + Hash, A, W] family(
  make : (K) -> Atom[A, W],
) -> (K) -> Atom[A, W] {
  let cache : Map[K, Atom[A, W]] = Map([])
  fn(key) {
    match cache.get(key) {
      Some(atom) => atom
      None => {
        let atom = make(key)
        cache[key] = atom
        atom
      }
    }
  }
}

// ---- AtomRef: lightweight local reactive cells without a Registry -----------

///|
/// Mutable reactive reference (`effect/reactivity/AtomRef`).
#external
pub type AtomRef[A]

///|
/// Read-only mapped reactive reference (`AtomRef.ReadonlyRef<A>`).
#external
pub type ReadonlyAtomRef[A]

///|
/// - **Upstream**: `effect/reactivity/AtomRef.make`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/reactivity/AtomRef#make
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/reactivity/AtomRef.ts#L99
pub fn[A] AtomRef::make(value : A) -> AtomRef[A] {
  ffi_atom_ref_make(@ffi.js(value)).cast()
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Atom`.
pub fn[A] AtomRef::get(self : AtomRef[A]) -> A {
  ffi_atom_ref_get(@ffi.js(self)).cast()
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Atom`.
pub fn[A] AtomRef::set(self : AtomRef[A], value : A) -> Unit {
  ffi_atom_ref_set(@ffi.js(self), @ffi.js(value))
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Atom`.
pub fn[A] AtomRef::update(self : AtomRef[A], f : (A) -> A) -> Unit {
  ffi_atom_ref_update(@ffi.js(self), fn(a) { @ffi.js(f(a.cast())) })
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Atom`.
pub fn[A, B] AtomRef::map(
  self : AtomRef[A],
  f : (A) -> B,
) -> ReadonlyAtomRef[B] {
  ffi_atom_ref_map(@ffi.js(self), fn(a) { @ffi.js(f(a.cast())) }).cast()
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Atom`.
pub fn[A] AtomRef::subscribe(self : AtomRef[A], f : (A) -> Unit) -> () -> Unit {
  ffi_atom_ref_subscribe(@ffi.js(self), fn(a) { f(a.cast()) })
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Atom`.
pub fn[A] ReadonlyAtomRef::get(self : ReadonlyAtomRef[A]) -> A {
  ffi_atom_ref_get(@ffi.js(self)).cast()
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Atom`.
pub fn[A] ReadonlyAtomRef::subscribe(
  self : ReadonlyAtomRef[A],
  f : (A) -> Unit,
) -> () -> Unit {
  ffi_atom_ref_subscribe(@ffi.js(self), fn(a) { f(a.cast()) })
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Atom`.
pub fn[A, W] Get::get(self : Get, atom : Atom[A, W]) -> A {
  ffi_ctx_get(@ffi.js(self), @ffi.js(atom)).cast()
}

///|
/// The value of an effect atom, as an effect: waits while it is initial,
/// fails as it failed.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Atom`.
pub fn[A, E, W, R] Get::result(
  self : Get,
  atom : Atom[AsyncResult[A, E], W],
) -> @Effect.Effect[A, E, R] {
  @Effect.unsafe_from_js(ffi_ctx_result(@ffi.js(self), @ffi.js(atom)))
}

///|
/// The registry this read happens in.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Atom`.
pub fn Get::registry(self : Get) -> Registry {
  ffi_ctx_registry(@ffi.js(self)).cast()
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Atom`.
pub fn[A, W] Setter::get(self : Setter, atom : Atom[A, W]) -> A {
  ffi_ctx_get(@ffi.js(self), @ffi.js(atom)).cast()
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Atom`.
pub fn[A, W] Setter::set(self : Setter, atom : Atom[A, W], value : W) -> Unit {
  ffi_ctx_set(@ffi.js(self), @ffi.js(atom), @ffi.js(value))
}

// ---- results of effect atoms ------------------------------------------------

///|
/// `AsyncResult<A, E>`: the state of an effect atom.
#external
pub type AsyncResult[A, E]

///|
/// An `AsyncResult` to match on.
pub(all) enum ResultView[A, E] {
  /// Not run yet, or the first run is not done.
  Initial
  Success(A)
  /// `previous` is the last successful value, if there was one.
  Failure(@Effect.Cause[E], previous~ : A?)
}

///|
/// - **Upstream**: `effect/Exit.failCause`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Exit#failCause
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Exit.ts#L254
pub fn[A, E] AsyncResult::view(self : AsyncResult[A, E]) -> ResultView[A, E] {
  let result = @ffi.js(self)
  match ffi_result_tag(result) {
    "Success" => Success(ffi_result_value(result).cast())
    "Failure" => {
      let exit : @Effect.Exit[A, E] = @Effect.unsafe_exit_from_js(
        ffi_exit_fail_cause(ffi_result_cause(result)),
      )
      let previous : A? = if ffi_is_undefined(ffi_result_previous(result)) {
        None
      } else {
        Some(ffi_result_value(ffi_result_previous(result)).cast())
      }
      match exit {
        Failure(cause) => Failure(cause, previous~)
        Success(_) => Initial
      }
    }
    _ => Initial
  }
}

///|
/// A run is in progress (also true for a Success being refreshed).
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Atom`.
pub fn[A, E] AsyncResult::is_waiting(self : AsyncResult[A, E]) -> Bool {
  ffi_result_waiting(@ffi.js(self))
}

///|
/// The successful value, or the last one before a failure.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Atom`.
pub fn[A, E] AsyncResult::value(self : AsyncResult[A, E]) -> A? {
  match self.view() {
    Success(a) => Some(a)
    Failure(_, previous~) => previous
    Initial => None
  }
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Atom`.
pub fn[A, E] AsyncResult::is_initial(self : AsyncResult[A, E]) -> Bool {
  self.view() is Initial
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Atom`.
pub fn[A, E] AsyncResult::is_success(self : AsyncResult[A, E]) -> Bool {
  self.view() is Success(_)
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Atom`.
pub fn[A, E] AsyncResult::is_failure(self : AsyncResult[A, E]) -> Bool {
  self.view() is Failure(_, previous=_)
}

///|
/// The current success value, ignoring stale `previous` values after failure.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Atom`.
pub fn[A, E] AsyncResult::to_option(self : AsyncResult[A, E]) -> A? {
  match self.view() {
    Success(a) => Some(a)
    _ => None
  }
}

///|
/// The failure cause if in `Failure` state.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Atom`.
pub fn[A, E] AsyncResult::cause_option(
  self : AsyncResult[A, E],
) -> @Effect.Cause[E]? {
  match self.view() {
    Failure(cause, previous=_) => Some(cause)
    _ => None
  }
}

///|
/// The typed error if in `Failure(Fail(e))` state.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Atom`.
pub fn[A, E] AsyncResult::error_option(self : AsyncResult[A, E]) -> E? {
  match self.view() {
    Failure(Fail(e), previous=_) => Some(e)
    _ => None
  }
}

///|
/// Unwrap the value or compute a fallback from `on_none()`.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Atom`.
pub fn[A, E] AsyncResult::get_or_else(
  self : AsyncResult[A, E],
  on_none : () -> A,
) -> A {
  match self.value() {
    Some(a) => a
    None => on_none()
  }
}

///|
/// Match all three states (`Initial`, `Success`, `Failure`) into `B`.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Atom`.
pub fn[A, E, B] AsyncResult::match_(
  self : AsyncResult[A, E],
  on_initial~ : () -> B,
  on_failure~ : (@Effect.Cause[E], A?) -> B,
  on_success~ : (A) -> B,
) -> B {
  match self.view() {
    Initial => on_initial()
    Success(a) => on_success(a)
    Failure(cause, previous~) => on_failure(cause, previous)
  }
}

// ---- runtime: atoms whose effects need services --------------------------------

///|
/// `Atom.runtime(layer)`: the layer is built once per registry, when the
/// first atom made from this runtime is read.
#external
pub type AtomRuntime[R, E]

///|
/// - **Upstream**: `effect/reactivity/Atom.runtime`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/reactivity/Atom#runtime
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/reactivity/Atom.ts#L970
pub fn[R, E] runtime(
  layer : @Effect.Layer[R, E, @Effect.NoEnv],
) -> AtomRuntime[R, E] {
  ffi_runtime(@ffi.js(layer)).cast()
}

///|
/// An effect atom that runs in the services of the runtime. A failure to
/// build the layer shows as the failure of the atom, so both share `E`.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Atom`.
pub fn[A, E, R] AtomRuntime::atom(
  self : AtomRuntime[R, E],
  make : (Get) -> @Effect.Effect[A, E, R],
) -> Atom[AsyncResult[A, E], ReadOnly] {
  ffi_runtime_atom(@ffi.js(self), fn(get) { @ffi.js(make(get.cast())) }).cast()
}

///|
/// An action: writing an argument runs the effect; the value of the atom
/// is the state of the last run.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Atom`.
pub fn[Arg, A, E, R] AtomRuntime::action(
  self : AtomRuntime[R, E],
  run : (Arg, Get) -> @Effect.Effect[A, E, R],
) -> Atom[AsyncResult[A, E], Arg] {
  ffi_runtime_fn(@ffi.js(self), fn(arg, get) {
    @ffi.js(run(arg.cast(), get.cast()))
  }).cast()
}
