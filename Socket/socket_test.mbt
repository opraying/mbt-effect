///|
async test "Socket duplex reader & writer exchange frames cleanly" {
  let sent : Array[String] = []
  let prog : @Effect.Effect[(Array[String], Bool), @Socket.SocketError, @Effect.ScopeOnly] = @Effect.gen(g => {
      let sock = g.bind(@Socket.Socket::mock_duplex(["hello", "world"], fn(msg) {
        sent.push(msg)
      }))
      let reader = g.bind(sock.reader())
      let writer = g.bind(sock.writer())
      g.bind(writer.write_string("ping"))
      g.bind(writer.write_bytes(b"pong"))
      let received : Array[String] = []
      while received.length() < 2 {
        let batch = g.bind(reader.pull_strings())
        for f in batch {
          received.push(f)
        }
      }
      // Next pull after ReadableStream closes fails with SocketCloseError -> SocketError
      let closed = g.bind(reader.pull_strings().exit()) is Failure(_)
      (received, closed)
    },
  )
  assert_eq(
    prog |> @Effect.scoped |> @Async.wait,
    (["hello", "world"], true),
  )
  assert_eq(sent, ["ping", "pong"])
}
