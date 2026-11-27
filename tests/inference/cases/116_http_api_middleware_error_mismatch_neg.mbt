// expect: error 4014 AuthMiddleware
// Attaching AuthMiddleware[String, Int32] to an Endpoint whose Err is String must fail to typecheck.

///|
fn http_api_auth_error_mismatch_neg() -> Unit {
  let mw : @HttpApi.AuthMiddleware[String, Int32] = @HttpApi.AuthMiddleware::bearer(
    "test/BadErrAuth",
    error=@Schema.int32(),
  )
  let ep = @HttpApi.Endpoint::get("me", "/me", success=@Schema.string()).with_error(
    @Schema.string(),
  )
  ignore(ep.auth(mw))
}
