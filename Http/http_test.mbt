///|
struct ServerAndClientEnv {
  server : @Effect.Provided[@Http.HttpServer]
  http : @Effect.Provided[@Http.HttpClient]
}

///|
fn make_server_and_client_env(
  server : @Effect.Provided[@Http.HttpServer],
  http : @Effect.Provided[@Http.HttpClient],
) -> ServerAndClientEnv {
  ServerAndClientEnv::{ server, http, }
}

///|
impl @Http.HasHttpServer for ServerAndClientEnv with fn http_server_cap(self) {
  self.server
}

///|
impl @Http.HasHttpClient for ServerAndClientEnv with fn http_client_cap(self) {
  self.http
}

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

///|
test "Http: HttpClientRequest empty, hash, body, and HttpClientResponse cookies and request" {
  let empty = @Http.HttpClientRequest::empty()
  assert_eq(empty.method_(), "GET")
  assert_eq(empty.url(), "")
  assert_eq(empty.hash(), None)
  assert_eq(empty.body().content_type(), None)

  let req = empty.set_hash("frag").body_text("hello", content_type="text/plain")
  assert_eq(req.hash(), Some("frag"))
  assert_eq(req.body().content_type(), Some("text/plain"))

  let res = @Http.HttpClientResponse::mock(req, status=200, body="ok")
  assert_eq(res.request().hash(), Some("frag"))
  assert_eq(res.cookies().is_empty(), true)
}

///|
async test "Http: Parity completion - Cookies, Headers, HttpBody, HttpClientError, HttpServerError, Multipart, FindMyWay, HttpMethod, UrlParams" {
  // Cookies.empty & CookiesErrorReason
  let empty_cookies = @Http.Cookies::empty()
  assert_eq(empty_cookies.is_empty(), true)
  let c_reason = @Http.CookiesErrorReason::make("InvalidCookieName")
  assert_eq(c_reason.tag(), "InvalidCookieName")
  match @Http.cookies_make_cookie("", "val") {
    Err(ce) => assert_eq(ce.reason().tag(), "InvalidCookieName")
    Ok(_) => abort("expected invalid cookie name error")
  }

  // Headers.HeaderParseErrorReason
  let h_reason = @Http.HeaderParseErrorReason::make("InvalidHttpDate", "bad")
  assert_eq(h_reason.tag(), "InvalidHttpDate")
  assert_eq(h_reason.input(), "bad")
  match @Http.headers_parse_http_date("not-a-date") {
    Err(he) => assert_eq(he.reason().tag(), "InvalidHttpDate")
    Ok(_) => abort("expected invalid http date")
  }

  // FindMyWay.strictConfig
  let cfg = @Http.find_my_way_strict_config()
  assert_eq(cfg.case_sensitive(), Some(true))
  assert_eq(cfg.ignore_trailing_slash(), Some(false))
  let _router = @Http.Router::make_with_config(cfg)

  // HttpBody empty, Empty, Raw, Uint8Array, Stream, HttpBodyError
  let b_empty = @Http.body_empty()
  assert_eq(b_empty.tag(), "Empty")
  assert_eq(@Http.body_new_empty().tag(), "Empty")
  let b_raw = @Http.body_new_raw("raw-data", content_type="text/plain")
  assert_eq(b_raw.tag(), "Raw")
  assert_eq(b_raw.content_type(), Some("text/plain"))
  let b_u8 = @Http.body_new_uint8_array(
    Some(b"abc"),
    "application/octet-stream",
    3.0,
  )
  assert_eq(b_u8.tag(), "Uint8Array")
  assert_eq(b_u8.content_length(), Some(3.0))
  let byte_stream : @Stream.Stream[Bytes, @Effect.NoError, @Effect.NoEnv] = @Stream.Stream::from_array([
      b"hi",
    ],
  )
  let b_stream = @Http.body_new_stream(
    byte_stream,
    "application/octet-stream",
    content_length=2.0,
  )
  assert_eq(b_stream.tag(), "Stream")
  let body_err = @Http.HttpBodyError::make("JsonError")
  assert_eq(body_err.reason_tag(), "JsonError")
  assert_eq(@Http.body_is_http_body_error(body_err), true)

  // HttpClientError classes & redaction helpers
  let req = @Http.HttpClientRequest::get(
    "https://api.example.test/users?token=secret",
  )
  let res = @Http.HttpClientResponse::mock(req, status=422, body="bad")
  assert_true(
    @Http.TransportError::make(req, description="timeout")
    .message()
    .contains("Transport"),
  )
  assert_true(
    @Http.EncodeError::make(req, description="encode")
    .message()
    .contains("Encode"),
  )
  assert_true(
    @Http.InvalidUrlError::make(req, description="url")
    .message()
    .contains("InvalidUrl"),
  )
  assert_true(
    @Http.StatusCodeError::make(req, res, description="422")
    .message()
    .contains("StatusCode"),
  )
  assert_true(
    @Http.DecodeError::make(req, res, description="decode")
    .message()
    .contains("Decode"),
  )
  assert_true(
    @Http.EmptyBodyError::make(req, res, description="empty")
    .message()
    .contains("EmptyBody"),
  )
  let hce_schema = @Http.HttpClientErrorSchema::make("TransportError")
  assert_eq(hce_schema.kind(), "TransportError")
  let hce_from_t = @Http.HttpClientErrorSchema::from_transport(req)
  assert_eq(hce_from_t.kind(), "TransportError")
  assert_true(hce_from_t.message().contains("Transport error"))
  @Http.client_error_add_response_redacted_names(res, ["token"])

  // HttpServerError classes & Respondable symbol
  assert_eq(
    @Http.server_respondable_symbol(),
    "~effect/http/HttpServerRespondable",
  )
  let sreq = @Http.server_request_from_client_request(req)
  let sres = @Http.server_response_empty(status=500)
  let rpe = @Http.RequestParseError::make(sreq, reason="BodyTooLarge")
  let rnf = @Http.RouteNotFound::make(sreq)
  let ie = @Http.InternalError::make(sreq)
  let re = @Http.ResponseError::make(sreq, sres)
  let _se = @Http.ServeError::make("bind failed")
  let rpe_eff : @Effect.Effect[
    @Http.HttpServerResponse,
    @Effect.NoError,
    @Effect.NoEnv,
  ] = rpe.as_respondable().to_response()
  let rnf_eff : @Effect.Effect[
    @Http.HttpServerResponse,
    @Effect.NoError,
    @Effect.NoEnv,
  ] = rnf.as_respondable().to_response()
  let ie_eff : @Effect.Effect[
    @Http.HttpServerResponse,
    @Effect.NoError,
    @Effect.NoEnv,
  ] = ie.as_respondable().to_response()
  let re_eff : @Effect.Effect[
    @Http.HttpServerResponse,
    @Effect.NoError,
    @Effect.NoEnv,
  ] = re.as_respondable().to_response()
  let rpe_resp = rpe_eff |> @Async.wait
  let rnf_resp = rnf_eff |> @Async.wait
  let ie_resp = ie_eff |> @Async.wait
  let re_resp = re_eff |> @Async.wait
  assert_eq(rpe_resp.status(), 413)
  assert_eq(rnf_resp.status(), 404)
  assert_eq(ie_resp.status(), 500)
  assert_eq(re_resp.status(), 500)

  // HttpMethod.all & HttpMethod.allShort
  let all_methods = @Http.method_all()
  assert_eq(all_methods.has("GET"), true)
  assert_eq(all_methods.has("BOGUS"), false)
  assert_eq(all_methods.to_array().length(), 9)
  let short_pairs = @Http.method_all_short()
  assert_eq(short_pairs.length(), 9)
  assert_true(short_pairs[0].0 == @Http.HttpMethod::GET)
  assert_eq(short_pairs[0].1, "get")

  // MultipartErrorReason & Multipart schemas
  let mp_reason = @Http.MultipartErrorReason::make("FileTooLarge")
  assert_eq(mp_reason.tag(), "FileTooLarge")
  let _pfs = @Http.multipart_persisted_file_schema()
  let _fs = @Http.multipart_files_schema()
  let _sfs = @Http.multipart_single_file_schema()

  // UrlParams.params
  let up = @Http.UrlParams::make([
    @Http.UrlParamsParamsItem::from_pair("k1", "v1"),
    @Http.UrlParamsParamsItem::from_pair("k2", "v2"),
  ])
  let items = up.params()
  assert_eq(items.length(), 2)
  assert_eq(items[0].key(), "k1")
  assert_eq(items[0].value_str(), Some("v1"))
}

///|
async test "Http: Parity completion - filterOrElse, IncomingMessage, ClientResponse, ServerRequest, WebHandler, Html, Template, ProblemDetails" {
  // HttpClient::filter_or_else
  let client = @Http.HttpClient::make(fn(req) {
    Ok(@Http.HttpClientResponse::mock(req, status=404, body="missing"))
  }).filter_or_else(fn(res) { res.status() == 200 }, fn(res) {
    @Effect.succeed(
      @Http.HttpClientResponse::mock(res.request(), status=200, body="fallback"),
    )
  })
  let f_res = client.get("https://api.example.test/x") |> @Async.wait
  assert_eq(f_res.status(), 200)
  assert_eq(f_res.text() |> @Async.wait, "fallback")

  // HttpClientResponse::form_data & upgrade (non-101 fails cleanly with StatusCode)
  let fd_req = @Http.HttpClientRequest::get("https://api.example.test/form")
  let fd_res = @Http.HttpClientResponse::mock(
    fd_req,
    status=200,
    headers={ "content-type": "application/x-www-form-urlencoded" },
    body="greeting=hello&name=mbt",
  )
  let fd = fd_res.form_data() |> @Async.wait
  assert_eq(fd.get_string("greeting"), Some("hello"))
  assert_eq(fd.get_string("name"), Some("mbt"))
  let upg_eff : @Effect.Effect[
    @Effect.Exit[@Socket.Socket, @Http.HttpClientError],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = fd_res.upgrade().exit()
  let upg_exit = upg_eff |> @Async.wait
  assert_true(
    upg_exit
    is Failure(Fail(@Http.HttpClientError(reason=@Http.StatusCode(200), ..))),
  )

  // HttpIncomingMessage methods on HttpClientResponse
  let json_res = @Http.HttpClientResponse::mock(
    fd_req,
    status=200,
    headers={ "x-msg": "yes" },
    body="{\"ok\":true,\"n\":7}",
  )
  let msg = json_res.as_incoming_message()
  assert_eq(msg.headers()["x-msg"], Some("yes"))
  assert_eq(msg.remote_address(), None)
  assert_eq(msg.json() |> @Async.wait, { "ok": true, "n": 7 })
  assert_eq(msg.text() |> @Async.wait, "{\"ok\":true,\"n\":7}")
  assert_eq((msg.array_buffer() |> @Async.wait).length(), 17)
  let stream_msg = @Http.HttpClientResponse::mock(
    fd_req,
    status=200,
    body="streamed-body",
  ).as_incoming_message()
  let streamed_chunks = stream_msg.stream().run_collect() |> @Async.wait
  assert_true(streamed_chunks.length() >= 1)

  let urlencoded_msg = @Http.HttpClientResponse::mock(
    fd_req,
    status=200,
    body="a=1&b=two",
  ).as_incoming_message()
  let parsed_up = urlencoded_msg.url_params_body() |> @Async.wait
  assert_eq(parsed_up["b"], Some("two"))

  // HttpServerResponse: setBodyKeepHeaders, html, htmlStream, Template
  let base_resp = @Http.server_response_text("old").set_header("x-keep", "yes")
  let kept_resp = base_resp.set_body_keep_headers(@Http.body_text("new"))
  assert_eq(kept_resp.headers()["x-keep"], Some("yes"))
  assert_eq(kept_resp.body().content_length(), Some(3.0))

  let html_plain = @Http.server_response_html_text("<p>plain</p>")
  assert_eq(html_plain.headers()["content-type"], Some("text/html"))

  let eff_arg = @Http.TemplateArg::from_effect(
    (
      @Effect.succeed("world") :
      @Effect.Effect[String, @Effect.NoError, @Effect.NoEnv]),
  )
  let html_tmpl = @Http.server_response_html(["<h1>", "</h1>"], [eff_arg])
    |> @Async.wait
  assert_eq(html_tmpl.headers()["content-type"], Some("text/html"))
  assert_eq(html_tmpl.body().content_length(), Some(14.0))

  let html_stream_eff : @Effect.Effect[
    @Http.HttpServerResponse,
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @Http.server_response_html_stream(["<div>", "</div>"], [
    @Http.TemplateArg::text("streamed"),
  ])
  let html_stream_resp = html_stream_eff |> @Async.wait
  assert_eq(html_stream_resp.status(), 200)
  assert_eq(html_stream_resp.headers()["content-type"], Some("text/html"))

  let tmpl_s0 = @Http.template_make(["plain-zero"], []) |> @Async.wait
  assert_eq(tmpl_s0, "plain-zero")
  let tmpl_s = @Http.template_make(["a:", ",b:", ""], [
      @Http.TemplateArg::text("1"),
      eff_arg,
    ])
    |> @Async.wait
  assert_eq(tmpl_s, "a:1,b:world")
  let html_zero = @Http.server_response_html(["<br/>"], []) |> @Async.wait
  assert_eq(html_zero.headers()["content-type"], Some("text/html"))
  let html_stream_zero_eff : @Effect.Effect[
    @Http.HttpServerResponse,
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @Http.server_response_html_stream(["<hr/>"], [])
  let html_stream_zero = html_stream_zero_eff |> @Async.wait
  assert_eq(html_stream_zero.status(), 200)
  let tmpl_zero_chunks = @Http.template_stream(["z"], []).run_collect()
    |> @Async.wait
  assert_eq(tmpl_zero_chunks.join(""), "z")
  let stream_arg = @Http.TemplateArg::from_stream(
    (
      @Stream.Stream::from_array(["x", "y"]) :
      @Stream.Stream[String, @Effect.NoError, @Effect.NoEnv]),
  )
  let tmpl_chunks = @Http.template_stream(["[", "]"], [stream_arg]).run_collect()
    |> @Async.wait
  assert_eq(tmpl_chunks.join(""), "[xy]")

  // ProblemDetails
  assert_eq(@Http.problem_details_content_type(), "application/problem+json")
  assert_eq(@Http.problem_details_blank_type(), "about:blank")
  let pd_mock = @Http.HttpClientResponse::mock(
    fd_req,
    status=404,
    body="{\"status\":404,\"title\":\"Not Found\",\"detail\":\"no item\",\"instance\":\"/items/1\"}",
  )
  let decoded_pd = pd_mock.json_schema(@Http.problem_details_schema())
    |> @Async.wait
  assert_eq(decoded_pd.type_(), "about:blank")
  assert_eq(decoded_pd.status(), Some(404))
  assert_eq(decoded_pd.title(), Some("Not Found"))
  assert_eq(decoded_pd.detail(), Some("no item"))
  assert_eq(decoded_pd.instance(), Some("/items/1"))
  let pd_resp = @Http.problem_details_to_response(
    type_="https://example.test/err",
    status=400.0,
    title="Bad",
  )
  assert_eq(pd_resp.status(), 400)
  let _fm = @Http.problem_details_fixed_member("about:blank")
  let _om = @Http.problem_details_optional_member(@Schema.string())

  // HttpEffect.toWebHandler + HttpMiddleware.{logger, tracer} + HttpServerRequest.{cookies, source, multipart_stream, upgrade}
  let app : @Effect.Effect[
    @Http.HttpServerResponse,
    @Effect.NoError,
    @Effect.Provided[@Http.HttpServerRequest],
  ] = @Effect.gen(g => {
    let sreq = @Http.http_server_request().bind(g)
    let sid = sreq.cookies().get("sid").unwrap_or("none")
    let _src = sreq.source()
    @Http.server_response_text("sid=" + sid)
  })
  let wrapped = @Http.middleware_logger(@Http.middleware_tracer(app))
  let handler = @Http.effect_to_web_handler(wrapped)
  let web_req = @Http.Request::make(
    "https://api.example.test/hello",
    headers=@Http.Headers::from_pairs([("cookie", "sid=xyz")]),
  )
  let web_res = handler.invoke(web_req) |> @Async.wait
  assert_eq(web_res.status(), 200)
  assert_eq(web_res.text() |> @Async.wait, "sid=xyz")

  // HttpServerRequest::multipart_stream with multipart/form-data request
  let boundary = "----mbtboundary"
  let mp_payload = "--\{boundary}\r\nContent-Disposition: form-data; name=\"user\"\r\n\r\nalice\r\n--\{boundary}--\r\n"
  let mp_req = @Http.server_request_from_web(
    @Http.Request::make(
      "https://api.example.test/upload",
      method_="POST",
      headers=@Http.Headers::from_pairs([
        ("content-type", "multipart/form-data; boundary=\{boundary}"),
      ]),
      body=mp_payload,
    ),
  )
  let parts = mp_req.multipart_stream().run_collect() |> @Async.wait
  assert_eq(parts.length(), 1)
  assert_eq(@Http.multipart_is_field(parts[0]), true)

  // HttpServerRequest::upgrade fails cleanly into UpstreamError when not an upgrade request
  let upg_srv_eff : @Effect.Effect[
    @Effect.Exit[@Socket.Socket, @Effect.UpstreamError],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = mp_req.upgrade().exit()
  let upg_srv_exit = upg_srv_eff |> @Async.wait
  assert_true(upg_srv_exit is Failure(_))

  // Bad multipart stream fails cleanly into UpstreamError
  let bad_mp_req = @Http.server_request_from_web(
    @Http.Request::make(
      "https://api.example.test/bad-upload",
      method_="POST",
      headers=@Http.Headers::from_pairs([("content-type", "text/plain")]),
      body="not multipart",
    ),
  )
  let bad_mp_eff : @Effect.Effect[
    @Effect.Exit[Array[@Http.Part], @Effect.UpstreamError],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = bad_mp_req.multipart_stream().run_collect().exit()
  let bad_mp_exit = bad_mp_eff |> @Async.wait
  assert_true(bad_mp_exit is Failure(_))

  // Typecheck coverage for HttpServer test-client / address / logAddress & HttpPlatform getters
  ignore(make_server_and_client_env)
  let _typecheck_platform : (@Http.HttpPlatform) -> (String, @Http.Compression) = fn(
    p,
  ) {
    (p.platform(), p.compression())
  }
  let _typecheck_make_tc : () -> @Effect.Effect[
    @Http.HttpClient,
    @Effect.NoError,
    ServerAndClientEnv,
  ] = fn() { @Http.make_test_client() }
  let _typecheck_layer_tc : () -> @Effect.Layer[
    @Effect.Provided[@Http.HttpClient],
    @Effect.NoError,
    ServerAndClientEnv,
  ] = fn() { @Http.layer_test_client() }
  let _typecheck_addr_with : () -> @Effect.Effect[
    String,
    @Effect.NoError,
    @Effect.Provided[@Http.HttpServer],
  ] = fn() { @Http.address_formatted_with(fn(addr) { @Effect.succeed(addr) }) }
  let _typecheck_with_log : (
    @Effect.Layer[
      @Effect.Provided[@Http.HttpServer],
      @Effect.NoError,
      @Effect.NoEnv,
    ],
  ) -> @Effect.Layer[
    @Effect.Provided[@Http.HttpServer],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = fn(l) { @Http.http_server_with_log_address(l) }
  let _typecheck_addr : (@Http.HttpServer) -> @Http.SocketAddress = fn(s) {
    s.address()
  }
  ignore(_typecheck_platform)
  ignore(_typecheck_make_tc)
  ignore(_typecheck_layer_tc)
  ignore(_typecheck_addr_with)
  ignore(_typecheck_with_log)
  ignore(_typecheck_addr)
  assert_eq(@Http.encode_uri_component("team alpha/1"), "team%20alpha%2F1")
  assert_eq(
    @Http.decode_uri_component("team%20alpha%2F1"),
    Some("team alpha/1"),
  )
  assert_eq(@Http.decode_uri_component("%E0%A4%A"), None)
}
