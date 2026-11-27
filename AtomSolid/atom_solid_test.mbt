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

///|
#module("solid-js")
extern "js" fn ffi_solid_create_root(f : (() -> Unit) -> Unit) -> Unit = "createRoot"

///|
async test "AtomSolid: load_hooks and SolidHooks live runtime under Node solid-js createRoot" {
  let hooks : @AtomSolid.SolidHooks = @AtomSolid.load_hooks() |> @Async.wait
  let mut v0 : Int32 = -1
  let mut v1 : Int32 = -1
  let mut v2 : Int32 = -1
  let mut val_after : Int32 = -1
  let mut fn0 : Int32 = -1
  let mut fn1 : Int32 = -1
  let mut fn2 : Int32 = -1
  let mut d0 : Int32 = -1
  let mut d1 : Int32 = -1
  let mut r0 = ""
  let mut r1 = ""
  let seen : Array[Int32] = []

  ffi_solid_create_root(fn(dispose) {
    let count : @Atom.Atom[Int32, Int32] = @Atom.state(10)
    let (get, set) = hooks.use_atom(fn() { count })
    let val = hooks.use_atom_value(fn() { count })
    let set_only = hooks.use_atom_set(fn() { count })
    hooks.use_atom_mount(fn() { count })
    hooks.use_atom_subscribe(
      fn() { count },
      fn(v) { seen.push(v) },
      immediate=true,
    )
    hooks.use_atom_subscribe(fn() { count }, fn(v) { seen.push(v) })

    v0 = get()
    set(20)
    v1 = get()
    set_only(30)
    v2 = get()
    val_after = val()

    // Function-valued atom verifies setter wrapping preserves functions
    let fn_atom : @Atom.Atom[(Int32) -> Int32, (Int32) -> Int32] = @Atom.state(fn(
      x : Int32,
    ) {
      x + 1
    })
    let (get_fn, set_fn) = hooks.use_atom(fn() { fn_atom })
    let set_fn_only = hooks.use_atom_set(fn() { fn_atom })
    fn0 = get_fn()(4)
    set_fn(fn(x) { x * 10 })
    fn1 = get_fn()(4)
    set_fn_only(fn(x) { x + 100 })
    fn2 = get_fn()(4)

    // Derived atom refresh
    let mut reads : Int32 = 0
    let derived : @Atom.Atom[Int32, @Atom.ReadOnly] = @Atom.derived(fn(_) {
      reads += 1
      reads
    })
    let get_d = hooks.use_atom_value(fn() { derived })
    let refresh_d = hooks.use_atom_refresh(fn() { derived })
    d0 = get_d()
    refresh_d()
    d1 = get_d()

    // AtomRef reactive getter
    let atom_ref = @Atom.AtomRef::make("init")
    let get_r = hooks.use_atom_ref(fn() { atom_ref })
    r0 = get_r()
    atom_ref.set("next")
    r1 = get_r()

    dispose()
  })

  assert_eq((v0, v1, v2, val_after), (10, 20, 30, 30))
  assert_eq((fn0, fn1, fn2), (5, 40, 104))
  assert_eq((d0, d1), (1, 2))
  assert_eq((r0, r1), ("init", "next"))
  ignore(seen)

  let ctx : @AtomSolid.SolidRegistryContext = @AtomSolid.registry_context()
    |> @Async.wait
  let def_reg = ctx.default_value()
  assert_true(def_reg.node_count() >= 0)
  let _prov : @AtomSolid.SolidContextProvider = ctx.provider()
}
