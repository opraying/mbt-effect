///|
#derive(Eq, Debug)
struct OrderPayload {
  order_id : String
  amount : Int32
}

///|
fn order_payload_schema() -> @Schema.Schema[OrderPayload, @Schema.Wire] {
  @Schema.struct2(
    fn(order_id, amount) { OrderPayload::{ order_id, amount, } },
    @Schema.field("orderId", @Schema.string(), fn(p) { p.order_id }),
    @Schema.field("amount", @Schema.int(), fn(p) { p.amount }),
  )
}

///|
struct EngineEnv {
  engine : @Effect.Provided[@Workflow.WorkflowEngine]
}

///|
impl @Workflow.HasWorkflowEngine for EngineEnv with fn workflow_engine_cap(self) {
  self.engine
}

///|
async test "durable workflow + activity execute idempotently by key" {
  let wf = @Workflow.Workflow::infallible(
    "OrderWorkflow",
    payload=order_payload_schema(),
    success=@Schema.string(),
    idempotency_key=fn(p) { p.order_id },
  )
  let mut runs : Int32 = 0
  let engine_layer : @Effect.Layer[EngineEnv, Error, @Effect.NoEnv] = @Workflow.WorkflowEngine::memory_layer_async().prove(fn(
      engine,
    ) {
      EngineEnv::{ engine, }
    },
  )
  let reg_layer : @Effect.Layer[@Effect.NoEnv, Error, EngineEnv] = wf.to_layer_in(
    fn(payload) {
      @Effect.gen(g => {
        let charged = @Workflow.run_activity_infallible(
          name="charge",
          success=@Schema.int(),
          @Effect.sync(fn() {
            runs += 1
            payload.amount * 2
          }),
        ).bind(g)
        "\{payload.order_id}:\{charged}"
      })
    },
    fn(env, _scope) { env },
  )
  let full_layer = reg_layer.provide_merge(engine_layer, fn(_, env) { env })
  let prog : @Effect.Effect[(String, String, Int32), Error, EngineEnv] = @Effect.gen(g => {
      let r1 = wf
        .execute_infallible(OrderPayload::{ order_id: "ord-1", amount: 21, })
        .bind(g)
      let r2 = wf
        .execute_infallible(OrderPayload::{ order_id: "ord-1", amount: 21, })
        .bind(g)
      (r1, r2, runs)
    },
  )
  assert_eq(
    prog.provide_layer(full_layer) |> @Async.wait,
    ("ord-1:42", "ord-1:42", 1),
  )
}

///|
priv suberror SagaErr {
  PaymentDeclined
}

///|
priv struct SagaEnv {
  instance : @Effect.Provided[@Workflow.WorkflowInstance]
}

///|
impl @Workflow.HasWorkflowInstance for SagaEnv with fn workflow_instance_cap(
  self,
) {
  self.instance
}

///|
async test "Workflow: Saga with_compensation rolls back prior step on downstream failure" {
  let saga_err_schema : @Schema.Schema[SagaErr, String] = @Schema.string().transform(
    fn(_) { PaymentDeclined },
    fn(_) { "declined" },
  )
  let wf = @Workflow.Workflow::make(
    "SagaOrder",
    payload=order_payload_schema(),
    success=@Schema.string(),
    error=saga_err_schema,
    idempotency_key=fn(p) { p.order_id },
  )
  let rolled_back : Array[String] = []
  let engine_layer : @Effect.Layer[EngineEnv, Error, @Effect.NoEnv] = @Workflow.WorkflowEngine::memory_layer_async().prove(fn(
      engine,
    ) {
      EngineEnv::{ engine, }
    },
  )
  let reg_layer : @Effect.Layer[@Effect.NoEnv, Error, EngineEnv] = wf.to_layer_with_instance(
    fn(payload) {
      @Effect.gen(g => {
        let reserved_id = @Workflow.compensate_with_cause(
          @Workflow.run_activity_infallible(
            name="reserve",
            success=@Schema.string(),
            @Effect.succeed("res-" + payload.order_id),
          ),
          fn(rid, _cause : @Effect.CauseRaw) {
            @Effect.sync(fn() { rolled_back.push(rid) })
          },
        ).bind(g)
        let _ : Unit = @Effect.fail(PaymentDeclined).bind(g)
        reserved_id
      })
    },
    fn(_env, instance, _scope) { SagaEnv::{ instance, } },
  )
  let full_layer = reg_layer.provide_merge(engine_layer, fn(_, env) { env })
  let prog : @Effect.Effect[(String, Bool), Error, EngineEnv] = @Effect.gen(g => {
    let payload = OrderPayload::{ order_id: "saga-1", amount: 99, }
    let exec_id = wf.execution_id(payload).bind(g)
    let exit = wf.execute(payload).exit().bind(g)
    (exec_id, exit is Failure(Fail(PaymentDeclined)))
  })
  let (exec_id, failed_as_expected) = prog.provide_layer(full_layer)
    |> @Async.wait
  assert_true(exec_id.length() > 0)
  assert_true(failed_as_expected)
  assert_eq(rolled_back, ["res-saga-1"])
}

///|
async test "Workflow & DurableDeferred inspection, poll, resume, and schemas" {
  let wf = @Workflow.Workflow::infallible(
    "PollableWorkflow",
    payload=order_payload_schema(),
    success=@Schema.string(),
    idempotency_key=fn(p) { "k-" + p.order_id },
  )
  assert_eq(wf.name(), "PollableWorkflow")
  let payload = OrderPayload::{ order_id: "p-9", amount: 21, }
  assert_eq(wf.idempotency_key(payload), "k-p-9")
  let p_round = wf
    .payload_schema()
    .decode_sync(wf.payload_schema().encode_sync(payload))
  assert_eq(p_round, payload)
  assert_eq(
    wf.success_schema().decode_sync(wf.success_schema().encode_sync("done")),
    "done",
  )
  let _err_schema = wf.error_schema()

  let dd = @Workflow.DurableDeferred::make(
    "ApprovalGate",
    success=@Schema.string(),
    error=@Schema.string(),
  )
  assert_eq(dd.name(), "ApprovalGate")
  assert_eq(
    dd.success_schema().decode_sync(dd.success_schema().encode_sync("ok")),
    "ok",
  )
  assert_eq(
    dd.error_schema().decode_sync(dd.error_schema().encode_sync("err")),
    "err",
  )

  let engine_layer : @Effect.Layer[EngineEnv, Error, @Effect.NoEnv] = @Workflow.WorkflowEngine::memory_layer_async().prove(fn(
      engine,
    ) {
      EngineEnv::{ engine, }
    },
  )
  let reg_layer : @Effect.Layer[@Effect.NoEnv, Error, EngineEnv] = wf.to_layer_in(
    fn(p) { @Effect.succeed("done:" + p.order_id) },
    fn(env, _scope) { env },
  )
  let full_layer = reg_layer.provide_merge(engine_layer, fn(_, env) { env })
  let prog : @Effect.Effect[
    (Bool, Result[String, @Effect.NoError]?, Bool),
    Error,
    EngineEnv,
  ] = @Effect.gen(g => {
    let exec_id = wf.execution_id(payload).bind(g)
    let before_poll = wf.poll(exec_id).bind(g)
    let _res = wf.execute_infallible(payload).bind(g)
    let after_poll = wf.poll(exec_id).bind(g)
    wf.resume_(exec_id).bind(g)
    let dd_name = dd.with_activity_attempt().map(fn(d) { d.name() }).bind(g)
    (before_poll is None, after_poll, dd_name.has_prefix("ApprovalGate/"))
  })
  let (was_none, after_poll, has_attempt) = prog.provide_layer(full_layer)
    |> @Async.wait
  assert_true(was_none)
  assert_true(after_poll is Some(Ok("done:p-9")))
  assert_true(has_attempt)
}

///|
struct EngineInstanceEnv {
  engine : @Effect.Provided[@Workflow.WorkflowEngine]
  instance : @Effect.Provided[@Workflow.WorkflowInstance]
}

///|
impl @Workflow.HasWorkflowEngine for EngineInstanceEnv with fn workflow_engine_cap(
  self,
) {
  self.engine
}

///|
impl @Workflow.HasWorkflowInstance for EngineInstanceEnv with fn workflow_instance_cap(
  self,
) {
  self.instance
}

///|
struct EngineScopeEnv {
  engine : @Effect.Provided[@Workflow.WorkflowEngine]
  scope : @Effect.Provided[@Effect.Scope]
}

///|
impl @Workflow.HasWorkflowEngine for EngineScopeEnv with fn workflow_engine_cap(
  self,
) {
  self.engine
}

///|
impl @Effect.HasScope for EngineScopeEnv with fn scope_cap(self) {
  self.scope
}

///|
priv suberror ParityWfErr {
  ParityWfErr(String)
}

///|
async test "Workflow Activity, DurableDeferred::into, TokenParsed, DurableQueue, and WorkflowEngine/WorkflowInstance parity" {
  let k1 = @Workflow.workflow_annotation_key("workflow/test/k1")
  let k2 = @Workflow.workflow_annotation_key("workflow/test/k2")
  let merge_ctx = @Effect.Context::make(k2, "v2")
  let wf_base : @Workflow.Workflow[OrderPayload, String, String] = @Workflow.Workflow::make(
    "ParityWf",
    payload=order_payload_schema(),
    success=@Schema.string(),
    error=@Schema.string(),
    idempotency_key=fn(p) { p.order_id },
  )
  let wf = wf_base.annotate(k1, "v1").annotate_merge(merge_ctx)
  assert_true(wf.annotations().get_option(k1) is Some(_))
  assert_true(wf.annotations().get_option(k2) is Some(_))
  let retry_sched : @Schedule.Schedule[
    @Schema.Unknown,
    @Workflow.WorkflowInstance,
    @Effect.NoError,
    @Effect.NoEnv,
  ]? = wf.suspended_retry_schedule()
  assert_true(retry_sched is None)

  // Activity metadata & annotations
  let act_eff : @Effect.Effect[String, String, @Effect.NoEnv] = @Effect.succeed(
    "act-ok",
  )
  let act = @Workflow.Activity::make(
      name="ParityAct",
      success=@Schema.string(),
      error=@Schema.string(),
      execute=act_eff,
    )
    .annotate(k1, "a1")
    .annotate_merge(merge_ctx)
  assert_eq(act.name(), "ParityAct")
  assert_true(act.annotations().get_option(k1) is Some(_))
  assert_true(act.annotations().get_option(k2) is Some(_))
  assert_true(@Schema.is_schema(act.success_schema()))
  assert_true(@Schema.is_schema(act.error_schema()))
  assert_true(@Schema.is_schema(act.exit_schema()))
  assert_true(@Schema.is_schema(act.exit_schema_partial()))

  // Complete / Suspended / ResultEncoded / TokenParsed / DurableClock / DurableQueue
  let comp = @Workflow.Complete::make(@Workflow.workflow_exit_succeed("done"))
  assert_true(comp.exit().get_success() is Some(_))
  assert_true(
    @Schema.is_schema(
      @Workflow.Complete::schema(
        success=@Schema.string(),
        error=@Schema.string(),
      ),
    ),
  )
  let susp = @Workflow.Suspended::make(failed=true)
  assert_true(susp.cause() is None)
  assert_true(susp.failed())
  assert_true(@Schema.is_schema(@Workflow.Suspended::schema()))
  assert_true(@Schema.is_schema(@Workflow.workflow_result_encoded_schema()))

  let tp = @Workflow.TokenParsed::make(
    workflow_name="ParityWf",
    execution_id="exec-1",
    deferred_name="dd-1",
  )
  assert_eq(tp.workflow_name(), "ParityWf")
  assert_eq(tp.execution_id(), "exec-1")
  assert_eq(tp.deferred_name(), "dd-1")
  let encoded_tok = @Workflow.TokenParsed::from_string_schema().encode_sync(tp)
  let decoded_tp = @Workflow.TokenParsed::from_string_schema().decode_sync(
    encoded_tok,
  )
  assert_eq(decoded_tp.deferred_name(), "dd-1")

  let dd : @Workflow.DurableDeferred[String, String] = @Workflow.DurableDeferred::make(
    "dd-parity",
    success=@Schema.string(),
    error=@Schema.string(),
  )
  assert_true(@Schema.is_schema(dd.exit_schema()))

  let dc = @Workflow.DurableClock::make(
    name="clk-1",
    duration=@Effect.seconds(1),
  )
  assert_eq(dc.deferred().name(), "DurableClock/clk-1")

  let dq = @Workflow.DurableQueue::from_schema(
    name="dq-parity",
    payload=order_payload_schema(),
    idempotency_key=fn(p) { p.order_id },
  )
  assert_eq(dq.name(), "dq-parity")
  assert_true(@Schema.is_schema(dq.payload_schema()))
  assert_eq(
    dq.idempotency_key(
      @ffi.ffi_json_to_js(
        Json::object({
          "order_id": Json::string("q-1"),
          "amount": Json::number(1.0),
        }),
      ).cast(),
    ),
    "q-1",
  )
  assert_eq(dq.deferred().name(), "DurableQueue/dq-parity")

  // Runtime WorkflowEngine + WorkflowInstance test
  let engine_layer : @Effect.Layer[EngineEnv, Error, @Effect.NoEnv] = @Workflow.WorkflowEngine::memory_layer_async().prove(fn(
      engine,
    ) {
      EngineEnv::{ engine, }
    },
  )
  let exec_id_ref : Ref[String] = Ref("")
  let inst_wf_name_ref : Ref[String] = Ref("")
  let prog : @Effect.Effect[(Bool, Bool, Bool, Bool), Error, EngineScopeEnv] = @Effect.gen(g => {
      let eng = @Workflow.workflow_engine().bind(g)
      eng
      .register(wf, fn(payload, eid) {
        let body : @Effect.Effect[String, Error, EngineInstanceEnv] = @Effect.gen(g2 => {
            let inst = @Workflow.workflow_instance().bind(g2)
            exec_id_ref.val = inst.execution_id()
            inst_wf_name_ref.val = inst.workflow().name()
            let _ws = @Workflow.workflow_scope().bind(g2)
            let _ = inst.scope()
            let _ = inst.suspended()
            let _ = inst.interrupted()
            let _ = inst.abandoned()
            let _ = inst.cause()
            let _ = inst.failed()
            let _ = inst.awaited_deferreds()
            let _ = inst.completed_deferreds()
            let _ = inst.activity_state().count
            let _ = inst.activity_state().latch
            let act_exec = eng.activity_execute(act, 1).bind(g2)
            assert_true(act_exec is Some(Ok("act-ok")))
            let _ = act.execute_encoded().bind(g2)
            let into_val = @Workflow.durable_deferred_into(
                @Effect.succeed("dd-val"),
                dd,
              )
              .map_error(fn(e : String) -> Error { ParityWfErr(e) })
              .bind(g2)
            assert_eq(into_val, "dd-val")
            let dr = eng.deferred_result(dd).bind(g2)
            let _ = dr
            eng
            .deferred_done(
              dd,
              workflow_name=wf.name(),
              execution_id=eid,
              deferred_name="dd-manual",
              exit=@Workflow.workflow_exit_succeed("ok"),
            )
            .bind(g2)
            eng.schedule_clock(wf, execution_id=eid, clock=dc).bind(g2)
            "wf:" + payload.order_id
          },
        )
        body
        .map_error(fn(_ : Error) { "wf-err" })
        .provide_service_some(eng, fn(
          inst : @Effect.Provided[@Workflow.WorkflowInstance],
          e : @Effect.Provided[@Workflow.WorkflowEngine],
        ) {
          EngineInstanceEnv::{ engine: e, instance: inst, }
        })
      })
      .bind(g)
      let out = wf
        .execute(OrderPayload::{ order_id: "o-7", amount: 1, })
        .map_error(fn(e : String) -> Error { ParityWfErr(e) })
        .bind(g)
      assert_eq(out, "wf:o-7")
      let eid = wf
        .execution_id(OrderPayload::{ order_id: "o-7", amount: 1, })
        .bind(g)
      let polled = eng.poll(wf, eid).bind(g)
      eng.resume_(wf, eid).bind(g)
      eng.interrupt(wf, eid).bind(g)
      eng.interrupt_unsafe(wf, eid).bind(g)
      (
        exec_id_ref.val == eid,
        inst_wf_name_ref.val == "ParityWf",
        polled is Some(Ok("wf:o-7")),
        @Schema.is_schema(wf.payload_schema()),
      )
    },
  )
  let (eid_ok, wfname_ok, poll_ok, pschema_ok) = prog
    .scoped_some(fn(env : EngineEnv, scope) {
      EngineScopeEnv::{ engine: env.engine, scope, }
    })
    .provide_layer(engine_layer)
    |> @Async.wait
  assert_true(eid_ok)
  assert_true(wfname_ok)
  assert_true(poll_ok)
  assert_true(pschema_ok)
}

///|
async test "Workflow: execute_discard starts DurableDeferred workflow non-blockingly and resumes to completion" {
  let gate : @Workflow.DurableDeferred[String, @Effect.NoError] = @Workflow.DurableDeferred::infallible(
    "DiscardApprovalGate",
    success=@Schema.string(),
  )
  let wf = @Workflow.Workflow::infallible(
    "DiscardApprovalWf",
    payload=order_payload_schema(),
    success=@Schema.string(),
    idempotency_key=fn(p) { "disc-" + p.order_id },
  )
  let token_ref : Ref[String] = Ref("")
  let engine_layer : @Effect.Layer[EngineEnv, Error, @Effect.NoEnv] = @Workflow.WorkflowEngine::memory_layer_async().prove(fn(
      engine,
    ) {
      EngineEnv::{ engine, }
    },
  )
  let reg_layer : @Effect.Layer[@Effect.NoEnv, Error, EngineEnv] = wf.to_layer_in(
    fn(payload) {
      @Effect.gen(g => {
        let tok : String = gate.token().bind(g)
        token_ref.val = tok
        let decision : String = gate.wait().bind(g)
        payload.order_id + ":" + decision
      })
    },
    fn(env, _scope) { env },
  )
  let full_layer = reg_layer.provide_merge(engine_layer, fn(_, env) { env })
  let prog : @Effect.Effect[(String, Bool, String), Error, EngineEnv] = @Effect.gen(g => {
      let payload = OrderPayload::{ order_id: "ord-disc-1", amount: 50, }
      let exec_id = wf.execute_discard(payload).bind(g)
      let mut waited = 0
      while token_ref.val == "" && waited < 40 {
        @Effect.sleep(@Effect.millis(10)).bind(g)
        waited += 1
      }
      let before_poll = wf.poll(exec_id).bind(g)
      gate.succeed(token=token_ref.val, value="approved").bind(g)
      let done = wf.execute_infallible(payload).bind(g)
      (exec_id, before_poll is None, done)
    },
  )
  let (exec_id, was_suspended, done) = prog.provide_layer(full_layer)
    |> @Async.wait
  assert_true(exec_id.length() > 0)
  assert_true(was_suspended)
  assert_eq(done, "ord-disc-1:approved")
}
