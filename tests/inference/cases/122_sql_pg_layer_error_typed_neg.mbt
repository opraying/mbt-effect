// expect: error 4014 SqlError
// SqlPg::layer_host decodes driver errors into @Sql.SqlError and cannot be typed at NoError.

///|
fn sql_pg_layer_error_typed_neg() -> @Effect.Layer[
  @Effect.Provided[@Sql.SqlClient],
  @Effect.NoError,
  @Effect.NoEnv,
] {
  @SqlPg.layer_host()
}
