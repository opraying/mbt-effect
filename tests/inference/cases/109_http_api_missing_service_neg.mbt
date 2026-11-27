// expect: error 4018 HasLog
// Mounting a service-ful HttpApi group requiring HasLog with empty NoEnv deps must fail at compile time.

///|
fn http_api_missing_deps() -> @Effect.Effect[
  @Http.HttpClient,
  @Effect.NoError,
  @Effect.ScopeOnly,
] {
  let ep = @HttpApi.Endpoint::get("ping", "/ping", success=@Schema.string())
  let grp = @HttpApi.ApiGroup::make("g").add(ep)
  let api = @HttpApi.HttpApi::make("api").add_group(grp)
  let gl = api.group_layer_in("g", [
    ep.handle_in(fn(_) {
      @Effect.gen(e => {
        let _ = e.bind(log("ping"))
        "pong"
      })
    }),
  ])
  let empty_deps : @Effect.Layer[@Effect.NoEnv, @Effect.NoError, @Effect.NoEnv] = @Effect.Layer::empty()
  api.to_web_client_with([gl], deps=empty_deps)
}
