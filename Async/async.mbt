///|
/// Await an effect from a `moonbitlang/core/async` task (`async fn main`, an
/// `async test`, a task group): `effect |> @Async.wait`.
///
/// The effect runs on a new root fiber. Cancelling the task interrupts the
/// fiber; a typed failure is raised as itself, defects and interruption
/// raise `FiberFailure`.
///
/// - **Upstream**: `effect/Effect.runPromiseExit`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#runPromiseExit
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L19601
pub async fn[A, E : Error] wait(
  effect : @Effect.Effect[A, E, @Effect.NoEnv],
) -> A {
  let exit = @js_async.run_promise(fn(signal) {
    ffi_run_promise_exit(@ffi.js(effect), ffi_signal_options(signal))
  })
  let exit : @Effect.Exit[A, E] = @Effect.unsafe_exit_from_js(exit)
  exit.or_raise()
}

///|
/// Turn a `moonbitlang/core/async` computation into an effect. Interrupting the
/// fiber cancels the task (its `defer` blocks run). The task may raise any
/// error, so the failure type is the open `Error`.
///
/// - **Upstream**: `effect/Effect.promise`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#promise
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L1442
pub fn[A, R] from_async(f : async () -> A) -> @Effect.Effect[A, Error, R] {
  @Effect.unsafe_from_js(
    ffi_callback(fn(wake, signal) {
      let promise : @js_async.Promise[Result[A, Error]] = @js_async.Promise::from_async(
        async fn() {
          Ok(f()) catch {
            e => if @async.is_being_cancelled() { raise e } else { Err(e) }
          }
        },
        abort_signal=signal,
      )
      @ffi.ffi_then(
        @ffi.js(promise),
        fn(r) {
          let r : Result[A, Error] = r.cast()
          match r {
            Ok(a) => wake(@ffi.ffi_succeed(@ffi.js(a)))
            Err(e) => {
              let raw_e = @ffi.js(e)
              let mbt_err : Error = if @ffi.ffi_is_mbt_error(raw_e) {
                e
              } else {
                @Effect.upstream_error_from_js(raw_e)
              }
              wake(@ffi.ffi_fail(@ffi.js(mbt_err)))
            }
          }
        },
        // If cancelled, the fiber is already interrupted; otherwise forward
        // unexpected JS rejection defects so the fiber never hangs.
        fn(err) { if !ffi_signal_aborted(signal) { wake(@ffi.ffi_die(err)) } },
      )
    }),
  )
}

///|
/// Bridge a `moonbitlang/core/async` computation into an `Effect[A, E, R]` with a typed domain error `E`.
///
/// - **Extension**: MoonBit typed async bridge in `opraying/effect/Async`.
pub fn[A, E, R] from_async_map(
  f : async () -> A,
  map_error : (Error) -> E,
) -> @Effect.Effect[A, E, R] {
  from_async(f).map_error(map_error)
}

///|
/// Build the layer of a `ManagedRuntime` now. A build failure is raised
/// here, once; the result is the same runtime, typed as built.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Async`.
pub async fn[R, ER : Error] ready(
  managed : @Effect.ManagedRuntime[R, ER],
) -> @Effect.Runtime[R] {
  let build : @Effect.Effect[@Effect.Runtime[R], ER, @Effect.NoEnv] = managed.ready_effect()
  wait(build)
}

///|
/// Await an effect on a built runtime: `effect |> @Async.wait_on(runtime)`.
/// Cancelling the task interrupts the fiber.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Async`.
pub async fn[A, E : Error, R] wait_on(
  effect : @Effect.Effect[A, E, R],
  runtime : @Effect.Runtime[R],
) -> A {
  let exit = @js_async.run_promise(fn(signal) {
    ffi_runtime_run_promise_exit(
      @ffi.js(runtime),
      @ffi.js(effect),
      ffi_signal_options(signal),
    )
  })
  let exit : @Effect.Exit[A, E] = @Effect.unsafe_exit_from_js(exit)
  exit.or_raise()
}

///|
/// Release everything the layer of a `ManagedRuntime` acquired.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Async`.
pub async fn[R, ER] dispose(managed : @Effect.ManagedRuntime[R, ER]) -> Unit {
  let done : @Effect.Effect[Unit, @Effect.NoError, @Effect.NoEnv] = managed.dispose_effect()
  wait(done)
}
