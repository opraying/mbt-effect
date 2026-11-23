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
    let req = @Http.HttpClientRequest::post("/echo")
      .bearer_token("tok-1")
      .set_url_param("tag", "v4")
      .accept_json()
      .body_json_schema(@Schema.array_of(@Schema.int()), [1, 2])
      .widen()
      .bind(g)
    let res = client.execute(req).widen().bind(g)
    res.json_schema(@Schema.array_of(@Schema.string())).bind(g)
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
    let client = @Http.http_client().bind(g).filter_status_ok()
    client.get("https://api.example.test/missing").bind(g)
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

///|
async test "Http: Headers/UrlParams collections, native Json bodies, basic_auth, and Provided[HttpClient]" {
  let h0 = @Http.Headers::empty()
  assert_eq(h0.is_empty(), true)
  assert_eq(h0.length(), 0)

  let h1 = @Http.Headers::from_pairs([
    ("X-Trace", "abc"),
    ("Accept", "text/plain"),
    ("accept", "application/json"),
  ])
  assert_eq(h1["x-trace"], Some("abc"))
  assert_eq(h1["ACCEPT"], Some("text/plain, application/json"))
  assert_eq(h1.length(), 2)
  assert_eq(h1.is_empty(), false)

  let h2 = @Http.Headers::from_iter(h1.iter2())
  assert_eq(h1, h2)
  assert_true(h1.to_string().has_prefix("Headers("))

  let h3 = h1
    .set_all({ "X-App": "effect", "X-Extra": "1" })
    .merge(@Http.Headers::from_map({ "X-Merged": "yes" }))
    .remove_many(["x-extra", "accept"])
  assert_eq(h3.to_map(), {
    "x-trace": "abc",
    "x-app": "effect",
    "x-merged": "yes",
  })
  assert_eq(h3.iter().collect().length(), 3)

  let p0 = @Http.UrlParams::empty()
  assert_eq(p0.is_empty(), true)
  let p1 = @Http.UrlParams::from_pairs([("tag", "a"), ("tag", "b"), ("p", "1")])
  assert_eq(p1["tag"], Some("a"))
  assert_eq(p1.get_last("tag"), Some("b"))
  assert_eq(p1.get_all("tag"), ["a", "b"])
  assert_eq(p1.has("p"), true)
  assert_eq(p1.has("nope"), false)
  assert_eq(p1.length(), 3)
  assert_eq(@Http.UrlParams::from_iter(p1.iter2()), p1)
  assert_eq(p1.to_string(), "tag=a&tag=b&p=1")
  assert_eq(p1.iter().collect().length(), 3)

  let p2 = p1.remove("tag").set_all({ "p": "2" }).append_all([("q", "x")])
  assert_eq(p2.to_array(), [("p", "2"), ("q", "x")])
  assert_eq(p2.to_map(), { "p": "2", "q": "x" })

  let mock = @Http.HttpClient::make(fn(req) {
    match req.url() {
      "https://api.example.test/json" => {
        let auth = req.headers()["authorization"].unwrap_or("")
        let ct = req.headers()["content-type"].unwrap_or("")
        let page = req.url_params()["page"].unwrap_or("")
        Ok(
          @Http.HttpClientResponse::mock(
            req,
            status=200,
            headers={ "content-type": "application/json" },
            body="{\"auth\":\"\{auth}\",\"ct\":\"\{ct}\",\"page\":\"\{page}\"}",
          ),
        )
      }
      "https://api.example.test/bad-json" =>
        Ok(@Http.HttpClientResponse::mock(req, status=200, body="{broken"))
      u => Err("unexpected: " + u)
    }
  })

  let payload : Json = { "hello": "world", "n": 42 }
  let prog : @Effect.Effect[
    Json,
    @Http.HttpClientError,
    @Effect.Provided[@Http.HttpClient],
  ] = @Effect.gen(g => {
    let client = @Http.http_client().bind(g)
    let req = @Http.HttpClientRequest::post("https://api.example.test/json")
      .basic_auth("user", "pass")
      .set_headers({ "X-Custom": "ok" })
      .set_url_params({ "page": "3" })
      .body_json_value(payload)
    let res = client.execute(req).bind(g)
    res.json_value().bind(g)
  })
  let out = prog.provide_one(mock) |> @Async.wait
  assert_eq(out, {
    "auth": "Basic dXNlcjpwYXNz",
    "ct": "application/json",
    "page": "3",
  })

  let bad_prog : @Effect.Effect[
    Json,
    @Http.HttpClientError,
    @Effect.Provided[@Http.HttpClient],
  ] = @Effect.gen(g => {
    let client = @Http.http_client().bind(g)
    let res = client.get("https://api.example.test/bad-json").bind(g)
    res.json_value().bind(g)
  })
  let decode_reason = try {
    let _ = @Async.wait(bad_prog.provide_one(mock))
    @Http.Unknown
  } catch {
    @Http.HttpClientError(reason~, ..) => reason
    _ => @Http.Unknown
  }
  assert_eq(decode_reason, @Http.Decode)
  assert_eq(
    @Http.HttpClientError(reason=@Http.Decode, message="x"),
    @Http.HttpClientError(reason=@Http.Decode, message="x"),
  )
}

///|
test "Http: Phase 8 labelled optional cookies, Cookies methods, and Map headers" {
  let c_res = @Http.cookies_make_cookie(
    "sid",
    "abc",
    domain="example.com",
    path="/",
    http_only=true,
    secure=true,
  )
  let cookie = match c_res {
    Ok(c) => c
    Err(_) => abort("expected valid cookie")
  }
  let bag = @Http.cookies_from_set_cookie(["theme=dark; Path=/", "lang=en"])
  assert_eq(bag.is_empty(), false)
  assert_eq(bag.get_value("theme"), Some("dark"))
  let bag2 = bag.set_cookie(cookie)
  assert_eq(bag2.get_value("sid"), Some("abc"))
  let bag3 = bag2.remove("lang")
  assert_eq(bag3.get_value("lang"), None)

  let rec_headers = @Http.headers_from_record_unsafe({ "x-k": "v" })
  assert_eq(rec_headers.get("x-k"), Some("v"))
}
