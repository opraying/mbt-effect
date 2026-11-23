// expect: error 4018 NoEnv does not implement trait @opraying/effect/Http.HasHttpClient
// Provider model layers (`openai_layer`, `anthropic_layer`, `otlp_json_layer`) require `@Http.HasHttpClient` in `RIn` rather than opening a hidden transport.

///|
fn case() -> @Effect.Layer[
  @Effect.Provided[@Ai.LanguageModel],
  @Effect.NoError,
  @Effect.NoEnv,
] {
  @Providers.openai_layer(model="gpt-5.4-mini")
}
