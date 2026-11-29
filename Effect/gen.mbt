///|
/// MoonBit compiler intrinsics for coroutines: `async fn` is compiled to
/// continuation-passing style, these two drive it without any scheduler.
async fn[T, E : Error] suspend_coroutine(
  f : ((T) -> Unit, (E) -> Unit) -> Unit,
) -> T raise E = "%async.suspend"

///|
fn run_coroutine(f : async () -> Unit noraise) -> Unit = "%async.run"

///|
fn noop_wake(_v : @ffi.Js) -> Unit {
  ()
}

///|
fn[A] unsafe_recast_wake(f : (A) -> Unit) -> (@ffi.Js) -> Unit = "%identity"

///|
/// Flattened coroutine driver state (`0` = Idle, `1` = Await, `2` = Done).
/// Reuses pre-bound `matchEffect` handlers across all `Gen::bind` steps in a
/// single `gen` execution so each step allocates zero intermediate ADTs or
/// wrapper closures beyond the compiler's coroutine frame.
priv struct Driver {
  mut state : Int32
  mut effect : @ffi.Js
  mut wake_ok : (@ffi.Js) -> Unit
  mut wake_err : (@ffi.Js) -> Unit
  mut handlers : @ffi.Js
}

///|
fn Driver::arm(
  self : Driver,
  effect : @ffi.Js,
  ok : (@ffi.Js) -> Unit,
  err : (@ffi.Js) -> Unit,
) -> Unit {
  self.state = 1
  self.effect = effect
  self.wake_ok = ok
  self.wake_err = err
}

///|
/// The handle a `gen` body uses to run effects in direct style. It ties the
/// error type `E` and the environment `R` of every bound effect to those of
/// the whole block, so effects that are polymorphic in them (`succeed`, a
/// service accessor) need no annotation.
#external
pub type Gen[E, R]

///|
fn[E, R] Gen::of(driver : Driver) -> Gen[E, R] = "%identity"

///|
fn[E, R] Gen::driver(self : Gen[E, R]) -> Driver = "%identity"

///|
/// Direct-style effect block, the MoonBit counterpart of `Effect.gen`.
///
/// `body` is an ordinary `async fn`: `g.bind(effect)` suspends it, the
/// Effect runtime runs `effect` **on the same fiber** (services, spans,
/// interruption and fiber-locals all apply), then resumes the body with the
/// result. A typed failure of the bound effect is re-raised in the body as a
/// MoonBit error, so `try` / `catch` and `raise` work as usual; whatever the
/// body raises becomes the failure of the block.
///
/// Like a JavaScript generator, a body whose fiber is interrupted (or dies)
/// is simply never resumed: use `ensuring` / `on_interrupt` for cleanup,
/// not `defer`. Only `g.bind` may suspend the body; awaiting a
/// `moonbitlang/core/async` operation here is a defect (use `from_async`).
///
/// - **Upstream**: `effect/Effect.gen`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#gen
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L2258
pub fn[A, E : Error, R] gen(
  body : async (Gen[E, R]) -> A raise E,
) -> Effect[A, E, R] {
  @ffi.ffi_suspend(fn() {
    let empty = @ffi.js(())
    let driver : Driver = {
      state: 0,
      effect: empty,
      wake_ok: noop_wake,
      wake_err: noop_wake,
      handlers: @ffi.ffi_undefined(),
    }
    run_coroutine(async fn() noraise {
      driver.effect = @ffi.ffi_succeed(@ffi.js(body(Gen::of(driver)))) catch {
        e => @ffi.ffi_fail(@ffi.js(e))
      }
      driver.state = 2
    })
    driver.next()
  }).cast()
}

///|
fn Driver::next(self : Driver) -> @ffi.Js {
  if self.state == 2 {
    let eff = self.effect
    self.effect = @ffi.js(())
    self.handlers = @ffi.ffi_undefined()
    eff
  } else if self.state == 1 {
    let eff = self.effect
    self.state = 0
    self.effect = @ffi.js(())
    if @ffi.ffi_is_undefined(self.handlers) {
      self.handlers = @ffi.ffi_match_handlers(
        fn(e) {
          let safe_e = if @ffi.ffi_is_mbt_error(e) {
            e
          } else {
            @ffi.js(decode_upstream_error_val(e))
          }
          let k = self.wake_err
          self.wake_ok = noop_wake
          self.wake_err = noop_wake
          k(safe_e)
          self.next()
        },
        fn(a) {
          let k = self.wake_ok
          self.wake_ok = noop_wake
          self.wake_err = noop_wake
          k(a)
          self.next()
        },
      )
    }
    @ffi.ffi_match_effect(eff, self.handlers)
  } else {
    @ffi.ffi_die(
      @ffi.ffi_new_error(
        "opraying/effect: a gen body suspended outside Gen::bind (moonbitlang/core/async operations need @Async.from_async)",
      ),
    )
  }
}

///|
/// Run `effect` and return its value; a typed failure is raised.
///
/// - **Upstream**: `effect/Effect.bind`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#bind
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L2142
#alias("_[_]")
pub async fn[A, E : Error, R] Gen::bind(
  self : Gen[E, R],
  effect : Effect[A, E, R],
) -> A raise E {
  suspend_coroutine(fn(ok : (A) -> Unit, err : (E) -> Unit) {
    self
    .driver()
    .arm(@ffi.js(effect), unsafe_recast_wake(ok), unsafe_recast_wake(err))
  })
}

///|
/// `bind` with the error adapted on the spot:
/// `g.bind_map(repo.find(id), fn(e) { Repo(e) })`.
///
/// - **Extension**: MoonBit direct-style capability / binding helper (`do` / `gen` / `bind`).
pub async fn[A, E : Error, E2, R] Gen::bind_map(
  self : Gen[E, R],
  effect : Effect[A, E2, R],
  f : (E2) -> E,
) -> A raise E {
  suspend_coroutine(fn(ok : (A) -> Unit, err : (E) -> Unit) {
    self
    .driver()
    .arm(
      @ffi.js(effect.map_error(f)),
      unsafe_recast_wake(ok),
      unsafe_recast_wake(err),
    )
  })
}

///|
/// `bind` for an effect that cannot fail (`Effect[A, NoError, R]`): it
/// never raises, whatever the error type of the block.
///
/// - **Extension**: MoonBit direct-style capability / binding helper (`do` / `gen` / `bind`).
pub async fn[A, E, R] Gen::bind_ok(
  self : Gen[E, R],
  effect : Effect[A, NoError, R],
) -> A noraise {
  suspend_coroutine(fn(ok : (A) -> Unit, err : (NoError) -> Unit) {
    self
    .driver()
    .arm(@ffi.js(effect), unsafe_recast_wake(ok), unsafe_recast_wake(err))
  }) catch {
    // NoError has no accessible constructor: no value can arrive here.
    _ => panic()
  }
}

///|
/// `bind` for an effect whose error type `E2` differs from the block's:
/// handle it on the spot (`try g.bind_other(e) catch { ... }`) or let it
/// widen a block whose error type is `Error`.
///
/// - **Extension**: MoonBit direct-style capability / binding helper (`do` / `gen` / `bind`).
pub async fn[A, E, E2 : Error, R] Gen::bind_other(
  self : Gen[E, R],
  effect : Effect[A, E2, R],
) -> A raise E2 {
  suspend_coroutine(fn(ok : (A) -> Unit, err : (E2) -> Unit) {
    self
    .driver()
    .arm(@ffi.js(effect), unsafe_recast_wake(ok), unsafe_recast_wake(err))
  })
}

///|
/// Bind any `Effect[A, E2, R]` (`E2 : Error`) inside a `Gen[Error, R]` block
/// without writing `bind_map(e, fn(err) -> Error { err })`.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Effect`.
pub async fn[A, E2 : Error, R] Gen::widen(
  self : Gen[Error, R],
  effect : Effect[A, E2, R],
) -> A raise Error {
  suspend_coroutine(fn(ok : (A) -> Unit, err : (Error) -> Unit) {
    self
    .driver()
    .arm(
      @ffi.js(effect.widen()),
      unsafe_recast_wake(ok),
      unsafe_recast_wake(err),
    )
  })
}

///|
/// Run a synchronous `raise E2` computation inside `gen`, mapping its error to `E`.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Effect`.
pub fn[A, E : Error, E2 : Error, R] Gen::try_sync(
  self : Gen[E, R],
  f : () -> A raise E2,
  map_err : (E2) -> E,
) -> A raise E {
  ignore(self)
  f() catch {
    e => raise map_err(e)
  }
}

///|
/// Run a synchronous `raise E2` computation inside a `Gen[Error, R]` block,
/// widening `E2` to `Error` automatically.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Effect`.
pub fn[A, E2 : Error, R] Gen::try_widen(
  self : Gen[Error, R],
  f : () -> A raise E2,
) -> A raise Error {
  ignore(self)
  f()
}

///|
/// Unwrap a `Result[A, E]` inside `gen`, raising `E` on `Err`.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Effect`.
pub fn[A, E : Error, R] Gen::unwrap_result(
  self : Gen[E, R],
  res : Result[A, E],
) -> A raise E {
  ignore(self)
  match res {
    Ok(a) => a
    Err(e) => raise e
  }
}

///|
/// Unwrap an `A?` inside `gen`, raising `on_none()` on `None`.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Effect`.
pub fn[A, E : Error, R] Gen::unwrap_option(
  self : Gen[E, R],
  opt : A?,
  on_none : () -> E,
) -> A raise E {
  ignore(self)
  match opt {
    Some(a) => a
    None => raise on_none()
  }
}

///|
/// Postfix counterpart of `g.bind(self)`:
/// `client.execute(q, x).timeout("5 seconds").bind(g)`.
///
/// - **Upstream**: `effect/Effect.bind`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#bind
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L2142
pub async fn[A, E : Error, R] Effect::bind(
  self : Effect[A, E, R],
  g : Gen[E, R],
) -> A raise E {
  suspend_coroutine(fn(ok : (A) -> Unit, err : (E) -> Unit) {
    g
    .driver()
    .arm(@ffi.js(self), unsafe_recast_wake(ok), unsafe_recast_wake(err))
  })
}

///|
/// Postfix counterpart of `g.bind_other(self)` for heterogeneous local `catch`
/// (`eff.bind_other(g) catch { MyErr(..) => ... }`) or open `Error` blocks.
///
/// - **Extension**: MoonBit direct-style capability / binding helper (`do` / `gen` / `bind`).
pub async fn[A, E, E2 : Error, R] Effect::bind_other(
  self : Effect[A, E2, R],
  g : Gen[E, R],
) -> A raise E2 {
  suspend_coroutine(fn(ok : (A) -> Unit, err : (E2) -> Unit) {
    g
    .driver()
    .arm(@ffi.js(self), unsafe_recast_wake(ok), unsafe_recast_wake(err))
  })
}

///|
/// Postfix counterpart of `g.bind_ok(self)` for infallible `NoError` effects (`noraise`).
///
/// - **Extension**: MoonBit direct-style capability / binding helper (`do` / `gen` / `bind`).
pub async fn[A, E, R] Effect::bind_ok(
  self : Effect[A, NoError, R],
  g : Gen[E, R],
) -> A noraise {
  suspend_coroutine(fn(ok : (A) -> Unit, err : (NoError) -> Unit) {
    g
    .driver()
    .arm(@ffi.js(self), unsafe_recast_wake(ok), unsafe_recast_wake(err))
  }) catch {
    _ => panic()
  }
}

///|
/// Postfix counterpart of `g.bind_map(self, f)`, adapting error `E2 -> E` on the spot.
///
/// - **Extension**: MoonBit direct-style capability / binding helper (`do` / `gen` / `bind`).
pub async fn[A, E : Error, E2, R] Effect::bind_map(
  self : Effect[A, E2, R],
  g : Gen[E, R],
  f : (E2) -> E,
) -> A raise E {
  suspend_coroutine(fn(ok : (A) -> Unit, err : (E) -> Unit) {
    g
    .driver()
    .arm(
      @ffi.js(self.map_error(f)),
      unsafe_recast_wake(ok),
      unsafe_recast_wake(err),
    )
  })
}

///|
/// Optional subscript/yield alias (`self[g]` / `self.yield_(g)`).
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Effect`.
#alias("_[_]")
pub async fn[A, E : Error, R] Effect::yield_(
  self : Effect[A, E, R],
  g : Gen[E, R],
) -> A raise E {
  suspend_coroutine(fn(ok : (A) -> Unit, err : (E) -> Unit) {
    g
    .driver()
    .arm(@ffi.js(self), unsafe_recast_wake(ok), unsafe_recast_wake(err))
  })
}

///|
/// Free-function pipeline helper (`eff |> @Effect.yield_in(g)`).
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Effect`.
pub async fn[A, E : Error, R] yield_in(
  effect : Effect[A, E, R],
  g : Gen[E, R],
) -> A raise E {
  suspend_coroutine(fn(ok : (A) -> Unit, err : (E) -> Unit) {
    g
    .driver()
    .arm(@ffi.js(effect), unsafe_recast_wake(ok), unsafe_recast_wake(err))
  })
}
