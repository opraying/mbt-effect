// Generated auxiliary types and named string-union enums by scripts/gen-effect.mjs for Observe. Do not edit.

///|
/// - **Extension**: Generated opaque handle for `Observe`.
#external
pub type AnyValue

///|
/// Read the `stringValue` field of `AnyValue`.
///
/// - **Upstream**: `effect/observability/OtlpResource.AnyValue.stringValue`
/// - **TS Signature**: `stringValue?: string | null | undefined`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/observability/OtlpResource#AnyValue
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/observability/OtlpResource.ts#L262
pub fn AnyValue::string_value(self : AnyValue) -> String? {
  let _jo0 = ffi_get_any_value_string_value(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `boolValue` field of `AnyValue`.
///
/// - **Upstream**: `effect/observability/OtlpResource.AnyValue.boolValue`
/// - **TS Signature**: `boolValue?: boolean | null | undefined`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/observability/OtlpResource#AnyValue
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/observability/OtlpResource.ts#L264
pub fn AnyValue::bool_value(self : AnyValue) -> Bool? {
  let _jb0 = ffi_get_any_value_bool_value(self)
  if @ffi.ffi_is_nullish(_jb0) {
    None
  } else {
    Some(@ffi.ffi_to_bool(_jb0))
  }
}

///|
/// Read the `doubleValue` field of `AnyValue`.
///
/// - **Upstream**: `effect/observability/OtlpResource.AnyValue.doubleValue`
/// - **TS Signature**: `doubleValue?: number | null | undefined`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/observability/OtlpResource#AnyValue
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/observability/OtlpResource.ts#L268
pub fn AnyValue::double_value(self : AnyValue) -> Double? {
  let _jo0 = ffi_get_any_value_double_value(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `bytesValue` field of `AnyValue`.
///
/// - **Upstream**: `effect/observability/OtlpResource.AnyValue.bytesValue`
/// - **TS Signature**: `bytesValue?: Uint8Array<ArrayBufferLike> | undefined`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/observability/OtlpResource#AnyValue
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/observability/OtlpResource.ts#L274
pub fn AnyValue::bytes_value(self : AnyValue) -> Bytes? {
  let _jo0 = ffi_get_any_value_bytes_value(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `Observe`.
#external
pub type Attributes

///|
/// - **Extension**: Generated opaque handle for `Observe`.
#external
pub type ExternalSpan

///|
/// Read the `_tag` field of `ExternalSpan`.
///
/// - **Upstream**: `effect/Tracer.ExternalSpan._tag`
/// - **TS Signature**: `_tag: "ExternalSpan"`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Tracer#ExternalSpan
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Tracer.ts#L208
pub fn ExternalSpan::tag(self : ExternalSpan) -> String {
  ffi_get_external_span_tag(self)
}

///|
/// Read the `spanId` field of `ExternalSpan`.
///
/// - **Upstream**: `effect/Tracer.ExternalSpan.spanId`
/// - **TS Signature**: `spanId: string`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Tracer#ExternalSpan
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Tracer.ts#L209
pub fn ExternalSpan::span_id(self : ExternalSpan) -> String {
  ffi_get_external_span_span_id(self)
}

///|
/// Read the `traceId` field of `ExternalSpan`.
///
/// - **Upstream**: `effect/Tracer.ExternalSpan.traceId`
/// - **TS Signature**: `traceId: string`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Tracer#ExternalSpan
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Tracer.ts#L210
pub fn ExternalSpan::trace_id(self : ExternalSpan) -> String {
  ffi_get_external_span_trace_id(self)
}

///|
/// Read the `sampled` field of `ExternalSpan`.
///
/// - **Upstream**: `effect/Tracer.ExternalSpan.sampled`
/// - **TS Signature**: `sampled: boolean`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Tracer#ExternalSpan
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Tracer.ts#L211
pub fn ExternalSpan::sampled(self : ExternalSpan) -> Bool {
  @ffi.ffi_to_bool(ffi_get_external_span_sampled(self))
}

///|
/// Read the `annotations` field of `ExternalSpan`.
///
/// - **Upstream**: `effect/Tracer.ExternalSpan.annotations`
/// - **TS Signature**: `annotations: Context<never>`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Tracer#ExternalSpan
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Tracer.ts#L212
pub fn ExternalSpan::annotations(self : ExternalSpan) -> @Effect.Context {
  ffi_get_external_span_annotations(self).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Observe`.
#external
pub type Hooks

///|
/// - **Extension**: Generated opaque handle for `Observe`.
#external
pub type KeyValue

///|
/// Read the `key` field of `KeyValue`.
///
/// - **Upstream**: `effect/observability/OtlpResource.KeyValue.key`
/// - **TS Signature**: `key: string`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/observability/OtlpResource#KeyValue
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/observability/OtlpResource.ts#L248
pub fn KeyValue::key(self : KeyValue) -> String {
  ffi_get_key_value_key(self)
}

///|
/// Read the `value` field of `KeyValue`.
///
/// - **Upstream**: `effect/observability/OtlpResource.KeyValue.value`
/// - **TS Signature**: `value: AnyValue`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/observability/OtlpResource#KeyValue
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/observability/OtlpResource.ts#L250
pub fn KeyValue::value(self : KeyValue) -> AnyValue {
  ffi_get_key_value_value(self)
}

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
/// Read the `attributes` field of `Resource`.
///
/// - **Upstream**: `effect/observability/OtlpResource.Resource.attributes`
/// - **TS Signature**: `attributes: KeyValue[]`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/observability/OtlpResource#Resource
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/observability/OtlpResource.ts#L27
pub fn Resource::attributes(self : Resource) -> Array[KeyValue] {
  let _ja0 : FixedArray[KeyValue] = ffi_get_resource_attributes(self).cast()
  Array::from_fixed_array(_ja0)
}

///|
/// Read the `droppedAttributesCount` field of `Resource`.
///
/// - **Upstream**: `effect/observability/OtlpResource.Resource.droppedAttributesCount`
/// - **TS Signature**: `droppedAttributesCount: number`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/observability/OtlpResource#Resource
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/observability/OtlpResource.ts#L29
pub fn Resource::dropped_attributes_count(self : Resource) -> Int32 {
  @ffi.ffi_to_int32(ffi_get_resource_dropped_attributes_count(self))
}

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
