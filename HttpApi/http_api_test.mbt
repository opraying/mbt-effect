///|
struct ItemId {
  id : String
}

///|
struct CreateItem {
  title : String
}

///|
struct Item {
  id : String
  title : String
}

///|
struct ApiHttpEnv {
  http : @Effect.Provided[@Http.HttpClient]
}

///|
impl @Http.HasHttpClient for ApiHttpEnv with fn http_client_cap(self) {
  self.http
}

///|
async test "HttpApi: Schema-backed endpoints, OpenAPI 3.1 generation, and full Web client-server roundtrip" {
  let item_id_schema : @Schema.Schema[ItemId, @Schema.Wire] = @Schema.struct1(
    fn(id) -> ItemId { { id, } },
    @Schema.field("id", @Schema.string(), fn(x) { x.id }),
  )
  let create_schema : @Schema.Schema[CreateItem, @Schema.Wire] = @Schema.struct1(
    fn(title) -> CreateItem { { title, } },
    @Schema.field("title", @Schema.string(), fn(x) { x.title }),
  )
  let item_schema : @Schema.Schema[Item, @Schema.Wire] = @Schema.struct2(
    fn(id, title) -> Item { { id, title, } },
    @Schema.field("id", @Schema.string(), fn(x) { x.id }),
    @Schema.field("title", @Schema.string(), fn(x) { x.title }),
  )

  let get_item = @HttpApi.Endpoint::get(
    "getItem",
    "/items/:id",
    success=item_schema,
  ).with_params(item_id_schema)
  let create_item = @HttpApi.Endpoint::post(
    "createItem",
    "/items",
    success=item_schema,
  ).with_payload(create_schema)

  let group = @HttpApi.ApiGroup::make("items").add(get_item).add(create_item)
  let api = @HttpApi.HttpApi::make("notesApi").add_group(group)

  // OpenAPI 3.1 spec reflects our MoonBit Schema endpoints
  let openapi = api.to_openapi_json()
  assert_true(openapi.contains("\"/items/{id}\""))
  assert_true(openapi.contains("createItem"))

  let grp_layer = api.group_layer("items", [
    get_item.handle(fn(req) {
      let p = req.params()
      @Effect.succeed(Item::{ id: p.id, title: "Found-" + p.id, })
    }),
    create_item.handle(fn(req) {
      let body = req.payload()
      @Effect.succeed(Item::{ id: "new-1", title: body.title, })
    }),
  ])

  let e2e : @Effect.Effect[(String, String), Error, @Effect.ScopeOnly] = @Effect.gen(g => {
      let web_client = api.to_web_client(grp_layer).bind(g)
      let call_both : @Effect.Effect[(String, String), Error, ApiHttpEnv] = @Effect.gen(g2 => {
          let client = @HttpApi.ApiClient::make(
            api,
            base_url="http://local.test",
          ).bind(g2)
          let a = client.call("items", get_item, params={ id: "42", }).bind(g2)
          let b = client
            .call("items", create_item, payload={ title: "MoonBit", })
            .bind(g2)
          (a.title, "\{b.id}:\{b.title}")
        },
      )
      call_both
      .provide_service(web_client, fn(http) -> ApiHttpEnv { { http, } })
      .relax()
      .bind(g)
    },
  )
  assert_eq(e2e.scoped() |> @Async.wait, ("Found-42", "new-1:MoonBit"))
}

///|
priv struct StoreSvc {
  prefix : String
}

///|
impl @Effect.ServiceTag for StoreSvc with fn service_id() {
  "test/HttpApiStoreSvc"
}

///|
priv struct CurrentUser {
  name : String
}

///|
priv suberror ApiErrBody {
  ApiErrBody(code~ : String, detail~ : String)
}

///|
async test "HttpApi: service-ful handle_in, AuthedEndpoint (zero placeholder user), RequestMiddleware, prefix, status, headers, and call_result" {
  let item_schema : @Schema.Schema[Item, @Schema.Wire] = @Schema.object(fn(o) {
    let id = o.req("id", @Schema.string(), x => x.id)
    let title = o.req("title", @Schema.string(), x => x.title)
    fn() { Item::{ id: id(), title: title(), } }
  })
  let err_schema : @Schema.Schema[ApiErrBody, @Schema.Wire] = @Schema.object(fn(
    o,
  ) {
    let code = o.req("code", @Schema.string(), fn(e) {
      let ApiErrBody(code~, ..) = e
      code
    })
    let detail = o.req("detail", @Schema.string(), fn(e) {
      let ApiErrBody(detail~, ..) = e
      detail
    })
    fn() { ApiErrBody(code=code(), detail=detail()) }
  })
  let auth_mw : @HttpApi.AuthMiddleware[CurrentUser, ApiErrBody] = @HttpApi.AuthMiddleware::bearer(
    "test/BearerAuth",
    error=@HttpApi.with_status(err_schema, 401),
  )
  let trace_mw = @HttpApi.RequestMiddleware::infallible("test/TraceMw")

  let whoami = @HttpApi.Endpoint::get("whoami", "/me", success=item_schema)
    .with_error(@HttpApi.with_status(err_schema, 404))
    .auth(auth_mw)
  let ping = @HttpApi.Endpoint::get("ping", "/ping", success=@HttpApi.as_text())

  let users_grp = @HttpApi.ApiGroup::make("users")
    .add_authed(whoami)
    .prefix("/v1")
  let health_grp = @HttpApi.ApiGroup::make("health")
    .add(ping)
    .middleware(trace_mw)
  let api = @HttpApi.HttpApi::make("svcApi")
    .add_group(users_grp)
    .add_group(health_grp)

  // OpenAPI reflects /v1/me prefix and securitySchemes
  let spec = api.to_openapi_json()
  assert_true(spec.contains("\"/v1/me\""))
  assert_true(spec.contains("securitySchemes"))

  let trace_hits : Array[String] = []
  let users_layer : @Effect.Layer[
    @Effect.Provided[@HttpApi.ApiGroupService],
    @Effect.NoError,
    @Effect.Provided[StoreSvc],
  ] = api.group_layer_in("users", [
    whoami.handle_in(fn(req, user) {
      @Effect.gen(g => {
        let store = @Effect.service(fn(r : @Effect.Provided[StoreSvc]) { r }).bind(
          g,
        )
        let x_mode = req.header("x-mode").unwrap_or("normal")
        if x_mode == "missing" {
          @Effect.fail(ApiErrBody(code="NOT_FOUND", detail=user.name)).bind(g)
        }
        Item::{ id: user.name, title: store.prefix + ":" + x_mode, }
      })
    }),
  ])
  let health_layer : @Effect.Layer[
    @Effect.Provided[@HttpApi.ApiGroupService],
    @Effect.NoError,
    @Effect.Provided[StoreSvc],
  ] = api.group_layer_in("health", [
    ping.handle(fn(_) { @Effect.succeed("pong") }).lift(),
  ])
  let auth_layer : @Effect.Layer[
    @Effect.NoEnv,
    @Effect.NoError,
    @Effect.Provided[StoreSvc],
  ] = auth_mw.layer(fn(token) {
    if token == "secret-tok" {
      @Effect.succeed(CurrentUser::{ name: "alice", })
    } else {
      @Effect.fail(ApiErrBody(code="UNAUTH", detail="bad token"))
    }
  })
  let trace_layer : @Effect.Layer[
    @Effect.NoEnv,
    @Effect.NoError,
    @Effect.Provided[StoreSvc],
  ] = trace_mw.before(fn(ctx) {
    @Effect.sync(fn() {
      trace_hits.push(ctx.group_name + ":" + ctx.endpoint_name)
    })
  })
  // Zero placeholder user in deps — only real StoreSvc!
  let deps : @Effect.Layer[
    @Effect.Provided[StoreSvc],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @Effect.Layer::succeed(StoreSvc::{ prefix: "db", })

  let prog : @Effect.Effect[
    (String, String, String, String),
    Error,
    @Effect.ScopeOnly,
  ] = @Effect.gen(g => {
    let web_client = api
      .to_web_client_with([users_layer, health_layer], deps~, middleware_layers=[
        auth_layer, trace_layer,
      ])
      .bind(g)
    let run_calls : @Effect.Effect[
      (String, String, String, String),
      Error,
      ApiHttpEnv,
    ] = @Effect.gen(g2 => {
      // 1. Authenticated client with custom header
      let authed = @HttpApi.ApiClient::make(
        api,
        base_url="http://local.test",
        headers=Map([("authorization", "Bearer secret-tok"), ("x-mode", "fast")]),
      ).bind(g2)
      let me = authed.call("users", whoami.endpoint()).bind(g2)
      let pong = authed.call("health", ping).bind(g2)

      // 2. Domain 404 error decoded losslessly via call_result
      let missing_cli = @HttpApi.ApiClient::make(
        api,
        base_url="http://local.test",
        headers=Map([
          ("authorization", "Bearer secret-tok"),
          ("x-mode", "missing"),
        ]),
      ).bind(g2)
      let r404 = missing_cli.call_result("users", whoami.endpoint()).bind(g2)
      let err_tag = match r404 {
        Err(Domain(ApiErrBody(code~, detail~))) => code + ":" + detail
        _ => "unexpected"
      }

      // 3. Invalid Bearer token rejected by AuthMiddleware with typed ApiErrBody
      let bad_cli = @HttpApi.ApiClient::make(
        api,
        base_url="http://local.test",
        headers=Map([("authorization", "Bearer wrong")]),
      ).bind(g2)
      let r401 = bad_cli.call_result("users", whoami.endpoint()).bind(g2)
      let auth_res = match r401 {
        Err(Domain(ApiErrBody(code~, ..))) => code
        _ => "unexpected"
      }
      (me.id + ":" + me.title, pong, err_tag, auth_res)
    })
    run_calls
    .provide_service(web_client, fn(http) -> ApiHttpEnv { { http, } })
    .relax()
    .bind(g)
  })
  assert_eq(
    prog.scoped() |> @Async.wait,
    ("alice:db:fast", "pong", "NOT_FOUND:alice", "UNAUTH"),
  )
  assert_eq(trace_hits, ["health:ping"])
}

///|
priv struct ObjErrA {
  code : String
  detail : String
}

///|
priv struct ObjErrB {
  num : Int32
}

///|
priv enum SplitApiErr {
  EpFail(code~ : String)
  MwFail(reason~ : String)
}

///|
async test "HttpApi: call_result encodeUnknownSync matches Schema.object errors, rejects mismatched shapes as Unexpected, and falls through to middleware errors" {
  let err_a_schema : @Schema.Schema[ObjErrA, @Schema.Wire] = @Schema.object(fn(
    o,
  ) {
    let code = o.req("code", @Schema.string(), fn(e) { e.code })
    let detail = o.req("detail", @Schema.string(), fn(e) { e.detail })
    fn() { ObjErrA::{ code: code(), detail: detail(), } }
  })
  let err_b_schema : @Schema.Schema[ObjErrB, @Schema.Wire] = @Schema.object(fn(
    o,
  ) {
    let num = o.req("num", @Schema.int32(), fn(e) { e.num })
    fn() { ObjErrB::{ num: num(), } }
  })
  let split_ep_schema : @Schema.Schema[SplitApiErr, @Schema.Wire] = @Schema.object(fn(
      o,
    ) {
      let kind = o.req("kind", @Schema.literal("ep"), fn(e) {
        match e {
          EpFail(..) => "ep"
          MwFail(..) => "mw"
        }
      })
      let code = o.req("code", @Schema.string(), fn(e) {
        match e {
          EpFail(code~) => code
          MwFail(..) => ""
        }
      })
      fn() {
        ignore(kind())
        EpFail(code=code())
      }
    },
  )
  let split_mw_schema : @Schema.Schema[SplitApiErr, @Schema.Wire] = @Schema.object(fn(
      o,
    ) {
      let kind = o.req("kind", @Schema.literal("mw"), fn(e) {
        match e {
          MwFail(..) => "mw"
          EpFail(..) => "ep"
        }
      })
      let reason = o.req("reason", @Schema.string(), fn(e) {
        match e {
          MwFail(reason~) => reason
          EpFail(..) => ""
        }
      })
      fn() {
        ignore(kind())
        MwFail(reason=reason())
      }
    },
  )

  let split_mw : @HttpApi.RequestMiddleware[SplitApiErr] = @HttpApi.RequestMiddleware::make(
    "test/SplitApiMw",
    error=@HttpApi.with_status(split_mw_schema, 403),
  )

  let ep_a = @HttpApi.Endpoint::get("epA", "/obj-a", success=@Schema.string()).with_error(
    @HttpApi.with_status(err_a_schema, 404),
  )
  let ep_b_server = @HttpApi.Endpoint::get(
    "epB",
    "/obj-b",
    success=@Schema.string(),
  ).with_error(@HttpApi.with_status(err_b_schema, 409))
  let ep_b_mismatch = @HttpApi.Endpoint::get(
    "epB",
    "/obj-b",
    success=@Schema.string(),
  ).with_error(@HttpApi.with_status(err_a_schema, 409))
  let ep_split = @HttpApi.Endpoint::get(
      "epSplit",
      "/obj-split",
      success=@Schema.string(),
    )
    .with_error(@HttpApi.with_status(split_ep_schema, 422))
    .middleware(split_mw)

  let grp = @HttpApi.ApiGroup::make("errcheck")
    .add(ep_a)
    .add(ep_b_server)
    .add(ep_split)
  let api = @HttpApi.HttpApi::make("errCheckApi").add_group(grp)

  let mut block_mw = false
  let grp_layer : @Effect.Layer[
    @Effect.Provided[@HttpApi.ApiGroupService],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = api.group_layer("errcheck", [
    ep_a.handle(fn(_) {
      @Effect.fail(ObjErrA::{ code: "E1", detail: "bad-a", })
    }),
    ep_b_server.handle(fn(_) { @Effect.fail(ObjErrB::{ num: 42, }) }),
    ep_split.handle(fn(_) { @Effect.fail(EpFail(code="EP_BAD")) }),
  ])
  let split_mw_layer : @Effect.Layer[
    @Effect.NoEnv,
    @Effect.NoError,
    @Effect.NoEnv,
  ] = split_mw.before(fn(_) {
    if block_mw {
      @Effect.fail(MwFail(reason="mw-denied"))
    } else {
      @Effect.succeed(())
    }
  })
  let empty_deps : @Effect.Layer[@Effect.NoEnv, @Effect.NoError, @Effect.NoEnv] = @Effect.Layer::empty()

  let prog : @Effect.Effect[
    (String, String, String, String),
    Error,
    @Effect.ScopeOnly,
  ] = @Effect.gen(g => {
    let web_client = api
      .to_web_client_with([grp_layer], deps=empty_deps, middleware_layers=[
        split_mw_layer,
      ])
      .bind(g)
    let run_calls : @Effect.Effect[
      (String, String, String, String),
      Error,
      ApiHttpEnv,
    ] = @Effect.gen(g2 => {
      let client = @HttpApi.ApiClient::make(api, base_url="http://local.test").bind(
        g2,
      )
      // (a) Valid Schema.object error matches Domain(...)
      let a_tag = match client.call_result("errcheck", ep_a).bind(g2) {
        Err(@HttpApi.Domain(e)) => e.code + ":" + e.detail
        _ => "wrong"
      }
      // (a) Mismatched shape (ObjErrB checked against ObjErrA schema) -> Unexpected(...)
      let b_tag = match client.call_result("errcheck", ep_b_mismatch).bind(g2) {
        Err(@HttpApi.Unexpected(_)) => "unexpected-ok"
        Err(@HttpApi.Domain(_)) => "mis-cast-domain"
        Err(@HttpApi.Transport(_)) => "wrong-transport"
        Ok(_) => "wrong-ok"
      }
      // (b) Endpoint error schema matches EpFail
      block_mw = false
      let s_ep = match client.call_result("errcheck", ep_split).bind(g2) {
        Err(@HttpApi.Domain(EpFail(code~))) => "ep:" + code
        _ => "wrong-ep"
      }
      // (b) Middleware error matches MwFail cleanly after split_ep_schema fails encodeUnknownSync
      block_mw = true
      let s_mw = match client.call_result("errcheck", ep_split).bind(g2) {
        Err(@HttpApi.Domain(MwFail(reason~))) => "mw:" + reason
        _ => "wrong-mw"
      }
      (a_tag, b_tag, s_ep, s_mw)
    })
    run_calls
    .provide_service(web_client, fn(http) -> ApiHttpEnv { { http, } })
    .relax()
    .bind(g)
  })
  assert_eq(
    prog.scoped() |> @Async.wait,
    ("E1:bad-a", "unexpected-ok", "ep:EP_BAD", "mw:mw-denied"),
  )
}

///|
test "HttpApi: Endpoint, ApiGroup, and HttpApi inspection + add_http_api" {
  let ep_ping = @HttpApi.Endpoint::get(
    "ping",
    "/health",
    success=@Schema.string(),
  )
  let ep_echo = @HttpApi.Endpoint::post(
    "echo",
    "/echo",
    success=@Schema.string(),
  )
  assert_eq(ep_ping.http_method(), "GET")
  assert_eq(ep_ping.path(), "/health")

  let g1 = @HttpApi.ApiGroup::make("sys").add(ep_ping)
  let g2 = @HttpApi.ApiGroup::make("tools").add(ep_echo)
  assert_eq(g1.key(), "effect/http-api/HttpApiGroup/sys")
  assert_eq(g1.top_level(), false)
  assert_eq(g1.endpoint_names(), ["ping"])

  let a1 = @HttpApi.HttpApi::make("a1").add_group(g1)
  let a2 = @HttpApi.HttpApi::make("a2").add_group(g2)
  let merged = a1.add_http_api(a2)
  assert_eq(merged.group_names(), ["sys", "tools"])
}

///|
priv struct HeaderXToken {
  x_token : String
}

///|
test "HttpApi: annotations, RedactedNames, get_slot_parse_options, HttpApiEndpoint & ApiGroup metadata, ProblemDetails, HttpApiSchema, HttpApiSecurity" {
  let k_ep = @HttpApi.Key::of_id("test/ep-ann")
  let k_grp = @HttpApi.Key::of_id("test/grp-ann")
  let mw = @HttpApi.RequestMiddleware::infallible("test/EpInspectMw")

  let item_id_schema : @Schema.Schema[ItemId, @Schema.Wire] = @Schema.struct1(
    fn(id) -> ItemId { { id, } },
    @Schema.field("id", @Schema.string(), fn(x) { x.id }),
  )
  let create_schema : @Schema.Schema[CreateItem, @Schema.Wire] = @Schema.struct1(
    fn(title) -> CreateItem { { title, } },
    @Schema.field("title", @Schema.string(), fn(x) { x.title }),
  )
  let hdr_schema : @Schema.Schema[HeaderXToken, @Schema.Wire] = @Schema.struct1(
    fn(x_token) -> HeaderXToken { { x_token, } },
    @Schema.field("x-token", @Schema.string(), fn(x) { x.x_token }),
  )

  let ep_get = @HttpApi.Endpoint::get(
    "getItem",
    "/items/:id",
    success=@Schema.string(),
  ).with_params(item_id_schema)
  let ep_post = @HttpApi.Endpoint::post(
      "createItem",
      "/items",
      success=@Schema.string(),
    )
    .with_payload(create_schema)
    .with_error(@Schema.string())
    .with_headers_schema(hdr_schema)
    .middleware_infallible(mw)

  let ep_raw = ep_post.as_http_api_endpoint().annotate(k_ep, "v1")
  let ep_merged = ep_raw.annotate_merge(ep_raw.annotations())
  assert_eq(ep_merged.disable_codecs(), false)
  assert_true(@HttpApi.endpoint_get_error_schemas(ep_merged).length() >= 1)
  assert_true(@HttpApi.endpoint_get_payload_schemas(ep_merged).length() >= 1)
  assert_true(@HttpApi.endpoint_get_success_schemas(ep_merged).length() >= 1)
  assert_true(ep_merged.headers() is Some(_))
  assert_true(ep_merged.middlewares().length() >= 1)
  assert_true(ep_merged.success().length() >= 1)

  let grp = @HttpApi.ApiGroup::make("items")
    .add(ep_get)
    .add(ep_post)
    .annotate(k_grp, 123)
    .annotate_endpoints(k_ep, "e1")
  assert_true(grp.get_endpoint("getItem") is Some(_))
  assert_true(grp.get_endpoint("missing") is None)
  let grp2 = grp
    .annotate_merge(grp.annotations())
    .annotate_endpoints_merge(grp.annotations())
  assert_eq(grp2.name(), "items")

  let rn_val = @HttpApi.RedactedNames::make(
    query=["qSecret"],
    headers=["authorization"],
    params=["id"],
  )
  let api = @HttpApi.HttpApi::make("testApi")
    .add_group(grp2)
    .annotate(@HttpApi.RedactedNames::key(), rn_val)
  let api2 = api.annotate_merge(api.annotations())
  let ep_get_raw = grp2.get_endpoint("getItem").unwrap()
  let rn = @HttpApi.get_endpoint_redacted_names(api2, grp2, ep_get_raw).unwrap()
  assert_eq(rn_val.params(), Some(["id"]))
  assert_eq(rn.query(), Some(["qSecret", "/^qSecret\\[/i"]))
  assert_eq(rn.headers(), Some(["authorization"]))
  assert_true(rn.params() is None)
  assert_eq(@HttpApi.get_endpoint_redacted_params(api2, grp2, ep_get_raw), {
    names: ["id"],
    all: false,
  })
  let spo = @HttpApi.get_slot_parse_options(api2.annotations())
  assert_eq(spo.has_slot("params"), false)

  // ProblemDetails metadata
  assert_eq(@HttpApi.ProblemDetails::error().length(), 2)
  assert_eq(@HttpApi.ProblemDetails::required_for_client(), false)
  assert_true(@HttpApi.ProblemDetails::provides() is None)
  assert_true(@HttpApi.ProblemDetails::requires() is None)
  assert_true(@HttpApi.ProblemDetails::client_error() is None)
  assert_true(@HttpApi.ProblemDetails::security() is None)

  // HttpApiSchema helpers
  let acc = @HttpApi.accepted()
  let acc_ast = @HttpApi.schema_ast(acc)
  let acc_con = @HttpApi.schema_as_constraint(acc)
  assert_eq(@HttpApi.schema_get_status_success(acc_ast), 202)
  assert_eq(@HttpApi.schema_get_status_success_schema(acc_con), 202)

  let err_s = @HttpApi.with_status(@Schema.string(), 422)
  assert_eq(@HttpApi.schema_get_status_error(@HttpApi.schema_ast(err_s)), 422)
  assert_eq(
    @HttpApi.schema_get_status_error_schema(
      @HttpApi.schema_as_constraint(err_s),
    ),
    422,
  )

  let str_ast = @HttpApi.schema_ast(@Schema.string())
  assert_true(
    @HttpApi.schema_get_payload_encoding(str_ast, "POST")
    .content_type()
    .contains("json"),
  )
  assert_true(
    @HttpApi.schema_get_response_encoding(str_ast)
    .content_type()
    .contains("json"),
  )

  let wh = @HttpApi.schema_with_headers(@Schema.string(), hdr_schema)
  let rebuilt_wh = @HttpApi.schema_rebuild_with_headers(
    @HttpApi.schema_as_constraint(@Schema.string()),
    @Schema.string(),
    hdr_schema,
  )
  assert_true(@HttpApi.schema_is_with_headers(wh))
  assert_true(@HttpApi.schema_is_with_headers(rebuilt_wh))
  assert_true(@HttpApi.schema_get_with_headers_annotation(str_ast) is None)
  let _upg = @HttpApi.schema_rebuild_upgrade("websocket", hdr_schema)

  // HttpApiSecurity.basic + AuthMiddleware::as_key
  let _basic = @HttpApi.security_basic()
  let auth_mw : @HttpApi.AuthMiddleware[String, String] = @HttpApi.AuthMiddleware::bearer(
    "test/AuthKeyMw",
    error=@Schema.string(),
  )
  ignore(auth_mw.as_key())
}

///|
async test "HttpApi: middleware_layer_client, client_make_client, builder_endpoint, builder_handler_to_route, and HttpRouter::{make, cors, params, use}" {
  // 1. middleware_layer_client + make_for_client + RequestMiddleware::as_key + client_make_client
  let cli_mw : @HttpApi.RequestMiddleware[String] = @HttpApi.RequestMiddleware::make_for_client(
    "test/ClientHeaderMw",
    error=@Schema.string(),
  )
  let ep_who = @HttpApi.Endpoint::get("who", "/who", success=@Schema.string())
    .with_error(@Schema.string())
    .middleware(cli_mw)
  let grp = @HttpApi.ApiGroup::make("echo").add(ep_who)
  let api = @HttpApi.HttpApi::make("cliMwApi").add_group(grp)

  let srv_mw_layer : @Effect.Layer[
    @Effect.NoEnv,
    @Effect.NoError,
    @Effect.NoEnv,
  ] = cli_mw.before(fn(_ctx) { @Effect.succeed(()) })
  let grp_layer = api.group_layer("echo", [
    ep_who.handle(fn(req) {
      @Effect.succeed(req.header("x-client-mw").unwrap_or("missing"))
    }),
  ])

  let saw_endpoint = Ref("")
  let saw_group = Ref("")
  let cli_mw_layer : @Effect.Layer[@Effect.NoEnv, Error, @Effect.NoEnv] = @HttpApi.middleware_layer_client(
    cli_mw.as_key(),
    fn(opts) {
      ignore(opts.endpoint())
      saw_group.val = opts.group().name()
      opts.next(opts.request().set_header("x-client-mw", "active"))
    },
  )

  // builder_endpoint produces a HttpServerResponse-yielding Effect
  let ep_eff_builder : @Effect.Effect[
    @Effect.Effect[@Http.HttpServerResponse, Error, @Effect.NoEnv],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @HttpApi.builder_endpoint(api, "echo", "who", fn(
    _req : @HttpApi.EndpointRequest[Unit, Unit, Unit],
  ) -> @Effect.Effect[String, @Effect.NoError, @Effect.NoEnv] {
    @Effect.succeed("built")
  }).provide_layer(srv_mw_layer)
  let _ep_built = ep_eff_builder |> @Async.wait

  let empty_deps : @Effect.Layer[@Effect.NoEnv, @Effect.NoError, @Effect.NoEnv] = @Effect.Layer::empty()
  let roundtrip_prog : @Effect.Effect[String, Error, @Effect.ScopeOnly] = @Effect.gen(g => {
      let web_client = api
        .to_web_client_with([grp_layer], deps=empty_deps, middleware_layers=[
          srv_mw_layer,
        ])
        .bind(g)

      let seen_groups : Array[String] = []
      let seen_eps = Ref(0)
      let walk : @Effect.Effect[Unit, Error, ApiHttpEnv] = @HttpApi.client_make_client(
        api,
        base_url="http://local.test",
        on_group=fn(gr) { seen_groups.push(gr.name()) },
        on_endpoint=fn(_ep, _gr) { seen_eps.val = seen_eps.val + 1 },
      )
      walk
      .provide_service(web_client, fn(http) -> ApiHttpEnv { { http, } })
      .relax()
      .bind(g)
      assert_eq(seen_groups, ["echo"])
      assert_eq(seen_eps.val, 1)

      let call_eff : @Effect.Effect[String, Error, ApiHttpEnv] = @Effect.gen(g2 => {
        let cli = @HttpApi.ApiClient::make(api, base_url="http://local.test").bind(
          g2,
        )
        cli.call("echo", ep_who).bind(g2)
      })
      call_eff
      .provide_service(web_client, fn(http) -> ApiHttpEnv { { http, } })
      .provide_layer(cli_mw_layer)
      .relax()
      .bind(g)
    },
  )
  assert_eq(roundtrip_prog.scoped() |> @Async.wait, "active")
  assert_eq(saw_group.val, "echo")
  ignore(saw_endpoint)

  // 2. HttpRouter::{make, cors, params, use} + builder_handler_to_route
  let standalone_router = @HttpApi.HttpRouter::make() |> @Async.wait
  ignore(standalone_router)

  let _preview_resp = @HttpApi.http_router_text_response("ok", status=201)

  let item_id_schema : @Schema.Schema[ItemId, @Schema.Wire] = @Schema.struct1(
    fn(id) -> ItemId { { id, } },
    @Schema.field("id", @Schema.string(), fn(x) { x.id }),
  )
  let r_ep = @HttpApi.Endpoint::get(
    "byId",
    "/users/:id",
    success=@Schema.string(),
  ).with_params(item_id_schema)
  let r_grp = @HttpApi.ApiGroup::make("rgrp").add(r_ep)
  let r_api = @HttpApi.HttpApi::make("rApi").add_group(r_grp)
  let r_handler = @HttpApi.builder_make_handler(r_ep.as_http_api_endpoint(), fn(
    _req : @HttpApi.EndpointRequest[ItemId, Unit, Unit],
  ) -> @Effect.Effect[
    String,
    @Effect.NoError,
    @Effect.Provided[@HttpApi.RouteContext],
  ] {
    @HttpApi.http_router_params().map(fn(m) {
      "param:" + m.get("id").unwrap_or("none")
    })
  })
  let route = @HttpApi.builder_handler_to_route(
    r_api,
    r_grp,
    r_handler,
    r_api.annotations(),
  )
  assert_eq(route.http_method(), "GET")
  assert_eq(route.path(), "/users/:id")

  let use_layer : @Effect.Layer[
    @Effect.NoEnv,
    @Effect.NoError,
    @Effect.Provided[@HttpApi.HttpRouter],
  ] = @HttpApi.http_router_use(fn(router) {
    router.add_all(FixedArray::from_array([route]))
  })
  let cors_layer : @Effect.Layer[
    @Effect.NoEnv,
    @Effect.NoError,
    @Effect.Provided[@HttpApi.HttpRouter],
  ] = @HttpApi.http_router_cors(allowed_origins=["*"])
  let router_layer : @Effect.Layer[
    @Effect.Provided[@HttpApi.HttpRouter],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @HttpApi.http_router_layer()
  let app_layer : @Effect.Layer[
    @Effect.Provided[@HttpApi.HttpRouter],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = use_layer.provide_merge(
    cors_layer.provide_merge(router_layer, fn(_u, r) { r }),
    fn(_u, r) { r },
  )
  let router_prog : @Effect.Effect[String, Error, @Effect.ScopeOnly] = @Effect.gen(g => {
      let web_client = @HttpApi.http_router_to_web_client(app_layer).bind(g)
      let req_eff : @Effect.Effect[String, Error, ApiHttpEnv] = @Effect.gen(g2 => {
        let cli = @HttpApi.ApiClient::make(r_api, base_url="http://local.test").bind(
          g2,
        )
        cli.call("rgrp", r_ep, params={ id: "99", }).bind(g2)
      })
      req_eff
      .provide_service(web_client, fn(http) -> ApiHttpEnv { { http, } })
      .relax()
      .bind(g)
    },
  )
  assert_eq(router_prog.scoped() |> @Async.wait, "param:99")
}
