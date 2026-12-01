///|
async test "Supervisor::make observes fiber lifecycle with with_supervisor" {
  let mut started = 0
  let mut ended = 0
  let sup = @Effect.Supervisor::make(
    on_start=fn(_fiber, _parent) { started = started + 1 },
    on_end=fn(_fiber, _exit) { ended = ended + 1 },
  )
  let prog : @Effect.Effect[Int32, @Effect.NoError, @Effect.NoEnv] = @Effect.gen(g => {
      let f = @Effect.succeed(21).fork().bind_ok(g)
      let v = f.join().bind_ok(g)
      v * 2
    },
  )
  let res = prog.with_supervisor(sup) |> @Async.wait
  assert_eq(res, 42)
  assert_true(started >= 2)
  assert_true(ended >= 2)
  let combined = @Effect.supervisor_combine(sup, @Effect.Supervisor::noop())
  let _layer : @Effect.Layer[@Effect.NoEnv, @Effect.NoError, @Effect.NoEnv] = @Effect.supervisor_layer(
    combined,
  )
}
