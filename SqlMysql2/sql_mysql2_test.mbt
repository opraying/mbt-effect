///|
test "SqlMysql2: typed layer_url and layer_host construct lazily and discharge HasSqlClient" {
  let url = @Providers.Redacted::make("mysql://root:secret@127.0.0.1:3306/app")
  let l1 : @Effect.Layer[
    @Effect.Provided[@Sql.SqlClient],
    @Sql.SqlError,
    @Effect.NoEnv,
  ] = @SqlMysql2.layer_url(
    url,
    max_connections=8,
    connection_ttl=@Effect.minutes(5),
    disable_prepared_statements=true,
  )
  let l2 : @Effect.Layer[
    @Effect.Provided[@Sql.SqlClient],
    @Sql.SqlError,
    @Effect.NoEnv,
  ] = @SqlMysql2.layer_host(
    host="127.0.0.1",
    port=3306,
    database="app",
    username="root",
    password=@Providers.Redacted::make("secret"),
  )
  let cfg = @SqlMysql2.mysql_config_url(url)
  let _l3 : @Effect.Layer[
    @Effect.Provided[@Sql.SqlClient],
    @Sql.SqlError,
    @Effect.NoEnv,
  ] = @SqlMysql2.mysql_client_layer(cfg)

  let prog : @Effect.Effect[
    Array[@Sql.Row],
    @Sql.SqlError,
    @Effect.Provided[@Sql.SqlClient],
  ] = @Effect.gen(g => {
    let sql = @Sql.sql_client().bind(g)
    sql.query("SELECT 1").bind(g)
  })
  let _d1 : @Effect.Effect[Array[@Sql.Row], @Sql.SqlError, @Effect.NoEnv] = prog.provide_layer(
    l1,
  )
  let _d2 : @Effect.Effect[Array[@Sql.Row], @Sql.SqlError, @Effect.NoEnv] = prog.provide_layer(
    l2,
  )
}
