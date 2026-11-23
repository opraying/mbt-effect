///|
fn make_lazy_vitest_suite(
  expr : @Schema.Unknown,
  actual : Int32,
  layer : @Effect.Layer[@Effect.NoEnv, @Effect.NoError, @Effect.NoEnv],
) -> @Effect.Effect[Unit, @Effect.NoError, @Effect.NoEnv] {
  let _assert : @Effect.Effect[Unit, @Effect.NoError, @Effect.NoEnv] = @Vitest.assert_(
    expr,
    message="expected truthy",
  )
  let _expect : @Effect.Effect[
    @Vitest.Assertion,
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @Vitest.expect(expr)
  let _expect_type : @Effect.Effect[
    @Vitest.PositiveExpectTypeOf,
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @Vitest.expect_type_of(actual)
  let _layer : @Effect.Effect[
    @Vitest.VitestLayerOut,
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @Vitest.layer(layer)
  let _testers : @Effect.Effect[Unit, @Effect.NoError, @Effect.NoEnv] = @Vitest.add_equality_testers()
  let _fail : @Effect.Effect[Unit, @Effect.NoError, @Effect.NoEnv] = @Vitest.utils_fail(
    "fail",
  )
  @Effect.succeed(())
}

///|
test "Vitest: typed Effect construction is lazy without vitest installed" {
  let lazy_check : @Effect.Effect[Unit, @Effect.NoError, @Effect.NoEnv] = @Vitest.add_equality_testers()
  let _lazy_should : @Effect.Effect[
    @Vitest.Should,
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @Vitest.should()
  let _lazy_fail : @Effect.Effect[Unit, @Effect.NoError, @Effect.NoEnv] = @Vitest.utils_fail(
    "unused",
  )
  let _builder = make_lazy_vitest_suite
  ignore(lazy_check)
  let ok : @Effect.Effect[Int32, @Effect.NoError, @Effect.NoEnv] = @Effect.succeed(
    42,
  )
  assert_eq(ok.run_sync(), 42)
}
