///|
fn make_lazy_solid_effects(
  atom : () -> @Atom.Atom[Int32, @Atom.ReadOnly],
  writable : () -> @Atom.Atom[@Effect.NoEnv, Int32],
  res_atom : () -> @Atom.Atom[
    @Atom.AsyncResult[Int32, @Effect.NoError],
    @Atom.ReadOnly,
  ],
  f : (Int32) -> Int32,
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
  ] = @AtomSolid.hooks_use_atom_set(writable)
  let _refresh : @Effect.Effect[
    @AtomSolid.HooksUseAtomRefreshOut,
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @AtomSolid.hooks_use_atom_refresh(atom)
  let _res : @Effect.Effect[
    @AtomSolid.ResourceReturn,
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @AtomSolid.hooks_use_atom_resource(res_atom)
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
