///|
test "SqlPg: typed layer_url and layer_host construct lazily and discharge HasSqlClient" {
  let url = @Providers.Redacted::make(
    "postgres://postgres:secret@127.0.0.1:5432/app",
  )
  let l1 : @Effect.Layer[
    @Effect.Provided[@Sql.SqlClient],
    @Sql.SqlError,
    @Effect.NoEnv,
  ] = @SqlPg.layer_url(
    url,
    ssl=false,
    application_name="mbt-effect-test",
    max_connections=4,
    connect_timeout=@Effect.seconds(5),
  )
  let l2 : @Effect.Layer[
    @Effect.Provided[@Sql.SqlClient],
    @Sql.SqlError,
    @Effect.NoEnv,
  ] = @SqlPg.layer_host(
    host="127.0.0.1",
    port=5432,
    database="app",
    username="postgres",
    password=@Providers.Redacted::make("secret"),
  )
  let cfg = @SqlPg.pg_config_url(url, prepare=true)
  let _l3 : @Effect.Layer[
    @Effect.Provided[@Sql.SqlClient],
    @Sql.SqlError,
    @Effect.NoEnv,
  ] = @SqlPg.pg_client_layer(cfg)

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
