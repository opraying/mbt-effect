///|
test "SqlSqliteRn: typed layer_filename constructs lazily and discharges HasSqlClient" {
  let key = @Providers.Redacted::make("rn-enc-key")
  let layer : @Effect.Layer[
    @Effect.Provided[@Sql.SqlClient],
    @Sql.SqlError,
    @Effect.NoEnv,
  ] = @SqlSqliteRn.layer_filename(
    "app.db",
    location="default",
    encryption_key=key,
  )
  let cfg = @SqlSqliteRn.sqlite_config("app.db")
  let _l2 : @Effect.Layer[
    @Effect.Provided[@Sql.SqlClient],
    @Sql.SqlError,
    @Effect.NoEnv,
  ] = @SqlSqliteRn.sqlite_client_layer(cfg)

  let prog : @Effect.Effect[
    Array[@Sql.Row],
    @Sql.SqlError,
    @Effect.Provided[@Sql.SqlClient],
  ] = @Effect.gen(g => {
    let sql = g.bind(@Sql.sql_client())
    g.bind(sql.query("SELECT 1"))
  })
  let _discharged : @Effect.Effect[
    Array[@Sql.Row],
    @Sql.SqlError,
    @Effect.NoEnv,
  ] = prog.provide_layer(layer)
}
