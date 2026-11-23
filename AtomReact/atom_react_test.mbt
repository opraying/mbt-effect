///|
fn make_lazy_react_effects(
  atom : @AtomReact.AtomReactAtom,
  writable : @AtomReact.Writable,
  initial : Array[@AtomReact.HooksInitialValuesItem],
) -> @Effect.Effect[Unit, @Effect.NoError, @Effect.NoEnv] {
  let _init : @Effect.Effect[Unit, @Effect.NoError, @Effect.NoEnv] = @AtomReact.hooks_use_atom_initial_values(
    initial,
  )
  let _val : @Effect.Effect[@Schema.Unknown, @Effect.NoError, @Effect.NoEnv] = @AtomReact.hooks_use_atom_value(
    atom,
  )
  let _mount : @Effect.Effect[Unit, @Effect.NoError, @Effect.NoEnv] = @AtomReact.hooks_use_atom_mount(
    atom,
  )
  let _set : @Effect.Effect[
    @AtomReact.HooksUseAtomSetOut,
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @AtomReact.hooks_use_atom_set(writable)
  let _atom : @Effect.Effect[
    @AtomReact.HooksUseAtomOut,
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @AtomReact.hooks_use_atom(writable)
  let _suspense : @Effect.Effect[
    @AtomReact.HooksUseAtomSuspenseOut,
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @AtomReact.hooks_use_atom_suspense(atom)
  @Effect.succeed(())
}

///|
test "AtomReact: typed Effect construction is lazy without react installed" {
  let _provider : @Effect.Effect[
    @AtomReact.FunctionComponentElement,
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @AtomReact.registry_context_registry_provider()
  let _builder = make_lazy_react_effects
  let ok : @Effect.Effect[String, @Effect.NoError, @Effect.NoEnv] = @Effect.succeed(
    "react-lazy",
  )
  assert_eq(ok.run_sync(), "react-lazy")
}
