///|
/// Combined OTLP HTTP/JSON telemetry exporter layer for logs, metrics, and traces
/// (`effect/observability/Otlp.layerJson`), providing `Flusher` and requiring
/// `@Http.HasHttpClient` in `RIn`.
///
/// - **Upstream**: `effect/observability/Otlp.layerJson` (`v4.1.5`)
pub fn[E, RIn : @Http.HasHttpClient] otlp_json_layer(
  base_url~ : String,
  service_name? : String,
  service_version? : String,
  headers? : Map[String, String],
) -> @Effect.Layer[@Effect.Provided[Flusher], E, RIn] {
  let _h : (RIn) -> @Effect.Provided[@Http.HttpClient] = @Http.HasHttpClient::http_client_cap
  ignore(_h)
  let pairs : Array[@ffi.Js] = []
  let has_headers = match headers {
    Some(m) => {
      for k, v in m {
        pairs.push(@ffi.ffi_pair(@ffi.js(k), @ffi.js(v)))
      }
      true
    }
    None => false
  }
  @Effect.unsafe_layer_from_js(
    ffi_otlp_layer_json(
      ffi_otlp_opts(
        base_url,
        service_name,
        service_version,
        FixedArray::from_array(pairs),
        has_headers,
      ),
    ),
  )
}

///|
/// Drain all buffered telemetry exporters registered with this `Flusher`.
///
/// - **Upstream**: `effect/observability/OtlpExporter.Flusher.flush`
pub fn[E, R] Flusher::flush(self : Flusher) -> @Effect.Effect[Unit, E, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(ffi_flusher_flush(@ffi.js(self)), fn(_) { @ffi.js(()) }),
  )
}

///|
/// Build an `@Http.RouterLayer` mounting the OTLP HTTP proxy routes (`OtlpProxy.layer`),
/// requiring `@Http.HasHttpClient` in `RIn`. Mount via `@Http.serve_router_layer`.
///
/// - **Upstream**: `effect/observability/OtlpProxy.layer`
pub fn[E, RIn : @Http.HasHttpClient] otlp_proxy_router_layer(
  base_url~ : String,
  prefix? : String,
  headers? : Map[String, String],
) -> @Http.RouterLayer[E, RIn] {
  let _h : (RIn) -> @Effect.Provided[@Http.HttpClient] = @Http.HasHttpClient::http_client_cap
  ignore(_h)
  let pairs : Array[@ffi.Js] = []
  let has_headers = match headers {
    Some(m) => {
      for k, v in m {
        pairs.push(@ffi.ffi_pair(@ffi.js(k), @ffi.js(v)))
      }
      true
    }
    None => false
  }
  @Http.RouterLayer::from_layer_unchecked(
    @Effect.unsafe_layer_from_js(
      ffi_otlp_proxy_layer_curated(
        ffi_otlp_proxy_opts(
          base_url,
          prefix,
          FixedArray::from_array(pairs),
          has_headers,
        ),
      ),
    ),
  )
}

///|
/// Build an `@Http.RouterLayer` serving Prometheus metrics over HTTP
/// (`PrometheusMetrics.layerHttp`, defaulting to `GET /metrics`).
/// Mount via `@Http.serve_router_layer`.
///
/// - **Upstream**: `effect/observability/PrometheusMetrics.layerHttp`
pub fn[E, RIn] prometheus_metrics_router_layer(
  path? : String,
  prefix? : String,
) -> @Http.RouterLayer[E, RIn] {
  @Http.RouterLayer::from_layer_unchecked(
    @Effect.unsafe_layer_from_js(
      ffi_prometheus_layer_http_curated(ffi_prometheus_http_opts(path, prefix)),
    ),
  )
}
