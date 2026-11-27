// expect: error 4014 RpcMiddleware
// Attaching RpcMiddleware[Int32] to an Rpc whose Err is String must fail to typecheck.

///|
fn rpc_middleware_error_mismatch_neg() -> Unit {
  let mw : @Rpc.RpcMiddleware[Int32] = @Rpc.RpcMiddleware::make(
    "test/BadErrRpcMw",
    error=@Schema.int32(),
  )
  let rpc = @Rpc.Rpc::make(
    "Echo",
    payload=@Schema.string(),
    success=@Schema.string(),
    error=@Schema.string(),
  )
  ignore(rpc.middleware(mw))
}
