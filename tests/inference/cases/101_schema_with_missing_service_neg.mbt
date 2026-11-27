// expect: error 4018 HasLog
// Decoding a SchemaWith requiring HasLog into NoEnv without providing Log must fail at compile time.

///|
fn[R : HasLog] logged_codec_missing() -> @Schema.SchemaWith[
  String,
  String,
  R,
  @Effect.NoEnv,
] {
  @Schema.string().transform_effect(
    fn(s) {
      @Effect.gen(e => {
        let _ = e.bind(log(s))
        s
      })
    },
    fn(s) { @Effect.succeed(s) },
  )
}

///|
fn case_missing_log_in_schema() -> @Effect.Effect[
  String,
  @Schema.SchemaError,
  @Effect.NoEnv,
] {
  logged_codec_missing().decode_in("hi")
}
