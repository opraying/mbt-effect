// expect: error 4018 HasHttpServer
// Http::serve_effect requires HasHttpServer and must fail at ScopeOnly.

///|
fn http_serve_effect_missing_server_neg() -> @Effect.Effect[
  Unit,
  @Effect.NoError,
  @Effect.ScopeOnly,
] {
  let h : @Effect.Effect[
    @Http.HttpServerResponse,
    @Effect.NoError,
    @Effect.Provided[@Http.HttpServerRequest],
  ] = @Effect.succeed(@Http.server_response_text("hi"))
  @Http.serve_effect(h, fn(_r, req) { req })
}
