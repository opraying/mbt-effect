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

///|
#external
priv type VueRendererHandle

///|
#module("vue")
extern "js" fn ffi_vue_create_renderer(
  opts : VueRendererHandle,
) -> VueRendererHandle = "createRenderer"

///|
#module("vue")
extern "js" fn ffi_vue_effect_scope() -> VueRendererHandle = "effectScope"

///|
extern "js" fn ffi_vue_noop_renderer_opts() -> VueRendererHandle =
  #| () => {
  #|   const noop = () => {};
  #|   return {
  #|     patchProp: noop,
  #|     insert: noop,
  #|     remove: noop,
  #|     createElement: () => ({}),
  #|     createText: () => ({}),
  #|     createComment: () => ({}),
  #|     setText: noop,
  #|     setElementText: noop,
  #|     parentNode: () => null,
  #|     nextSibling: () => null,
  #|   };
  #| }

///|
extern "js" fn ffi_vue_run_in_setup_scope(
  renderer : VueRendererHandle,
  make_scope : () -> VueRendererHandle,
  f : () -> Unit,
) -> Unit =
  #| (renderer, makeScope, f) => {
  #|   const app = renderer.createApp({
  #|     setup() {
  #|       const scope = makeScope();
  #|       scope.run(f);
  #|       scope.stop();
  #|       return () => null;
  #|     },
  #|   });
  #|   app.mount({});
  #|   app.unmount();
  #| }

///|
async test "AtomVue: load_hooks, inject_registry, and VueHooks composables live under Node Vue setup + effectScope" {
  let hooks : @AtomVue.VueHooks = @AtomVue.load_hooks() |> @Async.wait
  // Outside a Vue setup() context, inject_registry returns None
  assert_true(hooks.inject_registry() is None)

  let mut has_reg = false
  let mut v0 : Int32 = -1
  let mut v1 : Int32 = -1
  let mut v2 : Int32 = -1
  let mut ro_after : Int32 = -1
  let mut fn0 : Int32 = -1
  let mut fn1 : Int32 = -1
  let mut fn2 : Int32 = -1
  let mut r0 = ""
  let mut r1 = ""

  let renderer = ffi_vue_create_renderer(ffi_vue_noop_renderer_opts())
  ffi_vue_run_in_setup_scope(renderer, ffi_vue_effect_scope, fn() {
    has_reg = hooks.inject_registry() is Some(_)

    let count : @Atom.Atom[Int32, Int32] = @Atom.state(1)
    let (v_ref, set) = hooks.use_atom(fn() { count })
    let ro_ref = hooks.use_atom_value(fn() { count })
    let set_only = hooks.use_atom_set(fn() { count })
    v0 = v_ref.value()
    set(2)
    v1 = v_ref.value()
    set_only(3)
    v2 = v_ref.value()
    ro_after = ro_ref.value()

    // Function-valued atom verifies setter wrapping preserves functions
    let fn_atom : @Atom.Atom[(Int32) -> Int32, (Int32) -> Int32] = @Atom.state(fn(
      x : Int32,
    ) {
      x + 1
    })
    let (fn_ref, set_fn) = hooks.use_atom(fn() { fn_atom })
    let set_fn_only = hooks.use_atom_set(fn() { fn_atom })
    fn0 = fn_ref.value()(5)
    set_fn(fn(x) { x * 7 })
    fn1 = fn_ref.value()(5)
    set_fn_only(fn(x) { x + 50 })
    fn2 = fn_ref.value()(5)

    // AtomRef reactive VueRef
    let atom_ref = @Atom.AtomRef::make("v0")
    let r_ref = hooks.use_atom_ref(fn() { atom_ref })
    r0 = r_ref.value()
    atom_ref.set("v1")
    r1 = r_ref.value()
  })

  assert_true(has_reg)
  assert_eq((v0, v1, v2, ro_after), (1, 2, 3, 3))
  assert_eq((fn0, fn1, fn2), (6, 35, 55))
  assert_eq((r0, r1), ("v0", "v1"))

  let _key : @AtomVue.RegistryInjectionKey = hooks.registry_key()
  let def_reg : @Atom.Registry = hooks.default_registry()
  assert_true(def_reg.node_count() >= 0)

  let reg_ns = hooks.atom_registry()
  let fresh_reg = reg_ns.make()
  let atom_ns = hooks.atom()
  let a = atom_ns.make(42)
  assert_eq(fresh_reg.get(a), 42)
  let ref_ns = hooks.atom_ref()
  let r = ref_ns.make("vue-ref")
  assert_eq(r.get(), "vue-ref")
  let res_ns = hooks.async_result()
  let res : @Atom.AsyncResult[Int32, @Effect.NoError] = res_ns.success(99)
  assert_true(res.is_success())
  assert_true(hooks.atom_http_api().has_service())
  assert_true(hooks.atom_rpc().has_service())
}
