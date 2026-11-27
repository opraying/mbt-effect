// expect: error 4014 NoError
// Endpoint::with_error only accepts NoError endpoints, so overwriting Err after attaching fallible middleware fails to compile.

///|
fn http_api_with_error_after_middleware_neg() -> Unit {
  let mw : @HttpApi.RequestMiddleware[String] = @HttpApi.RequestMiddleware::make(
    "test/GateA",
    error=@Schema.string(),
  )
  let ep = @HttpApi.Endpoint::get("me", "/me", success=@Schema.string())
    .with_error(@Schema.string())
    .middleware(mw)
    .with_error(@Schema.int32())
  ignore(ep)
}
