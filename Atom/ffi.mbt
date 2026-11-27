///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_writable(
  read : (@ffi.Js) -> @ffi.Js,
  write : (@ffi.Js, @ffi.Js) -> Unit,
) -> @ffi.Js = "writable"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_readable(read : (@ffi.Js) -> @ffi.Js) -> @ffi.Js = "readable"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_make(read : (@ffi.Js) -> @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_keep_alive(atom : @ffi.Js) -> @ffi.Js = "keepAlive"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_with_label(atom : @ffi.Js, name : String) -> @ffi.Js = "withLabel"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_runtime(layer : @ffi.Js) -> @ffi.Js = "runtime"

///|
extern "js" fn ffi_runtime_atom(
  runtime : @ffi.Js,
  make : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js =
  #| (runtime, make) => runtime.atom(make)

///|
extern "js" fn ffi_runtime_fn(
  runtime : @ffi.Js,
  f : (@ffi.Js, @ffi.Js) -> @ffi.Js,
) -> @ffi.Js =
  #| (runtime, f) => runtime.fn(f)

///|
extern "js" fn ffi_ctx_get(ctx : @ffi.Js, atom : @ffi.Js) -> @ffi.Js =
  #| (ctx, atom) => ctx.get(atom)

///|
extern "js" fn ffi_ctx_result(ctx : @ffi.Js, atom : @ffi.Js) -> @ffi.Js =
  #| (ctx, atom) => ctx.result(atom)

///|
extern "js" fn ffi_ctx_registry(ctx : @ffi.Js) -> @ffi.Js =
  #| (ctx) => ctx.registry

///|
extern "js" fn ffi_ctx_set(
  ctx : @ffi.Js,
  atom : @ffi.Js,
  value : @ffi.Js,
) -> Unit =
  #| (ctx, atom, value) => { ctx.set(atom, value) }

///|
extern "js" fn ffi_ctx_set_self(ctx : @ffi.Js, value : @ffi.Js) -> Unit =
  #| (ctx, value) => { ctx.setSelf(value) }

///|
#module("effect/reactivity/AtomRegistry")
extern "js" fn ffi_registry_make(options : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/reactivity/AtomRegistry")
extern "js" fn ffi_registry_layer_options(options : @ffi.Js) -> @ffi.Js = "layerOptions"

///|
extern "js" fn ffi_no_options() -> @ffi.Js =
  #| () => ({})

///|
/// The host schedules `f`; the returned function cancels it.
extern "js" fn ffi_schedule_options(schedule : (() -> Unit) -> Unit) -> @ffi.Js =
  #| (schedule) => ({
  #|   scheduleTask: (f) => {
  #|     let live = true
  #|     schedule(() => { if (live) f() })
  #|     return () => { live = false }
  #|   }
  #| })

///|
extern "js" fn ffi_reg_get(registry : @ffi.Js, atom : @ffi.Js) -> @ffi.Js =
  #| (registry, atom) => registry.get(atom)

///|
extern "js" fn ffi_reg_set(
  registry : @ffi.Js,
  atom : @ffi.Js,
  value : @ffi.Js,
) -> Unit =
  #| (registry, atom, value) => { registry.set(atom, value) }

///|
extern "js" fn ffi_reg_update(
  registry : @ffi.Js,
  atom : @ffi.Js,
  f : (@ffi.Js) -> @ffi.Js,
) -> Unit =
  #| (registry, atom, f) => { registry.update(atom, f) }

///|
extern "js" fn ffi_reg_subscribe(
  registry : @ffi.Js,
  atom : @ffi.Js,
  f : (@ffi.Js) -> Unit,
  immediate : Bool,
) -> () -> Unit =
  #| (registry, atom, f, immediate) => registry.subscribe(atom, f, { immediate })

///|
extern "js" fn ffi_reg_mount(registry : @ffi.Js, atom : @ffi.Js) -> () -> Unit =
  #| (registry, atom) => registry.mount(atom)

///|
extern "js" fn ffi_reg_refresh(registry : @ffi.Js, atom : @ffi.Js) -> Unit =
  #| (registry, atom) => { registry.refresh(atom) }

///|
extern "js" fn ffi_reg_reset(registry : @ffi.Js) -> Unit =
  #| (registry) => { registry.reset() }

///|
extern "js" fn ffi_reg_dispose(registry : @ffi.Js) -> Unit =
  #| (registry) => { registry.dispose() }

///|
extern "js" fn ffi_result_tag(result : @ffi.Js) -> String =
  #| (result) => result._tag

///|
extern "js" fn ffi_result_waiting(result : @ffi.Js) -> Bool =
  #| (result) => result.waiting

///|
extern "js" fn ffi_result_value(result : @ffi.Js) -> @ffi.Js =
  #| (result) => result.value

///|
extern "js" fn ffi_result_cause(result : @ffi.Js) -> @ffi.Js =
  #| (result) => result.cause

///|
/// The value of the success before this failure, or undefined.
extern "js" fn ffi_result_previous(result : @ffi.Js) -> @ffi.Js =
  #| (result) => result.previousSuccess._tag === "Some" ? result.previousSuccess.value : undefined

///|
#module("effect/Exit")
extern "js" fn ffi_exit_fail_cause(cause : @ffi.Js) -> @ffi.Js = "failCause"

///|
extern "js" fn ffi_is_undefined(value : @ffi.Js) -> Bool =
  #| (value) => value === undefined

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_batch(f : () -> Unit) -> Unit = "batch"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_atom_map(
  atom : @ffi.Js,
  f : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "map"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_atom_debounce(atom : @ffi.Js, duration : @ffi.Js) -> @ffi.Js = "debounce"

///|
#module("effect/reactivity/AtomRef")
extern "js" fn ffi_atom_ref_make(value : @ffi.Js) -> @ffi.Js = "make"

///|
extern "js" fn ffi_atom_ref_get(ref_ : @ffi.Js) -> @ffi.Js =
  #| (ref) => ref.value

///|
extern "js" fn ffi_atom_ref_set(ref_ : @ffi.Js, value : @ffi.Js) -> Unit =
  #| (ref, value) => { ref.set(value) }

///|
extern "js" fn ffi_atom_ref_update(
  ref_ : @ffi.Js,
  f : (@ffi.Js) -> @ffi.Js,
) -> Unit =
  #| (ref, f) => { ref.update(f) }

///|
extern "js" fn ffi_atom_ref_map(
  ref_ : @ffi.Js,
  f : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js =
  #| (ref, f) => ref.map(f)

///|
extern "js" fn ffi_atom_ref_subscribe(
  ref_ : @ffi.Js,
  f : (@ffi.Js) -> Unit,
) -> () -> Unit =
  #| (ref, f) => ref.subscribe(f)

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_atom_fn_sync(f : (@ffi.Js, @ffi.Js) -> @ffi.Js) -> @ffi.Js = "fnSync"

///|
extern "js" fn ffi_option_is_some(opt : @ffi.Js) -> Bool =
  #| (opt) => opt !== null && opt !== undefined && opt._tag === "Some"

///|
extern "js" fn ffi_option_value(opt : @ffi.Js) -> @ffi.Js =
  #| (opt) => opt.value

///|
extern "js" fn ffi_fn_ctx_get(ctx : @ffi.Js, atom : @ffi.Js) -> @ffi.Js =
  #| (ctx, atom) => ctx(atom)

///|
extern "js" fn ffi_fn_ctx_set(
  ctx : @ffi.Js,
  atom : @ffi.Js,
  value : @ffi.Js,
) -> Unit =
  #| (ctx, atom, value) => { ctx.set(atom, value) }

///|
extern "js" fn ffi_fn_ctx_refresh(ctx : @ffi.Js, atom : @ffi.Js) -> Unit =
  #| (ctx, atom) => { ctx.refresh(atom) }

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_atom_with_equality_curated(
  atom : @ffi.Js,
  equals : (@ffi.Js, @ffi.Js) -> Bool,
) -> @ffi.Js = "withEquality"

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_atom_map_result_curated(
  atom : @ffi.Js,
  f : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "mapResult"

///|
extern "js" fn ffi_atom_is_lazy(atom : @ffi.Js) -> Bool =
  #| (a) => Boolean(a.lazy)

///|
extern "js" fn ffi_atom_idle_ttl(atom : @ffi.Js) -> @ffi.Js =
  #| (a) => typeof a.idleTTL === "number" && Number.isFinite(a.idleTTL) ? a.idleTTL : undefined

///|
extern "js" fn ffi_atom_equals(
  atom : @ffi.Js,
  a : @ffi.Js,
  b : @ffi.Js,
) -> Bool =
  #| (atom, a, b) => typeof atom.equals === "function" ? Boolean(atom.equals(a, b)) : Object.is(a, b)

///|
extern "js" fn ffi_reg_node_count(reg : @ffi.Js) -> @ffi.Js =
  #| (r) => r.getNodes().size

///|
extern "js" fn ffi_atom_reset() -> @ffi.Js =
  #| () => Symbol.for("effect/reactivity/atom/Atom/Reset")

///|
extern "js" fn ffi_atom_interrupt() -> @ffi.Js =
  #| () => Symbol.for("effect/reactivity/atom/Atom/Interrupt")

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_atom_fn(
  run : (@ffi.Js, @ffi.Js) -> @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "fn"

///|
extern "js" fn ffi_atom_fn_opts(
  has_initial : Bool,
  initial : @ffi.Js,
  has_concurrent : Bool,
  concurrent : Bool,
) -> @ffi.Js =
  #| (hasInitial, initial, hasConcurrent, concurrent) => {
  #|   const opts = {};
  #|   if (hasInitial) opts.initialValue = initial;
  #|   if (hasConcurrent) opts.concurrent = concurrent;
  #|   return opts;
  #| }

///|
extern "js" fn ffi_atom_initial_value_target(atom : @ffi.Js) -> @ffi.Js =
  #| (a) => a.initialValueTarget

///|
extern "js" fn ffi_atom_label(atom : @ffi.Js) -> @ffi.Js =
  #| (a) => (a && a.label ? [String(a.label[0] ?? ""), String(a.label[1] ?? "")] : undefined)

///|
#module("effect/reactivity/Atom")
extern "js" fn ffi_atom_optimistic(atom : @ffi.Js) -> @ffi.Js = "optimistic"

///|
extern "js" fn ffi_atom_read(atom : @ffi.Js, get : @ffi.Js) -> @ffi.Js =
  #| (a, g) => a.read(g)

///|
extern "js" fn ffi_atom_window_focus_signal() -> @ffi.Js =
  #| () => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   return req("effect/reactivity/Atom").windowFocusSignal;
  #| }

///|
extern "js" fn ffi_atom_ref_prop(ref_ : @ffi.Js, prop : String) -> @ffi.Js =
  #| (r, k) => r.prop(k)

///|
extern "js" fn ffi_reg_batch_phase(kind : Int32) -> @ffi.Js =
  #| (kind) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   const bp = req("effect/reactivity/AtomRegistry").BatchPhase;
  #|   return kind === 0 ? bp.disabled : kind === 1 ? bp.collect : bp.commit;
  #| }

///|
extern "js" fn ffi_reg_batch_state_phase() -> @ffi.Js =
  #| () => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   return req("effect/reactivity/AtomRegistry").batchState.phase;
  #| }

///|
extern "js" fn ffi_reg_batch_state_depth() -> @ffi.Js =
  #| () => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   return req("effect/reactivity/AtomRegistry").batchState.depth;
  #| }

///|
extern "js" fn ffi_reg_batch_state_stale_count() -> @ffi.Js =
  #| () => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   return req("effect/reactivity/AtomRegistry").batchState.stale.length;
  #| }

///|
extern "js" fn ffi_reg_batch_state_notify_count() -> @ffi.Js =
  #| () => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   return req("effect/reactivity/AtomRegistry").batchState.notify.size;
  #| }

///|
#module("effect/reactivity/AtomRegistry")
extern "js" fn ffi_reg_consume_skip_initial_run(ctx : @ffi.Js) -> Bool = "consumeSkipInitialRun"

///|
extern "js" fn ffi_reg_ensure_node(reg : @ffi.Js, atom : @ffi.Js) -> @ffi.Js =
  #| (r, a) => r.ensureNode(a)

///|
extern "js" fn ffi_reg_node_value(node : @ffi.Js) -> @ffi.Js =
  #| (n) => n.value()

///|
extern "js" fn ffi_reg_node_current_state(node : @ffi.Js) -> String =
  #| (n) => String(n.currentState())

///|
extern "js" fn ffi_reg_modify(
  reg : @ffi.Js,
  atom : @ffi.Js,
  f : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js =
  #| (r, a, f) => r.modify(a, f)

///|
extern "js" fn ffi_reg_on_node_added(reg : @ffi.Js) -> @ffi.Js =
  #| (r) => r.onNodeAdded

///|
extern "js" fn ffi_reg_set_on_node_added(
  reg : @ffi.Js,
  has_cb : Bool,
  cb : (@ffi.Js) -> Unit,
) -> Unit =
  #| (r, hasCb, cb) => { r.onNodeAdded = hasCb ? cb : undefined; }

///|
extern "js" fn ffi_reg_on_node_removed(reg : @ffi.Js) -> @ffi.Js =
  #| (r) => r.onNodeRemoved

///|
extern "js" fn ffi_reg_set_on_node_removed(
  reg : @ffi.Js,
  has_cb : Bool,
  cb : (@ffi.Js) -> Unit,
) -> Unit =
  #| (r, hasCb, cb) => { r.onNodeRemoved = hasCb ? cb : undefined; }

///|
extern "js" fn ffi_reg_call_node_cb(cb : @ffi.Js, node : @ffi.Js) -> Unit =
  #| (cb, n) => { cb(n); }

///|
extern "js" fn ffi_reg_preloaded_keys(reg : @ffi.Js) -> @ffi.Js =
  #| (r) => Array.from(r.preloadedSerializable.keys())

///|
extern "js" fn ffi_reg_preloaded_len(keys : @ffi.Js) -> @ffi.Js =
  #| (ks) => ks.length

///|
extern "js" fn ffi_reg_preloaded_key_at(keys : @ffi.Js, idx : Int32) -> String =
  #| (ks, i) => String(ks[i])

///|
extern "js" fn ffi_reg_preloaded_get(reg : @ffi.Js, key : String) -> @ffi.Js =
  #| (r, k) => r.preloadedSerializable.get(k)

///|
extern "js" fn ffi_reg_schedule_node_removal(
  reg : @ffi.Js,
  node : @ffi.Js,
) -> Unit =
  #| (r, n) => { r.scheduleNodeRemoval(n); }

///|
extern "js" fn ffi_reg_scheduler(reg : @ffi.Js) -> @ffi.Js =
  #| (r) => r.scheduler

///|
extern "js" fn ffi_reg_scheduler_async(reg : @ffi.Js) -> @ffi.Js =
  #| (r) => r.schedulerAsync

///|
extern "js" fn ffi_reg_set_serializable(
  reg : @ffi.Js,
  key : String,
  encoded : @ffi.Js,
) -> Unit =
  #| (r, k, v) => { r.setSerializable(k, v); }

///|
extern "js" fn ffi_reactivity_make() -> @ffi.Js =
  #| () => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   return req("effect/reactivity/Reactivity").make;
  #| }
