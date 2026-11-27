// expect: ok
// SchemaWith propagates decoding service requirements R into @Effect.gen and
// discharges them cleanly via middleware_decoding.

///|
impl HasLog for @Effect.Provided[Log] with fn log_cap(self) {
  self
}

///|
fn[R : HasLog] logged_codec() -> @Schema.SchemaWith[
  String,
  String,
  R,
  @Effect.NoEnv,
] {
  @Schema.string().transform_effect(
    fn(s) {
      @Effect.gen(e => {
        let _ = e.bind(log("decoding:" + s))
        s
      })
    },
    fn(s) { @Effect.succeed(s) },
  )
}

///|
fn[R : HasLog] run_logged_decode(
  raw : String,
) -> @Effect.Effect[String, @Schema.SchemaError, R] {
  logged_codec().decode_in(raw)
}

///|
fn run_discharged_decode(
  raw : String,
  svc : Log,
) -> @Effect.Effect[String, @Schema.SchemaError, @Effect.NoEnv] {
  let codec : @Schema.SchemaWith[
    String,
    String,
    @Effect.Provided[Log],
    @Effect.NoEnv,
  ] = logged_codec()
  codec.middleware_decoding(fn(sr) { sr.provide_one(svc) }).decode_in(raw)
}
