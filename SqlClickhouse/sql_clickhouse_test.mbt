///|
test "SqlClickhouse: typed layer_url and layer_url_timeout construct lazily and discharge HasSqlClient" {
  let pw = @Providers.Redacted::make("ch-secret")
  let l1 : @Effect.Layer[
    @Effect.Provided[@Sql.SqlClient],
    @Sql.SqlError,
    @Effect.NoEnv,
  ] = @SqlClickhouse.layer_url(
    "http://127.0.0.1:8123",
    database="default",
    username="default",
    password=pw,
    disable_initial_ping=true,
    max_open_connections=4,
  )
  let l2 : @Effect.Layer[
    @Effect.Provided[@Sql.SqlClient],
    @Sql.SqlError,
    @Effect.NoEnv,
  ] = @SqlClickhouse.layer_url_timeout(
    "http://127.0.0.1:8123",
    @Effect.seconds(10),
    disable_initial_ping=true,
  )
  let cfg = @SqlClickhouse.clickhouse_config("http://127.0.0.1:8123")
  let _l3 : @Effect.Layer[
    @Effect.Provided[@Sql.SqlClient],
    @Sql.SqlError,
    @Effect.NoEnv,
  ] = @SqlClickhouse.clickhouse_client_layer(cfg)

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
