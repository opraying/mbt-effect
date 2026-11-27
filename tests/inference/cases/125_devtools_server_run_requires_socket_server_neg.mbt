// expect: error 4018 HasSocketServer
// Running a DevTools server via @DevTools.server_run_with requires @Socket.HasSocketServer in R.

///|
fn missing_socket_server() -> @Effect.Effect[Unit, Error, @Effect.NoEnv] {
  @DevTools.server_run_with(fn(_client) {
    let eff : @Effect.Effect[Unit, @Effect.NoError, @Effect.NoEnv] = @Effect.succeed(
      (),
    )
    eff
  })
}
