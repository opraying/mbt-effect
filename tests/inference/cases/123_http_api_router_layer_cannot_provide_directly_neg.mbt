// expect: error 4014 RouterLayer
// HttpApi::build_router_layer returns @Http.RouterLayer (requiring HttpRouter)
// and cannot be passed directly to Effect::provide_layer without serve_router_layer.

///|
fn router_layer_direct_provide_neg() -> @Effect.Effect[
  String,
  @Effect.NoError,
  @Effect.NoEnv,
] {
  let ep = @HttpApi.Endpoint::get("ping", "/ping", success=@Schema.string())
  let grp = @HttpApi.ApiGroup::make("g").add(ep)
  let api = @HttpApi.HttpApi::make("api").add_group(grp)
  let gl = api.group_layer_in("g", [
    ep.handle_in(fn(_) { @Effect.succeed("ok") }),
  ])
  let router = api.build_router_layer([gl], deps=@Effect.Layer::empty())
  @Effect.succeed("built").provide_layer(router)
}
