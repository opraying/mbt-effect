///|
#external
type RawSampleErr

///|
extern "js" fn make_sample_raw_err() -> RawSampleErr =
  #| () => ({ _tag: "SampleUpstream", code: 503, message: "service unavailable" })

///|
test "Interop: JsError::from_raw bridges UpstreamError.raw into JsError" {
  let raw_eff : @Effect.Effect[Int32, RawSampleErr, @Effect.NoEnv] = @Effect.fail(
    make_sample_raw_err(),
  )
  let eff : @Effect.Effect[Int32, @Effect.UpstreamError, @Effect.NoEnv] = @Effect.unsafe_from_js(
    raw_eff,
  ).decode_upstream()
  match eff.run_sync_exit() {
    Failure(Fail(err)) => {
      let js_err = @Interop.JsError::from_raw(err.raw())
      assert_eq(js_err.tag(), Some("SampleUpstream"))
      assert_eq(js_err.message(), "service unavailable")
      let code : Double = js_err.unsafe_get("code")
      assert_eq(code, 503.0)
    }
    _ => abort("expected UpstreamError")
  }
}
