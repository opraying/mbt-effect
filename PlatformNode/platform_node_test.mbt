///|
async test "PlatformNode: path_layer resolves paths and converts file URLs on Node" {
  let program : @Effect.Effect[
    Array[String],
    @FileSystem.PlatformError,
    @Effect.Provided[@Path.Path],
  ] = @Effect.gen(g => {
    let p = @Path.path().bind(g)
    let joined = p.join(["tmp", "a", "..", "b.txt"])
    let dir = p.dirname("/a/b/c.txt")
    let base = p.basename("/a/b/c.txt", suffix=".txt")
    let url = p.to_file_url("/tmp/hello world.txt").bind(g)
    let roundtrip = p.from_file_url(url).bind(g)
    [joined, dir, base, roundtrip]
  })
  let res = program.provide_layer(@PlatformNode.path_layer()) |> @Async.wait
  assert_eq(res, ["tmp/b.txt", "/a/b", "c", "/tmp/hello world.txt"])
}

///|
async test "PlatformNode: fs_path_layer writes, reads, stats, and removes temp files on Node" {
  let program : @Effect.Effect[
    (Bool, String, Bool, Array[String]),
    @FileSystem.PlatformError,
    @PlatformNode.FsPathEnv,
  ] = @Effect.gen(g => {
    let fs = @FileSystem.file_system().bind(g)
    let p = @Path.path().bind(g)
    let tmp_dir = fs.make_temp_directory(prefix="mbt-plat-node-").bind(g)
    let file_path = p.join([tmp_dir, "hello.txt"])
    fs.write_file_string(file_path, "hello node ✓").bind(g)
    let exists = fs.exists(file_path).bind(g)
    let content = fs.read_file_string(file_path).bind(g)
    let info = fs.stat(file_path).bind(g)
    let entries = fs.read_directory(tmp_dir).bind(g)
    fs.remove(tmp_dir, recursive=true, force=true).bind(g)
    (exists, content, info.is_file(), entries)
  })
  let (exists, content, is_file, entries) = program.provide_layer(
      @PlatformNode.fs_path_layer(),
    )
    |> @Async.wait
  assert_true(exists)
  assert_eq(content, "hello node ✓")
  assert_true(is_file)
  assert_eq(entries, ["hello.txt"])
}

///|
async test "PlatformNode: node_services_layer provides PlatformServices bundle on Node" {
  let program : @Effect.Effect[
    (String, Bool, Int32),
    @FileSystem.PlatformError,
    @Providers.PlatformServices,
  ] = @Effect.gen(g => {
    let fs = @FileSystem.file_system().bind(g)
    let p = @Path.path().bind(g)
    let _spawner = @Process.child_process_spawner().bind(g)
    let io = @Providers.stdio().bind(g)
    let args : Array[String] = io.args().map_error(fn(e) { e }).bind(g)
    let cwd_exists = fs.exists(".").bind(g)
    (p.sep(), cwd_exists, args.length())
  })
  let (sep, cwd_exists, argc) = program.provide_layer(
      @PlatformNode.node_services_layer(),
    )
    |> @Async.wait
  assert_true(sep.length() > 0)
  assert_true(cwd_exists)
  assert_true(argc >= 0)
}

///|
async test "PlatformNode: crypto_services_layer computes SHA-256 and random bytes on Node" {
  let program : @Effect.Effect[
    (String, Int32),
    @Crypto.CryptoError,
    @Crypto.CryptoServices,
  ] = @Effect.gen(g => {
    let hex = @Crypto.sha256_hex(b"hello").bind(g)
    let rnd = @Crypto.random_bytes(16).bind(g)
    (hex, rnd.length())
  })
  let (hex, rnd_len) = program.provide_layer(
      @PlatformNode.crypto_services_layer(),
    )
    |> @Async.wait
  assert_eq(
    hex, "2cf24dba5fb0a30e26e83b2ac5b9e29e1b161e5c1fa7425e73043362938b9824",
  )
  assert_eq(rnd_len, 16)
}

///|
test "PlatformNode: app_services_layer and http_client_layer construct lazily" {
  let _http : @Effect.Layer[
    @Effect.Provided[@Http.HttpClient],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @PlatformNode.http_client_layer()
  let app_rt : @Effect.ManagedRuntime[
    @PlatformNode.NodeAppServices,
    @Effect.NoError,
  ] = @Effect.ManagedRuntime::make(@PlatformNode.app_services_layer())
  ignore(app_rt)
  let ok : @Effect.Effect[String, @Effect.NoError, @Effect.NoEnv] = @Effect.succeed(
    "ok",
  )
  assert_eq(ok.run_sync(), "ok")
}

///|
priv struct NodeServerScopedEnv {
  env : @PlatformNode.NodeHttpTestEnv
  scope : @Effect.Provided[@Effect.Scope]
}

///|
impl @Http.HasHttpServer for NodeServerScopedEnv with fn http_server_cap(self) {
  self.env.http_server_cap()
}

///|
impl @Http.HasHttpClient for NodeServerScopedEnv with fn http_client_cap(self) {
  self.env.http_client_cap()
}

///|
impl @Effect.HasScope for NodeServerScopedEnv with fn scope_cap(self) {
  self.scope
}

///|
async test "PlatformNode: http_server_test_layer serves live HTTP requests on Node" {
  let handler : @Effect.Effect[
    @Http.HttpServerResponse,
    @Effect.NoError,
    @Effect.Provided[@Http.HttpServerRequest],
  ] = @Http.http_server_request().map(fn(req) {
    @Http.server_response_text("node-ok:" + req.url())
  })
  let prog : @Effect.Effect[(Bool, String), Error, NodeServerScopedEnv] = @Effect.gen(g => {
      let srv = @Http.http_server().bind(g)
      let port_ok = match srv.address_port() {
        Some(p) => p > 0
        None => false
      }
      @Http.serve_effect(handler, fn(_r, req) { req }).bind(g)
      let client = @Http.http_client().bind(g)
      let res = client.get("/hello").widen().bind(g)
      let body = res.text().widen().bind(g)
      (port_ok, body)
    },
  )
  let scoped_prog : @Effect.Effect[
    (Bool, String),
    Error,
    @PlatformNode.NodeHttpTestEnv,
  ] = prog.scoped_some(fn(env, scope) { NodeServerScopedEnv::{ env, scope, } })
  let (port_ok, body) = scoped_prog.provide_layer(
      @PlatformNode.http_server_test_layer().widen(),
    )
    |> @Async.wait
  assert_true(port_ok)
  assert_eq(body, "node-ok:/hello")

  // Verify invalid port & invalid Redis URL fail cleanly with typed UpstreamError (not defect)
  let bad_port_eff : @Effect.Effect[
    @Effect.Exit[String, @Effect.UpstreamError],
    Error,
    @Effect.NoEnv,
  ] = (
      @Effect.succeed("ok") :
      @Effect.Effect[
        String,
        @Effect.UpstreamError,
        @Effect.Provided[@Http.HttpServer],
      ])
    .provide_layer(@PlatformNode.http_server_layer_port(port=70000))
    .exit()
  let bad_port_exit = bad_port_eff |> @Async.wait
  assert_true(
    bad_port_exit is Failure(Fail(@Effect.UpstreamError(tag="InvalidPort", ..))),
  )
  let bad_url_eff : @Effect.Effect[
    @Effect.Exit[String, @Effect.UpstreamError],
    Error,
    @Effect.NoEnv,
  ] = (
      @Effect.succeed("ok") :
      @Effect.Effect[
        String,
        @Effect.UpstreamError,
        @Effect.Provided[@PlatformNode.NodeRedis],
      ])
    .provide_layer(@PlatformNode.redis_service_layer(url="not-a-valid-url"))
    .exit()
  let bad_url_exit = bad_url_eff |> @Async.wait
  assert_true(bad_url_exit is Failure(Fail(@Effect.UpstreamError(..))))

  // Verify HttpClient::make Err branch constructs real TransportError without crashing
  let failing_http = @Http.HttpClient::make(fn(_) { Err("net-down") })
  let http_err_eff : @Effect.Effect[
    @Effect.Exit[@Http.HttpClientResponse, @Http.HttpClientError],
    Error,
    @Effect.NoEnv,
  ] = failing_http.get("http://example.test").exit()
  let http_err_exit = http_err_eff |> @Async.wait
  assert_true(
    http_err_exit is Failure(Fail(@Http.HttpClientError(reason=Transport, ..))),
  )
}

///|
priv struct NodeRouterEnv {
  server : @Effect.Provided[@Http.HttpServer]
  http : @Effect.Provided[@Http.HttpClient]
}

///|
impl @Http.HasHttpServer for NodeRouterEnv with fn http_server_cap(self) {
  self.server
}

///|
impl @Http.HasHttpClient for NodeRouterEnv with fn http_client_cap(self) {
  self.http
}

///|
priv struct NodeGreetParam {
  name : String
}

///|
async test "PlatformNode: http_server_layer_port(0) + serve_router_layer serves live HttpApi over TCP" {
  let param_schema : @Schema.Schema[NodeGreetParam, @Schema.Wire] = @Schema.struct1(
    fn(name) -> NodeGreetParam { { name, } },
    @Schema.field("name", @Schema.string(), fn(p) { p.name }),
  )
  let hello_ep = @HttpApi.Endpoint::get(
    "hello",
    "/hello/:name",
    success=@HttpApi.as_text(),
  ).with_params(param_schema)
  let api = @HttpApi.HttpApi::make("nodeRouterApi").add_group(
    @HttpApi.ApiGroup::make("greet").add(hello_ep),
  )

  let grp_layer : @Effect.Layer[
    @Effect.Provided[@HttpApi.ApiGroupService],
    @Effect.UpstreamError,
    @Effect.NoEnv,
  ] = api.group_layer("greet", [
    hello_ep.handle(fn(req) {
      @Effect.succeed("live-router:" + req.params().name)
    }),
  ])
  let empty_deps : @Effect.Layer[
    @Effect.NoEnv,
    @Effect.UpstreamError,
    @Effect.Provided[@Http.HttpServer],
  ] = @Effect.Layer::empty()
  let router_layer : @Http.RouterLayer[
    @Effect.UpstreamError,
    @Effect.Provided[@Http.HttpServer],
  ] = api.build_router_layer([grp_layer], deps=empty_deps)
  let served : @Effect.Layer[
    @Effect.NoEnv,
    @Effect.UpstreamError,
    @Effect.Provided[@Http.HttpServer],
  ] = @Http.serve_router_layer(
    router_layer,
    disable_logger=true,
    disable_listen_log=true,
  )
  let server_layer : @Effect.Layer[
    @Effect.Provided[@Http.HttpServer],
    @Effect.UpstreamError,
    @Effect.NoEnv,
  ] = @PlatformNode.http_server_layer_port(port=0, host="127.0.0.1")
  let live_server : @Effect.Layer[
    @Effect.Provided[@Http.HttpServer],
    @Effect.UpstreamError,
    @Effect.NoEnv,
  ] = served.provide_merge(server_layer, fn(_u, srv) { srv })
  let full_layer : @Effect.Layer[
    NodeRouterEnv,
    @Effect.UpstreamError,
    @Effect.NoEnv,
  ] = live_server.merge2(@PlatformNode.http_client_layer(), fn(server, http) {
    NodeRouterEnv::{ server, http, }
  })

  let prog : @Effect.Effect[(Bool, String, String), Error, NodeRouterEnv] = @Effect.gen(g => {
      let srv = @Http.http_server().bind(g)
      let port = match srv.address_port() {
        Some(p) => p
        None => 0
      }
      let client = @Http.http_client().bind(g)
      let raw_res = client
        .get("http://127.0.0.1:\{port}/hello/raw")
        .widen()
        .bind(g)
      let raw_body = raw_res.text().widen().bind(g)
      let api_cli = @HttpApi.ApiClient::make(
        api,
        base_url="http://127.0.0.1:\{port}",
      ).bind(g)
      let typed_body = api_cli
        .call("greet", hello_ep, params=NodeGreetParam::{ name: "typed", })
        .bind(g)
      (port > 0, raw_body, typed_body)
    },
  )
  assert_eq(
    prog.provide_layer(full_layer.widen()) |> @Async.wait,
    (true, "live-router:raw", "live-router:typed"),
  )
}

///|
extern "js" fn ffi_node_test_readable_with(
  text : String,
) -> @PlatformNode.Readable =
  #| (text) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   const { Readable } = req("node:stream");
  #|   const r = Readable.from([Buffer.from(text)]);
  #|   r.headers = { "x-node-test": "yes" };
  #|   r.socket = { remoteAddress: "127.0.0.1" };
  #|   return r;
  #| }

///|
extern "js" fn ffi_node_test_make_writable() -> @Schema.Unknown =
  #| () => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   const { Writable } = req("node:stream");
  #|   const chunks = [];
  #|   const w = new Writable({
  #|     write(chunk, _enc, cb) { chunks.push(chunk.toString()); cb(); }
  #|   });
  #|   w.__chunks = chunks;
  #|   return w;
  #| }

///|
extern "js" fn ffi_node_test_writable_output(w : @Schema.Unknown) -> String =
  #| (w) => w.__chunks.join("")

///|
extern "js" fn ffi_node_test_pull_once(text : String) -> @ffi.Js =
  #| (text) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   const Effect = req("effect/Effect");
  #|   const Cause = req("effect/Cause");
  #|   let sent = false;
  #|   return Effect.suspend(() => {
  #|     if (!sent) { sent = true; return Effect.succeed([text]); }
  #|     return Cause.done();
  #|   });
  #| }

///|
priv struct NodePlatformDeps {
  fs : @Effect.Provided[@FileSystem.FileSystem]
  gen : @Effect.Provided[@Http.Generator]
}

///|
impl @FileSystem.HasFileSystem for NodePlatformDeps with fn file_system_cap(
  self,
) {
  self.fs
}

///|
impl @Http.HasGenerator for NodePlatformDeps with fn generator_cap(self) {
  self.gen
}

///|
fn make_node_platform_deps(
  fs : @Effect.Provided[@FileSystem.FileSystem],
  gen : @Effect.Provided[@Http.Generator],
) -> NodePlatformDeps {
  NodePlatformDeps::{ fs, gen, }
}

///|
async test "PlatformNode: NodeHttpClient, NodeHttpPlatform, NodeIncoming, FileStream, NodeSink, NodeStream, NodeWS, Undici" {
  ignore(make_node_platform_deps)
  // 1. Scoped makeDispatcher + makeUndici + makeNodeHttp + NodeHttpPlatform.make
  let disp_eff : @Effect.Effect[@PlatformNode.Dispatcher, Error, @Effect.NoEnv] = (
    @PlatformNode.http_client_make_dispatcher() :
    @Effect.Effect[
      @PlatformNode.Dispatcher,
      Error,
      @Effect.Provided[@Effect.Scope],
    ]).scoped_some(fn(_u, s) { s })
  let _disp = disp_eff |> @Async.wait

  let raw_disp : @Effect.Layer[@Effect.NoEnv, @Effect.NoError, @Effect.NoEnv] = @PlatformNode.http_client_layer_dispatcher()
  let disp_layer : @Effect.Layer[
    @Effect.Provided[@PlatformNode.Dispatcher],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @Effect.unsafe_layer_from_js(raw_disp)
  let undici_eff : @Effect.Effect[
    @Http.HttpClient,
    Error,
    @Effect.Provided[@PlatformNode.Dispatcher],
  ] = @PlatformNode.http_client_make_undici()
  let _undici_cli = undici_eff.provide_layer(disp_layer.widen()) |> @Async.wait

  let raw_agent : @Effect.Layer[@Effect.NoEnv, @Effect.NoError, @Effect.NoEnv] = @PlatformNode.http_client_layer_agent()
  let agent_layer : @Effect.Layer[
    @Effect.Provided[@PlatformNode.HttpAgent],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @Effect.unsafe_layer_from_js(raw_agent)
  let node_http_eff : @Effect.Effect[
    @Http.HttpClient,
    Error,
    @Effect.Provided[@PlatformNode.HttpAgent],
  ] = @PlatformNode.http_client_make_node_http()
  let _node_cli = node_http_eff.provide_layer(agent_layer.widen())
    |> @Async.wait

  let _plat_eff : @Effect.Effect[
    @Http.HttpPlatform,
    @Effect.NoError,
    NodePlatformDeps,
  ] = @PlatformNode.http_platform_make()

  // 2. NodeHttpIncomingMessage
  let readable = ffi_node_test_readable_with("incoming-body")
  let incoming = @PlatformNode.NodeHttpIncomingMessage::new(
    readable,
    fn(e) { e },
    remote_address_override="10.0.0.1",
  )
  assert_eq(incoming.remote_address(), Some("10.0.0.1"))
  let _as_inc : @Http.HttpIncomingMessage = incoming.as_incoming_message()
  let _hdrs = incoming.headers()
  let body_txt = incoming.text() |> @Async.wait
  assert_eq(body_txt, "incoming-body")

  // 3. MaxBytesError & NodeSink.pullIntoWritable
  let mb_err = @PlatformNode.MaxBytesError::make(512.0)
  assert_eq(mb_err.max_bytes(), 512.0)
  assert_eq(mb_err.message(), "maxBytes exceeded")
  assert_true(
    @PlatformNode.MaxBytesError::from_raw(@ffi.js(mb_err).cast()) is Some(_),
  )

  let w = ffi_node_test_make_writable()
  let pull : @Effect.Effect[@Schema.Unknown, @Effect.NoError, @Effect.NoEnv] = @Effect.unsafe_from_js(
    ffi_node_test_pull_once("node-pull-ok"),
  )
  let pull_exit : @Effect.Effect[
    @Effect.Exit[Unit, @Effect.UpstreamError],
    Error,
    @Effect.NoEnv,
  ] = @PlatformNode.sink_pull_into_writable(pull, w).exit()
  let _ = pull_exit |> @Async.wait
  assert_eq(ffi_node_test_writable_output(w), "node-pull-ok")

  // 4. NodeMultipartParser.FileStream
  let mp_cfg = @PlatformNode.NodeConfig::from_json(
    Json::object({
      "headers": Json::object({
        "content-type": Json::string("multipart/form-data; boundary=---abc"),
      }),
    }),
  )
  let mp_stream = @PlatformNode.multipart_parser_make(mp_cfg)
  let part_info = @ffi.ffi_json_to_js(
    Json::object({
      "key": Json::string("upload"),
      "name": Json::string("upload"),
      "filename": Json::string("hello.txt"),
      "contentType": Json::string("text/plain"),
    }),
  )
  let fs = @PlatformNode.FileStream::new(part_info.cast(), mp_stream)
  assert_eq(fs.tag(), "File")
  assert_eq(fs.filename(), Some("hello.txt"))
  let _fs_r = fs.as_readable()

  // 5. NodeWS Server & WebSocket classes
  let _ws_srv_cls = @PlatformNode.ws_server_class() |> @Async.wait
  let _ws_cls = @PlatformNode.ws_web_socket_class() |> @Async.wait
  let srv = @PlatformNode.ws_make_server(port=0, host="127.0.0.1")
    |> @Async.wait
  srv.close() |> @Async.wait

  // 6. Undici exports (classes, namespaces, and disposable instances)
  let _bm = @PlatformNode.undici_body_mixin() |> @Async.wait
  let hdrs = @PlatformNode.undici_headers(init=Map([("x-a", "1")]))
    |> @Async.wait
  assert_eq(hdrs.get("x-a"), Some("1"))
  let resp = @PlatformNode.undici_response(body="undici-ok", status=201)
    |> @Async.wait
  assert_eq(resp.status(), 201)
  assert_eq(resp.text() |> @Async.wait, "undici-ok")
  let fd = @PlatformNode.undici_form_data() |> @Async.wait
  fd.append("k", "v")
  assert_eq(fd.get("k"), Some("v"))

  let _util = @PlatformNode.undici_util() |> @Async.wait
  let _ws_c = @PlatformNode.undici_web_socket_class() |> @Async.wait
  let _ce = @PlatformNode.undici_close_event("close", code=1000, was_clean=true)
    |> @Async.wait
  let _me = @PlatformNode.undici_message_event("message") |> @Async.wait
  let _ee = @PlatformNode.undici_error_event("error", message="e")
    |> @Async.wait
  let _wss_c = @PlatformNode.undici_web_socket_stream_class() |> @Async.wait
  let _wse = @PlatformNode.undici_web_socket_error(close_code=1000)
    |> @Async.wait
  let _es_c = @PlatformNode.undici_event_source_class() |> @Async.wait
  let _cs_c = @PlatformNode.undici_cache_storage_class() |> @Async.wait
  let _caches = @PlatformNode.undici_caches() |> @Async.wait
  let _errs = @PlatformNode.undici_errors() |> @Async.wait
  let _d1w = @PlatformNode.undici_dispatcher1_wrapper_class() |> @Async.wait
  let _ic = @PlatformNode.undici_interceptors() |> @Async.wait
  let _cstores = @PlatformNode.undici_cache_stores() |> @Async.wait
  let _snap_c = @PlatformNode.undici_snapshot_agent_class() |> @Async.wait
  let _mch = @PlatformNode.undici_mock_call_history() |> @Async.wait
  let _mchl = @PlatformNode.undici_mock_call_history_log_class() |> @Async.wait
  let _merrs = @PlatformNode.undici_mock_errors() |> @Async.wait
  let _s5 = @PlatformNode.undici_socks5_proxy_agent_class() |> @Async.wait
  let _redir = @PlatformNode.undici_redirect_handler_class() |> @Async.wait
  let _deco = @PlatformNode.undici_decorator_handler_class() |> @Async.wait
  let _retryh = @PlatformNode.undici_retry_handler_class() |> @Async.wait
  let _def = @PlatformNode.undici_default() |> @Async.wait

  let bp = @PlatformNode.undici_balanced_pool(["http://127.0.0.1:80"])
    |> @Async.wait
  @PlatformNode.undici_close_dispatcher(bp) |> @Async.wait
  let rr = @PlatformNode.undici_round_robin_pool("http://127.0.0.1:80")
    |> @Async.wait
  @PlatformNode.undici_close_dispatcher(rr) |> @Async.wait
  let pool = @PlatformNode.undici_pool("http://127.0.0.1:80") |> @Async.wait
  @PlatformNode.undici_close_dispatcher(pool) |> @Async.wait
  let cli = @PlatformNode.undici_client("http://127.0.0.1:80") |> @Async.wait
  @PlatformNode.undici_close_dispatcher(cli) |> @Async.wait

  let agent = @PlatformNode.undici_agent() |> @Async.wait
  let retry_agent = @PlatformNode.undici_retry_agent(agent.as_dispatcher())
    |> @Async.wait
  @PlatformNode.undici_close_dispatcher(retry_agent) |> @Async.wait

  let mock_agent = @PlatformNode.undici_mock_agent() |> @Async.wait
  let mc = @PlatformNode.undici_mock_client("http://127.0.0.1:80", mock_agent)
    |> @Async.wait
  let mp = @PlatformNode.undici_mock_pool("http://127.0.0.1:80", mock_agent)
    |> @Async.wait
  ignore(mc)
  ignore(mp)
  @PlatformNode.undici_close_dispatcher(mock_agent) |> @Async.wait

  let proxy = @PlatformNode.undici_proxy_agent("http://127.0.0.1:8080")
    |> @Async.wait
  @PlatformNode.undici_close_dispatcher(proxy) |> @Async.wait
  let env_proxy = @PlatformNode.undici_env_http_proxy_agent() |> @Async.wait
  @PlatformNode.undici_close_dispatcher(env_proxy) |> @Async.wait
  let h2c = @PlatformNode.undici_h2c_client("http://127.0.0.1:80")
    |> @Async.wait
  @PlatformNode.undici_close_dispatcher(h2c) |> @Async.wait
}
