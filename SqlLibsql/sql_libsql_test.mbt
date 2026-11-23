///|
test "SqlLibsql: typed layer_url constructs lazily and discharges HasSqlClient" {
  let layer : @Effect.Layer[
    @Effect.Provided[@Sql.SqlClient],
    @Sql.SqlError,
    @Effect.NoEnv,
  ] = @SqlLibsql.layer_url(
    "libsql://example.turso.io",
    auth_token=@Providers.Redacted::make("turso-token"),
    tls=true,
    int_mode="number",
    concurrency=10,
  )
  let cfg = @SqlLibsql.libsql_config("file::memory:")
  let _l2 : @Effect.Layer[
    @Effect.Provided[@Sql.SqlClient],
    @Sql.SqlError,
    @Effect.NoEnv,
  ] = @SqlLibsql.libsql_client_layer(cfg)

  let prog : @Effect.Effect[
    Array[@Sql.Row],
    @Sql.SqlError,
    @Effect.Provided[@Sql.SqlClient],
  ] = @Effect.gen(g => {
    let sql = @Sql.sql_client().bind(g)
    sql.query("SELECT 1").bind(g)
  })
  let _discharged : @Effect.Effect[
    Array[@Sql.Row],
    @Sql.SqlError,
    @Effect.NoEnv,
  ] = prog.provide_layer(layer)
}
