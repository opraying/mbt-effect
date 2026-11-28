// Curated pure-MoonBit configuration builders, typed Resource/SDK layers,
// and in-memory SpanProcessor for @effect/opentelemetry.

///|
/// Opaque OpenTelemetry `SpanProcessor` handle accepted by `node_sdk_config` /
/// `node_sdk_service_layer` / `web_sdk_service_layer`.
#external
pub type SpanProcessorHandle

///|
/// Summary of an OpenTelemetry span captured by `in_memory_span_processor()`.
#derive(Eq, Debug)
pub(all) struct RecordedSpan {
  name : String
  trace_id : String
  span_id : String
  parent_span_id : String?
  status_code : Int32
  attributes : Map[String, String]
}

///|
pub extend RecordedSpan with Eq::{equal, not_equal}

///|
pub extend RecordedSpan with Debug::{to_repr}

///|
fn attrs_map_to_js(attributes : Map[String, String]?) -> @ffi.Js {
  match attributes {
    None => @ffi.ffi_undefined()
    Some(m) => {
      let keys : Array[String] = []
      let vals : Array[String] = []
      for k, v in m {
        keys.push(k)
        vals.push(v)
      }
      ffi_otel_attrs_obj(
        FixedArray::from_array(keys),
        FixedArray::from_array(vals),
      )
    }
  }
}

///|
extern "js" fn ffi_otel_attrs_obj(
  keys : FixedArray[String],
  vals : FixedArray[String],
) -> @ffi.Js =
  #| (keys, vals) => {
  #|   const out = {};
  #|   for (let i = 0; i < keys.length; i++) {
  #|     Object.defineProperty(out, keys[i], {
  #|       value: vals[i],
  #|       enumerable: true,
  #|       writable: true,
  #|       configurable: true,
  #|     });
  #|   }
  #|   return out;
  #| }

///|
extern "js" fn ffi_otel_make_config(
  service_name : String,
  service_version : String?,
  attributes : @ffi.Js,
  span_processor : @ffi.Js,
  shutdown_timeout : @ffi.Js,
) -> @ffi.Js =
  #| (serviceName, serviceVersion, attributes, spanProcessor, shutdownTimeout) => {
  #|   const resource = { serviceName };
  #|   if (serviceVersion !== undefined) resource.serviceVersion = serviceVersion;
  #|   if (attributes !== undefined) resource.attributes = attributes;
  #|   const cfg = { resource };
  #|   if (spanProcessor !== undefined) cfg.spanProcessor = spanProcessor;
  #|   if (shutdownTimeout !== undefined) cfg.shutdownTimeout = shutdownTimeout;
  #|   return cfg;
  #| }

///|
extern "js" fn ffi_otel_in_memory_processor() -> @ffi.Js =
  #| () => {
  #|   const spans = [];
  #|   const processor = {
  #|     onStart() {},
  #|     onEnd(span) {
  #|       const ctx = span && typeof span.spanContext === "function" ? span.spanContext() : {};
  #|       const attrs = {};
  #|       if (span && span.attributes && typeof span.attributes === "object") {
  #|         for (const [k, v] of Object.entries(span.attributes)) {
  #|           attrs[k] = String(v);
  #|         }
  #|       }
  #|       const code = span && span.status && typeof span.status.code === "number" ? (span.status.code | 0) : 0;
  #|       spans.push({
  #|         name: String((span && span.name) || ""),
  #|         traceId: String((ctx && ctx.traceId) || ""),
  #|         spanId: String((ctx && ctx.spanId) || ""),
  #|         parentSpanId: (span && span.parentSpanContext && span.parentSpanContext.spanId)
  #|           ? String(span.parentSpanContext.spanId)
  #|           : (span && span.parentSpanId ? String(span.parentSpanId) : undefined),
  #|         statusCode: code,
  #|         attrPairs: Object.entries(attrs),
  #|       });
  #|     },
  #|     forceFlush() { return Promise.resolve(); },
  #|     shutdown() { return Promise.resolve(); },
  #|   };
  #|   return { processor, spans };
  #| }

///|
extern "js" fn ffi_otel_proc_handle(pair : @ffi.Js) -> @ffi.Js =
  #| (p) => p.processor

///|
extern "js" fn ffi_otel_proc_spans(pair : @ffi.Js) -> FixedArray[@ffi.Js] =
  #| (p) => p.spans.slice()

///|
extern "js" fn ffi_otel_span_name(s : @ffi.Js) -> String =
  #| (s) => String(s.name)

///|
extern "js" fn ffi_otel_span_trace_id(s : @ffi.Js) -> String =
  #| (s) => String(s.traceId)

///|
extern "js" fn ffi_otel_span_span_id(s : @ffi.Js) -> String =
  #| (s) => String(s.spanId)

///|
extern "js" fn ffi_otel_span_parent_id(s : @ffi.Js) -> String? =
  #| (s) => (s != null && typeof s.parentSpanId === "string") ? s.parentSpanId : undefined

///|
extern "js" fn ffi_otel_span_status_code(s : @ffi.Js) -> @ffi.Js =
  #| (s) => s.statusCode

///|
extern "js" fn ffi_otel_span_attr_pairs(s : @ffi.Js) -> FixedArray[@ffi.Js] =
  #| (s) => s.attrPairs

///|
extern "js" fn ffi_otel_pair_k(p : @ffi.Js) -> String =
  #| (p) => String(p[0])

///|
extern "js" fn ffi_otel_pair_v(p : @ffi.Js) -> String =
  #| (p) => String(p[1])

///|
extern "js" fn ffi_otel_resource_layer(
  service_name : String,
  service_version : String?,
  attributes : @ffi.Js,
) -> () -> @ffi.Js =
  #| (serviceName, serviceVersion, attributes) => () =>
  #|   import("@effect/opentelemetry/Resource").then((m) => {
  #|     const opts = { serviceName };
  #|     if (serviceVersion !== undefined) opts.serviceVersion = serviceVersion;
  #|     if (attributes !== undefined) opts.attributes = attributes;
  #|     return m.layer(opts);
  #|   })

///|
extern "js" fn ffi_otel_node_sdk_layer(cfg : @ffi.Js) -> () -> @ffi.Js =
  #| (cfg) => () => import("@effect/opentelemetry/NodeSdk").then((m) => m.layer(() => cfg))

///|
extern "js" fn ffi_otel_web_sdk_layer(cfg : @ffi.Js) -> () -> @ffi.Js =
  #| (cfg) => () => import("@effect/opentelemetry/WebSdk").then((m) => m.layer(() => cfg))

///|
/// Create a zero-dependency in-memory `SpanProcessor` together with a snapshot
/// reader `() -> Array[RecordedSpan]` for testing and inspecting Effect spans.
///
/// - **Extension**: Pure-MoonBit OpenTelemetry span collector in `opraying/effect/OpenTelemetry`.
pub fn in_memory_span_processor() -> (
  SpanProcessorHandle,
  () -> Array[RecordedSpan],
) {
  let bag = ffi_otel_in_memory_processor()
  let handle : SpanProcessorHandle = ffi_otel_proc_handle(bag).cast()
  let read = fn() -> Array[RecordedSpan] {
    let raw = ffi_otel_proc_spans(bag)
    Array::makei(raw.length(), fn(i) {
      let s = raw[i]
      let pairs = ffi_otel_span_attr_pairs(s)
      let attrs : Map[String, String] = Map([], capacity=pairs.length())
      for j in 0..<pairs.length() {
        let p = pairs[j]
        attrs[ffi_otel_pair_k(p)] = ffi_otel_pair_v(p)
      }
      RecordedSpan::{
        name: ffi_otel_span_name(s),
        trace_id: ffi_otel_span_trace_id(s),
        span_id: ffi_otel_span_span_id(s),
        parent_span_id: ffi_otel_span_parent_id(s),
        status_code: @ffi.ffi_to_int32(ffi_otel_span_status_code(s)),
        attributes: attrs,
      }
    })
  }
  (handle, read)
}

///|
/// Build a typed OpenTelemetry SDK `Configuration` from pure MoonBit values.
///
/// - **Extension**: Pure-MoonBit SDK configuration builder in `opraying/effect/OpenTelemetry`.
pub fn sdk_config(
  service_name~ : String,
  service_version? : String,
  attributes? : Map[String, String],
  span_processor? : SpanProcessorHandle,
  shutdown_timeout? : @Effect.Duration,
) -> Configuration {
  let sp = match span_processor {
    Some(p) => @ffi.js(p)
    None => @ffi.ffi_undefined()
  }
  let st = match shutdown_timeout {
    Some(d) => @ffi.js(d)
    None => @ffi.ffi_undefined()
  }
  ffi_otel_make_config(
    service_name,
    service_version,
    attrs_map_to_js(attributes),
    sp,
    st,
  ).cast()
}

///|
/// Typed `@effect/opentelemetry/Resource.layer` providing `@Effect.Provided[Resource]`
/// (instead of `NoEnv`). Missing optional `@opentelemetry/*` peers fail cleanly
/// with `@Effect.UpstreamError` rather than dying.
///
/// - **Extension**: Typed OpenTelemetry Resource service layer in `opraying/effect/OpenTelemetry`.
pub fn[RIn] resource_service_layer(
  service_name~ : String,
  service_version? : String,
  attributes? : Map[String, String],
) -> @Effect.Layer[@Effect.Provided[Resource], @Effect.UpstreamError, RIn] {
  @Effect.Layer::unsafe_from_try_promise(
    ffi_otel_resource_layer(
      service_name,
      service_version,
      attrs_map_to_js(attributes),
    ),
  )
}

///|
/// Typed `@effect/opentelemetry/NodeSdk.layer` built from pure MoonBit options
/// and providing `@Effect.Provided[Resource]`. Missing optional `@opentelemetry/*`
/// peers fail cleanly with `@Effect.UpstreamError` rather than dying.
///
/// - **Extension**: Typed OpenTelemetry NodeSdk service layer in `opraying/effect/OpenTelemetry`.
pub fn[RIn] node_sdk_service_layer(
  service_name~ : String,
  service_version? : String,
  attributes? : Map[String, String],
  span_processor? : SpanProcessorHandle,
  shutdown_timeout? : @Effect.Duration,
) -> @Effect.Layer[@Effect.Provided[Resource], @Effect.UpstreamError, RIn] {
  let cfg = sdk_config(
    service_name~,
    service_version?,
    attributes?,
    span_processor?,
    shutdown_timeout?,
  )
  @Effect.Layer::unsafe_from_try_promise(ffi_otel_node_sdk_layer(@ffi.js(cfg)))
}

///|
/// Typed `@effect/opentelemetry/WebSdk.layer` built from pure MoonBit options
/// and providing `@Effect.Provided[Resource]`. Missing optional `@opentelemetry/*`
/// peers fail cleanly with `@Effect.UpstreamError` rather than dying.
///
/// - **Extension**: Typed OpenTelemetry WebSdk service layer in `opraying/effect/OpenTelemetry`.
pub fn[RIn] web_sdk_service_layer(
  service_name~ : String,
  service_version? : String,
  attributes? : Map[String, String],
  span_processor? : SpanProcessorHandle,
  shutdown_timeout? : @Effect.Duration,
) -> @Effect.Layer[@Effect.Provided[Resource], @Effect.UpstreamError, RIn] {
  let cfg = sdk_config(
    service_name~,
    service_version?,
    attributes?,
    span_processor?,
    shutdown_timeout?,
  )
  @Effect.Layer::unsafe_from_try_promise(ffi_otel_web_sdk_layer(@ffi.js(cfg)))
}

///|
extern "js" fn ffi_otel_import_logger_make() -> @ffi.Js =
  #| () => import("@effect/opentelemetry/OtelLogger").then((m) => m.make)

///|
extern "js" fn ffi_otel_import_current_span() -> @ffi.Js =
  #| () => import("@effect/opentelemetry/OtelTracer").then((m) => m.currentOtelSpan)

///|
/// Construct an Effect `@Observe.Logger` routed through the ambient `OtelLoggerProvider`
/// (`@effect/opentelemetry/OtelLogger.make`).
///
/// - **Upstream**: `@effect/opentelemetry/OtelLogger.make`
pub fn[E, R : HasOtelLoggerProvider] otel_logger_make() -> @Effect.Effect[
  @Observe.Logger,
  E,
  R,
] {
  let _cap : (R) -> @Effect.Provided[OtelLoggerProvider] = HasOtelLoggerProvider::otel_logger_provider_cap
  ignore(_cap)
  @Effect.unsafe_from_js(
    @ffi.ffi_flat_map(@ffi.ffi_promise(ffi_otel_import_logger_make), fn(eff) {
      eff
    }),
  )
}

///|
/// Retrieve the active OpenTelemetry span from Effect's current tracer context,
/// failing with `@Effect.NoSuchElementError` if none is attached (`OtelTracer.currentOtelSpan`).
///
/// - **Upstream**: `@effect/opentelemetry/OtelTracer.currentOtelSpan`
pub fn[R] otel_tracer_current_otel_span() -> @Effect.Effect[
  @Schema.Unknown,
  @Effect.NoSuchElementError,
  R,
] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map_error(
      @ffi.ffi_flat_map(@ffi.ffi_promise(ffi_otel_import_current_span), fn(
        eff,
      ) {
        eff
      }),
      fn(e) {
        if @ffi.ffi_is_mbt_error(e) {
          e
        } else {
          @ffi.js(@Effect.NoSuchElementError)
        }
      },
    ),
  )
}

///|
/// Construct an Effect `@Observe.Tracer` backed by the ambient `OtelTracer`
/// service (`@effect/opentelemetry/OtelTracer.make`).
///
/// - **Upstream**: `@effect/opentelemetry/OtelTracer.make`
pub fn[E, R : HasOtelTracer] otel_tracer_make() -> @Effect.Effect[
  @Observe.Tracer,
  E,
  R,
] {
  let _cap : (R) -> @Effect.Provided[OtelTracer] = HasOtelTracer::otel_tracer_cap
  ignore(_cap)
  @Effect.unsafe_from_js(
    @ffi.ffi_flat_map(@ffi.ffi_promise(ffi_otel_import_tracer_make), fn(eff) {
      eff
    }),
  )
}
