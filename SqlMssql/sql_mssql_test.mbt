///|
test "SqlMssql: typed layer_server constructs lazily and discharges HasSqlClient" {
  let password = @Providers.Redacted::make("sa-secret")
  let layer : @Effect.Layer[
    @Effect.Provided[@Sql.SqlClient],
    @Sql.SqlError,
    @Effect.NoEnv,
  ] = @SqlMssql.layer_server(
    "127.0.0.1",
    port=1433,
    database="master",
    username="sa",
    password~,
    encrypt=true,
    trust_server=false,
    connect_timeout=@Effect.seconds(5),
    max_connections=4,
  )
  let cfg = @SqlMssql.mssql_config("127.0.0.1", database="master")
  let _l2 : @Effect.Layer[
    @Effect.Provided[@Sql.SqlClient],
    @Sql.SqlError,
    @Effect.NoEnv,
  ] = @SqlMssql.mssql_client_layer(cfg)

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
