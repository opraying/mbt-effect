// ---- Practical Constructors for High-Value Upstream References ------------------

///|
/// Construct a `CurrentLogAnnotations` value from a MoonBit `Map[String, Json]`
/// (`ReadonlyRecord<string, unknown>` in Effect).
///
/// - **Extension**: MoonBit upstream `Context.Reference` constructor in `opraying/effect/Effect`.
pub fn CurrentLogAnnotations::from_map(
  entries : Map[String, Json],
) -> CurrentLogAnnotations {
  @ffi.ffi_map_to_record(entries, @ffi.ffi_json_to_js).cast()
}

///|
/// Construct a `TracerSpanAnnotations` value from a MoonBit `Map[String, Json]`
/// (`ReadonlyRecord<string, unknown>` in Effect).
///
/// - **Extension**: MoonBit upstream `Context.Reference` constructor in `opraying/effect/Effect`.
pub fn TracerSpanAnnotations::from_map(
  entries : Map[String, Json],
) -> TracerSpanAnnotations {
  @ffi.ffi_map_to_record(entries, @ffi.ffi_json_to_js).cast()
}

///|
/// Construct a `CurrentLogSpans` value from `(label, timestamp_millis)` pairs
/// (`ReadonlyArray<[label: string, timestamp: number]>` in Effect).
///
/// - **Extension**: MoonBit upstream `Context.Reference` constructor in `opraying/effect/Effect`.
pub fn CurrentLogSpans::from_pairs(
  spans : ArrayView[(String, Double)],
) -> CurrentLogSpans {
  let out : FixedArray[@ffi.Js] = FixedArray::makei(spans.length(), fn(i) {
    let (label, ts) = spans[i]
    @ffi.ffi_pair(@ffi.js(label), @ffi.js(ts))
  })
  @ffi.js(out).cast()
}

///|
fn make_mixed_scheduler(mode : String) -> Scheduler {
  let raw_default = @ffi.ffi_exit_payload(
    @ffi.ffi_run_sync_exit(
      @ffi.ffi_with_fiber_succeed(@ffi.ffi_fiber_scheduler),
    ),
  )
  @ffi.ffi_scheduler_new_from_default(raw_default, mode).cast()
}

///|
/// Construct an Effect `MixedScheduler` (`"async"` or `"sync"`).
///
/// - **Upstream**: `effect/Scheduler.MixedScheduler`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Scheduler#MixedScheduler
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Scheduler.ts#L109
pub fn Scheduler::make_mixed(execution_mode~ : String = "async") -> Scheduler {
  make_mixed_scheduler(execution_mode)
}

///|
/// Construct a synchronous Effect `MixedScheduler` (`new MixedScheduler("sync")`).
///
/// - **Extension**: MoonBit upstream `Context.Reference` constructor in `opraying/effect/Effect`.
pub fn Scheduler::make_sync() -> Scheduler {
  make_mixed_scheduler("sync")
}

///|
/// Construct an asynchronous Effect `MixedScheduler` (`new MixedScheduler("async")`).
///
/// - **Extension**: MoonBit upstream `Context.Reference` constructor in `opraying/effect/Effect`.
pub fn Scheduler::make_async() -> Scheduler {
  make_mixed_scheduler("async")
}
