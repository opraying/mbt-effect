// expect: error 4018 HasReactivity
// Calling @Atom.reactivity_invalidate requires @Atom.HasReactivity in R.

///|
fn missing_reactivity() -> @Effect.Effect[Unit, @Effect.NoError, @Effect.NoEnv] {
  @Atom.reactivity_invalidate(["items"])
}
