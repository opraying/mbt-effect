// Hand-written JS FFI declarations for OpenTelemetry.

///|
extern "js" fn ffi_otel_import_tracer_make() -> @ffi.Js =
  #| () => import("@effect/opentelemetry/OtelTracer").then((m) => m.make)
