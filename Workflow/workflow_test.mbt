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
        let charged = g.bind(
          @Workflow.run_activity_infallible(
            name="charge",
            success=@Schema.int(),
            @Effect.sync(fn() {
              runs += 1
              payload.amount * 2
            }),
          ),
        )
        "\{payload.order_id}:\{charged}"
      })
    },
    fn(env, _scope) { env },
  )
  let full_layer = reg_layer.provide_merge(engine_layer, fn(_, env) { env })
  let prog : @Effect.Effect[(String, String, Int32), Error, EngineEnv] = @Effect.gen(g => {
      let r1 = g.bind(
        wf.execute_infallible(OrderPayload::{ order_id: "ord-1", amount: 21, }),
      )
      let r2 = g.bind(
        wf.execute_infallible(OrderPayload::{ order_id: "ord-1", amount: 21, }),
      )
      (r1, r2, runs)
    },
  )
  assert_eq(
    prog.provide_layer(full_layer) |> @Async.wait,
    ("ord-1:42", "ord-1:42", 1),
  )
}
