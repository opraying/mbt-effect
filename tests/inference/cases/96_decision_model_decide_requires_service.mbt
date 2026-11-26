// expect: error 4018 HasDecisionModel

///|
fn decide_without_model(
  definition : @Ai.Definition,
  options : @Ai.DecideOptions,
) -> @Effect.Effect[@Ai.DecideResponse, @Ai.AiError, @Effect.NoEnv] {
  @Ai.decision_model_decide(definition, options)
}
