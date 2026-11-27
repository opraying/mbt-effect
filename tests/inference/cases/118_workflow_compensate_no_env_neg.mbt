// expect: error 4018 HasWorkflowInstance
// Workflow::compensate requires HasWorkflowInstance (not just WorkflowEngine) and must be rejected outside a workflow body.

///|
fn workflow_compensate_engine_only_neg() -> @Effect.Effect[
  String,
  @Effect.NoError,
  @Effect.Provided[@Workflow.WorkflowEngine],
] {
  @Workflow.compensate(@Effect.succeed("ok"), fn(_) { @Effect.unit() })
}
