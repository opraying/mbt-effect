///|
/// `AtomRegistry`: where the values of atoms live. One per application (or
/// per window, per test).
#external
pub type Registry

///|
/// `schedule_task` is how the registry defers work (removing unobserved
/// atoms, batching): pass the host's frame or task queue. Without it the
/// registry uses the scheduler of Effect.
///
/// - **Upstream**: `effect/reactivity/AtomRegistry.make`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/reactivity/AtomRegistry#make
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/reactivity/AtomRegistry.ts#L133
pub fn Registry::make(schedule_task? : (() -> Unit) -> Unit) -> Registry {
  let options = match schedule_task {
    Some(schedule) => ffi_schedule_options(schedule)
    None => ffi_no_options()
  }
  ffi_registry_make(options).cast()
}

///|
/// - **Upstream**: `effect/reactivity/AtomRegistry.AtomRegistry.get`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/reactivity/AtomRegistry#AtomRegistry
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/reactivity/AtomRegistry.ts#L77
pub fn[A, W] Registry::get(self : Registry, atom : Atom[A, W]) -> A {
  ffi_reg_get(@ffi.js(self), @ffi.js(atom)).cast()
}

///|
/// - **Upstream**: `effect/reactivity/AtomRegistry.AtomRegistry.set`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/reactivity/AtomRegistry#AtomRegistry
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/reactivity/AtomRegistry.ts#L80
pub fn[A, W] Registry::set(
  self : Registry,
  atom : Atom[A, W],
  value : W,
) -> Unit {
  ffi_reg_set(@ffi.js(self), @ffi.js(atom), @ffi.js(value))
}

///|
/// - **Upstream**: `effect/reactivity/AtomRegistry.AtomRegistry.update`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/reactivity/AtomRegistry#AtomRegistry
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/reactivity/AtomRegistry.ts#L84
pub fn[R, W] Registry::update(
  self : Registry,
  atom : Atom[R, W],
  f : (R) -> W,
) -> Unit {
  ffi_reg_update(@ffi.js(self), @ffi.js(atom), fn(a) { @ffi.js(f(a.cast())) })
}

///|
/// `Atom.batch`: the writes made by `f` are seen together. Subscribers
/// and derived atoms run once, after `f`, with every new value.
///
/// Use it also for one write when a derived atom reads the written atom
/// along two paths (`summary` reads `notes` and `visible`, `visible`
/// reads `notes`): outside a batch the registry recomputes dependents one
/// by one, and `summary` would run once with the old `visible`.
///
/// - **Upstream**: `effect/reactivity/Atom.batch`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/reactivity/Atom#batch
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/reactivity/Atom.ts#L2755
pub fn[A] batch(f : () -> A) -> A {
  let mut out : A? = None
  ffi_batch(fn() { out = Some(f()) })
  out.unwrap()
}

///|
/// Call `f` on every change (with `immediate`, also now). Returns the
/// function that ends the subscription.
///
/// - **Upstream**: `effect/reactivity/AtomRegistry.AtomRegistry.subscribe`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/reactivity/AtomRegistry#AtomRegistry
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/reactivity/AtomRegistry.ts#L85
pub fn[A, W] Registry::subscribe(
  self : Registry,
  atom : Atom[A, W],
  f : (A) -> Unit,
  immediate~ : Bool = false,
) -> () -> Unit {
  ffi_reg_subscribe(
    @ffi.js(self),
    @ffi.js(atom),
    fn(a) { f(a.cast()) },
    immediate,
  )
}

///|
/// Keep an atom alive (and its effect running) until the returned function
/// is called.
///
/// - **Upstream**: `effect/reactivity/AtomRegistry.AtomRegistry.mount`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/reactivity/AtomRegistry#AtomRegistry
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/reactivity/AtomRegistry.ts#L78
pub fn[A, W] Registry::mount(self : Registry, atom : Atom[A, W]) -> () -> Unit {
  ffi_reg_mount(@ffi.js(self), @ffi.js(atom))
}

///|
/// Recompute an atom (re-run its effect).
///
/// - **Upstream**: `effect/reactivity/AtomRegistry.AtomRegistry.refresh`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/reactivity/AtomRegistry#AtomRegistry
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/reactivity/AtomRegistry.ts#L79
pub fn[A, W] Registry::refresh(self : Registry, atom : Atom[A, W]) -> Unit {
  ffi_reg_refresh(@ffi.js(self), @ffi.js(atom))
}

///|
/// Drop every value.
///
/// - **Upstream**: `effect/reactivity/AtomRegistry.AtomRegistry.reset`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/reactivity/AtomRegistry#AtomRegistry
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/reactivity/AtomRegistry.ts#L88
pub fn Registry::reset(self : Registry) -> Unit {
  ffi_reg_reset(@ffi.js(self))
}

///|
/// Drop every value and interrupt what runs. The registry is unusable after.
///
/// - **Upstream**: `effect/reactivity/AtomRegistry.AtomRegistry.dispose`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/reactivity/AtomRegistry#AtomRegistry
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/reactivity/AtomRegistry.ts#L89
pub fn Registry::dispose(self : Registry) -> Unit {
  ffi_reg_dispose(@ffi.js(self))
}

///|
/// The registry is the Effect service `AtomRegistry`: its key is found by
/// its id, so no constant of the module is read.
pub impl @Effect.ServiceTag for Registry with fn service_id() {
  "~effect/reactivity/AtomRegistry"
}

///|
pub extend Registry with @Effect.ServiceTag::{service_id}

///|
pub(open) trait HasRegistry {
  fn registry_cap(Self) -> @Effect.Provided[Registry]
}

///|
pub impl HasRegistry for @Effect.Provided[Registry] with fn registry_cap(self) {
  self
}

///|
pub impl[R : HasRegistry] HasRegistry for @Effect.WithScope[R] with fn registry_cap(
  self,
) {
  self.inner.registry_cap()
}

///|
pub impl[R : HasReactivity] HasReactivity for @Effect.WithScope[R] with fn reactivity_cap(
  self,
) {
  self.inner.reactivity_cap()
}

///|
/// The registry of the surrounding environment.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Atom`.
pub fn[E, R : HasRegistry] registry() -> @Effect.Effect[Registry, E, R] {
  @Effect.service(HasRegistry::registry_cap)
}

///|
/// `AtomRegistry.layer`: a fresh registry, disposed with the layer.
///
/// - **Upstream**: `effect/reactivity/AtomRegistry.layerOptions`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/reactivity/AtomRegistry#layerOptions
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/reactivity/AtomRegistry.ts#L174
pub fn[E, RIn] registry_layer() -> @Effect.Layer[
  @Effect.Provided[Registry],
  E,
  RIn,
] {
  @Effect.unsafe_layer_from_js(ffi_registry_layer_options(ffi_no_options()))
}

///|
/// Batch execution phase tracked by `AtomRegistry.BatchPhase`.
#derive(Eq, Debug)
pub(all) enum BatchPhase {
  Disabled
  Collect
  Commit
}

///|
pub extend BatchPhase with Eq::{equal, not_equal}

///|
pub extend BatchPhase with Debug::{to_repr}

///|
pub impl Show for BatchPhase with fn output(self, logger) {
  let s = match self {
    Disabled => "Disabled"
    Collect => "Collect"
    Commit => "Commit"
  }
  logger.write_string(s)
}

///|
pub extend BatchPhase with Show::{to_string, output}

///|
/// Numeric code for a `BatchPhase` from `effect/reactivity/AtomRegistry.BatchPhase`.
///
/// - **Upstream**: `effect/reactivity/AtomRegistry.BatchPhase`
pub fn BatchPhase::to_int32(self : BatchPhase) -> Int32 {
  let kind = match self {
    Disabled => 0
    Collect => 1
    Commit => 2
  }
  @ffi.ffi_to_int32(ffi_reg_batch_phase(kind))
}

///|
fn BatchPhase::from_int32(code : Int32) -> BatchPhase {
  match code {
    1 => Collect
    2 => Commit
    _ => Disabled
  }
}

///|
/// Snapshot of `AtomRegistry.batchState`.
pub(all) struct BatchStateSnapshot {
  phase : BatchPhase
  depth : Int32
  stale_count : Int32
  notify_count : Int32
}

///|
/// Read the current global reactive batch state (`effect/reactivity/AtomRegistry.batchState`).
///
/// - **Upstream**: `effect/reactivity/AtomRegistry.batchState`
pub fn batch_state() -> BatchStateSnapshot {
  let phase = BatchPhase::from_int32(
    @ffi.ffi_to_int32(ffi_reg_batch_state_phase()),
  )
  let depth = @ffi.ffi_to_int32(ffi_reg_batch_state_depth())
  let stale_count = @ffi.ffi_to_int32(ffi_reg_batch_state_stale_count())
  let notify_count = @ffi.ffi_to_int32(ffi_reg_batch_state_notify_count())
  { phase, depth, stale_count, notify_count, }
}

///|
/// Consume the skip-initial-run flag associated with the active `AtomContext` (`Get`)
/// (`effect/reactivity/AtomRegistry.consumeSkipInitialRun`).
///
/// - **Upstream**: `effect/reactivity/AtomRegistry.consumeSkipInitialRun`
pub fn consume_skip_initial_run(get : Get) -> Bool {
  ffi_reg_consume_skip_initial_run(@ffi.js(get))
}

///|
/// A mounted node inside an `AtomRegistry` (`AtomRegistry.Node<A>`).
#external
pub type RegistryNode[A]

///|
/// Read the current value held by `self` (`Node.value()`).
///
/// - **Extension**: Node value accessor for `RegistryNode` in `opraying/effect/Atom`.
pub fn[A] RegistryNode::value(self : RegistryNode[A]) -> A {
  ffi_reg_node_value(@ffi.js(self)).cast()
}

///|
/// Return the lifecycle state string (`"uninitialized"`, `"stale"`, `"valid"`, `"removed"`)
/// of `self` (`Node.currentState()`).
///
/// - **Extension**: Node state accessor for `RegistryNode` in `opraying/effect/Atom`.
pub fn[A] RegistryNode::current_state(self : RegistryNode[A]) -> String {
  ffi_reg_node_current_state(@ffi.js(self))
}

///|
/// Ensure a node exists for `atom` in `self` and return it (`AtomRegistry.ensureNode`).
///
/// - **Upstream**: `effect/reactivity/AtomRegistry.AtomRegistry.ensureNode`
pub fn[A, W] Registry::ensure_node(
  self : Registry,
  atom : Atom[A, W],
) -> RegistryNode[A] {
  ffi_reg_ensure_node(@ffi.js(self), @ffi.js(atom)).cast()
}

///|
/// Atomically update `atom` and return a derived value (`AtomRegistry.modify`).
///
/// - **Upstream**: `effect/reactivity/AtomRegistry.AtomRegistry.modify`
pub fn[R, W, A] Registry::modify(
  self : Registry,
  atom : Atom[R, W],
  f : (R) -> (A, W),
) -> A {
  ffi_reg_modify(@ffi.js(self), @ffi.js(atom), fn(r) {
    let (ret, next_val) = f(r.cast())
    @ffi.ffi_pair(@ffi.js(ret), @ffi.js(next_val))
  }).cast()
}

///|
/// Read the currently registered node-added listener, if any
/// (`AtomRegistry.onNodeAdded`).
///
/// - **Upstream**: `effect/reactivity/AtomRegistry.AtomRegistry.onNodeAdded`
pub fn Registry::on_node_added(
  self : Registry,
) -> ((RegistryNode[AtomHandle]) -> Unit)? {
  let raw = ffi_reg_on_node_added(@ffi.js(self))
  if @ffi.ffi_is_nullish(raw) {
    None
  } else {
    Some(fn(node) { ffi_reg_call_node_cb(raw, @ffi.js(node)) })
  }
}

///|
/// Register or clear the `onNodeAdded` listener on `self`.
///
/// - **Extension**: Setter for `AtomRegistry.onNodeAdded` in `opraying/effect/Atom`.
pub fn Registry::set_on_node_added(
  self : Registry,
  handler : ((RegistryNode[AtomHandle]) -> Unit)?,
) -> Unit {
  match handler {
    Some(cb) =>
      ffi_reg_set_on_node_added(@ffi.js(self), true, fn(node) {
        cb(node.cast())
      })
    None => ffi_reg_set_on_node_added(@ffi.js(self), false, fn(_node) { () })
  }
}

///|
/// Read the currently registered node-removed listener, if any
/// (`AtomRegistry.onNodeRemoved`).
///
/// - **Upstream**: `effect/reactivity/AtomRegistry.AtomRegistry.onNodeRemoved`
pub fn Registry::on_node_removed(
  self : Registry,
) -> ((RegistryNode[AtomHandle]) -> Unit)? {
  let raw = ffi_reg_on_node_removed(@ffi.js(self))
  if @ffi.ffi_is_nullish(raw) {
    None
  } else {
    Some(fn(node) { ffi_reg_call_node_cb(raw, @ffi.js(node)) })
  }
}

///|
/// Register or clear the `onNodeRemoved` listener on `self`.
///
/// - **Extension**: Setter for `AtomRegistry.onNodeRemoved` in `opraying/effect/Atom`.
pub fn Registry::set_on_node_removed(
  self : Registry,
  handler : ((RegistryNode[AtomHandle]) -> Unit)?,
) -> Unit {
  match handler {
    Some(cb) =>
      ffi_reg_set_on_node_removed(@ffi.js(self), true, fn(node) {
        cb(node.cast())
      })
    None => ffi_reg_set_on_node_removed(@ffi.js(self), false, fn(_node) { () })
  }
}

///|
/// Snapshot the preloaded serializable map (`AtomRegistry.preloadedSerializable`).
///
/// - **Upstream**: `effect/reactivity/AtomRegistry.AtomRegistry.preloadedSerializable`
pub fn Registry::preloaded_serializable(self : Registry) -> Map[String, Json] {
  let keys = ffi_reg_preloaded_keys(@ffi.js(self))
  let len = @ffi.ffi_to_int32(ffi_reg_preloaded_len(keys))
  let out : Map[String, Json] = Map([])
  let mut i = 0
  while i < len {
    let k = ffi_reg_preloaded_key_at(keys, i)
    let raw = ffi_reg_preloaded_get(@ffi.js(self), k)
    out[k] = @ffi.ffi_js_to_json(raw)
    i = i + 1
  }
  out
}

///|
/// Schedule idle removal for `node` in `self` (`AtomRegistry.scheduleNodeRemoval`).
///
/// - **Upstream**: `effect/reactivity/AtomRegistry.AtomRegistry.scheduleNodeRemoval`
pub fn[A] Registry::schedule_node_removal(
  self : Registry,
  node : RegistryNode[A],
) -> Unit {
  ffi_reg_schedule_node_removal(@ffi.js(self), @ffi.js(node))
}

///|
/// Synchronous task scheduler used by `self` (`AtomRegistry.scheduler`).
///
/// - **Upstream**: `effect/reactivity/AtomRegistry.AtomRegistry.scheduler`
pub fn Registry::scheduler(self : Registry) -> @Effect.Scheduler {
  ffi_reg_scheduler(@ffi.js(self)).cast()
}

///|
/// Asynchronous task scheduler used by `self` (`AtomRegistry.schedulerAsync`).
///
/// - **Upstream**: `effect/reactivity/AtomRegistry.AtomRegistry.schedulerAsync`
pub fn Registry::scheduler_async(self : Registry) -> @Effect.Scheduler {
  ffi_reg_scheduler_async(@ffi.js(self)).cast()
}

///|
/// Preload a serialized atom payload under `key` (`AtomRegistry.setSerializable`).
///
/// - **Upstream**: `effect/reactivity/AtomRegistry.AtomRegistry.setSerializable`
pub fn Registry::set_serializable(
  self : Registry,
  key : String,
  encoded : Json,
) -> Unit {
  ffi_reg_set_serializable(@ffi.js(self), key, @ffi.ffi_json_to_js(encoded))
}
