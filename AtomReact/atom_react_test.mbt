///|
fn make_lazy_react_effects(
  atom : @Atom.Atom[@Schema.Unknown, @Atom.ReadOnly],
  writable : @Atom.Atom[@Effect.NoEnv, Int32],
  suspense_atom : @Atom.Atom[
    @Atom.AsyncResult[Int32, @Effect.NoError],
    @Atom.ReadOnly,
  ],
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
  ] = @AtomReact.hooks_use_atom_suspense(suspense_atom)
  @Effect.succeed(())
}

///|
test "AtomReact: typed Effect construction is lazy without react installed" {
  let _provider : @Effect.Effect[
    @AtomReact.FunctionComponentElement,
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @AtomReact.registry_context_registry_provider(children=())
  let _builder = make_lazy_react_effects
  let ok : @Effect.Effect[String, @Effect.NoError, @Effect.NoEnv] = @Effect.succeed(
    "react-lazy",
  )
  assert_eq(ok.run_sync(), "react-lazy")
}

///|
extern "js" fn ffi_mock_react_hooks() -> @AtomReact.ReactHooks =
  #| () => {
  #|   const store = new WeakMap();
  #|   const setters = new WeakMap();
  #|   let lastSub = null;
  #|   const getSetter = (atom) => {
  #|     let s = setters.get(atom);
  #|     if (!s) {
  #|       s = (v) => {
  #|         const prev = store.get(atom);
  #|         const next = typeof v === "function" ? v(prev) : v;
  #|         store.set(atom, next);
  #|       };
  #|       setters.set(atom, s);
  #|     }
  #|     return s;
  #|   };
  #|   return {
  #|     useAtomValue: (atom) => store.get(atom),
  #|     useAtom: (atom) => [store.get(atom), getSetter(atom)],
  #|     useAtomSet: (atom) => getSetter(atom),
  #|     useAtomSubscribe: (_atom, cb) => { lastSub = cb; },
  #|     __lastSub: () => lastSub,
  #|   };
  #| }

///|
extern "js" fn ffi_setters_same(
  a : ((Int32) -> Int32) -> Unit,
  b : ((Int32) -> Int32) -> Unit,
) -> Bool =
  #| (a, b) => Object.is(a, b)

///|
extern "js" fn ffi_sub_matches(
  hooks : @AtomReact.ReactHooks,
  cb : ((Int32) -> Int32) -> Unit,
) -> Bool =
  #| (h, cb) => Object.is(h.__lastSub(), cb)

///|
test "AtomReact: curated ReactHooks stores function-valued atoms safely and preserves setter/callback identity" {
  let hooks = ffi_mock_react_hooks()
  let fn_atom : @Atom.Atom[(Int32) -> Int32, (Int32) -> Int32] = @Atom.state(fn(
    x : Int32,
  ) {
    x + 1
  })
  let set1 = hooks.use_atom_set(fn_atom)
  let set2 = hooks.use_atom_set(fn_atom)
  assert_true(ffi_setters_same(set1, set2))
  set1(fn(x) { x * 10 })
  let stored = hooks.use_atom_value(fn_atom)
  assert_eq(stored(3), 30)
  let cb : ((Int32) -> Int32) -> Unit = fn(_) { () }
  hooks.use_atom_subscribe(fn_atom, cb)
  assert_true(ffi_sub_matches(hooks, cb))
}

///|
async test "AtomReact: registry_context and react_hydration_hydration_boundary load live under Node" {
  let ctx : @AtomReact.ReactRegistryContext = @AtomReact.registry_context()
    |> @Async.wait
  ignore(ctx.provider())
  match ctx.default_value() {
    Some(reg) => assert_true(reg.node_count() >= 0)
    None => ()
  }
  let boundary : @AtomReact.FunctionComponentElement = @AtomReact.react_hydration_hydration_boundary(state=[],
    )
    |> @Async.wait
  ignore(boundary)
}
