// expect: ok
// ExecutionPlan discharges Provided[Log] from an effect requiring HasLog via run_with_plan,
// leaving NoEnv cleanly inferred.

///|
impl HasLog for @Effect.Provided[Log] with fn log_cap(self) {
  self
}

///|
fn plan_discharge_ok() -> @Effect.Effect[Unit, @Effect.NoError, @Effect.NoEnv] {
  let step = @Effect.PlanStep::make(
    provide=@Effect.Layer::succeed(Log::{ lines: [], }),
    attempts=2,
  )
  let plan = @Effect.Plan::make([step])
  log("hello").run_with_plan(plan)
}
