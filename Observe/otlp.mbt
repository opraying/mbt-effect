///|
/// Combined OTLP HTTP/JSON telemetry exporter layer for logs, metrics, and traces
/// (`effect/observability/Otlp.layerJson`), requiring `@Http.HasHttpClient` in `RIn`.
///
/// - **Upstream**: `effect/observability/Otlp.layerJson` (`v4.1.5`)
pub fn[E, RIn : @Http.HasHttpClient] otlp_json_layer(
  base_url~ : String,
  service_name? : String,
  service_version? : String,
  headers? : Map[String, String],
) -> @Effect.Layer[@Effect.NoEnv, E, RIn] {
  let _h : (RIn) -> @Effect.Provided[@Http.HttpClient] = @Http.HasHttpClient::http_client_cap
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
