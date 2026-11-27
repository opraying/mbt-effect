// expect: error 4018 HasLog
// Running an effect requiring HasLog with an empty PlanStep (provides NoEnv) must fail at compile time.

///|
fn plan_missing_capability() -> @Effect.Effect[
  Unit,
  @Effect.NoError,
  @Effect.NoEnv,
] {
  let plan : @Effect.Plan[
    @Effect.NoEnv,
    @Effect.NoError,
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @Effect.Plan::make([@Effect.PlanStep::empty(attempts=2)])
  log("hello").run_with_plan(plan)
}
