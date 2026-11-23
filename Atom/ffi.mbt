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
