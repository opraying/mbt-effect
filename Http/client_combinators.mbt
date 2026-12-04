// Hand-written typed HttpClient combinators (Phase 10 WS-2 #19-#20).

///|
/// Selects which transient conditions `HttpClient::retry_transient` retries.
#derive(Eq, @debug.Debug)
pub(all) enum RetryOn {
  /// Retry only transient `HttpClientError`s (network/timeout/status errors).
  ErrorsOnly
  /// Retry only transient HTTP responses (e.g. 429, 502, 503, 504).
  ResponseOnly
  /// Retry both transient errors and transient HTTP responses (Effect default).
  ErrorsAndResponses
}

///|
pub extend RetryOn with Eq::{equal, not_equal}

///|
pub extend RetryOn with @debug.Debug::{to_repr}

///|
pub impl Show for RetryOn with fn output(self, logger) {
  match self {
    ErrorsOnly => logger.write_string("errors-only")
    ResponseOnly => logger.write_string("response-only")
    ErrorsAndResponses => logger.write_string("errors-and-responses")
  }
}

///|
pub extend RetryOn with Show::{to_string, output}

///|
fn retry_on_to_js(retry_on : RetryOn?) -> @ffi.Js {
  match retry_on {
    Some(ErrorsOnly) => @ffi.js("errors-only")
    Some(ResponseOnly) => @ffi.js("response-only")
    Some(ErrorsAndResponses) => @ffi.js("errors-and-responses")
    None => @ffi.ffi_undefined()
  }
}

///|
/// Retry transient HTTP errors and/or responses (429/5xx, transport timeouts)
/// honoring `Retry-After` headers (`HttpClient.retryTransient`).
///
/// The optional `while_` predicate receives a decoded MoonBit `HttpClientError`
/// to classify additional errors as transient. Pass `schedule` with a
/// `Duration`-output schedule (e.g. `@Schedule.Schedule::exponential(100)`), or
/// use `HttpClient::retry_transient_with` for schedules with arbitrary outputs.
///
/// - **Upstream**: `effect/http/HttpClient.retryTransient`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpClient#retryTransient
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http/HttpClient.ts
pub fn HttpClient::retry_transient(
  self : HttpClient,
  schedule? : @Schedule.Schedule[
    @Effect.Duration,
    Unit,
    @Effect.NoError,
    @Effect.NoEnv,
  ],
  times? : Int32,
  retry_on? : RetryOn,
  while_? : (HttpClientError) -> Bool,
) -> HttpClient {
  let sched_js = match schedule {
    Some(s) => @ffi.js(s)
    None => @ffi.ffi_undefined()
  }
  let times_js = match times {
    Some(n) => @ffi.js(n)
    None => @ffi.ffi_undefined()
  }
  let while_js = match while_ {
    Some(pred) =>
      @ffi.js(fn(raw_err : @ffi.Js) -> Bool {
        pred(decode_http_error_val(raw_err))
      })
    None => @ffi.ffi_undefined()
  }
  let opts = ffi_hc_retry_transient_opts(
    sched_js,
    times_js,
    retry_on_to_js(retry_on),
    while_js,
  )
  ffi_hc_retry_transient(@ffi.js(self), opts).cast()
}

///|
/// Retry transient HTTP errors and/or responses using a `@Schedule.Schedule`
/// with any output type `Out` (e.g. `@Schedule.Schedule::recurs(3)` or
/// `@Schedule.Schedule::spaced(50)`) (`HttpClient.retryTransient`).
///
/// - **Upstream**: `effect/http/HttpClient.retryTransient`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpClient#retryTransient
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http/HttpClient.ts
pub fn[Out] HttpClient::retry_transient_with(
  self : HttpClient,
  schedule : @Schedule.Schedule[Out, Unit, @Effect.NoError, @Effect.NoEnv],
  times? : Int32,
  retry_on? : RetryOn,
  while_? : (HttpClientError) -> Bool,
) -> HttpClient {
  let times_js = match times {
    Some(n) => @ffi.js(n)
    None => @ffi.ffi_undefined()
  }
  let while_js = match while_ {
    Some(pred) =>
      @ffi.js(fn(raw_err : @ffi.Js) -> Bool {
        pred(decode_http_error_val(raw_err))
      })
    None => @ffi.ffi_undefined()
  }
  let opts = ffi_hc_retry_transient_opts(
    @ffi.js(schedule),
    times_js,
    retry_on_to_js(retry_on),
    while_js,
  )
  ffi_hc_retry_transient(@ffi.js(self), opts).cast()
}

///|
/// Fail responses whose HTTP status code does not satisfy `pred` with a
/// `StatusCode(code)` `HttpClientError` (`HttpClient.filterStatus`).
///
/// - **Upstream**: `effect/http/HttpClient.filterStatus`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpClient#filterStatus
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http/HttpClient.ts
pub fn HttpClient::filter_status(
  self : HttpClient,
  pred : (Int32) -> Bool,
) -> HttpClient {
  ffi_hc_filter_status(@ffi.js(self), fn(status) {
    pred(@ffi.ffi_to_int32(status))
  }).cast()
}

///|
/// Run an effectful observer on every outgoing `HttpClientRequest` before
/// sending it (`HttpClient.tapRequest`).
///
/// Note: a MoonBit `HttpClientError` failed inside `f` travels through the JS
/// client as a MoonBit error object. Downstream MoonBit decoders pass it
/// through unchanged, but `HttpClient::retry_transient`'s built-in JS
/// `isTransientError` predicate will not classify it as transient unless
/// matched explicitly via `while_`.
///
/// - **Upstream**: `effect/http/HttpClient.tapRequest`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpClient#tapRequest
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http/HttpClient.ts
pub fn HttpClient::tap_request(
  self : HttpClient,
  f : (HttpClientRequest) -> @Effect.Effect[
    Unit,
    HttpClientError,
    @Effect.NoEnv,
  ],
) -> HttpClient {
  ffi_hc_tap_request(@ffi.js(self), fn(req) { @ffi.js(f(req.cast())) }).cast()
}

///|
/// Transform every outgoing `HttpClientRequest` effectfully before sending it
/// (`HttpClient.mapRequestEffect`).
///
/// Note: a MoonBit `HttpClientError` failed inside `f` travels through the JS
/// client as a MoonBit error object. Downstream MoonBit decoders pass it
/// through unchanged, but `HttpClient::retry_transient`'s built-in JS
/// `isTransientError` predicate will not classify it as transient unless
/// matched explicitly via `while_`.
///
/// - **Upstream**: `effect/http/HttpClient.mapRequestEffect`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpClient#mapRequestEffect
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http/HttpClient.ts
pub fn HttpClient::map_request_effect(
  self : HttpClient,
  f : (HttpClientRequest) -> @Effect.Effect[
    HttpClientRequest,
    HttpClientError,
    @Effect.NoEnv,
  ],
) -> HttpClient {
  ffi_hc_map_request_effect(@ffi.js(self), fn(req) { @ffi.js(f(req.cast())) }).cast()
}

///|
/// Filter responses with `pred` or run `or_else` when the predicate returns `false`
/// (`HttpClient.filterOrElse`).
///
/// - **Upstream**: `effect/http/HttpClient.filterOrElse`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpClient#filterOrElse
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http/HttpClient.ts
pub fn HttpClient::filter_or_else(
  self : HttpClient,
  pred : (HttpClientResponse) -> Bool,
  or_else : (HttpClientResponse) -> @Effect.Effect[
    HttpClientResponse,
    HttpClientError,
    @Effect.NoEnv,
  ],
) -> HttpClient {
  ffi_hc_filter_or_else(@ffi.js(self), fn(res) { pred(res.cast()) }, fn(res) {
    @ffi.js(or_else(res.cast()))
  }).cast()
}

///|
/// Filter responses on `With` with `pred` or run `or_else` when the predicate
/// returns `false` (`HttpClient.filterOrElse`).
///
/// - **Upstream**: `effect/http/HttpClient.filterOrElse`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http/HttpClient#filterOrElse
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http/HttpClient.ts
pub fn[E, R] With::filter_or_else(
  self : With,
  pred : (HttpClientResponse) -> Bool,
  or_else : (HttpClientResponse) -> @Effect.Effect[HttpClientResponse, E, R],
) -> With {
  ffi_hc_filter_or_else(@ffi.js(self), fn(res) { pred(res.cast()) }, fn(res) {
    @ffi.js(or_else(res.cast()))
  }).cast()
}

///|
/// View an `HttpClient` as its underlying `With` combinator handle (zero-cost
/// identity cast, since `HttpClient` extends `HttpClient.With<HttpClientError>`).
///
/// - **Extension**: Zero-cost subtype view in `opraying/effect/Http`.
pub fn HttpClient::as_with(self : HttpClient) -> With {
  @ffi.js(self).cast()
}

///|
/// Recover an `HttpClient` handle after applying `With` combinators such as
/// `With::with_baggage` or `With::with_cookies_ref`.
///
/// - **Extension**: Zero-cost handle conversion in `opraying/effect/Http`.
pub fn With::as_client(self : With) -> HttpClient {
  @ffi.js(self).cast()
}
