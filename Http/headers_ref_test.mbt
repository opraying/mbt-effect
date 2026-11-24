///|
test "Http: CurrentRedactedNames::from_strings overrides upstream reference" {
  let names = @Http.CurrentRedactedNames::from_strings([
    "authorization", "x-api-key",
  ])
  let prog : @Effect.Effect[Bool, @Effect.NoError, @Effect.NoEnv] = @Http.current_redacted_names_override()
    .provide_upstream_reference(names)
    .map(fn(o) { o is Some(_) })
  assert_eq(prog.run_sync(), true)
}
