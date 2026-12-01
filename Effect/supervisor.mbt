// Typed constructors for `effect/Supervisor`.
// - **Overlay**: builder-values — constructs a runtime `Supervisor` object with MoonBit lifecycle callbacks without exposing raw `@ffi.Js`.

///|
/// Opaque runtime wait target passed to `Supervisor` `on_block` callbacks
/// (a `Deferred`, `Queue`, `Latch`, `Semaphore`, `Fiber`, etc., when the wait
/// can only be completed by the program itself).
///
/// - **Extension**: Typed wrapper for `effect/Supervisor.Supervisor.onBlock` target object.
#external
pub type BlockedOn

///|
extern "js" fn ffi_make_supervisor(
  on_start : (@ffi.Js, @ffi.Js) -> Unit,
  on_end : (@ffi.Js, @ffi.Js) -> Unit,
  on_block : (@ffi.Js, @ffi.Js) -> Unit,
  on_unblock : (@ffi.Js) -> Unit,
) -> Supervisor =
  #| (onStart, onEnd, onBlock, onUnblock) => ({
  #|   onStart: (fiber, parent) => { onStart(fiber, parent); },
  #|   onEnd: (fiber, exit) => { onEnd(fiber, exit); },
  #|   onBlock: (fiber, blockedOn) => { onBlock(fiber, blockedOn); },
  #|   onUnblock: (fiber) => { onUnblock(fiber); },
  #| })

///|
/// Construct a `Supervisor` observing fiber lifecycle hooks (`on_start`,
/// `on_end`, `on_block`, `on_unblock`). Omitted hooks default to no-ops.
///
/// - **Extension**: Typed builder for `effect/Supervisor.Supervisor` in `opraying/effect/Effect`.
pub fn Supervisor::make(
  on_start? : (Fiber[Unit, Error], Fiber[Unit, Error]?) -> Unit,
  on_end? : (Fiber[Unit, Error], ExitRaw) -> Unit,
  on_block? : (Fiber[Unit, Error], BlockedOn?) -> Unit,
  on_unblock? : (Fiber[Unit, Error]) -> Unit,
) -> Supervisor {
  let start_cb : (@ffi.Js, @ffi.Js) -> Unit = match on_start {
    Some(f) =>
      fn(fiber, parent) {
        let p : Fiber[Unit, Error]? = if @ffi.ffi_is_nullish(parent) {
          None
        } else {
          Some(parent.cast())
        }
        f(fiber.cast(), p)
      }
    None => fn(_, _) { () }
  }
  let end_cb : (@ffi.Js, @ffi.Js) -> Unit = match on_end {
    Some(f) => fn(fiber, exit) { f(fiber.cast(), exit.cast()) }
    None => fn(_, _) { () }
  }
  let block_cb : (@ffi.Js, @ffi.Js) -> Unit = match on_block {
    Some(f) =>
      fn(fiber, blocked_on) {
        let b : BlockedOn? = if @ffi.ffi_is_nullish(blocked_on) {
          None
        } else {
          Some(blocked_on.cast())
        }
        f(fiber.cast(), b)
      }
    None => fn(_, _) { () }
  }
  let unblock_cb : (@ffi.Js) -> Unit = match on_unblock {
    Some(f) => fn(fiber) { f(fiber.cast()) }
    None => fn(_) { () }
  }
  ffi_make_supervisor(start_cb, end_cb, block_cb, unblock_cb)
}

///|
/// Construct a no-op `Supervisor` that ignores all fiber lifecycle events.
///
/// - **Extension**: No-op `effect/Supervisor.Supervisor` constructor in `opraying/effect/Effect`.
pub fn Supervisor::noop() -> Supervisor {
  Supervisor::make()
}
