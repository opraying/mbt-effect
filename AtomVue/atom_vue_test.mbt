///|
fn make_lazy_vue_effects(
  atom : () -> @Atom.Atom[Int32, @Atom.ReadOnly],
  writable : () -> @Atom.Atom[@Effect.NoEnv, Int32],
  atom_ref : () -> @Atom.AtomRef[Int32],
) -> @Effect.Effect[Unit, @Effect.NoError, @Effect.NoEnv] {
  let _pair : @Effect.Effect[
    @AtomVue.AtomVueUseAtomOut,
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @AtomVue.use_atom(writable)
  let _val : @Effect.Effect[
    @AtomVue.AtomVueUseAtomValueOut,
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @AtomVue.use_atom_value(atom)
  let _set : @Effect.Effect[
    @AtomVue.AtomVueUseAtomSetOut,
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @AtomVue.use_atom_set(writable)
  let _ref : @Effect.Effect[
    @AtomVue.AtomVueUseAtomRefOut,
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @AtomVue.use_atom_ref(atom_ref)
  @Effect.succeed(())
}

///|
test "AtomVue: typed Effect construction is lazy without vue installed" {
  let _registry : @Effect.Effect[@Atom.Registry, @Effect.NoError, @Effect.NoEnv] = @AtomVue.inject_registry()
  let _builder = make_lazy_vue_effects
  let ok : @Effect.Effect[String, @Effect.NoError, @Effect.NoEnv] = @Effect.succeed(
    "vue-lazy",
  )
  assert_eq(ok.run_sync(), "vue-lazy")
}
