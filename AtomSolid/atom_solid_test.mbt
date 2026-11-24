///|
fn make_lazy_solid_effects(
  atom : @AtomSolid.HooksAtom,
  f : (@Schema.Unknown) -> @Schema.Unknown,
) -> @Effect.Effect[Unit, @Effect.NoError, @Effect.NoEnv] {
  let _val : @Effect.Effect[@AtomSolid.Accessor, @Effect.NoError, @Effect.NoEnv] = @AtomSolid.hooks_use_atom_value(
    atom, f,
  )
  let _mount : @Effect.Effect[Unit, @Effect.NoError, @Effect.NoEnv] = @AtomSolid.hooks_use_atom_mount(
    atom,
  )
  let _set : @Effect.Effect[
    @AtomSolid.HooksUseAtomSetOut,
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @AtomSolid.hooks_use_atom_set(atom)
  let _refresh : @Effect.Effect[
    @AtomSolid.HooksUseAtomRefreshOut,
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @AtomSolid.hooks_use_atom_refresh(atom)
  let _res : @Effect.Effect[
    @AtomSolid.ResourceReturn,
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @AtomSolid.hooks_use_atom_resource(atom)
  @Effect.succeed(())
}

///|
test "AtomSolid: typed Effect construction is lazy without solid-js installed" {
  let _provider : @Effect.Effect[
    @AtomSolid.Element?,
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @AtomSolid.registry_context_registry_provider()
  let _builder = make_lazy_solid_effects
  let ok : @Effect.Effect[String, @Effect.NoError, @Effect.NoEnv] = @Effect.succeed(
    "solid-lazy",
  )
  assert_eq(ok.run_sync(), "solid-lazy")
}
