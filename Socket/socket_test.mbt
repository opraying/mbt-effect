///|
suberror ForeignSocketSuberror {
  ForeignSocketBoom(String)
}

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

///|
async test "Socket: to_bytes_stream collects chunks and decodes close SocketError" {
  let collected : Array[Bytes] = []
  let prog : @Effect.Effect[
    @Socket.SocketErrorReason?,
    @Socket.SocketError,
    @Effect.NoEnv,
  ] = @Effect.gen(g => {
    let sock = @Socket.Socket::mock_duplex(["ab", "cd"], fn(_) {  }).bind(g)
    let stream_exit = sock
      .to_bytes_stream()
      .run_for_each(fn(chunk) { @Effect.sync(fn() { collected.push(chunk) }) })
      .exit()
      .bind(g)
    match stream_exit {
      Failure(Fail(SocketError(reason~, ..))) => Some(reason)
      _ => None
    }
  })
  let reason = prog |> @Async.wait
  assert_eq(collected, [b"ab", b"cd"])
  assert_eq(reason, Some(@Socket.Close(code=1000, close_reason=None)))
}

///|
async test "Socket: SocketWriter::close(code=1001, reason=\"bye\") surfaces Close error" {
  let prog : @Effect.Effect[
    @Socket.SocketErrorReason?,
    @Socket.SocketError,
    @Effect.ScopeOnly,
  ] = @Effect.gen(g => {
    let (left, _right) = @Socket.Socket::make_duplex().bind(g)
    let reader = left.reader().bind(g)
    let writer = left.writer().bind(g)
    writer.close(code=1001, reason="bye").bind(g)
    match reader.pull_bytes().exit().bind(g) {
      Failure(Fail(SocketError(reason~, ..))) => Some(reason)
      _ => None
    }
  })
  assert_eq(
    prog |> @Effect.scoped |> @Async.wait,
    Some(@Socket.Close(code=1001, close_reason=Some("bye"))),
  )
}

///|
async test "Socket: make_duplex, write_all, reader_bytes, and reader_string parity" {
  let prog : @Effect.Effect[
    (Array[Bytes], Array[String]),
    @Socket.SocketError,
    @Effect.ScopeOnly,
  ] = @Effect.gen(g => {
    let (left, right) = @Socket.Socket::make_duplex().bind(g)
    let pull_bytes = right.reader_bytes().bind(g)
    let left_writer = left.writer().bind(g)
    left_writer.write_all([b"one", b"two"]).bind(g)
    let got_bytes : Array[Bytes] = []
    while got_bytes.length() < 2 {
      let batch = pull_bytes.relax().bind(g)
      for b in batch {
        got_bytes.push(b)
      }
    }

    let pull_strings = left.reader_string().bind(g)
    let right_writer = right.writer().bind(g)
    right_writer.write_all_strings(["alpha", "beta"]).bind(g)
    let got_strings : Array[String] = []
    while got_strings.length() < 2 {
      let batch = pull_strings.relax().bind(g)
      for s in batch {
        got_strings.push(s)
      }
    }
    (got_bytes, got_strings)
  })
  assert_eq(
    prog |> @Effect.scoped |> @Async.wait,
    ([b"one", b"two"], ["alpha", "beta"]),
  )
}

///|
test "Socket: error from_raw decoders preserve own suberrors and guard against foreign suberrors" {
  let foreign_err = ForeignSocketBoom("foreign")
  let raw : @Effect.RawError = @ffi.js(foreign_err).cast()

  let sock_orig = @Socket.SocketError(
    reason=@Socket.Close(code=1001, close_reason=Some("bye")),
    message="closed",
  )
  assert_eq(@Socket.SocketError::from_raw(@ffi.js(sock_orig).cast()), sock_orig)
  assert_eq(
    @Socket.SocketError::from_raw(raw).reason(),
    @Socket.Unknown("SocketError"),
  )

  let srv_orig = @Socket.SocketServerError(
    reason=@Socket.SocketServerErrorReason::Open,
    message="bind failed",
  )
  assert_eq(
    @Socket.SocketServerError::from_raw(@ffi.js(srv_orig).cast()),
    srv_orig,
  )
  assert_eq(
    @Socket.SocketServerError::from_raw(raw).reason(),
    @Socket.SocketServerErrorReason::Unknown("SocketServerError"),
  )

  let dg_orig = @Socket.DatagramSocketError(
    reason=@Socket.DatagramSocketErrorReason::Closed,
    message="udp closed",
  )
  assert_eq(
    @Socket.DatagramSocketError::from_raw(@ffi.js(dg_orig).cast()),
    dg_orig,
  )
  assert_eq(
    @Socket.DatagramSocketError::from_raw(raw).reason(),
    @Socket.DatagramSocketErrorReason::Unknown("DatagramSocketError"),
  )
}

///|
extern "js" fn ffi_test_sock_circ_null_proto() -> @Effect.RawError =
  #| () => {
  #|   const o = Object.create(null);
  #|   o.self = o;
  #|   return o;
  #| }

///|
extern "js" fn ffi_test_mock_ws() -> @Socket.WebSocket =
  #| () => {
  #|   const listeners = new Map();
  #|   return {
  #|     _listeners: listeners,
  #|     addEventListener(type, fn) {
  #|       let set = listeners.get(type);
  #|       if (!set) listeners.set(type, set = new Set());
  #|       set.add(fn);
  #|     },
  #|     removeEventListener(type, fn) {
  #|       const set = listeners.get(type);
  #|       if (set) set.delete(fn);
  #|     },
  #|     dispatch(type, ev) {
  #|       const set = listeners.get(type);
  #|       if (set) for (const fn of [...set]) fn(ev);
  #|     },
  #|     count(type) {
  #|       const set = listeners.get(type);
  #|       return set ? set.size : 0;
  #|     }
  #|   };
  #| }

///|
extern "js" fn ffi_test_ws_count(
  ws : @Socket.WebSocket,
  type_ : String,
) -> Int32 =
  #| (ws, type) => ws.count(type) | 0

///|
extern "js" fn ffi_test_ws_dispatch(
  ws : @Socket.WebSocket,
  type_ : String,
) -> Unit =
  #| (ws, type) => { ws.dispatch(type, { data: "hello" }); }

///|
async test "Socket: make_duplex close propagation, write-after-close failure, WebSocket listener identity, and circular null-proto" {
  // 1. Peer close propagation & write-after-close failure
  let prog : @Effect.Effect[
    (Array[String], @Socket.SocketErrorReason?, @Socket.SocketErrorReason?),
    @Socket.SocketError,
    @Effect.ScopeOnly,
  ] = @Effect.gen(g => {
    let (left, right) = @Socket.Socket::make_duplex().bind(g)
    let lw = left.writer().bind(g)
    let rr = right.reader().bind(g)
    lw.write_string("before-close").bind(g)
    lw.close(code=1001, reason="bye").bind(g)
    let write_after_reason = match lw.write_string("after").exit().bind(g) {
      Failure(Fail(SocketError(reason~, ..))) => Some(reason)
      _ => None
    }
    let first = rr.pull_strings().bind(g)
    let peer_close_reason = match rr.pull_strings().exit().bind(g) {
      Failure(Fail(SocketError(reason~, ..))) => Some(reason)
      _ => None
    }
    (first, write_after_reason, peer_close_reason)
  })
  assert_eq(
    prog |> @Effect.scoped |> @Async.wait,
    (
      ["before-close"],
      Some(@Socket.Write),
      Some(@Socket.Close(code=1001, close_reason=Some("bye"))),
    ),
  )

  // 2. WebSocket add/remove_event_listener preserves identity
  let ws = ffi_test_mock_ws()
  let mut hits = 0
  let cb = fn(_ev : @Socket.WebSocketEvent) { hits += 1 }
  ws.add_event_listener("message", cb)
  assert_eq(ffi_test_ws_count(ws, "message"), 1)
  ffi_test_ws_dispatch(ws, "message")
  assert_eq(hits, 1)
  ws.remove_event_listener("message", cb)
  assert_eq(ffi_test_ws_count(ws, "message"), 0)
  ffi_test_ws_dispatch(ws, "message")
  assert_eq(hits, 1)

  // 3. Circular Object.create(null) guard on all three decoders
  let circ = ffi_test_sock_circ_null_proto()
  assert_eq(
    @Socket.SocketError::from_raw(circ).reason(),
    @Socket.Unknown("SocketError"),
  )
  assert_eq(
    @Socket.SocketServerError::from_raw(circ).reason(),
    @Socket.SocketServerErrorReason::Unknown("SocketServerError"),
  )
  assert_eq(
    @Socket.DatagramSocketError::from_raw(circ).reason(),
    @Socket.DatagramSocketErrorReason::Unknown("DatagramSocketError"),
  )
}

///|
async test "Socket: Socket::from_web_socket wraps a scoped WebSocket effect" {
  let acquire : @Effect.Effect[
    @Socket.WebSocket,
    @Socket.SocketError,
    @Effect.ScopeOnly,
  ] = @Effect.succeed(ffi_test_mock_ws())
  let eff = @Socket.Socket::from_web_socket(acquire)
  let sock = eff |> @Effect.scoped |> @Async.wait
  ignore(sock)
}

///|
test "Socket: SocketError, SocketServerError, and DatagramSocketError typed constructors" {
  assert_eq(@Socket.SocketError::read(message="eof").reason(), @Socket.Read)
  assert_eq(
    @Socket.SocketError::open(message="timed out", timeout=true).reason(),
    @Socket.OpenTimeout,
  )
  assert_eq(
    @Socket.SocketError::close(code=1000, close_reason="normal").reason(),
    @Socket.Close(code=1000, close_reason=Some("normal")),
  )
  assert_eq(
    @Socket.SocketServerError::open(message="EADDRINUSE").reason(),
    @Socket.SocketServerErrorReason::Open,
  )
  assert_eq(
    @Socket.DatagramSocketError::closed().reason(),
    @Socket.DatagramSocketErrorReason::Closed,
  )
  assert_eq(
    @Socket.DatagramSocketError::unsupported(
      capability="multicast",
      runtime="bun",
    ).reason(),
    @Socket.DatagramSocketErrorReason::Unsupported(
      capability="multicast",
      runtime="bun",
    ),
  )
}
