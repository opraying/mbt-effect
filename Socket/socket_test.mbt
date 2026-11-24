///|
async test "Socket duplex reader & writer exchange frames cleanly" {
  let sent : Array[String] = []
  let prog : @Effect.Effect[
    (Array[String], Bool),
    @Socket.SocketError,
    @Effect.ScopeOnly,
  ] = @Effect.gen(g => {
    let sock = @Socket.Socket::mock_duplex(["hello", "world"], fn(msg) {
      sent.push(msg)
    }).bind(g)
    let reader = sock.reader().bind(g)
    let writer = sock.writer().bind(g)
    writer.write_string("ping").bind(g)
    writer.write_bytes(b"pong").bind(g)
    let received : Array[String] = []
    while received.length() < 2 {
      let batch = reader.pull_strings().bind(g)
      for f in batch {
        received.push(f)
      }
    }
    // Next pull after ReadableStream closes fails with SocketCloseError -> SocketError(Close)
    let closed = match reader.pull_strings().exit().bind(g) {
      Failure(Fail(SocketError(reason=Close(code~, ..), ..))) => code == 1000
      _ => false
    }
    (received, closed)
  })
  assert_eq(prog |> @Effect.scoped |> @Async.wait, (["hello", "world"], true))
  assert_eq(sent, ["ping", "pong"])
}
