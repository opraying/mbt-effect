///|
struct HttpEnv {
  http : @Effect.Provided[@Http.HttpClient]
}

///|
impl @Http.HasHttpClient for HttpEnv with fn http_client_cap(self) {
  self.http
}

///|
fn[E] http_env(
  client : @Http.HttpClient,
) -> @Effect.Layer[HttpEnv, E, @Effect.NoEnv] {
  @Http.layer(client).prove(fn(http) { HttpEnv::{ http, } })
}

///|
async test "Http: Request builders, Headers, UrlParams, Schema JSON body, and status filtering" {
  let mock = @Http.HttpClient::make(fn(req) {
    match req.url() {
      "https://api.example.test/echo" => {
        let auth = req.headers().get("authorization").unwrap_or("none")
        let q = req.url_params().get_first("tag").unwrap_or("none")
        Ok(
          @Http.HttpClientResponse::mock(
            req,
            status=200,
            headers={ "content-type": "application/json" },
            body="[\"\{req.method_()}\",\"\{auth}\",\"\{q}\"]",
          ),
        )
      }
      "https://api.example.test/missing" =>
        Ok(@Http.HttpClientResponse::mock(req, status=404, body="not found"))
      other => Err("offline: " + other)
    }
  })

  let prog : @Effect.Effect[Array[String], Error, HttpEnv] = @Effect.gen(g => {
    let client = g
      .bind(@Http.http_client())
      .filter_status_ok()
      .map_request(fn(r) { r.prepend_url("https://api.example.test") })
    let req = g.bind(
      @Http.HttpClientRequest::post("/echo")
      .bearer_token("tok-1")
      .set_url_param("tag", "v4")
      .accept_json()
      .body_json_schema(@Schema.array_of(@Schema.int()), [1, 2])
      .widen(),
    )
    let res = g.bind(client.execute(req).widen())
    g.bind(res.json_schema(@Schema.array_of(@Schema.string())))
  })
  assert_eq(prog.provide_layer(http_env(mock)) |> @Async.wait, [
    "POST", "Bearer tok-1", "v4",
  ])

  // 404 triggers StatusCode(404) when filter_status_ok is active
  let check_404 : @Effect.Effect[
    @Http.HttpClientResponse,
    @Http.HttpClientError,
    HttpEnv,
  ] = @Effect.gen(g => {
    let client = g.bind(@Http.http_client()).filter_status_ok()
    g.bind(client.get("https://api.example.test/missing"))
  })
  let status_err = try {
    let _ = @Async.wait(check_404.provide_layer(http_env(mock)))
    0
  } catch {
    @Http.HttpClientError(reason=@Http.StatusCode(code), ..) => code
    _ => -1
  }
  assert_eq(status_err, 404)
}
