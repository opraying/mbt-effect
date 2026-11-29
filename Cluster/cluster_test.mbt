///|
struct ShardingScopeEnv {
  sharding : @Effect.Provided[@Cluster.Sharding]
  scope : @Effect.Provided[@Effect.Scope]
}

///|
impl @Cluster.HasSharding for ShardingScopeEnv with fn sharding_cap(self) {
  self.sharding
}

///|
impl @Effect.HasScope for ShardingScopeEnv with fn scope_cap(self) {
  self.scope
}

///|
struct ShardingOnly {
  sharding : @Effect.Provided[@Cluster.Sharding]
}

///|
async test "stateful virtual actor Entity isolates state per entity_id" {
  let add_rpc = @Rpc.Rpc::infallible(
    "Add",
    payload=@Schema.int(),
    success=@Schema.string(),
  )
  let group = @Rpc.RpcGroup::empty().add(add_rpc)
  let counter = @Cluster.Entity::from_rpc_group("Counter", group)
  let entity_layer : @Effect.Layer[@Effect.NoEnv, Error, ShardingScopeEnv] = counter.stateful_layer(fn() {
      @Effect.sync(fn() {
        let mut total : Int32 = 0
        [
          @Cluster.entity_handler(add_rpc, fn(entity_id, delta) {
            @Effect.sync(fn() {
              total += delta
              "\{entity_id}:\{total}"
            })
          }),
        ]
      })
    },
  )
  let prog : @Effect.Effect[(String, String, String), Error, ShardingScopeEnv] = @Effect.gen(g => {
      let client_for = counter.make_test_client(entity_layer).bind(g)
      let c_a = client_for("actor-a").bind(g)
      let c_b = client_for("actor-b").bind(g)
      let a1 = c_a.call_infallible(add_rpc, 10).bind(g)
      let a2 = c_a.call_infallible(add_rpc, 5).bind(g)
      let b1 = c_b.call_infallible(add_rpc, 100).bind(g)
      (a1, a2, b1)
    },
  )
  let scoped_prog : @Effect.Effect[
    (String, String, String),
    Error,
    ShardingOnly,
  ] = prog.scoped_some(fn(env, scope) {
    ShardingScopeEnv::{ sharding: env.sharding, scope, }
  })
  let runner : @Effect.Layer[ShardingOnly, Error, @Effect.NoEnv] = @Cluster.test_runner_layer_async().prove(fn(
      sharding,
    ) {
      ShardingOnly::{ sharding, }
    },
  )
  assert_eq(
    scoped_prog.provide_layer(runner) |> @Async.wait,
    ("actor-a:10", "actor-a:15", "actor-b:100"),
  )
}

///|
priv struct ActorTagSvc {
  region : String
}

///|
impl @Effect.ServiceTag for ActorTagSvc with fn service_id() {
  "test/ClusterActorTagSvc"
}

///|
priv struct ActorFullEnv {
  sharding : @Effect.Provided[@Cluster.Sharding]
  scope : @Effect.Provided[@Effect.Scope]
  tag : @Effect.Provided[ActorTagSvc]
}

///|
impl @Cluster.HasSharding for ActorFullEnv with fn sharding_cap(self) {
  self.sharding
}

///|
impl @Effect.HasScope for ActorFullEnv with fn scope_cap(self) {
  self.scope
}

///|
priv struct ShardingAndTag {
  sharding : @Effect.Provided[@Cluster.Sharding]
  tag : @Effect.Provided[ActorTagSvc]
}

///|
async test "Cluster: service-ful stateful_layer_in and typed call_result domain error" {
  let ping_rpc = @Rpc.Rpc::make(
    "Ping",
    payload=@Schema.int32(),
    success=@Schema.string(),
    error=@Schema.string(),
  )
  let group = @Rpc.RpcGroup::empty().add(ping_rpc)
  let actor = @Cluster.Entity::from_rpc_group("Worker", group)
  let entity_layer : @Effect.Layer[@Effect.NoEnv, Error, ActorFullEnv] = actor.stateful_layer_in(fn() {
      // Mutable state allocated OUTSIDE the returned Effect must still be
      // isolated per entity_id (proving stateful_layer_in defers init!).
      let counter : Array[Int32] = [0]
      @Effect.service(fn(r : ActorFullEnv) { r.tag }).map(fn(svc) {
        [
          @Cluster.entity_handler_in(ping_rpc, fn(entity_id, n) {
            if n < 0 {
              @Effect.fail("neg:\{entity_id}")
            } else {
              @Effect.service(fn(r : ActorFullEnv) { r.tag }).map(fn(t) {
                counter[0] = counter[0] + 1
                "\{t.region}:\{svc.region}:\{entity_id}:\{n}#\{counter[0]}"
              })
            }
          }),
        ]
      })
    },
  )
  let prog : @Effect.Effect[
    (String, String, String, String),
    Error,
    ActorFullEnv,
  ] = @Effect.gen(g => {
    let client_for = actor.make_test_client(entity_layer).bind(g)
    let c1 = client_for("w-1").bind(g)
    let c2 = client_for("w-2").bind(g)
    let a1 = match c1.call_result(ping_rpc, 5).bind(g) {
      Ok(s) => s
      Err(_) => "err"
    }
    let a2 = match c1.call_result(ping_rpc, 6).bind(g) {
      Ok(s) => s
      Err(_) => "err"
    }
    let b1 = match c2.call_result(ping_rpc, 7).bind(g) {
      Ok(s) => s
      Err(_) => "err"
    }
    let err_v = match c1.call_result(ping_rpc, -1).bind(g) {
      Err(@Rpc.Domain(m)) => m
      _ => "unexpected"
    }
    (a1, a2, b1, err_v)
  })
  let scoped_prog : @Effect.Effect[
    (String, String, String, String),
    Error,
    ShardingAndTag,
  ] = prog.scoped_some(fn(env, scope) {
    ActorFullEnv::{ sharding: env.sharding, scope, tag: env.tag, }
  })
  let full_layer : @Effect.Layer[ShardingAndTag, Error, @Effect.NoEnv] = @Effect.Layer::merge2(
    @Cluster.test_runner_layer_async(),
    @Effect.Layer::succeed(ActorTagSvc::{ region: "jp", }),
    fn(sharding, tag) { ShardingAndTag::{ sharding, tag, } },
  )
  assert_eq(
    scoped_prog.provide_layer(full_layer) |> @Async.wait,
    ("jp:jp:w-1:5#1", "jp:jp:w-1:6#2", "jp:jp:w-2:7#1", "neg:w-1"),
  )
}

///|
priv struct ClusterObjErrA {
  code : String
  detail : String
}

///|
priv struct ClusterObjErrB {
  num : Int32
}

///|
priv enum SplitClusterErr {
  ClusterEpFail(code~ : String)
  ClusterMwFail(reason~ : String)
}

///|
async test "Cluster: call_result encodeUnknownSync matches Schema.object errors, rejects mismatched shapes as Unexpected, and falls through to middleware errors" {
  let err_a_schema : @Schema.Schema[ClusterObjErrA, @Schema.Wire] = @Schema.object(fn(
      o,
    ) {
      let code = o.req("code", @Schema.string(), fn(e) { e.code })
      let detail = o.req("detail", @Schema.string(), fn(e) { e.detail })
      fn() { ClusterObjErrA::{ code: code(), detail: detail(), } }
    },
  )
  let err_b_schema : @Schema.Schema[ClusterObjErrB, @Schema.Wire] = @Schema.object(fn(
      o,
    ) {
      let num = o.req("num", @Schema.int32(), fn(e) { e.num })
      fn() { ClusterObjErrB::{ num: num(), } }
    },
  )
  let split_ep_schema : @Schema.Schema[SplitClusterErr, @Schema.Wire] = @Schema.object(fn(
      o,
    ) {
      let kind = o.req("kind", @Schema.literal("ep"), fn(e) {
        match e {
          ClusterEpFail(..) => "ep"
          ClusterMwFail(..) => "mw"
        }
      })
      let code = o.req("code", @Schema.string(), fn(e) {
        match e {
          ClusterEpFail(code~) => code
          ClusterMwFail(..) => ""
        }
      })
      fn() {
        ignore(kind())
        ClusterEpFail(code=code())
      }
    },
  )
  let split_mw_schema : @Schema.Schema[SplitClusterErr, @Schema.Wire] = @Schema.object(fn(
      o,
    ) {
      let kind = o.req("kind", @Schema.literal("mw"), fn(e) {
        match e {
          ClusterMwFail(..) => "mw"
          ClusterEpFail(..) => "ep"
        }
      })
      let reason = o.req("reason", @Schema.string(), fn(e) {
        match e {
          ClusterMwFail(reason~) => reason
          ClusterEpFail(..) => ""
        }
      })
      fn() {
        ignore(kind())
        ClusterMwFail(reason=reason())
      }
    },
  )

  let split_mw : @Rpc.RpcMiddleware[SplitClusterErr] = @Rpc.RpcMiddleware::make(
    "test/ClusterSplitMw",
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
  let actor = @Cluster.Entity::from_rpc_group("ErrActor", group)

  let mut block_mw = false
  let entity_layer : @Effect.Layer[@Effect.NoEnv, Error, ShardingScopeEnv] = actor.stateful_layer(fn() {
      @Effect.succeed([
        @Cluster.entity_handler(op_a, fn(eid, _req) {
          @Effect.fail(ClusterObjErrA::{ code: "C1", detail: eid, })
        }),
        @Cluster.entity_handler(op_b_server, fn(_eid, _req) {
          @Effect.fail(ClusterObjErrB::{ num: 55, })
        }),
        @Cluster.entity_handler(op_split, fn(_eid, _req) {
          @Effect.fail(ClusterEpFail(code="CEP1"))
        }),
      ])
    },
  )
  let split_mw_layer : @Effect.Layer[@Effect.NoEnv, Error, @Effect.NoEnv] = split_mw.before(fn(
      _,
    ) {
      if block_mw {
        @Effect.fail(ClusterMwFail(reason="cluster-mw-denied"))
      } else {
        @Effect.succeed(())
      }
    },
  )

  let prog : @Effect.Effect[
    (String, String, String, String),
    Error,
    ShardingScopeEnv,
  ] = @Effect.gen(g => {
    let client_for = actor.make_test_client(entity_layer).bind(g)
    let c = client_for("e-1").bind(g)
    let a_tag = match c.call_result(op_a, "x").bind(g) {
      Err(@Rpc.Domain(e)) => e.code + ":" + e.detail
      _ => "wrong"
    }
    let b_tag = match c.call_result(op_b_mismatch, "x").bind(g) {
      Err(@Rpc.Unexpected(_)) => "unexpected-ok"
      Err(@Rpc.Domain(_)) => "mis-cast-domain"
      Err(@Rpc.Transport(_)) => "wrong-transport"
      Ok(_) => "wrong-ok"
    }
    block_mw = false
    let s_ep = match c.call_result(op_split, "x").bind(g) {
      Err(@Rpc.Domain(ClusterEpFail(code~))) => "ep:" + code
      _ => "wrong-ep"
    }
    block_mw = true
    let s_mw = match c.call_result(op_split, "x").bind(g) {
      Err(@Rpc.Domain(ClusterMwFail(reason~))) => "mw:" + reason
      _ => "wrong-mw"
    }
    (a_tag, b_tag, s_ep, s_mw)
  })
  let scoped_prog : @Effect.Effect[
    (String, String, String, String),
    Error,
    ShardingOnly,
  ] = prog.scoped_some(fn(env, scope) {
    ShardingScopeEnv::{ sharding: env.sharding, scope, }
  })
  let runner : @Effect.Layer[ShardingOnly, Error, @Effect.NoEnv] = @Effect.Layer::merge2(
    @Cluster.test_runner_layer_async().prove(fn(sharding) {
      ShardingOnly::{ sharding, }
    }),
    split_mw_layer,
    fn(s, _mw) { s },
  )
  assert_eq(
    scoped_prog.provide_layer(runner) |> @Async.wait,
    ("C1:e-1", "unexpected-ok", "ep:CEP1", "mw:cluster-mw-denied"),
  )
}

///|
async test "Cluster: Entity & Sharding inspection and shard helpers" {
  let ping_op = @Rpc.Rpc::infallible(
    "Ping",
    payload=@Schema.string(),
    success=@Schema.string(),
  )
  let group = @Rpc.RpcGroup::empty().add(ping_op)
  let actor = @Cluster.Entity::from_rpc_group("ProbeActor", group)
  assert_eq(actor.entity_type(), "ProbeActor")
  assert_eq(actor.protocol().request_tags(), ["Ping"])
  let shard_group = actor.get_shard_group("probe-1")
  assert_true(shard_group.length() > 0)

  let runner : @Effect.Layer[
    @Effect.Provided[@Cluster.Sharding],
    Error,
    @Effect.NoEnv,
  ] = @Cluster.test_runner_layer_async()
  let prog : @Effect.Effect[
    (Bool, Bool, Int32),
    Error,
    @Effect.Provided[@Cluster.Sharding],
  ] = @Effect.gen(g => {
    let sharding = @Cluster.sharding().bind(g)
    sharding.poll_storage().bind(g)
    let sid_a = actor.get_shard_id("probe-1").bind(g)
    let sid_b = sharding.get_shard_id("probe-1", shard_group)
    let missing_shard = sharding.get_shard_id("probe-1", "__missing__")
    let has_missing = sharding.has_shard_id(missing_shard)
    let _has_b : Bool = sharding.has_shard_id(sid_b)
    let active = sharding.active_entity_count().bind(g)
    let _flake = sharding.get_snowflake().bind(g)
    (
      sid_a.group() == sid_b.group() && sid_a.id() == sid_b.id(),
      has_missing,
      active,
    )
  })
  let (same_sid, has_missing, active) = prog.provide_layer(runner)
    |> @Async.wait
  assert_true(same_sid)
  assert_false(has_missing)
  assert_true(active >= 0)
}

///|
async test "cluster parity errors, metrics, schemas, deliver_at, and snowflake" {
  assert_eq(@Cluster.deliver_at_symbol(), "~effect/cluster/DeliverAt")
  assert_eq(@Cluster.snowflake_const_epoch_millis(), 1735689600000.0)

  let eid = @Cluster.entity_id_schema().decode_unknown_sync("user-1")
  let etype = @Cluster.entity_type_schema().decode_unknown_sync("User")
  let mid = @Cluster.machine_id_schema().decode_unknown_sync(7)
  assert_eq(eid, "user-1")
  assert_eq(etype, "User")
  assert_eq(mid, 7)

  let sf_str = @Cluster.snowflake_from_string()
  let sf = sf_str.decode_unknown_sync("123456789")
  let sf_big_eff : @Effect.Effect[
    @Schema.Unknown,
    @Schema.SchemaError,
    @Effect.NoEnv,
  ] = @Cluster.snowflake_from_big_int().encode(sf)
  let _sf_big = sf_big_eff |> @Async.wait
  let sf_back = sf_str.encode_json_sync(sf)
  assert_eq(sf_back, "\"123456789\"")

  let sid = @Cluster.ShardId::make("default", 3)
  let ea = @Cluster.EntityAddress::make(
    @Cluster.EntityAddressOptionsHandle::make(
      shard_id=sid,
      entity_type="Order",
      entity_id="o-1",
    ),
  )
  let ra = @Cluster.RunnerAddress::make("127.0.0.1", 8443)
  let sa = @Cluster.singleton_address(shard_id=sid, name="cron-job")
  assert_eq(sa.name(), "cron-job")
  assert_eq(sa.shard_id().id(), 3)
  let _reg_ev = @Cluster.sharding_registration_event_singleton_registered(
    address=sa,
  )

  let pod_st = @Cluster.pod_status(
    phase="Running",
    pod_ip="10.0.0.1",
    host_ip="10.0.0.2",
    conditions=[
      {
        type_: "Ready",
        status: "True",
        last_transition_time: Some("2025-01-01T00:00:00Z"),
      },
    ],
  )
  assert_eq(pod_st.phase(), "Running")
  assert_eq(pod_st.pod_ip(), "10.0.0.1")
  assert_eq(pod_st.host_ip(), "10.0.0.2")
  assert_eq(pod_st.conditions().length(), 1)
  assert_eq(pod_st.conditions()[0].type_, "Ready")

  let errs : Array[@Cluster.ClusterError] = [
    @Cluster.already_processing_message(envelope_id=sf, address=ea),
    @Cluster.entity_not_assigned_to_runner(address=ea),
    @Cluster.mailbox_full(address=ea),
    @Cluster.malformed_message_text("bad wire"),
    @Cluster.runner_not_registered(address=ra),
    @Cluster.runner_unavailable(address=ra),
  ]
  for i = 0; i < errs.length(); i = i + 1 {
    let raw = errs[i].to_raw()
    assert_true(@Cluster.ClusterError::is_cluster_error(raw))
    let decoded = @Cluster.ClusterError::from_raw(raw)
    assert_true(decoded.to_string().length() > 0)
  }
  let fail_eff : @Effect.Effect[Unit, Error, @Effect.NoEnv] = @Cluster.mailbox_full(
    address=ea,
  ).to_effect()
  let caught = try {
    fail_eff |> @Async.wait
    ""
  } catch {
    @Cluster.ClusterError::MailboxFull(address~) => address.entity_id()
    err => err.to_string()
  }
  assert_eq(caught, "o-1")

  let g_ent = @Cluster.cluster_metric_entities()
  let _ = @Cluster.cluster_metric_entity_mailbox_size()
  let _ = @Cluster.cluster_metric_entity_mailbox_size_max()
  let _ = @Cluster.cluster_metric_runners()
  let _ = @Cluster.cluster_metric_runners_healthy()
  let _ = @Cluster.cluster_metric_shards()
  let _ = @Cluster.cluster_metric_shards_releasing()
  let _ = @Cluster.cluster_metric_singletons()
  let hist = @Cluster.cluster_metric_shard_release_duration()

  let metrics_prog : @Effect.Effect[
    (Int64, @Observe.HistogramState),
    Error,
    @Effect.NoEnv,
  ] = @Effect.gen(async fn(g) {
    @Cluster.cluster_gauge_update(g_ent, 42L).bind(g)
    let v = @Cluster.cluster_gauge_value(g_ent).bind(g)
    let st = hist.state().bind(g)
    (v, st)
  })
  let (g_val, h_st) = metrics_prog |> @Async.wait
  assert_eq(g_val, 42L)
  assert_true(h_st.count >= 0)
}

///|
async test "cluster parity envelope, message, reply, message_storage, and runners" {
  let sid = @Cluster.ShardId::make("default", 1)
  let ea = @Cluster.EntityAddress::make(
    @Cluster.EntityAddressOptionsHandle::make(
      shard_id=sid,
      entity_type="Worker",
      entity_id="w-1",
    ),
  )
  let sf1 = @Cluster.snowflake(@Cluster.SnowflakeInput::from_string("1001"))
  let sf2 = @Cluster.snowflake(@Cluster.SnowflakeInput::from_int64(2002L))
  let sf3 = @Cluster.snowflake(@Cluster.SnowflakeInput::from_string("3003"))

  let ack = @Cluster.ack_chunk(id=sf1, address=ea, request_id=sf2, reply_id=sf3)
  assert_eq(ack.address().entity_id(), "w-1")
  let ack2 = ack.with_request_id(sf3)
  assert_true(@Cluster.envelope_is_envelope(ack2.as_envelope()))

  let intr = @Cluster.interrupt(id=sf1, address=ea, request_id=sf2)
  assert_eq(intr.address().entity_type(), "Worker")
  let intr2 = intr.with_request_id(sf3)
  assert_true(@Cluster.envelope_is_envelope(intr2.as_envelope()))

  let partial_json = @Cluster.envelope_partial_json()
  let json_wire = partial_json.encode_json_sync(ack.as_envelope())
  let decoded_env = partial_json.decode_json_sync(json_wire)
  assert_true(@Cluster.envelope_is_envelope(decoded_env))

  let partial_arr = @Cluster.envelope_partial_array()
  let _ = @Cluster.envelope_opaque_hole()
  let _ = @Cluster.envelope_partial()
  let _ = @Cluster.envelope_request_transform()
  ignore(partial_arr)

  let req = @Cluster.envelope_make_request(
    @Cluster.EnvelopeOptionsHandle::make(address=ea, tag="Echo", request_id=sf1),
  )
  assert_eq(req.tag(), "Echo")
  assert_eq(req.address().entity_id(), "w-1")

  let inc_env = @Cluster.message_incoming_envelope(intr.as_envelope())
  assert_true(@Cluster.envelope_is_envelope(inc_env.envelope()))
  let _inc_as_in : @Cluster.Incoming = inc_env.as_incoming()
  let _inc_as_local : @Cluster.IncomingLocal = inc_env.as_incoming_local()

  let chunk_reply = @Cluster.reply_chunk(id=sf1, request_id=sf2, sequence=0, values=[])
  assert_eq(chunk_reply.sequence(), 0)
  assert_true(@Cluster.reply_is_reply(chunk_reply.as_reply()))

  let with_exit = @Cluster.reply_with_exit(
    id=sf1,
    request_id=sf2,
    exit=@Cluster.cluster_exit_succeed("done"),
  )
  assert_true(@Cluster.reply_is_reply(with_exit.as_reply()))

  let inc_local = @Cluster.message_incoming_request_local(
    envelope=req,
    respond=fn(_r) { @Effect.succeed(()) },
    annotations=@Effect.context_empty(),
    last_sent_reply=with_exit.as_reply(),
  )
  assert_eq(inc_local.envelope().tag(), "Echo")
  assert_true(inc_local.last_sent_reply() is Some(_))

  let sr_ok = @Cluster.message_storage_save_result_encoded(Success)
  assert_eq(sr_ok.tag(), "Success")
  let sr_dup = @Cluster.message_storage_save_result_encoded(
    Duplicate(original_id=sf1, last_received_reply=None),
  )
  assert_eq(sr_dup.tag(), "Duplicate")

  let ms_noop = @Cluster.message_storage_noop()
  let del_eff : @Effect.Effect[Double, @Cluster.ClusterError, @Effect.NoEnv] = ms_noop.delete_processed(
    entity_type="Worker",
    completed_before=0.0,
    limit=10.0,
  )
  let deleted = del_eff |> @Async.wait
  assert_eq(deleted, 0.0)

  let rpcs = @Cluster.runners_rpcs()
  let tags = rpcs.request_tags()
  assert_true(tags.contains("Ping"))
  assert_true(tags.contains("Notify"))
  assert_true(tags.contains("Effect"))
  assert_true(tags.contains("Stream"))
  assert_true(tags.contains("Envelope"))

  let mem_prog : @Effect.Effect[Int32, Error, @Effect.NoEnv] = @Effect.gen(async fn(
    g,
  ) {
    let gen = @Cluster.snowflake_make_generator().bind(g)
    let _s = gen.next_unsafe()
    let rs = @Cluster.runner_storage_make_memory().bind(g)
    let runners_list = rs.get_runners().bind(g)
    runners_list.length()
  })
  assert_eq(mem_prog |> @Async.wait, 0)
}

///|
async test "cluster parity sharding_config getters, parser, and config_from_env" {
  let defs = @Cluster.sharding_config_defaults()
  assert_true(defs.runner_address() is Some(_))
  assert_true(defs.runner_listen_address() is None)
  assert_eq(defs.runner_shard_weight(), 1.0)
  assert_eq(defs.available_shard_groups(), ["default"])
  assert_eq(defs.assigned_shard_groups(), ["default"])
  assert_eq(defs.shards_per_group(), 300)
  assert_true(defs.shard_lock_refresh_interval().to_millis() > 0.0)
  assert_true(defs.shard_lock_expiration().to_millis() > 0.0)
  assert_false(defs.shard_lock_disable_advisory())
  assert_true(defs.preemptive_shutdown())
  assert_eq(defs.entity_mailbox_capacity(), Some(4096))
  assert_false(defs.entity_mailbox_metrics())
  assert_eq(defs.max_resident_entities(), Some(10000))
  assert_eq(defs.unprocessed_message_batch_size(), 1024)
  assert_true(defs.entity_max_idle_time().to_millis() > 0.0)
  assert_true(defs.entity_registration_timeout().to_millis() > 0.0)
  assert_true(defs.entity_termination_timeout().to_millis() > 0.0)
  assert_true(defs.entity_message_poll_interval().to_millis() > 0.0)
  assert_true(defs.entity_reply_poll_interval().to_millis() > 0.0)
  assert_true(defs.refresh_assignments_interval().to_millis() > 0.0)
  assert_eq(defs.runner_join_debounce().to_millis(), 0.0)
  assert_true(defs.runner_health_check_interval().to_millis() > 0.0)
  assert_true(defs.simulate_remote_serialization())
  let _sgc = @Cluster.sharding_config_shard_group_config(defs.as_config())

  let provider = @Config.ConfigProvider::from_map(
    Map([("shardsPerGroup", "64"), ("host", "10.1.2.3"), ("port", "9090")]),
  )
  let parsed_prog : @Effect.Effect[
    @Cluster.ShardingConfig,
    @Config.ConfigError,
    @Effect.NoEnv,
  ] = @Cluster.sharding_config_config().parse(provider)
  let parsed = parsed_prog |> @Async.wait
  assert_eq(parsed.shards_per_group(), 64)
  assert_eq(parsed.runner_address().unwrap().host(), "10.1.2.3")
  assert_eq(parsed.runner_address().unwrap().port(), 9090)

  let env_cfg = @Cluster.sharding_config_config_from_env() |> @Async.wait
  assert_true(env_cfg.shards_per_group() > 0)
}

///|
struct ClusterEntityTestEnv {
  sharding : @Effect.Provided[@Cluster.Sharding]
  scope : @Effect.Provided[@Effect.Scope]
  ms : @Effect.Provided[@Cluster.MessageStorage]
  addr : @Effect.Provided[@Cluster.CurrentAddress]
}

///|
impl @Cluster.HasSharding for ClusterEntityTestEnv with fn sharding_cap(self) {
  self.sharding
}

///|
impl @Effect.HasScope for ClusterEntityTestEnv with fn scope_cap(self) {
  self.scope
}

///|
impl @Cluster.HasMessageStorage for ClusterEntityTestEnv with fn message_storage_cap(
  self,
) {
  self.ms
}

///|
impl @Cluster.HasCurrentAddress for ClusterEntityTestEnv with fn current_address_cap(
  self,
) {
  self.addr
}

///|
async test "cluster parity entity, sharding methods, entity_resource, workflow_engine, and cron" {
  let _keep_alive = @Cluster.keep_alive_rpc()

  let echo_rpc = @Rpc.Rpc::infallible(
    "Echo",
    payload=@Schema.string(),
    success=@Schema.string(),
  )
  let group = @Rpc.RpcGroup::empty().add(echo_rpc)
  let entity = @Cluster.Entity::from_rpc_group("QueueEcho", group)
    .annotate(@Rpc.context_service_key("test/entity-key"), "v1")
    .annotate_merge(@Effect.context_empty())
    .annotate_rpcs(@Rpc.context_service_key("test/rpc-key"), "v2")
    .annotate_rpcs_merge(@Effect.context_empty())

  let handlers = entity.of([
    @Cluster.entity_handler(echo_rpc, fn(_id, msg) {
      @Effect.succeed("direct:" + msg)
    }),
  ])
  ignore(handlers)

  let queue_rpc = @Rpc.Rpc::infallible(
    "Ping",
    payload=@Schema.string(),
    success=@Schema.string(),
  )
  let queue_entity = @Cluster.Entity::from_rpc_group(
    "QueueActor",
    @Rpc.RpcGroup::empty().add(queue_rpc),
  )
  let queue_layer : @Effect.Layer[
    @Effect.NoEnv,
    Error,
    @Effect.Provided[@Cluster.Sharding],
  ] = queue_entity.to_layer_queue(fn(
    queue : @State.Queue[@Cluster.Request],
    replier : @Cluster.Replier,
  ) {
    @Effect.gen(async fn(g) {
      let mut running = true
      while running {
        match queue.take().bind(g) {
          Some(req) => {
            let p = @Schema.string().decode_unknown_sync(req.payload()) catch {
              _ => ""
            }
            replier.succeed(req, "queued:" + p).bind(g)
          }
          None => running = false
        }
      }
    })
  })

  let runner : @Effect.Layer[
    @Effect.Provided[@Cluster.Sharding],
    Error,
    @Effect.NoEnv,
  ] = @Cluster.test_runner_layer_async()
  let full_layer : @Effect.Layer[
    @Effect.Provided[@Cluster.Sharding],
    Error,
    @Effect.NoEnv,
  ] = queue_layer.provide_merge(runner, fn(_u, s) { s })

  let prog : @Effect.Effect[
    (String, String, Bool, String, Int32),
    Error,
    ClusterEntityTestEnv,
  ] = @Effect.gen(async fn(g) {
    let sharding = @Cluster.sharding().bind(g)
    let direct_entity = @Cluster.Entity::from_rpc_group("DirectReg", group)
    let reg_handlers : @Effect.Effect[
      @Cluster.EntityHandlers,
      Error,
      @Effect.NoEnv,
    ] = @Effect.succeed(
      direct_entity.of([
        @Cluster.entity_handler(echo_rpc, fn(_id, msg) {
          @Effect.succeed("reg:" + msg)
        }),
      ]),
    )
    sharding.register_entity(direct_entity, reg_handlers).bind(g)

    let factory = queue_entity.client().bind(g)
    let q_res = factory("q-1").call_infallible(queue_rpc, "hi").bind(g)

    let factory2 = sharding.make_client(direct_entity).bind(g)
    let q_res2 = factory2("d-1").call_infallible(echo_rpc, "there").bind(g)

    let sing_eff : @Effect.Effect[Unit, Error, ClusterEntityTestEnv] = @Effect.succeed(
      (),
    )
    sharding.register_singleton("demo-singleton", sing_eff).bind(g)
    let sf = sharding.get_snowflake().bind(g)
    let was_reset = sharding.reset(sf).bind(g)

    let acq : @Effect.Effect[String, Error, @Effect.NoEnv] = @Effect.succeed(
      "resource-value",
    )
    let res_handle = @Cluster.EntityResource::make(acquire=acq.relax()).bind(g)
    let got = res_handle.get().bind(g)
    let got_str = @Schema.string().decode_unknown_sync(got)
    res_handle.close().bind(g)

    let _wf = @Cluster.cluster_workflow_engine_make().bind(g)

    let events : @Stream.Stream[
      @Cluster.ShardingRegistrationEvent,
      Error,
      ClusterEntityTestEnv,
    ] = sharding.get_registration_events()
    let collected = events.take(0).run_collect().bind(g)
    (q_res, q_res2, was_reset, got_str, collected.length())
  })

  let dummy_addr : @Cluster.CurrentAddress = @ffi.ffi_json_to_js({
    "entityType": "Test",
    "entityId": "e1",
  }).cast()
  let with_addr = prog.provide_service_some(dummy_addr, fn(
    base : (
      @Effect.Provided[@Cluster.Sharding],
      @Effect.Provided[@Effect.Scope],
      @Effect.Provided[@Cluster.MessageStorage],
    ),
    addr,
  ) -> ClusterEntityTestEnv {
    { sharding: base.0, scope: base.1, ms: base.2, addr, }
  })
  let with_ms : @Effect.Effect[
    (String, String, Bool, String, Int32),
    Error,
    ShardingScopeEnv,
  ] = with_addr.provide_service_some(@Cluster.message_storage_noop(), fn(
    base : ShardingScopeEnv,
    ms,
  ) {
    (base.sharding, base.scope, ms)
  })
  let with_sharding : @Effect.Effect[
    (String, String, Bool, String, Int32),
    Error,
    @Effect.Provided[@Cluster.Sharding],
  ] = with_ms.scoped_some(fn(sharding, scope) -> ShardingScopeEnv {
    { sharding, scope, }
  })
  let (q_res, q_res2, was_reset, got_str, ev_len) = with_sharding.provide_layer(
      full_layer,
    )
    |> @Async.wait
  assert_eq(q_res, "queued:hi")
  assert_eq(q_res2, "reg:there")
  assert_true(was_reset)
  assert_eq(got_str, "resource-value")
  assert_eq(ev_len, 0)

  let send_err_prog : @Effect.Effect[String, Error, ShardingScopeEnv] = @Effect.gen(async fn(
      g,
    ) {
      let sharding = @Cluster.sharding().bind(g)
      let tmp_rpc = @Rpc.Rpc::infallible(
        "Tmp",
        payload=@Schema.string(),
        success=@Schema.string(),
      )
      let tmp_entity = @Cluster.Entity::from_rpc_group(
        "DirectRegTmp",
        @Rpc.RpcGroup::empty().add(tmp_rpc),
      )
      let tmp_handlers : @Effect.Effect[
        @Cluster.EntityHandlers,
        Error,
        @Effect.NoEnv,
      ] = @Effect.succeed(
        tmp_entity.of([
          @Cluster.entity_handler(tmp_rpc, fn(_id, m) { @Effect.succeed(m) }),
        ]),
      )
      sharding.register_entity(tmp_entity, tmp_handlers).bind(g)

      let sid = sharding.get_shard_id("u-1", "__missing__")
      let ea = @Cluster.EntityAddress::make(
        @Cluster.EntityAddressOptionsHandle::make(
          shard_id=sid,
          entity_type="DirectRegTmp",
          entity_id="u-1",
        ),
      )
      let sf = sharding.get_snowflake().bind(g)
      let intr = @Cluster.interrupt(id=sf, address=ea, request_id=sf)
      let msg = @Cluster.message_incoming_envelope(intr.as_envelope()).as_incoming()
      let send_res = try {
        sharding.send(msg).bind(g)
        "ok"
      } catch {
        @Cluster.ClusterError::EntityNotAssignedToRunner(address~) =>
          "unassigned:" + address.entity_type()
        err => err.to_string()
      }
      let notify_res = try {
        sharding.notify(msg, wait_until_read=false).bind(g)
        "ok"
      } catch {
        @Cluster.ClusterError::EntityNotAssignedToRunner(address~) =>
          "notify-unassigned:" + address.entity_id()
        err => err.to_string()
      }
      send_res + "|" + notify_res
    },
  )
  let scoped_send : @Effect.Effect[
    String,
    Error,
    @Effect.Provided[@Cluster.Sharding],
  ] = send_err_prog.scoped_some(fn(sharding, scope) -> ShardingScopeEnv {
    { sharding, scope, }
  })
  let send_tag = scoped_send.provide_layer(runner) |> @Async.wait
  assert_eq(send_tag, "unassigned:DirectRegTmp|notify-unassigned:u-1")

  let cron_exec : @Effect.Effect[Unit, @Effect.NoError, @Effect.NoEnv] = @Effect.succeed(
    (),
  )
  let _cron = @Data.cron_parse_unsafe("* * * * *")
  let _cron_opts = @Cluster.ClusterCronOptionsHandle::make(
    name="tick",
    cron=_cron,
    execute=cron_exec,
    calculate_next_run_from_previous=true,
    skip_if_older_than=@Effect.Duration::minutes(5),
  )

  let sid_ms = @Cluster.ShardId::make("default", 0)
  let ea_ms = @Cluster.EntityAddress::make(
    @Cluster.EntityAddressOptionsHandle::make(
      shard_id=sid_ms,
      entity_type="Orders",
      entity_id="ord-1",
    ),
  )
  let sf_ms = @Cluster.Snowflake::make(
    machine_id=1.0,
    sequence=1.0,
    timestamp=1.0,
  )
  let noop_ms = @Cluster.message_storage_noop()
  let ms_prog : @Effect.Effect[
    (@Cluster.Snowflake?, Int32),
    @Cluster.ClusterError,
    @Effect.NoEnv,
  ] = @Effect.gen(g => {
    let pk_opts = @Cluster.MessageStorageOptionsHandle::for_primary_key(
      address=ea_ms,
      tag="Get",
      id="pk-1",
    )
    let pk_hit = noop_ms.request_id_for_primary_key(pk_opts).bind(g)
    let addr_opts = @Cluster.MessageStorageOptionsHandle::for_address(
      address=ea_ms,
      tag="Get",
    )
    let reqs = noop_ms.requests_for_address(addr_opts).bind(g)
    noop_ms
    .clear_replies(
      sf_ms,
      options=@Cluster.MessageStorageOptionsHandle::clear_replies(
        expected_reply_id=sf_ms,
      ),
    )
    .bind(g)
    (pk_hit, reqs.length())
  })
  let (pk_hit, req_len) = ms_prog |> @Async.wait
  assert_true(pk_hit is None)
  assert_eq(req_len, 0)
}
