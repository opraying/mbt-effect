///|
/// Construct a `CurrentLoggers` set (`ReadonlySet<Logger>`) from an
/// `ArrayView[Logger]` for overriding `Logger.CurrentLoggers`.
///
/// - **Extension**: MoonBit upstream `Context.Reference` constructor in `opraying/effect/Observe`.
pub fn CurrentLoggers::from_array(
  loggers : ArrayView[Logger],
) -> CurrentLoggers {
  let xs : FixedArray[@ffi.Js] = FixedArray::makei(loggers.length(), fn(i) {
    @ffi.js(loggers[i])
  })
  @ffi.ffi_set_from_array(xs).cast()
}
