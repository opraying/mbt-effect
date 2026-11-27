// expect: ok
// HttpApi::group_layer_in tracks handler service requirements in RDeps and
// to_web_client_with discharges them via deps~.

///|
impl HasLog for @Effect.Provided[Log] with fn log_cap(self) {
  self
}

///|
fn http_api_service_ful_ok() -> @Effect.Effect[
  @Http.HttpClient,
  @Effect.NoError,
  @Effect.ScopeOnly,
] {
  let ep = @HttpApi.Endpoint::get("ping", "/ping", success=@Schema.string())
  let grp = @HttpApi.ApiGroup::make("g").add(ep)
  let api = @HttpApi.HttpApi::make("api").add_group(grp)
  let gl : @Effect.Layer[
    @Effect.Provided[@HttpApi.ApiGroupService],
    @Effect.NoError,
    @Effect.Provided[Log],
  ] = api.group_layer_in("g", [
    ep.handle_in(fn(_) {
      @Effect.gen(e => {
        let _ = e.bind(log("ping"))
        "pong"
      })
    }),
  ])
  let deps : @Effect.Layer[
    @Effect.Provided[Log],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @Effect.Layer::succeed(Log::{ lines: [], })
  api.to_web_client_with([gl], deps~)
}
