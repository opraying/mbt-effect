// Generated auxiliary types and named string-union enums by scripts/gen-effect.mjs for Observe. Do not edit.

///|
/// - **Extension**: Generated opaque handle for `Observe`.
#external
pub type AnyValue

///|
/// - **Extension**: Generated opaque handle for `Observe`.
#external
pub type Attributes

///|
/// - **Extension**: Generated opaque handle for `Observe`.
#external
pub type ExternalSpan

///|
/// - **Extension**: Generated opaque handle for `Observe`.
#external
pub type Hooks

///|
/// - **Extension**: Generated opaque handle for `Observe`.
#external
pub type KeyValue

///|
/// - **Extension**: Generated opaque handle for `Observe`.
#external
pub type LoggerOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `Observe`.
#external
pub type LogsData

///|
/// Construct a `LogsData` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn LogsData::from_json(json : Json) -> LogsData {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Observe`.
#external
pub type Metric

///|
/// - **Extension**: Generated opaque handle for `Observe`.
#external
pub type MetricOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `Observe`.
#external
pub type MetricsData

///|
/// Construct a `MetricsData` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn MetricsData::from_json(json : Json) -> MetricsData {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Observe`.
#external
pub type Ordering

///|
/// - **Extension**: Generated opaque handle for `Observe`.
#external
pub type OtlpExporterMakeResult

///|
/// - **Extension**: Generated opaque handle for `Observe`.
#external
pub type OtlpExporterOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `Observe`.
#external
pub type OtlpLoggerOptions

///|
/// Construct a `OtlpLoggerOptions` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn OtlpLoggerOptions::from_json(json : Json) -> OtlpLoggerOptions {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Observe`.
#external
pub type OtlpMetricsOptions

///|
/// Construct a `OtlpMetricsOptions` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn OtlpMetricsOptions::from_json(json : Json) -> OtlpMetricsOptions {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Observe`.
#external
pub type OtlpOptions

///|
/// Construct a `OtlpOptions` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn OtlpOptions::from_json(json : Json) -> OtlpOptions {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Observe`.
#external
pub type OtlpProxyMakeResult

///|
/// - **Extension**: Generated opaque handle for `Observe`.
#external
pub type OtlpProxyOptions

///|
/// Construct a `OtlpProxyOptions` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn OtlpProxyOptions::from_json(json : Json) -> OtlpProxyOptions {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Observe`.
#external
pub type OtlpTracerOptions

///|
/// Construct a `OtlpTracerOptions` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn OtlpTracerOptions::from_json(json : Json) -> OtlpTracerOptions {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Observe`.
#external
pub type Registration

///|
/// - **Extension**: Generated opaque handle for `Observe`.
#external
pub type Resource

///|
/// - **Extension**: Generated opaque handle for `Observe`.
#external
pub type Snapshot

///|
/// - **Extension**: Generated opaque handle for `Observe`.
#external
pub type Summary

///|
/// - **Extension**: Generated opaque handle for `Observe`.
#external
pub type TraceData

///|
/// Construct a `TraceData` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn TraceData::from_json(json : Json) -> TraceData {
  @ffi.ffi_json_to_js(json).cast()
}
