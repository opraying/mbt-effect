///|
async test "WS-2 Http: retry_transient, retry_transient_with, filter_status, tap_request, map_request_effect" {
  // 1. retry_transient retries 503 responses and succeeds on the 3rd attempt
  let mut attempts = 0
  let tapped_urls : Array[String] = []
  let flaky_client = @Http.HttpClient::make(fn(req) {
      attempts += 1
      let tag = req.headers().get("x-injected").unwrap_or("none")
      if attempts < 3 {
        Ok(@Http.HttpClientResponse::mock(req, status=503, body="unavailable"))
      } else {
        Ok(@Http.HttpClientResponse::mock(req, status=201, body="ok:\{tag}"))
      }
    })
    .map_request_effect(fn(req) {
      @Effect.succeed(req.set_header("x-injected", "eff"))
    })
    .tap_request(fn(req) { @Effect.sync(fn() { tapped_urls.push(req.url()) }) })
    .filter_status(fn(code) { code == 201 })
    .retry_transient(
      schedule=@Schedule.Schedule::exponential(1),
      times=4,
      retry_on=@Http.RetryOn::ErrorsAndResponses,
    )

  let res = flaky_client.get("https://api.example.test/items") |> @Async.wait
  assert_eq(res.status(), 201)
  assert_eq(res.text() |> @Async.wait, "ok:eff")
  assert_eq(attempts, 3)
  assert_eq(tapped_urls.length(), 3)

  // 2. filter_status rejects non-matching status codes as StatusCode(code)
  let only_204 = @Http.HttpClient::make(fn(req) {
    Ok(@Http.HttpClientResponse::mock(req, status=200, body="ok"))
  }).filter_status(fn(code) { code == 204 })
  let exit_200_eff : @Effect.Effect[
    @Effect.Exit[@Http.HttpClientResponse, @Http.HttpClientError],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = only_204.get("https://api.example.test/no-content").exit()
  let exit_200 = exit_200_eff |> @Async.wait
  assert_true(
    exit_200
    is Failure(Fail(@Http.HttpClientError(reason=@Http.StatusCode(200), ..))),
  )

  // 3. retry_transient_with + while_ decodes HttpClientError before calling predicate
  let mut err_attempts = 0
  let seen_reasons : Array[@Http.HttpErrorReason] = []
  let custom_retry = @Http.HttpClient::make(fn(req) {
      err_attempts += 1
      if err_attempts < 3 {
        Ok(@Http.HttpClientResponse::mock(req, status=418, body="teapot"))
      } else {
        Ok(@Http.HttpClientResponse::mock(req, status=200, body="brewed"))
      }
    })
    .filter_status_ok()
    .retry_transient_with(
      @Schedule.Schedule::recurs(3),
      retry_on=@Http.RetryOn::ErrorsOnly,
      while_=fn(err) {
        let @Http.HttpClientError(reason~, ..) = err
        seen_reasons.push(reason)
        reason == @Http.StatusCode(418)
      },
    )
  let tea_res = custom_retry.get("https://api.example.test/tea") |> @Async.wait
  assert_eq(tea_res.text() |> @Async.wait, "brewed")
  assert_eq(err_attempts, 3)
  assert_eq(seen_reasons, [@Http.StatusCode(418), @Http.StatusCode(418)])
}

///|
async test "Http: HttpClient::as_with and With::with_baggage round-trip" {
  let client = @Http.HttpClient::make(fn(req) {
      Ok(@Http.HttpClientResponse::mock(req, status=200, body="baggage-ok"))
    })
    .as_with()
    .with_baggage()
    .as_client()
  let res = client.get("https://api.example.test/baggage") |> @Async.wait
  assert_eq(res.status(), 200)
  assert_eq(res.text() |> @Async.wait, "baggage-ok")
}
