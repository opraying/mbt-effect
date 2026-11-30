///|
struct TestRpcEnv {
  handlers : @Effect.Provided[@Rpc.RpcHandlers]
  scope : @Effect.Provided[@Effect.Scope]
}

///|
impl @Rpc.HasRpcHandlers for TestRpcEnv with fn rpc_handlers_cap(self) {
  self.handlers
}

///|
impl @Effect.HasScope for TestRpcEnv with fn scope_cap(self) {
  self.scope
}

///|
struct HandlersOnly {
  handlers : @Effect.Provided[@Rpc.RpcHandlers]
}

///|
struct HandlersAndSer {
  handlers : @Effect.Provided[@Rpc.RpcHandlers]
  ser : @Effect.Provided[@Rpc.RpcSerialization]
}

///|
struct TestRpcSerEnv {
  ser : @Effect.Provided[@Rpc.RpcSerialization]
  scope : @Effect.Provided[@Effect.Scope]
}

///|
impl @Rpc.HasRpcSerialization for TestRpcSerEnv with fn rpc_serialization_cap(
  self,
) {
  self.ser
}

///|
impl @Effect.HasScope for TestRpcSerEnv with fn scope_cap(self) {
  self.scope
}

///|
async test "Rpc: typed unary & streaming procedures over Schema codecs via RpcTest" {
  let get_user = @Rpc.Rpc::make(
    "GetUser",
    payload=@Schema.int(),
    success=@Schema.string(),
    error=@Schema.string(),
  )
  let count_up = @Rpc.RpcStream::make(
    "CountUp",
    payload=@Schema.int(),
    item=@Schema.int(),
    error=@Schema.string(),
  )
  let group = @Rpc.RpcGroup::empty().add(get_user).add_stream(count_up)
  let server_layer = group
    .to_layer([
      get_user.handler(fn(id) {
        if id > 0 {
          @Effect.succeed("user-\{id}")
        } else {
          @Effect.fail("invalid-id:\{id}")
        }
      }),
      count_up.handler(fn(n) {
        let items : Array[Int32] = []
        for i in 1..<=n {
          items.push(i)
        }
        @Stream.Stream::from_array(items)
      }),
    ])
    .prove(fn(handlers) { HandlersOnly::{ handlers, } })

  let session : @Effect.Effect[
    (String, String, Array[Int32]),
    Error,
    TestRpcEnv,
  ] = @Effect.gen(g => {
    let client = @Rpc.RpcClient::make_test(group).bind(g)
    let ok_res = client.call_result(get_user, 7).bind(g)
    let ok_user = match ok_res {
      Ok(u) => u
      Err(_) => "unexpected"
    }
    let err_res = client.call_result(get_user, -1).bind(g)
    let err_user = match err_res {
      Err(@Rpc.Domain(msg)) => msg
      Err(@Rpc.Transport(msg)) => msg
      Err(@Rpc.Unexpected(msg)) => "unexpected:" + msg
      Ok(u) => u
    }
    let streamed = client.call_stream(count_up, 4).run_collect().bind(g)
    (ok_user, err_user, streamed)
  })
  let runnable = session
    .scoped_some(fn(rest : HandlersOnly, scope) -> TestRpcEnv {
      { handlers: rest.handlers, scope, }
    })
    .provide_layer(server_layer)
  assert_eq(runnable |> @Async.wait, ("user-7", "invalid-id:-1", [1, 2, 3, 4]))
}

///|
priv struct RpcStore {
  tag : String
}

///|
impl @Effect.ServiceTag for RpcStore with fn service_id() {
  "test/RpcStore"
}

///|
priv struct RpcCaller {
  actor : String
}

///|
priv suberror RpcStreamDomainErr {
  StreamBoom(String)
}

///|
async test "Rpc: service-ful handler_in, ProvidedRpc, RpcMiddleware, headers, and typed stream errors" {
  let audit_mw = @Rpc.RpcMiddleware::infallible("test/RpcAudit")
  let caller_mw : @Rpc.RpcProvideMiddleware[RpcCaller, String] = @Rpc.RpcProvideMiddleware::make(
    "test/RpcCallerMw",
    error=@Schema.string(),
  )

  let echo_svc = @Rpc.Rpc::make(
      "EchoSvc",
      payload=@Schema.string(),
      success=@Schema.string(),
      error=@Schema.string(),
    )
    .provide_middleware(caller_mw)
    .middleware_infallible(audit_mw)

  let stream_err_schema : @Schema.Schema[RpcStreamDomainErr, String] = @Schema.string().transform(
    fn(s) { StreamBoom(s) },
    fn(e) {
      let StreamBoom(m) = e
      m
    },
  )
  let failing_stream = @Rpc.RpcStream::make(
    "FailStream",
    payload=@Schema.string(),
    item=@Schema.string(),
    error=stream_err_schema,
  ).middleware_infallible(audit_mw)

  let plain_fail_stream = @Rpc.RpcStream::make(
    "PlainFailStream",
    payload=@Schema.string(),
    item=@Schema.string(),
    error=@Schema.string(),
  )

  let group = @Rpc.RpcGroup::empty()
    .add_provided(echo_svc)
    .add_stream(failing_stream)
    .add_stream(plain_fail_stream)

  let seen_tags : Array[String] = []
  let audit_layer : @Effect.Layer[
    @Effect.NoEnv,
    @Effect.NoError,
    @Effect.Provided[RpcStore],
  ] = audit_mw.before(fn(ctx) {
    @Effect.service(fn(r : @Effect.Provided[RpcStore]) { r }).map(fn(store) {
      seen_tags.push(store.tag + ":" + ctx.rpc_tag)
    })
  })
  let caller_layer : @Effect.Layer[
    @Effect.NoEnv,
    @Effect.NoError,
    @Effect.Provided[RpcStore],
  ] = caller_mw.layer(fn(ctx) {
    match ctx.header("x-actor") {
      Some(a) => @Effect.succeed(RpcCaller::{ actor: a, })
      None => @Effect.fail("missing x-actor")
    }
  })

  // Zero placeholder RpcCaller in deps — only real RpcStore!
  let handlers_layer : @Effect.Layer[
    @Effect.Provided[@Rpc.RpcHandlers],
    @Effect.NoError,
    @Effect.Provided[RpcStore],
  ] = group.to_layer_in(
    [
      echo_svc.handler_in(fn(msg, caller) {
        @Effect.service(fn(r : @Effect.Provided[RpcStore]) { r }).map(fn(
          store,
        ) {
          store.tag + ":" + caller.actor + ":" + msg
        })
      }),
      failing_stream.handler_in(fn(reason) {
        @Stream.Stream::from_effect(@Effect.fail(StreamBoom(reason)))
      }),
      plain_fail_stream.handler_in(fn(reason) {
        @Stream.Stream::from_effect(@Effect.fail("plain:" + reason))
      }),
    ],
    middleware_layers=[audit_layer, caller_layer],
  )

  let deps : @Effect.Layer[
    @Effect.Provided[RpcStore],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @Effect.Layer::succeed(RpcStore::{ tag: "srv", })
  let server_layer = handlers_layer
    .provide(deps)
    .prove(fn(handlers) { HandlersOnly::{ handlers, } })

  let session : @Effect.Effect[
    (String, String, String, String),
    Error,
    TestRpcEnv,
  ] = @Effect.gen(g => {
    let client = @Rpc.RpcClient::make_test(group).bind(g)
    let ok_out = match
      client
      .call_result(echo_svc.rpc(), "hi", headers=Map([("x-actor", "bob")]))
      .bind(g) {
      Ok(v) => v
      Err(_) => "err"
    }
    let missing_out = match client.call_result(echo_svc.rpc(), "hi").bind(g) {
      Err(@Rpc.Domain(m)) => m
      _ => "unexpected"
    }
    let stream_err_exit = client
      .call_stream_typed(failing_stream, "kaboom")
      .run_collect()
      .exit()
      .bind(g)
    let stream_tag = match stream_err_exit {
      Failure(Fail(StreamBoom(m))) => "domain:" + m
      _ => "other"
    }
    // Non-suberror stream error maps to RpcDomainError (NOT RpcTransportError)
    let plain_err_exit = client
      .call_stream(plain_fail_stream, "oops")
      .run_collect()
      .exit()
      .bind(g)
    let plain_tag = match plain_err_exit {
      Failure(Fail(@Rpc.RpcDomainError(message~))) => "rpc_domain:" + message
      Failure(Fail(@Rpc.RpcTransportError(_))) => "wrong_transport"
      _ => "other"
    }
    (ok_out, missing_out, stream_tag, plain_tag)
  })
  let runnable = session
    .scoped_some(fn(rest : HandlersOnly, scope) -> TestRpcEnv {
      { handlers: rest.handlers, scope, }
    })
    .provide_layer(server_layer.widen())
  assert_eq(
    runnable |> @Async.wait,
    ("srv:bob:hi", "missing x-actor", "domain:kaboom", "rpc_domain:plain:oops"),
  )
  assert_eq(seen_tags, ["srv:EchoSvc", "srv:EchoSvc", "srv:FailStream"])
}

///|
priv struct RpcObjErrA {
  code : String
  detail : String
}

///|
priv struct RpcObjErrB {
  num : Int32
}

///|
priv enum SplitRpcErr {
  RpcEpFail(code~ : String)
  RpcMwFail(reason~ : String)
}

///|
async test "Rpc: call_result encodeUnknownSync matches Schema.object errors, rejects mismatched shapes as Unexpected, and falls through to middleware errors" {
  let err_a_schema : @Schema.Schema[RpcObjErrA, @Schema.Wire] = @Schema.object(fn(
    o,
  ) {
    let code = o.req("code", @Schema.string(), fn(e) { e.code })
    let detail = o.req("detail", @Schema.string(), fn(e) { e.detail })
    fn() { RpcObjErrA::{ code: code(), detail: detail(), } }
  })
  let err_b_schema : @Schema.Schema[RpcObjErrB, @Schema.Wire] = @Schema.object(fn(
    o,
  ) {
    let num = o.req("num", @Schema.int32(), fn(e) { e.num })
    fn() { RpcObjErrB::{ num: num(), } }
  })
  let split_ep_schema : @Schema.Schema[SplitRpcErr, @Schema.Wire] = @Schema.object(fn(
      o,
    ) {
      let kind = o.req("kind", @Schema.literal("ep"), fn(e) {
        match e {
          RpcEpFail(..) => "ep"
          RpcMwFail(..) => "mw"
        }
      })
      let code = o.req("code", @Schema.string(), fn(e) {
        match e {
          RpcEpFail(code~) => code
          RpcMwFail(..) => ""
        }
      })
      fn() {
        ignore(kind())
        RpcEpFail(code=code())
      }
    },
  )
  let split_mw_schema : @Schema.Schema[SplitRpcErr, @Schema.Wire] = @Schema.object(fn(
      o,
    ) {
      let kind = o.req("kind", @Schema.literal("mw"), fn(e) {
        match e {
          RpcMwFail(..) => "mw"
          RpcEpFail(..) => "ep"
        }
      })
      let reason = o.req("reason", @Schema.string(), fn(e) {
        match e {
          RpcMwFail(reason~) => reason
          RpcEpFail(..) => ""
        }
      })
      fn() {
        ignore(kind())
        RpcMwFail(reason=reason())
      }
    },
  )

  let split_mw : @Rpc.RpcMiddleware[SplitRpcErr] = @Rpc.RpcMiddleware::make(
    "test/SplitRpcMw",
    error=split_mw_schema,
  )

  let op_a = @Rpc.Rpc::make(
    "OpA",
    payload=@Schema.string(),
    success=@Schema.string(),
    error=err_a_schema,
  )
  let op_b_server = @Rpc.Rpc::make(
    "OpB",
    payload=@Schema.string(),
    success=@Schema.string(),
    error=err_b_schema,
  )
  let op_b_mismatch = @Rpc.Rpc::make(
    "OpB",
    payload=@Schema.string(),
    success=@Schema.string(),
    error=err_a_schema,
  )
  let op_split = @Rpc.Rpc::make(
    "OpSplit",
    payload=@Schema.string(),
    success=@Schema.string(),
    error=split_ep_schema,
  ).middleware(split_mw)

  let group = @Rpc.RpcGroup::empty().add(op_a).add(op_b_server).add(op_split)

  let mut block_mw = false
  let split_mw_layer : @Effect.Layer[
    @Effect.NoEnv,
    @Effect.NoError,
    @Effect.NoEnv,
  ] = split_mw.before(fn(_) {
    if block_mw {
      @Effect.fail(RpcMwFail(reason="rpc-mw-denied"))
    } else {
      @Effect.succeed(())
    }
  })

  let handlers_layer : @Effect.Layer[
    @Effect.Provided[@Rpc.RpcHandlers],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = group.to_layer_in(
    [
      op_a
      .handler(fn(_) {
        @Effect.fail(RpcObjErrA::{ code: "R1", detail: "bad-a", })
      })
      .lift(),
      op_b_server
      .handler(fn(_) { @Effect.fail(RpcObjErrB::{ num: 99, }) })
      .lift(),
      op_split.handler(fn(_) { @Effect.fail(RpcEpFail(code="EP1")) }).lift(),
    ],
    middleware_layers=[split_mw_layer],
  )
  let server_layer = handlers_layer.prove(fn(handlers) {
    HandlersOnly::{ handlers, }
  })

  let session : @Effect.Effect[
    (String, String, String, String),
    Error,
    TestRpcEnv,
  ] = @Effect.gen(g => {
    let client = @Rpc.RpcClient::make_test(group).bind(g)
    let a_tag = match client.call_result(op_a, "x").bind(g) {
      Err(@Rpc.Domain(e)) => e.code + ":" + e.detail
      _ => "wrong"
    }
    let b_tag = match client.call_result(op_b_mismatch, "x").bind(g) {
      Err(@Rpc.Unexpected(_)) => "unexpected-ok"
      Err(@Rpc.Domain(_)) => "mis-cast-domain"
      Err(@Rpc.Transport(_)) => "wrong-transport"
      Ok(_) => "wrong-ok"
    }
    block_mw = false
    let s_ep = match client.call_result(op_split, "x").bind(g) {
      Err(@Rpc.Domain(RpcEpFail(code~))) => "ep:" + code
      _ => "wrong-ep"
    }
    block_mw = true
    let s_mw = match client.call_result(op_split, "x").bind(g) {
      Err(@Rpc.Domain(RpcMwFail(reason~))) => "mw:" + reason
      _ => "wrong-mw"
    }
    (a_tag, b_tag, s_ep, s_mw)
  })
  let runnable = session
    .scoped_some(fn(rest : HandlersOnly, scope) -> TestRpcEnv {
      { handlers: rest.handlers, scope, }
    })
    .provide_layer(server_layer.widen())
  assert_eq(
    runnable |> @Async.wait,
    ("R1:bad-a", "unexpected-ok", "ep:EP1", "mw:rpc-mw-denied"),
  )
}

///|
async test "Rpc: RpcGroup::prefix paired with Rpc::prefix, RpcStream::prefix, ProvidedRpc::prefix, and HandlerEntry::prefix end-to-end" {
  let caller_mw : @Rpc.RpcProvideMiddleware[RpcCaller, String] = @Rpc.RpcProvideMiddleware::make(
    "test/PrefixCallerMw",
    error=@Schema.string(),
  )
  let ping = @Rpc.Rpc::make(
    "Ping",
    payload=@Schema.string(),
    success=@Schema.string(),
    error=@Schema.string(),
  )
  let nums = @Rpc.RpcStream::make(
    "Nums",
    payload=@Schema.int32(),
    item=@Schema.int32(),
    error=@Schema.string(),
  )
  let greet = @Rpc.Rpc::make(
    "Greet",
    payload=@Schema.string(),
    success=@Schema.string(),
    error=@Schema.string(),
  ).provide_middleware(caller_mw)

  let v1_group = @Rpc.RpcGroup::empty()
    .add(ping)
    .add_stream(nums)
    .add_provided(greet)
    .prefix("v1/")

  let ping_v1 = ping.prefix("v1/")
  let nums_v1 = nums.prefix("v1/")
  let greet_v1 = greet.prefix("v1/")
  assert_eq(ping_v1.tag(), "v1/Ping")
  assert_eq(greet_v1.rpc().tag(), "v1/Greet")

  let caller_layer : @Effect.Layer[
    @Effect.NoEnv,
    @Effect.NoError,
    @Effect.NoEnv,
  ] = caller_mw.layer(fn(ctx) {
    match ctx.header("x-actor") {
      Some(a) => @Effect.succeed(RpcCaller::{ actor: a, })
      None => @Effect.fail("missing-actor")
    }
  })

  let handlers_layer : @Effect.Layer[
    @Effect.Provided[@Rpc.RpcHandlers],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = v1_group.to_layer_in(
    [
      ping.handler(fn(s) { @Effect.succeed("pong:" + s) }).prefix("v1/").lift(),
      nums_v1.handler_in(fn(n) { @Stream.Stream::from_array([n, n + 1, n + 2]) }),
      greet_v1.handler_in(fn(name, caller) {
        @Effect.succeed(caller.actor + ":" + name)
      }),
    ],
    middleware_layers=[caller_layer],
  )
  let server_layer = handlers_layer.prove(fn(handlers) {
    HandlersOnly::{ handlers, }
  })

  let session : @Effect.Effect[
    (String, Array[Int32], String, String),
    Error,
    TestRpcEnv,
  ] = @Effect.gen(g => {
    let client = @Rpc.RpcClient::make_test(v1_group).bind(g)
    let ping_res = match client.call_result(ping_v1, "hi").bind(g) {
      Ok(v) => v
      Err(_) => "err"
    }
    let nums_res = client.call_stream(nums_v1, 10).run_collect().bind(g)
    let greet_ok = match
      client
      .call_result(greet_v1.rpc(), "world", headers=Map([("x-actor", "neo")]))
      .bind(g) {
      Ok(v) => v
      Err(_) => "err"
    }
    let greet_err = match client.call_result(greet_v1.rpc(), "world").bind(g) {
      Err(@Rpc.Domain(m)) => m
      _ => "unexpected"
    }
    (ping_res, nums_res, greet_ok, greet_err)
  })
  let runnable = session
    .scoped_some(fn(rest : HandlersOnly, scope) -> TestRpcEnv {
      { handlers: rest.handlers, scope, }
    })
    .provide_layer(server_layer.widen())
  assert_eq(
    runnable |> @Async.wait,
    ("pong:hi", [10, 11, 12], "neo:world", "missing-actor"),
  )
}

///|
priv struct OptErr {
  note : String?
}

///|
async test "Rpc: all-optional Schema.object error schema rejects primitive Int32 as Unexpected while matching OptErr" {
  let opt_err_schema : @Schema.Schema[OptErr, @Schema.Wire] = @Schema.object(fn(
    o,
  ) {
    let note = o.opt("note", @Schema.string(), fn(e) { e.note })
    fn() { OptErr::{ note: note(), } }
  })
  let srv_op = @Rpc.Rpc::make(
    "OptFail",
    payload=@Schema.int(),
    success=@Schema.string(),
    error=@Schema.int(),
  )
  let cli_op = @Rpc.Rpc::make(
    "OptFail",
    payload=@Schema.int(),
    success=@Schema.string(),
    error=opt_err_schema,
  )
  let opt_srv_op = @Rpc.Rpc::make(
    "OptOkFail",
    payload=@Schema.bool(),
    success=@Schema.string(),
    error=opt_err_schema,
  )
  let group = @Rpc.RpcGroup::empty().add(srv_op).add(opt_srv_op)
  let handlers_layer : @Effect.Layer[
    @Effect.Provided[@Rpc.RpcHandlers],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = group.to_layer_in([
    srv_op.handler(fn(n) { @Effect.fail(n) }).lift(),
    opt_srv_op
    .handler(fn(with_note) {
      if with_note {
        @Effect.fail(OptErr::{ note: Some("hi"), })
      } else {
        @Effect.fail(OptErr::{ note: None, })
      }
    })
    .lift(),
  ])
  let server_layer = handlers_layer.prove(fn(handlers) {
    HandlersOnly::{ handlers, }
  })
  let session : @Effect.Effect[(Bool, Bool, Bool), Error, TestRpcEnv] = @Effect.gen(g => {
      let client = @Rpc.RpcClient::make_test(group).bind(g)
      let prim_rejected = match client.call_result(cli_op, 42).bind(g) {
        Err(@Rpc.Unexpected(_)) => true
        _ => false
      }
      let none_matched = match client.call_result(opt_srv_op, false).bind(g) {
        Err(@Rpc.Domain(e)) => e.note is None
        _ => false
      }
      let some_matched = match client.call_result(opt_srv_op, true).bind(g) {
        Err(@Rpc.Domain(e)) => e.note == Some("hi")
        _ => false
      }
      (prim_rejected, none_matched, some_matched)
    },
  )
  let runnable = session
    .scoped_some(fn(rest : HandlersOnly, scope) -> TestRpcEnv {
      { handlers: rest.handlers, scope, }
    })
    .provide_layer(server_layer.widen())
  assert_eq(runnable |> @Async.wait, (true, true, true))
}

///|
test "Rpc: key, schema accessors, and RpcGroup request_tags / omit" {
  let op_a = @Rpc.Rpc::make(
    "Alpha",
    payload=@Schema.string(),
    success=@Schema.int(),
    error=@Schema.string(),
  )
  let op_b = @Rpc.Rpc::infallible(
    "Beta",
    payload=@Schema.bool(),
    success=@Schema.string(),
  )
  assert_eq(op_a.key(), "effect/rpc/Rpc/Alpha")
  assert_eq(
    op_a.payload_schema().decode_sync(op_a.payload_schema().encode_sync("in")),
    "in",
  )
  assert_eq(
    op_a.success_schema().decode_sync(op_a.success_schema().encode_sync(42)),
    42,
  )
  assert_eq(
    op_a.error_schema().decode_sync(op_a.error_schema().encode_sync("bad")),
    "bad",
  )

  let grp = @Rpc.RpcGroup::empty().add(op_a).add(op_b)
  assert_eq(grp.request_tags(), ["Alpha", "Beta"])
  let pruned = grp.omit(["Alpha"])
  assert_eq(pruned.request_tags(), ["Beta"])
}

///|
priv struct RpcHttpReqEnv {
  req : @Effect.Provided[@Http.HttpServerRequest]
  scope : @Effect.Provided[@Effect.Scope]
}

///|
impl @Http.HasHttpServerRequest for RpcHttpReqEnv with fn http_server_request_cap(
  self,
) {
  self.req
}

///|
impl @Effect.HasScope for RpcHttpReqEnv with fn scope_cap(self) {
  self.scope
}

///|
priv struct RpcHooksEnv {
  hooks : @Effect.Provided[@Rpc.ConnectionHooks]
}

///|
impl @Rpc.HasConnectionHooks for RpcHooksEnv with fn connection_hooks_cap(self) {
  self.hooks
}

///|
async test "Rpc: ServerClient, annotations, schema mutators, ConnectionHooks, RpcGroup builders, and middleware_layer_client" {
  // 1. Rpc.ServerClient
  let sc = @Rpc.server_client(42)
  assert_eq(sc.id(), 42)
  let sc2 = sc.annotate("test/role", "admin")
  assert_eq(
    @Rpc.context_annotation_string(sc2.annotations(), "test/role"),
    Some("admin"),
  )

  // 2. Rpc annotations, defect_schema, middlewares, set_payload/set_success/set_error
  let merged_ctx = @Effect.context_empty().add_unsafe("test/b", "valB")
  let base_rpc = @Rpc.Rpc::make(
    "Ping",
    payload=@Schema.int(),
    success=@Schema.string(),
    error=@Schema.string(),
  )
  let ann_rpc = base_rpc.annotate("test/a", "valA").annotate_merge(merged_ctx)
  assert_eq(
    @Rpc.context_annotation_string(ann_rpc.annotations(), "test/a"),
    Some("valA"),
  )
  assert_eq(
    @Rpc.context_annotation_string(ann_rpc.annotations(), "test/b"),
    Some("valB"),
  )
  let _defect_sc = base_rpc.defect_schema()
  let ping_mw = @Rpc.RpcMiddleware::infallible("test/PingMw")
  let mw_rpc = base_rpc.middleware_infallible(ping_mw)
  assert_eq(mw_rpc.middlewares().length(), 1)
  let mut_rpc = base_rpc
    .set_payload(@Schema.string())
    .set_success(@Schema.bool())
    .set_error(@Schema.int())
  assert_eq(mut_rpc.tag(), "Ping")

  // 3. ConnectionHooks on_connect / on_disconnect / connection_hooks_layer
  let hook_events : Array[String] = []
  let hooks = @Rpc.ConnectionHooks::make(
    on_connect=@Effect.sync(fn() { hook_events.push("connect") }),
    on_disconnect=@Effect.sync(fn() { hook_events.push("disconnect") }),
  )
  hooks.on_connect() |> @Async.wait
  hooks.on_disconnect() |> @Async.wait
  assert_eq(hook_events, ["connect", "disconnect"])

  let hooks_layer : @Effect.Layer[RpcHooksEnv, @Effect.NoError, @Effect.NoEnv] = @Rpc.connection_hooks_layer(
    on_connect=@Effect.sync(fn() { hook_events.push("layer-connect") }),
    on_disconnect=@Effect.sync(fn() { hook_events.push("layer-disconnect") }),
  ).prove(fn(h) { RpcHooksEnv::{ hooks: h, } })
  let hooks_prog : @Effect.Effect[Unit, @Effect.NoError, RpcHooksEnv] = @Effect.gen(g => {
      let ch = @Rpc.connection_hooks().bind(g)
      ch.on_connect().bind(g)
      ch.on_disconnect().bind(g)
    },
  )
  hooks_prog.provide_layer(hooks_layer) |> @Async.wait
  assert_eq(hook_events, [
    "connect", "disconnect", "layer-connect", "layer-disconnect",
  ])

  // 4. RpcGroup annotations, of, to_handlers, to_layer_handler, access_handler
  let grp = @Rpc.RpcGroup::empty().add(base_rpc)
  let grp_ann = grp
    .annotate("test/g1", "gv1")
    .annotate_merge(merged_ctx)
    .annotate_rpcs("test/r1", "rv1")
    .annotate_rpcs_merge(merged_ctx)
  assert_eq(
    @Rpc.context_annotation_string(grp_ann.annotations(), "test/g1"),
    Some("gv1"),
  )
  assert_eq(
    @Rpc.context_annotation_string(grp_ann.annotations(), "test/b"),
    Some("valB"),
  )
  let ping_entry = base_rpc.handler(fn(n) {
    @Effect.succeed("of:" + n.to_string())
  })
  ignore(grp.of([ping_entry]))
  let to_handlers_eff : @Effect.Effect[
    @Effect.Context,
    @Effect.NoError,
    @Effect.NoEnv,
  ] = grp.to_handlers([ping_entry])
  let handlers_ctx = to_handlers_eff |> @Async.wait
  assert_true(
    handlers_ctx.get_option(@Rpc.context_service_key(base_rpc.key())) is Some(_),
  )

  let layer_h : @Effect.Layer[
    @Effect.Provided[@Rpc.RpcHandlers],
    Error,
    @Effect.NoEnv,
  ] = grp.to_layer_handler(tag="Ping", fn(n_json, c, hdrs) {
    let n = match n_json {
      Number(v, ..) => v.to_int()
      _ => 0
    }
    ignore(hdrs)
    @Effect.succeed(
      Json::string("lh=" + n.to_string() + ":cid=" + c.id().to_string()),
    )
  })
  let access_prog : @Effect.Effect[
    (Json, @Rpc.ServerClient, @Http.Headers) -> @Effect.Effect[
      Json,
      Error,
      @Effect.NoEnv,
    ],
    Error,
    @Effect.Provided[@Rpc.RpcHandlers],
  ] = grp.access_handler("Ping").widen()
  let fn_h = access_prog.provide_layer(layer_h) |> @Async.wait
  let accessed_res = fn_h(
      Json::number(7.0),
      sc2,
      @Http.headers_from_record_unsafe(Map([("x-hdr", "ok")])),
    )
    |> @Async.wait
  assert_eq(accessed_res, Json::string("lh=7:cid=42"))

  // 5. RpcMiddleware.layerClient end-to-end
  let cli_mw = @Rpc.RpcMiddleware::infallible("test/CliMw")
  let cli_rpc = @Rpc.Rpc::make(
    "Echo",
    payload=@Schema.string(),
    success=@Schema.string(),
    error=@Schema.string(),
  ).middleware_infallible(cli_mw)
  let cli_grp = @Rpc.RpcGroup::empty().add(cli_rpc)
  let srv_mw_layer : @Effect.Layer[@Effect.NoEnv, Error, @Effect.NoEnv] = cli_mw.before(fn(
      _ctx,
    ) {
      @Effect.succeed(())
    },
  )
  let cli_mw_layer : @Effect.Layer[@Effect.NoEnv, Error, @Effect.NoEnv] = @Rpc.middleware_layer_client(
    cli_mw,
    fn(req, next) {
      let msg = match req.payload {
        String(s) => s
        _ => ""
      }
      next(@Rpc.RpcClientRequest::{
        tag: req.tag,
        payload: Json::string(msg + "+mw"),
        headers: Map([("x-cli", "1")]),
      })
    },
  )
  let _unused_cli_mw : @Effect.Layer[@Effect.NoEnv, Error, @Effect.NoEnv] = cli_mw.layer_client(fn(
      req,
      next,
    ) {
      next(req)
    },
  )
  ignore(_unused_cli_mw)
  let base_handlers : @Effect.Layer[
    @Effect.Provided[@Rpc.RpcHandlers],
    Error,
    @Effect.NoEnv,
  ] = cli_grp.to_layer_in(
    [cli_rpc.handler(fn(s) { @Effect.succeed("srv:" + s) }).lift()],
    middleware_layers=[srv_mw_layer],
  )
  let combined_layer = @Effect.Layer::merge2(base_handlers, cli_mw_layer, fn(
    handlers,
    _u,
  ) {
    HandlersOnly::{ handlers, }
  })
  let mw_session : @Effect.Effect[String, Error, TestRpcEnv] = @Effect.gen(g => {
    let client = @Rpc.RpcClient::make_test(cli_grp).bind(g)
    match client.call_result(cli_rpc, "hello").bind(g) {
      Ok(s) => s
      Err(_) => "err"
    }
  })
  let mw_out = mw_session
    .scoped_some(fn(rest : HandlersOnly, scope) -> TestRpcEnv {
      { handlers: rest.handlers, scope, }
    })
    .provide_layer(combined_layer)
    |> @Async.wait
  assert_eq(mw_out, "srv:hello+mw")
}

///|
async test "Rpc: RpcSchema.getStreamSchemas, RpcSerialization builtins/errors, ServerProtocol, RpcServer write/disconnect, and toHttpEffect" {
  // 1. RpcSchema.getStreamSchemas
  let st_rpc = @Rpc.RpcStream::make(
    "Count",
    payload=@Schema.int(),
    item=@Schema.string(),
    error=@Schema.int(),
  )
  assert_true(
    @Rpc.schema_get_stream_schemas(st_rpc.success_schema()) is Some(_),
  )
  assert_true(@Rpc.schema_get_stream_schemas(@Schema.string()) is None)

  // 2. RpcSerialization builtins, Parser encode/decode, MaxBufferSizeExceeded & NdjsonDecodeError
  let s_json = @Rpc.serialization_json()
  assert_eq(s_json.content_type(), "application/json")
  assert_false(s_json.includes_framing())
  let s_ndjson = @Rpc.serialization_ndjson()
  assert_eq(s_ndjson.content_type(), "application/x-ndjson")
  assert_true(s_ndjson.includes_framing())

  let p_json = s_json.make_unsafe()
  let req_json = Json::object(
    Map([
      ("_tag", Json::string("Request")),
      ("id", Json::string("1")),
      ("tag", Json::string("Ping")),
      ("payload", Json::number(5.0)),
      ("headers", Json::array([])),
    ]),
  )
  let encoded = p_json.encode_json(req_json)
  assert_true(encoded is Some(_))
  match encoded {
    Some(s) => {
      let decoded = p_json.decode(s)
      assert_eq(decoded.length(), 1)
    }
    None => fail("expected encoded string")
  }

  let tiny_ndjson = @Rpc.serialization_make_ndjson(
      options=@Rpc.StreamOptions::from_json(
        Json::object(Map([("maxBufferSize", Json::number(8.0))])),
      ),
    )
    .as_serialization()
    .make_unsafe()
  let mut max_buf_hit : Int32 = 0
  try {
    let _ = tiny_ndjson.decode("0123456789")
  } catch {
    @Rpc.MaxBufferSizeExceeded(max_buffer_size~, ..) =>
      max_buf_hit = max_buffer_size
    err => raise err
  }
  assert_eq(max_buf_hit, 8)

  let mut nd_err_hit = false
  try {
    let _ = s_ndjson.make_unsafe().decode("{invalid}\n")
  } catch {
    @Rpc.NdjsonDecodeError(..) => nd_err_hit = true
    err => raise err
  }
  assert_true(nd_err_hit)

  ignore(@Rpc.max_buffer_size_exceeded(16))
  ignore(@Rpc.ndjson_decode_error("bad json"))

  // 3. ServerProtocol, RpcServer::write / disconnect, and toHttpEffect / toHttpEffectWebsocket
  let http_ping = @Rpc.Rpc::make(
    "Ping",
    payload=@Schema.int(),
    success=@Schema.string(),
    error=@Schema.string(),
  )
  let http_grp = @Rpc.RpcGroup::empty().add(http_ping)
  let handlers_layer : @Effect.Layer[
    @Effect.Provided[@Rpc.RpcHandlers],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = http_grp.to_layer([
    http_ping.handler(fn(n) { @Effect.succeed("pong:" + n.to_string()) }),
  ])
  let ser_layer : @Effect.Layer[
    @Effect.Provided[@Rpc.RpcSerialization],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @Rpc.serialization_layer_json()
  let srv_layer = @Effect.Layer::merge2(handlers_layer, ser_layer, fn(
    handlers,
    ser,
  ) {
    HandlersAndSer::{ handlers, ser, }
  })

  let srv_msgs : Array[Json] = []
  let srv_session : @Effect.Effect[(Int32, String, Int32), Error, TestRpcSerEnv] = @Effect.gen(g => {
      let proto_res = @Rpc.server_make_protocol_with_http_effect().bind(g)
      let proto = proto_res.protocol()
      let _http_eff : @Effect.Effect[
        @Http.HttpServerResponse,
        @Effect.NoError,
        RpcHttpReqEnv,
      ] = proto_res.http_effect()
      ignore(_http_eff)
      assert_false(proto.supports_ack())
      assert_false(proto.supports_notifications())
      assert_false(proto.supports_span_propagation())
      assert_false(proto.supports_transferables())
      assert_eq(proto.client_ids().bind_ok(g).length(), 0)
      let _codec = proto.codec_for(@Schema.string())
      assert_eq(proto.disconnects().size_unsafe(), 0)
      proto
      .send(
        0,
        @Rpc.FromServerEncoded::from_json(
          Json::object(
            Map([("_tag", Json::string("Pong")), ("id", Json::string("1"))]),
          ),
        ),
      )
      .bind_ok(g)
      proto.end(0).bind_ok(g)
      let run_fiber : @Effect.Fiber[@Schema.Unknown, @Effect.NoError] = proto
        .run(fn(_cid, _msg) { @Effect.succeed(()) })
        .fork_scoped()
        .bind_ok(g)
      ignore(run_fiber)

      let srv_opts = @Rpc.RpcServerOptionsHandle::make(on_from_server=fn(msg) {
        @Effect.sync(fn() { srv_msgs.push(msg.to_json()) })
      })
      let srv = @Rpc.server_make_no_serialization(http_grp, srv_opts).bind(g)
      srv
      .write(
        client_id=7,
        message=@Rpc.FromClientEncoded::from_json(
          Json::object(
            Map([
              ("_tag", Json::string("Request")),
              ("id", Json::string("1")),
              ("tag", Json::string("Ping")),
              ("payload", Json::number(9.0)),
              ("headers", Json::array([])),
            ]),
          ),
        ),
      )
      .bind_ok(g)
      srv.disconnect(7).bind_ok(g)

      let inner_http : @Effect.Effect[
        @Http.HttpServerResponse,
        @Effect.NoError,
        RpcHttpReqEnv,
      ] = @Rpc.server_to_http_effect(http_grp).bind_ok(g)
      let _inner_ws : @Effect.Effect[
        @Http.HttpServerResponse,
        @Effect.NoError,
        RpcHttpReqEnv,
      ] = @Rpc.server_to_http_effect_websocket(http_grp).bind_ok(g)

      let http_cli_req = @Http.client_request_make_with(
        "POST",
        "http://localhost/rpc",
        @Http.UrlParams::empty(),
        None,
        @Http.headers_from_record_unsafe(
          Map([("content-type", "application/json")]),
        ),
        @Http.body_text(
          "[{\"_tag\":\"Request\",\"id\":\"1\",\"tag\":\"Ping\",\"payload\":9,\"headers\":[]}]",
          content_type="application/json",
        ),
      )
      let http_req = @Http.server_request_from_client_request(http_cli_req)
      let http_res = inner_http
        .provide_service_some(http_req, fn(env : TestRpcSerEnv, req) {
          RpcHttpReqEnv::{ req, scope: env.scope, }
        })
        .bind_ok(g)
      let status = http_res.status()
      let body_text = @Http.server_response_to_client_response(http_res)
        .text()
        .bind_map(g, fn(e) -> Error { e })
      (status, body_text, srv_msgs.length())
    },
  )
  let (http_status, http_body, msg_count) = srv_session
    .scoped_some(fn(rest : HandlersAndSer, scope) -> TestRpcSerEnv {
      ignore(rest.handlers)
      { ser: rest.ser, scope, }
    })
    .provide_layer(srv_layer.widen())
    |> @Async.wait
  assert_eq(http_status, 200)
  assert_true(http_body.contains("pong:9"))
  assert_true(msg_count >= 1)
  assert_true(srv_msgs[0].stringify().contains("pong:9"))
}

///|
struct RpcWebClientEnv {
  proto : @Effect.Provided[@Rpc.RpcClientProtocol]
  scope : @Effect.Provided[@Effect.Scope]
}

///|
impl @Rpc.HasRpcClientProtocol for RpcWebClientEnv with fn rpc_client_protocol_cap(
  self,
) {
  self.proto
}

///|
impl @Effect.HasScope for RpcWebClientEnv with fn scope_cap(self) {
  self.scope
}

///|
async test "Rpc: live NDJSON wire serialization for unary + RpcStream via to_http_router_layer & RouterLayer::to_web_client" {
  let echo = @Rpc.Rpc::make(
    "EchoWire",
    payload=@Schema.string(),
    success=@Schema.string(),
    error=@Schema.string(),
  )
  let ticks = @Rpc.RpcStream::make(
    "TicksWire",
    payload=@Schema.int(),
    item=@Schema.string(),
    error=@Schema.string(),
  )
  let group = @Rpc.RpcGroup::empty().add(echo).add_stream(ticks)
  let handlers : @Effect.Layer[
    @Effect.Provided[@Rpc.RpcHandlers],
    Error,
    @Effect.NoEnv,
  ] = group.to_layer([
    echo.handler(fn(s) {
      if s == "" {
        @Effect.fail("empty-wire")
      } else {
        @Effect.succeed("wire:" + s)
      }
    }),
    ticks.handler(fn(n) {
      let out : Array[String] = []
      for i in 1..<=n {
        out.push("tick-" + i.to_string())
      }
      @Stream.Stream::from_array(out)
    }),
  ])
  let router = group.to_http_router_layer(
    path="/rpc",
    handlers~,
    serialization=@Rpc.serialization_layer_ndjson(),
  )

  let prog : @Effect.Effect[
    (String, String, Array[String]),
    Error,
    @Effect.ScopeOnly,
  ] = @Effect.gen(g => {
    let http_client = router.to_web_client(disable_logger=true).bind(g)
    let http_layer : @Effect.Layer[
      @Effect.Provided[@Http.HttpClient],
      Error,
      @Effect.NoEnv,
    ] = @Effect.Layer::succeed(http_client)
    let proto_layer : @Effect.Layer[
      @Effect.Provided[@Rpc.RpcClientProtocol],
      Error,
      @Effect.NoEnv,
    ] = @Rpc.http_protocol_layer_async("http://localhost/rpc").provide(
      http_layer,
    )
    let inner : @Effect.Effect[
      (String, String, Array[String]),
      Error,
      RpcWebClientEnv,
    ] = @Effect.gen(cg => {
      let client = @Rpc.RpcClient::make(group).bind(cg)
      let ok_val = match client.call_result(echo, "hello").bind(cg) {
        Ok(v) => v
        Err(_) => "unexpected"
      }
      let err_val = match client.call_result(echo, "").bind(cg) {
        Err(@Rpc.Domain(m)) => m
        _ => "unexpected"
      }
      let items = client.call_stream(ticks, 3).run_collect().bind(cg)
      (ok_val, err_val, items)
    })
    inner
    .scoped_some(fn(proto, scope) -> RpcWebClientEnv { { proto, scope, } })
    .provide_layer(proto_layer)
    .relax()
    .bind(g)
  })
  let res = prog.scoped() |> @Async.wait
  assert_eq(res, ("wire:hello", "empty-wire", ["tick-1", "tick-2", "tick-3"]))
}
