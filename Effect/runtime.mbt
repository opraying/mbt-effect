///|
/// `ManagedRuntime<R, ER>` of Effect: the services of a layer, built once
/// and kept until `dispose`. Building can fail with `ER`.
#external
pub type ManagedRuntime[R, ER]

///|
/// A `ManagedRuntime` whose layer is built: running an effect on it can
/// only fail with the effect's own error.
#external
pub type Runtime[R]

///|
/// `ManagedRuntime.make(layer)`. Nothing is built yet.
///
/// - **Upstream**: `effect/ManagedRuntime.make`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ManagedRuntime#make
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ManagedRuntime.ts#L325
pub fn[R, ER] ManagedRuntime::make(
  layer : Layer[R, ER, NoEnv],
) -> ManagedRuntime[R, ER] {
  @ffi.ffi_runtime_make(@ffi.js(layer)).cast()
}

///|
/// What lets `E | ER` be the open `Error`: both can be raised.
fn[X : Error] raise_it(x : X) -> Unit raise {
  raise x
}

///|
/// Run a synchronous effect, building the layer if needed. Raises the
/// effect's failure or the layer's (`E | ER` is the open `Error`).
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Effect`.
pub fn[A, E : Error, R, ER : Error] ManagedRuntime::run_sync(
  self : ManagedRuntime[R, ER],
  effect : Effect[A, E, R],
) -> A raise {
  let _both_are_errors : ((E) -> Unit raise, (ER) -> Unit raise) = (
    raise_it, raise_it,
  )
  let exit : Exit[A, Error] = decode_exit(
    @ffi.ffi_runtime_run_sync_exit(@ffi.js(self), @ffi.js(effect)),
  )
  unwrap_exit(exit)
}

///|
/// Release everything the layer acquired. As an effect.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Effect`.
pub fn[R, ER, E, R0] ManagedRuntime::dispose_effect(
  self : ManagedRuntime[R, ER],
) -> Effect[Unit, E, R0] {
  @ffi.ffi_map(@ffi.ffi_runtime_dispose_effect(@ffi.js(self)), fn(_) {
    @ffi.js(())
  }).cast()
}

///|
/// Run a synchronous effect to its `Exit`: only `E` can be the failure.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Effect`.
pub fn[A, E, R] Runtime::run_sync_exit(
  self : Runtime[R],
  effect : Effect[A, E, R],
) -> Exit[A, E] {
  decode_exit(@ffi.ffi_runtime_run_sync_exit(@ffi.js(self), @ffi.js(effect)))
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Effect`.
pub fn[A, E : Error, R] Runtime::run_sync(
  self : Runtime[R],
  effect : Effect[A, E, R],
) -> A raise {
  unwrap_exit(self.run_sync_exit(effect))
}

///|
/// Start the effect on a new fiber of the runtime and return at once.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Effect`.
pub fn[A, E, R] Runtime::run_fork(
  self : Runtime[R],
  effect : Effect[A, E, R],
) -> Fiber[A, E] {
  @ffi.ffi_runtime_run_fork(@ffi.js(self), @ffi.js(effect)).cast()
}

///|
/// Run a synchronous effect on `self`, returning its `Exit[A, Error]` without throwing
/// (`ManagedRuntime.runSyncExit`).
///
/// - **Upstream**: `effect/ManagedRuntime.ManagedRuntime.runSyncExit`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ManagedRuntime#ManagedRuntime
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ManagedRuntime.ts#L153
pub fn[A, E : Error, R, ER : Error] ManagedRuntime::run_sync_exit(
  self : ManagedRuntime[R, ER],
  effect : Effect[A, E, R],
) -> Exit[A, Error] {
  let _both_are_errors : ((E) -> Unit raise, (ER) -> Unit raise) = (
    raise_it, raise_it,
  )
  decode_exit(@ffi.ffi_runtime_run_sync_exit(@ffi.js(self), @ffi.js(effect)))
}

///|
/// Fork an effect on `self`, building the layer lazily if needed (`ManagedRuntime.runFork`).
///
/// - **Upstream**: `effect/ManagedRuntime.ManagedRuntime.runFork`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ManagedRuntime#ManagedRuntime
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ManagedRuntime.ts#L140
pub fn[A, E : Error, R, ER : Error] ManagedRuntime::run_fork(
  self : ManagedRuntime[R, ER],
  effect : Effect[A, E, R],
) -> Fiber[A, Error] {
  let _both_are_errors : ((E) -> Unit raise, (ER) -> Unit raise) = (
    raise_it, raise_it,
  )
  @ffi.ffi_runtime_run_fork(@ffi.js(self), @ffi.js(effect)).cast()
}

///|
/// Execute an effect asynchronously on `self`, invoking `on_exit` upon completion
/// and returning a cancel/interrupt thunk (`ManagedRuntime.runCallback`).
///
/// - **Upstream**: `effect/ManagedRuntime.ManagedRuntime.runCallback`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ManagedRuntime#ManagedRuntime
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ManagedRuntime.ts#L174
pub fn[A, E : Error, R, ER : Error] ManagedRuntime::run_callback(
  self : ManagedRuntime[R, ER],
  effect : Effect[A, E, R],
  on_exit : (Exit[A, Error]) -> Unit,
) -> () -> Unit {
  let _both_are_errors : ((E) -> Unit raise, (ER) -> Unit raise) = (
    raise_it, raise_it,
  )
  ffi_core_runtime_run_callback(@ffi.js(self), @ffi.js(effect), fn(raw_exit) {
    on_exit(decode_exit(raw_exit))
  })
}

///|
/// Execute an effect asynchronously on a built `Runtime`, invoking `on_exit`
/// upon completion and returning a cancel/interrupt thunk (`ManagedRuntime.runCallback`).
///
/// - **Extension**: MoonBit built-runtime callback runner in `opraying/effect/Effect`.
pub fn[A, E, R] Runtime::run_callback(
  self : Runtime[R],
  effect : Effect[A, E, R],
  on_exit : (Exit[A, E]) -> Unit,
) -> () -> Unit {
  ffi_core_runtime_run_callback(@ffi.js(self), @ffi.js(effect), fn(raw_exit) {
    on_exit(decode_exit(raw_exit))
  })
}

///|
/// Build the layer as an effect. A build failure is the failure of this
/// effect; the result is the same runtime, typed as built. (Awaited from a
/// `moonbitlang/core/async` task by `@Async.ready`.)
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Effect`.
pub fn[R, ER, R0] ManagedRuntime::ready_effect(
  self : ManagedRuntime[R, ER],
) -> Effect[Runtime[R], ER, R0] {
  @ffi.ffi_map(@ffi.ffi_runtime_context_effect(@ffi.js(self)), fn(_) {
    @ffi.js(self)
  }).cast()
}
